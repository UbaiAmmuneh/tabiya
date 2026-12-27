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
    this.startAt = 0,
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

  /// The pawn structure's name, used by structure quizzes.
  final String structure;
  final List<CourseMove> moves;

  /// The ply where this chapter's new material begins. Earlier moves are replayed for context.
  final int startAt;

  Iterable<CourseMove> get learnerMoves => moves.where((m) => m.mover == side);
}

class Course {
  const Course({
    required this.id,
    required this.title,
    required this.side,
    required this.summary,
    required this.chapters,
  });

  final String id;
  final String title;
  final Side side;
  final String summary;
  final List<Chapter> chapters;

  /// Every position in which the learner has a taught move, each listed once.
  ///
  /// Chapters share their opening moves and may transpose, so the first chapter to reach a
  /// position supplies its card.
  Map<String, CourseMove> get cards {
    final result = <String, CourseMove>{};
    for (final chapter in chapters) {
      for (final move in chapter.learnerMoves) {
        result.putIfAbsent(move.keyBefore, () => move);
      }
    }
    return result;
  }
}

/// Identifies a card: a position plus the side the learner plays.
String cardId(Side side, String key) => '${side.name}|$key';

extension CourseMoveCard on CourseMove {
  String get card => cardId(mover, keyBefore);

  /// Compares a move made on the board with this one.
  bool matches(Move move) {
    final expected = Move.parse(uci);
    return expected != null && sameMove(before, expected, move);
  }
}
