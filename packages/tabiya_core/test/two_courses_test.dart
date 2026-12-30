import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

void main() {
  final italian = openingAsWhite('italian', 'Bc4');
  final spanish = openingAsWhite('spanish', 'Bb5', order: 2);
  CourseMove last(Course course) => course.chapters.single.moves.last;

  test('the same position with two taught moves is two cards', () {
    expect(last(italian).keyBefore, last(spanish).keyBefore);
    expect(last(italian).card, isNot(last(spanish).card));
  });

  test('moves both courses teach stay one card', () {
    final shared = italian.chapters.single.moves.first.card;
    expect(spanish.chapters.single.moves.first.card, shared);
  });

  test('a due move is replayed in the course that teaches it', () {
    for (final course in [italian, spanish]) {
      final runs = planReviews([italian, spanish], {last(course).card});
      expect(runs.single.chapter.id, course.chapters.single.id);
      final asked = runs.single.chapter.learnerMoves.last;
      expect(asked.matches(Move.parse(last(course).uci)!), isTrue);
    }
  });

  test('a move another course teaches is good, not wrong', () {
    final trainer = LineTrainer(
      spanish.chapters.single,
      passes: [Help.none],
      taught: TaughtMoves([italian, spanish]),
    );
    for (final uci in ['e2e4', 'g1f3']) {
      expect(trainer.tryMove(Move.parse(uci)!).result, TryResult.correct);
      trainer.takeAutomaticMoves();
    }
    final other = trainer.tryMove(Move.parse('f1c4')!);
    expect(other.result, TryResult.alternative);
    expect(other.explained!.why, 'Why Bc4.');
    expect(trainer.tryMove(Move.parse('f1b5')!).answer!.wrongTries, 0);
  });

  group('a line of one\'s own', () {
    Course own(String pgn) =>
        ownCourse(side: Side.white, title: '', summary: '', lines: [(id: 1, title: '', pgn: pgn)])!;
    final course = parseCourse(
      courseText(
        '1. e4 { Why. $wrongs } e5 2. Nf3 { Why. } Nc6 3. Bc4 { Why. } '
        r'( 3. Bb5 $2 { Bad. } )',
      ),
    ).course!;
    final asked = course.chapters.single.moves.last;

    test('does not make a move good that the course calls a mistake', () {
      // Another course may teach it, too: what this one says about its own position counts first.
      for (final others in [
        [own('1. e4 e5 2. Nf3 Nc6 3. Bb5 *')],
        [spanish],
      ]) {
        final taught = TaughtMoves([...others, course]);
        expect(taught.instead(asked, Move.parse('f1b5')!), isNull);
      }
    });

    test('is no proof that a move is good', () {
      final taught = TaughtMoves([own('1. e4 e5 2. Nf3 Nc6 3. h4 *'), course, spanish]);
      expect(taught.instead(asked, Move.parse('h2h4')!), isNull);
      final trainer = LineTrainer(course.chapters.single, passes: [Help.none], taught: taught);
      for (final uci in ['e2e4', 'g1f3']) {
        trainer
          ..tryMove(Move.parse(uci)!)
          ..takeAutomaticMoves();
      }
      expect(trainer.tryMove(Move.parse('h2h4')!).result, TryResult.wrong);
      // What a course teaches stays good, even when it is in a line of one's own as well.
      final both = TaughtMoves([own('1. e4 e5 2. Nf3 Nc6 3. Bb5 *'), italian, spanish]);
      final third = italian.chapters.single.moves.last;
      expect(both.instead(third, Move.parse('f1b5')!)?.why, 'Why Bb5.');
    });
  });

  test('courses may not contradict each other', () {
    expect(checkTogether([italian, spanish]), isEmpty);
    expect(checkTogether([italian, italian]).join(), contains('used twice'));
    final rude = parseCourse(
      courseText(
        '1. e4 { Why. $wrongs } e5 2. Nf3 { Why. } Nc6 3. d4 { Why. } '
        r'( 3. Bb5 $2 { Bad. } )',
        id: 'rude',
        chapter: 'rude-a',
        order: 3,
      ),
    ).course!;
    expect(checkTogether([spanish, rude]).join(), contains('called a mistake here, but spanish'));
  });

  test('no course punishes a move that another one teaches', () {
    Course black(String moves) =>
        parseCourse(courseText(moves, id: 'b', chapter: 'b-a', side: 'black', order: 5)).course!;
    final punish = parseCourse(
      courseText(
        '1. e4 { Why. $wrongs } e5 2. Nf3 { Why. } f6 3. Nxe5 { Why. }',
        id: 'p',
        chapter: 'p-a',
        order: 4,
        headers: '[Kind "punish"]',
      ),
    ).course!;
    final other = black('1. e4 e5 { Why. $wrongs } 2. Nf3 Nc6 { Why. }');
    final same = black('1. e4 e5 { Why. $wrongs } 2. Nf3 f6 { Why. }');
    expect(checkTogether([punish, other]), isEmpty);
    expect(checkTogether([punish, same]).join(), contains('punishes 2... f6, but b teaches it'));
  });

  group('an unsound gambit', () {
    final gambit = parseCourse(
      courseText(
        '1. e4 { Why. $wrongs } e5 2. Nf3 { Why. } Nc6 3. Nxe5 { Why. $wrongs }',
        id: 'gambit',
        chapter: 'gambit-a',
        order: 6,
        headers: '[Risky "unsound"]',
      ),
    ).course!;

    test('is told apart from other gambits', () {
      expect(gambit.chapters.single.unsound, isTrue);
      expect(gambit.chapters.single.risky, isTrue);
      expect(italian.chapters.single.unsound, isFalse);
      final wrong = parseCourse(courseText('1. e4 { Why. $wrongs }', headers: '[Risky "very"]'));
      expect(wrong.issues.join(), contains('Risky must be'));
    });

    test('does not make its moves good in other lines', () {
      final taught = TaughtMoves([italian, spanish, gambit]);
      expect(taught.instead(last(italian), Move.parse('f3e5')!), isNull);
      expect(taught.instead(last(italian), Move.parse('f1b5')!), isNotNull);
      // The moves it shares with sound lines stay good.
      expect(taught.isGamble(gambit.chapters.single.moves.first), isFalse);
      expect(taught.isGamble(last(gambit)), isTrue);
    });

    test('comes last among the answers to a position, and a sound gambit before it', () {
      Course line(String id, String moves, int order, [String headers = '']) => parseCourse(
        courseText(moves, id: id, chapter: '$id-a', order: order, headers: headers),
      ).course!;
      final unsound = line(
        'tennison',
        '1. e4 { Why. $wrongs } d5 2. Nf3 { Why. }',
        1,
        '[Risky "unsound"]',
      );
      final risky = line('risky', '1. e4 { Why. $wrongs } d5 2. d4 { Why. }', 2, '[Risky "yes"]');
      final sound = line('sound', '1. e4 { Why. $wrongs } d5 2. exd5 { Why. }', 3);
      final taught = TaughtMoves([unsound, risky, sound]);
      final answers = taught.at(Side.white, last(sound).keyBefore);
      expect(answers.map((a) => a.$1.id), ['sound', 'risky', 'tennison']);
      // The library keeps its order where the lines are equally good.
      final first = taught.at(Side.white, positionKey(Chess.initial));
      expect(first.map((a) => a.$1.id), ['sound', 'risky', 'tennison']);
    });

    test('may be called a mistake and punished elsewhere', () {
      final other = parseCourse(
        courseText(
          '1. e4 { Why. $wrongs } e5 2. Nf3 { Why. } Nc6 3. Bc4 { Why. } '
          r'( 3. Nxe5 $2 { Bad. } )',
          id: 'strict',
          chapter: 'strict-a',
          order: 7,
        ),
      ).course!;
      final punish = parseCourse(
        courseText(
          '1. e4 e5 { Why. $wrongs } 2. Nf3 Nc6 { Why. } 3. Nxe5 Nxe5 { Why. }',
          id: 'p',
          chapter: 'p-a',
          side: 'black',
          order: 8,
          headers: '[Kind "punish"]',
        ),
      ).course!;
      expect(checkTogether([gambit, other, punish]), isEmpty);
    });
  });

  test('a course is read the same with and without its checks', () {
    final text = courseText('1. e4 { Why. || More. [%claim safe] } e5 2. Nf3 { Why. $wrongs }');
    final (slow, fast) = (parseCourse(text).course!, parseCourse(text, isProven: true).course!);
    for (final (i, move) in slow.chapters.single.moves.indexed) {
      final other = fast.chapters.single.moves[i];
      expect(
        (other.uci, other.why, other.more, other.card),
        (move.uci, move.why, move.more, move.card),
      );
      expect(other.wrongReasons.length, move.wrongReasons.length);
    }
  });

  test('a review can be limited to one line', () {
    final due = {last(italian).card, last(spanish).card};
    final runs = planReviews([italian, spanish], due, only: (c) => c.id == 'spanish-a');
    expect(runs.single.chapter.id, 'spanish-a');
  });
}
