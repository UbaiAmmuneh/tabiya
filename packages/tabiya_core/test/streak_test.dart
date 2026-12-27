import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime(2027, 3, 31, 20);
  List<DateTime> ago(List<int> days) => [for (final d in days) DateTime(2027, 3, 31 - d, 9)];

  test('counts days with practice, today only once something is done', () {
    expect(practiceStreak(const [], now), 0);
    expect(practiceStreak(ago([0]), now), 1);
    expect(practiceStreak(ago([1, 2, 3]), now), 3);
    expect(
      practiceStreak([
        ...ago([0, 1, 2]),
        ...ago([0, 0]),
      ], now),
      3,
    );
  });

  test('two rest days in a week do not break it, three do', () {
    expect(practiceStreak(ago([0, 1, 3, 4, 6, 7]), now), 6);
    expect(practiceStreak(ago([0, 4, 5]), now), 1);
    expect(practiceStreak(ago([3, 4]), now), 2, reason: 'two rest days, then today');
    expect(practiceStreak(ago([4, 5]), now), 0);
    // One rest day every third day, for weeks.
    expect(
      practiceStreak(
        ago([
          for (var d = 0; d < 28; d++)
            if (d % 4 != 3) d,
        ]),
        now,
      ),
      21,
    );
  });
}
