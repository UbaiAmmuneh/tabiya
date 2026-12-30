import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/l10n/app_localizations.dart';
import 'package:tabiya/openings/course_screen.dart';
import 'package:tabiya/openings/lesson_screen.dart';
import 'package:tabiya/openings/replies_screen.dart';
import 'package:tabiya/openings/reply_line.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'learn_support.dart' show loadPieces;
import 'support.dart';

/// The replies that are in the app.
void main() {
  final book = ReplyBook.parse(File('assets/replies.txt').readAsStringSync());
  final taught = TaughtMoves(allCourses);

  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  test('every reply can be learned, in every language', () {
    final seen = <String>{};
    for (final language in Strings.supportedLocales) {
      final strings = lookupStrings(language);
      seen.clear();
      for (final course in allCourses) {
        for (final chapter in course.chapters) {
          for (final line in repliesAlong(book, course, chapter)) {
            if (line.reply.isTaught || !seen.add(line.id)) continue;
            final lesson = line.chapter(strings, taught);
            final place = '$language ${chapter.id} ${line.numbered}';
            expect(lesson.idea, isNotEmpty, reason: place);
            expect(lesson.plan, isNotEmpty, reason: place);
            expect(lesson.learnerMoves, isNotEmpty, reason: place);
            expect(lesson.moves.last.mover, course.side, reason: place);
          }
        }
      }
    }
    // Every line has some.
    expect(seen.length, greaterThan(2000));
  });

  test('every reply that has a line of its own leads there', () {
    var lost = 0;
    for (final course in allCourses) {
      for (final chapter in course.chapters) {
        for (final line in repliesAlong(book, course, chapter)) {
          if (line.reply.isTaught && !line.isOfTheLine && line.taughtIn(taught) == null) lost++;
        }
      }
    }
    expect(lost, 0);
  });

  testWidgets('pictures of the replies', (tester) async {
    Future<void> picture(String name) =>
        expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));
    final app = TestApp(courses: allCourses, replies: book);
    final chapter = italian.chapters.first;
    await live(tester, () => app.database.markLearned(chapter.id, app.now));
    await app.pump(tester, home: CourseScreen(course: italian));
    await settle(tester);
    await picture('replies_map');
    await tester.pumpWidget(const SizedBox());
    await app.pump(
      tester,
      home: RepliesScreen(course: italian, chapter: chapter),
    );
    await settle(tester);
    await picture('replies_list');
    final lines = repliesAlong(book, italian, chapter).where((l) => !l.reply.isTaught);
    final trap = lines.firstWhere((l) => l.reply.slips.isNotEmpty);
    await tester.pumpWidget(const SizedBox());
    await app.pump(
      tester,
      home: LessonScreen(
        course: italian,
        chapter: trap.chapter(lookupStrings(const Locale('en')), taught),
      ),
    );
    await loadPieces(tester);
    await settle(tester);
    await picture('replies_idea');
    await tester.tap(find.text('Start'));
    await settle(tester);
    await picture('replies_shown');
    await app.close(tester);
  });
}
