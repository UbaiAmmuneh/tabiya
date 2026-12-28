import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  group('the effort', () {
    test('follows the heat', () {
      expect(
        [for (final heat in Heat.values) Effort.of(DeviceState(heat: heat))],
        [Effort.full, Effort.eased, Effort.low, Effort.waiting],
      );
    });

    test('follows the battery, unless it is charging', () {
      Effort at(int battery, {bool isCharging = false}) =>
          Effort.of(DeviceState(battery: battery, isCharging: isCharging));
      expect([at(80), at(20), at(10)], [Effort.full, Effort.eased, Effort.low]);
      expect(at(5, isCharging: true), Effort.full);
      expect(Effort.of(const DeviceState(savesPower: true)), Effort.eased);
    });

    test('takes the most careful answer when several apply', () {
      const state = DeviceState(heat: Heat.hot, savesPower: true, battery: 15);
      expect(Effort.of(state, isBusy: true), Effort.low);
      expect(Effort.of(const DeviceState(), isBusy: true), Effort.eased);
    });
  });

  test('what the phone sends is read, and anything missing counts as fine', () {
    final state = DeviceState.fromMap(const {
      'heat': 2,
      'savesPower': true,
      'battery': 41,
      'isCharging': false,
    });
    expect('$state', 'hot, battery 41%, saving power');
    expect('${DeviceState.fromMap(const {'heat': 9})}', 'critical, battery ?%');
    expect(Effort.of(DeviceState.fromMap(const {})), Effort.full);
  });

  group('the speed', () {
    final start = DateTime(2027);
    late SpeedWatch watch;
    setUp(() => watch = SpeedWatch());

    /// Four searches of 250,000 positions, each taking [ms].
    void look(int ms, {int pieces = 30, int threads = 2, int nodes = 250000}) {
      for (var i = 0; i < 4; i++) {
        watch.add(
          pieces: pieces,
          threads: threads,
          nodes: nodes,
          took: Duration(milliseconds: ms),
          now: start,
        );
      }
    }

    // The times are the ones an iPhone 14 took, alone and next to 2, 4 and 6 busy threads.
    test('shows a busy phone, for half a minute', () {
      look(97);
      look(113);
      look(138);
      expect(watch.isBusy(start), isFalse);
      look(205);
      expect(watch.isBusy(start), isTrue);
      expect(watch.isBusy(start.add(const Duration(seconds: 31))), isFalse);
    });

    test('is not misled by endings, short searches or another number of threads', () {
      look(30, pieces: 4);
      look(1, nodes: 1000);
      look(97);
      look(181, threads: 1);
      look(110);
      expect(watch.isBusy(start), isFalse);
    });

    test('of a single slow search means nothing', () {
      look(97);
      watch.add(
        pieces: 30,
        threads: 2,
        nodes: 250000,
        took: const Duration(milliseconds: 400),
        now: start,
      );
      expect(watch.isBusy(start), isFalse);
    });
  });
}
