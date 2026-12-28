import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// The screens for playing, as pictures and in sizes that are hard to fit.
///
/// After an intended change, look at the new pictures and then run
/// `flutter test --update-goldens test/play_screens_test.dart`.
void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  PositionEval eval(int centipawns, String line) =>
      PositionEval(Score.centipawns(centipawns), line.split(' '));

  /// An Italian Game in which the learner gives a knight away with 4. Nxe5.
  const bot = {1: 'e7e5', 3: 'b8c6', 5: 'g8f6', 7: 'c6e5'};
  const lines = [
    'e2e4 e7e5',
    'e7e5 g1f3',
    'g1f3 b8c6',
    'b8c6 f1c4',
    'f1c4 g8f6',
    'g8f6 d2d3',
    'd2d3 f8c5 c2c3',
    'c6e5 c4b3 f8c5',
    'c4b3 f8c5',
  ];
  const scores = [30, -25, 30, -25, 30, -20, 25, 320, -310];
  FakeHub hub() => FakeHub(
    bot: (moves) => bot[moves.length],
    eval: (moves) => eval(scores[moves.length], lines[moves.length]),
  );

  /// Games from the days before, a rating, a mistake to solve and a game that is not over.
  Future<void> remember(TestApp app) async {
    final store = app.database;
    Future<void> game(
      int daysAgo,
      int level,
      Side side,
      String moves,
      String opening,
      GameResult result,
    ) async {
      final at = app.now.subtract(Duration(days: daysAgo));
      final game = await store.startGame(
        GameSetup(level: level, side: side, withCoach: false),
        learner: side,
        now: at,
      );
      await store.saveMoves(game.id, moves.split(' '), now: at);
      await store.finishGame(
        game.id,
        result,
        opening: opening,
        opponent: botLevels[level - 1].rating,
      );
    }

    await game(
      6,
      2,
      Side.white,
      'e2e4 e7e5 d1h5 b8c6 f1c4 g8f6 h5f7',
      'Bishop\'s Opening',
      const GameResult(GameEnding.checkmate, winner: Side.white),
    );
    await game(
      3,
      4,
      Side.black,
      'e2e4 c7c5 g1f3 d7d6 d2d4 c5d4 f3d4 g8f6 b1c3 a7a6',
      'Sicilian Defense: Najdorf Variation',
      const GameResult(GameEnding.resignation, winner: Side.white),
    );
    await game(
      1,
      3,
      Side.black,
      'd2d4 g8f6 c2c4 e7e6 b1c3 f8b4',
      'Nimzo-Indian Defense',
      const GameResult(GameEnding.agreement),
    );
    final open = await store.startGame(
      const GameSetup(level: 6),
      learner: Side.black,
      now: app.now.subtract(const Duration(hours: 2)),
    );
    await store.saveMoves(open.id, [
      'd2d4',
      'd7d5',
      'c2c4',
    ], now: app.now.subtract(const Duration(hours: 2)));
  }

  /// Goes through every screen for playing and calls [see] on each.
  Future<void> journey(
    WidgetTester tester,
    Future<void> Function(String name) see, {
    Size size = const Size(390, 844),
    TextDirection direction = TextDirection.ltr,
  }) async {
    final app = TestApp(courses: allCourses, hub: hub());
    await tester.runAsync(() => remember(app));
    await app.pump(tester, size: size, direction: direction);
    await tester.runAsync(
      () => ChessgroundImages.instance.loadAll(PieceSet.cburnettAssets, devicePixelRatio: 3),
    );
    await settle(tester);

    /// Small screens show some buttons without their words.
    Future<void> tap(String text) async {
      final short = find.byTooltip(text);
      if (find.text(text).evaluate().isEmpty && short.evaluate().isNotEmpty) {
        await tester.ensureVisible(short);
        await tester.pump();
        await tester.tap(short);
      } else {
        await tapText(tester, text);
      }
      await settle(tester);
    }

    Future<void> close() async {
      await tester.tap(find.byTooltip('Close'));
      await settle(tester);
    }

    await tap('Play');
    await see('play');
    await tap('Any opening');
    await see('play_openings');
    await tap('Italian Game');
    await see('play_italian');
    await tap('Two players');
    await see('play_two');
    await tap('Custom');
    await see('play_clock');
    await tap('Use this clock');
    await tester.pageBack();
    await settle(tester);

    // Openings are kept for the next game, so the rest is a game from the first move.
    await tap('Italian Game');
    await tap('Any opening');
    await tap('White');
    await tap('Start the game');
    for (final move in ['e2e4', 'g1f3', 'f1c4']) {
      await tapMove(tester, move);
      await settle(tester);
    }
    await see('game');
    await tap('Hint');
    await tap('Hint');
    await tap('Hint');
    await see('game_hint');
    await tapMove(tester, 'f3e5');
    await settle(tester);
    await see('game_warning');
    await tap('Play it anyway');
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await see('game_menu');
    await tap('Resign');
    await see('game_resign');
    await tap('Resign');
    await see('game_over');
    await tap('Review the game');
    await see('review');
    await tap('Solve them');
    await see('mistake_ask');
    await tapMove(tester, 'f3e5');
    await settle(tester);
    await see('mistake_wrong');
    await tap('Show the answer');
    await see('mistake_shown');
    await tapMove(tester, 'd2d3');
    await settle(tester);
    await see('mistake_solved');
    await tap('Finish');
    await see('mistake_done');
    await tap('Finish');
    await close();
    await tap('Your games');
    await see('games');
    await app.close(tester);
  }

  for (final brightness in Brightness.values) {
    testWidgets('playing in ${brightness.name} mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      await journey(
        tester,
        (name) => expectLater(
          find.byType(WidgetsApp),
          matchesGoldenFile('screens/${name}_${brightness.name}.png'),
        ),
      );
    });
  }

  for (final (name, size, scale) in [
    ('a small phone with large text', const Size(320, 568), 1.6),
    ('a phone on its side', const Size(844, 390), 1.0),
    ('a tablet', const Size(1024, 1366), 1.0),
  ]) {
    testWidgets('every screen for playing fits $name and is easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      await journey(tester, size: size, (screen) async {
        expect(tester.takeException(), isNull, reason: screen);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline), reason: screen);
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline), reason: screen);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: screen);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: screen);
      });
      semantics.dispose();
    });
  }
}
