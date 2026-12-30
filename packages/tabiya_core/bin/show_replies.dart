import 'dart:io';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/tabiya_core.dart';

/// Shows replies as people write moves, for reading over what `find_replies` found.
///
///     dart run tabiya_core:show_replies replies.txt [every Nth]
void main(List<String> args) {
  final every = args.length > 1 ? int.parse(args[1]) : 1;
  final replies = ReplyBook.parse(File(args.first).readAsStringSync()).all.toList();
  for (final (i, r) in replies.indexed) {
    if (r.isTaught || i % every != 0) continue;
    final (after, san) = r.before.makeSan(r.before.normalizeMove(Move.parse(r.uci)!));
    stdout.writeln(
      '${r.side.name} ${r.key}\n  $san  ${r.share ?? '-'}/1000 loses ${r.loss}'
      '${r.isBest ? ' BEST' : ''}${r.isTrap ? ' TRAP' : ''} -> ${_line(after, r.answer)}  now ${r.value}',
    );
    if (r.won case final gain?) stdout.writeln('     wins: ${_gain(gain)}');
    if (r.threatens case final gain?) stdout.writeln('     threat: ${_gain(gain)}');
    for (final slip in r.slips) {
      final reason = r.whyNot(slip);
      stdout.writeln(
        '     not ${after.makeSan(after.normalizeMove(Move.parse(slip.uci)!)).$2}: '
        '${reason == null ? 'nothing proven' : _gain(reason.gain)}',
      );
    }
  }
}

String _line(Position position, List<String> moves) {
  final names = <String>[];
  for (final uci in moves) {
    final (next, san) = position.makeSan(position.normalizeMove(Move.parse(uci)!));
    names.add(san);
    position = next;
  }
  return names.join(' ');
}

String _gain(Gain gain) => switch (gain) {
  Mates(:final inMoves) => '${gain.move} mates in $inMoves',
  WinsPiece(:final piece, :final square, :final isFree) =>
    '${gain.move} wins the ${piece.name} on ${square.name}${isFree ? ' for nothing' : ''}',
  WinsExchange(:final won, :final given) => '${gain.move} wins a ${won.name} for a ${given.name}',
  TakesBack(:final won, :final lost) => '${gain.move} takes a ${won.name} for the ${lost.name}',
  Forks(:final targets, :final won) =>
    '${gain.move} forks ${targets.map((r) => r.name).join(' and ')}, wins the ${won.name}',
  Pins(:final pinned, :final behind) =>
    '${gain.move} pins the ${pinned.name} to the ${behind.name}',
  Skewers(:final front, :final won) =>
    '${gain.move} skewers the ${front.name}, wins the ${won.name}',
};
