import 'package:dartchess/dartchess.dart';

import 'claims.dart';
import 'course.dart';
import 'explain.dart';
import 'position_key.dart';
import 'uci.dart';

/// A tempting move of the learner that is wrong, with the engine's line after it.
class Slip {
  const Slip(this.uci, this.line);

  final String uci;
  final List<String> line;
}

/// A move the opponent may play in a position that a course reaches, and what to do about it.
///
/// Found by a program from what people play and what the engine thinks, see `bin/find_replies.dart`.
/// Nothing in it is written by hand: the app says in the learner's language what the moves prove.
class Reply {
  const Reply({
    required this.side,
    required this.key,
    required this.uci,
    this.share,
    this.loss = 0,
    this.isBest = false,
    this.isTrap = false,
    this.answer = const [],
    this.value,
    this.gain = const [],
    this.mate,
    this.threat = const [],
    this.slips = const [],
  });

  /// The side the learner plays.
  final Side side;

  /// The position before the reply.
  final String key;
  final String uci;

  /// How many of a thousand players choose it here. Null where too few games are known.
  final int? share;

  /// What it gives up against the opponent's best move, in centipawns.
  final int loss;

  /// The engine's first choice.
  final bool isBest;

  /// Takes something that looks free and is not.
  final bool isTrap;

  /// The moves to learn after it, beginning and ending with one of the learner. Empty when a course
  /// teaches an answer already.
  final List<String> answer;

  /// How the learner stands after [answer]. Null when there is none.
  final Score? value;

  /// The engine's line from the learner's answer on, when it proves that something is won.
  final List<String> gain;

  /// The moves until mate in [gain].
  final int? mate;

  /// What the opponent would play next if the learner did nothing about it.
  final List<String> threat;
  final List<Slip> slips;

  static const mistakeFrom = 100;
  bool get isMistake => loss >= mistakeFrom;
  bool get isTaught => answer.isEmpty;

  /// Stands for the reply among the lines the learner has finished.
  String get id => 'reply|${side.name}|$key|$uci';

  Position get before => Chess.fromSetup(Setup.parseFen(fenFromKey(key)));

  /// The position the learner has to answer.
  Position get after => before.play(before.normalizeMove(Move.parse(uci)!));

  /// What the first answer wins, if that can be proven.
  Gain? get won => gain.isEmpty
      ? null
      : provenGain(
          after,
          gain,
          score: mate == null ? null : Score.mate(mate!),
          // Taking back is no gain.
          answers: takenBy(before, uci),
        );

  /// What the reply threatens, if that can be proven.
  Gain? get threatens {
    final free = threat.isEmpty ? null : passTurn(after);
    return free == null ? null : provenGain(free, threat);
  }

  /// What is wrong with [slip], if that can be proven.
  Reason? whyNot(Slip slip) => explain(
    before: after,
    played: Move.parse(slip.uci)!,
    best: gain.isEmpty ? answer : gain,
    reply: slip.line,
    justLost: takenBy(before, uci),
  );

  String toText() => [
    uci,
    share ?? '-',
    loss,
    '${isBest ? 'B' : ''}${isTrap ? 'T' : ''}',
    if (!isTaught) ...[
      answer.join(' '),
      value!.mateIn == null ? value!.centipawns! : '#${value!.mateIn}',
      '${mate == null ? '' : '#$mate '}${gain.join(' ')}',
      threat.join(' '),
      [
        for (final slip in slips) [slip.uci, ...slip.line].join(' '),
      ].join(';'),
    ],
  ].join('\t');
}

/// Every reply known, by the position it is played in.
class ReplyBook {
  ReplyBook(Iterable<Reply> replies) {
    for (final reply in replies) {
      (_replies['${reply.side.name}|${reply.key}'] ??= []).add(reply);
    }
  }

  /// Reads what [toText] wrote. The moves are not checked here, a test does that once for everybody.
  factory ReplyBook.parse(String text) {
    final replies = <Reply>[];
    var side = Side.white;
    var key = '';
    for (final line in text.split('\n')) {
      if (line.isEmpty) continue;
      if (!line.startsWith('\t')) {
        final space = line.indexOf(' ');
        side = Side.values.byName(line.substring(0, space));
        key = line.substring(space + 1);
        continue;
      }
      final parts = line.substring(1).split('\t');
      List<String> moves(String part) => part.isEmpty ? const [] : part.split(' ');
      final isTaught = parts.length == 4;
      final gain = isTaught ? const <String>[] : moves(parts[6]);
      final mate = gain.isNotEmpty && gain.first.startsWith('#')
          ? int.parse(gain.first.substring(1))
          : null;
      replies.add(
        Reply(
          side: side,
          key: key,
          uci: parts[0],
          share: parts[1] == '-' ? null : int.parse(parts[1]),
          loss: int.parse(parts[2]),
          isBest: parts[3].contains('B'),
          isTrap: parts[3].contains('T'),
          answer: isTaught ? const [] : moves(parts[4]),
          value: isTaught
              ? null
              : parts[5].startsWith('#')
              ? Score.mate(int.parse(parts[5].substring(1)))
              : Score.centipawns(int.parse(parts[5])),
          gain: mate == null ? gain : gain.sublist(1),
          mate: mate,
          threat: isTaught ? const [] : moves(parts[7]),
          slips: [
            if (!isTaught)
              for (final slip in parts[8].split(';'))
                if (moves(slip) case [final first, ...final line]) Slip(first, line),
          ],
        ),
      );
    }
    return ReplyBook(replies);
  }

  final Map<String, List<Reply>> _replies = {};

  Iterable<Reply> get all => _replies.values.expand((replies) => replies);

  /// The most common first.
  List<Reply> at(Side side, String key) => _replies['${side.name}|$key'] ?? const [];

  /// Every reply on the way through [chapter], by the move of the line it stands beside.
  Iterable<(CourseMove, List<Reply>)> along(Chapter chapter) => [
    for (final move in chapter.moves)
      if (move.mover != chapter.side)
        if (at(chapter.side, move.keyBefore) case final replies when replies.isNotEmpty)
          (move, replies),
  ];

  String toText() {
    final out = StringBuffer();
    for (final MapEntry(:key, :value) in _replies.entries) {
      out.writeln(key.replaceFirst('|', ' '));
      for (final reply in value) {
        out.writeln('\t${reply.toText()}');
      }
    }
    return out.toString();
  }
}
