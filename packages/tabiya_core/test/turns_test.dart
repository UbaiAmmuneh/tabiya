import 'dart:io';

import 'package:test/test.dart';

import '../bin/src/turns.dart';

void main() {
  late Directory folder;
  setUp(() => folder = Directory.systemTemp.createTempSync('turns'));
  tearDown(() => folder.deleteSync(recursive: true));

  test('nobody waits when nothing is missing', () async {
    final lock = File('${folder.path}/lock');
    await takeTurns<int>(lock, missing: () => [], search: (_) => fail('nothing to search'));
    expect(lock.existsSync(), isFalse);
  });

  test('everything is searched, a part at a time, and what others found is left out', () async {
    final open = {for (var i = 0; i < 10; i++) i};
    final parts = <List<int>>[];
    await takeTurns<int>(
      File('${folder.path}/lock'),
      atOnce: 4,
      missing: open.toList,
      search: (part) async {
        parts.add(part);
        open.removeAll(part);
        open.remove(9);
      },
    );
    expect(parts, [
      [0, 1, 2, 3],
      [4, 5, 6, 7],
      [8],
    ]);
  });

  test('a short job does not wait for more than the turn that is running', () async {
    // Locks belong to a process, so two of them are needed.
    final script = File('${folder.path}/job.dart')
      ..writeAsStringSync('''
import 'dart:io';
import '${File('bin/src/turns.dart').absolute.uri}';

Future<void> main(List<String> args) async {
  final log = File(args[1]);
  var open = int.parse(args[2]);
  log.writeAsStringSync('\${args[3]} asks\\n', mode: FileMode.append);
  await takeTurns<int>(
    File(args[0]),
    atOnce: 1,
    missing: () => List.filled(open, 0),
    search: (_) async {
      open--;
      await Future<void>.delayed(const Duration(milliseconds: 100));
      log.writeAsStringSync('\${args[3]}\\n', mode: FileMode.append);
    },
  );
}
''');
    final log = File('${folder.path}/log')..createSync();
    List<String> job(int size, String name) => [
      script.path,
      '${folder.path}/lock',
      log.path,
      '$size',
      name,
    ];
    final long = Process.run(Platform.resolvedExecutable, job(60, 'long'));
    while (!log.readAsLinesSync().contains('long')) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    final short = await Process.run(Platform.resolvedExecutable, job(1, 'short'));
    expect(short.exitCode, 0, reason: '${short.stderr}');
    expect((await long).exitCode, 0);
    final order = log.readAsLinesSync();
    expect(order.where((line) => line == 'long'), hasLength(60));
    // One turn may be running, and one may begin before the short job has asked for the lock.
    expect(order.indexOf('short') - order.indexOf('short asks'), inInclusiveRange(1, 3));
    expect(order.last, 'long');
  }, timeout: const Timeout(Duration(seconds: 90)));
}
