import 'uci.dart';

/// The engine a bot runs on.
enum BotEngine {
  /// Lc0 with a Maia network, which plays the moves people of a given rating choose.
  maia,

  /// Stockfish 19.
  stockfish,
}

/// One rung of the ladder the learner climbs.
class BotLevel {
  const BotLevel(this.number, this.rating, this.style);

  final int number;

  /// An approximate Lichess rapid rating, shown to the learner.
  final int rating;
  final BotStyle style;

  BotEngine get engine => style.engine;
  SearchLimit get limit => style.limit;
  Map<String, String> get options => style.options;

  /// The Maia network's file name.
  String? get network => style.network;
}

/// How a bot plays, separate from its place on the ladder.
class BotStyle {
  const BotStyle._(this.engine, this.limit, this.options, [this.network]);

  /// Plays the moves people rated about [trainedOn] choose.
  ///
  /// Maia looks at one position only: searching deeper would replace its human choice with an
  /// engine's. [variety] is how freely it strays from its favourite move.
  ///
  /// Variety separates these bots far more than the network does. Playing each other, the nine
  /// networks span only about 125 points, while the 1100 network alone covers about 1000 points
  /// between a variety of 8 and 1. That also gives beginners an opponent whose mistakes look
  /// human, which a weakened engine's do not.
  factory BotStyle.maia(int trainedOn, {required double variety}) =>
      BotStyle._(BotEngine.maia, const SearchLimit(nodes: 1), {
        'PolicyTemperature': '1.0',
        'Temperature': variety.toString(),
        'TempDecayDelayMoves': '5',
        'TempDecayMoves': '20',
        'TempEndgame': (variety * 0.6).toStringAsFixed(2),
      }, 'maia-$trainedOn.pb.gz');

  /// Stockfish held to [elo] on its own scale, or at full strength when null.
  factory BotStyle.stockfish(int? elo, {required int nodes}) =>
      BotStyle._(BotEngine.stockfish, SearchLimit(nodes: nodes), {
        'UCI_LimitStrength': '${elo != null}',
        if (elo != null) 'UCI_Elo': '$elo',
        'MultiPV': '1',
        'Threads': '1',
        'Hash': '32',
      });

  final BotEngine engine;
  final SearchLimit limit;
  final Map<String, String> options;
  final String? network;
}

/// Every bot, weakest first.
///
/// The steps come from matches between the bots (`bin/calibrate.dart`). The scale is tied to people
/// through maia1, maia5 and maia9, public bots with rapid ratings of 1468, 1582 and 1750 on Lichess.
/// Only levels 8 to 10 are close to those bots, so ratings further away are rougher.
final List<BotLevel> botLevels = [
  BotLevel(1, 450, BotStyle.maia(1100, variety: 8)),
  BotLevel(2, 550, BotStyle.maia(1100, variety: 5)),
  BotLevel(3, 700, BotStyle.maia(1100, variety: 3.6)),
  BotLevel(4, 850, BotStyle.maia(1100, variety: 2.8)),
  BotLevel(5, 1000, BotStyle.maia(1100, variety: 2.2)),
  BotLevel(6, 1150, BotStyle.maia(1100, variety: 1.7)),
  BotLevel(7, 1250, BotStyle.maia(1100, variety: 1.3)),
  BotLevel(8, 1350, BotStyle.maia(1100, variety: 1)),
  BotLevel(9, 1550, BotStyle.maia(1500, variety: 0.6)),
  BotLevel(10, 1700, BotStyle.maia(1900, variety: 0.1)),
  // Stockfish's own strength setting is uneven at this speed: from 1650 to 2550 it gains about
  // 300 points, and from 2550 to 2950 about 700. These settings even that out.
  BotLevel(11, 1800, BotStyle.stockfish(1930, nodes: 15000)),
  BotLevel(12, 1900, BotStyle.stockfish(2230, nodes: 20000)),
  BotLevel(13, 2050, BotStyle.stockfish(2575, nodes: 30000)),
  BotLevel(14, 2250, BotStyle.stockfish(2660, nodes: 50000)),
  BotLevel(15, 2350, BotStyle.stockfish(2750, nodes: 60000)),
  BotLevel(16, 2450, BotStyle.stockfish(2850, nodes: 80000)),
  BotLevel(17, 2600, BotStyle.stockfish(2915, nodes: 100000)),
  BotLevel(18, 2700, BotStyle.stockfish(3010, nodes: 160000)),
  // Full strength with less time to think: the strength setting stops helping near its top end.
  BotLevel(19, 2850, BotStyle.stockfish(null, nodes: 60000)),
  BotLevel(20, 3000, BotStyle.stockfish(null, nodes: 400000)),
];
