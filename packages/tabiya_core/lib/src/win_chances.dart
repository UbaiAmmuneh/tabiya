import 'dart:math';

import 'uci.dart';

/// How a move is labelled in a review, best first.
enum MoveLabel { book, best, good, inaccuracy, mistake, blunder }

/// The chance of winning, from 0 to 100, for the side the score belongs to.
///
/// The constants here and in [moveAccuracy] are those Lichess fitted to millions of its games
/// (scalachess `eval.scala` and lila `AccuracyPercent.scala`). A pawn means much more in an even
/// position than in one that is already won, and this says how much.
double winPercent(Score score) {
  final mate = score.mateIn;
  final centipawns = mate == null
      ? score.centipawns!.clamp(-1000, 1000)
      : (mate > 0 ? 1000 : -1000);
  return 50 + 50 * (2 / (1 + exp(-0.00368208 * centipawns)) - 1);
}

/// How close to the best move a move was, from 0 to 100, given the mover's winning chances.
double moveAccuracy(double before, double after) {
  if (after >= before) return 100;
  final raw = 103.1668100711649 * exp(-0.04354415386753951 * (before - after)) - 3.166924740191411;
  return (raw + 1).clamp(0, 100).toDouble();
}

/// Judges a move by the winning chances it gave away. Both scores are the mover's.
///
/// Null when it gave away too little to mention.
MoveLabel? judgeLoss(Score before, Score after) {
  final hadMate = (before.mateIn ?? 0) > 0;
  final getsMated = (after.mateIn ?? 1) < 1 && after.mateIn != null;
  if (hadMate && !((after.mateIn ?? 0) > 0) && !getsMated) {
    // A win without the mate is still a win.
    return _milder(after.centipawns!);
  }
  if (getsMated && !((before.mateIn ?? 1) < 1 && before.mateIn != null)) {
    return hadMate ? MoveLabel.blunder : _milder(-before.centipawns!);
  }
  final lost = winPercent(before) - winPercent(after);
  return switch (lost) {
    >= 15 => MoveLabel.blunder,
    >= 10 => MoveLabel.mistake,
    >= 5 => MoveLabel.inaccuracy,
    _ => null,
  };
}

/// The label for losing or allowing a mate, when the game was as good as decided anyway.
MoveLabel _milder(int centipawns) => switch (centipawns) {
  > 999 => MoveLabel.inaccuracy,
  > 700 => MoveLabel.mistake,
  _ => MoveLabel.blunder,
};

/// One side's accuracy over a game.
///
/// [chances] are White's winning chances in every position, from the start. [isWhite] picks the
/// side, [whiteStarts] says who moved first. Moves in tense moments count for more, and one very bad
/// move weighs more than its share. Null when that side has not moved.
double? gameAccuracy(List<double> chances, {required bool isWhite, bool whiteStarts = true}) {
  if (chances.length < 2) return null;
  final size = ((chances.length - 1) ~/ 10).clamp(2, 8);
  final windows = [
    for (var i = 0; i < min(size, chances.length) - 2; i++) chances.take(size).toList(),
    for (var i = 0; i + size <= chances.length; i++) chances.sublist(i, i + size),
  ];
  var weights = 0.0, weighted = 0.0, inverse = 0.0;
  var count = 0;
  for (var i = 0; i + 1 < chances.length; i++) {
    final whiteMoved = i.isEven == whiteStarts;
    if (whiteMoved != isWhite) continue;
    final (before, after) = isWhite
        ? (chances[i], chances[i + 1])
        : (100 - chances[i], 100 - chances[i + 1]);
    final accuracy = moveAccuracy(before, after);
    final weight = _spread(windows[min(i, windows.length - 1)]).clamp(0.5, 12.0);
    weights += weight;
    weighted += weight * accuracy;
    inverse += 1 / max(accuracy, 1);
    count++;
  }
  if (count == 0) return null;
  return (weighted / weights + count / inverse) / 2;
}

double _spread(List<double> values) {
  final mean = values.reduce((a, b) => a + b) / values.length;
  final squares = values.fold(0.0, (sum, v) => sum + (v - mean) * (v - mean));
  return sqrt(squares / values.length);
}
