import 'package:dartchess/dartchess.dart' hide File;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya/l10n/app_localizations.dart';
import 'package:tabiya/openings/course_screen.dart';
import 'package:tabiya/openings/replies_screen.dart';
import 'package:tabiya/openings/reply_line.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// 1. e4 e5 2. Nf3 Nc6 3. Bc4 Nd4, which hopes for 4. Nxe5 Qg5.
Reply _shilling(String key) => Reply(
  side: Side.white,
  key: key,
  uci: 'c6d4',
  share: 45,
  loss: 130,
  answer: const ['f3d4', 'e5d4', 'e1g1'],
  value: const Score.centipawns(200),
  slips: const [
    Slip('f3e5', ['d8g5', 'e5f7', 'g5g2', 'h1f1', 'g2e4', 'c4e2', 'd4f3'], mate: 4),
  ],
);

void main() {
  setUpAll(loadFonts);

  final strings = lookupStrings(const Locale('en'));
  final chapter = italian.chapters.first;
  final third = chapter.moves[5];
  final book = ReplyBook([
    Reply(side: Side.white, key: third.keyBefore, uci: third.uci, share: 460, isBest: true),
    _shilling(third.keyBefore),
  ]);
  final [ReplyLine line] = [
    for (final line in repliesAlong(book, italian, chapter))
      if (!line.reply.isTaught) line,
  ];

  test('a reply becomes a short line with reasons', () {
    final lesson = line.chapter(strings, TaughtMoves.none);
    expect(lesson.title, 'What if 3... Nd4?');
    expect(lesson.moves.map((m) => m.san).skip(5), ['Nd4', 'Nxd4', 'exd4', 'O-O']);
    expect(lesson.learnerMoves.map((m) => m.san), ['Nxd4', 'O-O']);
    expect(lesson.idea, contains('5 out of 100 players choose this move.'));
    expect(lesson.idea, contains('take care'));
    final [answer, castles] = lesson.learnerMoves.toList();
    expect(answer.why, isNotNull);
    expect(castles.why, 'Brings the king to safety and a rook into play.');
    // Where a course says why, its words are better.
    final written = line.chapter(strings, TaughtMoves([italian])).learnerMoves.last;
    expect(written.why, 'You are castled while Black has nothing developed.');
    final slip = answer.alternatives.single;
    expect((slip.san, slip.verdict), ('Nxe5', MoveVerdict.mistake));
    expect(slip.why, "Black's Qg5 forces mate in 4.");
    expect(lesson.plan, 'At the end of this line: White is clearly better.');
  });

  test('the next replies are the most common ones beside lines that are known', () {
    List<ReplyLine> next(Set<String> learned, [Set<String> known = const {}]) =>
        nextReplies(book, [italian], learned, known, 5);
    expect(next({}), isEmpty);
    expect(next({chapter.id}).map((r) => r.id), [line.id]);
    expect(next({chapter.id}, {line.id}), isEmpty);
  });

  test('a game shows which reply the learner has met', () {
    final game = ChessGame(moves: ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1c4', 'c6d4', 'e1g1']);
    ReplyLine? met({Set<String> learned = const {}, Set<String> known = const {}}) =>
        replyMet(game, Side.white, book, [italian], learned: learned, known: known);
    expect(met(), isNull);
    expect(met(learned: {chapter.id})?.numbered, '3... Nd4');
    expect(met(learned: {chapter.id}, known: {line.id}), isNull);
  });

  Future<TestApp> start(WidgetTester tester) async {
    final app = TestApp(replies: book);
    await live(tester, () => app.database.markLearned(chapter.id, app.now));
    return app;
  }

  /// Plays both rounds of the lesson about 3... Nd4.
  Future<void> learn(WidgetTester tester) async {
    expect(find.text('What if 3... Nd4?'), findsWidgets);
    await tester.tap(find.text('Start'));
    for (var pass = 0; pass < 2; pass++) {
      for (final move in ['f3d4', 'e1g1']) {
        await settle(tester);
        await tapMove(tester, move);
      }
    }
    await settle(tester);
  }

  testWidgets('a reply is learned from its line, and asked again in reviews', (tester) async {
    final app = await start(tester);
    await app.pump(tester, home: CourseScreen(course: italian));
    await settle(tester);
    await tester.tap(find.text('1 more reply to learn').first);
    await settle(tester);
    expect(find.text('After 3. Bc4'), findsOneWidget);
    expect(find.text('Sets a trap'), findsOneWidget);
    await tester.tap(find.text('Learn the next one'));
    await settle(tester);

    // A wrong move first, which the lesson can explain.
    await tester.tap(find.text('Start'));
    await settle(tester);
    await tapMove(tester, 'f3e5');
    await settle(tester);
    expect(find.text('Nxe5 is a mistake here'), findsOneWidget);
    for (final move in ['f3d4', 'e1g1', 'f3d4', 'e1g1']) {
      await tapMove(tester, move);
      await settle(tester);
    }
    expect(find.text('At the end of this line: White is clearly better.'), findsOneWidget);
    await tester.tap(find.text('Finish'));
    await settle(tester);
    expect(find.byType(RepliesScreen), findsOneWidget);
    expect(find.text('Learn the next one'), findsNothing);
    await tester.pageBack();
    await settle(tester);
    expect(find.text('Every other reply learned'), findsWidgets);

    // Two moves to remember, and the count of lines is still one.
    final (cards, learned) = await live(
      tester,
      () async => (await app.database.watchCards().first, await app.database.watchLearned().first),
    );
    expect(cards.length, 2);
    expect(learned.keys, {chapter.id, line.id});
    await app.wait(tester, const Duration(days: 3));
    await settle(tester);
    await tester.tap(find.text('Review 2 moves'));
    await settle(tester);
    for (final move in ['f3d4', 'e1g1']) {
      await tapMove(tester, move);
      await settle(tester);
    }
    expect(find.text('Continue'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('today asks for replies beside the lines of earlier days', (tester) async {
    final app = await start(tester);
    await app.pump(tester);
    await settle(tester);
    expect(find.text('Learn 1 other reply'), findsNothing);
    await app.wait(tester, const Duration(days: 1));
    await settle(tester);
    expect(find.text('Learn 1 other reply'), findsOneWidget);
    await live(tester, () => app.database.markLearned(line.id, app.now));
    await settle(tester);
    expect(find.text('Other replies learned'), findsOneWidget);
    expect(find.text('Learn a new line'), findsOneWidget);
    await app.close(tester);
  });

  for (final (name, size, scale) in trySizes) {
    testWidgets('the list of replies fits on $name', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final app = await start(tester);
      await app.pump(
        tester,
        size: size,
        home: RepliesScreen(course: italian, chapter: chapter),
      );
      await settle(tester);
      expect(tester.takeException(), isNull);
      await expectLater(tester, meetsGuideline(androidTapTargets));
      await tapText(tester, 'Learn the next one');
      await settle(tester);
      expect(tester.takeException(), isNull);
      await learn(tester);
      expect(tester.takeException(), isNull);
      await app.close(tester);
    });
  }
}
