import 'package:tabiya_content/words.dart';
import 'package:test/test.dart';

void main() {
  test('lines keep their numbers when others come and go', () {
    final files = {
      'common': {1: 'Castle.', 2: 'Take back.'},
      'italian': {1: 'Aim at f7.', 2: 'Old.', 3: 'Guard e4.'},
    };
    final now = addLines(files, {
      'gambit': {'Castle.', 'New in both.', 'Take back.'},
      'italian': {'Aim at f7.', 'New in both.', 'Guard e4.', 'New.'},
    });
    expect(now['common'], {1: 'Castle.', 2: 'Take back.'});
    expect(now['italian'], {1: 'Aim at f7.', 3: 'Guard e4.', 4: 'New.'});
    expect(now['gambit'], {1: 'New in both.'});
  });

  test('moves have to stay, in any order', () {
    expect(checkWords('After 4...Qg5! take on g2.', 'Schlag auf g2 nach 4...Qg5!'), isNull);
    expect(checkWords('Play Nf3.', 'Spiele Sf3.'), contains('differ'));
    expect(checkWords('Guard e4.', 'Decke e5.'), contains('differ'));
    expect(checkWords('Guard e4.', 'Decke "e4".'), contains('holds'));
  });

  test('only words count as words', () {
    expect(withoutMoves('5...dxc4 6. O-O, c4 und Nbd7+').trim(), isNot(contains('dx')));
    expect(withoutMoves('Play dxc4.').contains('Play'), isTrue);
  });

  test('a move keeps its direction in a sentence that is read from right to left', () {
    expect(holdMoves('אחרי 4...Qg5! 5. Nxf7 טוב'), 'אחרי \u20664...Qg5! 5. Nxf7\u2069 טוב');
  });
}
