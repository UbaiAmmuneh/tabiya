import 'package:dartchess/dartchess.dart';

import 'claims.dart';
import 'course.dart';
import 'explain.dart';
import 'facts.dart';
import 'position_key.dart';
import 'uci.dart';

/// A tempting move of the learner that is wrong, with the engine's line after it.
class Slip {
  const Slip(this.uci, this.line, {this.mate});

  final String uci;
  final List<String> line;

  /// The moves until the opponent mates, when that cannot be stopped any more.
  final int? mate;
}

/// A move the opponent may play in a position that a course reaches, and what to do about it.
///
/// Found by a program from what people play and what the engine thinks, see `bin/find_replies.dart`.
/// Nothing in it is written by hand: the app says in the learner's language what the moves prove.
class Reply {
  const Reply({
    required this.side,
    required this.key,
    required this.uci,
    this.share,
    this.loss = 0,
    this.isBest = false,
    this.isTrap = false,
    this.answer = const [],
    this.value,
    this.gain = const [],
    this.mate,
    this.threat = const [],
    this.slips = const [],
  });

  /// The side the learner plays.
  final Side side;

  /// The position before the reply.
  final String key;
  final String uci;

  /// How many of a thousand players choose it here. Null where too few games are known.
  final int? share;

  /// What it gives up against the opponent's best move, in centipawns.
  final int loss;

  /// The engine's first choice.
  final bool isBest;

  /// Takes something that looks free and is not.
  final bool isTrap;

  /// The moves to learn after it, beginning and ending with one of the learner. Empty when a course
  /// teaches an answer already.
  final List<String> answer;

  /// How the learner stands after [answer]. Null when there is none.
  final Score? value;

  /// The engine's line from the learner's answer on, when it proves that something is won.
  final List<String> gain;

  /// The moves until mate in [gain].
  final int? mate;

  /// What the opponent would play next if the learner did nothing about it.
  final List<String> threat;
  final List<Slip> slips;

  static const mistakeFrom = 100;
  bool get isMistake => loss >= mistakeFrom;
  bool get isTaught => answer.isEmpty;

  /// Stands for the reply among the lines the learner has finished.
  String get id => '$_mark${side.name}|$key|$uci';
  static const _mark = 'reply|';

  /// Whether a finished line is a reply and not a chapter of a course.
  static bool isId(String id) => id.startsWith(_mark);

  Position get before => Chess.fromSetup(Setup.parseFen(fenFromKey(key)));

  /// The position the learner has to answer.
  Position get after => before.play(before.normalizeMove(Move.parse(uci)!));

  /// What the first answer wins, if that can be proven.
  Gain? get won => gain.isEmpty
      ? null
      : provenGain(
          after,
          gain,
          score: mate == null ? null : Score.mate(mate!),
          // Taking back is no gain.
          answers: takenBy(before, uci),
        );

  /// What the reply threatens, if that can be proven.
  Gain? get threatens {
    final free = threat.isEmpty ? null : passTurn(after);
    return free == null ? null : provenGain(free, threat);
  }

  /// What is wrong with [slip], if that can be proven.
  Reason? whyNot(Slip slip) => explain(
    before: after,
    played: Move.parse(slip.uci)!,
    best: gain.isEmpty ? answer : gain,
    reply: slip.line,
    replyScore: slip.mate == null ? null : Score.mate(slip.mate!),
    justLost: takenBy(before, uci),
  );

  String toText() => [
    uci,
    share ?? '-',
    loss,
    '${isBest ? 'B' : ''}${isTrap ? 'T' : ''}',
    if (!isTaught) ...[
      answer.join(' '),
      value!.mateIn == null ? value!.centipawns! : '#${value!.mateIn}',
      '${mate == null ? '' : '#$mate '}${gain.join(' ')}',
      threat.join(' '),
      [
        for (final slip in slips)
          [slip.uci, if (slip.mate != null) '#${slip.mate}', ...slip.line].join(' '),
      ].join(';'),
    ],
  ].join('\t');
}

/// Every reply known, by the position it is played in.
class ReplyBook {
  ReplyBook(Iterable<Reply> replies) {
    for (final reply in replies) {
      (_replies['${reply.side.name}|${reply.key}'] ??= []).add(reply);
    }
  }

  /// Reads what [toText] wrote. The moves are not checked here, a test does that once for everybody.
  factory ReplyBook.parse(String text) {
    final replies = <Reply>[];
    var side = Side.white;
    var key = '';
    for (final line in text.split('\n')) {
      if (line.isEmpty) continue;
      if (!line.startsWith('\t')) {
        final space = line.indexOf(' ');
        side = Side.values.byName(line.substring(0, space));
        key = line.substring(space + 1);
        continue;
      }
      final parts = line.substring(1).split('\t');
      List<String> moves(String part) => part.isEmpty ? const [] : part.split(' ');
      final isTaught = parts.length == 4;
      final gain = isTaught ? const <String>[] : moves(parts[6]);
      final mate = gain.isNotEmpty && gain.first.startsWith('#')
          ? int.parse(gain.first.substring(1))
          : null;
      replies.add(
        Reply(
          side: side,
          key: key,
          uci: parts[0],
          share: parts[1] == '-' ? null : int.parse(parts[1]),
          loss: int.parse(parts[2]),
          isBest: parts[3].contains('B'),
          isTrap: parts[3].contains('T'),
          answer: isTaught ? const [] : moves(parts[4]),
          value: isTaught
              ? null
              : parts[5].startsWith('#')
              ? Score.mate(int.parse(parts[5].substring(1)))
              : Score.centipawns(int.parse(parts[5])),
          gain: mate == null ? gain : gain.sublist(1),
          mate: mate,
          threat: isTaught ? const [] : moves(parts[7]),
          slips: [
            if (!isTaught)
              for (final slip in parts[8].split(';'))
                if (moves(slip) case [final first, ...final line])
                  line.isNotEmpty && line.first.startsWith('#')
                      ? Slip(first, line.sublist(1), mate: int.parse(line.first.substring(1)))
                      : Slip(first, line),
          ],
        ),
      );
    }
    return ReplyBook(replies);
  }

  final Map<String, List<Reply>> _replies = {};

  Iterable<Reply> get all => _replies.values.expand((replies) => replies);

  /// The most common first.
  List<Reply> at(Side side, String key) => _replies['${side.name}|$key'] ?? const [];

  /// Every reply on the way through [chapter], by the move of the line it stands beside.
  Iterable<(CourseMove, List<Reply>)> along(Chapter chapter) => [
    for (final move in chapter.moves)
      if (move.mover != chapter.side)
        if (at(chapter.side, move.keyBefore) case final replies when replies.isNotEmpty)
          (move, replies),
  ];

  String toText() {
    final out = StringBuffer();
    for (final MapEntry(:key, :value) in _replies.entries) {
      out.writeln(key.replaceFirst('|', ' '));
      for (final reply in value) {
        out.writeln('\t${reply.toText()}');
      }
    }
    return out.toString();
  }
}

/// Something about a move that everybody can see on the board. It says what the move does, not that it is
/// good: that is for the engine to know.
sealed class MoveFact {
  const MoveFact();
}

/// Takes the piece that has just taken something.
class TakesBackOn extends MoveFact {
  const TakesBackOn(this.piece);
  final Role piece;
}

class TakesOn extends MoveFact {
  const TakesOn(this.piece, this.square);
  final Role piece;
  final Square square;
}

class GivesCheck extends MoveFact {
  const GivesCheck();
}

class CastlesKing extends MoveFact {
  const CastlesKing();
}

/// Ties [piece] to the [behind] it, which is a king or a queen.
class PinsOn extends MoveFact {
  const PinsOn(this.piece, this.square, this.behind);
  final Role piece;
  final Square square;
  final Role behind;
}

/// Attacks something that is worth more, or that nobody defends.
class AttacksOn extends MoveFact {
  const AttacksOn(this.piece, this.square);
  final Role piece;
  final Square square;
}

/// Guards something that could have been taken for nothing.
class Protects extends MoveFact {
  const Protects(this.piece, this.square);
  final Role piece;
  final Square square;
}

/// Takes a piece away from where it was in danger.
class Saves extends MoveFact {
  const Saves(this.piece);
  final Role piece;
}

/// Brings a knight or a bishop into play.
class Develops extends MoveFact {
  const Develops(this.piece);
  final Role piece;
}

/// Lets a piece out that could not move before.
class LetsOut extends MoveFact {
  const LetsOut(this.piece, this.square);
  final Role piece;
  final Square square;
}

/// A pawn that guards squares in the middle.
class GuardsCentre extends MoveFact {
  const GuardsCentre(this.squares);
  final List<Square> squares;
}

/// What [move] does in [before], the most important first. [last] is the move before it.
List<MoveFact> factsOf(Position before, Move move, {Move? last}) {
  final normal = before.normalizeMove(move);
  if (normal is! NormalMove) return const [];
  final (mine, theirs) = (before.turn, before.turn.opposite);
  final board = before.board;
  final piece = board.roleAt(normal.from)!;
  final after = before.play(normal);
  final now = after.board;
  // Castling is written as the king taking its rook.
  if (piece == Role.king && board.pieceAt(normal.to)?.color == mine) {
    return [const CastlesKing(), if (after.isCheck) const GivesCheck()];
  }
  final facts = <MoveFact>[];
  final taken = takenBy(before, normal.uci);
  if (taken != null) {
    facts.add(
      last is NormalMove && last.to == normal.to
          ? TakesBackOn(taken.$1)
          : TakesOn(taken.$1, normal.to),
    );
  }
  if (after.isCheck) facts.add(const GivesCheck());
  int worth(Role role) => role == Role.king ? 100 : pieceValues[role]!;
  bool isLoose(Board on, Square square, Side owner) =>
      on.attacksTo(square, owner).isEmpty && on.attacksTo(square, owner.opposite).isNotEmpty;

  final reach = attacks(Piece(color: mine, role: piece), normal.to, now.occupied);
  if (const [Role.bishop, Role.rook, Role.queen].contains(piece)) {
    for (final square in (reach & now.bySide(theirs)).squares) {
      final pinned = now.roleAt(square)!;
      if (pinned == Role.king || pinned == Role.pawn) continue;
      final beyond =
          attacks(Piece(color: mine, role: piece), normal.to, now.occupied.withoutSquare(square)) &
          now.bySide(theirs) &
          reach.complement();
      for (final behind in beyond.squares) {
        final role = now.roleAt(behind)!;
        if (worth(role) >= 9 && worth(role) > worth(pinned) && worth(role) > worth(piece)) {
          facts.add(PinsOn(pinned, square, role));
        }
      }
    }
  }
  final targets = [
    for (final square in (reach & now.bySide(theirs)).squares)
      if (now.roleAt(square)! case final role when role != Role.king)
        if (worth(role) > worth(piece) || now.attacksTo(square, theirs).isEmpty)
          if (!facts.any((f) => f is PinsOn && f.square == square)) (role, square),
  ]..sort((a, b) => worth(b.$1).compareTo(worth(a.$1)));
  // Something that can be taken at once attacks nothing.
  final isSafe = !isLoose(now, normal.to, mine);
  if (isSafe) facts.addAll(targets.take(1).map((t) => AttacksOn(t.$1, t.$2)));
  for (final square in (reach & now.bySide(mine)).squares) {
    final role = board.roleAt(square);
    if (role == null || role == Role.king) continue;
    if (isLoose(board, square, mine)) facts.add(Protects(role, square));
  }
  if (piece != Role.king && piece != Role.pawn && taken == null) {
    final attackers = board.attacksTo(normal.from, theirs);
    final inDanger =
        isLoose(board, normal.from, mine) ||
        attackers.squares.any((s) => worth(board.roleAt(s)!) < worth(piece));
    final stillIn = now
        .attacksTo(normal.to, theirs)
        .squares
        .any((s) => worth(now.roleAt(s)!) < worth(piece));
    if (inDanger && !stillIn && isSafe) facts.add(Saves(piece));
  }
  final home = mine == Side.white ? Rank.first : Rank.eighth;
  if ((piece == Role.knight || piece == Role.bishop) &&
      normal.from.rank == home &&
      normal.to.rank != home) {
    facts.add(Develops(piece));
  }
  if (piece == Role.pawn) {
    final middle = SquareSet.center & reach;
    if (middle.isNotEmpty) facts.add(GuardsCentre(middle.squares.toList()));
    for (final (role, square) in [
      (Role.bishop, Square.fromCoords(File.c, home)),
      (Role.bishop, Square.fromCoords(File.f, home)),
    ]) {
      final there = board.pieceAt(square);
      if (there != Piece(color: mine, role: role)) continue;
      bool canMove(Board on) =>
          (attacks(there!, square, on.occupied) & on.bySide(mine).complement()).isNotEmpty;
      if (!canMove(board) && canMove(now)) facts.add(LetsOut(role, square));
    }
  }
  return facts;
}
