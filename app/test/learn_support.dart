import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/learn/learn_screen.dart';
import 'package:tabiya/learn/step_runner.dart';
import 'package:tabiya/learn/step_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// A shortest way for the piece of a `collect` step.
List<Square> wayToStars(CollectStep step) {
  final piece = step.board.pieceAt(step.piece)!;
  final others = step.board.occupied.withoutSquare(step.piece);
  var edge = [
    [step.piece],
  ];
  while (true) {
    for (final way in edge) {
      if (way.toSet().containsAll(step.stars)) return way.skip(1).toList();
    }
    edge = [
      for (final way in edge)
        for (final to in attacks(piece, way.last, others).diff(others).squares) [...way, to],
    ];
  }
}

/// Decodes the piece pictures, which needs real time and not the test's pretend clock.
Future<void> loadPieces(WidgetTester tester) async {
  await tester.runAsync(
    () => ChessgroundImages.instance.loadAll(PieceSet.cburnettAssets, devicePixelRatio: 3),
  );
  await tester.pump();
}

/// Checks that the board on screen shows its position and nothing older: drawing everything again must
/// not change the picture. Reading only the data would miss a board that was not drawn again.
Future<void> expectBoardIsCurrent(WidgetTester tester, {String? reason}) async {
  final board = find.byType(Chessboard);
  if (board.evaluate().isEmpty) return;
  final layer = tester.renderObject<RenderRepaintBoundary>(
    find.descendant(of: board, matching: find.byType(RepaintBoundary)).first,
  );
  Future<List<int>> look() async => (await tester.runAsync(() async {
    final image = await layer.toImage(pixelRatio: 0.5);
    final bytes = await image.toByteData();
    image.dispose();
    return bytes!.buffer.asUint8List();
  }))!;
  void drawAgain(RenderObject object) {
    object
      ..markNeedsPaint()
      ..visitChildren(drawAgain);
  }

  final before = await look();
  drawAgain(layer);
  await tester.pump();
  final isSame = listEquals(before, await look());
  expect(
    isSame,
    isTrue,
    reason: 'the board shows an old position${reason == null ? '' : ': $reason'}',
  );
}

Lesson lesson(String id) => allLessons.expand((g) => g.lessons).firstWhere((l) => l.id == id);
LessonGroup groupOf(Lesson lesson) => allLessons.firstWhere((g) => g.lessons.contains(lesson));
StepRunner runner(WidgetTester tester) => tester.widget<StepBoard>(find.byType(StepBoard)).runner;

/// Answers the step on screen, the way a learner does.
Future<void> solve(WidgetTester tester, LessonStep step) async {
  switch (step) {
    case SayStep():
      break;
    case TapStep(:final squares):
      for (final square in squares.squares) {
        await tapSquare(tester, square.name);
      }
    case DoStep(:final accepted):
      await tapMove(tester, accepted.first);
    case FindStep(:final line):
      for (var i = 0; i < line.length; i += 2) {
        await tapMove(tester, line[i]);
        await settle(tester);
      }
    case ChooseStep(:final options):
      await tapText(tester, options.first.text);
    case CollectStep(:final piece):
      var from = piece;
      for (final to in wayToStars(step)) {
        await tapMove(tester, '${from.name}${to.name}');
        from = to;
      }
    case PlayStep():
      break; // The fake engine is silent, so the learner may go on.
    case PuzzlesStep(:final count):
      for (var i = 0; i < count; i++) {
        await settle(tester);
        final puzzle = (runner(tester) as PuzzlesRunner).puzzles[i];
        for (var n = 1; n < puzzle.moves.length; n += 2) {
          await tapMove(tester, puzzle.moves[n]);
          await settle(tester);
        }
      }
  }
  await settle(tester);
}

/// Walks through every step of every lesson on one kind of screen. Each kind has its own file, so
/// that they run side by side.
void testLessonsFit(String name, Size size, double scale) {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  for (final group in allLessons) {
    testWidgets('every step of ${group.id} fits $name and is easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      final app = TestApp(hub: FakeHub()..isBroken = true);
      await app.pump(tester, size: size);
      await loadPieces(tester);
      Future<void> check(String what) async {
        await settle(tester);
        expect(tester.takeException(), isNull, reason: what);
        await expectLater(tester, meetsGuideline(androidTapTargets), reason: what);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: what);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: what);
      }

      await tester.tap(find.text('Learn'));
      await check('the Learn tab');
      await tester.scrollUntilVisible(
        find.text(group.title),
        80,
        scrollable: find
            .descendant(of: find.byType(LearnScreen), matching: find.byType(Scrollable))
            .first,
      );
      await tester.ensureVisible(find.text(group.title));
      await tester.tap(find.text(group.title));
      await check('the group');
      for (final lesson in group.lessons) {
        await tester.pumpWidget(const SizedBox());
        await app.pump(
          tester,
          size: size,
          home: StepScreen(group: group, lesson: lesson),
        );
        for (final (i, step) in lesson.steps.indexed) {
          await check('${lesson.id} step ${i + 1}');
          await solve(tester, step);
          await check('${lesson.id} step ${i + 1} done');
          await tapText(tester, 'Continue');
        }
        await check('${lesson.id} finished');
      }
      semantics.dispose();
      await app.close(tester);
    }, timeout: const Timeout(Duration(minutes: 3)));
  }
}
