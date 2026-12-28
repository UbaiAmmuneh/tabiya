import 'dart:io';
import 'dart:math';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  MoveTree tree(String pgn) => MoveTree.fromPgn(pgn)!;
  List<String> names(List<List<MoveNode>> lines) => [
    for (final line in lines) [for (final node in line) node.san].join(' '),
  ];

  test('every reply opens a line, but of the own moves only the first counts', () {
    final branches = tree(
      '1. e4 e5 (1... c5 2. Nf3 (2. c3)) 2. Nf3 (2. f4) Nc6 (2... Nf6) 3. Bb5 *',
    );
    expect(names(linesToLearn(branches, Side.white)), [
      // Nothing was found against 2... Nf6, so it opens no line.
      'e4 e5 Nf3 Nc6 Bb5',
      'e4 c5 Nf3',
    ]);
    expect(names(linesToLearn(branches, Side.black)), ['e4 e5 Nf3 Nc6']);
  });

  test('a line ends with a move of the learner', () {
    final end = tree('1. d4 d5 2. c4 e6 *').start.last;
    expect(names([lineTo(end, Side.white)]), ['d4 d5 c4']);
    expect(names([lineTo(end, Side.black)]), ['d4 d5 c4 e6']);
    expect(lineTo(end.path.first, Side.black), isEmpty);
  });

  group('as a course', () {
    final branches = tree('1. e4 {My first move} e5 2. Nf3 Nc6 (2... Nf6 3. Nxe5) 3. Bb5 *');
    final lines = [
      for (final (i, line) in linesToLearn(branches, Side.white).indexed)
        (id: i + 1, title: 'Line ${i + 1}', pgn: linePgn(line)),
    ];
    final course = ownCourse(side: Side.white, title: 'Mine', summary: '', lines: lines)!;

    test('lines share their first moves and keep the comments', () {
      expect(course.isOwn, isTrue);
      expect([for (final c in course.chapters) c.id], ['own-1', 'own-2']);
      expect([for (final c in course.chapters) c.startAt], [0, 3]);
      expect(course.chapters.last.moves.first.why, 'My first move');
      expect(course.chapters.last.moves.last.why, isNull);
      expect(course.cards, hasLength(4));
    });

    test('a move that a bundled course teaches too shares its card', () {
      final taught = parseCourse(
        File('../../content/courses/italian-game.pgn').readAsStringSync(),
        isProven: true,
      ).course!;
      final own = course.cards.keys.toSet();
      expect(own.intersection(taught.cards.keys.toSet()), hasLength(3));
    });

    test('questions are only made where nobody needs a written reason', () {
      final maker = QuizMaker([course], openingName: (_) => null, random: Random(1));
      final kinds = {
        for (final chapter in course.chapters)
          for (final question in maker.questions(course, chapter)) question.kind,
      };
      expect(kinds, contains(QuizKind.findMove));
      expect(kinds.intersection({QuizKind.why, QuizKind.plan, QuizKind.structure}), isEmpty);
    });

    test('a line inside another one asks nothing new and breaks nothing', () {
      final twice = ownCourse(
        side: Side.white,
        title: 'Mine',
        summary: '',
        lines: [...lines, (id: 9, title: 'Again', pgn: '1. e4 e5 2. Nf3 *')],
      )!;
      final maker = QuizMaker([twice], openingName: (_) => null, random: Random(1));
      expect(maker.questions(twice, twice.chapters.last), isEmpty);
    });

    test('without a line that can be read there is no course', () {
      expect(ownCourse(side: Side.black, title: '', summary: '', lines: []), isNull);
      expect(
        ownCourse(
          side: Side.black,
          title: '',
          summary: '',
          lines: [(id: 1, title: 'x', pgn: 'nonsense')],
        ),
        isNull,
      );
    });
  });
}
