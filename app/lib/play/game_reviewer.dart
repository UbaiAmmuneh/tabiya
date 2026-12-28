import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/content_database.dart';
import '../data/database.dart';
import '../engine/engine_hub.dart';
import 'game_store.dart';

/// Goes through a finished game with the engine, position by position.
///
/// What it finds is saved on the way, so closing the screen or the app loses at most a moment.
class GameReviewer extends ChangeNotifier {
  GameReviewer({
    required this.saved,
    required this._store,
    required this._hub,
    required this._now,
    this._content,
  }) : game = ChessGame(
         startFen: saved.startFen,
         moves: saved.moves.split(' ').where((m) => m.isNotEmpty),
       ) {
    _evals = List.filled(game.positions.length, null);
  }

  /// Twice what the coach uses: a review may take its time.
  static const _limit = SearchLimit(nodes: 250000);
  static const _saveEvery = 8;

  final SavedGame saved;
  final AppDatabase _store;
  final EngineHub _hub;
  final DateTime Function() _now;
  final ContentDatabase? _content;
  final ChessGame game;

  late List<PositionEval?> _evals;
  GameReview? review;

  /// Mistakes of this game that were kept as exercises, once the review is done.
  int kept = 0;

  /// The engine could not go on. Calling [run] again picks up where it stopped.
  bool hasStopped = false;
  bool _running = false;

  /// Asked for again while the last run was still letting go of the engine.
  bool _again = false;
  bool _disposed = false;
  var _search = Cancellation();

  int get total => _evals.length;

  /// The best answer after the first [length] moves, in UCI.
  String? replyAfter(int length) => _evals[length]?.line.firstOrNull;
  int get done => _evals.nonNulls.length;

  Future<void> run() async {
    if (review != null || _disposed) return;
    if (_running) {
      _again = true;
      return;
    }
    _running = true;
    _again = false;
    hasStopped = false;
    final search = _search = Cancellation();
    try {
      final known = await _store.evals(saved.id);
      if (known != null && known.length == _evals.length) _evals = known;
      // From the end to the start: what follows a move is then already in the engine's memory,
      // so it judges the move itself better.
      for (var i = _evals.length - 1; i >= 0; i--) {
        if (_disposed || search.isCancelled) return;
        if (_evals[i] != null) continue;
        _evals[i] = await _look(i, search);
        if (i % _saveEvery == 0) await _store.saveEvals(saved.id, _evals);
        _tell();
      }
      if (_disposed) return;
      await _finish();
    } catch (_) {
      hasStopped = !search.isCancelled;
      if (done > 0) await _store.saveEvals(saved.id, _evals);
    } finally {
      _running = false;
      _tell();
      if (_again) unawaited(run());
    }
  }

  Future<PositionEval> _look(int i, Cancellation search) async {
    // The engine does not know that a repetition has ended the game.
    if (i == game.length && game.result != null) return PositionEval.none;
    final result = await _hub.analyse(
      startFen: game.startFen,
      moves: game.moves.sublist(0, i),
      limit: _limit,
      priority: SearchPriority.review,
      cancellation: search,
    );
    return PositionEval.of(result);
  }

  Future<void> _finish() async {
    final evals = _evals.nonNulls.toList();
    final found = reviewGame(game, evals, bookMoves: _bookMoves(), givenMoves: saved.givenMoves);
    if (saved.learner case final side?) {
      final lessons = found.lessons(side);
      await _store.addMistakes(saved.id, game, evals, lessons, now: _now());
      kept = lessons.length;
    }
    review = found;
  }

  /// How many moves from the start are ones that people often play.
  int _bookMoves() {
    if (game.startFen != null || _content == null) return 0;
    for (var i = 0; i < game.length; i++) {
      final stats = _content.stats(positionKey(game.positions[i]));
      final all = stats.fold(0, (n, m) => n + m.total);
      final played = stats.where((m) => m.uci == game.moves[i]).firstOrNull;
      // A rare move is no theory, even when a few people have tried it.
      if (played == null || played.total < 100 || played.total < all * 0.02) return i;
    }
    return game.length;
  }

  /// Stops while the app is in the background.
  void pause() {
    _again = false;
    _search.cancel();
  }

  void _tell() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _search.cancel();
    super.dispose();
  }
}
