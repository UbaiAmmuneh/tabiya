import 'package:dartchess/dartchess.dart';

import 'course.dart';
import 'opening_stats.dart';
import 'position_key.dart';

/// A position people reach where the learner does not know what to play.
class CoverageGap {
  const CoverageGap(this.moves, this.key, this.share);

  /// The most common way there.
  final List<String> moves;
  final String key;

  /// How many of all games get here, from 0 to 1.
  final double share;
}

/// How much of what people play in the opening a learner has an answer to.
class Coverage {
  const Coverage(this.share, this.gaps);

  /// From 0 to 1.
  final double share;

  /// The largest first.
  final List<CoverageGap> gaps;
}

/// Counts the games in which someone who plays [known] always has an answer, up to their move number
/// [depth].
///
/// Opponents play what [stats] says for [band], or for everybody when it is null. A learner who knows
/// several moves in one position is counted with the one that leaves the fewest gaps, so learning more
/// never lowers the figure. Where the statistics end, so does the counting: too few people get there.
Coverage coverageOf({
  required Side side,
  required Iterable<CourseMove> known,
  required List<MoveStats> Function(String key) stats,
  RatingBand? band,
  int depth = 5,
}) => _Walk(side, known, stats, band, depth).result();

typedef _Reply = ({String uci, double share, Position after, String key});

class _Walk {
  _Walk(this.side, Iterable<CourseMove> known, this.stats, this.band, this.depth) {
    for (final move in known) {
      if (move.mover == side) (_known[move.keyBefore] ??= {})[move.uci] = move;
    }
  }

  final Side side;
  final List<MoveStats> Function(String key) stats;
  final RatingBand? band;
  final int depth;
  final Map<String, Map<String, CourseMove>> _known = {};
  final Map<String, List<_Reply>> _replies = {};
  final Map<(String, int), double> _shares = {};

  /// What the opponent plays in [position], or nothing where too few games are known.
  List<_Reply> _repliesTo(Position position, String key) => _replies[key] ??= () {
    int games(MoveStats move, RatingBand? band) =>
        band == null ? move.total : move.bands[band.index].total;
    final moves = stats(key);
    // Players of this strength may never have been here, although others have.
    final counted = moves.any((m) => games(m, band) > 0) ? band : null;
    final total = moves.fold(0, (sum, move) => sum + games(move, counted));
    return [
      for (final move in moves)
        if (games(move, counted) case final count when count > 0)
          if (position.play(readMove(move.uci)!) case final after)
            (uci: move.uci, share: count / total, after: after, key: positionKey(after)),
    ];
  }();

  /// The share of games from here on in which the learner always has an answer, after [made] moves.
  double _share(Position position, String key, int made) => _shares[(key, made)] ??= () {
    if (made == depth) return 1.0;
    if (position.turn != side) {
      final replies = _repliesTo(position, key);
      if (replies.isEmpty) return 1.0;
      return replies.fold(0.0, (sum, r) => sum + r.share * _share(r.after, r.key, made));
    }
    return _best(position, key, made)?.$2 ?? 0;
  }();

  /// The known move that leaves the fewest gaps, and the share it has.
  (CourseMove, double)? _best(Position position, String key, int made) {
    (CourseMove, double)? best;
    for (final move in _known[key]?.values ?? const <CourseMove>[]) {
      final share = _share(position.play(readMove(move.uci)!), move.keyAfter, made + 1);
      if (best == null || share > best.$2) best = (move, share);
    }
    return best;
  }

  Coverage result() {
    const start = Chess.initial;
    final startKey = positionKey(start);
    final gaps = <String, CoverageGap>{};
    // Follows the learner's best moves ply by ply. Ways that meet again are counted together.
    var here = {startKey: (position: start as Position, moves: const <String>[], share: 1.0)};
    for (var ply = 0; here.isNotEmpty; ply++) {
      final made = side == Side.white ? (ply + 1) ~/ 2 : ply ~/ 2;
      if (made >= depth) break;
      final next = <String, ({Position position, List<String> moves, double share})>{};
      void reach(String key, Position position, List<String> moves, double share) => next.update(
        key,
        (other) => (
          position: position,
          moves: other.share >= share ? other.moves : moves,
          share: other.share + share,
        ),
        ifAbsent: () => (position: position, moves: moves, share: share),
      );
      for (final MapEntry(:key, value: (:position, :moves, :share)) in here.entries) {
        if (position.turn != side) {
          for (final reply in _repliesTo(position, key)) {
            reach(reply.key, reply.after, [...moves, reply.uci], share * reply.share);
          }
        } else if (_best(position, key, made)?.$1 case final move?) {
          reach(move.keyAfter, position.play(readMove(move.uci)!), [...moves, move.uci], share);
        } else {
          gaps.update(
            key,
            (gap) => CoverageGap(gap.moves, key, gap.share + share),
            ifAbsent: () => CoverageGap(moves, key, share),
          );
        }
      }
      here = next;
    }
    return Coverage(
      _share(start, startKey, 0),
      gaps.values.toList()..sort((a, b) => b.share.compareTo(a.share)),
    );
  }
}
