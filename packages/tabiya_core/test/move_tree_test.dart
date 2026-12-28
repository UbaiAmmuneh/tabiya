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
