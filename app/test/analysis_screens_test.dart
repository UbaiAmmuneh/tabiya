import 'package:chessground/chessground.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart' hide Evaluation;
import 'package:tabiya/analyse/analysis_screen.dart';
import 'package:tabiya/analyse/analysis_store.dart';
import 'package:tabiya/analyse/position_editor.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<void> picture(WidgetTester tester, String name) =>
      expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));

  Future<void> loadPieces(WidgetTester tester) async {
    await tester.runAsync(
      () => ChessgroundImages.instance.loadAll(PieceSet.cburnettAssets, devicePixelRatio: 3),
    );
    await tester.pump();
  }

  /// An engine that finds three sensible moves after 1. e4 e5 2. Nf3 Nc6 and elsewhere the first
  /// legal one.
  FakeHub engine() => _ThreeLines();

  MoveTree game() => MoveTree.fromPgn(
    '1. e4 {Takes the centre.} e5 (1... c5 2. Nf3 d6 (2... Nc6 3. d4)) 2. Nf3 Nc6 3. Bc4 Bc5 '
    '4. c3! Nf6 5. d3 d6 6. O-O O-O 7. Re1 a6 *',
  )!;

  Future<void> panel(WidgetTester tester, String name) async {
    await tester.tap(find.text(name).last);
    await settle(tester);
  }

  testWidgets('a new analysis is kept, found again and deleted', (tester) async {
    final app = TestApp(courses: allCourses);
    await app.pump(tester);
    await tester.tap(find.text('Analyse'));
    await settle(tester);
    expect(find.textContaining('What you try is kept here'), findsOneWidget);
    await tester.tap(find.text('Start from the first move'));
    await settle(tester);
    // The statistics come first, and a tap on a move plays it.
    await tester.tap(find.text('e4'));
    await settle(tester);
    await tapMove(tester, 'e7e5');
    await settle(tester);
    expect(find.text('Nf3'), findsOneWidget);
    await panel(tester, 'Moves');
    expect(find.text('1. e4'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    expect(find.textContaining('What you try is kept here'), findsNothing);
    final saved = await live(tester, () => app.database.watchAnalyses().first);
    expect(saved.single.pgn, contains('1. e4 e5'));

    await tester.tap(find.text(saved.single.opening!));
    await settle(tester);
    expect(find.text('e5'), findsOneWidget);
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await tester.tap(find.text('Delete this analysis'));
    await settle(tester);
    await tester.tap(find.text('Delete'));
    await settle(tester);
    expect(find.textContaining('What you try is kept here'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a move gets a comment, a branch becomes the main line', (tester) async {
    final app = TestApp();
    final tree = game();
    await app.pump(
      tester,
      home: AnalysisScreen(tree: tree, at: tree.start.next!.children[1]),
    );
    await settle(tester);
    await tester.tap(find.byTooltip('Comment on 1... c5'));
    await settle(tester);
    await tester.enterText(find.byType(EditableText), 'The Sicilian');
    await tester.tap(find.text('!'));
    await tester.pump();
    await tester.tap(find.text('Save'));
    await settle(tester);
    expect(find.text('The Sicilian'), findsOneWidget);
    expect(find.text('1... c5!'), findsOneWidget);
    await tester.tap(find.byTooltip('Comment on 1... c5'));
    await settle(tester);
    await tester.tap(find.text('Make this the main line'));
    await settle(tester);
    expect(tree.start.next!.next!.san, 'c5');
    expect(tree.start.next!.children.last.san, 'e5');
    await app.close(tester);
  });

  testWidgets('a position is set up by hand and only a possible one can be opened', (tester) async {
    final app = TestApp(hub: engine());
    await app.pump(tester, home: const PositionEditor());
    await settle(tester);
    Future<void> put(String square) async {
      final board = tester.getRect(find.byType(ChessboardEditor));
      final size = board.width / 8;
      final (file, rank) = (square.codeUnitAt(0) - 97, int.parse(square[1]) - 1);
      await tester.tapAt(board.topLeft + Offset((file + 0.5) * size, (7.5 - rank) * size));
      await tester.pump(const Duration(milliseconds: 400));
    }

    Future<void> brush(String name) async {
      await tester.ensureVisible(find.bySemanticsLabel(name));
      await tester.tap(find.bySemanticsLabel(name));
      await tester.pump();
    }

    await tester.ensureVisible(find.text('Empty board'));
    await tester.tap(find.text('Empty board'));
    await tester.pump();
    expect(find.text('Each side needs one king.'), findsOneWidget);
    await brush('White king');
    await put('e1');
    // The king moves, it does not become two.
    await put('d3');
    await brush('Black king');
    await put('d5');
    await brush('White queen');
    await put('a5');
    expect(find.textContaining('Black is in check'), findsOneWidget);
    // A second tap takes the piece away.
    await put('a5');
    await put('a1');
    expect(find.textContaining('in check'), findsNothing);
    await tester.tap(find.text('Analyse this position'));
    await settle(tester);
    expect(find.byType(AnalysisScreen), findsOneWidget);
    final board = tester.widget<Chessboard>(find.byType(Chessboard));
    expect(board.controller.fen, startsWith('8/8/8/3k4/8/3K4/8/Q7'));
    await app.close(tester);
  });

  testWidgets('games and positions are pasted', (tester) async {
    final app = TestApp();
    String? clipboard;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (
      call,
    ) async {
      if (call.method == 'Clipboard.getData') return {'text': clipboard};
      if (call.method == 'Clipboard.setData') {
        clipboard = (call.arguments as Map<Object?, Object?>)['text'] as String?;
      }
      return null;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await app.pump(tester);
    await tester.tap(find.text('Analyse'));
    await settle(tester);
    await tester.tap(find.text('Paste a game or a position'));
    await settle(tester);

    clipboard = 'nothing to see here';
    await tester.tap(find.text('Paste'));
    await settle(tester);
    expect(find.textContaining('No game or position'), findsOneWidget);

    clipboard = '[White "Anna"]\n[Black "Ben"]\n\n1. e4 e5 *\n\n[White "Cleo"]\n[Black "Dan"]\n\n1. d4 d5 *';
    await tester.tap(find.text('Paste'));
    await settle(tester);
    expect(find.text('2 games. Choose one.'), findsOneWidget);
    await tester.tap(find.text('Cleo against Dan'));
    await settle(tester);
    expect(find.text('1. d4'), findsOneWidget);
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await tester.tap(find.text('Copy the moves'));
    await settle(tester);
    expect(clipboard, allOf(contains('[White "Cleo"]'), contains('1. d4 d5')));
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);

    clipboard = '8/8/8/3k4/8/3K4/8/Q7 b - - 0 1';
    await tester.tap(find.text('Paste'));
    await settle(tester);
    expect(find.byType(AnalysisScreen), findsOneWidget);
    // Opened and not touched, so nothing is kept.
    expect(await live(tester, () => app.database.watchAnalyses().first), isEmpty);
    await app.close(tester);
  });

  testWidgets('where games run out the engine takes over', (tester) async {
    final app = TestApp(hub: engine());
    final tree = MoveTree.fromPgn('1. a4 h5 2. Ra3 Rh6 *')!;
    await app.pump(
      tester,
      home: AnalysisScreen(tree: tree, at: tree.start.last, panel: AnalysisPanel.openings),
    );
    await settle(tester);
    expect(find.textContaining('Too few games reach this position'), findsOneWidget);
    expect(app.hub.looks, 1);
    // Its lines can be played like the moves of the statistics.
    await tester.tap(find.textContaining('3. ').first);
    await settle(tester);
    expect(tree.start.last.path, hasLength(5));
    await app.close(tester);
  });

  for (final brightness in Brightness.values) {
    testWidgets('the panels in ${brightness.name} mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      final app = TestApp(courses: allCourses, hub: engine());
      final tree = game();
      await app.pump(
        tester,
        home: AnalysisScreen(
          tree: tree,
          at: tree.playAll(tree.start, ['e2e4', 'e7e5', 'g1f3', 'b8c6']),
        ),
      );
      await loadPieces(tester);
      await settle(tester);
      await picture(tester, 'analysis_moves_${brightness.name}');
      await panel(tester, 'Engine');
      await tester.tap(find.text('3'));
      await settle(tester);
      await picture(tester, 'analysis_engine_${brightness.name}');
      await panel(tester, 'Openings');
      await picture(tester, 'analysis_openings_${brightness.name}');
      await tester.pumpWidget(const SizedBox());
      await app.pump(tester, home: const PositionEditor());
      await settle(tester);
      await picture(tester, 'position_editor_${brightness.name}');
      await app.close(tester);
    });
  }

  testWidgets('moves, lines and statistics are easy to tap and read', (tester) async {
    final semantics = tester.ensureSemantics();
    final app = TestApp(courses: allCourses, hub: engine());
    for (final panel in AnalysisPanel.values) {
      final tree = game();
      await tester.pumpWidget(const SizedBox());
      await app.pump(
        tester,
        // So long that nothing has to scroll.
        size: const Size(390, 1500),
        home: AnalysisScreen(
          tree: tree,
          at: tree.playAll(tree.start, ['e2e4', 'e7e5', 'g1f3', 'b8c6']),
          panel: panel,
        ),
      );
      await settle(tester);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline), reason: panel.name);
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: panel.name);
      await expectLater(tester, meetsGuideline(textContrastGuideline), reason: panel.name);
    }
    semantics.dispose();
    await app.close(tester);
  });

  for (final (name, size, scale) in [
    ('a small phone with large text', const Size(320, 568), 1.6),
    ('a phone on its side', const Size(844, 390), 1.0),
    ('a tablet', const Size(1024, 1366), 1.0),
  ]) {
    testWidgets('analysing fits $name and is easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      Future<void> check(String what, {bool isCut = false}) async {
        await settle(tester);
        expect(tester.takeException(), isNull, reason: what);
        // Rows cut by the edge of a scrolled panel look too small to these checks.
        if (isCut) return;
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline), reason: what);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: what);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: what);
      }

      final app = TestApp(courses: allCourses, hub: engine());
      await app.pump(tester, size: size);
      await loadPieces(tester);
      await tester.tap(find.text('Analyse'));
      await check('the tab');
      await tester.tap(find.text('Set up a position'));
      await check('the editor');
      await tester.pageBack();
      await settle(tester);
      await tester.tap(find.text('Paste a game or a position'));
      await check('pasting');
      await tester.pumpWidget(const SizedBox());
      final tree = game();
      await app.pump(
        tester,
        size: size,
        home: AnalysisScreen(tree: tree, at: tree.start.last),
      );
      await check('the moves', isCut: true);
      for (final name in ['Engine', 'Openings']) {
        await tester.ensureVisible(find.text(name).last);
        await tester.tap(find.text(name).last);
        await check(name, isCut: true);
      }
      semantics.dispose();
      await app.close(tester);
    });
  }
}

class _ThreeLines extends FakeHub {
  @override
  Future<SearchResult> analyse({
    String? startFen,
    List<String> moves = const [],
    SearchLimit limit = const SearchLimit(),
    int lines = 1,
    void Function(List<EngineLine>)? onUpdate,
    SearchPriority priority = SearchPriority.coach,
    Cancellation? cancellation,
  }) async {
    if (startFen != null || moves.join(' ') != 'e2e4 e7e5 g1f3 b8c6') {
      return super.analyse(startFen: startFen, moves: moves, cancellation: cancellation);
    }
    looks++;
    const found = [
      EngineLine(
        rank: 1,
        depth: 21,
        score: Score.centipawns(32),
        moves: ['f1b5', 'a7a6', 'b5a4', 'g8f6', 'e1g1', 'f8e7', 'f1e1', 'b7b5'],
      ),
      EngineLine(
        rank: 2,
        depth: 21,
        score: Score.centipawns(24),
        moves: ['f1c4', 'f8c5', 'c2c3', 'g8f6', 'd2d3', 'a7a6', 'e1g1', 'd7d6'],
      ),
      EngineLine(
        rank: 3,
        depth: 20,
        score: Score.centipawns(11),
        moves: ['d2d4', 'e5d4', 'f3d4', 'g8f6', 'd4c6', 'b7c6', 'e4e5', 'd8e7'],
      ),
    ];
    return SearchResult(bestMove: 'f1b5', lines: found.take(lines).toList());
  }
}
