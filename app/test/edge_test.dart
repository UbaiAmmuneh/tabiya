import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya/analyse/position_editor.dart';
import 'package:tabiya/ui/board.dart';
import 'package:tabiya_core/tabiya_core.dart' show passTurn;

import 'support.dart';

/// The board reaches the edge of a phone, where a finger that moves inwards means "go back".
void main() {
  final position = Chess.fromSetup(Setup.parseFen('4k3/8/8/8/8/8/P3P3/R3K2R w KQ - 0 1'));
  late TestApp app;
  late List<Move> played;
  late List<Square> tapped;

  setUp(() {
    app = TestApp();
    played = [];
    tapped = [];
  });

  /// Opens a screen with a board over another screen, so that there is something to go back to.
  Future<void> open(WidgetTester tester, Widget Function(BuildContext context) screen) async {
    await app.pump(
      tester,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () =>
              Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen(context))),
          child: const Text('Open'),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await settle(tester);
  }

  Widget page(ChessboardController board, {Side side = Side.white, bool isTapped = false}) =>
      Scaffold(
        body: Column(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: BoardView(
                controller: board,
                orientation: side,
                onMove: played.add,
                onSquare: isTapped ? tapped.add : null,
              ),
            ),
            const Expanded(child: Center(child: Text('Words'))),
          ],
        ),
      );

  ChessboardController board(Side player) {
    final shown = player == Side.white ? position : passTurn(position)!;
    final controller = ChessboardController(game: boardData(shown, player: player));
    addTearDown(controller.dispose);
    return controller;
  }

  /// Slides a finger the way people do, in small steps, starting at the very edge. Returns how far the
  /// screen came along, which looks as if it were about to leave.
  Future<double> slide(WidgetTester tester, Offset from, Offset by) async {
    final finger = await tester.startGesture(from);
    for (var i = 0; i < 20; i++) {
      await finger.moveBy(by / 20);
      await tester.pump(const Duration(milliseconds: 16));
    }
    final moved = tester.getTopLeft(find.byType(Scaffold).last).dx;
    await finger.up();
    await settle(tester);
    return moved;
  }

  final onIPhone = TargetPlatformVariant.only(TargetPlatform.iOS);

  testWidgets('a piece dragged from the edge moves, and the screen stays', (tester) async {
    await open(tester, (_) => page(board(Side.white)));
    final area = tester.getRect(find.byType(Chessboard));
    expect(area.left, 0);
    final square = area.width / 8;
    final moved = await slide(tester, Offset(3, area.bottom - square / 2), Offset(3 * square, 0));
    expect(moved, 0);
    expect(find.text('Words'), findsOneWidget);
    expect(played.map((m) => m.uci), ['a1d1']);
    await app.close(tester);
  }, variant: onIPhone);

  testWidgets('so does one of the h-file, seen from the other side', (tester) async {
    await open(tester, (_) => page(board(Side.black), side: Side.black));
    final area = tester.getRect(find.byType(Chessboard));
    // Nothing of Black's stands there. The finger only slips, and must not leave the game.
    final moved = await slide(tester, Offset(3, area.top + area.width / 16), const Offset(250, 0));
    expect(moved, 0);
    expect(find.text('Words'), findsOneWidget);
    await app.close(tester);
  }, variant: onIPhone);

  testWidgets('a pawn on the edge becomes a queen, even if the finger slips', (tester) async {
    final pawn = Chess.fromSetup(Setup.parseFen('4k3/P7/8/8/8/8/8/4K3 w - - 0 1'));
    final controller = ChessboardController(game: boardData(pawn, player: Side.white));
    addTearDown(controller.dispose);
    await open(tester, (_) => page(controller));
    final area = tester.getRect(find.byType(Chessboard));
    await tapSquare(tester, 'a7');
    await tapSquare(tester, 'a8');
    await settle(tester);
    expect(played, isEmpty);
    expect(await slide(tester, Offset(6, area.top + 24), const Offset(30, 0)), 0);
    expect(played.map((m) => m.uci), ['a7a8q']);
    await app.close(tester);
  }, variant: onIPhone);

  testWidgets('a tap on the edge that slips a little still counts', (tester) async {
    await open(tester, (_) => page(board(Side.white), isTapped: true));
    final area = tester.getRect(find.byType(Chessboard));
    final moved = await slide(tester, Offset(3, area.bottom - 20), const Offset(25, 0));
    expect(moved, 0);
    expect(find.text('Words'), findsOneWidget);
    expect(tapped, [Square.a1]);
    await app.close(tester);
  }, variant: onIPhone);

  testWidgets('beside the board the swipe still goes back', (tester) async {
    await open(tester, (_) => page(board(Side.white)));
    final area = tester.getRect(find.byType(Chessboard));
    final moved = await slide(tester, Offset(3, area.bottom + 60), const Offset(300, 0));
    expect(moved, greaterThan(200));
    expect(find.text('Words'), findsNothing);
    expect(find.text('Open'), findsOneWidget);
    await app.close(tester);
  }, variant: onIPhone);

  testWidgets('a piece can be dragged from the edge of the position editor', (tester) async {
    await open(tester, (_) => const PositionEditor());
    final area = tester.getRect(find.byType(ChessboardEditor));
    final square = area.width / 8;
    final from = Offset(area.left + 3, area.bottom - square / 2);
    expect(await slide(tester, from, Offset(3 * square, 0)), 0);
    expect(find.byType(ChessboardEditor), findsOneWidget);
    await app.close(tester);
  }, variant: onIPhone);

  testWidgets('Android is asked to leave the board alone, and only while it is there', (
    tester,
  ) async {
    final asked = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('tabiya/screen'),
      (call) async {
        if (call.method == 'keepTouches') asked.add(call.arguments);
        return null;
      },
    );
    await open(tester, (_) => page(board(Side.white)));
    // In the pixels of the phone, three for each point, and in halves, since each side has its own limit. A
    // row is 146 pixels high. The rook on a1 and the pawn on a2 come first, then the empty rows above.
    List<int> kept(int left, int right, List<int> rows) => [
      for (final row in rows) ...[
        left,
        (row * 146.25).round(),
        right,
        ((row + 1) * 146.25).round(),
      ],
    ];
    final areas = [
      ...kept(0, 585, [7, 6, 5, 4]),
      ...kept(585, 1170, [7, 6, 5, 4]),
    ];
    expect(asked, [areas]);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator).last);
    navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('Above'))));
    await settle(tester);
    expect(asked, hasLength(2));
    expect(asked.last, isNull);
    navigator.pop();
    await settle(tester);
    expect(asked.last, areas);
    navigator.pop();
    await settle(tester);
    expect(asked.last, isNull);
    expect(asked, hasLength(4));
    await app.close(tester);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('Android is asked for the rows where the own pieces stand', (tester) async {
    var asked = <int>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('tabiya/screen'),
      (call) async {
        if (call.method == 'keepTouches') asked = [...?(call.arguments as List?)?.cast<int>()];
        return null;
      },
    );

    /// The rows of the left side, from the top, in the order in which they were asked for.
    List<int> rows() => [
      for (var i = 0; i < asked.length; i += 4)
        if (asked[i] == 0) (asked[i + 1] / 146.25).round(),
    ];
    // White's rook on a8 and pawn on a6 can move, the pawn on a3 cannot. Black's pawn is not White's.
    final far = Chess.fromSetup(Setup.parseFen('R7/6k1/P7/8/p7/P7/8/4K3 w - - 0 1'));
    final controller = ChessboardController(game: boardData(far, player: Side.white));
    addTearDown(controller.dispose);
    await open(tester, (_) => page(controller));
    expect(rows(), [2, 0, 5, 7]);
    // Every move can change them.
    final next = far.play(Move.parse('a8a7')!);
    controller.updatePosition(boardData(next, player: Side.white));
    await settle(tester);
    expect(rows(), [5, 2, 1, 7]);
    await app.close(tester);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('a "back" that Android made out of a move is not one', (tester) async {
    await open(tester, (_) => page(board(Side.white)));
    final area = tester.getRect(find.byType(Chessboard));
    final finger = await tester.startGesture(Offset(3, area.top + 20));
    // Android takes the finger away, and says "back" when it leaves the glass. A slow phone has drawn
    // nothing in between.
    await finger.cancel();
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.text('Words'), findsOneWidget);
    // The next one is meant.
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.text('Words'), findsNothing);
    await app.close(tester);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
