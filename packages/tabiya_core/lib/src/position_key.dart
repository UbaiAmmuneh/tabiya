import 'package:dartchess/dartchess.dart';

/// Identifies a position regardless of how it was reached.
///
/// The FEN without its two move counters. dartchess only writes the en passant square when the
/// capture is legal, so two move orders reaching the same position share one key.
String positionKey(Position position) => keyFromFen(position.fen);

/// The same for a position given as text by dartchess.
String keyFromFen(String fen) => fen.split(' ').take(4).join(' ');

/// Rebuilds a full FEN from a [positionKey].
String fenFromKey(String key) => '$key 0 1';

/// The UCI text engines expect, with castling as the king's two-square move (`e1g1`).
String standardUci(Position position, Move move) {
  if (move is NormalMove) {
    final piece = position.board.pieceAt(move.from);
    if (piece?.role == Role.king) {
      final target = position.board.pieceAt(move.to);
      if (target != null && target.color == piece!.color && target.role == Role.rook) {
        final kingside = move.to.file > move.from.file;
        return '${move.from.name}${kingside ? 'g' : 'c'}${move.from.rank.name}';
      }
    }
  }
  return move.uci;
}

/// Reads a move in UCI. Null for anything that is not one, the empty text included.
Move? readMove(String? uci) => uci == null || uci.length < 4 ? null : Move.parse(uci);

/// Whether two moves are the same move, treating both castling notations as equal.
bool sameMove(Position position, Move a, Move b) =>
    position.normalizeMove(a) == position.normalizeMove(b);
