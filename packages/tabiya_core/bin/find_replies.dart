import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/process_engine.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'src/turns.dart';

/// Finds the other moves an opponent may play along every line of the courses, and an answer to each.
///
///     dart run tabiya_core:find_replies [--minutes=N] [--out=file] file.pgn...
///
/// Give all courses at once: a reply that one of them teaches needs no second answer. Writes
/// `content/generated/replies.txt`, which the app reads as it is. What the engine found is kept in
/// `content/.replies-cache.json`, so that a second run only looks at what is new. With `--minutes` it
/// stops in time and says how much is left.
Future<void> main(List<String> args) async {
  String? option(String name) =>
      args.where((a) => a.startsWith('--$name=')).firstOrNull?.split('=')[1];
  final files = args.where((a) => !a.startsWith('--')).toList();
  final courses = [for (final path in files) parseCourse(File(path).readAsStringSync()).course!]
    ..sort((a, b) => a.order.compareTo(b.order));
  final content = File(files.first).parent.parent.path;
  final minutes = option('minutes');
  final finder = _Finder(
    courses,
    _Games(File('$content/generated/authoring-stats.json')),
    _Searches(
      File('$content/.replies-cache.json'),
      File('$content/.engine.lock'),
      minutes == null ? null : DateTime.now().add(Duration(minutes: int.parse(minutes))),
    ),
  );
  final book = await finder.find();
  if (book == null) {
    stdout.writeln('Out of time. Run it again to go on.');
    exitCode = 3;
    return;
  }
  File(option('out') ?? '$content/generated/replies.txt').writeAsStringSync(book.toText());
  final all = book.all.where((r) => !r.isTaught).toList();
  int count(bool Function(Reply r) test) => all.where(test).length;
  stdout.writeln(
    '${all.length} replies: ${count((r) => (r.share ?? 0) >= _common)} common, '
    '${count((r) => r.isBest)} best, ${count((r) => r.isMistake)} mistakes, '
    '${count((r) => r.isTrap)} traps, ${count((r) => r.won != null)} that win something, '
    '${count((r) => r.threatens != null)} with a threat, ${count((r) => r.slips.isNotEmpty)} with slips, '
    '${all.fold(0, (n, r) => n + (r.answer.length + 1) ~/ 2)} moves to learn',
  );
}

/// Replies that this many of a thousand players choose are worth an answer whatever they are worth.
const _common = 80;

/// Mistakes are worth knowing even when fewer people make them.
const _commonMistake = 30;

/// What people play, by position.
class _Games {
  _Games(File file)
    : _positions =
          (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>)['positions']
              as Map<String, dynamic>;

  final Map<String, dynamic> _positions;

  /// How many of a thousand choose each move, most common first. Empty where fewer than [least] games
  /// are known.
  Map<String, int> shares(String key, {int least = 100}) {
    final counts = {
      for (final MapEntry(key: uci, value: results)
          in (_positions[key] as Map<String, dynamic>? ?? const {}).entries)
        uci: (results as List<dynamic>).cast<int>().fold(0, (a, b) => a + b),
    };
    final all = counts.values.fold(0, (a, b) => a + b);
    if (all < least) return const {};
    final sorted = counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    return {for (final move in sorted) move.key: (1000 * move.value / all).round()};
  }
}

/// One line of a search, from the side to move's point of view.
typedef _Line = ({Score score, List<String> moves});

/// Engine results, searched in bulk and kept in a file.
class _Searches {
  _Searches(this._file, this._lock, this._until) {
    if (!_file.existsSync()) return;
    final saved = jsonDecode(_file.readAsStringSync()) as Map<String, dynamic>;
    for (final MapEntry(:key, :value) in saved.entries) {
      _known[key] = [
        for (final [score as int, mate as int?, moves as String]
            in (value as List<dynamic>).cast<List<dynamic>>())
          (
            score: mate == null ? Score.centipawns(score) : Score.mate(mate),
            moves: moves.isEmpty ? const <String>[] : moves.split(' '),
          ),
      ];
    }
  }

  final File _file;
  final File _lock;
  final DateTime? _until;
  final Map<String, List<_Line>> _known = {};

  /// Leaves some of the processor to whoever works on this Mac.
  static const _engines = 8;

  bool get _isLate => _until != null && DateTime.now().isAfter(_until);

  /// The best [width] moves of a position that was searched before.
  List<_Line> of(String key, int width) => _known['$width|$key']!;

  /// Searches every position of [keys]. False when the time ran out first.
  Future<bool> run(String what, Set<String> keys, int width) async {
    List<String> missing() =>
        _isLate ? const [] : keys.where((key) => !_known.containsKey('$width|$key')).toList();
    final todo = missing().length;
    final watch = Stopwatch()..start();
    await takeTurns(
      _lock,
      atOnce: 600,
      missing: missing,
      search: (part) async {
        await _search(part, width);
        final left = missing().length;
        stdout.writeln('  $what: ${todo - left} of $todo after ${watch.elapsed.inSeconds} s');
      },
    );
    return keys.every((key) => _known.containsKey('$width|$key'));
  }

  Future<void> _search(List<String> todo, int width) async {
    await Future.wait([
      for (var i = 0; i < _engines && i < todo.length; i++)
        () async {
          final engine = UciEngine(await ProcessTransport.start('stockfish'));
          while (todo.isNotEmpty) {
            final key = todo.removeLast();
            final position = Chess.fromSetup(Setup.parseFen(fenFromKey(key)));
            if (position.isGameOver) {
              final score = position.isCheckmate ? const Score.mate(0) : const Score.centipawns(0);
              _known['$width|$key'] = [(score: score, moves: const [])];
              continue;
            }
            final result = await engine.search(
              startFen: fenFromKey(key),
              limit: SearchLimit(nodes: const {1: 150000, 4: 300000}[width] ?? 500000),
              options: {'Threads': '1', 'Hash': '64', 'MultiPV': '$width'},
            );
            _known['$width|$key'] = [
              for (final line in result.lines)
                (score: line.score, moves: line.moves.take(9).toList()),
            ];
          }
          await engine.dispose();
        }(),
    ]);
    final keys = _known.keys.toList()..sort();
    File('${_file.path}.new')
      ..writeAsStringSync(
        jsonEncode({
          for (final key in keys)
            key: [
              for (final line in _known[key]!)
                [line.score.value, line.score.mateIn, line.moves.join(' ')],
            ],
        }),
      )
      ..renameSync(_file.path);
  }
}

/// A position where the opponent moves, and what the courses say about it.
class _Spot {
  _Spot(this.side, this.key, this.position);

  final Side side;
  final String key;
  final Position position;

  /// What the courses answer already.
  final Set<String> taught = {};

  /// What the learner plays next in the lines through here.
  final Set<String> usual = {};
  final Map<String, _Draft> drafts = {};
}

/// A reply that is still being worked on.
class _Draft {
  _Draft(this.spot, this.uci, this.after) : key = positionKey(after), here = after;

  final _Spot spot;
  final String uci;
  final Position after;
  final String key;
  int? share;
  int loss = 0;
  bool isBest = false;
  bool isTrap = false;
  bool isWanted = false;

  final List<String> line = [];

  /// The position after [line].
  Position here;
  bool isDone = false;
  List<String> gain = const [];
  int? mate;
  Score? value;
  List<String> threat = const [];
  final List<Slip> slips = [];
}

class _Finder {
  _Finder(this.courses, this.games, this.searches) : taught = TaughtMoves(courses);

  final List<Course> courses;
  final _Games games;
  final _Searches searches;
  final TaughtMoves taught;
  final Map<String, _Spot> spots = {};

  static const _wide = 6;

  Future<ReplyBook?> find() async {
    _collect();
    stdout.writeln('${spots.length} positions');
    if (!await searches.run('positions', {for (final s in spots.values) s.key}, _wide)) return null;
    spots.values.forEach(_propose);
    final drafts = [for (final spot in spots.values) ...spot.drafts.values];
    if (!await searches.run('first looks', {for (final d in drafts) d.key}, 1)) return null;
    spots.values.forEach(_choose);
    final wanted = drafts.where((d) => d.isWanted).toList();
    if (!await searches.run('replies', {for (final d in wanted) d.key}, 4)) return null;
    stdout.writeln('${wanted.length} replies chosen');
    wanted.forEach(_answer);
    if (!await _goOn(wanted)) return null;
    if (!await _threats(wanted)) return null;
    if (!await _slips(wanted)) return null;
    return ReplyBook([for (final spot in spots.values) ..._write(spot)]);
  }

  void _collect() {
    for (final course in courses) {
      for (final chapter in course.chapters) {
        for (final (i, move) in chapter.moves.indexed) {
          if (move.mover == course.side) continue;
          final spot = spots['${course.side.name}|${move.keyBefore}'] ??= _Spot(
            course.side,
            move.keyBefore,
            move.before,
          );
          spot.taught.add(move.uci);
          if (i + 1 < chapter.moves.length) spot.usual.add(chapter.moves[i + 1].uci);
        }
      }
    }
  }

  Position _play(Position position, String uci) =>
      position.play(position.normalizeMove(Move.parse(uci)!));

  /// Every move that may be worth an answer. What it gives up is only known after another search.
  void _propose(_Spot spot) {
    final lines = searches.of(spot.key, _wide);
    if (lines.first.moves.isEmpty) return;
    final shares = games.shares(spot.key);
    final best = lines.first.score;
    void add(String uci) =>
        spot.drafts.putIfAbsent(uci, () => _Draft(spot, uci, _play(spot.position, uci)));
    for (final MapEntry(key: uci, value: share) in shares.entries) {
      if (share >= _commonMistake) add(standardUci(spot.position, Move.parse(uci)!));
    }
    spot.taught.forEach(add);
    add(lines.first.moves.first);
    // Two moves are as good as equal. Which one the engine names first is chance.
    for (final line in lines.skip(1).take(2)) {
      if (best.value - line.score.value <= 25) add(line.moves.first);
    }
    _tempting(spot.position).forEach(add);
    for (final draft in spot.drafts.values) {
      draft
        ..share = shares[draft.uci] ?? (shares.isEmpty ? null : 0)
        ..isBest = draft.uci == lines.first.moves.first;
    }
  }

  /// Captures that look like they win something: the piece is not defended, or worth more than the one
  /// that takes it.
  Iterable<String> _tempting(Position position) sync* {
    final board = position.board;
    for (final MapEntry(key: from, value: targets) in position.legalMoves.entries) {
      final mine = board.roleAt(from)!;
      for (final to in (targets & board.bySide(position.turn.opposite)).squares) {
        final theirs = board.roleAt(to)!;
        final isDefended = board
            .attacksTo(to, position.turn.opposite, occupied: board.occupied.withoutSquare(from))
            .isNotEmpty;
        if (isDefended && (pieceValues[theirs] ?? 0) <= (pieceValues[mine] ?? 100)) continue;
        if (mine == Role.pawn && (to.rank == Rank.first || to.rank == Rank.eighth)) continue;
        yield '${from.name}${to.name}';
      }
    }
  }

  void _choose(_Spot spot) {
    if (spot.drafts.isEmpty) return;
    final best = searches.of(spot.key, _wide).first.score;
    // Compared with what the second search found after the move, which looks further.
    int worth(_Draft d) => -searches.of(d.key, 1).first.score.value;
    final top = max(best.value, spot.drafts.values.map(worth).reduce(max));
    for (final draft in spot.drafts.values) {
      draft.loss = max(0, min(top - worth(draft), 9999));
    }
    // Nobody needs traps and fine points in a game that is won. Common moves have to be answered there too.
    final isDecided = best.value < -400;
    final open = spot.drafts.values.where((d) => !spot.taught.contains(d.uci)).toList()
      ..sort((a, b) => (b.share ?? 0).compareTo(a.share ?? 0));
    final common = open.where((d) => (d.share ?? 0) >= (isDecided ? 150 : _common)).take(4);
    final mistakes = open.where(
      (d) => (d.share ?? 0) >= _commonMistake && d.loss >= Reply.mistakeFrom && !isDecided,
    );
    final strong = open.where((d) => d.isBest || (d.share == null && !isDecided && d.loss <= 25));
    final traps =
        open
            .where((d) => !isDecided && best.value.abs() < 400 && d.loss >= 150)
            .where((d) => _isTempting(spot, d) && _gainOf(d) != null)
            .toList()
          ..sort((a, b) => a.loss.compareTo(b.loss));
    for (final trap in traps) {
      trap.isTrap = true;
    }
    for (final draft in {
      ...common,
      ...strong.take(2),
      ...mistakes.take(2),
      ...traps.take(1),
    }.take(6)) {
      draft.isWanted = true;
    }
  }

  bool _isTempting(_Spot spot, _Draft draft) => _tempting(spot.position).contains(draft.uci);

  /// What a line wins after [draft]. Taking back is no gain.
  Gain? _proven(_Draft draft, _Line line) => provenGain(
    draft.after,
    line.moves,
    score: line.score,
    answers: takenBy(draft.spot.position, draft.uci),
  );

  /// What the learner wins with the best answer, if that can be proven.
  Gain? _gainOf(_Draft draft) {
    final best = searches.of(draft.key, 1).first;
    return _proven(draft, best);
  }

  /// Chooses what the learner plays in [position].
  ///
  /// What a course teaches here comes first, then the move the learner plays next anyway, then what
  /// most people play. Each only when it is about as good as the best.
  String _pick(_Draft draft, Position position, List<_Line> lines) {
    final key = positionKey(position);
    final known = taught.at(draft.spot.side, key).map((t) => t.$2.uci).firstOrNull;
    if (known != null) return known;
    final best = lines.first;
    if (best.score.mateIn != null) return best.moves.first;
    // Never misses what the opponent's mistake allows.
    final wins = provenGain(position, best.moves, score: best.score) != null;
    final close = {
      for (final line in lines)
        if (best.score.value - line.score.value <= (wins ? 10 : 30))
          line.moves.first: best.score.value - line.score.value,
    };
    final usual = draft.spot.usual.where(close.containsKey).toList()
      ..sort((a, b) => close[a]!.compareTo(close[b]!));
    if (usual.isNotEmpty) return usual.first;
    final popular = games
        .shares(key, least: 50)
        .entries
        .where((e) => e.value >= 100 && close.containsKey(e.key))
        .firstOrNull;
    return popular?.key ?? best.moves.first;
  }

  void _answer(_Draft draft) {
    final lines = searches.of(draft.key, 4);
    if (lines.first.moves.isEmpty) {
      draft
        ..isWanted = false
        ..isDone = true;
      return;
    }
    final move = _pick(draft, draft.after, lines);
    final line = lines.where((l) => l.moves.first == move).firstOrNull;
    if (line != null) {
      if (_proven(draft, line) != null) {
        draft
          ..gain = line.moves
          ..mate = line.score.mateIn;
      }
    }
    _extend(draft, move);
  }

  void _extend(_Draft draft, String uci) {
    draft.line.add(uci);
    draft.here = _play(draft.here, uci);
    if (draft.here.isGameOver) draft.isDone = true;
  }

  /// Plays every line on until the learner knows enough.
  Future<bool> _goOn(List<_Draft> all) async {
    for (var round = 0; round < 3; round++) {
      final open = all.where((d) => d.isWanted && !d.isDone).toList();
      if (!await searches.run('answers ${round + 1}', {
        for (final d in open) positionKey(d.here),
      }, 4)) {
        return false;
      }
      final next = <_Draft>[];
      for (final draft in open) {
        final lines = searches.of(positionKey(draft.here), 4);
        draft.value = lines.first.score.flipped;
        if (!_needsMore(draft, round)) {
          draft.isDone = true;
          continue;
        }
        _extend(draft, _opponent(draft, lines));
        if (draft.isDone) {
          // A game that ends with the opponent's move is not a line to learn.
          draft.line.removeLast();
          continue;
        }
        next.add(draft);
      }
      if (!await searches.run('moves ${round + 1}', {
        for (final d in next) positionKey(d.here),
      }, 4)) {
        return false;
      }
      for (final draft in next) {
        _extend(draft, _pick(draft, draft.here, searches.of(positionKey(draft.here), 4)));
      }
    }
    final last = all.where((d) => d.isWanted && !d.isDone).toList();
    if (!await searches.run('ends', {for (final d in last) positionKey(d.here)}, 4)) return false;
    for (final draft in last) {
      draft.value = searches.of(positionKey(draft.here), 4).first.score.flipped;
    }
    for (final draft in all.where((d) => d.isWanted && d.here.isGameOver)) {
      draft.value = draft.here.isCheckmate ? const Score.mate(0) : const Score.centipawns(0);
    }
    return true;
  }

  bool _needsMore(_Draft draft, int round) {
    // Two answers to everything, three to what comes up often, and as many as it takes to win what a
    // mistake gives away.
    if (round == 0) return !(draft.loss >= 300 && _hasWon(draft));
    if (round == 1 && (draft.share ?? 0) >= 150 && draft.loss < Reply.mistakeFrom) return true;
    return draft.gain.length >= 2 * round + 3 && draft.loss >= Reply.mistakeFrom && !_hasWon(draft);
  }

  /// Whether the learner has what [_Draft.gain] promised, and nothing can be taken back at once.
  bool _hasWon(_Draft draft) {
    int balance(Position p) => [
      for (final role in pieceValues.keys)
        pieceValues[role]! *
            (p.board.piecesOf(draft.spot.side, role).size -
                p.board.piecesOf(draft.spot.side.opposite, role).size),
    ].fold(0, (a, b) => a + b);
    if (draft.here.isGameOver) return true;
    final reply = searches.of(positionKey(draft.here), 4).first.moves.firstOrNull;
    if (reply == null) return true;
    final won = balance(_play(draft.here, reply)) - balance(draft.after);
    return won >= 1;
  }

  /// The reply that most people play if it is not a mistake, or the best one.
  String _opponent(_Draft draft, List<_Line> lines) {
    final best = lines.first;
    if (draft.loss >= Reply.mistakeFrom) return best.moves.first;
    final shares = games.shares(positionKey(draft.here), least: 50);
    if (shares.isEmpty || shares.values.first < 350) return best.moves.first;
    final popular = lines.where((l) => l.moves.first == shares.keys.first).firstOrNull;
    return popular != null && best.score.value - popular.score.value <= 60
        ? popular.moves.first
        : best.moves.first;
  }

  Future<bool> _threats(List<_Draft> all) async {
    final free = {
      for (final draft in all)
        if (draft.isWanted)
          if (passTurn(draft.after) case final position? when !position.isGameOver) draft: position,
    };
    if (!await searches.run('threats', {for (final p in free.values) positionKey(p)}, 1)) {
      return false;
    }
    for (final MapEntry(key: draft, value: position) in free.entries) {
      final threat = searches.of(positionKey(position), 1).first;
      final now = searches.of(draft.key, 4).first.score.value;
      final wasThere = searches.of(draft.spot.key, _wide).first;
      if (threat.score.value + now < 120) continue;
      // Only what the reply itself threatens, not what the opponent could have done instead of it.
      if (threat.moves.first == wasThere.moves.first) continue;
      if (provenGain(position, threat.moves) == null) continue;
      draft.threat = threat.moves;
    }
    return true;
  }

  /// Moves that tempt the learner instead of the right answer.
  Future<bool> _slips(List<_Draft> all) async {
    final tried = <_Draft, Map<String, Position>>{};
    for (final draft in all.where((d) => d.isWanted)) {
      final shares = games.shares(draft.key, least: 40);
      final candidates = {
        for (final MapEntry(key: uci, value: share) in shares.entries)
          if (share >= 80) standardUci(draft.after, Move.parse(uci)!),
        ..._tempting(draft.after),
        // Playing on as usual is the most natural mistake of all.
        for (final uci in draft.spot.usual)
          if (draft.after.isLegal(draft.after.normalizeMove(Move.parse(uci)!))) uci,
      }..remove(draft.line.first);
      tried[draft] = {for (final uci in candidates) uci: _play(draft.after, uci)};
    }
    if (!await searches.run('slips', {
      for (final moves in tried.values)
        for (final position in moves.values) positionKey(position),
    }, 1)) {
      return false;
    }
    for (final MapEntry(key: draft, value: moves) in tried.entries) {
      final best = searches.of(draft.key, 4).first;
      final found = <(int, Slip)>[];
      for (final MapEntry(key: uci, value: position) in moves.entries) {
        final line = searches.of(positionKey(position), 1).first;
        final loss = best.score.value + line.score.value;
        if (loss < 120 || line.moves.isEmpty) continue;
        final reason = explain(
          before: draft.after,
          played: Move.parse(uci)!,
          best: draft.gain.isEmpty ? draft.line : draft.gain,
          reply: line.moves,
          replyScore: line.score,
          justLost: takenBy(draft.spot.position, draft.uci),
        );
        // A course may teach the move here for reasons of its own.
        final isTaught = taught.at(draft.spot.side, draft.key).any((t) => t.$2.uci == uci);
        if (reason == null || reason.isMissed || isTaught) continue;
        final mate = line.score.mateIn ?? 0;
        found.add((
          games.shares(draft.key, least: 40)[uci] ?? 0,
          Slip(uci, line.moves, mate: mate > 0 ? mate : null),
        ));
      }
      found.sort((a, b) => b.$1.compareTo(a.$1));
      draft.slips.addAll(found.take(2).map((f) => f.$2));
    }
    return true;
  }

  Iterable<Reply> _write(_Spot spot) {
    final shown =
        spot.drafts.values.where((d) => d.isWanted || spot.taught.contains(d.uci)).toList()
          ..sort((a, b) => (b.share ?? 0).compareTo(a.share ?? 0));
    return [
      for (final d in shown)
        Reply(
          side: spot.side,
          key: spot.key,
          uci: d.uci,
          share: d.share,
          loss: d.loss,
          isBest: d.isBest,
          isTrap: d.isTrap,
          answer: d.line,
          value: d.value,
          gain: d.gain,
          mate: d.mate,
          threat: d.threat,
          slips: d.slips,
        ),
    ];
  }
}
