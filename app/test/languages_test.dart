import 'dart:io';
import 'dart:ui' show ImageByteFormat;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/l10n/app_localizations.dart';
import 'package:tabiya/openings/course_screen.dart';
import 'package:tabiya/openings/lesson_screen.dart';
import 'package:tabiya/openings/replies_screen.dart';
import 'package:tabiya/openings/reply_line.dart';
import 'package:tabiya/settings/settings_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// The font of the Mac that has letters for every language of the app. Phones bring their own.
const _everyLetter = '/System/Library/Fonts/Supplemental/Arial Unicode.ttf';

/// A course or a group of lessons as the app shows it in [language].
String _read(String folder, String name, String language) {
  final said = File('assets/$folder/$language/$name');
  return (said.existsSync() ? said : File('assets/$folder/$name')).readAsStringSync();
}

/// Every language has all its screens on a small phone and on a normal one, with no text that is cut off.
///
/// The pictures are for people to look at: `build/languages/<language>_<screen>.png`.
void main() {
  final book = ReplyBook.parse(File('assets/replies.txt').readAsStringSync());

  setUpAll(() async {
    await loadFonts();
    await loadIcons();
    final bytes = File(_everyLetter).readAsBytesSync();
    await (FontLoader('Roboto')..addFont(Future.value(ByteData.sublistView(bytes)))).load();
  });

  test('every language can be chosen', () {
    expect(Strings.supportedLocales.map((l) => l.languageCode).toSet(), languageNames.keys.toSet());
  });

  Future<void> picture(WidgetTester tester, String name) async {
    final layer = tester.renderObject<RenderRepaintBoundary>(
      find.descendant(of: find.byType(WidgetsApp), matching: find.byType(RepaintBoundary)).first,
    );
    await tester.runAsync(() async {
      final image = await layer.toImage(pixelRatio: 2);
      final bytes = await image.toByteData(format: ImageByteFormat.png);
      image.dispose();
      File('build/languages/$name.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  }

  for (final language in languageNames.keys) {
    for (final (name, size, scale) in [
      ('phone', const Size(390, 844), 1.0),
      ('small phone', const Size(320, 568), 1.3),
    ]) {
      testWidgets('$language fits on a $name', (tester) async {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final strings = lookupStrings(Locale(language));
        final courses = [
          for (final id in ['italian-game', 'caro-kann', 'open-games-black'])
            parseCourse(_read('courses', '$id.pgn', language), isProven: true).course!,
        ];
        final lessons = [
          for (final id in LessonGroup.order)
            parseLessons(_read('lessons', '$id.txt', language)).group!,
        ];
        final course = courses.first;
        final chapter = course.chapters.first;
        final app = TestApp(courses: courses, readLessons: () => lessons, replies: book);
        await live(tester, () async {
          await answerFirstRun(app.database);
          await SettingsWriter(app.database).language(language);
          await app.database.markLearned(chapter.id, app.now.subtract(const Duration(days: 1)));
        });

        Future<void> look(String screen) async {
          await settle(tester);
          expect(tester.takeException(), isNull, reason: screen);
          if (scale == 1) await picture(tester, '${language}_$screen');
        }

        await app.pump(tester, size: size);
        await look('today');
        for (final (tab, screen) in [
          (strings.tabLearn, 'learn'),
          (strings.tabOpenings, 'openings'),
          (strings.tabPlay, 'play'),
          (strings.tabAnalyse, 'analyse'),
        ]) {
          await tester.tap(find.text(tab).last);
          await look(screen);
        }

        final reply = repliesAlong(book, course, chapter)
            .firstWhere((l) => !l.reply.isTaught && l.reply.slips.isNotEmpty)
            .chapter(strings, TaughtMoves(courses));
        for (final (screen, home) in [
          ('map', CourseScreen(course: course)),
          ('replies', RepliesScreen(course: course, chapter: chapter)),
          ('settings', const SettingsScreen()),
          ('line', LessonScreen(course: course, chapter: chapter)),
          ('reply', LessonScreen(course: course, chapter: reply)),
        ]) {
          await tester.pumpWidget(const SizedBox());
          await app.pump(tester, size: size, home: home);
          await look(screen);
        }
        await tester.tap(find.text(strings.start));
        await look('answer');
        await app.close(tester);
      });
    }
  }
}
