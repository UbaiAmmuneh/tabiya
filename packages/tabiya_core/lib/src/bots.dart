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
  const BotStyle._(this.spec, this.engine, this.limit, this.options, [this.network]);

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
      BotStyle._('m:$trainedOn:$variety', BotEngine.maia, const SearchLimit(nodes: 1), {
        'PolicyTemperature': '1.0',
        'Temperature': variety.toString(),
        'TempDecayDelayMoves': '5',
        'TempDecayMoves': '20',
        'TempEndgame': (variety * 0.6).toStringAsFixed(2),
      }, 'maia-$trainedOn.pb.gz');

  /// Stockfish held to [elo] on its own scale, or at full strength when null.
  factory BotStyle.stockfish(int? elo, {required int nodes}) =>
      BotStyle._('s:${elo ?? 'full'}:$nodes', BotEngine.stockfish, SearchLimit(nodes: nodes), {
        'UCI_LimitStrength': '${elo != null}',
        if (elo != null) 'UCI_Elo': '$elo',
        'MultiPV': '1',
        'Threads': '1',
        'Hash': '32',
      });

  /// The settings in short, `m:network:variety` or `s:elo:nodes`. Names a bot in measurements.
  final String spec;
  final BotEngine engine;
  final SearchLimit limit;
  final Map<String, String> options;
  final String? network;
}

/// Every bot, weakest first.
///
/// The steps come from matches between the bots (`bin/calibrate.dart`): each level scores 64 to 79%
/// against the one below, give or take 4 to 8 points. The scale is tied to people through level 9,
/// which plays like maia9, a public bot with a rapid rating of 1750 on Lichess. Below it the
/// measured distances are used as they are, above it 72% of them, because engines beat each other
/// more clearly than they would beat people. So ratings far from level 9 are rough.
final List<BotLevel> botLevels = [
  BotLevel(1, 400, BotStyle.maia(1100, variety: 8)),
  BotLevel(2, 500, BotStyle.maia(1100, variety: 4.8)),
  BotLevel(3, 650, BotStyle.maia(1100, variety: 3.55)),
  BotLevel(4, 800, BotStyle.maia(1100, variety: 2.95)),
  BotLevel(5, 1000, BotStyle.maia(1100, variety: 2.1)),
  BotLevel(6, 1200, BotStyle.maia(1100, variety: 1.65)),
  BotLevel(7, 1400, BotStyle.maia(1100, variety: 1.17)),
  BotLevel(8, 1600, BotStyle.maia(1500, variety: 0.85)),
  BotLevel(9, 1750, BotStyle.maia(1900, variety: 0.1)),
  BotLevel(10, 1900, BotStyle.stockfish(2045, nodes: 17000)),
  BotLevel(11, 2000, BotStyle.stockfish(2380, nodes: 25000)),
  BotLevel(12, 2100, BotStyle.stockfish(2500, nodes: 33000)),
  BotLevel(13, 2250, BotStyle.stockfish(2690, nodes: 52000)),
  BotLevel(14, 2350, BotStyle.stockfish(2745, nodes: 63000)),
  BotLevel(15, 2450, BotStyle.stockfish(2850, nodes: 80000)),
  // Full strength with a short think, which is also easy on a phone's battery.
  BotLevel(16, 2550, BotStyle.stockfish(null, nodes: 9200)),
  BotLevel(17, 2700, BotStyle.stockfish(null, nodes: 17500)),
  BotLevel(18, 2800, BotStyle.stockfish(null, nodes: 26500)),
  BotLevel(19, 2900, BotStyle.stockfish(null, nodes: 64000)),
  BotLevel(20, 3000, BotStyle.stockfish(null, nodes: 200000)),
];
