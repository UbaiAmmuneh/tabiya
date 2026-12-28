import 'package:dartchess/dartchess.dart';

import 'claims.dart';

const _san = r'(?:O-O-O|O-O|[KQRBN]?[a-h]?[1-8]?x?[a-h][1-8](?:=[QRBN])?)[+#]?';
final _start = RegExp('(?<![a-zA-Z0-9])(\\d+)(\\.\\.\\.|\\.) ?($_san)(?![a-zA-Z0-9])[!?]*');
final _next = RegExp('^ (?:(\\d+)(\\.\\.\\.|\\.) ?)?($_san)(?![a-zA-Z0-9])[!?]*');

/// A move without a number: `...d5` for Black, `Nxe5` for White. A plain `d4` may be a square.
final _loose = RegExp(
  '(?<![a-zA-Z0-9.])(?:(\\.\\.\\.)($_san)|([KQRBN][a-h]?[1-8]?x?[a-h][1-8]|[a-h]x[a-h][1-8]|O-O-O|O-O))'
  '(?![a-zA-Z0-9-])',
);

/// An open file is one without pawns. With a pawn of one side on it, it is half open.
final _openFile = RegExp(r'(?<!half-)\bopen ([a-h])-file', caseSensitive: false);
final _mate = RegExp(r'^,? (?:is |and |with )?(?:check)?mate\b');

/// Plays through every numbered move in a text, such as `4...Qg5! 5. Nxf7 Qxg2`.
///
/// Lesson text often shows a short line, and a wrong one teaches nonsense. [path] holds the
/// positions the text may start from: entry n is the position after n half-moves.
/// Moves without a number, such as `...Bg4`, have to be playable in one of the [loose] positions
/// or after an earlier such move, whoever's turn it is.
/// A file called open has to be without pawns in one of these positions, or in one a shown line leads to.
/// Returns a sentence for every move that cannot be played as written.
List<String> checkProse(String text, List<Position> path, {List<Position> loose = const []}) {
  final problems = <String>[];
  var unread = text;
  void read(Match match, int from) {
    final start = from + match.start;
    final end = from + match.end;
    unread = unread.replaceRange(start, end, ' ' * (end - start));
  }

  final seen = [...path, ...loose];
  var line = [...path];
  var at = 0;
  while (true) {
    final start = _start.allMatches(text, at).firstOrNull;
    if (start == null) break;
    read(start, 0);
    var match = start as Match;
    at = start.end;
    var ply = _ply(match);
    while (true) {
      final written = '${match[0]}'.trim();
      if (ply >= line.length) {
        problems.add('"$written" is beyond the moves shown so far');
        break;
      }
      final san = match[3]!;
      final position = line[ply];
      final move = position.parseSan(san);
      if (move == null) {
        problems.add('"$written" cannot be played there');
        break;
      }
      final (after, exact) = position.makeSan(move);
      if (exact != san) problems.add('"$written" should be written $exact');
      line = [...line.take(ply + 1), after];
      seen.add(after);
      ply++;
      final rest = text.substring(at);
      if (_mate.hasMatch(rest) && !after.isCheckmate) problems.add('"$written" is not checkmate');
      final next = _next.firstMatch(rest);
      if (next == null || (next[1] != null && _ply(next) != ply)) break;
      read(next, at);
      match = next;
      at += next.end;
    }
  }
  if (loose.isNotEmpty) problems.addAll(_checkLoose(unread, loose));
  for (final match in _openFile.allMatches(text)) {
    final file = SquareSet.fromFile(File.fromName(match[1]!));
    if (seen.every((position) => position.board.pawns.isIntersected(file))) {
      problems.add('the ${match[1]}-file is not open, there is a pawn on it');
    }
  }
  return problems;
}

List<String> _checkLoose(String text, List<Position> from) {
  final problems = <String>[];
  final reached = [...from];
  for (final match in _loose.allMatches(text)) {
    final side = match[1] == null ? Side.white : Side.black;
    final san = (match[2] ?? match[3])!;
    final after = <Position>[];
    for (final position in reached) {
      final ready = position.turn == side ? position : passTurn(position);
      final move = ready?.parseSan(san);
      if (move != null) after.add(ready!.playUnchecked(move));
    }
    if (after.isEmpty) problems.add('"${match[0]}" cannot be played there');
    reached.addAll(after);
  }
  return problems;
}

/// Half-moves played before the numbered move in [match].
int _ply(Match match) => (int.parse(match[1]!) - 1) * 2 + (match[2] == '.' ? 0 : 1);
