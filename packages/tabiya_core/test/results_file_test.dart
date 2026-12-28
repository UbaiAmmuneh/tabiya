import 'dart:io';

import 'package:test/test.dart';

import '../bin/src/results_file.dart';

void main() {
  late Directory folder;
  late File file;
  setUp(() {
    folder = Directory.systemTemp.createTempSync('results');
    file = File('${folder.path}/results-test.json');
  });
  tearDown(() => folder.deleteSync(recursive: true));

  test('checks that run at the same time keep each other\'s results', () async {
    final writer = File('${folder.path}/writer.dart')
      ..writeAsStringSync('''
import 'dart:io';
import '${File('bin/src/results_file.dart').absolute.uri}';
void main(List<String> args) {
  for (var i = 0; i < 20; i++) {
    saveResults(File(args[0]), nodes: 5, found: {'\${args[1]}-\$i': [i, 'e2e4']});
  }
}
''');
    final checks = await Future.wait([
      for (var check = 0; check < 4; check++)
        Process.run(Platform.resolvedExecutable, [writer.path, file.path, '$check']),
    ]);
    expect([for (final check in checks) check.stderr], everyElement(isEmpty));
    expect(savedResults(file, nodes: 5), hasLength(80));
  });

  test('the first result stays, unless a later one has more lines', () {
    saveResults(
      file,
      nodes: 5,
      found: const {
        'a': [1],
        'b': [1],
      },
    );
    saveResults(
      file,
      nodes: 5,
      found: const {
        'a': [2],
        'b': [2, 3],
      },
    );
    expect(savedResults(file, nodes: 5), {
      'a': [1],
      'b': [2, 3],
    });
  });

  test('results of a different effort do not count', () {
    saveResults(
      file,
      nodes: 5,
      found: const {
        'a': [1],
      },
    );
    expect(savedResults(file, nodes: 6), isEmpty);
    saveResults(
      file,
      nodes: 6,
      found: const {
        'b': [1],
      },
    );
    expect(savedResults(file, nodes: 6), {
      'b': [1],
    });
  });
}
