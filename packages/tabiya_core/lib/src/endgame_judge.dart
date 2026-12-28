import 'lesson.dart' show PlayGoal;
import 'uci.dart';

/// What a move did to the goal of an endgame.
enum EndgameVerdict {
  /// The win, or the draw, is still there.
  kept,

  /// It is gone.
  lost,

  /// Worse, but not proven to be lost. Nothing is said about it.
  unclear,
}

/// Judges the learner's move by the scores before and after it, both from the learner's side.
///
/// With up to four pieces on the board the engine reads the result from the tables, so it is a fact.
/// With more it is an opinion, and only a large swing is worth interrupting for.
EndgameVerdict judgeEndgameMove({
  required PlayGoal goal,
  required Score before,
  required Score after,
  required int pieces,
}) {
  final (was, now) = (before.value, after.value);
  final isExact = pieces <= tablePieces;
  switch (goal) {
    case PlayGoal.win:
      if (now >= _won) return EndgameVerdict.kept;
      if (isExact) return EndgameVerdict.lost;
      if (now >= 250) return EndgameVerdict.kept;
      return was >= 300 && now < 80 ? EndgameVerdict.lost : EndgameVerdict.unclear;
    case PlayGoal.draw:
      if (now <= -_won) return EndgameVerdict.lost;
      if (isExact || now > -150) return EndgameVerdict.kept;
      return was > -100 && now < -400 ? EndgameVerdict.lost : EndgameVerdict.unclear;
  }
}

/// The largest number of pieces, kings included, for which the app carries tables.
const tablePieces = 4;

/// Beyond any evaluation the engine makes by itself: a result from the tables, or a mate.
const _won = 10000;
