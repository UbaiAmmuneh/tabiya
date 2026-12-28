import 'dart:math';

/// The learner's rating against the bots, on the same approximate scale as theirs.
class PlayerRating {
  const PlayerRating({this.value = start, this.games = 0});

  /// A guess for someone nothing is known about. The first games correct it quickly.
  static const start = 800.0;

  /// Below this many games the rating is still finding its place.
  static const settledAfter = 8;

  final double value;
  final int games;

  bool get isSettled => games >= settledAfter;

  /// The rating after scoring [score] (1, 0.5 or 0) against [opponent].
  PlayerRating after({required int opponent, required double score}) {
    final expected = 1 / (1 + pow(10, (opponent - value) / 400));
    final step = games < settledAfter ? 120 : (games < 30 ? 40 : 24);
    return PlayerRating(value: max(100, value + step * (score - expected)), games: games + 1);
  }
}
