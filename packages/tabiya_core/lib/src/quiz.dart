import 'dart:math';

import 'package:collection/collection.dart';
import 'package:dartchess/dartchess.dart';

import 'course.dart';
import 'opening_family.dart';

/// The kinds of question a quiz can ask.
enum QuizKind {
  findMove,
  completeLine,
  why,
  nameOpening,
  plan,
  punish,
  threat,
  structure,
  pieceHome,
  goodOrBad,
  moveOrder,
  blindfold,
}

/// One quiz question. Everything needed to ask it, check the answer and explain it.
///
/// Holds no words of its own for the screen: only course text, moves and positions.
sealed class Question {
  const Question({required this.kind, required this.course, required this.chapter});

  final QuizKind kind;
  final Course course;
  final Chapter chapter;

  /// Says which question this is, so that one quiz never asks it twice.
  String get id;
}

/// Play the right move, or several, on the board.
class MoveQuestion extends Question {
  const MoveQuestion({
    required super.kind,
    required super.course,
    required super.chapter,
    required this.from,
    required this.to,
  });

  /// The ply of the first move asked, and of the last. The opponent's moves between play
  /// themselves.
  final int from;
  final int to;

  List<CourseMove> get moves => chapter.moves.sublist(from, to + 1);
  CourseMove get first => chapter.moves[from];

  @override
  String get id => '${kind.name}|${first.card}';
}

/// Show on the board what the opponent would play next if nothing were done about it.
class ThreatQuestion extends Question {
  const ThreatQuestion({required super.course, required super.chapter, required this.move})
    : super(kind: QuizKind.threat);

  /// The opponent's move that makes the threat.
  final CourseMove move;
  Threat get threat => move.threat!;

  /// The position with the opponent to move again.
  Position get position =>
      Chess.fromSetup(Setup.parseFen(move.fenAfter)).copyWith(turn: move.mover, epSquare: null);

  @override
  String get id => 'threat|${move.keyAfter}';
}

class Choice {
  const Choice(this.text, {this.whyNot, this.reasonFor});

  final String text;

  /// Why this is wrong. Null for the right answer.
  final String? whyNot;

  /// For a wrong reason borrowed from another move: that move.
  final String? reasonFor;
}

/// Pick one of several answers. The right one is [answer].
class ChoiceQuestion extends Question {
  const ChoiceQuestion({
    required super.kind,
    required super.course,
    required super.chapter,
    required this.move,
    required this.choices,
    required this.answer,
    this.explanation,
  });

  /// The move in question, or the last move of the line.
  final CourseMove move;

  /// Empty when the answers are yes and no, as in good or bad.
  final List<Choice> choices;
  final int answer;
  final String? explanation;

  @override
  String get id => '${kind.name}|${chapter.id}|${move.keyBefore}|${move.uci}';
}

/// Is this move good or bad?
class VerdictQuestion extends Question {
  const VerdictQuestion({required super.course, required super.chapter, required this.move})
    : super(kind: QuizKind.goodOrBad);

  final CourseMove move;
  bool get isGood => move.verdict != MoveVerdict.mistake;

  @override
  String get id => 'goodOrBad|${move.keyBefore}|${move.uci}';
}

/// Which of two moves has to come first?
class OrderQuestion extends Question {
  const OrderQuestion({
    required super.course,
    required super.chapter,
    required this.first,
    required this.tooEarly,
  }) : super(kind: QuizKind.moveOrder);

  final CourseMove first;

  /// A move the line plays later, but which is a mistake now.
  final CourseMove tooEarly;

  @override
  String get id => 'moveOrder|${tooEarly.keyBefore}|${tooEarly.uci}';
}

/// Tap the square where a piece ends up in this line.
class SquareQuestion extends Question {
  const SquareQuestion({
    required super.course,
    required super.chapter,
    required this.piece,
    required this.start,
    required this.home,
    required this.last,
  }) : super(kind: QuizKind.pieceHome);

  final Piece piece;

  /// Where the piece stands before the game begins.
  final Square start;
  final Square home;

  /// The move that brings it there.
  final CourseMove last;

  @override
  String get id => 'pieceHome|${chapter.id}|${start.name}';
}

/// Makes questions out of courses.
///
/// Wrong answers are never guesses. Each one is known to be wrong: written for the purpose and
/// proven by a claim, taken from a line where the facts differ, or measured by the engine.
class QuizMaker {
  QuizMaker(this.courses, {required this.openingName, Random? random})
    : _random = random ?? Random();

  final List<Course> courses;

  /// The name of the opening at a position key, if that exact position has one.
  final String? Function(String key) openingName;
  final Random _random;

  late final Map<Chapter, Set<String>> _skeletons = {
    for (final course in courses)
      for (final chapter in course.chapters)
        chapter: {for (final move in chapter.moves) _pawns(move.fenAfter)},
  };

  /// The named openings each line passes through, in order.
  late final Map<Chapter, List<String>> _names = {
    for (final course in courses)
      for (final chapter in course.chapters)
        chapter: [for (final move in chapter.moves) ?openingName(move.keyAfter)],
  };

  /// [count] questions about [chapters], mixing kinds and lines as evenly as possible.
  ///
  /// [weakness] says how badly the learner needs a chapter: 1 is normal, higher is asked more.
  List<Question> make(
    Set<String> chapters, {
    int count = 10,
    Set<QuizKind>? kinds,
    double Function(Chapter chapter)? weakness,
  }) {
    final pool = <QuizKind, List<Question>>{};
    for (final course in courses) {
      for (final chapter in course.lines.where((c) => chapters.contains(c.id))) {
        for (final question in questions(course, chapter)) {
          if (kinds != null && !kinds.contains(question.kind)) continue;
          (pool[question.kind] ??= []).add(question);
        }
      }
    }
    final result = <Question>[];
    final used = <String>{};
    final asked = <Chapter, int>{};
    while (result.length < count && pool.isNotEmpty) {
      for (final kind in pool.keys.toList()..shuffle(_random)) {
        final options = pool[kind]!..removeWhere((q) => used.contains(q.id));
        if (options.isEmpty) {
          pool.remove(kind);
          continue;
        }
        double weight(Question q) =>
            (weakness?.call(q.chapter) ?? 1) / pow(1 + (asked[q.chapter] ?? 0), 2);
        final question = _pick(options, weight);
        used.add(question.id);
        asked.update(question.chapter, (n) => n + 1, ifAbsent: () => 1);
        result.add(question);
        if (result.length == count) break;
      }
    }
    return result;
  }

  Question _pick(List<Question> options, double Function(Question) weight) {
    final weights = options.map(weight).toList();
    var ticket = _random.nextDouble() * weights.reduce((a, b) => a + b);
    for (final (i, w) in weights.indexed) {
      ticket -= w;
      if (ticket <= 0) return options[i];
    }
    return options.last;
  }

  /// Every question a chapter can give.
  Iterable<Question> questions(Course course, Chapter chapter) sync* {
    final fresh = chapter.newMoves.toList();
    // A line of the learner's own may be part of a longer one.
    if (fresh.isEmpty) return;
    final punish = chapter.kind == ChapterKind.punish;
    for (final move in fresh) {
      if (move.ply == 0) continue;
      final isPunishment = punish && move == fresh.first;
      yield MoveQuestion(
        kind: isPunishment ? QuizKind.punish : QuizKind.findMove,
        course: course,
        chapter: chapter,
        from: move.ply,
        to: move.ply,
      );
    }
    final lineStart = fresh.length >= 3 ? fresh[fresh.length - 3] : fresh.first;
    if (lineStart.ply > 0 && chapter.moves.length - lineStart.ply >= 3) {
      yield MoveQuestion(
        kind: QuizKind.completeLine,
        course: course,
        chapter: chapter,
        from: lineStart.ply,
        to: chapter.moves.length - 1,
      );
    }
    // Long enough to be a challenge, short enough to follow in the head.
    final unseen = fresh.where((m) => m.ply >= 4 && m.ply <= 14).lastOrNull;
    if (unseen != null) {
      yield MoveQuestion(
        kind: QuizKind.blindfold,
        course: course,
        chapter: chapter,
        from: unseen.ply,
        to: unseen.ply,
      );
    }
    for (final move in fresh) {
      if (_why(course, chapter, move) case final question?) yield question;
      yield* _verdicts(course, chapter, move);
    }
    // An answer to another move has no name, plan or structure of its own.
    if (chapter.from > 0) return;
    for (final move in chapter.moves.skip(chapter.startAt)) {
      if (move.threat != null) yield ThreatQuestion(course: course, chapter: chapter, move: move);
    }
    if (_name(course, chapter) case final question?) yield question;
    if (_plan(course, chapter) case final question?) yield question;
    if (_structure(course, chapter) case final question?) yield question;
    yield* _homes(course, chapter);
  }

  ChoiceQuestion _choice(
    QuizKind kind,
    Course course,
    Chapter chapter,
    CourseMove move,
    Choice right,
    List<Choice> wrong, {
    String? explanation,
  }) {
    final choices = [right, ...wrong]..shuffle(_random);
    return ChoiceQuestion(
      kind: kind,
      course: course,
      chapter: chapter,
      move: move,
      choices: choices,
      answer: choices.indexOf(right),
      explanation: explanation,
    );
  }

  ChoiceQuestion? _why(Course course, Chapter chapter, CourseMove move) {
    if (move.wrongReasons.length < 2 || move.rightReason == null) return null;
    final wrong = [...move.wrongReasons]..shuffle(_random);
    return _choice(QuizKind.why, course, chapter, move, Choice(move.rightReason!), [
      for (final reason in wrong.take(3)) Choice(reason.text, whyNot: reason.whyNot),
    ], explanation: move.why);
  }

  Iterable<Question> _verdicts(Course course, Chapter chapter, CourseMove move) sync* {
    final mistakes = move.alternatives.where((m) => m.verdict == MoveVerdict.mistake).toList();
    // Only where a mistake is tempting. Asked anywhere else, the answer would always be good.
    if (mistakes.isEmpty) return;
    yield VerdictQuestion(course: course, chapter: chapter, move: move);
    for (final mistake in mistakes) {
      yield VerdictQuestion(course: course, chapter: chapter, move: mistake);
      final later = chapter.learnerMoves.any((m) => m.ply > move.ply && m.uci == mistake.uci);
      if (later) {
        yield OrderQuestion(course: course, chapter: chapter, first: move, tooEarly: mistake);
      }
    }
  }

  ChoiceQuestion? _name(Course course, Chapter chapter) {
    final named = chapter.moves.where((m) => openingName(m.keyAfter) != null).lastOrNull;
    if (named == null) return null;
    final onTheWay = _names[chapter]!.map(_family).toSet();
    bool related(String a, String b) => a.contains(b) || b.contains(a);
    // How many of the first two moves an opening shares with this one: more is harder to rule out.
    // A line of the learner's own may have only one.
    int alike(Chapter other) {
      final (mine, theirs) = (chapter.moves, other.moves);
      if (theirs.first.uci != mine.first.uci) return 0;
      return mine.length > 1 && theirs.length > 1 && theirs[1].uci == mine[1].uci ? 2 : 1;
    }

    final others = [
      for (final other in courses)
        if (other.id != course.id)
          for (final candidate in other.chapters)
            if (_names[candidate]!.lastOrNull case final name?
                when !onTheWay.any((mine) => related(_family(name), mine)))
              (name, alike(candidate)),
    ]..shuffle(_random);
    others.sortBy<num>((other) => -other.$2);
    // Full names on both sides, because an opening without its variation would give itself away. One
    // of each opening, because two variations of the same one can be ruled out together.
    final wrong = <String, String>{};
    for (final (name, _) in others) {
      wrong.putIfAbsent(_family(name), () => name);
    }
    if (wrong.length < 2) return null;
    return _choice(
      QuizKind.nameOpening,
      course,
      chapter,
      named,
      Choice(openingName(named.keyAfter)!),
      [for (final name in wrong.values.take(3)) Choice(name, whyNot: '')],
    );
  }

  ChoiceQuestion? _plan(Course course, Chapter chapter) => chapter.wrongPlans.length < 2
      ? null
      : _choice(QuizKind.plan, course, chapter, chapter.moves.last, Choice(chapter.shortPlan), [
          for (final plan in chapter.wrongPlans) Choice(plan.text, whyNot: plan.whyNot),
        ], explanation: chapter.plan);

  ChoiceQuestion? _structure(Course course, Chapter chapter) {
    if (chapter.structure.isEmpty) return null;
    final pawns = _pawns(chapter.moves.last.fenAfter);
    final others = [
      for (final other in courses)
        for (final candidate in other.chapters)
          if (candidate.structure.isNotEmpty &&
              candidate.side == chapter.side &&
              !_skeletons[candidate]!.contains(pawns))
            (other, candidate),
    ]..shuffle(_random);
    // Other openings with the same first moves. Two lines of one opening can look alike, and an opening
    // from another part of chess gives itself away.
    final family = OpeningFamily.of(course);
    int distance(Course other) => other.id == course.id
        ? 2
        : OpeningFamily.of(other) == family
        ? 0
        : 1;
    others.sort((a, b) => distance(a.$1) - distance(b.$1));
    if (others.length < 2) return null;
    String name((Course, Chapter) line) => '${line.$1.title}: ${line.$2.title}';
    return _choice(
      QuizKind.structure,
      course,
      chapter,
      chapter.moves.last,
      Choice(name((course, chapter))),
      [for (final other in others.take(2)) Choice(name(other), whyNot: '')],
      explanation: chapter.structure,
    );
  }

  Iterable<SquareQuestion> _homes(Course course, Chapter chapter) sync* {
    // Follows each of the learner's pieces from its first square to its last.
    final startOf = <Square, Square>{};
    final lastMove = <Square, CourseMove>{};
    for (final move in chapter.moves) {
      final played = Move.parse(move.uci)! as NormalMove;
      if (move.mover != chapter.side) {
        startOf.remove(played.to);
        lastMove.remove(played.to);
        continue;
      }
      final start = startOf.remove(played.from) ?? played.from;
      lastMove.remove(played.from);
      startOf[played.to] = start;
      lastMove[played.to] = move;
      if (move.san.startsWith('O-O')) {
        final rank = chapter.side == Side.white ? '1' : '8';
        final (from, to) = move.san.startsWith('O-O-O') ? ('a', 'd') : ('h', 'f');
        startOf[Square.fromName('$to$rank')] = Square.fromName('$from$rank');
        lastMove[Square.fromName('$to$rank')] = move;
      }
    }
    for (final MapEntry(key: home, value: start) in startOf.entries) {
      final piece = Chess.initial.board.pieceAt(start)!;
      if (piece.role == Role.pawn || piece.role == Role.king) continue;
      if (home == start || lastMove[home]!.ply < chapter.startAt) continue;
      yield SquareQuestion(
        course: course,
        chapter: chapter,
        piece: piece,
        start: start,
        home: home,
        last: lastMove[home]!,
      );
    }
  }
}

/// Where the pawns of both sides stand.
String _pawns(String fen) {
  final board = Setup.parseFen(fen).board;
  String of(Side side) => (board.pawns & board.bySide(side)).squares.map((s) => s.name).join(' ');
  return '${of(Side.white)}/${of(Side.black)}';
}

/// The opening itself, without its variation: `Italian Game` for `Italian Game: Giuoco Piano`.
String _family(String name) => name.split(':').first;
