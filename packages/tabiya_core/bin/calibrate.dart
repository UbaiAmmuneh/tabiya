import 'dart:io' as io;
import 'dart:math';

import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/process_engine.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Plays bots against each other and estimates their relative strength.
///
///     dart run tabiya_core:calibrate [--levels=5,6,10] [--games=40] [--workers=4] [--seconds=55]
///     dart run tabiya_core:calibrate --bots=m:1100:2,m:1500:0.6,s:2000:40000 --anchor=1
///
/// `--levels` measures rungs of the ladder and `--bots` tries out settings: `m:network:variety`
/// or `s:elo:nodes`. Each bot plays its next [span] neighbours. Ratings come
/// from all games together and are relative: the bot at index `--anchor` is fixed at 1500.
Future<void> main(List<String> args) async {
  String option(String name, String fallback) => args
      .firstWhere((a) => a.startsWith('--$name='), orElse: () => '--$name=$fallback')
      .split('=')[1];
  final bots = _bots(option('bots', ''), option('levels', ''));
  final numbers = [for (var i = 0; i < bots.length; i++) i];
  final span = int.parse(option('span', '2'));
  final deadline = DateTime.now().add(Duration(seconds: int.parse(option('seconds', '55'))));
  final networks = option('networks', '../../app/assets/engines/maia');
  _stockfish = option('stockfish', _stockfish);
  if (!io.File(_stockfish).existsSync()) {
    io.stderr.writeln('No engine at $_stockfish. Build it with tools/build-light-engine.sh.');
    io.exitCode = 2;
    return;
  }

  // Changing opponent makes Lc0 load another network, so a pairing is played in batches of ten.
  // Batches are dealt out in rounds: stopping early still leaves every pairing with some games.
  final pairings = [
    for (var i = 0; i < numbers.length; i++)
      for (var j = i + 1; j < numbers.length && j <= i + span; j++) (numbers[i], numbers[j]),
  ];
  const batch = 5;
  final jobs = [
    for (var round = 0; round < int.parse(option('games', '40')) ~/ (2 * batch); round++)
      for (final (a, b) in pairings)
        [
          for (var game = 0; game < batch; game++)
            for (final forward in [true, false])
              (a: a, b: b, forward: forward, opening: _openings[(round * batch + game) % 12]),
        ],
  ].reversed.toList();

  final results = <(int, int), List<double>>{};
  var played = 0, plies = 0;
  await Future.wait([
    for (var w = 0; w < int.parse(option('workers', '4')); w++)
      () async {
        final seats = [_Seat(networks), _Seat(networks)];
        while (jobs.isNotEmpty && DateTime.now().isBefore(deadline)) {
          for (final (:a, :b, :forward, :opening) in jobs.removeLast()) {
            // Stop between pairs of games, so both bots have had each colour equally often.
            if (forward && DateTime.now().isAfter(deadline)) break;
            // Each bot keeps its seat, and with it its loaded network. Only the colour changes.
            final (score, length) = await _play(
              forward ? (bots[a].$2, seats[0]) : (bots[b].$2, seats[1]),
              forward ? (bots[b].$2, seats[1]) : (bots[a].$2, seats[0]),
              opening,
            );
            played++;
            plies += length;
            (results[(a, b)] ??= []).add(forward ? score : 1 - score);
          }
        }
        for (final seat in seats) {
          await seat.dispose();
        }
      }(),
  ]);

  io.stdout.writeln(
    '$played games, ${jobs.length} batches not reached, average ${plies ~/ max(1, played)} plies',
  );
  final ratings = _fit(numbers, results, int.parse(option('anchor', '0')));
  for (final i in numbers) {
    final games = results.entries.where((e) => e.key.$1 == i || e.key.$2 == i);
    final count = games.fold(0, (n, e) => n + e.value.length);
    io.stdout.writeln(
      '${'$i'.padLeft(2)}  ${bots[i].$1.padRight(16)} measured ${'${ratings[i]!.round()}'.padLeft(5)}'
      '  ($count games)',
    );
  }
  for (final pair
      in results.keys.toList()..sort((a, b) => a.$1 != b.$1 ? a.$1 - b.$1 : a.$2 - b.$2)) {
    final scores = results[pair]!;
    final share = scores.reduce((a, b) => a + b) / scores.length;
    io.stdout.writeln(
      '  ${pair.$2} scores ${((1 - share) * 100).round()}% against ${pair.$1} (${scores.length} games)',
    );
  }
}

/// Named bots, from settings given on the command line or from the ladder.
List<(String, BotStyle)> _bots(String custom, String levels) {
  if (custom.isEmpty) {
    final wanted = levels.isEmpty ? null : levels.split(',').map(int.parse).toSet();
    return [
      for (final level in botLevels)
        if (wanted == null || wanted.contains(level.number)) ('level ${level.number}', level.style),
    ];
  }
  return [
    for (final spec in custom.split(','))
      (
        spec,
        switch (spec.split(':')) {
          ['m', final network, final variety] => BotStyle.maia(
            int.parse(network),
            variety: double.parse(variety),
          ),
          ['s', final elo, final nodes] => BotStyle.stockfish(
            elo == 'full' ? null : int.parse(elo),
            nodes: int.parse(nodes),
          ),
          _ => throw FormatException('unknown bot', spec),
        },
      ),
  ];
}

const _openings = [
  'e2e4 e7e5 g1f3 b8c6',
  'd2d4 d7d5 c2c4 e7e6',
  'e2e4 c7c5 g1f3 d7d6',
  'd2d4 g8f6 c2c4 g7g6',
  'e2e4 e7e6 d2d4 d7d5',
  'c2c4 e7e5 b1c3 g8f6',
  'e2e4 c7c6 d2d4 d7d5',
  'g1f3 d7d5 g2g3 g8f6',
  'e2e4 d7d5 e4d5 d8d5',
  'd2d4 d7d5 c1f4 g8f6',
  'e2e4 e7e5 f1c4 g8f6',
  'd2d4 f7f5 g2g3 g8f6',
];

/// The app's own engine, built by `tools/build-light-engine.sh`.
///
/// Never the desktop Stockfish: its network is a hundred times larger, so it plays differently.
var _stockfish = '../../build/light-engine/stockfish-light';

/// One side of the board, with its own engines so both players never share a process.
class _Seat {
  _Seat(this.networks);
  final String networks;
  final Map<BotEngine, UciEngine> _engines = {};

  Future<String?> move(BotStyle level, List<String> moves) async {
    final engine = _engines[level.engine] ??= UciEngine(
      await ProcessTransport.start(switch (level.engine) {
        BotEngine.stockfish => _stockfish,
        BotEngine.maia => 'lc0',
      }),
    );
    final result = await engine.search(
      moves: moves,
      limit: level.limit,
      options: {
        ...level.options,
        // The phone has no GPU path, so the Mac must not use one either.
        if (level.engine == BotEngine.maia) ...{
          'WeightsFile': '$networks/${level.network}',
          'Backend': 'eigen',
          'Threads': '1',
        },
      },
    );
    return result.bestMove;
  }

  Future<void> dispose() async {
    for (final engine in _engines.values) {
      await engine.dispose();
    }
  }
}

/// Returns White's score and the game's length.
Future<(double, int)> _play(
  (BotStyle, _Seat) white,
  (BotStyle, _Seat) black,
  String opening,
) async {
  final moves = opening.split(' ');
  Position position = Chess.initial;
  final seen = <String, int>{};
  for (final uci in moves) {
    position = position.play(position.normalizeMove(Move.parse(uci)!));
  }
  while (moves.length < 240) {
    final outcome = position.outcome;
    if (outcome != null) {
      return (
        switch (outcome.winner) {
          Side.white => 1.0,
          Side.black => 0.0,
          null => 0.5,
        },
        moves.length,
      );
    }
    final repeats = seen.update(positionKey(position), (n) => n + 1, ifAbsent: () => 1);
    if (repeats >= 3 || position.halfmoves >= 100) return (0.5, moves.length);
    final whiteToMove = position.turn == Side.white;
    final (style, seat) = whiteToMove ? white : black;
    final uci = await seat.move(style, moves);
    moves.add(uci!);
    position = position.play(position.normalizeMove(Move.parse(uci)!));
  }
  return (0.5, moves.length);
}

/// Maximum-likelihood Elo from all results, with one shared virtual draw per pairing so that a
/// clean sweep gives a large rating gap instead of an infinite one.
Map<int, double> _fit(List<int> numbers, Map<(int, int), List<double>> results, int anchor) {
  final ratings = {for (final n in numbers) n: 1500.0};
  for (var step = 0; step < 20000; step++) {
    final push = {for (final n in numbers) n: 0.0};
    for (final MapEntry(key: (a, b), value: scores) in results.entries) {
      final expected = 1 / (1 + pow(10, (ratings[b]! - ratings[a]!) / 400));
      final error = scores.reduce((x, y) => x + y) + 0.5 - expected * (scores.length + 1);
      push[a] = push[a]! + error;
      push[b] = push[b]! - error;
    }
    for (final n in numbers) {
      ratings[n] = ratings[n]! + 4 * push[n]!;
    }
  }
  final shift = 1500 - ratings[anchor]!;
  return ratings.map((n, r) => MapEntry(n, r + shift));
}
