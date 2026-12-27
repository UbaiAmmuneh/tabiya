import 'package:dartchess/dartchess.dart';

/// Checks the facts an explanation relies on.
///
/// Lesson text is prose and cannot be verified by a program, so every factual statement in it is
/// repeated as a claim such as `attacks:f7`. A false claim fails the content build.
///
/// Returns null when the claim holds, or a sentence saying why it does not.
String? checkClaim(String claim, Position before, Move move) {
  final colon = claim.indexOf(':');
  final name = colon < 0 ? claim : claim.substring(0, colon);
  final argument = colon < 0 ? '' : claim.substring(colon + 1);
  final after = before.playUnchecked(move);
  final mover = before.turn;
  final to = _landing(before, move);
  final piece = after.board.pieceAt(to);
  if (piece == null) return 'no piece on ${to.name} after the move';

  List<Square>? squares(String separator) {
    final parsed = argument.split(separator).map(Square.parse).toList();
    return parsed.any((s) => s == null) ? null : parsed.cast<Square>();
  }

  final reach = attacks(piece, to, after.board.occupied);

  switch (name) {
    case 'attacks' || 'forks':
      final targets = squares(',');
      if (targets == null) return 'bad square in "$claim"';
      if (name == 'forks' && targets.length < 2) return 'a fork needs two targets';
      for (final target in targets) {
        if (after.board.pieceAt(target)?.color != mover.opposite) {
          return 'no enemy piece on ${target.name}';
        }
        if (!reach.has(target)) return 'the piece on ${to.name} does not attack ${target.name}';
      }
      return null;
    case 'controls':
      final targets = squares(',');
      if (targets == null) return 'bad square in "$claim"';
      for (final target in targets) {
        if (!reach.has(target)) return 'the piece on ${to.name} does not control ${target.name}';
      }
      return null;
    case 'defends':
      final targets = squares(',');
      if (targets == null) return 'bad square in "$claim"';
      for (final target in targets) {
        if (after.board.pieceAt(target)?.color != mover) return 'no own piece on ${target.name}';
        if (!reach.has(target)) return 'the piece on ${to.name} does not defend ${target.name}';
      }
      return null;
    case 'pins':
      final pair = squares('-');
      if (pair == null || pair.length != 2) return 'write pins as pins:c6-e8';
      final [front, back] = pair;
      if (after.board.pieceAt(front)?.color != mover.opposite ||
          after.board.pieceAt(back)?.color != mover.opposite) {
        return 'a pin needs enemy pieces on ${front.name} and ${back.name}';
      }
      if (!reach.has(front)) return 'the piece on ${to.name} does not reach ${front.name}';
      final through = attacks(piece, to, after.board.occupied.withoutSquare(front));
      return through.has(back) && between(to, back).has(front)
          ? null
          : '${front.name} is not pinned to ${back.name}';
    case 'develops':
      if (move is! NormalMove) return 'not a developing move';
      final homeRank = mover == Side.white ? Rank.first : Rank.eighth;
      final minor = piece.role == Role.knight || piece.role == Role.bishop;
      return minor && move.from.rank == homeRank ? null : 'does not bring out a minor piece';
    case 'opens':
      final targets = squares(',');
      if (targets == null) return 'bad square in "$claim"';
      for (final target in targets) {
        final own = after.board.pieceAt(target);
        if (own?.color != mover) return 'no own piece on ${target.name}';
        final was = attacks(own!, target, before.board.occupied).size;
        final now = attacks(own, target, after.board.occupied).size;
        if (now <= was) return 'the piece on ${target.name} gains no squares';
      }
      return null;
    case 'captures':
      final target = Square.parse(argument);
      if (target == null) return 'bad square in "$claim"';
      if (before.board.pieceAt(target)?.color != mover.opposite) return 'nothing to capture there';
      return after.board.pieceAt(target)?.color == mover.opposite ? 'it is still there' : null;
    case 'hanging':
      final target = Square.parse(argument);
      if (target == null) return 'bad square in "$claim"';
      final victim = after.board.pieceAt(target);
      if (victim == null) return 'no piece on ${target.name}';
      if (after.board.attacksTo(target, victim.color.opposite).isEmpty) {
        return '${target.name} is not attacked';
      }
      return after.board.attacksTo(target, victim.color).isEmpty
          ? null
          : '${target.name} is defended';
    case 'castles':
      final san = before.makeSanUnchecked(move).$2;
      return san.startsWith('O-O') ? null : 'not a castling move';
    case 'can-castle':
      final side = argument == 'queen' ? CastlingSide.queen : CastlingSide.king;
      return _canCastle(after, mover, side) ? null : 'cannot castle there next move';
    case 'check':
      return after.isCheck ? null : 'not check';
    case 'mate':
      return after.isCheckmate ? null : 'not checkmate';
    default:
      return 'unknown claim "$name"';
  }
}

Square _landing(Position before, Move move) {
  if (move is! NormalMove) return move.to;
  final normalized = before.normalizeMove(move);
  final king = before.board.pieceAt(move.from);
  if (normalized is NormalMove && king?.role == Role.king) {
    final target = before.board.pieceAt(normalized.to);
    if (target?.color == king!.color && target?.role == Role.rook) {
      final kingside = normalized.to.file > normalized.from.file;
      return Square.fromCoords(kingside ? File.g : File.c, normalized.from.rank);
    }
  }
  return move.to;
}

/// Whether [side] could castle now if it were their turn.
bool _canCastle(Position position, Side side, CastlingSide castling) {
  final flipped = position.turn == side ? position : position.copyWith(turn: side, epSquare: null);
  final king = flipped.board.kingOf(side);
  final rook = flipped.castles.rookOf(side, castling);
  return king != null && rook != null && flipped.legalMovesOf(king).has(rook);
}
