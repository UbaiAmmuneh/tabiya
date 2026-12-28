import 'package:fsrs/fsrs.dart' as fsrs;

/// What happened when the learner was asked for a move.
class Answer {
  const Answer({required this.wrongTries, required this.usedHint, required this.took});

  final int wrongTries;
  final bool usedHint;
  final Duration took;
}

/// How well a position is remembered, for colouring the Opening Map.
enum Mastery { unseen, learning, familiar, solid, mastered }

/// The review state of one card, stored as JSON.
class CardState {
  CardState._(this._card, this.lapses);

  factory CardState.fresh(int id, DateTime now) =>
      CardState._(fsrs.Card(cardId: id, due: now.toUtc()), 0);

  factory CardState.fromJson(Map<String, dynamic> json) =>
      CardState._(fsrs.Card.fromMap(json['card'] as Map<String, dynamic>), json['lapses'] as int);

  final fsrs.Card _card;

  /// Times the learner has forgotten this move after first learning it.
  final int lapses;

  DateTime get due => _card.due;
  double get stabilityDays => _card.stability ?? 0;
  bool isDue(DateTime now) => !due.isAfter(now.toUtc());

  /// Forgotten so often that repeating the same review is not working.
  bool get needsReteaching => lapses >= 4;

  /// The same state once the move has been taught again, so that lapses are counted afresh.
  CardState retaught() => CardState._(_card, 0);

  Mastery get mastery {
    if (_card.lastReview == null) return Mastery.unseen;
    if (_card.state != fsrs.State.review || stabilityDays < 7) return Mastery.learning;
    if (stabilityDays < 21) return Mastery.familiar;
    if (stabilityDays < 60) return Mastery.solid;
    return Mastery.mastered;
  }

  Map<String, dynamic> toJson() => {'card': _card.toMap(), 'lapses': lapses};
}

/// Decides when each position comes back.
class MemoryScheduler {
  /// With [inDays], nothing comes back on the same day. That suits puzzles, which are easy to repeat
  /// right after they were solved and prove nothing then.
  MemoryScheduler({double targetRecall = 0.9, bool fuzz = true, bool inDays = false})
    : _scheduler = inDays
          ? fsrs.Scheduler(
              desiredRetention: targetRecall,
              enableFuzzing: fuzz,
              learningSteps: const [],
              relearningSteps: const [],
            )
          : fsrs.Scheduler(desiredRetention: targetRecall, enableFuzzing: fuzz);

  final fsrs.Scheduler _scheduler;

  /// Slower than this counts as remembered with difficulty.
  static const slow = Duration(seconds: 12);

  /// Faster than this, on a card already in long-term review, counts as easy.
  static const fast = Duration(seconds: 3);

  CardState review(CardState state, Answer answer, DateTime now) {
    final rating = grade(state, answer);
    final reviewed = _scheduler.reviewCard(state._card, rating, reviewDateTime: now.toUtc()).card;
    final lapsed = rating == fsrs.Rating.again && state._card.state == fsrs.State.review;
    return CardState._(reviewed, state.lapses + (lapsed ? 1 : 0));
  }

  /// The grade is worked out from what the learner did, so there is nothing to rate by hand.
  static fsrs.Rating grade(CardState state, Answer answer) {
    if (answer.wrongTries > 0) return fsrs.Rating.again;
    if (answer.usedHint || answer.took > slow) return fsrs.Rating.hard;
    final settled = state._card.state == fsrs.State.review;
    return settled && answer.took < fast ? fsrs.Rating.easy : fsrs.Rating.good;
  }
}
