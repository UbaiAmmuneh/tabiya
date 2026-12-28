import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/openings/coverage_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<void> picture(WidgetTester tester, String name) =>
      expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));

  Future<void> learn(WidgetTester tester, TestApp app, Course course, int lines) =>
      live(tester, () async {
        for (final chapter in course.chapters.take(lines)) {
          await app.database.markLearned(chapter.id, app.now);
        }
      });

  testWidgets('the library says how much is answered, and the largest gap comes first', (
    tester,
  ) async {
    final app = TestApp(courses: allCourses);
    await learn(tester, app, italian, 4);
    await app.pump(tester);
    await tester.tap(find.text('Openings'));
    await settle(tester);
    // Nothing is learned for Black, so there is nothing to say about it.
    final figure = find.textContaining('of what people play in the first five moves');
    expect(figure, findsOneWidget);
    await picture(tester, 'library');
    await tester.tap(figure);
    await settle(tester);
    expect(find.text('Counted in the games of players of every strength.'), findsOneWidget);
    expect(find.textContaining('Once you know every line of your openings'), findsOneWidget);
    await picture(tester, 'coverage');
    // The Sicilian is what a player of 1. e4 meets most after 1... e5.
    await tester.tap(find.text('1. e4 c5'));
    await settle(tester);
    expect(find.byType(Chessboard), findsOneWidget);
    expect(find.text('Nf3'), findsOneWidget);
    expect(find.text('All players'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('the library does not wait for the figure', (tester) async {
    final app = TestApp(courses: allCourses);
    await learn(tester, app, italian, 4);
    await app.pump(tester);
    await tester.tap(find.text('Openings'));
    await tester.pump();
    final figure = find.textContaining('of what people play in the first five moves');
    expect(find.text('Italian Game'), findsOneWidget);
    expect(figure, findsNothing);
    await settle(tester);
    expect(figure, findsOneWidget);
    await app.close(tester);
  });

  testWidgets('openings nobody chose wait under their first moves, and the search finds them', (
    tester,
  ) async {
    final app = TestApp(courses: allCourses);
    await app.pump(tester);
    await tester.tap(find.text('Openings'));
    await settle(tester);
    final count = allCourses.where((course) => OpeningFamily.of(course) == OpeningFamily.d4).length;
    final queensPawn = find.text('1. d4: $count openings');
    expect(find.text('London System'), findsNothing);
    await tester.tap(queensPawn);
    await settle(tester);
    expect(find.text('London System'), findsOneWidget);
    await tester.tap(queensPawn);
    await settle(tester);
    expect(find.text('London System'), findsNothing);
    await tester.enterText(find.byType(EditableText), 'london');
    await settle(tester);
    expect(find.text('London System'), findsWidgets);
    await app.close(tester);
  });

  testWidgets('a gap leads to the opening that fills it', (tester) async {
    final app = TestApp(courses: allCourses);
    final caroKann = allCourses.firstWhere((c) => c.id == 'caro-kann');
    await learn(tester, app, caroKann, 3);
    await app.pump(tester, home: const CoverageScreen(side: Side.black));
    await settle(tester);
    // Someone with an answer to 1. e4 alone needs one to 1. d4.
    final answer = allCourses.firstWhere((c) => c.id == 'queens-gambit-declined');
    expect(find.text('1. d4'), findsOneWidget);
    await tester.tap(find.text('Learn it in ${answer.title}').first);
    await settle(tester);
    expect(find.text(answer.summary), findsOneWidget);
    await app.close(tester);
  });
}
