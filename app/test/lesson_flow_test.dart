import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// Taps a move on the real board, the way a learner does.
Future<void> tapMove(WidgetTester tester, String uci) async {
  final board = tester.getRect(find.byType(Chessboard));
  final square = board.width / 8;
  Offset at(String name) => Offset(
    board.left + (name.codeUnitAt(0) - 97 + 0.5) * square,
    board.top + (8 - int.parse(name[1]) + 0.5) * square,
  );
  await tester.tapAt(at(uci.substring(0, 2)));
  await tester.pump(const Duration(milliseconds: 50));
  await tester.tapAt(at(uci.substring(2, 4)));
  await tester.pump(const Duration(milliseconds: 50));
}

/// Lets the opponent's replies and the board animation finish.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  setUpAll(loadFonts);
  final chapter = italian.chapters.first;
  final moves = chapter.learnerMoves.toList();

  Future<void> learnFirstLine(WidgetTester tester) async {
    await tester.tap(find.text('Learn this line'));
    await settle(tester);
    expect(find.text(chapter.idea), findsOneWidget);
    await tester.tap(find.text('Start'));
    for (var pass = 0; pass < 3; pass++) {
      for (final move in moves) {
        await settle(tester);
        await tapMove(tester, move.uci);
      }
    }
    await settle(tester);
  }

  testWidgets('a new learner goes from the idea to a line known by heart', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    expect(find.text('Start with one line'), findsOneWidget);
    await learnFirstLine(tester);

    expect(find.text(chapter.plan), findsOneWidget);
    expect(find.text('You played every move from memory.'), findsOneWidget);
    await tester.tap(find.text('Finish'));
    await settle(tester);

    final cards = await tester.runAsync(() => app.database.select(app.database.cards).get());
    expect(cards!.map((c) => c.id).toSet(), {for (final move in moves) move.card});
    expect(find.text('Two Knights: Black attacks e4 at once'), findsNothing);
    await app.close(tester);
  });

  testWidgets('learned moves come back for review and are rescheduled', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await learnFirstLine(tester);
    await tester.tap(find.text('Finish'));
    await settle(tester);
    expect(find.text('Nothing to review right now'), findsOneWidget);

    // Three days later, with the app still open.
    app.now = app.now.add(const Duration(days: 3));
    await tester.pump(const Duration(minutes: 1));
    await tester.pump();
    expect(find.text('5 moves to review'), findsOneWidget);

    await tester.tap(find.text('Review now'));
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
    expect(find.text('Nothing to review right now'), findsOneWidget);

    final answers = await tester.runAsync(() => app.database.select(app.database.reviews).get());
    expect(answers, hasLength(10));
    expect(answers!.last.wrongTries, 1);

    await tester.tap(find.text('Openings'));
    await settle(tester);
    expect(find.text('1 of 5 lines learned'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('mistakes are explained and good alternatives are not errors', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.text('Learn this line'));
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
    await tester.scrollUntilVisible(
      find.text('Learn this line'),
      80,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Learn this line'));
    await settle(tester);
    await tester.tap(find.text('Start'));
    await settle(tester);
    expect(tester.takeException(), isNull);
    await app.close(tester);
  });

  test('the test course has what these tests rely on', () {
    expect(moves.map((m) => m.uci), ['e2e4', 'g1f3', 'f1c4', 'c2c3', 'd2d3']);
    expect(chapter.kind, ChapterKind.line);
    expect(chapter.side, Side.white);
  });
}
