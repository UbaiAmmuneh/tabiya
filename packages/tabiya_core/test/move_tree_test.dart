import 'dart:math';

import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  Move move(String uci) => Move.parse(uci)!;
  List<String> names(Iterable<MoveNode> nodes) => [for (final node in nodes) node.san];

  test('playing a move twice goes to the same place, another one branches', () {
    final tree = MoveTree();
    final e4 = tree.play(tree.start, move('e2e4'))!;
    expect(tree.play(tree.start, move('e2e4')), same(e4));
    final d4 = tree.play(tree.start, move('d2d4'))!;
    expect(names(tree.start.children), ['e4', 'd4']);
    expect(d4.isMain, isFalse);
    expect(tree.play(e4, move('e2e4')), isNull);
    expect(e4.numbered, '1. e4');
    expect(tree.play(e4, move('c7c5'))!.numbered, '1... c5');
  });

  test('both ways to write castling are one move', () {
    final tree = MoveTree();
    final end = tree.playAll(tree.start, ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1c4', 'f8c5']);
    final castled = tree.play(end, move('e1g1'))!;
    expect(castled.san, 'O-O');
    expect(castled.uci, 'e1g1');
    expect(tree.play(end, move('e1h1')), same(castled));
  });

  test('a side line becomes the main line, and a line can be taken out', () {
    final tree = MoveTree.fromPgn('1. e4 e5 (1... c5 2. Nf3 (2. c3 d5) 2... d6) 2. Nf3 *')!;
    final d5 = tree.start.all.firstWhere((n) => n.san == 'd5');
    expect(d5.isMain, isFalse);
    tree.promote(d5);
    expect(names(tree.start.last.path), ['e4', 'c5', 'c3', 'd5']);
    expect(d5.isMain, isTrue);
    final before = tree.remove(d5.parent!);
    expect(before.san, 'c5');
    expect(names(tree.start.last.path), ['e4', 'c5', 'Nf3', 'd6']);
    expect([for (final line in tree.lines) names(line).join(' ')], ['e4 c5 Nf3 d6', 'e4 e5 Nf3']);
  });

  test('a file keeps its lines, comments, signs, arrows and headers', () {
    const text = '''
[White "Someone"]
[Black "Somebody \\"Bob\\" Else"]

{ How it began. } 1. e4 { The best. [%cal Ge2e4] } e5?! ( { Better: } 1... c5 \$1 2. Nf3 ) 2. Nf3 Nc6 *
''';
    void check(MoveTree tree) {
      expect(tree.headers['Black'], 'Somebody "Bob" Else');
      expect(tree.start.comment, 'How it began.');
      final e4 = tree.start.next!;
      expect(e4.comment, 'The best.');
      expect(e4.shapes, hasLength(1));
      expect(e4.children[0].sign, MoveSign.doubtful);
      expect(e4.children[1].sign, MoveSign.good);
      expect(e4.children[1].comment, 'Better:');
      expect(tree.lines, hasLength(2));
      expect(tree.isCutShort, isFalse);
    }

    final tree = MoveTree.fromPgn(text)!;
    check(tree);
    check(MoveTree.fromPgn(tree.toPgn())!);
    expect(MoveTree.fromPgn(tree.toPgn())!.toPgn(), tree.toPgn());
  });

  test('a start position is kept', () {
    const fen = '4k3/8/8/8/8/8/4P3/4K3 b - - 0 12';
    final tree = MoveTree(startFen: fen);
    final node = tree.playAll(tree.start, ['e8e7', 'e2e4']);
    expect(node.path.first.numbered, '12... Ke7');
    expect(node.numbered, '13. e4');
    final again = MoveTree.fromPgn(tree.toPgn())!;
    expect(again.startFen, fen);
    expect(names(again.start.last.path), ['Ke7', 'e4']);
    expect(MoveTree(startFen: Chess.initial.fen).startFen, isNull);
  });

  test('text that is not chess never throws', () {
    for (final text in ['', 'hello', '[Event "x"]', '1. e9 zz', '((((', '{ open', r'$$$ 5... )']) {
      expect(MoveTree.fromPgn(text), isNull, reason: text);
    }
    final broken = MoveTree.fromPgn('1. e4 e5 2. Ke4 Nc6')!;
    expect(names(broken.start.last.path), ['e4', 'e5']);
    expect(broken.isCutShort, isTrue);
    expect(MoveTree.fromPgn('[FEN "nonsense"]\n\n1. e4 *'), isNull);
    expect(MoveTree.fromPgn('[Variant "Atomic"]\n\n1. e4 *'), isNull);
  });

  test('a move that cannot be read ends its line like one that does not fit', () {
    // dartchess throws at these instead of saying that they are no moves.
    for (final text in ['1. e4 d5 2. xd5 *', '1. e4 d5 2. xd5 Qxd5 3. Nc3 *']) {
      final tree = MoveTree.fromPgn(text)!;
      expect(names(tree.start.last.path), ['e4', 'd5'], reason: text);
      expect(tree.isCutShort, isTrue, reason: text);
    }
  });

  test('damaged text never throws, wherever it is read', () {
    const good =
        '[Event "A \\"B\\" C"]\n[FEN "8/8/8/3k4/8/3K4/8/Q7 w - - 0 1"]\n\n'
        '1. Qa5+ {x [%csl Ga1][%cal Ra1h8]} (1. Qb1 \$3 (1. Qc1 Ke5)) 1... Kd6 2. Qb4+! Kc7 *\n\n'
        '[White "B"]\n\n1. e4 d5 2. exd5 (2. f4 exf4 {}) 2... Nc6 3. Bb5 a6 1-0\n';
    const junk = '{}()[];%\$"\\ \n/&x1.eN#+=O-@\u0000';
    const moves = ['Nf3', 'exd5', 'O-O', 'knight f3', 'e2 to e4', 'e7e8q', 'bxc3', 'N1d2', 'a8=Q'];
    final random = Random(7);
    String damage(String text) {
      final codes = text.codeUnits.toList();
      for (var n = 0; n <= random.nextInt(6); n++) {
        final at = random.nextInt(codes.length + 1);
        final other = junk.codeUnitAt(random.nextInt(junk.length));
        switch (random.nextInt(3)) {
          case 0 when at < codes.length:
            codes.removeAt(at);
          case 1 when at < codes.length:
            codes[at] = other;
          default:
            codes.insert(at, other);
        }
      }
      return String.fromCharCodes(codes);
    }

    for (var i = 0; i < 3000; i++) {
      final text = damage(good);
      for (final tree in MoveTree.allFromPgn(text)) {
        // What was read can be written, and read again.
        final again = MoveTree.fromPgn(tree.toPgn());
        expect(again?.start.all.length, tree.start.all.length, reason: text);
      }
      final fen = damage('r3k2r/pppq1ppp/8/3pP3/8/8/PPP2PPP/R3K2R w KQkq d6 0 1');
      if (readFen(fen) case final read?) expect(readFen(read), read, reason: fen);
      final typed = damage(moves[i % moves.length]);
      readTypedMove(Chess.initial, typed, words: const {'knight': Role.knight});
      if (readMove(typed) case final move?) MoveTree().play(MoveTree().start, move);
    }
  });

  test('whatever is typed in a comment comes back unchanged', () {
    String? kept(String comment, {List<PgnCommentShape> shapes = const []}) {
      final tree = MoveTree();
      tree.play(tree.start, move('e2e4'))!
        ..comment = comment
        ..shapes = shapes;
      tree.play(tree.start, move('d2d4'));
      tree.start.comment = comment;
      final games = MoveTree.allFromPgn(tree.toPgn());
      expect(games, hasLength(1), reason: comment);
      final again = games.single.start;
      expect(names(again.children), ['e4', 'd4'], reason: comment);
      expect(again.next!.shapes, shapes, reason: comment);
      expect(again.comment, again.next!.comment);
      return again.next!.comment;
    }

    const arrow = PgnCommentShape(color: CommentShapeColor.green, from: Square.e2, to: Square.e4);
    for (final comment in [
      'A set {e4, d4} of moves}',
      '}',
      'See [%cal Ge2e4] and [%x y] here',
      '[%clk 0:01:00]',
      '[%',
      'one\n\n[Event "x"]\n\n1. d4',
      'written as &#125; or &#38;#125; or &#91;%',
      '1. e4 e5 (2. Nf3) ; \$1 * "x" \\ & # 100%',
    ]) {
      expect(kept(comment), comment);
      expect(kept(comment, shapes: [arrow]), comment);
    }
    final random = Random(3);
    const signs = '{}[]%&#;\n 1239x5)(';
    for (var i = 0; i < 3000; i++) {
      final comment = [
        for (var n = 0; n < 12; n++) signs[random.nextInt(signs.length)],
      ].join().trim();
      expect(kept(comment), comment);
    }
    // Other programs see their own commands as before.
    final tree = MoveTree()..start.comment = 'Plain [text]';
    expect(tree.toPgn(), contains('{ Plain [text] }'));
  });

  test('a file with several games gives several trees', () {
    final trees = MoveTree.allFromPgn('[White "A"]\n\n1. e4 e5 *\n\n[White "B"]\n\n1. d4 *\n');
    expect([for (final tree in trees) tree.headers['White']], ['A', 'B']);
  });

  test('a very long game with many branches is read without running out of stack', () {
    final tree = MoveTree();
    var node = tree.start;
    for (var i = 0; i < 1500; i++) {
      node = tree.playAll(node, [
        const ['g1f3', 'g8f6', 'f3g1', 'f6g8'][i % 4],
      ]);
    }
    final again = MoveTree.fromPgn(tree.toPgn())!;
    expect(again.start.last.path, hasLength(1500));
  });
}
