import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:tabiya_core/tabiya_core.dart';

import '../data/content_database.dart';
import '../data/database.dart';
import 'learning_store.dart';
import 'puzzle_controller.dart';

/// One puzzle after another, in one of the modes.
class PuzzleRun extends ChangeNotifier {
  PuzzleRun({
    required this.mode,
    required this._content,
    required this._database,
    required this._scheduler,
    this.theme,
    this.length,
    this.startsWithDue = false,
    this.placement,
    this.clock = DateTime.now,
    this.onOver,
    Duration? pause,
  }) : _pause = pause ?? Duration(milliseconds: mode == PuzzleMode.storm ? 250 : 450);

  final PuzzleMode mode;

  /// A theme or an opening, or null for all of them.
  final String? theme;

  /// How many puzzles there are to solve. Null when it goes on until the learner stops.
  final int? length;

  /// Whether puzzles that went wrong before and are due again come first.
  final bool startsWithDue;

  /// Finds the learner's level, in a test of it.
  final Placement? placement;
  final DateTime Function() clock;
  final void Function(PuzzleRun run)? onOver;
  final ContentDatabase _content;
  final AppDatabase _database;
  final MemoryScheduler _scheduler;
  final Duration _pause;

  /// A puzzle is not shown again for this long, except on purpose.
  static const _rest = Duration(days: 60);

  /// How often the clock of a storm moves.
  static const _tick = Duration(milliseconds: 200);

  final Queue<Puzzle> _again = Queue();
  Set<String> _seen = {};
  Timer? _timer;
  bool _isSaved = false;

  /// Whether the current puzzle is one that went wrong before.
  bool isRepeat = false;
  bool _disposed = false;

  PuzzleController? current;

  /// What the current puzzle is about. Telling before it is solved would give it away.
  Set<String> get themes => _content.themesOf(current!.puzzle);

  /// For every puzzle finished or failed so far, whether it was right at the first try.
  final List<bool> results = [];
  Storm storm = const Storm();
  PuzzleRating rating = const PuzzleRating();

  /// What the last puzzle did to the rating, or null when it does not count.
  double? change;

  /// The rating at the beginning.
  PuzzleRating? before;
  bool isOver = false;

  int get solved => results.where((right) => right).length;

  /// Whether the learner is against the clock or the first miss. Then there are no hints, and the
  /// next puzzle comes by itself.
  bool get isRace =>
      mode == PuzzleMode.storm || mode == PuzzleMode.streak || mode == PuzzleMode.placement;

  /// Whether the current puzzle has already gone wrong.
  bool get hasMissed => !(current?.isClean ?? true);

  /// Nothing to solve, because no puzzle is due or none is left.
  bool get isEmpty => isOver && results.isEmpty && current == null;

  /// Whether this was the last one.
  bool get isLast =>
      mode == PuzzleMode.again ? _again.isEmpty : length != null && results.length >= length!;

  Future<void> start() async {
    rating = before = await _database.puzzleRating();
    _seen = await _database.puzzlesSince(clock().subtract(_rest));
    if (mode == PuzzleMode.again || startsWithDue) {
      final due = await _database.puzzlesDue(clock());
      final byCode = {for (final p in _content.puzzlesByCode(due)) p.code: p};
      _again.addAll([for (final code in due) ?byCode[code]]);
    }
    if (_disposed) return;
    next();
    if (mode == PuzzleMode.storm) resume();
  }

  Puzzle? _choose() {
    isRepeat = _again.isNotEmpty;
    if (isRepeat) return _again.removeFirst();
    if (mode == PuzzleMode.again) return null;
    final wanted = placement != null
        ? placement!.nextPuzzle
        : isRace
        ? runDifficulty(rating: rating.value, solved: solved)
        : rating.value.round();
    Puzzle? find(Set<String> seen) =>
        _content.puzzles(rating: wanted, theme: theme, count: 1, seen: seen).firstOrNull;
    // Someone who has solved every puzzle of a theme starts over.
    return find(_seen) ?? find(const {});
  }

  void next() {
    if (isOver) return;
    final old = current;
    final puzzle = old != null && isLast ? null : _choose();
    if (puzzle == null) return _end();
    _seen.add(puzzle.code);
    _isSaved = false;
    change = null;
    current = PuzzleController(puzzle, clock: clock, pause: _pause)..addListener(_changed);
    notifyListeners();
    unawaited(current!.begin());
    // The screen still holds the old board until it is built again.
    if (old != null) WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  void _changed() {
    final puzzle = current!;
    if (!_isSaved && (puzzle.isSolved || !puzzle.isClean)) {
      _isSaved = true;
      results.add(puzzle.isClean);
      placement?.answer(puzzle: puzzle.puzzle.rating, wasRight: puzzle.isClean);
      unawaited(_save(puzzle, isRight: puzzle.isClean));
      if (isRace) _race(isRight: puzzle.isClean);
    }
    notifyListeners();
  }

  void _race({required bool isRight}) {
    if (mode == PuzzleMode.storm) storm = isRight ? storm.solve() : storm.miss();
    if (mode == PuzzleMode.streak && !isRight || storm.isOver) return _end();
    final puzzle = current;
    // Long enough to see the last move, or what was wrong.
    Timer(_pause * (isRight ? 1 : 2), () {
      if (!_disposed && identical(current, puzzle)) next();
    });
  }

  Future<void> _save(PuzzleController puzzle, {required bool isRight}) async {
    final was = rating.value;
    final as = isRepeat ? PuzzleMode.again : mode;
    final after = await _database.savePuzzle(
      puzzle.puzzle.code,
      isCorrect: isRight,
      mode: as,
      now: clock(),
      difficulty: puzzle.puzzle.rating,
      answer: puzzle.answer,
      scheduler: _scheduler,
    );
    if (_disposed) return;
    rating = after;
    if (as.isRated) change = after.value - was;
    notifyListeners();
  }

  /// Counts the current puzzle as missed and goes on, for someone who has no idea.
  void giveUp() {
    final puzzle = current;
    if (puzzle == null || !puzzle.isAsking || _isSaved || isOver) return;
    _isSaved = true;
    results.add(false);
    placement?.answer(puzzle: puzzle.puzzle.rating, wasRight: false);
    unawaited(_save(puzzle, isRight: false));
    next();
  }

  /// Stops the clock while the app is away.
  void pause() => _timer?.cancel();

  void resume() {
    if (mode != PuzzleMode.storm || isOver) return;
    _timer?.cancel();
    _timer = Timer.periodic(_tick, (_) {
      storm = storm.tick(_tick);
      storm.isOver ? _end() : notifyListeners();
    });
  }

  void _end() {
    if (isOver) return;
    isOver = true;
    _timer?.cancel();
    onOver?.call(this);
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    current?.dispose();
    super.dispose();
  }
}
