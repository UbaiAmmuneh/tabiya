import 'dart:async';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/learn/puzzle_controller.dart';
import 'package:tabiya/learn/puzzle_screen.dart';
import 'package:tabiya/learn/step_screen.dart';
import 'package:tabiya/ui/board.dart';

import 'learn_support.dart';
import 'support.dart';

/// Puzzles and lesson steps each bring a position of their own to the board that is already there.
void main() {
  PuzzleController puzzle(WidgetTester tester) =>
      tester.widget<PuzzleBoard>(find.byType(PuzzleBoard)).puzzle;

  Future<void> solvePuzzle(WidgetTester tester) async {
    final moves = puzzle(tester).puzzle.moves;
    for (var i = 1; i < moves.length; i += 2) {
      await tapMove(tester, moves[i]);
      if (i + 2 < moves.length) await settle(tester);
    }
  }

  for (final mode in [PuzzleMode.mixed, PuzzleMode.streak]) {
    for (final (moment, wait) in [
      ('at once', const Duration(milliseconds: 20)),
      // The phone was busy, or the app was away, and the first move came before the first picture.
      ('when the phone is late', const Duration(milliseconds: 1500)),
    ]) {
      testWidgets('the next puzzle replaces the last one, ${mode.name}, $moment', (tester) async {
        final app = TestApp();
        await app.pump(tester, home: PuzzleScreen(mode: mode));
        await loadPieces(tester);
        await settle(tester);
        for (var i = 0; i < 8; i++) {
          final last = puzzle(tester);
          await solvePuzzle(tester);
          if (mode == PuzzleMode.mixed) {
            await settle(tester);
            await tester.tap(find.text('Next puzzle'));
          } else {
            // It comes by itself 450 ms after the move. Until then the phone goes on drawing.
            for (var ms = 50; ms + 16 < 450; ms += 16) {
              await tester.pump(const Duration(milliseconds: 16));
            }
          }
          await tester.pump(wait);
          expect(puzzle(tester), isNot(last));
          await expectBoardIsCurrent(tester, reason: 'puzzle ${i + 2} $moment');
          await settle(tester);
          await expectBoardIsCurrent(tester, reason: 'puzzle ${i + 2} at rest');
        }
        await app.close(tester);
      });
    }
  }

  group('a board that gets another position', () {
    final first = Chess.fromSetup(Setup.parseFen('4k3/8/8/8/8/8/4P3/R3K3 w - - 0 1'));
    final second = Chess.fromSetup(Setup.parseFen('4k3/8/8/8/8/2N5/6Q1/R3K3 w - - 0 1'));
    late TestApp app;
    late List<Move> played;

    Future<ChessboardController> show(WidgetTester tester, Position position) async {
      final controller = ChessboardController(game: boardData(position, player: Side.white));
      addTearDown(controller.dispose);
      await app.pump(
        tester,
        home: Center(
          child: SizedBox.square(
            dimension: 320,
            child: BoardView(controller: controller, orientation: Side.white, onMove: played.add),
          ),
        ),
      );
      return controller;
    }

    setUp(() {
      app = TestApp();
      played = [];
    });

    testWidgets('shows it', (tester) async {
      await show(tester, first);
      await loadPieces(tester);
      await show(tester, second);
      await expectBoardIsCurrent(tester);
      await app.close(tester);
    });

    testWidgets('forgets the piece that was chosen before', (tester) async {
      await show(tester, first);
      await tapSquare(tester, 'a1');
      await show(tester, second);
      await tapSquare(tester, 'a8');
      expect(played, isEmpty, reason: 'nobody chose the rook of this position');
      await app.close(tester);
    });

    testWidgets('lets go of a piece that was being dragged', (tester) async {
      await show(tester, first);
      await loadPieces(tester);
      final rect = tester.getRect(find.byType(Chessboard));
      Offset at(int file, int rank) =>
          rect.topLeft + Offset((file + 0.5) * rect.width / 8, (7.5 - rank) * rect.width / 8);
      final finger = await tester.startGesture(at(0, 0));
      await finger.moveTo(at(0, 3));
      await tester.pump();
      await show(tester, second);
      await tester.pump();
      final withFinger = find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is DragPiecePainter,
      );
      expect(withFinger, findsNothing);
      await finger.moveTo(at(0, 7));
      await finger.up();
      await tester.pump();
      expect(played, isEmpty, reason: 'the finger held a piece of the position before');
      await expectBoardIsCurrent(tester);
      // The board still works.
      await tapMove(tester, 'a1a7');
      expect(played.single.uci, 'a1a7');
      await app.close(tester);
    });
  });

  testWidgets('pieces of another set appear, although the first set was ready before them', (
    tester,
  ) async {
    final images = ChessgroundImages.instance..clear();
    addTearDown(images.clear);
    final slow = _SlowBundle();
    final controller = ChessboardController(game: boardData(Chess.initial));
    addTearDown(controller.dispose);
    Future<void> show(PieceAssets pieces) => tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Chessboard(
          size: 320,
          controller: controller,
          orientation: Side.white,
          settings: ChessboardSettings(pieceAssets: pieces),
        ),
      ),
    );
    Future<void> wait() async {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pump();
    }

    final saved = {
      for (final MapEntry(:key, :value) in PieceSet.meridaAssets.entries)
        key: AssetImage(value.assetName, package: value.package, bundle: slow),
    };
    // Until the settings are read, the board has the usual pieces.
    await show(PieceSet.cburnettAssets);
    await show(saved);
    await wait();
    expect(images.isAllLoaded(PieceSet.cburnettAssets), isTrue);
    expect(images.isAllLoaded(saved), isFalse);
    slow.gate.complete();
    await wait();
    expect(images.isAllLoaded(saved), isTrue);
    await expectBoardIsCurrent(tester);
  });

  // Every step of every lesson, in groups that can run side by side.
  for (final group in allLessons) {
    testWidgets('every step of ${group.id} is on the board', (tester) async {
      final app = TestApp(hub: FakeHub()..isBroken = true);
      await app.pump(tester);
      await loadPieces(tester);
      for (final lesson in group.lessons) {
        await tester.pumpWidget(const SizedBox());
        await app.pump(
          tester,
          home: StepScreen(group: group, lesson: lesson),
        );
        for (final (i, step) in lesson.steps.indexed) {
          await settle(tester);
          await expectBoardIsCurrent(tester, reason: '${lesson.id} step ${i + 1}');
          await solve(tester, step);
          await tapText(tester, 'Continue');
        }
      }
      await app.close(tester);
    }, timeout: const Timeout(Duration(minutes: 3)));
  }
}

/// A bundle whose pictures come only once [gate] is open.
class _SlowBundle extends CachingAssetBundle {
  final gate = Completer<void>();

  @override
  Future<ByteData> load(String key) async {
    if (key.contains('piece_sets')) await gate.future;
    return rootBundle.load(key);
  }
}
