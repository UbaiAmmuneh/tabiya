import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/src/lesson.dart';
import 'package:tabiya_core/src/lesson_parser.dart';
import 'package:test/test.dart';

const _say = '## say\nfen: 8/8/8/3R4/8/8/8/K6k w - - 0 1\ntext: A rook moves in straight lines.\n';

/// A file with one lesson, whose first step is [step] and the rest is known to be fine.
LessonParseResult _with(String step) => parseLessons(
  'group: test | Test | Only for this test.\n\n# test-one | One\ngoal: Try it.\n\n$step\n\n'
  '${_say * 3}\n## tap\nfen: 8/8/8/3R4/8/8/8/8 w - - 0 1\nask: Tap them.\nsquares: moves d5\n'
  'done: Right.\n',
);

T _first<T extends LessonStep>(String step) {
  final result = _with(step);
  expect(result.issues, isEmpty);
  return result.group!.lessons.single.steps.first as T;
}

String _problems(String step) => _with(step).issues.join('\n');

void main() {
  test('reads what a step says and draws', () {
    final step = _first<SayStep>(
      '## say\nfen: 8/8/8/3R4/8/8/8/K6k w - - 0 1\ntext: A rook moves\n  as far as it likes.\n'
      'fact: attacks:d5-d8,h5\n// a note\ndraw: Gd5d8 Rd5',
    );
    expect(step.text, 'A rook moves as far as it likes.');
    expect(step.shapes, hasLength(2));
    expect(step.position, isNotNull);
  });

  test('a false fact or an impossible move in a text is a problem', () {
    const fen = 'fen: 8/8/8/3R4/8/8/8/K6k w - - 0 1';
    expect(_problems('## say\n$fen\ntext: Fine.\nfact: attacks:d5-e6'), contains('is not true'));
    expect(_problems('## say\n$fen\ntext: Now 1. Rd9 wins.'), isEmpty, reason: 'd9 is no square');
    expect(_problems('## say\n$fen\ntext: Now 1. Re6 wins.'), contains('cannot be played'));
    expect(_problems('## say\n$fen\ntxt: Fine.'), contains('does not belong'));
  });

  test('a do step accepts exactly the moves its claim holds for', () {
    final step = _first<DoStep>(
      '## do\nfen: 4k3/8/8/8/8/8/8/R3K2R w KQ - 0 1\nask: Castle.\nclaim: castles\n'
      'wrong: Ke2 | The king walks, and may never castle again.\ndone: The king is safe.',
    );
    expect(step.accepted, {'e1h1', 'e1a1'});
    expect(step.wrong.keys, {'e1e2'});
    expect(
      _problems(
        '## do\nfen: 4k3/8/8/8/8/8/8/4K3 w - - 0 1\nask: Castle.\nclaim: castles\ndone: Ok.',
      ),
      contains('no legal move fits'),
    );
    expect(
      _problems('## do\nfen: 4k3/8/8/8/8/8/8/R3K3 w Q - 0 1\nask: Go.\nclaim: castels\ndone: Ok.'),
      contains('unknown claim'),
    );
  });

  test('a mate step has to name every other mate', () {
    const step =
        '## find\nfen: 6k1/5ppp/8/8/8/8/8/K2RR3 w - - 0 1\nask: Mate.\nline: Rd8#\nclaim: mate\n'
        'done: The pawns shut their own king in.';
    expect(_problems(step), contains('Re8# is mate as well'));
    expect(_first<FindStep>('$step\nalso: Re8#').also, {'e1e8'});
    expect(_first<FindStep>('$step\nalso: Re8#').isMate, isTrue);
  });

  test('a line has to be written exactly, and end with the learner', () {
    String find(String line) => _problems(
      '## find\nfen: r3k3/8/8/1N6/8/8/8/4K3 w - - 0 1\nask: Win a rook.\nline: $line\ndone: A fork.',
    );
    expect(find('Nc7+ Kd8 Nxa8'), isEmpty);
    expect(find('Nc7 Kd8 Nxa8'), contains('should be written Nc7+'));
    expect(find('Nc7+ Kd8'), contains('end with a move by the learner'));
    expect(find('Nc7+ Ke7 Nxd8'), contains('cannot be played'));
  });

  test('claims may be about any move of the line', () {
    String find(String claim) => _problems(
      '## find\nfen: r3k3/8/8/1N6/8/8/8/4K3 w - - 0 1\nask: Win a rook.\nline: Nc7+ Kd8 Nxa8\n'
      'claim: $claim\ndone: A fork.',
    );
    expect(find('forks:e8,a8'), isEmpty);
    expect(find('Nxa8 captures:a8'), isEmpty);
    expect(find('captures:a8'), contains('is not true'));
    expect(find('Nxb8 captures:a8'), contains('is not in the line'));
  });

  test('answers are proven, and a typing mistake proves nothing', () {
    String choose(String right, String wrong) => _problems(
      '## choose\nfen: 4k3/pp3ppp/8/3P4/8/8/PP3PPP/4K3 w - - 0 1\nask: Which pawn is passed?\n'
      'right: $right\nwrong: $wrong\ndone: No black pawn can stop it.',
    );
    expect(
      choose('The d5 pawn | passed:d5', 'The a2 pawn | passed:a2 | The a7 pawn is there.'),
      '',
    );
    expect(
      choose('The a2 pawn | passed:a2', 'The b2 pawn | passed:b2 | No.'),
      contains('the right answer is not true'),
    );
    expect(
      choose('The d5 pawn | passed:d5', 'That one | isolated:d5 | No.'),
      contains('is right as well'),
    );
    expect(
      choose('The d5 pawn | passed:d5', 'The c4 pawn | passed:c4 | No.'),
      contains('no piece on c4'),
    );
    expect(
      choose('The d5 pawn, because nothing at all can stop it | passed:d5', 'a2 | passed:a2 | No.'),
      contains('stands out'),
    );
  });

  test('hanging pieces have to be the ones the text relies on', () {
    String tap(String expect) => _problems(
      '## tap\nfen: 4k3/1p3p2/2n5/3b4/7r/1B3N2/P5P1/2R1K3 w - - 0 1\nask: Tap.\n'
      'squares: loose black\n${expect}done: Two.',
    );
    expect(tap('expect: d5 h4\n'), isEmpty);
    expect(tap('expect: d5\n'), contains('but it is h4 d5'));
    expect(tap(''), contains('"expect" is missing'));
  });

  test('what a move leads to is left to the engine, and answers may not contradict', () {
    const step =
        '## choose\nfen: 4k3/1p6/2n5/8/8/8/8/2R1K3 w - - 0 1\nask: Take the knight?\n'
        'right: No, a pawn takes back | loses:Rxc6\ndone: No.\n';
    final fine = _first<ChooseStep>('${step}wrong: Yes, it is free | not loses:Rxc6 | See b7.');
    expect(fine.judged, {'c1c6': true});
    expect(
      _problems('${step}wrong: Yes, it is free | loses:Rxc6 | See b7.'),
      contains('says the opposite'),
    );
    expect(
      _problems('${step}wrong: Yes, it is free | not loses:Rxc7 | See b7.'),
      contains('cannot be played'),
    );
  });

  test('a move called stalemate has to be stalemate', () {
    String find(String wrong) => _problems(
      '## find\nfen: 3k4/8/3K4/8/4Q3/8/8/8 w - - 0 1\nask: Mate.\nline: Qa8#\nwrong: $wrong\n'
      'done: Mate.',
    );
    expect(find('Qe6 | This is stalemate.'), isEmpty);
    expect(find('Qb7 | This is stalemate.'), contains('is not stalemate'));
  });

  test('moves in a text are numbered as in the position', () {
    const fen = 'r1bqkbnr/pppp1ppp/2n5/4p2Q/2B1P3/8/PPPP1PPP/RNB1K1NR b KQkq - 3 3';
    String find(String why) =>
        _problems('## find\nfen: $fen\nask: Stop it.\nline: g6\nwrong: Nf6 | $why\ndone: Ok.');
    expect(find('Then 4. Qxf7# is mate.'), isEmpty);
    expect(find('Then 4. Qxf8# is mate.'), contains('cannot be played'));
    expect(find('Then 5. Qxf7# is mate.'), contains('beyond the moves'));
  });

  test('a question may do without a board', () {
    final step = _first<ChooseStep>(
      '## choose\nask: What is a rook worth?\nright: Five pawns | value:rook=5\n'
      'wrong: Three pawns | value:rook=3 | That is a knight or a bishop.\ndone: Five.',
    );
    expect(step.fen, isNull);
    expect(step.options.first.isRight, isTrue);
    expect(step.options.last.isRight, isFalse);
  });

  test('the number of moves to the stars is worked out', () {
    String collect(int moves) =>
        '## collect\nfen: 8/8/8/8/8/8/8/N7 w - - 0 1\nask: Collect both.\npiece: a1\nstars: b3 c2\n'
        'moves: $moves\ndone: Three.';
    expect(_first<CollectStep>(collect(3)).stars, {Square.b3, Square.c2});
    expect(_problems(collect(2)), contains('it takes 3 moves, not 2'));
  });

  test('a do step can ask for a piece, a square, a promotion or stalemate', () {
    DoStep one(String fen, String claims) =>
        _first<DoStep>('## do\nfen: $fen\nask: Go.\n$claims\ndone: Ok.');
    const start = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1';
    expect(one(start, 'claim: lands:f3\nclaim: moves:knight').accepted, {'g1f3'});
    expect(one(start, 'claim: lands:f3').accepted, {'g1f3', 'f2f3'});
    const pawn = '7k/3P4/8/8/8/8/8/K7 w - - 0 1';
    expect(one(pawn, 'claim: promotes:queen').accepted, {'d7d8q'});
    expect(one('7k/8/5K2/8/8/8/8/6Q1 w - - 0 1', 'claim: stalemate').accepted, {'g1g6'});
    expect(
      _problems('## do\nfen: $start\nask: Go.\nclaim: moves:knigt\ndone: Ok.'),
      contains('unknown claim'),
    );
  });

  test('a board with one king is a picture, not a position', () {
    final step = _first<TapStep>(
      '## tap\nfen: 8/8/8/3K4/8/8/8/8 w - - 0 1\nask: Tap.\nsquares: moves d5\ndone: Eight.',
    );
    expect(step.position, isNull);
    expect(step.squares.size, 8);
  });

  test('promotions are told apart', () {
    final position = Chess.fromSetup(Setup.parseFen('8/4P3/8/8/8/8/8/K6k w - - 0 1'));
    final moves = legalMovesOf(position).map((m) => m.uci).where((m) => m.startsWith('e7'));
    expect(moves, unorderedEquals(['e7e8q', 'e7e8r', 'e7e8b', 'e7e8n']));
  });

  test('ids, length and number of steps', () {
    final result = parseLessons(
      'group: test | Test | Text.\n\n# other-one | One\ngoal: ${'x' * 91}\n\n$_say\n'
      '# other-one | Again\ngoal: Go.\n\n$_say',
    );
    final problems = result.issues.join('\n');
    expect(problems, contains('starts with its group'));
    expect(problems, contains('used twice'));
    expect(problems, contains('91 of 90'));
    expect(problems, contains('has 1 steps'));
    expect(problems, contains('nothing to do'));
    expect(parseLessons('# a | b').group, isNull);
  });
}
