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
    case 'attackers':
      // attackers:f7=2, counting pieces that stand behind one another.
      final parts = argument.split('=');
      final target = Square.parse(parts.first);
      final wanted = parts.length == 2 ? int.tryParse(parts[1]) : null;
      if (target == null || wanted == null) return 'write attackers as attackers:f7=2';
      final count = _attackers(after.board, target, mover);
      return count >= wanted ? null : 'only $count on ${target.name}';
    case 'reaches':
      final pair = squares('-');
      if (pair == null || pair.length != 2) return 'write reaches as reaches:c1-g5';
      final [from, target] = pair;
      final own = after.board.pieceAt(from);
      if (own?.color != mover) return 'no own piece on ${from.name}';
      if (!attacks(own!, from, after.board.occupied).has(target)) {
        return 'the piece on ${from.name} does not reach ${target.name}';
      }
      final was = before.board.pieceAt(from);
      return was == own && attacks(own, from, before.board.occupied).has(target)
          ? 'it already reached ${target.name}'
          : null;
    case 'blocks':
      final pair = squares('-');
      if (pair == null || pair.length != 2) return 'write blocks as blocks:b4-e1';
      final [from, target] = pair;
      final slider = after.board.pieceAt(from);
      if (slider?.color != mover.opposite) return 'no enemy piece on ${from.name}';
      if (!between(from, target).has(to)) return '${to.name} is not between them';
      final open = after.board.occupied.withoutSquare(to);
      return attacks(slider!, from, open).has(target) ? null : 'nothing was coming along there';
    case 'safe':
      return after.board.attacksTo(to, mover.opposite).isEmpty ? null : '${to.name} is attacked';
    case 'escapes':
      if (move is! NormalMove) return 'nothing to escape from';
      if (before.board.attacksTo(move.from, mover.opposite).isEmpty) return 'it was not attacked';
      return after.board.attacksTo(to, mover.opposite).isEmpty ? null : 'it is still attacked';
    case 'doubled':
      final file = 'abcdefgh'.indexOf(argument);
      if (argument.length != 1 || file < 0) return 'write doubled as doubled:c';
      final pawns = after.board.pawns & after.board.bySide(mover.opposite);
      final count = pawns.squares.where((s) => s.file == file).length;
      return count > 1 ? null : 'the enemy has $count pawns on that file';
    case 'passed':
      final target = Square.parse(argument);
      if (target == null) return 'bad square in "$claim"';
      if (after.board.pieceAt(target) != Piece(color: mover, role: Role.pawn)) {
        return 'no own pawn on ${target.name}';
      }
      final stoppers = (after.board.pawns & after.board.bySide(mover.opposite)).squares.where(
        (s) =>
            (s.file - target.file).abs() <= 1 &&
            (mover == Side.white ? s.rank > target.rank : s.rank < target.rank),
      );
      return stoppers.isEmpty ? null : 'a pawn on ${stoppers.first.name} can stop it';
    case 'threatens':
      final again = passTurn(after);
      if (again == null) return 'gives check, so there is no quiet threat';
      final threat = again.parseSan(argument);
      if (threat == null) return '$argument would not be legal';
      final (then, san) = again.makeSan(threat);
      if (argument.endsWith('#') != then.isCheckmate) return '$san is what it would be';
      return null;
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
    case 'stalemate':
      return after.isStalemate ? null : 'not stalemate';
    case 'moves':
      final role = Role.values.asNameMap()[argument];
      if (role == null) return 'unknown claim "$claim"';
      final from = move is NormalMove ? before.board.roleAt(move.from) : null;
      return from == role ? null : 'it moves another piece';
    case 'lands':
      final target = Square.parse(argument);
      if (target == null) return 'bad square in "$claim"';
      return to == target ? null : 'it lands on ${to.name}';
    case 'promotes':
      final role = Role.values.asNameMap()[argument];
      if (role == null) return 'unknown claim "$claim"';
      return move is NormalMove && move.promotion == role ? null : 'no promotion to a $argument';
    default:
      return 'unknown claim "$name"';
  }
}

/// The same position with the other side to move, or null when a king could then be taken.
Position? passTurn(Position position) {
  if (position.isCheck) return null;
  final passed = position.copyWith(turn: position.turn.opposite, epSquare: null);
  try {
    // Builds it again from its text, which rejects impossible positions.
    return Chess.fromSetup(Setup.parseFen(passed.fen));
  } on PositionSetupException {
    return null;
  }
}

/// Counts attackers of [side] on [target], including pieces lined up behind each other.
int _attackers(Board board, Square target, Side side) {
  var occupied = board.occupied;
  var count = 0;
  while (true) {
    var found = SquareSet.empty;
    for (final from in (board.bySide(side) & occupied).squares) {
      if (attacks(board.pieceAt(from)!, from, occupied).has(target)) {
        found = found.withSquare(from);
      }
    }
    if (found.isEmpty) return count;
    count += found.size;
    occupied = occupied.diff(found);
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
