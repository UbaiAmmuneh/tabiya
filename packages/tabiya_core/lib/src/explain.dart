import 'dart:math';

import 'package:dartchess/dartchess.dart';

import 'position_key.dart';
import 'uci.dart';

/// Something a line of moves proves about the side that starts it.
///
/// Every one of these is checked by playing the line out, never by counting attackers: a wrong
/// explanation is worse than none.
sealed class Gain {
  const Gain(this.move);

  /// The first move of the line, as people write it.
  final String move;
}

class Mates extends Gain {
  const Mates(super.move, this.inMoves);
  final int inMoves;
}

/// Wins a piece on [square].
class WinsPiece extends Gain {
  const WinsPiece(super.move, this.piece, this.square, {required this.isFree});
  final Role piece;
  final Square square;

  /// Nothing can take back.
  final bool isFree;
}

/// Gets a better piece than the one given for it, in either order.
class WinsExchange extends Gain {
  const WinsExchange(super.move, {required this.won, required this.given});
  final Role won;
  final Role given;
}

/// Takes a piece where the opponent has just taken one.
class TakesBack extends Gain {
  const TakesBack(super.move, {required this.won, required this.lost});
  final Role won;
  final Role lost;
}

/// Attacks several pieces at once with one, and takes one of them next.
class Forks extends Gain {
  const Forks(super.move, {required this.by, required this.targets, required this.won});
  final Role by;

  /// Most valuable first.
  final List<Role> targets;
  final Role won;
}

/// Ties [pinned] to the piece behind it, and wins it.
class Pins extends Gain {
  const Pins(super.move, {required this.pinned, required this.behind});
  final Role pinned;
  final Role behind;
}

/// Attacks [front], which has to leave, and takes [won] behind it.
class Skewers extends Gain {
  const Skewers(super.move, {required this.front, required this.won});
  final Role front;
  final Role won;
}

/// Why a move was bad.
class Reason {
  const Reason.allows(this.gain) : isMissed = false;
  const Reason.misses(this.gain) : isMissed = true;

  final Gain gain;

  /// True when the learner overlooked [gain], false when the opponent gets it.
  final bool isMissed;
}

/// Explains why [played] is worse than the best move, or returns null when nothing can be proven.
///
/// [best] is the engine's line from [before], and [reply] its line after [played]. [justLost] comes
/// from [stillLost]: winning that back is no gain.
Reason? explain({
  required Position before,
  required Move played,
  required List<String> best,
  required List<String> reply,
  Score? bestScore,
  Score? replyScore,
  (Role, Square)? justLost,
}) {
  final move = before.normalizeMove(played);
  final after = before.play(move);
  final isLostAnyway = (bestScore?.mateIn ?? 0) < 0;
  final mate = replyScore?.mateIn ?? 0;
  final mated = mate > 0 && !isLostAnyway ? provenGain(after, reply, score: replyScore) : null;
  if (mated != null) return Reason.allows(mated);
  if ((bestScore?.mateIn ?? 0) > 0 && mate >= 0) {
    final missed = provenGain(before, best, score: bestScore);
    if (missed != null) return Reason.misses(missed);
  }

  // What each line leaves the learner with. If the best move loses as much, the loss is not what
  // was wrong with this one.
  final me = before.turn;
  final start = _balance(before.board, me);
  final withBest = _settled(_Line.play(before, best).end, me) - start;
  final withPlayed = _settled(_Line.play(after, reply).end, me) - start;
  if (withBest - withPlayed < 1) return null;
  final taken = move is NormalMove ? _taken(before, move) : null;
  final allowed = withPlayed < 0
      ? provenGain(after, reply, answers: taken == null ? null : (taken, (move as NormalMove).to))
      : null;
  if (allowed != null) return Reason.allows(allowed);
  if (justLost?.$1 == Role.king) return null;
  final missed = provenGain(before, best, answers: justLost) ?? _takesBack(before, best, justLost);
  return missed == null ? null : Reason.misses(missed);
}

/// The piece that [uci] takes when played in [before], and the square it lands on, or null.
(Role, Square)? takenBy(Position before, String uci) {
  final move = readMove(uci);
  final normal = move == null ? null : before.normalizeMove(move);
  if (normal is! NormalMove) return null;
  final taken = _taken(before, normal);
  return taken == null ? null : (taken, normal.to);
}

/// What a player is still behind in the exchange that the opponent's last move belongs to, and the
/// square it happens on. [at] is the number of moves played.
///
/// Counts all captures on that square in a row, so an even trade leaves nothing. When the difference
/// is not one piece, such as a knight and a bishop for a rook, the answer is [Role.king], which
/// [explain] says nothing about.
(Role, Square)? stillLost(List<Position> positions, List<String> moves, int at) {
  final last = at == 0 ? null : takenBy(positions[at - 1], moves[at - 1]);
  if (last == null) return null;
  final (lost, won) = (<Role>[], <Role>[]);
  for (var i = at - 1; i >= 0; i--) {
    final taken = takenBy(positions[i], moves[i]);
    if (taken == null || taken.$2 != last.$2) break;
    ((at - i).isOdd ? lost : won).add(taken.$1);
  }
  for (final piece in [...won]) {
    final same = lost.indexOf(piece);
    final match = same >= 0 ? same : lost.indexWhere((l) => _values[l] == _values[piece]);
    if (match < 0) continue;
    lost.removeAt(match);
    won.remove(piece);
  }
  int worth(List<Role> pieces) => pieces.fold(0, (sum, piece) => sum + _values[piece]!);
  if (worth(lost) <= worth(won)) return null;
  return (won.isEmpty && lost.length == 1 ? lost.single : Role.king, last.$2);
}

Gain? _takesBack(Position before, List<String> best, (Role, Square)? justLost) {
  final won = best.isEmpty ? null : takenBy(before, best.first);
  if (won == null || won.$2 != justLost?.$2) return null;
  final name = before.makeSan(before.normalizeMove(readMove(best.first)!)).$2;
  return TakesBack(name, won: won.$1, lost: justLost!.$1);
}

/// The first moves of an engine line, played out on a board.
class _Line {
  _Line._(this.positions, this.moves);

  factory _Line.play(Position start, List<String> line) {
    final positions = [start];
    final moves = <NormalMove>[];
    for (final uci in line.take(_length)) {
      final move = readMove(uci);
      if (move == null) break;
      final normal = positions.last.normalizeMove(move);
      if (normal is! NormalMove || !positions.last.isLegal(normal)) break;
      moves.add(normal);
      positions.add(positions.last.playUnchecked(normal));
    }
    return _Line._(positions, moves);
  }

  /// Engines guess more the further they look.
  static const _length = 8;

  /// One more than there are [moves].
  final List<Position> positions;
  final List<NormalMove> moves;

  Position get end => positions.last;
}

/// What the side to move in [start] gets from playing [line], if it can be proven.
///
/// When the line answers a capture, [answers] is the piece that was taken and where, which has to
/// be won back before anything counts as won.
Gain? provenGain(Position start, List<String> line, {Score? score, (Role, Square)? answers}) {
  final _Line(:positions, :moves, :end) = _Line.play(start, line);
  if (moves.isEmpty) return null;
  final name = start.makeSan(moves.first).$2;
  final mate = score?.mateIn;
  if (mate != null && mate > 0) return Mates(name, mate);

  final me = start.turn;
  final owed = answers == null ? 0 : _values[answers.$1]!;
  final gain = _settled(end, me) - _balance(start.board, me) - owed;
  if (gain < 1) return null;
  if (answers case (final given, final square) when moves.first.to == square) {
    // Taking back completes a trade.
    final won = _taken(start, moves.first);
    if (won == null) return null;
    final difference = _values[won]! - owed;
    final isWholeStory = difference >= 1 && gain >= difference && gain <= difference + 1;
    return isWholeStory ? WinsExchange(name, won: won, given: given) : null;
  }
  return _capture(name, positions, moves, gain) ??
      _fork(name, positions, moves) ??
      _alongLine(name, positions, moves);
}

const _values = {
  Role.pawn: 1,
  Role.knight: 3,
  Role.bishop: 3,
  Role.rook: 5,
  Role.queen: 9,
  Role.king: 0,
};

int _balance(Board board, Side side) {
  var sum = 0;
  for (final MapEntry(:key, :value) in _values.entries) {
    sum += value * (board.piecesOf(side, key).size - board.piecesOf(side.opposite, key).size);
  }
  return sum;
}

/// The material balance of [side] once all captures worth making have been made.
int _settled(Position position, Side side) {
  final value = _search(position, -100, 100, 6);
  return position.turn == side ? value : -value;
}

/// Tries captures only, or every move when in check. Either side may also stop capturing.
int _search(Position position, int alpha, int beta, int depth) {
  final inCheck = position.isCheck;
  final balance = _balance(position.board, position.turn);
  if (depth == 0) return balance;
  var best = inCheck ? -100 : balance;
  if (best >= beta) return best;
  alpha = max(alpha, best);
  final theirs = position.board.bySide(position.turn.opposite);
  final moves = <(int, NormalMove)>[];
  var hasMove = false;
  for (final MapEntry(key: from, value: targets) in position.legalMoves.entries) {
    hasMove = hasMove || targets.isNotEmpty;
    for (final to in (inCheck ? targets : targets & theirs).squares) {
      final victim = theirs.has(to) ? _values[position.board.roleAt(to)!]! : 0;
      final role = position.board.roleAt(from)!;
      final promotes = role == Role.pawn && (to.rank == Rank.first || to.rank == Rank.eighth);
      final move = NormalMove(from: from, to: to, promotion: promotes ? Role.queen : null);
      moves.add((victim * 10 - _values[role]!, move));
    }
  }
  if (!hasMove) return inCheck ? -100 : 0;
  moves.sort((a, b) => b.$1.compareTo(a.$1));
  for (final (_, move) in moves) {
    final value = -_search(position.playUnchecked(move), -beta, -alpha, depth - 1);
    best = max(best, value);
    alpha = max(alpha, value);
    if (alpha >= beta) break;
  }
  return best;
}

/// The piece a move takes, en passant included, or null.
Role? _taken(Position before, NormalMove move) {
  final role = before.board.roleAt(move.from);
  final target = before.board.pieceAt(move.to);
  if (target != null) return target.color == before.turn ? null : target.role;
  return role == Role.pawn && move.from.file != move.to.file ? Role.pawn : null;
}

bool _canTakeOn(Position position, Square square) =>
    position.legalMoves.values.any((targets) => targets.has(square));

Gain? _capture(String name, List<Position> positions, List<NormalMove> moves, int gain) {
  final first = moves.first;
  final won = _taken(positions[0], first);
  if (won == null) return null;
  final mine = positions[0].board.roleAt(first.from)!;
  // A pawn taken en passant does not stand where the taking pawn goes.
  final square = positions[0].board.occupied.has(first.to)
      ? first.to
      : Square.fromCoords(first.to.file, first.from.rank);
  final value = _values[won]!;
  // When the line wins less than the piece, or clearly more, the capture is not the whole story.
  final isWholeStory = gain >= value && gain <= value + 1;
  if (!_canTakeOn(positions[1], first.to)) {
    return isWholeStory ? WinsPiece(name, won, square, isFree: true) : null;
  }
  final takesBack = moves.length > 1 && moves[1].to == first.to;
  if (!takesBack) return isWholeStory ? WinsPiece(name, won, square, isFree: false) : null;
  final difference = value - _values[mine]!;
  // Only the exchange itself may explain the gain, not something won later in the line.
  final isExchange = difference >= 1 && gain >= difference && gain <= difference + 1;
  return isExchange ? WinsExchange(name, won: won, given: mine) : null;
}

Gain? _fork(String name, List<Position> positions, List<NormalMove> moves) {
  if (moves.length < 3) return null;
  final (first, next) = (moves[0], moves[2]);
  final after = positions[1];
  final piece = after.board.pieceAt(first.to);
  // Castling is written as the king taking its rook, which leaves that square empty.
  if (piece == null) return null;
  // The same piece has to take one of the pieces it attacked, where that piece stood.
  if (next.from != first.to || _taken(positions[2], next) == null) return null;
  if (moves[1].to == next.to) return null;
  final targets = <Square>[];
  for (final square
      in (attacks(piece, first.to, after.board.occupied) & after.board.bySide(piece.color.opposite))
          .squares) {
    final role = after.board.roleAt(square)!;
    final isGuarded = after.board
        .attacksTo(square, piece.color.opposite, occupied: after.board.occupied)
        .isNotEmpty;
    if (role == Role.king || _values[role]! > _values[piece.role]! || !isGuarded) {
      targets.add(square);
    }
  }
  if (targets.length < 2 || !targets.contains(next.to)) return null;
  int worth(Role role) => role == Role.king ? 100 : _values[role]!;
  final roles = [for (final square in targets) after.board.roleAt(square)!]
    ..sort((a, b) => worth(b).compareTo(worth(a)));
  // A loose pawn next to the real targets only confuses the picture.
  final named = roles.where((r) => r != Role.pawn).toList();
  if (named.length < 2) return null;
  return Forks(name, by: piece.role, targets: named, won: after.board.roleAt(next.to)!);
}

/// Pins and skewers: two enemy pieces on one line with the piece that has just moved.
Gain? _alongLine(String name, List<Position> positions, List<NormalMove> moves) {
  if (moves.length < 3) return null;
  if (_taken(positions[0], moves.first) != null) return null;
  final first = moves.first;
  final after = positions[1];
  final board = after.board;
  final piece = board.pieceAt(first.to);
  if (piece == null) return null;
  if (![Role.bishop, Role.rook, Role.queen].contains(piece.role)) return null;
  final theirs = board.bySide(piece.color.opposite);
  final occupied = board.occupied;
  final direct = attacks(piece, first.to, occupied) & theirs;
  for (final front in direct.squares) {
    final beyond =
        attacks(piece, first.to, occupied.withoutSquare(front)) &
        theirs &
        attacks(piece, first.to, occupied).complement();
    for (final back in beyond.squares) {
      if (!between(first.to, back).has(front)) continue;
      final (frontRole, backRole) = (board.roleAt(front)!, board.roleAt(back)!);
      final frontWorth = frontRole == Role.king ? 100 : _values[frontRole]!;
      final backWorth = backRole == Role.king ? 100 : _values[backRole]!;
      if (backWorth > frontWorth && frontRole != Role.pawn && backWorth >= 9) {
        // The pinned piece must still stand there when it is taken.
        for (var i = 1; i < moves.length; i++) {
          if (moves[i].from == front || moves[i].from == back) break;
          if (i.isEven && moves[i].to == front) {
            // With a check, the piece may be lost because the king had to be seen to first.
            return after.isCheck ? null : Pins(name, pinned: frontRole, behind: backRole);
          }
        }
      }
      if (frontWorth > backWorth &&
          backRole != Role.pawn &&
          moves[1].from == front &&
          moves[2].from == first.to &&
          moves[2].to == back) {
        return Skewers(name, front: frontRole, won: backRole);
      }
    }
  }
  return null;
}
