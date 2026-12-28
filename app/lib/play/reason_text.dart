import 'package:dartchess/dartchess.dart' show Side, Square;
import 'package:tabiya_core/tabiya_core.dart';

import '../l10n/app_localizations.dart';

/// What a line of moves wins, in a sentence that begins with its first move.
///
/// [by] is the opponent when it is their answer. Both sides often play moves with the same name.
String gainText(Strings strings, Gain gain, {Side? by}) {
  final move = by == null ? gain.move : strings.moveBy(by.name, gain.move);
  return switch (gain) {
    Mates(:final inMoves) => strings.gainMate(move, inMoves),
    WinsPiece(:final piece, :final square, isFree: true) => strings.gainFree(
      move,
      piece.name,
      square.name,
    ),
    WinsPiece(:final piece, :final square) => strings.gainPiece(move, piece.name, square.name),
    WinsExchange(:final won, :final given) => strings.gainTrade(move, won.name, given.name),
    TakesBack(:final won, :final lost) => strings.gainTakeBack(move, won.name, lost.name),
    Forks(targets: [final first, final second, ...]) when first == second => strings.gainForkSame(
      move,
      first.name,
    ),
    Forks(:final targets, :final won) => strings.gainFork(
      move,
      targets.first.name,
      // The piece that falls is always among the two that are named.
      (won == targets.first ? targets[1] : won).name,
      won.name,
    ),
    Pins(:final pinned, :final behind) => strings.gainPin(move, pinned.name, behind.name),
    Skewers(:final front, :final won) => strings.gainSkewer(move, front.name, won.name),
  };
}

/// `queenside`, `centre` or `kingside`.
String areaOf(Square square) => switch (square.file) {
  < 3 => 'queenside',
  > 4 => 'kingside',
  _ => 'centre',
};

/// Says that a move ended the game in a draw, and why.
String drawText(Strings strings, GameEnding ending) =>
    '${strings.wouldBeDraw} ${strings.endingOf(ending.name)}';
