import 'dart:ui' show Tristate;

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya/l10n/app_localizations.dart';
import 'package:tabiya/ui/board.dart';
import 'package:tabiya/ui/look.dart';
import 'package:tabiya/ui/theme.dart';
import 'package:tabiya/ui/type_move.dart';

import 'support.dart';

void main() {
  setUpAll(loadFonts);

  late ChessboardController board;
  late List<String> played;
  late List<String> sounds;
  setUp(() {
    board = ChessboardController(game: boardData(Chess.initial, player: Side.white));
    played = [];
    sounds = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('tabiya/sound'),
      (call) async {
        sounds.add('${call.arguments}'.split('/').last.split('.').first);
        return null;
      },
    );
  });
  tearDown(() => board.dispose());

  void show(Position position, {Side side = Side.white, NormalMove? lastMove}) =>
      board.updatePosition(boardData(position, player: side, lastMove: lastMove));

  Future<void> pump(
    WidgetTester tester, {
    bool hidePieces = false,
    void Function(Square)? onSquare,
    Set<Square> stars = const {},
    Look look = const Look(),
  }) => tester.pumpWidget(
    ProviderScope(
      overrides: <Override>[lookProvider.overrideWithValue(look)],
      child: MaterialApp(
        theme: buildTheme(Brightness.light),
        localizationsDelegates: Strings.localizationsDelegates,
        supportedLocales: Strings.supportedLocales,
        home: Scaffold(
          appBar: AppBar(
            actions: [
              TypeMoveButton(
                controller: board,
                onMove: (move) => played.add(move.uci),
                onSquare: onSquare,
              ),
            ],
          ),
          body: BoardView(
            controller: board,
            orientation: Side.white,
            onMove: (move) {
              played.add(move.uci);
              show(Chess.initial.play(move), lastMove: move as NormalMove);
            },
            hidePieces: hidePieces,
            onSquare: onSquare,
            stars: stars,
          ),
        ),
      ),
    ),
  );

  SemanticsNode square(String name) =>
      find.semantics.byPredicate((node) => node.identifier == 'square-$name').evaluate().single;
  String label(String name) => square(name).label;
  Future<void> doubleTap(WidgetTester tester, String name) async {
    tester.semantics.performAction(
      find.semantics.byPredicate((node) => node.identifier == 'square-$name'),
      SemanticsAction.tap,
    );
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('a screen reader hears every square and plays a move with two of them', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    expect(label('e2'), 'e2, White pawn');
    expect(label('e4'), 'e4, empty');
    expect(label('g8'), 'g8, Black knight');
    final squares = find.semantics
        .byPredicate((node) => node.identifier.startsWith('square-'))
        .evaluate();
    expect(squares, hasLength(64));

    await doubleTap(tester, 'e2');
    expect(square('e2').flagsCollection.isSelected, Tristate.isTrue);
    await doubleTap(tester, 'e2');
    expect(square('e2').flagsCollection.isSelected, isNot(Tristate.isTrue));
    expect(played, isEmpty);
    await doubleTap(tester, 'g1');
    await doubleTap(tester, 'f3');
    expect(played, ['g1f3']);
    expect(label('f3'), 'f3, White knight');
    semantics.dispose();
  });

  testWidgets('every move is read out but the one made on the board by hand', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    await doubleTap(tester, 'e2');
    await doubleTap(tester, 'e4');
    await tester.pump(const Duration(seconds: 1));
    expect(played, ['e2e4']);
    expect(find.semantics.byLabel(RegExp('from')).evaluate(), isEmpty);
    // The reply is shown while nobody may move, and the turn is handed over later.
    var position = Chess.initial.play(Move.parse('e2e4')!).play(Move.parse('d7d5')!);
    board.updatePosition(boardData(position, lastMove: Move.parse('d7d5')! as NormalMove));
    await tester.pump(const Duration(seconds: 1));
    show(position, lastMove: Move.parse('d7d5')! as NormalMove);
    await tester.pump(const Duration(seconds: 1));
    final spoken = find.semantics.byLabel('Black pawn from d7 to d5').evaluate().single;
    expect(spoken.flagsCollection.isLiveRegion, isTrue);
    // A lesson may make the learner's move itself. Nobody saw that by hand.
    position = position.play(Move.parse('e4d5')!);
    board.updatePosition(boardData(position, lastMove: Move.parse('e4d5')! as NormalMove));
    await tester.pump(const Duration(seconds: 1));
    expect(find.semantics.byLabel('White pawn from e4 to d5').evaluate(), hasLength(1));
    // A move that is taken back is not read as one.
    show(Chess.initial);
    await tester.pump(const Duration(seconds: 1));
    semantics.dispose();
  });

  testWidgets('the squares a chosen piece can go to say so', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    expect(square('e4').hint, isEmpty);
    await doubleTap(tester, 'e2');
    expect(square('e4').hint, 'The piece you chose can go here');
    expect(square('e3').hint, isNotEmpty);
    expect(square('e5').hint, isEmpty);
    await doubleTap(tester, 'e2');
    expect(square('e4').hint, isEmpty);
    semantics.dispose();
  });

  testWidgets('a pawn that becomes a new piece names the choices and the way back', (tester) async {
    final semantics = tester.ensureSemantics();
    final position = Chess.fromSetup(Setup.parseFen('7k/4P3/8/8/8/8/8/K7 w - - 0 1'));
    await pump(tester);
    show(position);
    await tester.pump();
    await doubleTap(tester, 'e7');
    await doubleTap(tester, 'e8');
    expect(find.semantics.byLabel('Queen').evaluate(), hasLength(1));
    tester.semantics.performAction(find.semantics.byLabel('Cancel'), SemanticsAction.tap);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.semantics.byLabel('Queen').evaluate(), isEmpty);
    expect(played, isEmpty);
    expect(label('e7'), 'e7, White pawn');
    semantics.dispose();
  });

  testWidgets('moves do not slide on a device that was told to move less', (tester) async {
    Future<Duration> speed(MediaQueryData media) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[lookProvider.overrideWithValue(const Look())],
          child: MaterialApp(
            theme: buildTheme(Brightness.light),
            localizationsDelegates: Strings.localizationsDelegates,
            home: MediaQuery(
              data: media,
              child: BoardView(controller: board, orientation: Side.white),
            ),
          ),
        ),
      );
      return tester.widget<Chessboard>(find.byType(Chessboard)).settings.animationDuration;
    }

    expect(await speed(const MediaQueryData()), isNot(Duration.zero));
    // Android has one switch for this, iOS another.
    expect(await speed(const MediaQueryData(disableAnimations: true)), Duration.zero);
    expect(await speed(const MediaQueryData(reduceMotion: true)), Duration.zero);
  });

  testWidgets('moves, captures and checks have their own sounds', (tester) async {
    await pump(tester);
    var position = Chess.initial;
    for (final uci in ['e2e4', 'd7d5', 'e4d5', 'd8d5', 'b1c3', 'd5e5']) {
      final move = Move.parse(uci)! as NormalMove;
      position = position.play(move) as Chess;
      show(position, lastMove: move);
      await tester.pump(const Duration(seconds: 1));
    }
    expect(sounds, ['move', 'move', 'capture', 'capture', 'move', 'check']);
    // Going back to an earlier position is not a move.
    show(Chess.initial);
    await tester.pump(const Duration(seconds: 1));
    expect(sounds, hasLength(6));
  });

  testWidgets('a board with hidden pieces gives none of them away', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, hidePieces: true);
    expect(label('e2'), 'e2');
    expect(find.semantics.byLabel(RegExp('pawn|knight|king|empty')).evaluate(), isEmpty);
    semantics.dispose();
  });

  testWidgets('a question about squares takes double taps and typed squares', (tester) async {
    final semantics = tester.ensureSemantics();
    final chosen = <Square>[];
    board.dispose();
    board = ChessboardController(game: boardData(Chess.initial));
    await pump(
      tester,
      onSquare: chosen.add,
      stars: {Square.d5},
      look: const Look(typesMoves: true),
    );
    expect(label('d5'), 'd5, with a star');
    await doubleTap(tester, 'd5');
    expect(chosen, [Square.d5]);
    await tapSquare(tester, 'c6');
    expect(chosen, [Square.d5, Square.c6]);

    await tester.tap(find.byTooltip('Type a square'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'j9');
    await tester.tap(find.text('Choose it'));
    await tester.pump();
    expect(find.text('That is not a square.'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'E4');
    await tester.tap(find.text('Choose it'));
    await tester.pumpAndSettle();
    expect(chosen.last, Square.e4);
    expect(find.byType(TextField), findsNothing);
    semantics.dispose();
  });

  testWidgets('a move can be typed when the setting asks for it, and only a legal one', (
    tester,
  ) async {
    await pump(tester);
    expect(find.byTooltip('Type a move'), findsNothing);
    await pump(tester, look: const Look(typesMoves: true));
    await tester.tap(find.byTooltip('Type a move'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Nf6');
    await tester.tap(find.text('Play it'));
    await tester.pump();
    expect(
      find.text('That is not a move here, or more than one piece could make it.'),
      findsOneWidget,
    );
    expect(played, isEmpty);
    await tester.enterText(find.byType(TextField), 'knight f3');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(played, ['g1f3']);
  });
}
