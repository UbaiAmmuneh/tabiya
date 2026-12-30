import 'package:dartchess/dartchess.dart';

import 'position_key.dart';

/// How deep into an opening a chapter goes.
enum Tier { starter, club, advanced }

/// What a chapter teaches.
enum ChapterKind {
  /// A line to learn and remember.
  line,

  /// A common mistake by the opponent and how to exploit it.
  punish,
}

/// How a move in a course should be treated when the learner plays it.
enum MoveVerdict {
  /// The move the course teaches.
  taught,

  /// Good, but not the move this course teaches. Never counted as an error.
  alternative,

  /// A known mistake, with an explanation of what it allows.
  mistake,
}

/// A believable but false reason for a move, used by quizzes.
class WrongReason {
  const WrongReason(this.text, this.whyNot);

  final String text;

  /// Shown when the learner picks it.
  final String whyNot;
}

/// What the opponent would play next if the learner did nothing about it.
class Threat {
  const Threat({required this.uci, required this.san, required this.text});

  final String uci;
  final String san;
  final String text;
}

/// A plan that does not suit the position a chapter ends in.
class WrongPlan {
  const WrongPlan({required this.uci, required this.text, required this.whyNot});

  /// Its first move, which the engine must agree is poor.
  final String uci;
  final String text;
  final String whyNot;
}

/// One move in a course, with everything needed to teach it.
class CourseMove {
  const CourseMove({
    required this.san,
    required this.uci,
    required this.fenBefore,
    required this.fenAfter,
    required this.keyBefore,
    required this.keyAfter,
    required this.mover,
    required this.ply,
    required this.verdict,
    this.why,
    this.more,
    this.shapes = const [],
    this.claims = const [],
    this.alternatives = const [],
    this.rightReason,
    this.wrongReasons = const [],
    this.threat,
  });

  final String san;
  final String uci;
  final String fenBefore;
  final String fenAfter;
  final String keyBefore;
  final String keyAfter;
  final Side mover;

  /// Half-moves played before this one.
  final int ply;
  final MoveVerdict verdict;

  /// One plain sentence giving the reason for the move.
  final String? why;

  /// A longer explanation, shown on request.
  final String? more;
  final List<PgnCommentShape> shapes;

  /// Checkable facts behind the explanation, such as `attacks:f7`.
  final List<String> claims;

  /// Other moves in this position that the course has something to say about.
  final List<CourseMove> alternatives;

  /// The reason for this move as a short quiz answer, proven true by a claim.
  final String? rightReason;

  /// False reasons for this move, each proven false by a claim.
  final List<WrongReason> wrongReasons;

  /// For the opponent's moves: what the move threatens, if anything.
  final Threat? threat;

  Position get before => Chess.fromSetup(Setup.parseFen(fenBefore));

  /// `3. Bc4` or `3... Bc5`.
  String get numbered {
    final number = ply ~/ 2 + 1;
    return mover == Side.white ? '$number. $san' : '$number... $san';
  }
}

/// A single line of an opening, from the first move to a position with a clear plan.
class Chapter {
  const Chapter({
    required this.id,
    required this.title,
    required this.tier,
    required this.kind,
    required this.side,
    required this.idea,
    required this.plan,
    required this.structure,
    required this.moves,
    this.shortPlan = '',
    this.planMoves = const [],
    this.wrongPlans = const [],
    this.risky = false,
    this.unsound = false,
    this.startAt = 0,
    this.from = 0,
  });

  final String id;
  final String title;
  final Tier tier;
  final ChapterKind kind;

  /// The side the learner plays.
  final Side side;

  /// What the line is trying to do, read before the first move.
  final String idea;

  /// What to do once the taught moves run out.
  final String plan;

  /// The first sentence of the plan, short enough to stand among other answers.
  final String shortPlan;

  static String shorten(String text) => sentencesOf(text).first;

  /// The dot of a move number, as in "12. Bf4", does not end a sentence.
  static List<String> sentencesOf(String text) =>
      text.split(RegExp(r'(?<=[A-Za-z0-9+#)][.!?])(?<!(?:^|\s)\d+\.) (?=[A-Z]|\.\.\.[A-Za-z])'));

  /// The first moves of the plan, as if the opponent only waited.
  final List<String> planMoves;
  final List<WrongPlan> wrongPlans;

  /// Gives up more than the engine likes in return for practical chances, as gambits do.
  final bool risky;

  /// Loses against the right answers, whatever the engine is asked. Worth learning only because those
  /// are hard to find. The learner is told so before the first move.
  final bool unsound;

  /// 0 for a sound line, 1 for a gambit that gives something up, 2 for one that good play refutes.
  int get risk => unsound ? 2 : (risky ? 1 : 0);

  /// The pawn structure in a few words.
  final String structure;
  final List<CourseMove> moves;

  /// The ply where this chapter's new material begins. Earlier moves are replayed for context.
  final int startAt;

  /// The ply where a lesson or review begins. What comes before is only there to show how the position
  /// arose, and is asked in the line it belongs to.
  final int from;

  Iterable<CourseMove> get learnerMoves => moves.where((m) => m.mover == side && m.ply >= from);

  /// The learner's moves that no earlier chapter taught.
  Iterable<CourseMove> get newMoves => learnerMoves.where((m) => m.ply >= startAt);

  Position get end => Chess.fromSetup(Setup.parseFen(moves.last.fenAfter));

  Chapter withStartAt(int startAt) => Chapter(
    id: id,
    title: title,
    tier: tier,
    kind: kind,
    side: side,
    idea: idea,
    plan: plan,
    shortPlan: shortPlan,
    planMoves: planMoves,
    wrongPlans: wrongPlans,
    risky: risky,
    unsound: unsound,
    structure: structure,
    moves: moves,
    startAt: startAt,
    from: from,
  );
}

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.side,
    required this.summary,
    required this.chapters,
    this.replies = const [],
    this.order = 0,
  });

  final String id;

  /// Its place in the library, lowest first.
  final int order;
  final String title;
  final Side side;
  final String summary;
  final List<Chapter> chapters;

  /// Answers to other moves of the opponent that the learner has learned, each as a line of its own. They
  /// are reviewed like chapters, but nobody has to know them to know the opening.
  final List<Chapter> replies;

  Iterable<Chapter> get lines => chapters.followedBy(replies);

  Course withReplies(List<Chapter> replies) => Course(
    id: id,
    title: title,
    side: side,
    summary: summary,
    chapters: chapters,
    replies: replies,
    order: order,
  );

  /// The id of the course that holds the learner's own lines.
  static String ownId(Side side) => 'own-${side.name}';

  /// Whether the learner put it together. Its moves have no written reasons.
  bool get isOwn => id == ownId(side);

  /// Every move the course asks the learner to remember, by card id, each listed once.
  ///
  /// Chapters share their opening moves and may transpose, so the first chapter to reach a
  /// position supplies its card.
  Map<String, CourseMove> get cards {
    final result = <String, CourseMove>{};
    for (final chapter in lines) {
      for (final move in chapter.learnerMoves) {
        result.putIfAbsent(move.card, () => move);
      }
    }
    return result;
  }
}

/// Identifies a card: the learner's side, a position, and the move to find there.
///
/// The move is part of it because openings disagree: after 1. e4 e5 2. Nf3 Nc6 the Italian plays
/// Bc4 and the Ruy Lopez Bb5. Move orders and courses that agree still share one card.
String cardId(Side side, String key, String uci) => '${side.name}|$key|$uci';

extension CourseMoveCard on CourseMove {
  String get card => cardId(mover, keyBefore, uci);

  /// Compares a move made on the board with this one.
  bool matches(Move move) {
    final expected = Move.parse(uci);
    return expected != null && sameMove(before, expected, move);
  }
}

/// Sets each chapter's [Chapter.startAt] to its first move that no earlier chapter showed.
List<Chapter> markNewMaterial(List<Chapter> chapters) {
  final seen = <String>{};
  final result = <Chapter>[];
  for (final chapter in chapters) {
    String edge(CourseMove m) => '${m.keyBefore}>${m.uci}';
    final firstNew = chapter.moves.indexWhere((m) => !seen.contains(edge(m)));
    seen.addAll(chapter.moves.map(edge));
    result.add(chapter.withStartAt(firstNew < 0 ? chapter.moves.length : firstNew));
  }
  return result;
}
