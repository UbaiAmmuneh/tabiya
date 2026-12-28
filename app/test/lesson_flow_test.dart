import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/engine/move_judge.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

void main() {
  setUpAll(loadFonts);
  final chapter = italian.chapters.first;
  final moves = chapter.learnerMoves.toList();

  Future<void> learnFirstLine(WidgetTester tester) async {
    await tester.tap(find.text('Start'));
    await learnLine(tester, chapter);
  }

  testWidgets('a new learner goes from the idea to a line known by heart', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    expect(find.text('Start with one line'), findsOneWidget);
    await learnFirstLine(tester);

    expect(find.text(chapter.plan), findsOneWidget);
    expect(find.text('You played every move from memory.'), findsOneWidget);
    await tester.tap(find.text('Finish'));
    final questions = await takeQuiz(tester);
    expect(questions, hasLength(3));
    expect(questions.map((q) => q.chapter.id).toSet(), {chapter.id});
    expect(find.text('Done for today'), findsOneWidget);
    expect(find.text('1 day of practice'), findsOneWidget);

    final cards = await tester.runAsync(() => app.database.select(app.database.cards).get());
    expect(cards!.map((c) => c.id).toSet(), {for (final move in moves) move.card});
    expect(find.text('Two Knights: Black attacks e4 at once'), findsNothing);
    await app.close(tester);
  });

  testWidgets('a screen reader hears every reply in a lesson', (tester) async {
    final semantics = tester.ensureSemantics();
    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);
    for (final (move, reply) in [
      ('e2e4', 'Black pawn from e7 to e5'),
      ('g1f3', 'Black knight from b8 to c6'),
    ]) {
      expect(find.semantics.byLabel(reply).evaluate(), isEmpty);
      await tapMove(tester, move);
      await settle(tester);
      expect(find.semantics.byLabel(reply).evaluate(), hasLength(1));
    }
    semantics.dispose();
    await app.close(tester);
  });

  testWidgets('learned moves come back for review and are rescheduled', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await learnFirstLine(tester);
    await tester.tap(find.text('Finish'));
    await takeQuiz(tester);
    expect(find.text('Nothing left to review'), findsOneWidget);

    // Three days later, with the app still open.
    await app.wait(tester, const Duration(days: 3));
    expect(find.text('Review 5 moves'), findsOneWidget);
    expect(find.text('Answer 5 questions'), findsOneWidget);

    await tester.tap(find.text('Start'));
    for (final move in moves) {
      await settle(tester);
      if (move == moves[2]) {
        // The reason for Nf3 is still there, but clearly about Nf3 and not a hint for Bc4.
        expect(find.text('Black played Nc6.'), findsOneWidget);
        expect(find.text('Your last move, Nf3: ${moves[1].why}'), findsOneWidget);
        expect(find.text(moves[1].why!), findsNothing);
      }
      if (move == moves[2]) await tapMove(tester, 'f1b5'); // good, but not the taught move
      if (move == moves[4]) await tapMove(tester, 'a2a3'); // plain wrong
      await tapMove(tester, move.uci);
    }
    await settle(tester);
    expect(find.textContaining('You played 4 of 5 moves without help'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await settle(tester);
    // The session goes on with the next line, and can be left there.
    expect(find.text(italian.chapters[1].idea), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    expect(find.text('Nothing left to review'), findsOneWidget);
    expect(find.text('Carry on'), findsOneWidget);

    final answers = await tester.runAsync(() => app.database.select(app.database.reviews).get());
    expect(answers, hasLength(10));
    expect(answers!.last.wrongTries, 1);

    await tester.tap(find.text('Openings'));
    await settle(tester);
    expect(find.text('1 of ${italian.chapters.length} lines learned'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('mistakes are explained and good alternatives are not errors', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);

    expect(find.text('Play 1. e4'), findsOneWidget);
    final board = tester.widget<Chessboard>(find.byType(Chessboard)).controller;
    expect(board.interactive, isTrue);
    await tapMove(tester, 'd2d4');
    expect(find.textContaining('The move is e4'), findsOneWidget);
    await tapMove(tester, 'e2e4');
    expect(board.interactive, isFalse, reason: 'it is the opponent who moves now');
    await settle(tester);
    expect(board.interactive, isTrue);
    await tapMove(tester, 'g1f3');
    await settle(tester);
    await tapMove(tester, 'f1b5');
    expect(find.text('Bb5 is good, but not this line'), findsOneWidget);
    await tapMove(tester, 'f1c4');
    await settle(tester);
    await tapMove(tester, 'f3g5');
    expect(find.text('Ng5 is a mistake here'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('nothing overflows on a small phone with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final app = TestApp();
    await app.pump(tester, size: const Size(320, 568));
    await tapText(tester, 'Start');
    await settle(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);
    expect(tester.takeException(), isNull);
    await app.close(tester);
  });

  testWidgets('a day\'s session goes from reviews to a new line to a quiz', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await learnFirstLine(tester);
    await tester.tap(find.text('Finish'));
    await takeQuiz(tester);
    await app.wait(tester, const Duration(days: 3));

    await tester.tap(find.text('Start'));
    for (final move in moves) {
      await settle(tester);
      await tapMove(tester, move.uci);
    }
    await settle(tester);
    await tester.tap(find.text('Continue'));
    await learnLine(tester, italian.chapters[1]);
    await tester.tap(find.text('Finish'));
    await takeQuiz(tester);
    final questions = await takeQuiz(tester, wrong: {1, 3});
    expect(questions, hasLength(5));
    expect(find.text('Done for today'), findsOneWidget);
    expect(find.text('New line learned'), findsOneWidget);
    expect(find.text('Quiz finished'), findsOneWidget);
    expect(find.text('2 days of practice'), findsOneWidget, reason: 'two rest days are allowed');

    final saved = await tester.runAsync(app.database.quizMisses);
    expect(saved!.values.any((share) => share > 0), isTrue);
    await app.close(tester);
  });

  testWidgets('the engine explains moves the course says nothing about', (tester) async {
    final app = TestApp(
      judge: const FakeJudge({
        'd2d4': Judgement(loss: 5),
        'g2g4': Judgement(
          loss: 140,
          reply: NormalMove(from: Square.e7, to: Square.e5),
          replySan: 'e5',
        ),
        'f2f3': Judgement(
          loss: 9000,
          reply: NormalMove(from: Square.e7, to: Square.e5),
          replySan: 'e5',
          mateIn: 2,
        ),
        'a2a3': Judgement(loss: 45),
      }),
    );
    await app.pump(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);

    await tapMove(tester, 'd2d4');
    await settle(tester);
    expect(find.text('d4 is good, but not this line'), findsOneWidget);
    await tapMove(tester, 'g2g4');
    await settle(tester);
    expect(find.text('g4 allows e5.'), findsOneWidget);
    await tapMove(tester, 'f2f3');
    await settle(tester);
    expect(find.text('f3 allows e5 and mate in 2.'), findsOneWidget);
    // Not good, but nothing clear to show either, so the reason for the right move stands alone.
    await tapMove(tester, 'a2a3');
    await settle(tester);
    expect(find.textContaining('allows'), findsNothing);
    expect(find.text('The move is e4'), findsOneWidget);
    await tapMove(tester, 'e2e4');
    await settle(tester);
    expect(find.text('Play 2. Nf3'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a line for Black is played from Black\'s side', (tester) async {
    final app = TestApp(courses: [openGames]);
    await app.pump(tester);
    await tester.tap(find.text('Start'));
    await learnLine(tester, openGames.chapters.first);
    final board = tester.widget<Chessboard>(find.byType(Chessboard));
    expect(board.orientation, Side.black);
    expect(find.text('You played every move from memory.'), findsOneWidget);
    await tester.tap(find.text('Finish'));
    await takeQuiz(tester);
    await app.close(tester);
  });

  testWidgets('a move from another opening is not an error', (tester) async {
    final app = TestApp(courses: [italian, ruyLopez]);
    await app.pump(tester);
    await tester.tap(find.text('Openings'));
    await settle(tester);
    await tester.tap(find.text('1. e4 e5: 1 opening'));
    await settle(tester);
    await tester.tap(find.text('Ruy Lopez'));
    await settle(tester);
    await tester.tap(find.text('Learn the first line'));
    await settle(tester);
    await tester.tap(find.text('Start'));
    for (final uci in ['e2e4', 'g1f3', 'f1c4']) {
      await settle(tester);
      await tapMove(tester, uci);
    }
    expect(find.text('Bc4 is good, but not this line'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a move forgotten again and again is taught again first', (tester) async {
    final app = TestApp();
    final scheduler = MemoryScheduler(fuzz: false);
    const right = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 4));
    const wrong = Answer(wrongTries: 2, usedHint: false, took: Duration(seconds: 4));
    await tester.runAsync(() async {
      await app.database.markLearned(chapter.id, app.now.subtract(const Duration(days: 200)));
      var at = app.now.subtract(const Duration(days: 200));
      for (final answer in [
        right,
        right,
        for (var i = 0; i < 4; i++) ...[wrong, right, right],
      ]) {
        final state = await app.database.record(
          scheduler,
          cardId: moves[1].card,
          courseId: italian.id,
          answer: answer,
          now: at,
        );
        at = state.due;
      }
      app.now = at.add(const Duration(days: 1)).toLocal();
    });
    await app.pump(tester);
    await settle(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);
    expect(find.text('Let us look at 2. Nf3 again'), findsOneWidget);
    // The longer explanation comes first this time.
    expect(find.text(moves[1].more!), findsOneWidget);
    await tapMove(tester, moves[1].uci);
    await settle(tester);
    expect(find.text('Your move'), findsOneWidget);
    await tapMove(tester, moves[1].uci);
    await settle(tester);
    expect(find.text('You played every move from memory.'), findsOneWidget);
    final cards = await tester.runAsync(() => app.database.watchCards().first);
    expect(cards![moves[1].card]!.needsReteaching, isFalse);
    await app.close(tester);
  });

  test('the test course has what these tests rely on', () {
    expect(moves.map((m) => m.uci), ['e2e4', 'g1f3', 'f1c4', 'c2c3', 'd2d3']);
    expect(chapter.kind, ChapterKind.line);
    expect(chapter.side, Side.white);
  });
}
