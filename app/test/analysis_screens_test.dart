import 'dart:async';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart' hide Evaluation;
import 'package:tabiya/analyse/analysis_screen.dart';
import 'package:tabiya/analyse/analysis_store.dart';
import 'package:tabiya/analyse/position_editor.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya/play/review_screen.dart';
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

  /// Taps a square of the editor's board.
  Future<void> put(WidgetTester tester, String square) async {
    final board = tester.getRect(find.byType(ChessboardEditor));
    final size = board.width / 8;
    final (file, rank) = (square.codeUnitAt(0) - 97, int.parse(square[1]) - 1);
    await tester.tapAt(board.topLeft + Offset((file + 0.5) * size, (7.5 - rank) * size));
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> brush(WidgetTester tester, String name) async {
    await tester.ensureVisible(find.bySemanticsLabel(name));
    await tester.tap(find.bySemanticsLabel(name));
    await tester.pump();
  }

  /// Sends the app to the background, or brings it back.
  Future<void> move(WidgetTester tester, {required bool away}) async {
    const way = [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused];
    for (final state in away ? way : [...way.reversed.skip(1), AppLifecycleState.resumed]) {
      tester.binding.handleAppLifecycleStateChanged(state);
      await tester.pump();
    }
    await settle(tester);
  }

  /// Lets every tap on "Paste" find this text.
  void Function(String) clipboard(WidgetTester tester) {
    var held = '';
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async => call.method == 'Clipboard.getData' ? {'text': held} : null,
    );
    addTearDown(() => messenger.setMockMethodCallHandler(SystemChannels.platform, null));
    return (text) => held = text;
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
    await tester.ensureVisible(find.text('Empty board'));
    await tester.tap(find.text('Empty board'));
    await tester.pump();
    expect(find.text('Each side needs one king.'), findsOneWidget);
    await brush(tester, 'White king');
    await put(tester, 'e1');
    // The king moves, it does not become two.
    await put(tester, 'd3');
    await brush(tester, 'Black king');
    await put(tester, 'd5');
    await brush(tester, 'White queen');
    await put(tester, 'a5');
    expect(find.textContaining('Black is in check'), findsOneWidget);
    // A second tap takes the piece away.
    await put(tester, 'a5');
    await put(tester, 'a1');
    expect(find.textContaining('in check'), findsNothing);
    await tester.tap(find.text('Analyse this position'));
    await settle(tester);
    expect(find.byType(AnalysisScreen), findsOneWidget);
    final board = tester.widget<Chessboard>(find.byType(Chessboard));
    expect(board.controller.fen, startsWith('8/8/8/3k4/8/3K4/8/Q7'));
    await app.close(tester);
  });

  testWidgets('a position that would end the engine cannot be opened, and is told why', (
    tester,
  ) async {
    final app = TestApp(hub: engine());
    await app.pump(tester, home: const PositionEditor());
    await settle(tester);
    // A ninth pawn beside the eight that are there.
    await put(tester, 'd3');
    expect(find.text('White has more than eight pawns.'), findsOneWidget);
    await tester.tap(find.text('Analyse this position'));
    await settle(tester);
    expect(find.byType(AnalysisScreen), findsNothing);
    expect(app.hub.looks, 0);
    // The third knight needs a pawn that has become it.
    await put(tester, 'd3');
    await brush(tester, 'Black knight');
    await put(tester, 'e5');
    expect(find.textContaining('Black has more pieces than a game allows.'), findsOneWidget);
    await brush(tester, 'Take pieces away');
    await put(tester, 'a7');
    expect(find.textContaining('more pieces than'), findsNothing);
    await tester.tap(find.text('Analyse this position'));
    await settle(tester);
    expect(find.byType(AnalysisScreen), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('an analysis that cannot be read can be deleted', (tester) async {
    final app = TestApp();
    await live(
      tester,
      () => app.database.saveAnalysis(
        id: null,
        pgn: '*',
        title: 'Nothing in it',
        opening: null,
        now: app.now,
      ),
    );
    await app.pump(tester);
    await tester.tap(find.text('Analyse'));
    await settle(tester);
    await tester.tap(find.text('Nothing in it'));
    await settle(tester);
    expect(find.textContaining('cannot be read'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await settle(tester);
    expect(find.text('Nothing in it'), findsOneWidget);
    await tester.tap(find.text('Nothing in it'));
    await settle(tester);
    await tester.tap(find.text('Delete'));
    await settle(tester);
    expect(find.text('Nothing in it'), findsNothing);
    expect(await live(tester, () => app.database.watchAnalyses().first), isEmpty);
    await app.close(tester);
  });

  group('the engine on the board stops', () {
    /// Opens the board above the app, with a search that does not end by itself.
    Future<(TestApp, _Searches)> open(WidgetTester tester) async {
      final hub = _Searches()..gate = Completer<void>();
      final app = TestApp(hub: hub);
      await app.pump(tester);
      unawaited(
        openAnalysis(
          tester.element(find.text('Openings')),
          moves: ['e2e4', 'e7e5'],
          panel: AnalysisPanel.engine,
        ),
      );
      await settle(tester);
      expect(hub.running, [SearchPriority.hint]);
      return (app, hub);
    }

    Future<void> end(WidgetTester tester, TestApp app, _Searches hub) async {
      hub.gate!.complete();
      await settle(tester);
      await app.close(tester);
    }

    testWidgets('while the app is away', (tester) async {
      final (app, hub) = await open(tester);
      await move(tester, away: true);
      expect(hub.running, isEmpty);
      await move(tester, away: false);
      expect(hub.running, hasLength(1));
      await end(tester, app, hub);
    });

    testWidgets('while another page is on top, wherever the app has been meanwhile', (
      tester,
    ) async {
      final (app, hub) = await open(tester);
      await tester.tap(find.byTooltip('More'));
      await settle(tester);
      await tester.tap(find.text('Play from here'));
      await settle(tester);
      expect(hub.running, isEmpty);
      await move(tester, away: true);
      await move(tester, away: false);
      expect(hub.running, isEmpty, reason: 'the other page is still there');
      await tester.pageBack();
      await settle(tester);
      expect(hub.running, hasLength(1));
      await end(tester, app, hub);
    });

    testWidgets('when it is closed', (tester) async {
      final (app, hub) = await open(tester);
      await tester.tap(find.byTooltip('Close'));
      await settle(tester);
      expect(find.byType(AnalysisScreen), findsNothing);
      expect(hub.running, isEmpty);
      await end(tester, app, hub);
    });
  });

  testWidgets('a review waits under the analysis board, wherever the app has been meanwhile', (
    tester,
  ) async {
    final hub = _Searches()..gate = Completer<void>();
    final app = TestApp(hub: hub);
    final saved = await live(tester, () async {
      final game = await app.database.startGame(
        const GameSetup(side: Side.white),
        learner: Side.white,
        now: app.now,
      );
      await app.database.saveMoves(game.id, ['e2e4', 'e7e5', 'g1f3'], now: app.now);
      return app.database.finishGame(
        game.id,
        const GameResult(GameEnding.resignation, winner: Side.black),
      );
    });
    await app.pump(tester, home: ReviewScreen(saved: saved));
    // What was found before is read from the database first.
    await live(tester, () => Future<void>.delayed(const Duration(milliseconds: 20)));
    await settle(tester);
    expect(hub.running, [SearchPriority.review]);
    await tester.tap(find.byTooltip('Analyse'));
    await settle(tester);
    expect(find.byType(AnalysisScreen), findsOneWidget);
    expect(hub.running, isEmpty);
    // The search that was given up has ended, as it does with a real engine.
    hub.gate!.complete();
    hub.gate = Completer<void>();
    await settle(tester);
    await move(tester, away: true);
    await move(tester, away: false);
    await live(tester, () => Future<void>.delayed(const Duration(milliseconds: 20)));
    await settle(tester);
    expect(hub.running, isEmpty, reason: 'the board is still on top');
    await tester.tap(find.byTooltip('Close').last);
    await settle(tester);
    await live(tester, () => Future<void>.delayed(const Duration(milliseconds: 20)));
    await settle(tester);
    expect(hub.running, [SearchPriority.review]);
    hub.gate!.complete();
    await settle(tester);
    await app.close(tester);
  });

  testWidgets('a pasted game that is opened again goes on where it was left', (tester) async {
    final app = TestApp();
    clipboard(tester)(
      '[White "Anna"]\n[Black "Ben"]\n\n1. e4 e5 *\n\n[White "Cleo"]\n[Black "Dan"]\n\n1. d4 d5 *',
    );
    await app.pump(tester);
    await tester.tap(find.text('Analyse'));
    await settle(tester);
    await tester.tap(find.text('Paste a game or a position'));
    await settle(tester);
    await tester.tap(find.text('Paste'));
    await settle(tester);

    Future<void> playInFirst(String uci) async {
      await tester.tap(find.text('Anna against Ben'));
      await settle(tester);
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byTooltip('Forward one move'));
        await tester.pump(const Duration(milliseconds: 400));
      }
      await tapMove(tester, uci);
      await settle(tester);
    }

    Future<List<String>> rows() async => [
      for (final row in await live(tester, () => app.database.watchAnalyses().first))
        row.pgn.trim().split('\n').last,
    ];

    Future<void> leave() async {
      await tester.tap(find.byTooltip('Close'));
      await settle(tester);
    }

    await playInFirst('g1f3');
    await leave();
    await playInFirst('f1c4');
    await leave();
    expect(await rows(), ['1. e4 e5 2. Nf3 ( 2. Bc4 ) *']);
    // Reading the same text again changes nothing.
    await tester.tap(find.text('Open'));
    await settle(tester);
    await playInFirst('b1c3');
    expect(await rows(), ['1. e4 e5 2. Nf3 ( 2. Bc4 ) ( 2. Nc3 ) *']);
    // Once it is deleted there is no row to go on with, so the next change makes one.
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await tester.tap(find.text('Delete this analysis'));
    await settle(tester);
    await tester.tap(find.text('Delete'));
    await settle(tester);
    expect(await rows(), isEmpty);
    await playInFirst('d2d4');
    expect(await rows(), hasLength(1));
    await app.close(tester);
  });

  testWidgets('a long text is read beside the screen, and the button says so', (tester) async {
    final app = TestApp();
    final copy = clipboard(tester);
    final games = [
      for (var i = 1; i <= 400; i++) '[White "Player $i"]\n[Black "Other"]\n\n1. e4 e5 2. Nf3 *',
    ].join('\n\n');
    copy(games);
    expect(games.length, greaterThan(20000));
    await app.pump(tester);
    await tester.tap(find.text('Analyse'));
    await settle(tester);
    await tester.tap(find.text('Paste a game or a position'));
    await settle(tester);
    await tester.tap(find.text('Paste'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Reading'), findsOneWidget);
    expect(find.text('Open'), findsNothing);
    for (var i = 0; i < 100 && find.text('Reading').evaluate().isNotEmpty; i++) {
      await live(tester, () => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
    expect(find.text('Open'), findsOneWidget);
    expect(find.text('400 games. Choose one.'), findsOneWidget);
    await tester.ensureVisible(find.text('Player 1 against Other'));
    await tester.tap(find.text('Player 1 against Other'));
    await settle(tester);
    expect(find.text('1. e4'), findsOneWidget);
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
      // The pieces to choose from are pictures of their own, which load in real time.
      final images = find.byType(Image).evaluate().toList();
      await tester.runAsync(
        () => Future.wait([
          for (final image in images) precacheImage((image.widget as Image).image, image),
        ]),
      );
      await tester.pump();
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
      await expectLater(tester, meetsGuideline(androidTapTargets), reason: panel.name);
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: panel.name);
      await expectLater(tester, meetsGuideline(textContrastGuideline), reason: panel.name);
    }
    semantics.dispose();
    await app.close(tester);
  });

  for (final (name, size, scale) in trySizes) {
    testWidgets('analysing fits $name and is easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      Future<void> check(String what, {bool isCut = false}) async {
        await settle(tester);
        expect(tester.takeException(), isNull, reason: what);
        // Rows cut by the edge of a scrolled panel look too small to these checks.
        if (isCut) return;
        await expectLater(tester, meetsGuideline(androidTapTargets), reason: what);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: what);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: what);
      }

      final app = TestApp(courses: allCourses, hub: engine());
      await app.pump(tester, size: size);
      await loadPieces(tester);
      await tester.tap(find.text('Analyse'));
      await check('the tab');
      await tapText(tester, 'Set up a position');
      await check('the editor');
      await tester.pageBack();
      await settle(tester);
      await tapText(tester, 'Paste a game or a position');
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

/// Remembers every search, to tell which of them are still wanted.
class _Searches extends FakeHub {
  final _all = <(SearchPriority, Cancellation)>[];

  List<SearchPriority> get running => [
    for (final (priority, cancellation) in _all)
      if (!cancellation.isCancelled) priority,
  ];

  @override
  Future<SearchResult> analyse({
    String? startFen,
    List<String> moves = const [],
    SearchLimit limit = const SearchLimit(),
    int lines = 1,
    void Function(List<EngineLine>)? onUpdate,
    SearchPriority priority = SearchPriority.coach,
    Cancellation? cancellation,
  }) {
    _all.add((priority, cancellation!));
    return super.analyse(startFen: startFen, moves: moves, cancellation: cancellation);
  }
}
