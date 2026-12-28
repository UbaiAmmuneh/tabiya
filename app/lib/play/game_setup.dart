import 'dart:convert';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:tabiya_core/tabiya_core.dart';

/// What the learner chose before a game.
class GameSetup {
  const GameSetup({
    this.level = 3,
    this.side,
    this.withCoach = true,
    this.clock,
    this.courseId,
    this.chapterId,
    this.startFen,
    this.startMoves = const [],
  });

  /// Two people on one device.
  const GameSetup.twoPlayers({this.clock, this.startFen, this.startMoves = const []})
    : level = null,
      side = null,
      withCoach = false,
      courseId = null,
      chapterId = null;

  /// Reads the choices saved from last time. Openings are not among them.
  factory GameSetup.fromJson(String? saved) {
    if (saved == null) return const GameSetup();
    final json = jsonDecode(saved) as Map<String, dynamic>;
    return GameSetup(
      level: (json['level'] as int).clamp(1, botLevels.length),
      side: Side.values.where((s) => s.name == json['side']).firstOrNull,
      withCoach: json['coach'] as bool,
      clock: TimeControl.parse(json['clock'] as String? ?? ''),
    );
  }

  /// Null when two people play.
  final int? level;

  /// Null to let chance decide.
  final Side? side;

  /// Warns of mistakes, gives hints and allows moves to be taken back. Such games are not rated.
  final bool withCoach;

  /// Only serious games have one: nobody can learn from a warning while the clock runs.
  final TimeControl? clock;
  final String? courseId;
  final String? chapterId;
  final String? startFen;
  final List<String> startMoves;

  static const clocks = [
    TimeControl(Duration(minutes: 3), Duration(seconds: 2)),
    TimeControl(Duration(minutes: 5)),
    TimeControl(Duration(minutes: 10)),
    TimeControl(Duration(minutes: 15), Duration(seconds: 10)),
    TimeControl(Duration(minutes: 30)),
  ];

  GameSetup copyWith({
    int? level,
    Side? Function()? side,
    bool? withCoach,
    TimeControl? Function()? clock,
    String? Function()? courseId,
    String? Function()? startFen,
  }) => GameSetup(
    level: level ?? this.level,
    side: side == null ? this.side : side(),
    withCoach: withCoach ?? this.withCoach,
    clock: clock == null ? this.clock : clock(),
    courseId: courseId == null ? this.courseId : courseId(),
    chapterId: chapterId,
    startFen: startFen == null ? this.startFen : startFen(),
    startMoves: startMoves,
  );

  String toJson() => jsonEncode({
    'level': level,
    'side': side?.name,
    'coach': withCoach,
    'clock': clock?.toString(),
  });
}
