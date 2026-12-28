import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'engine_hub.dart';

/// What the engine thinks of a move the course says nothing about.
class Judgement {
  const Judgement({required this.loss, this.reply, this.replySan, this.mateIn});

  /// Centipawns given up compared with the best move.
  final int loss;

  /// The opponent's best answer.
  final Move? reply;
  final String? replySan;

  /// Set when the opponent can now force mate, in this many moves.
  final int? mateIn;

  /// Good enough that calling it wrong would teach something false.
  bool get isGood => mateIn == null && loss <= 30;

  /// Bad enough that showing the reply explains why.
  bool get isPunished => reply != null && (mateIn != null || loss >= 80);
}

/// Judges moves with the built-in engine.
class MoveJudge {
  MoveJudge(this._hub);

  final EngineHub _hub;

  /// About a tenth of a second on a mid-range phone.
  static const _limit = SearchLimit(nodes: 60000);

  /// Longer than this and the learner is better off without the answer.
  static const _patience = Duration(milliseconds: 2500);

  /// Null when the engine is not available or too slow. Lessons work without it.
  Future<Judgement?> judge(Position position, Move move) async {
    // Without letting go, a search nobody waits for any more would hold up the next one.
    final cancellation = Cancellation();
    try {
      return await _judge(position, position.normalizeMove(move), cancellation).timeout(_patience);
    } catch (_) {
      return null;
    } finally {
      cancellation.cancel();
    }
  }

  Future<Judgement?> _judge(Position position, Move move, Cancellation cancellation) async {
    Future<EngineLine?> look(String fen) async => (await _hub.analyse(
      startFen: fen,
      limit: _limit,
      cancellation: cancellation,
    )).lines.firstOrNull;

    final after = position.play(move);
    if (after.isGameOver) return after.isCheckmate ? const Judgement(loss: 0) : null;
    final before = await look(position.fen);
    final then = await look(after.fen);
    if (before == null || then == null) return null;
    final reply = readMove(then.moves.firstOrNull);
    final mate = then.score.mateIn;
    return Judgement(
      loss: before.score.value + then.score.value,
      reply: reply == null ? null : after.normalizeMove(reply),
      replySan: reply == null ? null : after.makeSan(after.normalizeMove(reply)).$2,
      mateIn: mate != null && mate > 0 ? mate : null,
    );
  }
}
