import 'dart:convert';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:drift/drift.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import 'game_setup.dart';

/// Games, their reviews and the mistakes found in them.
extension GameStore on AppDatabase {
  Future<SavedGame> startGame(GameSetup setup, {required Side? learner, required DateTime now}) =>
      into(games).insertReturning(
        GamesCompanion.insert(
          startedAt: now,
          playedAt: now,
          startFen: Value(setup.startFen),
          moves: Value(setup.startMoves.join(' ')),
          givenMoves: Value(setup.startMoves.length),
          level: Value(setup.level),
          learner: Value(learner),
          withCoach: setup.withCoach,
          clock: Value(setup.clock?.toString()),
          courseId: Value(setup.courseId),
          chapterId: Value(setup.chapterId),
        ),
      );

  Future<void> saveMoves(
    int id,
    List<String> moves, {
    required DateTime now,
    Duration? whiteLeft,
    Duration? blackLeft,
  }) => (update(games)..where((g) => g.id.equals(id))).write(
    GamesCompanion(
      moves: Value(moves.join(' ')),
      playedAt: Value(now),
      whiteLeftMs: Value(whiteLeft?.inMilliseconds),
      blackLeftMs: Value(blackLeft?.inMilliseconds),
    ),
  );

  /// Ends a game. [opponent] is the bot's rating when the game counts for the learner's own.
  Future<SavedGame> finishGame(int id, GameResult result, {String? opening, int? opponent}) =>
      transaction(() async {
        final game = await (select(games)..where((g) => g.id.equals(id))).getSingle();
        final before = opponent == null
            ? null
            : await _rating().getSingleOrNull() ?? const PlayerRating();
        final after = before?.after(opponent: opponent!, score: result.scoreFor(game.learner!));
        final saved = game.copyWith(
          ending: Value(result.ending),
          winner: Value(result.winner),
          opening: Value(opening),
          ratingBefore: Value(before?.value),
          ratingAfter: Value(after?.value),
          ratedAs: Value(after?.games),
        );
        await update(games).replace(saved);
        return saved;
      });

  Future<void> deleteGame(int id) => transaction(() async {
    await (delete(games)..where((g) => g.id.equals(id))).go();
    await (delete(gameReviews)..where((r) => r.game.equals(id))).go();
  });

  /// Games still being played, the latest first.
  Stream<List<SavedGame>> watchOpenGames() =>
      (select(games)
            ..where((g) => g.ending.isNull())
            ..orderBy([(g) => OrderingTerm.desc(g.playedAt), (g) => OrderingTerm.desc(g.id)]))
          .watch();

  Stream<List<SavedGame>> watchFinishedGames() =>
      (select(games)
            ..where((g) => g.ending.isNotNull())
            ..orderBy([(g) => OrderingTerm.desc(g.playedAt), (g) => OrderingTerm.desc(g.id)]))
          .watch();

  /// The learner's rating so far.
  Stream<PlayerRating> watchRating() =>
      _rating().watchSingleOrNull().map((rating) => rating ?? const PlayerRating());

  Selectable<PlayerRating> _rating() =>
      (select(games)
            ..where((g) => g.ratedAs.isNotNull())
            ..orderBy([(g) => OrderingTerm.desc(g.ratedAs)])
            ..limit(1))
          .map((game) => PlayerRating(value: game.ratingAfter!, games: game.ratedAs!));

  /// The evaluations found so far, one per position, or null when the review never began.
  Future<List<PositionEval?>?> evals(int game) async {
    final row = await (select(gameReviews)..where((r) => r.game.equals(game))).getSingleOrNull();
    if (row == null) return null;
    return [
      for (final eval in jsonDecode(row.evals) as List<dynamic>)
        eval == null ? null : PositionEval.fromJson(eval as List<dynamic>),
    ];
  }

  Future<void> saveEvals(int game, List<PositionEval?> evals) =>
      into(gameReviews).insertOnConflictUpdate(
        GameReviewsCompanion.insert(
          game: Value(game),
          evals: jsonEncode([for (final eval in evals) eval?.toJson()]),
        ),
      );

  /// Keeps the mistakes of a review as exercises. Ones already known keep their schedule.
  Future<void> addMistakes(
    int game,
    ChessGame played,
    List<PositionEval> evals,
    Iterable<ReviewedMove> found, {
    required DateTime now,
  }) => batch((b) {
    for (final move in found) {
      final at = move.index;
      final position = played.positions[at];
      b.insert(
        mistakes,
        MistakesCompanion.insert(
          id: '${position.turn.name}|${positionKey(position)}',
          game: game,
          ply: at,
          fen: position.fen,
          lastMove: Value(at == 0 ? null : played.moves[at - 1]),
          lastTaken: Value(
            at == 0 ? null : takenBy(played.positions[at - 1], played.moves[at - 1])?.$1,
          ),
          played: move.uci,
          before: jsonEncode(evals[at].toJson()),
          after: jsonEncode(evals[at + 1].toJson()),
          state: jsonEncode(CardState.fresh(0, now).toJson()),
          due: now,
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
  });

  /// Every mistake still being worked on, the most overdue first.
  Stream<List<Mistake>> watchMistakes() =>
      (select(mistakes)..orderBy([(m) => OrderingTerm.asc(m.due)])).watch();

  Future<List<Mistake>> dueMistakes(DateTime now) =>
      (select(mistakes)
            ..where((m) => m.due.isSmallerOrEqualValue(now))
            ..orderBy([(m) => OrderingTerm.asc(m.due)]))
          .get();

  /// Saves how a mistake was solved, and when it comes back.
  Future<void> recordMistake(
    MemoryScheduler scheduler,
    Mistake mistake,
    Answer answer,
    DateTime now,
  ) => transaction(() async {
    final state = CardState.fromJson(jsonDecode(mistake.state) as Map<String, dynamic>);
    final after = scheduler.review(state, answer, now);
    await (update(mistakes)..where((m) => m.id.equals(mistake.id))).write(
      MistakesCompanion(state: Value(jsonEncode(after.toJson())), due: Value(after.due)),
    );
    await into(reviews).insert(
      ReviewsCompanion.insert(
        cardId: 'mistake|${mistake.id}',
        at: now,
        wrongTries: answer.wrongTries,
        usedHint: answer.usedHint,
        tookMs: answer.took.inMilliseconds,
      ),
    );
  });
}

extension Fairness on SavedGame {
  /// A position of one's own choosing may be won already, so it says nothing about strength.
  bool get isFromTheStart => startFen == null && givenMoves == 0;
}
