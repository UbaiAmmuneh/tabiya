import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

Position _after(String moves) {
  Position position = Chess.initial;
  for (final san in moves.split(' ').where((w) => w.isNotEmpty)) {
    position = position.play(position.parseSan(san)!);
  }
  return position;
}

/// What the last move of a line does, in short.
List<String> _facts(String moves) {
  final words = moves.split(' ');
  final before = _after(words.take(words.length - 1).join(' '));
  final earlier = words.length < 2 ? null : _after(words.take(words.length - 2).join(' '));
  return [
    for (final fact in factsOf(
      before,
      before.parseSan(words.last)!,
      last: earlier?.parseSan(words[words.length - 2]),
    ))
      switch (fact) {
        TakesBackOn(:final piece) => 'back ${piece.name}',
        TakesOn(:final piece, :final square) => 'takes ${piece.name} ${square.name}',
        GivesCheck() => 'check',
        CastlesKing() => 'castles',
        PinsOn(:final piece, :final behind) => 'pins ${piece.name} to ${behind.name}',
        AttacksOn(:final piece, :final square) => 'attacks ${piece.name} ${square.name}',
        Protects(:final piece, :final square) => 'protects ${piece.name} ${square.name}',
        Saves(:final piece) => 'saves ${piece.name}',
        Develops(:final piece) => 'develops ${piece.name}',
        LetsOut(:final square) => 'lets out ${square.name}',
        GuardsCentre(:final squares) => 'guards ${squares.map((s) => s.name).join(',')}',
      },
  ];
}

void main() {
  test('says what a move does, and nothing that is not on the board', () {
    expect(_facts('e4'), ['guards d5', 'lets out f1']);
    expect(_facts('e4 e5 Nf3'), ['attacks pawn e5', 'develops knight']);
    expect(_facts('e4 e5 Nf3 Nc6'), ['protects pawn e5', 'develops knight']);
    // The pawn on e5 is defended by now.
    expect(_facts('e4 e5 Nf3 Nc6 Bc4'), ['develops bishop']);
    expect(_facts('e4 d5 exd5 Qxd5'), ['back pawn', 'attacks pawn g2'].take(1));
    expect(_facts('e4 e5 Nf3 d6 Bc4 Bg4'), ['pins knight to queen', 'develops bishop']);
    expect(_facts('e4 e5 Nf3 Nc6 Bc4 Bc5 O-O'), ['castles']);
    expect(_facts('e4 e5 Qh5 Nc6 Qxf7'), ['takes pawn f7', 'check']);
    expect(_facts('e4 Nf6 e5 Nd5'), contains('saves knight'));
    expect(_facts('d4 Nf6 c4 e6 Nc3 Bb4'), ['pins knight to king', 'develops bishop']);
  });

  final reply = Reply(
    side: Side.white,
    key: positionKey(_after('e4 e5 Nf3 Nc6 Bc4')),
    uci: 'c6d4',
    share: 45,
    loss: 130,
    isTrap: true,
    answer: const ['e1g1', 'd4f3', 'd1f3'],
    value: const Score.centipawns(140),
    slips: const [
      Slip('f3e5', ['d8g5', 'e5f7', 'g5g2', 'h1f1', 'g2e4', 'c4e2', 'd4f3'], mate: 4),
      Slip('f3g5', ['d8g5']),
    ],
  );

  test('a book of replies reads what it has written', () {
    final taught = Reply(side: Side.white, key: reply.key, uci: 'f8c5', share: 460, isBest: true);
    final mate = Reply(
      side: Side.black,
      key: positionKey(_after('f3 e5')),
      uci: 'g2g4',
      loss: 9999,
      answer: const ['d8h4'],
      value: const Score.mate(0),
      gain: const ['d8h4'],
      mate: 1,
    );
    final text = ReplyBook([taught, reply, mate]).toText();
    final book = ReplyBook.parse(text);
    expect(book.toText(), text);
    expect(book.all, hasLength(3));
    final [first, second] = book.at(Side.white, reply.key);
    expect((first.isTaught, first.isBest, first.share), (true, true, 460));
    expect((second.isTaught, second.isMistake, second.isTrap), (false, true, true));
    expect(second.value!.centipawns, 140);
    expect(second.slips.first.line, hasLength(7));
    expect(second.slips.map((s) => s.mate), [4, null]);
    expect(book.at(Side.black, reply.key), isEmpty);
    expect((book.at(Side.black, mate.key).single.won! as Mates).inMoves, 1);
  });

  test('a wrong answer is explained by what the opponent gets', () {
    final [mated, loses] = [for (final slip in reply.slips) reply.whyNot(slip)!];
    expect((mated.isMissed, mated.gain.move), (false, 'Qg5'));
    expect((mated.gain as Mates).inMoves, 4);
    expect((loses.isMissed, loses.gain.move), (false, 'Qxg5'));
    expect((loses.gain as WinsPiece).piece, Role.knight);
  });

  test('taking back is not called a gain', () {
    final trade = Reply(
      side: Side.black,
      key: positionKey(_after('e4 e5 Nf3 Nc6 Bb5 a6')),
      uci: 'b5c6',
      answer: const ['d7c6'],
      value: const Score.centipawns(-20),
      gain: const ['d7c6', 'e1g1', 'f7f6', 'd2d4'],
    );
    expect(trade.won, isNull);
  });

  group('a line that begins later', () {
    final course = parseCourse(
      courseText(
        '1. e4 { Why. $wrongs } e5 2. Nf3 { Why. } Nc6 3. Bc4 { Why. } Nd4 4. O-O { Why. }',
      ),
    ).course!;
    final whole = course.chapters.single;
    final line = Chapter(
      id: reply.id,
      title: '3...Nd4',
      tier: Tier.club,
      kind: ChapterKind.line,
      side: Side.white,
      idea: '',
      plan: '',
      structure: '',
      moves: whole.moves,
      startAt: 5,
      from: 5,
    );

    test('asks only for its own moves', () {
      expect(line.learnerMoves.map((m) => m.san), ['O-O']);
      final trainer = LineTrainer(line, passes: [Help.shown, Help.none]);
      for (var pass = 0; pass < 2; pass++) {
        expect((trainer.pass, trainer.index), (pass, 5));
        expect(trainer.takeAutomaticMoves().map((m) => m.san), ['Nd4']);
        expect(trainer.tryMove(Move.parse('e1g1')!).result, TryResult.correct);
      }
      expect(trainer.isFinished, isTrue);
    });

    test('is reviewed with the course, and gives questions about its moves alone', () {
      final short = course.withReplies([line]);
      expect(short.cards.length, course.cards.length);
      final known = course.chapters.single.moves.take(5).toList();
      final other = Course(
        id: 'o',
        title: 'o',
        side: Side.white,
        summary: '',
        chapters: [
          Chapter(
            id: 'o-a',
            title: 'o',
            tier: Tier.starter,
            kind: ChapterKind.line,
            side: Side.white,
            idea: '',
            plan: '',
            structure: '',
            moves: known,
          ),
        ],
        replies: [line],
      );
      final runs = planReviews([other], {for (final id in other.cards.keys) id});
      expect(runs.map((r) => (r.chapter.id, r.asked.length)), [('o-a', 3), (line.id, 1)]);
      final questions = QuizMaker([other], openingName: (_) => null).questions(other, line);
      expect(questions, isNotEmpty);
      expect(questions.every((q) => q is MoveQuestion && q.from == 6), isTrue);
    });
  });
}
