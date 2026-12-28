import 'package:dartchess/dartchess.dart';

/// The move someone typed, or null when it is none in [position], or more than one.
///
/// Reads what a book writes (`Nf3`, `exd5`, `O-O`), two squares (`e2e4`, `e2 to e4`), and whole words
/// (`knight f3`), in small letters too. A pawn becomes a queen unless another piece is named. [words]
/// are the names of the pieces in the learner's language.
Move? readTypedMove(Position position, String text, {Map<String, Role> words = const {}}) {
  var typed = text.trim().replaceFirst(RegExp(r'^\d+\s*\.+\s*'), '');
  Role? named;
  for (final MapEntry(key: word, value: role) in words.entries) {
    if (typed.toLowerCase().startsWith('${word.toLowerCase()} ')) {
      named = role;
      typed = typed.substring(word.length);
      break;
    }
  }
  typed = typed.replaceAll(RegExp(r'takes|to|[\s:x+#!?=-]', caseSensitive: false), '');
  switch (typed.toLowerCase().replaceAll('0', 'o')) {
    case 'oo':
      return position.parseSan('O-O');
    case 'ooo':
      return position.parseSan('O-O-O');
  }

  final parts = RegExp(
    r'^([kqrbn])??([a-h])?([1-8])?([a-h][1-8])([qrbn])?$',
    caseSensitive: false,
  ).firstMatch(typed);
  if (parts == null) return null;
  final to = Square.fromName(parts[4]!.toLowerCase());
  final becomes = parts[5] == null ? Role.queen : Role.fromChar(parts[5]!)!;
  Move? find(Role? role, String? file, String? rank) {
    final found = [
      for (final MapEntry(key: from, value: targets) in position.legalMoves.entries)
        if (targets.has(to) &&
            (role == null || position.board.roleAt(from) == role) &&
            (file == null || from.name[0] == file.toLowerCase()) &&
            (rank == null || from.name[1] == rank))
          from,
    ];
    if (found.length != 1) return null;
    final isLast = to.rank == Rank.first || to.rank == Rank.eighth;
    final promotes = isLast && position.board.roleAt(found.single) == Role.pawn;
    return NormalMove(from: found.single, to: to, promotion: promotes ? becomes : null);
  }

  final (letter, file, rank) = (parts[1], parts[2], parts[3]);
  if (named != null) return letter == null ? find(named, file, rank) : null;
  if (letter != null) return find(Role.fromChar(letter), file, rank);
  // Two squares say it all, whatever stands on the first.
  if (file != null && rank != null) return find(null, file, rank);
  // Without a capital, `bc4` may be a pawn or a bishop. The pawn comes first, as in a book.
  final pawn = file == 'B' ? null : find(Role.pawn, file, rank);
  return pawn ?? (file?.toLowerCase() == 'b' ? find(Role.bishop, null, rank) : null);
}
