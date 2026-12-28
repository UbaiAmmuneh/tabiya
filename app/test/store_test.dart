import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya/ui/look.dart';
import 'package:tabiya_core/tabiya_core.dart';

String _text(String name) => File('../store/$name.txt').readAsStringSync().trim();

int _files(String folder, String ending) =>
    Directory(folder).listSync().where((file) => file.path.endsWith(ending)).length;

void main() {
  for (final MapEntry(key: name, value: limit) in const {
    'apple/name': 30,
    'apple/subtitle': 30,
    'apple/keywords': 100,
    'apple/promotional-text': 170,
    'apple/description': 4000,
    'apple/whats-new': 4000,
    'play/title': 30,
    'play/short-description': 80,
    'play/full-description': 4000,
    'play/whats-new': 500,
  }.entries) {
    test('$name fits the store', () => expect(_text(name).length, inInclusiveRange(5, limit)));
  }

  test('the stores are told the truth', () {
    final content = sqlite3.open('assets/content.db', mode: OpenMode.readOnly);
    addTearDown(content.close);
    final puzzles = content.select('SELECT count(*) AS n FROM puzzles').single['n'] as int;
    final lessons = Directory('assets/lessons')
        .listSync()
        .whereType<File>()
        .expand((file) => file.readAsLinesSync())
        .where((line) => line.startsWith('# '))
        .length;
    for (final name in ['apple/description', 'play/full-description']) {
      final text = _text(name);
      expect(text, contains('- ${_files('assets/courses', '.pgn')} opening courses'));
      expect(text, contains('- $lessons lessons'));
      expect(text, contains('- ${puzzles ~/ 1000},${'${puzzles % 1000}'.padLeft(3, '0')} puzzles'));
      expect(text, contains('- ${botLevels.length} levels'));
      expect(PieceLook.values, hasLength(5));
      expect(BoardColors.values, hasLength(4));
    }
  });
}
