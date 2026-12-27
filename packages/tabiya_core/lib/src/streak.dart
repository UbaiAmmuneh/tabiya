/// How many days the learner has practised without a real break.
///
/// Up to two rest days in any seven are fine, so a busy day does not wipe out weeks of work.
/// Today only counts once something has been practised, but never breaks the run.
int practiceStreak(Iterable<DateTime> practised, DateTime now) {
  int day(DateTime t) {
    final local = t.toLocal();
    // Counted in UTC, where every day has 24 hours.
    return DateTime.utc(local.year, local.month, local.day).millisecondsSinceEpoch ~/ 86400000;
  }

  final days = practised.map(day).toSet();
  final today = day(now);
  var streak = 0;
  final rests = <int>[];
  for (var d = today; ; d--) {
    if (days.contains(d)) {
      streak++;
    } else if (d != today) {
      rests.add(d);
      // Walking backwards, the latest rests in the same seven days are at the end of the list.
      if (rests.where((r) => r - d < 7).length > 2) return streak;
    }
  }
}
