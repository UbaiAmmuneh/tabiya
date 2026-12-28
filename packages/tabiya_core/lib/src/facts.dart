import 'package:dartchess/dartchess.dart';

/// What each piece is worth in pawns, as lessons count it.
const pieceValues = {Role.pawn: 1, Role.knight: 3, Role.bishop: 3, Role.rook: 5, Role.queen: 9};

/// Checks a fact about a position, such as `isolated:d4`. A claim is about a move, a fact is not.
///
/// Returns null when it is true, or a sentence saying why it is not. A fact that makes no sense, such
/// as one about a pawn that is not there, throws a [FormatException]. The difference matters: wrong
/// answers in lessons are proven by false facts, and a typing mistake must not count as proof.
///
/// [position] is null for a board without both kings, as the first lessons use.
String? checkFact(String fact, Board board, [Position? position]) {
  if (fact.startsWith('not ')) {
    final denied = fact.substring(4);
    return checkFact(denied, board, position) == null ? '"$denied" is true' : null;
  }
  final colon = fact.indexOf(':');
  final name = colon < 0 ? fact : fact.substring(0, colon);
  final argument = colon < 0 ? '' : fact.substring(colon + 1);

  Never bad(String why) => throw FormatException('$why in "$fact"');
  Square square(String text) => Square.parse(text) ?? bad('"$text" is not a square');
  Piece pieceOn(Square at) => board.pieceAt(at) ?? bad('there is no piece on ${at.name}');
  Position whole() => position ?? bad('both kings are needed');
  Side side(String text) => Side.values.asNameMap()[text] ?? bad('"$text" is not a side');
  (String, String) pair(String separator) {
    final parts = argument.split(separator);
    return parts.length == 2 ? (parts[0], parts[1]) : bad('one "$separator" is needed');
  }

  (Square, Side) pawn() {
    final at = square(argument);
    final piece = pieceOn(at);
    return piece.role == Role.pawn ? (at, piece.color) : bad('there is no pawn on ${at.name}');
  }

  int file(String text) {
    final at = 'abcdefgh'.indexOf(text);
    return text.length == 1 && at >= 0 ? at : bad('"$text" is not a file');
  }

  switch (name) {
    case 'attacks':
      final (from, targets) = pair('-');
      final at = square(from);
      final reach = attacks(pieceOn(at), at, board.occupied);
      for (final target in targets.split(',').map(square)) {
        if (!reach.has(target)) return 'the piece on $from does not attack ${target.name}';
      }
      return null;
    case 'attacked':
      final (at, by) = pair('=');
      return board.attacksTo(square(at), side(by)).isEmpty ? '$by does not attack $at' : null;
    case 'defended':
      final at = square(argument);
      return board.attacksTo(at, pieceOn(at).color).isEmpty ? '$argument is not defended' : null;
    case 'loose':
      final at = square(argument);
      final color = pieceOn(at).color;
      if (board.attacksTo(at, color.opposite).isEmpty) return '$argument is not attacked';
      return board.attacksTo(at, color).isEmpty ? null : '$argument is defended';
    case 'pinned':
      final at = square(argument);
      final color = pieceOn(at).color;
      final king = board.kingOf(color) ?? bad('its king is needed');
      final open = board.occupied.withoutSquare(at);
      for (final from in board.bySide(color.opposite).squares) {
        final piece = board.pieceAt(from)!;
        if (attacks(piece, from, open).has(king) && between(from, king).has(at)) return null;
      }
      return 'the piece on $argument is not pinned to its king';
    case 'check':
      return whole().isCheck ? null : 'not check';
    case 'mate':
      return whole().isCheckmate ? null : 'not checkmate';
    case 'stalemate':
      return whole().isStalemate ? null : 'not stalemate';
    case 'dead':
      return whole().isInsufficientMaterial ? null : 'there is enough material to mate';
    case 'legal':
      if (!RegExp(
        r'^(O-O(-O)?|[KQRBN]?[a-h]?[1-8]?x?[a-h][1-8](=[QRBN])?)[+#]?$',
      ).hasMatch(argument)) {
        bad('"$argument" is not a move');
      }
      final move = whole().parseSan(argument);
      if (move == null) return '$argument is not legal';
      final exact = whole().makeSan(move).$2;
      return exact == argument ? null : '$argument should be written $exact';
    case 'passed':
      final (at, color) = pawn();
      final stopper = _enemyPawnsAhead(board, at, color, reach: 1).firstOrNull;
      return stopper == null ? null : 'the pawn on ${stopper.name} can stop it';
    case 'isolated':
      final (at, color) = pawn();
      final friend = _pawns(board, color).where((s) => (s.file - at.file).abs() == 1).firstOrNull;
      return friend == null ? null : 'the pawn on ${friend.name} is next to it';
    case 'doubled':
      final (at, color) = pawn();
      final count = _pawns(board, color).where((s) => s.file == at.file).length;
      return count > 1 ? null : 'it is alone on its file';
    case 'backward':
      final (at, color) = pawn();
      final neighbours = _pawns(board, color).where((s) => (s.file - at.file).abs() == 1);
      if (neighbours.isEmpty) return 'it is isolated';
      final helper = neighbours.where((s) => !_isAhead(s, at, color)).firstOrNull;
      if (helper != null) return 'the pawn on ${helper.name} can defend it';
      final front = Square.fromCoords(at.file, Rank(at.rank + (color == Side.white ? 1 : -1)));
      final guards = board.attacksTo(front, color.opposite) & board.pawns;
      return guards.isEmpty ? 'no enemy pawn stops it from moving up' : null;
    case 'outpost':
      final (text, owner) = pair('=');
      final (at, color) = (square(text), side(owner));
      final height = color == Side.white ? at.rank : 7 - at.rank;
      if (height < 3 || height > 5) return '$text is not in the opponent\'s half or just before it';
      if ((board.attacksTo(at, color) & board.pawns).isEmpty) return 'no pawn supports $text';
      final chaser = _enemyPawnsAhead(
        board,
        at,
        color,
        reach: 1,
      ).where((s) => s.file != at.file).firstOrNull;
      return chaser == null ? null : 'the pawn on ${chaser.name} can chase a piece away';
    case 'open':
      final at = file(argument);
      final blocker = board.pawns.squares.where((s) => s.file == at).firstOrNull;
      return blocker == null ? null : 'there is a pawn on ${blocker.name}';
    case 'half-open':
      final (text, owner) = pair('=');
      final (at, color) = (file(text), side(owner));
      if (_pawns(board, color).any((s) => s.file == at)) return '$owner has a pawn there';
      return _pawns(board, color.opposite).any((s) => s.file == at) ? null : 'it is fully open';
    case 'value':
      final (text, amount) = pair('=');
      final value = pieceValues[Role.values.asNameMap()[text]] ?? bad('"$text" has no value');
      final said = int.tryParse(amount) ?? bad('"$amount" is not a number');
      return value == said ? null : 'a $text is worth $value';
    case 'ahead':
      final (owner, amount) = pair('=');
      final said = int.tryParse(amount) ?? bad('"$amount" is not a number');
      final lead = _material(board, side(owner)) - _material(board, side(owner).opposite);
      return lead == said ? null : '$owner is ahead by $lead';
    case 'light' || 'dark':
      final at = square(argument);
      final isLight = (at.file + at.rank).isOdd;
      return isLight == (name == 'light') ? null : '$argument is not a $name square';
    default:
      bad('there is no fact called "$name"');
  }
}

/// The squares a rule such as `moves d3` stands for. Throws a [FormatException] for a bad rule.
SquareSet squaresFor(String rule, Board board, [Position? position]) {
  final [name, ...arguments] = rule.split(RegExp(r'\s+'));
  Never bad(String why) => throw FormatException('$why in "$rule"');
  String argument(int at) => at < arguments.length ? arguments[at] : bad('something is missing');
  Square square(String text) => Square.parse(text) ?? bad('"$text" is not a square');
  Side side(String text) => Side.values.asNameMap()[text] ?? bad('"$text" is not a side');
  Piece pieceOn(Square at) => board.pieceAt(at) ?? bad('there is no piece on ${at.name}');

  switch (name) {
    case 'moves':
      return _movesOf(square(argument(0)), pieceOn(square(argument(0))), board, position);
    case 'attacks':
      final at = square(argument(0));
      return attacks(pieceOn(at), at, board.occupied);
    case 'attacked':
      final by = side(argument(0));
      return board
          .bySide(by)
          .squares
          .fold(
            SquareSet.empty,
            (all, from) => all | attacks(board.pieceAt(from)!, from, board.occupied),
          );
    case 'attackers':
      return board.attacksTo(square(argument(0)), side(argument(1)));
    case 'pieces':
      return board.bySide(side(argument(0)));
    case 'loose':
      final color = side(argument(0));
      return SquareSet.fromSquares([
        for (final at in board.bySide(color).squares)
          if (board.pieceAt(at)!.role != Role.king &&
              board.attacksTo(at, color.opposite).isNotEmpty &&
              board.attacksTo(at, color).isEmpty)
            at,
      ]);
    case 'file':
      final file = 'abcdefgh'.indexOf(argument(0));
      if (file < 0 || argument(0).length != 1) bad('"${argument(0)}" is not a file');
      return SquareSet.fromSquares(Square.values.where((s) => s.file == file));
    case 'rank':
      final rank = int.tryParse(argument(0)) ?? 0;
      if (rank < 1 || rank > 8) bad('"${argument(0)}" is not a rank');
      return SquareSet.fromSquares(Square.values.where((s) => s.rank == rank - 1));
    case 'square':
      argument(0);
      return SquareSet.fromSquares(arguments.map(square));
    default:
      bad('there is no rule called "$name"');
  }
}

/// Where a piece may go, whoever's turn it is. Castling counts as the square the king lands on.
SquareSet _movesOf(Square from, Piece piece, Board board, Position? position) {
  if (position != null) {
    final ready = position.turn == piece.color
        ? position
        : position.copyWith(turn: piece.color, epSquare: null);
    return SquareSet.fromSquares([
      for (final to in ready.legalMovesOf(from).squares)
        if (piece.role == Role.king && board.pieceAt(to)?.color == piece.color)
          Square.fromCoords(to.file > from.file ? File.g : File.c, from.rank)
        else
          to,
    ]);
  }
  if (piece.role != Role.pawn) {
    return attacks(piece, from, board.occupied).diff(board.bySide(piece.color));
  }
  final isWhite = piece.color == Side.white;
  final step = isWhite ? 1 : -1;
  final targets = attacks(piece, from, board.occupied) & board.bySide(piece.color.opposite);
  final ahead = [
    for (final distance in [1, if (from.rank == (isWhite ? 1 : 6)) 2])
      if (from.rank + step * distance case final rank && >= 0 && < 8)
        Square.fromCoords(from.file, Rank(rank)),
  ].takeWhile((s) => !board.occupied.has(s));
  return targets | SquareSet.fromSquares(ahead);
}

/// The fewest moves in which the piece on [from] can visit all [stars] with nobody moving in
/// between, or null when it cannot. Its own pieces are in the way.
int? fewestMoves(Board board, Square from, Set<Square> stars) {
  final piece = board.pieceAt(from);
  if (piece == null || piece.role == Role.pawn) return null;
  final goals = stars.toList();
  final rest = board.occupied.withoutSquare(from);
  final all = (1 << goals.length) - 1;
  var edge = {(from, 0)};
  final seen = {...edge};
  for (var moves = 0; edge.isNotEmpty; moves++) {
    if (edge.any((state) => state.$2 == all)) return moves;
    edge = {
      for (final (at, got) in edge)
        for (final to in attacks(piece, at, rest).diff(rest).squares)
          if (seen.add((to, got | (goals.contains(to) ? 1 << goals.indexOf(to) : 0))))
            (to, got | (goals.contains(to) ? 1 << goals.indexOf(to) : 0)),
    };
  }
  return null;
}

Iterable<Square> _pawns(Board board, Side side) => (board.pawns & board.bySide(side)).squares;

bool _isAhead(Square square, Square of, Side side) =>
    side == Side.white ? square.rank > of.rank : square.rank < of.rank;

/// Enemy pawns in front of [at], on its own file and up to [reach] files beside it.
Iterable<Square> _enemyPawnsAhead(Board board, Square at, Side side, {required int reach}) =>
    _pawns(
      board,
      side.opposite,
    ).where((s) => (s.file - at.file).abs() <= reach && _isAhead(s, at, side));

int _material(Board board, Side side) => board
    .bySide(side)
    .squares
    .fold(0, (sum, at) => sum + (pieceValues[board.pieceAt(at)!.role] ?? 0));
