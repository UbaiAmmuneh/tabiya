import 'dart:io' as io;

import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

final italian = parseCourse(
  io.File('../../content/courses/italian-game.pgn').readAsStringSync(),
).course!;

Chapter chapter(String id) => italian.chapters.firstWhere((c) => c.id == id);
Move uci(String text) => Move.parse(text)!;

const quick = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 5));
const wrong = Answer(wrongTries: 1, usedHint: false, took: Duration(seconds: 5));

void main() {
  group('line trainer', () {
    test('walks a line three times with less help each time', () {
      final trainer = LineTrainer(chapter('italian-giuoco-starter'));
      final help = <Help>[];
      var asked = 0;
      while (!trainer.isFinished) {
        trainer.takeAutomaticMoves();
        if (trainer.isFinished) break;
        help.add(trainer.help);
        asked++;
        expect(trainer.tryMove(uci(trainer.current!.uci)).result, TryResult.correct);
      }
      expect(asked, 15);
      expect(help.toSet(), {Help.shown, Help.piece, Help.none});
      expect(trainer.progress, 1);
      expect(trainer.shakyCards, isEmpty);
    });

    test('a later chapter replays known moves on the first pass, then asks for them', () {
      final trainer = LineTrainer(chapter('italian-giuoco-club'));
      expect(trainer.takeAutomaticMoves().map((m) => m.san).last, 'd6');
      expect(trainer.current!.san, 'O-O');
      while (trainer.pass == 0) {
        trainer.takeAutomaticMoves();
        if (trainer.pass == 0) trainer.tryMove(uci(trainer.current!.uci));
      }
      expect(trainer.takeAutomaticMoves(), isEmpty);
      expect(trainer.current!.san, 'e4');
    });

    test('tells a good alternative from a known mistake and a plain wrong move', () {
      final trainer = LineTrainer(chapter('italian-shilling-trap'), passes: [Help.none]);
      // The first three moves were taught by an earlier chapter, so they are replayed.
      expect(trainer.takeAutomaticMoves().map((m) => m.san).last, 'Nd4');
      expect(trainer.tryMove(uci('e1g1')).result, TryResult.alternative);
      final bait = trainer.tryMove(uci('f3e5'));
      expect(bait.result, TryResult.knownMistake);
      expect(bait.explained!.why, contains('bait'));
      expect(trainer.tryMove(uci('a2a3')).result, TryResult.wrong);
      final right = trainer.tryMove(uci('f3d4'));
      expect(right.result, TryResult.correct);
      expect(right.answer!.wrongTries, 2, reason: 'the good alternative is not an error');
      expect(trainer.shakyCards, hasLength(1));
    });

    test('castling is accepted however the board reports it', () {
      final trainer = LineTrainer(chapter('italian-giuoco-club'));
      trainer.takeAutomaticMoves();
      expect(trainer.tryMove(uci('e1h1')).result, TryResult.correct);
    });
  });

  group('memory', () {
    final start = DateTime.utc(2027);
    final scheduler = MemoryScheduler(fuzz: false);

    CardState study(CardState card, int reviews) {
      for (var i = 0; i < reviews; i++) {
        card = scheduler.review(card, quick, card.due);
      }
      return card;
    }

    test('gaps grow while a move is remembered', () {
      var card = CardState.fresh(1, start);
      expect(card.mastery, Mastery.unseen);
      card = study(card, 3);
      var gap = Duration.zero;
      for (var i = 0; i < 4; i++) {
        final now = card.due;
        card = scheduler.review(card, quick, now);
        expect(card.due.difference(now), greaterThan(gap));
        gap = card.due.difference(now);
      }
      expect(card.mastery, Mastery.mastered);
    });

    test('forgetting brings a move back soon and is counted', () {
      final known = study(CardState.fresh(1, start), 5);
      final forgotten = scheduler.review(known, wrong, known.due);
      expect(forgotten.lapses, 1);
      expect(forgotten.due.difference(known.due), lessThan(const Duration(days: 1)));
      expect(forgotten.stabilityDays, lessThan(known.stabilityDays));
    });

    test('hints and slow answers give a shorter gap than a clean answer', () {
      final card = study(CardState.fresh(1, start), 4);
      DateTime due(Answer a) => scheduler.review(card, a, card.due).due;
      const hinted = Answer(wrongTries: 0, usedHint: true, took: Duration(seconds: 5));
      const slow = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 30));
      const instant = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 1));
      expect(due(hinted).isBefore(due(quick)), isTrue);
      expect(due(slow).isBefore(due(quick)), isTrue);
      expect(due(instant).isAfter(due(quick)), isTrue);
    });

    test('state survives being saved', () {
      final card = study(CardState.fresh(7, start), 4);
      final copy = CardState.fromJson(card.toJson());
      expect(copy.toJson(), card.toJson());
      expect(copy.mastery, card.mastery);
    });
  });

  test('due moves are grouped into as few replays as possible', () {
    final due = {
      for (final move in chapter('italian-giuoco-club').learnerMoves.take(6)) move.card,
      chapter('italian-shilling-trap').learnerMoves.last.card,
    };
    final runs = planReviews([italian], due);
    expect(runs, hasLength(2));
    expect(runs.expand((r) => r.asked).toSet(), due);
    expect(runs.first.lastPly, 10);
    expect(planReviews([italian], {'white|gone'}), isEmpty);
  });
}
