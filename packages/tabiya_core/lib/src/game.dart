import 'dart:math';

import 'package:dartchess/dartchess.dart';

import 'position_key.dart';

/// Every way a game can end.
enum GameEnding {
  checkmate,
  stalemate,
  insufficientMaterial,
  repetition,
  fiftyMoves,
  timeout,
  resignation,
  agreement,
}

class GameResult {
  const GameResult(this.ending, {this.winner});

  final GameEnding ending;

  /// Null for a draw.
  final Side? winner;

  /// The score of [side]: 1, 0.5 or 0.
  double scoreFor(Side side) => winner == null ? 0.5 : (winner == side ? 1 : 0);

  @override
  bool operator ==(Object other) =>
      other is GameResult && other.ending == ending && other.winner == winner;

  @override
  int get hashCode => Object.hash(ending, winner);

  @override
  String toString() => '${ending.name} (${winner?.name ?? 'draw'})';
}

/// A game as a start position and the moves played from it.
class ChessGame {
  /// Throws a [FormatException] when a move does not fit, so that damaged data is noticed.
  ChessGame({this.startFen, Iterable<String> moves = const []})
    : _positions = [startFen == null ? Chess.initial : Chess.fromSetup(Setup.parseFen(startFen))] {
    for (final uci in moves) {
      final move = readMove(uci);
      if (move == null || !play(move)) throw FormatException('illegal move $uci', moves.join(' '));
    }
  }

  /// Null for the normal start.
  final String? startFen;

  final List<Position> _positions;
  final List<String> _moves = [];
  final List<String> _names = [];

  /// The moves in the form engines use, with castling as the king's two-square move.
  List<String> get moves => List.unmodifiable(_moves);

  /// The moves as people write them.
  List<String> get names => List.unmodifiable(_names);

  /// One more than there are moves: the start position comes first.
  List<Position> get positions => List.unmodifiable(_positions);

  Position get position => _positions.last;
  int get length => _moves.length;
  Move? get lastMove => readMove(_moves.lastOrNull);

  /// Plays a move if it is legal.
  bool play(Move move) {
    final normal = position.normalizeMove(move);
    if (!position.isLegal(normal)) return false;
    _moves.add(standardUci(position, normal));
    final (after, name) = position.makeSan(normal);
    _names.add(name);
    _positions.add(after);
    return true;
  }

  /// Takes back the last [count] moves.
  void takeBack([int count = 1]) {
    final keep = (length - count).clamp(0, length);
    _moves.length = keep;
    _names.length = keep;
    _positions.length = keep + 1;
  }

  /// Whether this position is on the board for the third time.
  bool get isRepetition {
    final key = positionKey(position);
    return _positions.where((p) => positionKey(p) == key).length >= 3;
  }

  /// How the board itself ended the game, or null while it goes on.
  ///
  /// Repetition and the fifty-move rule end it at once. Over the board a player has to claim them,
  /// which only confuses someone playing alone.
  GameResult? get result {
    final now = position;
    if (now.isCheckmate) return GameResult(GameEnding.checkmate, winner: now.turn.opposite);
    if (now.isStalemate) return const GameResult(GameEnding.stalemate);
    if (now.isInsufficientMaterial) return const GameResult(GameEnding.insufficientMaterial);
    if (isRepetition) return const GameResult(GameEnding.repetition);
    if (now.halfmoves >= 100) return const GameResult(GameEnding.fiftyMoves);
    return null;
  }

  /// What happens when the time of [side] runs out. It is a draw if the opponent could never mate.
  GameResult onTimeout(Side side) => GameResult(
    GameEnding.timeout,
    winner: position.hasInsufficientMaterial(side.opposite) ? null : side.opposite,
  );
}

/// The same position with the other side to move, to see what it threatens.
///
/// Null when that cannot be, because the side to move is in check or the game is over.
String? afterPassing(Position position) {
  if (position.isCheck || position.isGameOver) return null;
  final words = position.fen.split(' ');
  words[1] = position.turn.opposite == Side.white ? 'w' : 'b';
  // The right to take in passing is gone after another move.
  words[3] = '-';
  return readFen(words.join(' '));
}

/// What keeps an engine from looking at a position.
enum SetupFault {
  /// A side has no king, or more than one.
  kings,

  /// A pawn stands on the first or the last row.
  pawnRows,

  /// A side has more than eight pawns.
  pawns,

  /// A side has more extra pieces than pawns that could have become them.
  pieces,

  /// The side that has just moved is in check.
  check,

  /// Anything else that no game leads to, such as a check by three pieces.
  impossible,
}

/// Why an engine may not see a position, and which side is at fault. Null when it may.
///
/// Stockfish 19 does not refuse a position, it ends the process, and on a phone that is the app. So
/// everything from outside has to pass here first. The rules are those of `Position::set` in its
/// `position.cpp`. Its limit of 32 pieces needs no rule of its own, because no side can have more than
/// sixteen with the others.
({SetupFault what, Side side})? faultIn(Setup setup) {
  final board = setup.board;
  for (final side in Side.values) {
    if (board.piecesOf(side, Role.king).size != 1) return (what: SetupFault.kings, side: side);
  }
  for (final side in Side.values) {
    final pawns = board.piecesOf(side, Role.pawn);
    if (pawns.isIntersected(SquareSet.backranks)) return (what: SetupFault.pawnRows, side: side);
    if (pawns.size > 8) return (what: SetupFault.pawns, side: side);
    int extra(Role role, int atFirst) => max(board.piecesOf(side, role).size - atFirst, 0);
    final became =
        extra(Role.knight, 2) + extra(Role.bishop, 2) + extra(Role.rook, 2) + extra(Role.queen, 1);
    if (became > 8 - pawns.size) return (what: SetupFault.pieces, side: side);
  }
  try {
    final position = Chess.fromSetup(setup);
    // Shuffled starting positions castle differently, and moves are saved as in the usual game.
    for (final rook in position.castles.castlingRights.squares) {
      final side = rook.rank == Rank.first ? Side.white : Side.black;
      final isAtHome = rook.file == File.a || rook.file == File.h;
      if (!isAtHome || board.kingOf(side)?.file != File.e) {
        return (what: SetupFault.impossible, side: side);
      }
    }
    return null;
  } on PositionSetupException catch (error) {
    return error.cause == IllegalSetupCause.oppositeCheck
        ? (what: SetupFault.check, side: setup.turn.opposite)
        : (what: SetupFault.impossible, side: setup.turn);
  }
}

/// Reads a position someone typed or pasted. Returns null when an engine may not see it, or when the
/// game would already be over in it.
String? readFen(String text) {
  try {
    final setup = Setup.parseFen(text.trim());
    if (faultIn(setup) != null) return null;
    final position = Chess.fromSetup(setup);
    return ChessGame(startFen: position.fen).result == null ? position.fen : null;
  } catch (_) {
    return null;
  }
}
