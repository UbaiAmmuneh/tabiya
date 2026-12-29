import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter/widgets.dart' hide Size;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/engine/device.dart';
import 'package:tabiya/engine/effort_keeper.dart';
import 'package:tabiya/engine/engine_hub.dart';
import 'package:tabiya/engine/plugin_transports.dart';
import 'package:tabiya/main.dart' show TabiyaApp;
import 'package:tabiya_core/tabiya_core.dart';

/// Measures a real phone: how fast the engine is, how much of the processor it gets, and how warm the
/// phone becomes. Installed as an app of its own by `tools/phone-probe.sh`, next to the real one.
///
/// The file `plan.txt` says what to do: `speed`, `load:2:600`, `effort:300` or `app:60`.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const _Page());
  await keepScreenOn(isOn: true);
  final file = File('${(await getApplicationDocumentsDirectory()).path}/probe.jsonl');
  if (file.existsSync()) file.deleteSync();
  void log(Map<String, Object?> entry) {
    file.writeAsStringSync('${jsonEncode(entry)}\n', mode: FileMode.append, flush: true);
    _text.value = entry.entries.map((e) => '${e.key}: ${e.value}').join('\n');
  }

  var device = const DeviceState();
  watchDevice().listen((state) => log({'device': '${device = state}'}));
  await Future<void>.delayed(const Duration(seconds: 1));
  final asked = File('${file.parent.path}/plan.txt');
  final plan = (asked.existsSync() ? asked.readAsStringSync().trim() : 'speed').split(':');
  log({'plan': plan.join(':'), 'cores': Platform.numberOfProcessors});
  try {
    if (plan case ['effort', final seconds]) {
      await _effort(log, Duration(seconds: int.parse(seconds)));
      return log({'done': true});
    }
    if (plan case ['app', final seconds]) {
      await _app(log, Duration(seconds: int.parse(seconds)));
      return log({'done': true});
    }
    final engine = UciEngine(await StockfishTransport.start());
    switch (plan) {
      case ['speed']:
        await _speed(engine, log);
      case ['load', final threads, final seconds]:
        await _load(engine, log, threads, Duration(seconds: int.parse(seconds)), () => device);
    }
    await engine.dispose();
  } catch (error) {
    log({'error': '$error'});
  }
  await keepScreenOn(isOn: false);
  log({'done': true});
}

final _text = ValueNotifier('');

class _Page extends StatelessWidget {
  const _Page();

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.ltr,
    child: ColoredBox(
      color: const Color(0xFF16283C),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ValueListenableBuilder(
            valueListenable: _text,
            builder: (context, text, _) => Text(
              'Measuring this phone for Tabiya.\nPlease leave this open.\n\n$text',
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    ),
  );
}

/// The Ruy Lopez, a middlegame of it, and endings: positions as they come in a review.
const _game =
    'e2e4 e7e5 g1f3 b8c6 f1b5 a7a6 b5a4 g8f6 e1g1 f8e7 f1e1 b7b5 a4b3 d7d6 c2c3 e8g8 h2h3 c6a5 '
    'b3c2 c7c5 d2d4 d8c7 b1d2 c5d4 c3d4 a5c6 d2b3 a6a5 c1e3 a5a4 b3d2 c8d7';
const _nodes = 250000;

typedef _Timing = ({Duration wall, Duration cpu});

Future<_Timing> _look(UciEngine engine, int length, int threads) async {
  final (cpu, watch) = (cpuTime(), Stopwatch()..start());
  await engine.search(
    moves: _game.split(' ').take(length).toList(),
    limit: const SearchLimit(nodes: _nodes),
    options: {'Threads': '$threads', 'Hash': '32', 'MultiPV': '1'},
    // A new name each time, so that no search profits from the one before.
    memory: '${_looks++}',
  );
  return (wall: watch.elapsed, cpu: cpuTime() - cpu);
}

var _looks = 0;

Map<String, Object> _summary(List<_Timing> timings, int threads) {
  final wall = timings.fold(Duration.zero, (sum, t) => sum + t.wall).inMicroseconds;
  final cpu = timings.fold(Duration.zero, (sum, t) => sum + t.cpu).inMicroseconds;
  return {
    'threads': threads,
    'ms each': wall ~/ timings.length ~/ 1000,
    'nodes per ms': (_nodes * timings.length * 1000) ~/ wall,
    'cores used': (cpu / wall * 100).round() / 100,
  };
}

/// Speed and share of the processor, alone and while other work keeps the cores busy.
Future<void> _speed(UciEngine engine, void Function(Map<String, Object?>) log) async {
  for (final others in [0, 2, 4, 6, 0]) {
    final busy = [
      for (var i = 0; i < others; i++) await Isolate.spawn(_burn, const Duration(seconds: 60)),
    ];
    await Future<void>.delayed(const Duration(milliseconds: 500));
    for (final threads in [1, 2, 4]) {
      final timings = <_Timing>[];
      for (var length = 3; length <= 32; length += 3) {
        timings.add(await _look(engine, length, threads));
      }
      final burnt = others; // Their time is counted as this app's too.
      log({'other work': burnt, ..._summary(timings, threads)});
    }
    for (final isolate in busy) {
      isolate.kill(priority: Isolate.immediate);
    }
  }
}

void _burn(Duration length) {
  final end = DateTime.now().add(length);
  var x = 1.0;
  while (DateTime.now().isBefore(end)) {
    for (var i = 0; i < 100000; i++) {
      x = x * 1.0000001 + 0.1;
    }
  }
  if (x == 0) throw StateError('never');
}

/// Works without a pause, and stops as soon as the phone calls itself hot.
Future<void> _load(
  UciEngine engine,
  void Function(Map<String, Object?>) log,
  String threads,
  Duration length,
  DeviceState Function() device,
) async {
  final watch = Stopwatch()..start();
  var at = 0;
  while (watch.elapsed < length && device().heat.index < Heat.hot.index) {
    final timings = <_Timing>[];
    final part = Stopwatch()..start();
    while (part.elapsed < const Duration(seconds: 10)) {
      timings.add(await _look(engine, 3 + at++ % 30, int.parse(threads)));
    }
    log({
      's': watch.elapsed.inSeconds,
      ..._summary(timings, int.parse(threads)),
      'device': '${device()}',
    });
  }
}

/// What the whole app needs: opened with all its courses, then while bots of every level play each other
/// and the coach looks on, and each time the engines have been closed.
Future<void> _app(void Function(Map<String, Object?>) log, Duration length) async {
  log({'part': 'before the app', ..._memory()});
  final container = ProviderContainer();
  final opening = Stopwatch()..start();
  runApp(UncontrolledProviderScope(container: container, child: const TabiyaApp()));
  final courses = await container.read(bundledCoursesProvider.future);
  final ready = opening.elapsedMilliseconds;
  await Future<void>.delayed(const Duration(seconds: 4));
  log({'part': 'open', 'courses': courses.length, 'read after ms': ready, ..._memory()});
  final hub = container.read(engineHubProvider);
  final watch = Stopwatch()..start();
  for (var games = 0; watch.elapsed < length; games++) {
    final players = [botLevels[(games * 7) % 20], botLevels[(games * 11 + 3) % 20]];
    final played = <String>[];
    while (played.length < 40 && watch.elapsed < length) {
      played.add((await hub.botMove(players[played.length % 2], moves: played))!);
      if (ChessGame(moves: played).result != null) break;
      if (played.length % 5 == 0) {
        await hub.analyse(
          moves: played,
          limit: const SearchLimit(nodes: _nodes),
        );
      }
    }
    log({'s': watch.elapsed.inSeconds, 'part': 'playing', ..._memory()});
    if (games % 4 == 3) {
      await hub.close();
      log({'s': watch.elapsed.inSeconds, 'part': 'engines closed', ..._memory()});
    }
  }
  await hub.close();
  log({'part': 'engines closed', ..._memory()});
  await keepScreenOn(isOn: false);
}

/// Megabytes in memory, and those the phone counts against the app when it runs short.
Map<String, Object> _memory() => {
  'MB': ProcessInfo.currentRss >> 20,
  if (Platform.isIOS) 'counted': _counted() >> 20,
};

int _counted() {
  final process = DynamicLibrary.process();
  final room = process
      .lookupFunction<Pointer<Uint64> Function(Size), Pointer<Uint64> Function(int)>('malloc')(512);
  final failed = process
      .lookupFunction<
        Int32 Function(Int32, Int32, Pointer<Uint64>),
        int Function(int, int, Pointer<Uint64>)
      >('proc_pid_rusage')(pid, 0, room);
  // `rusage_info_v0`: a name of 16 bytes, then seven numbers, then the footprint.
  final counted = failed == 0 ? (room + 9).value : 0;
  process.lookupFunction<Void Function(Pointer<Uint64>), void Function(Pointer<Uint64>)>('free')(
    room,
  );
  return counted;
}

/// Processor time this app has used so far, on all cores together.
Duration cpuTime() => Duration(microseconds: _clock());

/// The C library's `clock`. It counts in millionths of a second on Android and iOS alike.
final int Function() _clock = DynamicLibrary.process()
    .lookupFunction<Int64 Function(), int Function()>('clock');

/// The app's own engine code with a review that never ends: first alone, then next to other work that
/// fills every core and warms the phone, then alone again.
Future<void> _effort(void Function(Map<String, Object?>) log, Duration heating) async {
  final watch = Stopwatch()..start();
  final keeper = EffortKeeper(device: watchDevice());
  keeper.addListener(() => log({'s': watch.elapsed.inSeconds, 'EFFORT': keeper.effort.name}));
  final hub = EngineHub(keeper: keeper);
  var at = 0;
  Future<void> review(String part, bool Function() isOver) async {
    while (!isOver()) {
      final (count, clock) = (at, Stopwatch()..start());
      var engine = Duration.zero;
      while (clock.elapsed < const Duration(seconds: 5) && !isOver()) {
        final result = await hub.analyse(
          moves: _game.split(' ').take(3 + at++ % 30).toList(),
          limit: const SearchLimit(nodes: _nodes),
          priority: SearchPriority.review,
        );
        engine += result.took;
      }
      if (at == count) return;
      log({
        's': watch.elapsed.inSeconds,
        'part': part,
        'effort': keeper.effort.name,
        'positions per s': ((at - count) * 10000 ~/ clock.elapsedMilliseconds) / 10,
        'engine at work': '${engine.inMilliseconds * 100 ~/ clock.elapsedMilliseconds}%',
        'device': '${keeper.device}',
      });
    }
  }

  bool Function() after(Duration time) {
    final end = watch.elapsed + time;
    return () => watch.elapsed >= end;
  }

  await review('alone', after(const Duration(seconds: 10)));
  final busy = [for (var i = 0; i < 6; i++) await Isolate.spawn(_burn, heating)];
  final heated = after(heating);
  await review('crowded', () => heated() || keeper.device.heat.index >= Heat.hot.index);
  for (final isolate in busy) {
    isolate.kill(priority: Isolate.immediate);
  }
  await review('alone again', after(const Duration(seconds: 50)));
  await hub.close();
  keeper.dispose();
  await keepScreenOn(isOn: false);
}
