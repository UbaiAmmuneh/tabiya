import 'dart:io' as io;
import 'dart:math';

import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

final courses = [
  for (final file in io.Directory('../../content/courses').listSync().whereType<io.File>())
    if (file.path.endsWith('.pgn')) parseCourse(file.readAsStringSync()).course!,
];

final names = () {
  final result = <String, String>{};
  for (final file in io.Directory('../../content/names').listSync().whereType<io.File>()) {
    for (final line in file.readAsLinesSync().skip(1)) {
      final [_, name, moves] = line.split('\t');
      Position p = Chess.initial;
      for (final word in moves.split(' ').where((w) => !w.endsWith('.'))) {
        p = p.play(p.parseSan(word)!);
      }
      result[positionKey(p)] = name;
    }
  }
  return result;
}();

void main() {
  final maker = QuizMaker(courses, openingName: (key) => names[key], random: Random(1));
  final all = [
    for (final course in courses)
      for (final chapter in course.chapters) ...maker.questions(course, chapter),
  ];
  final everything = {for (final course in courses) ...course.chapters.map((c) => c.id)};

  test('every kind of question exists, and every chapter gives several kinds', () {
    expect(all.map((q) => q.kind).toSet(), QuizKind.values.toSet());
    for (final id in everything) {
      final kinds = all.where((q) => q.chapter.id == id).map((q) => q.kind).toSet();
      expect(kinds.length, greaterThanOrEqualTo(5), reason: '$id only has $kinds');
    }
  });

  test('a line of one\'s own can be as short as one move', () {
    const texts = {
      Side.white: ['1. e4 *', '1. e4 e5 *', '1. e4 e5 2. Nf3 *'],
      Side.black: ['1. d4 *', '1. d4 d5 *', '1. d4 d5 2. c4 *'],
    };
    for (final MapEntry(key: side, value: lines) in texts.entries) {
      for (final (i, pgn) in lines.indexed) {
        final own = ownCourse(
          side: side,
          title: '',
          summary: '',
          lines: [(id: i, title: '', pgn: pgn)],
        )!;
        final maker = QuizMaker(
          [own, ...courses],
          openingName: (key) => names[key],
          random: Random(1),
        );
        for (final kind in QuizKind.values) {
          expect(
            () => maker.make({own.chapters.single.id}, kinds: {kind}),
            returnsNormally,
            reason: '$pgn, ${kind.name}',
          );
        }
        // It also stands among the wrong answers to questions about other lines.
        final other = courses.firstWhere((c) => c.side == side);
        expect(() => maker.make({other.chapters.first.id}), returnsNormally, reason: pgn);
      }
    }
  });

  test('choices are all different and only the right one has no excuse', () {
    for (final question in all.whereType<ChoiceQuestion>()) {
      final texts = question.choices.map((c) => c.text).toSet();
      expect(texts, hasLength(question.choices.length), reason: question.id);
      expect(question.choices.length, greaterThanOrEqualTo(3), reason: question.id);
      for (final (i, choice) in question.choices.indexed) {
        expect(choice.whyNot == null, i == question.answer, reason: question.id);
      }
    }
  });

  test('pawns are only compared with openings that begin alike', () {
    final byTitle = {for (final course in courses) course.title: OpeningFamily.of(course)};
    final asked = all.whereType<ChoiceQuestion>().where((q) => q.kind == QuizKind.structure);
    expect(asked, isNotEmpty);
    for (final question in asked) {
      final family = OpeningFamily.of(question.course);
      if (byTitle.values.where((other) => other == family).length < 3) continue;
      for (final choice in question.choices) {
        final title = byTitle.keys.where((title) => choice.text.startsWith('$title: ')).single;
        expect(byTitle[title], family, reason: '${question.chapter.id}: ${choice.text}');
      }
    }
  });

  test('the name of an opening cannot be guessed from the look of the answers', () {
    final asked = all.where((q) => q.kind == QuizKind.nameOpening).cast<ChoiceQuestion>().toList();
    var longest = 0, shortest = 0;
    for (final question in asked) {
      final right = question.choices[question.answer].text.length;
      final wrong = [
        for (final (i, choice) in question.choices.indexed)
          if (i != question.answer) choice.text.length,
      ];
      if (wrong.every((length) => length < right)) longest++;
      if (wrong.every((length) => length > right)) shortest++;
    }
    // Four answers: by chance each happens a quarter of the time.
    expect(longest / asked.length, lessThan(0.4));
    expect(shortest / asked.length, lessThan(0.4));
  });

  test('right reasons and plans do not get easier to spot by their length', () {
    for (final kind in [QuizKind.why, QuizKind.plan]) {
      final asked = all.where((q) => q.kind == kind).cast<ChoiceQuestion>().toList();
      var longest = 0, obvious = 0, shortest = 0;
      for (final question in asked) {
        final right = question.choices[question.answer].text.length;
        final wrong = [
          for (final (i, choice) in question.choices.indexed)
            if (i != question.answer) choice.text.length,
        ];
        if (wrong.every((length) => length < right)) longest++;
        if (wrong.every((length) => length + 10 <= right)) obvious++;
        if (wrong.every((length) => length > right)) shortest++;
      }
      // Three answers: by chance each happens a third of the time.
      expect(longest / asked.length, lessThan(0.39), reason: '${kind.name}, longest');
      expect(obvious / asked.length, lessThan(0.02), reason: '${kind.name}, longest by 10');
      expect(shortest / asked.length, lessThan(0.39), reason: '${kind.name}, shortest');
    }
  });

  test('threats can be played, and pieces really end on their squares', () {
    for (final question in all.whereType<ThreatQuestion>()) {
      final move = Move.parse(question.threat.uci)!;
      expect(question.position.isLegal(move), isTrue, reason: question.id);
    }
    for (final question in all.whereType<SquareQuestion>()) {
      final reason = '${question.id} to ${question.home.name}';
      expect(question.chapter.end.board.pieceAt(question.home), question.piece, reason: reason);
      expect(Chess.initial.board.pieceAt(question.start), question.piece, reason: reason);
    }
  });

  test('a mistake is only ever compared with the move that is right there', () {
    for (final question in all.whereType<OrderQuestion>()) {
      expect(question.first.keyBefore, question.tooEarly.keyBefore);
      final line = question.chapter.learnerMoves.map((m) => m.uci).toList();
      expect(line.indexOf(question.tooEarly.uci), greaterThan(line.indexOf(question.first.uci)));
    }
  });

  test('a quiz mixes kinds and lines and never repeats itself', () {
    final quiz = maker.make(everything, count: 12);
    expect(quiz, hasLength(12));
    expect(quiz.map((q) => q.id).toSet(), hasLength(12));
    expect(quiz.map((q) => q.kind).toSet().length, greaterThanOrEqualTo(8));
  });

  test('a quiz covers only the lines and kinds asked for', () {
    final one = {courses.first.chapters.first.id};
    expect(maker.make(one, count: 6).map((q) => q.chapter.id).toSet(), one);
    final moves = maker.make(everything, count: 5, kinds: {QuizKind.findMove});
    expect(moves.map((q) => q.kind).toSet(), {QuizKind.findMove});
    expect(maker.make(const {}), isEmpty);
  });

  test('weak lines are asked more', () {
    // One opening, as somebody learns it. Among hundreds of lines a single one hardly ever comes up.
    final lines = {for (final chapter in courses.first.chapters) chapter.id};
    final weak = lines.last;
    int asked(double Function(Chapter) weakness) => [
      for (var i = 0; i < 60; i++) ...maker.make(lines, count: 4, weakness: weakness),
    ].where((q) => q.chapter.id == weak).length;
    final normal = asked((_) => 1);
    expect(asked((c) => c.id == weak ? 20 : 1), greaterThan(max(1, normal) * 3));
  });
}
