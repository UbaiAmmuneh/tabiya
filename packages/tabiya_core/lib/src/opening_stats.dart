import 'dart:convert';
import 'dart:typed_data';

/// Rating bands for opening statistics, by the average of both players' ratings.
enum RatingBand {
  under1200('Under 1200', 0),
  from1200('1200 to 1599', 1200),
  from1600('1600 to 1999', 1600),
  from2000('2000 and above', 2000);

  const RatingBand(this.label, this.floor);
  final String label;
  final int floor;

  static RatingBand of(num rating) => values.lastWhere((b) => rating >= b.floor);
}

/// How often a move was played in one band, and how those games ended.
class MoveCount {
  const MoveCount(this.white, this.draws, this.black);
  static const zero = MoveCount(0, 0, 0);

  final int white;
  final int draws;
  final int black;
  int get total => white + draws + black;

  MoveCount operator +(MoveCount o) => MoveCount(white + o.white, draws + o.draws, black + o.black);
}

/// What people play in one position.
class MoveStats {
  const MoveStats(this.uci, this.bands);

  final String uci;

  /// One count per [RatingBand], in order.
  final List<MoveCount> bands;
  int get total => bands.fold(0, (n, b) => n + b.total);
}

/// A 64-bit hash of a position key, small enough to be a database's integer key.
int positionHash(String key) {
  var hash = 0xcbf29ce484222325;
  for (final byte in ascii.encode(key)) {
    hash = (hash ^ byte) * 0x100000001b3;
  }
  // FNV mixes its high bits poorly, so finish with a proper avalanche step.
  hash ^= hash >>> 33;
  hash *= 0xff51afd7ed558ccd;
  return hash ^ (hash >>> 33);
}

/// Packs a position's moves into a few bytes per move.
Uint8List packMoves(List<MoveStats> moves) {
  final out = BytesBuilder();
  void number(int n) {
    while (n >= 0x80) {
      out.addByte(n & 0x7f | 0x80);
      n >>= 7;
    }
    out.addByte(n);
  }

  for (final move in moves) {
    int square(int at) => move.uci.codeUnitAt(at) - 97 + (move.uci.codeUnitAt(at + 1) - 49) * 8;
    final promotion = move.uci.length > 4 ? 'nbrq'.indexOf(move.uci[4]) + 1 : 0;
    number(square(0) | square(2) << 6 | promotion << 12);
    for (final band in move.bands) {
      number(band.white);
      number(band.draws);
      number(band.black);
    }
  }
  return out.toBytes();
}

List<MoveStats> unpackMoves(Uint8List bytes) {
  var at = 0;
  int number() {
    var value = 0, shift = 0;
    while (true) {
      final byte = bytes[at++];
      value |= (byte & 0x7f) << shift;
      if (byte < 0x80) return value;
      shift += 7;
    }
  }

  String square(int n) => String.fromCharCodes([97 + n % 8, 49 + n ~/ 8]);
  final moves = <MoveStats>[];
  while (at < bytes.length) {
    final code = number();
    final promotion = code >> 12;
    moves.add(
      MoveStats(
        '${square(code & 63)}${square(code >> 6 & 63)}${promotion == 0 ? '' : 'nbrq'[promotion - 1]}',
        [for (final _ in RatingBand.values) MoveCount(number(), number(), number())],
      ),
    );
  }
  return moves;
}
