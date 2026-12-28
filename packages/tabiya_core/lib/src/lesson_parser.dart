import 'package:dartchess/dartchess.dart';

import 'claims.dart';
import 'course_parser.dart' show CourseIssue;
import 'facts.dart';
import 'lesson.dart';
import 'prose_check.dart';

class LessonParseResult {
  const LessonParseResult(this.group, this.issues);

  /// Null only when the file has no usable header.
  final LessonGroup? group;
  final List<CourseIssue> issues;
}

const maxGoalLength = 90;
const maxAskLength = 110;
const maxSayLength = 260;
const maxDoneLength = 220;
const maxWhyNotLength = 160;

/// Reads a group of lessons and proves everything that can be proven without an engine.
///
/// The format is described in `docs/LESSON-FORMAT.md`.
LessonParseResult parseLessons(String text) {
  final issues = <CourseIssue>[];
  final blocks = _blocks(text, issues);
  if (blocks.isEmpty || blocks.first.kind != 'group') {
    return LessonParseResult(null, [...issues, const CourseIssue('file', 'no group header')]);
  }
  final header = blocks.first.title.split('|').map((s) => s.trim()).toList();
  if (header.length != 3) {
    return LessonParseResult(null, [
      ...issues,
      const CourseIssue('file', 'write the header as group: id | title | summary'),
    ]);
  }

  final lessons = <Lesson>[];
  final ids = <String>{};
  for (var i = 1; i < blocks.length; i++) {
    final head = blocks[i];
    if (head.kind != 'lesson') {
      issues.add(CourseIssue(head.where, 'a step before the first lesson'));
      continue;
    }
    final [id, ...rest] = head.title.split('|').map((s) => s.trim()).toList();
    if (rest.length != 1) issues.add(CourseIssue(id, 'write a lesson as # id | title'));
    if (!RegExp(r'^[a-z0-9-]+$').hasMatch(id)) issues.add(CourseIssue(id, 'not a usable id'));
    if (!id.startsWith('${header[0]}-')) {
      issues.add(CourseIssue(id, 'an id starts with its group, ${header[0]}-'));
    }
    if (!ids.add(id)) issues.add(CourseIssue(id, 'lesson id used twice'));
    final goal = _Reader(head, id, issues).text('goal', maxGoalLength);
    final steps = <LessonStep>[];
    while (i + 1 < blocks.length && blocks[i + 1].kind != 'lesson') {
      final block = blocks[++i];
      final where = '$id step ${steps.length + 1} (${block.kind}, line ${block.line})';
      final before = issues.length;
      try {
        final step = _step(_Reader(block, where, issues));
        if (step != null) steps.add(step);
      } on FormatException catch (error) {
        issues.add(CourseIssue(where, error.message));
      }
      if (steps.isEmpty && issues.length == before) {
        issues.add(CourseIssue(where, 'could not be read'));
      }
    }
    if (steps.length < 4 || steps.length > 8) {
      issues.add(CourseIssue(id, 'has ${steps.length} steps instead of 4 to 8'));
    }
    if (steps.every((s) => s is SayStep)) issues.add(CourseIssue(id, 'has nothing to do in it'));
    lessons.add(Lesson(id: id, title: rest.firstOrNull ?? id, goal: goal, steps: steps));
  }
  if (lessons.isEmpty) issues.add(const CourseIssue('file', 'no lessons'));
  return LessonParseResult(
    LessonGroup(id: header[0], title: header[1], summary: header[2], lessons: lessons),
    issues,
  );
}

class _Block {
  _Block(this.kind, this.title, this.line);

  /// `group`, `lesson`, or the kind of a step.
  final String kind;
  final String title;
  final int line;
  final Map<String, List<String>> values = {};

  String get where => 'line $line';
}

/// Splits a file at its headings. A line that starts with spaces continues the one before it.
List<_Block> _blocks(String text, List<CourseIssue> issues) {
  final blocks = <_Block>[];
  String? key;
  final lines = text.split('\n');
  for (var i = 0; i < lines.length; i++) {
    final line = lines[i].trimRight();
    if (line.isEmpty || line.startsWith('//')) continue;
    if (line.startsWith('group:') && blocks.isEmpty) {
      blocks.add(_Block('group', line.substring(6).trim(), i + 1));
    } else if (line.startsWith('## ')) {
      blocks.add(_Block(line.substring(3).trim(), '', i + 1));
      key = null;
    } else if (line.startsWith('# ')) {
      blocks.add(_Block('lesson', line.substring(2).trim(), i + 1));
      key = null;
    } else if (line.startsWith(' ') && key != null) {
      final values = blocks.last.values[key]!;
      values.last = '${values.last} ${line.trim()}';
    } else {
      final colon = line.indexOf(':');
      if (colon < 0 || blocks.isEmpty) {
        issues.add(CourseIssue('line ${i + 1}', 'cannot be read: $line'));
        continue;
      }
      key = line.substring(0, colon);
      (blocks.last.values[key] ??= []).add(line.substring(colon + 1).trim());
    }
  }
  return blocks;
}

/// Reads the lines of one block and complains about what is missing, too long or not legal.
class _Reader {
  _Reader(this.block, this.where, this.issues);

  final _Block block;
  final String where;
  final List<CourseIssue> issues;

  void problem(String message) => issues.add(CourseIssue(where, message));

  void allow(Set<String> keys) {
    for (final key in block.values.keys) {
      if (!keys.contains(key)) problem('"$key" does not belong here');
    }
  }

  List<String> all(String key) => block.values[key] ?? const [];

  String? maybe(String key) {
    final values = all(key);
    if (values.length > 1) problem('"$key" is given twice');
    return values.firstOrNull;
  }

  String need(String key) {
    final value = maybe(key);
    if (value == null || value.isEmpty) throw FormatException('"$key" is missing');
    return value;
  }

  String text(String key, int longest) {
    final value = maybe(key) ?? '';
    if (value.isEmpty) problem('"$key" is missing');
    if (value.length > longest) problem('"$key" has ${value.length} of $longest characters');
    return value;
  }

  int number(String key) =>
      int.tryParse(need(key)) ?? (throw FormatException('"$key" is no number'));

  /// `a | b | c`, with exactly [parts] parts.
  List<String> parted(String value, int parts) {
    final found = value.split('|').map((s) => s.trim()).toList();
    if (found.length != parts || found.any((s) => s.isEmpty)) {
      throw FormatException('"$value" needs $parts parts');
    }
    return found;
  }

  List<PgnCommentShape> shapes() => [
    for (final word in (maybe('draw') ?? '').split(' ').where((s) => s.isNotEmpty))
      PgnCommentShape.fromPgn(word) ?? (throw FormatException('"$word" is no arrow or circle')),
  ];
}

LessonStep? _step(_Reader read) {
  final kind = read.block.kind;
  if (kind == 'puzzles') return _puzzles(read);

  final fen = read.maybe('fen');
  if (fen == null && kind != 'choose') throw const FormatException('"fen" is missing');
  var board = Board.empty;
  Position? position;
  if (fen != null) {
    final setup = _setup(fen);
    board = setup.board;
    if (board.kings.size == 2) position = _position(setup);
  }
  Position whole() => position ?? (throw const FormatException('both kings are needed here'));

  final shapes = read.shapes();
  // The positions a text may speak of: this one, and those of the line that is played in it.
  final spoken = [?position];
  void legal(String text) {
    final from = position;
    if (from == null) return;
    checkProse(text, _path(from), loose: spoken).forEach(read.problem);
  }

  String done() {
    final text = read.text('done', maxDoneLength);
    legal(text);
    return text;
  }

  String ask() {
    final text = read.text('ask', maxAskLength);
    legal(text);
    return text;
  }

  Move san(String text) =>
      whole().parseSan(text) ?? (throw FormatException('$text cannot be played'));
  Map<String, String> wrongMoves() => {
    for (final line in read.all('wrong'))
      if (read.parted(line, 2) case [final move, final why])
        _uci(whole(), san(move)): () {
          if (why.length > maxWhyNotLength) read.problem('the reason against $move is too long');
          final after = whole().play(san(move));
          checkProse(
            why,
            [..._path(whole()), after],
            loose: [whole(), after],
          ).forEach(read.problem);
          if (why.contains('stalemate') && !after.isStalemate) {
            read.problem('$move is not stalemate');
          }
          return why;
        }(),
  };

  switch (kind) {
    case 'say':
      read.allow({'fen', 'text', 'fact', 'draw'});
      for (final fact in read.all('fact')) {
        final untrue = checkFact(fact, board, position);
        if (untrue != null) read.problem('"$fact" is not true: $untrue');
      }
      final text = read.text('text', maxSayLength);
      legal(text);
      return SayStep(fen: fen, shapes: shapes, text: text);

    case 'tap':
      read.allow({'fen', 'ask', 'squares', 'expect', 'done', 'draw'});
      final rule = read.need('squares');
      final squares = squaresFor(rule, board, position);
      if (squares.isEmpty) read.problem('no square fits "$rule"');
      // Which pieces hang is easy to misjudge, so the writer has to say what the text relies on.
      final expected = read.maybe('expect');
      if (expected == null && rule.startsWith('loose')) read.problem('"expect" is missing');
      if (expected != null && squaresFor('square $expected', board) != squares) {
        final names = squares.squares.map((s) => s.name).join(' ');
        read.problem('expected $expected, but it is $names');
      }
      return TapStep(fen: fen, shapes: shapes, ask: ask(), done: done(), squares: squares);

    case 'do':
      read.allow({'fen', 'ask', 'claim', 'wrong', 'done', 'draw'});
      final claims = read.all('claim');
      if (claims.isEmpty) throw const FormatException('"claim" is missing');
      final accepted = {
        for (final move in legalMovesOf(whole()))
          if (claims.every((claim) => _holds(claim, whole(), move))) _uci(whole(), move),
      };
      if (accepted.isEmpty) read.problem('no legal move fits ${claims.join(' and ')}');
      final wrong = wrongMoves();
      for (final move in wrong.keys.where(accepted.contains)) {
        read.problem('$move is called wrong but fits the claim');
      }
      if (accepted.length == legalMovesOf(whole()).length) read.problem('every move is right');
      for (final uci in accepted) {
        spoken.add(whole().play(Move.parse(uci)!));
      }
      return DoStep(
        fen: fen,
        shapes: shapes,
        ask: ask(),
        done: done(),
        accepted: accepted,
        wrong: wrong,
      );

    case 'find':
      return _find(read, fen!, whole(), shapes, spoken, ask, done, wrongMoves());

    case 'choose':
      read.allow({'fen', 'ask', 'right', 'wrong', 'done', 'draw'});
      final judged = <String, bool>{};
      // `loses:Nxe5` is left to the engine. Whether an answer is right decides what it has to say.
      String? check(String fact, {required bool isRight}) {
        final match = RegExp(r'^(not )?loses:(\S+)$').firstMatch(fact);
        if (match == null) return checkFact(fact, board, position);
        final loses = (match[1] == null) == isRight;
        if (judged[_uci(whole(), san(match[2]!))] case final said? when said != loses) {
          throw FormatException('another answer says the opposite about ${match[2]}');
        }
        judged[_uci(whole(), san(match[2]!))] = loses;
        return isRight ? null : 'left to the engine';
      }

      final [right, rightFact] = read.parted(read.need('right'), 2);
      final untrue = check(rightFact, isRight: true);
      if (untrue != null) read.problem('the right answer is not true: $untrue');
      final wrong = read.all('wrong').map((line) => read.parted(line, 3)).toList();
      if (wrong.isEmpty || wrong.length > 3) read.problem('one to three wrong answers are needed');
      for (final [text, fact, why] in wrong) {
        if (check(fact, isRight: false) == null) read.problem('"$text" is right as well');
        if (why.length > maxWhyNotLength) read.problem('the reason against "$text" is too long');
        legal(why);
      }
      if ({right, ...wrong.map((w) => w.first)}.length != wrong.length + 1) {
        read.problem('two answers are the same');
      }
      if (_standsOut(right, [for (final w in wrong) w.first])) {
        read.problem('the right answer stands out by its length');
      }
      return ChooseStep(
        fen: fen,
        shapes: shapes,
        ask: ask(),
        done: done(),
        options: [
          LessonOption(right),
          for (final [text, _, why] in wrong) LessonOption(text, whyNot: why),
        ],
        judged: judged,
      );

    case 'collect':
      read.allow({'fen', 'ask', 'piece', 'stars', 'moves', 'done', 'draw'});
      Square square(String text) =>
          Square.parse(text) ?? (throw FormatException('"$text" is not a square'));
      final piece = square(read.need('piece'));
      final stars = read.need('stars').split(' ').map(square).toSet();
      final said = read.number('moves');
      final fewest = fewestMoves(board, piece, stars);
      if (fewest == null) {
        read.problem('the piece cannot reach every star');
      } else if (fewest != said) {
        read.problem('it takes $fewest moves, not $said');
      }
      return CollectStep(
        fen: fen,
        shapes: shapes,
        ask: ask(),
        done: done(),
        piece: piece,
        stars: stars,
        moves: said,
      );

    case 'play':
      read.allow({'fen', 'ask', 'goal', 'done', 'draw'});
      if (whole().isGameOver) read.problem('the game is already over');
      final goal =
          PlayGoal.values.asNameMap()[read.need('goal')] ??
          (throw const FormatException('the goal is win or draw'));
      return PlayStep(fen: fen, shapes: shapes, ask: ask(), done: done(), goal: goal);

    default:
      throw FormatException('there is no step called "$kind"');
  }
}

FindStep _find(
  _Reader read,
  String fen,
  Position start,
  List<PgnCommentShape> shapes,
  List<Position> spoken,
  String Function() ask,
  String Function() done,
  Map<String, String> wrong,
) {
  read.allow({
    'fen', 'ask', 'line', 'also', 'wrong', 'claim', 'done', 'from', 'margin', 'draw', //
  });
  final line = <String>[];
  final played = <String, (Position, Move)>{};
  var at = start;
  for (final word in read.need('line').split(' ').where((s) => s.isNotEmpty)) {
    final move = at.parseSan(word) ?? (throw FormatException('$word cannot be played in the line'));
    final (after, exact) = at.makeSan(move);
    if (exact != word) read.problem('$word should be written $exact');
    played[word] = (at, move);
    line.add(_uci(at, move));
    spoken.add(after);
    at = after;
  }
  if (line.length.isEven) read.problem('the line has to end with a move by the learner');
  final also = {
    for (final word in (read.maybe('also') ?? '').split(' ').where((s) => s.isNotEmpty))
      _uci(start, start.parseSan(word) ?? (throw FormatException('$word cannot be played'))),
  };
  if (also.contains(line.first)) read.problem('the first move is named twice');
  for (final move in wrong.keys.where((m) => m == line.first || also.contains(m))) {
    read.problem('$move is called both right and wrong');
  }
  for (final claim in read.all('claim')) {
    // `Nxa8 captures:a8` is about a later move of the line, `forks:e8,a8` about the first.
    final parts = claim.split(' ');
    final about = parts.length == 1
        ? (start, Move.parse(line.first)!)
        : played[parts.first] ?? (throw FormatException('${parts.first} is not in the line'));
    final untrue = checkClaim(parts.last, about.$1, about.$2);
    if (untrue != null) read.problem('"$claim" is not true: $untrue');
  }
  if (line.length == 1 && at.isCheckmate) {
    for (final move in legalMovesOf(start)) {
      final uci = _uci(start, move);
      if (uci == line.first || also.contains(uci)) continue;
      final (after, san) = start.makeSan(move);
      if (after.isCheckmate) read.problem('$san is mate as well');
    }
  }
  final margin = read.maybe('margin');
  return FindStep(
    fen: fen,
    shapes: shapes,
    ask: ask(),
    done: done(),
    line: line,
    also: also,
    wrong: wrong,
    margin: margin == null ? FindStep.defaultMargin : read.number('margin'),
    puzzle: read.maybe('from'),
  );
}

PuzzlesStep _puzzles(_Reader read) {
  read.allow({'theme', 'rating', 'count'});
  final range = read.need('rating').split('-').map(int.tryParse).toList();
  if (range case [final int lowest, final int highest] when lowest < highest) {
    final count = read.number('count');
    if (count < 1 || count > 10) read.problem('one to ten puzzles, not $count');
    return PuzzlesStep(theme: read.need('theme'), lowest: lowest, highest: highest, count: count);
  }
  throw const FormatException('write the rating as 600-900');
}

/// Fills the places before a position with itself, so that a text can number moves as its FEN does.
List<Position> _path(Position from) =>
    List.filled((from.fullmoves - 1) * 2 + (from.turn == Side.white ? 1 : 2), from);

/// Every legal move, with each promotion on its own.
List<Move> legalMovesOf(Position position) => [
  for (final MapEntry(key: from, value: targets) in position.legalMoves.entries)
    for (final to in targets.squares)
      if (position.board.roleAt(from) == Role.pawn && (to.rank == 0 || to.rank == 7))
        for (final role in const [Role.queen, Role.rook, Role.bishop, Role.knight])
          NormalMove(from: from, to: to, promotion: role)
      else
        NormalMove(from: from, to: to),
];

String _uci(Position position, Move move) => position.normalizeMove(move).uci;

/// Whether a claim holds. One that is not known is an error rather than false.
bool _holds(String claim, Position position, Move move) {
  final untrue = checkClaim(claim, position, move);
  if (untrue != null && (untrue.startsWith('unknown') || untrue.startsWith('bad square'))) {
    throw FormatException(untrue);
  }
  return untrue == null;
}

Setup _setup(String fen) {
  try {
    return Setup.parseFen(fen);
  } on FenException catch (error) {
    throw FormatException('the position cannot be read: ${error.cause.name}');
  }
}

Position _position(Setup setup) {
  try {
    return Chess.fromSetup(setup);
  } on PositionSetupException catch (error) {
    throw FormatException('the position is impossible: ${error.cause.name}');
  }
}

/// Whether an answer could be picked by its length alone.
bool _standsOut(String right, List<String> wrong) {
  if (wrong.isEmpty) return false;
  final lengths = wrong.map((w) => w.length).toList()..sort();
  final (shortest, longest) = (lengths.first, lengths.last);
  return right.length > longest * 1.5 + 6 || right.length * 1.5 + 6 < shortest;
}
