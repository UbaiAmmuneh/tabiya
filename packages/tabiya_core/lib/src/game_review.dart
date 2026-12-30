import 'package:dartchess/dartchess.dart';

import 'course.dart';
import 'explain.dart';
import 'game.dart';
import 'position_key.dart';
import 'taught_moves.dart';
import 'uci.dart';
import 'win_chances.dart';

/// What the engine said about one position, small enough to store.
class PositionEval {
  const PositionEval(this.score, this.line);

  factory PositionEval.of(SearchResult result) {
    final best = result.lines.firstOrNull;
    return best == null
        ? none
        : PositionEval(best.score, best.moves.take(keptMoves).toList(growable: false));
  }

  factory PositionEval.fromJson(List<dynamic> json) => json.isEmpty
      ? none
      : PositionEval(
          json[0] == 'm' ? Score.mate(json[1] as int) : Score.centipawns(json[1] as int),
          (json[2] as String).split(' ').where((m) => m.isNotEmpty).toList(growable: false),
        );

  /// For a position where the game is over.
  static const none = PositionEval(null, []);

  /// As many as an explanation looks at.
  static const keptMoves = 8;

  /// The side to move's evaluation.
  final Score? score;

  /// The best line, in UCI.
  final List<String> line;

  List<dynamic> toJson() => switch (score) {
    null => const [],
    Score(:final mateIn?) => ['m', mateIn, line.join(' ')],
    Score(:final centipawns) => ['c', centipawns, line.join(' ')],
  };
}

/// One move of a finished game with its verdict.
class ReviewedMove {
  const ReviewedMove({
    required this.index,
    required this.ply,
    required this.uci,
    required this.name,
    required this.side,
    required this.label,
    required this.before,
    required this.after,
    required this.bestUci,
    required this.bestName,
    required this.reply,
    required this.reason,
    required this.draw,
  });

  /// Its place among the moves of the game, from zero.
  final int index;

  /// Half-moves before this one for numbering. Counts from 1 when Black moves first.
  final int ply;
  final String uci;
  final String name;
  final Side side;
  final MoveLabel label;

  /// The mover's winning chances before and after, from 0 to 100.
  final double before;
  final double after;

  /// The move the engine prefers, or null when this was it.
  final String? bestUci;
  final String? bestName;

  /// The opponent's best answer, as people write it.
  final String? reply;

  /// Set for inaccuracies and worse, when something can be proven.
  final Reason? reason;

  /// How this move ended the game in a draw, if it did.
  final GameEnding? draw;

  double get lost => before > after ? before - after : 0;
  bool get isError => label.index >= MoveLabel.inaccuracy.index;

  /// `12. Nf3` or `12... Nf6`.
  String get numbered => '${ply ~/ 2 + 1}${side == Side.white ? '.' : '...'} $name';
}

/// A whole game with a verdict on every move.
class GameReview {
  const GameReview({required this.moves, required this.whiteChances, required this.accuracy});

  final List<ReviewedMove> moves;

  /// White's winning chances in every position, for the graph. One more than there are moves.
  final List<double> whiteChances;
  final Map<Side, double?> accuracy;

  /// The moments that decided the game for [side], in the order they came.
  List<ReviewedMove> keyMoments(Side side, {int count = 5}) {
    final errors = moves.where((m) => m.side == side && m.isError).toList()
      ..sort((a, b) => b.lost.compareTo(a.lost));
    return errors.take(count).toList()..sort((a, b) => a.ply.compareTo(b.ply));
  }

  /// Mistakes worth solving again. Losing more of a lost game teaches little. A repetition is only
  /// wrong because of the moves before it, which an exercise does not show.
  List<ReviewedMove> lessons(Side side) => [
    for (final move in moves)
      if (move.side == side &&
          move.label.index >= MoveLabel.mistake.index &&
          move.before >= 20 &&
          move.draw != GameEnding.repetition)
        move,
  ];

  int count(Side side, MoveLabel label) =>
      moves.where((m) => m.side == side && m.label == label).length;
}

/// Puts the verdicts together. [evals] has one entry for every position of [game], and the first
/// [bookMoves] moves are opening theory. The first [givenMoves] were on the board when the game
/// began, so nobody is praised or blamed for them.
GameReview reviewGame(
  ChessGame game,
  List<PositionEval> evals, {
  int bookMoves = 0,
  int givenMoves = 0,
}) {
  final positions = game.positions;
  if (evals.length != positions.length) {
    throw ArgumentError('${evals.length} evaluations for ${positions.length} positions');
  }
  final scores = [
    for (final (i, position) in positions.indexed) evals[i].score ?? _finalScore(position),
  ];
  final white = [
    for (final (i, position) in positions.indexed)
      position.turn == Side.white ? winPercent(scores[i]) : 100 - winPercent(scores[i]),
  ];
  final whiteStarts = positions.first.turn == Side.white;
  final offset = whiteStarts ? 0 : 1;

  final result = game.result;
  final reviewed = <ReviewedMove>[];
  for (var i = 0; i < game.length; i++) {
    final position = positions[i];
    final uci = game.moves[i];
    final played = Move.parse(uci)!;
    final (before, after) = (scores[i], scores[i + 1].flipped);
    final best = readMove(evals[i].line.firstOrNull);
    final wasBest = best == null || sameMove(position, best, played);
    final isGiven = i < givenMoves;
    final loss = wasBest || isGiven ? null : judgeLoss(before, after);
    final reply = readMove(evals[i + 1].line.firstOrNull);
    reviewed.add(
      ReviewedMove(
        index: i,
        ply: i + offset,
        uci: uci,
        name: game.names[i],
        side: position.turn,
        label: isGiven || (i < bookMoves && (loss == null || loss == MoveLabel.inaccuracy))
            ? MoveLabel.book
            : loss ?? (wasBest ? MoveLabel.best : MoveLabel.good),
        before: winPercent(before),
        after: winPercent(after),
        bestUci: wasBest ? null : evals[i].line.first,
        bestName: wasBest ? null : position.makeSan(position.normalizeMove(best)).$2,
        reply: reply == null
            ? null
            : positions[i + 1].makeSan(positions[i + 1].normalizeMove(reply)).$2,
        reason: loss == null
            ? null
            : explain(
                before: position,
                played: played,
                best: evals[i].line,
                reply: evals[i + 1].line,
                bestScore: before,
                replyScore: scores[i + 1],
                justLost: stillLost(positions, game.moves, i),
              ),
        draw: i == game.length - 1 && result?.winner == null ? result?.ending : null,
      ),
    );
  }
  return GameReview(
    moves: reviewed,
    whiteChances: white,
    accuracy: {
      for (final side in Side.values)
        side: gameAccuracy(
          white.sublist(givenMoves),
          isWhite: side == Side.white,
          whiteStarts: positions[givenMoves].turn == Side.white,
        ),
    },
  );
}

Score _finalScore(Position position) =>
    position.isCheckmate ? const Score.mate(-1) : const Score.centipawns(0);

/// Where a learner played something else than the line they know.
class LeftOpening {
  const LeftOpening(this.ply, this.course, this.expected);

  /// Half-moves played before it.
  final int ply;
  final Course course;
  final CourseMove expected;
}

/// The first of [side]'s moves that differs from what the learner knows, or null.
///
/// [knows] tells whether a card has been learned: nobody has left a line they never saw. The first
/// [givenMoves] were on the board when the game began.
LeftOpening? leftOpening(
  ChessGame game,
  Side side,
  TaughtMoves taught, {
  required bool Function(String card) knows,
  int givenMoves = 0,
}) {
  for (final (i, uci) in game.moves.indexed) {
    final position = game.positions[i];
    if (i < givenMoves || position.turn != side) continue;
    final lines = taught.at(side, positionKey(position)).where((l) => knows(l.$2.card)).toList();
    if (lines.isEmpty) continue;
    final played = Move.parse(uci)!;
    if (lines.any((l) => l.$2.matches(played))) continue;
    // Good moves that another course teaches are no slip either. An unsound gambit excuses nobody
    // who has not learned it.
    final instead = taught.at(side, positionKey(position)).where((l) => l.$2.matches(played));
    if (instead.any((l) => l.$1.isOwn || !taught.isGamble(l.$2))) return null;
    return LeftOpening(i, lines.first.$1, lines.first.$2);
  }
  return null;
}
