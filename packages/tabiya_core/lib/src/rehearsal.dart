import 'dart:math';

import 'package:dartchess/dartchess.dart';

import 'course.dart';
import 'opening_stats.dart';
import 'position_key.dart';

/// Lets a bot play an opening the learner is studying, for as long as the course has an answer.
class Rehearsal {
  /// Follows only [chapter] when given, or else any line of [course].
  Rehearsal(this.course, {this.chapter, Random? random}) : _random = random ?? Random() {
    for (final line in chapter == null ? course.chapters : [chapter!]) {
      for (final move in line.moves) {
        final moves = move.mover == course.side ? _learner : _opponent;
        (moves[move.keyBefore] ??= {}).putIfAbsent(move.uci, () => move);
      }
    }
  }

  final Course course;
  final Chapter? chapter;
  final Random _random;
  final Map<String, Map<String, CourseMove>> _opponent = {};
  final Map<String, Map<String, CourseMove>> _learner = {};

  /// The opponent's move here, or null once the course has nothing more to say.
  ///
  /// Replies come as often as people play them, going by [stats], so the learner practises most
  /// what they will meet most. Rare ones still get a turn.
  CourseMove? reply(Position position, List<MoveStats> stats) {
    final options = _opponent[positionKey(position)]?.values.toList();
    if (options == null || options.isEmpty) return null;
    final played = {for (final move in stats) move.uci: move.total};
    final all = stats.fold(0, (n, m) => n + m.total);
    final weights = [
      for (final move in options) max(all == 0 ? 1.0 : (played[move.uci] ?? 0) / all, 0.05),
    ];
    return options[_pick(weights, _random)];
  }

  /// What the course wants the learner to play here, if it says.
  Iterable<CourseMove> expected(Position position) =>
      _learner[positionKey(position)]?.values ?? const [];
}

/// A first move for a strong bot, as strong players choose it, or null to let the engine think.
///
/// An engine that always thinks the same plays the same game every time.
String? variedOpeningMove(List<MoveStats> stats, Random random) {
  // Strong players' games if there are enough of them, everybody's otherwise.
  int strong(MoveStats m) => m.bands[RatingBand.from2000.index].total;
  final useStrong = stats.fold(0, (n, m) => n + strong(m)) >= 200;
  int games(MoveStats m) => useStrong ? strong(m) : m.total;
  final all = stats.fold(0, (n, m) => n + games(m));
  if (all < 200) return null;
  final options = stats.where((m) => games(m) >= all * 0.08).toList();
  if (options.isEmpty) return null;
  return options[_pick([for (final m in options) games(m).toDouble()], random)].uci;
}

int _pick(List<double> weights, Random random) {
  var at = random.nextDouble() * weights.fold(0.0, (a, b) => a + b);
  for (final (i, weight) in weights.indexed) {
    at -= weight;
    if (at < 0) return i;
  }
  return weights.length - 1;
}
