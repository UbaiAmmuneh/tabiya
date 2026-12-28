import 'dart:io';

import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

void main() {
  final courses = [
    for (final file in Directory('../../app/assets/courses').listSync().whereType<File>())
      if (file.path.endsWith('.pgn')) parseCourse(file.readAsStringSync()).course!,
  ];

  test('every opening stands where a learner looks for it', () {
    final families = {for (final course in courses) course.id: OpeningFamily.of(course)};
    const expected = {
      'italian-game': OpeningFamily.e4e5,
      'alapin': OpeningFamily.e4Others,
      'london-system': OpeningFamily.d4,
      'reti-opening': OpeningFamily.otherFirst,
      'caro-kann': OpeningFamily.againstE4,
      'sicilian-najdorf': OpeningFamily.sicilian,
      'slav-defence': OpeningFamily.againstD4,
      'against-english-reti': OpeningFamily.againstOthers,
    };
    for (final MapEntry(key: id, value: family) in expected.entries) {
      expect(families[id], family, reason: id);
    }
    for (final course in courses) {
      expect(families[course.id]!.side, course.side, reason: course.id);
    }
  });

  test('an opening of a single move has a place too', () {
    final course = parseCourse(courseText('1. e4')).course!;
    expect(OpeningFamily.of(course), OpeningFamily.e4Others);
  });
}
