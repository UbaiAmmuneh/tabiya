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

  test('a review can be limited to one line', () {
    final due = {last(italian).card, last(spanish).card};
    final runs = planReviews([italian, spanish], due, only: (c) => c.id == 'spanish-a');
    expect(runs.single.chapter.id, 'spanish-a');
  });
}
