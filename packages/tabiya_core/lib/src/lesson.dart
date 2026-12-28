import 'package:dartchess/dartchess.dart';

/// Lessons about one subject, in reading order.
class LessonGroup {
  const LessonGroup({
    required this.id,
    required this.title,
    required this.summary,
    required this.lessons,
  });

  /// The groups in the order they are meant to be learned.
  static const order = [
    'rules',
    'first-skills',
    'tactics',
    'mates',
    'strategy',
    'endgames',
    'calculation',
    'vision',
  ];

  final String id;
  final String title;
  final String summary;
  final List<Lesson> lessons;
}

class Lesson {
  const Lesson({required this.id, required this.title, required this.goal, required this.steps});

  /// Never changes once released, because progress is saved under it.
  final String id;
  final String title;

  /// What the learner can do afterwards.
  final String goal;
  final List<LessonStep> steps;
}

/// One thing to read or to do. The kinds are described in `docs/LESSON-FORMAT.md`.
sealed class LessonStep {
  const LessonStep({required this.fen, this.shapes = const []});

  /// Null for a question that needs no board.
  final String? fen;

  /// Arrows and circles drawn from the start.
  final List<PgnCommentShape> shapes;

  Board get board => fen == null ? Board.empty : Setup.parseFen(fen!).board;

  /// Null without a board, and for boards that do not have both kings.
  Position? get position {
    if (fen == null || board.kings.size != 2) return null;
    return Chess.fromSetup(Setup.parseFen(fen!));
  }
}

class SayStep extends LessonStep {
  const SayStep({required super.fen, super.shapes, required this.text});

  final String text;
}

/// A step with a question, and what is said once it is answered.
sealed class AskStep extends LessonStep {
  const AskStep({required super.fen, super.shapes, required this.ask, required this.done});

  final String ask;
  final String done;
}

/// Tap every square that fits.
class TapStep extends AskStep {
  const TapStep({
    required super.fen,
    super.shapes,
    required super.ask,
    required super.done,
    required this.squares,
  });

  final SquareSet squares;
}

/// Make any move that follows a rule.
class DoStep extends AskStep {
  const DoStep({
    required super.fen,
    super.shapes,
    required super.ask,
    required super.done,
    required this.accepted,
    this.wrong = const {},
  });

  /// Every move that is right, in UCI as `Position.normalizeMove` writes it.
  final Set<String> accepted;

  /// What is wrong with particular other moves.
  final Map<String, String> wrong;
}

/// Find the best move, or a line of them.
class FindStep extends AskStep {
  const FindStep({
    required super.fen,
    super.shapes,
    required super.ask,
    required super.done,
    required this.line,
    this.also = const {},
    this.wrong = const {},
    this.margin = defaultMargin,
    this.puzzle,
  });

  static const defaultMargin = 150;

  /// The learner's moves and the replies to them, in turn, starting and ending with the learner's.
  final List<String> line;

  /// First moves that are just as good.
  final Set<String> also;
  final Map<String, String> wrong;

  /// How many centipawns better the move is than any that is not in [also].
  final int margin;

  /// The bundled puzzle it was taken from, by its Lichess code.
  final String? puzzle;

  /// Whether the line ends in mate. Only moves named by the lesson count then, because a slower win
  /// is not what it teaches.
  bool get isMate {
    var at = position!;
    for (final uci in line) {
      at = at.play(Move.parse(uci)!);
    }
    return at.isCheckmate;
  }
}

class LessonOption {
  const LessonOption(this.text, {this.whyNot});

  final String text;

  /// What is wrong with it. Null for the right answer.
  final String? whyNot;

  bool get isRight => whyNot == null;
}

/// Pick the right answer.
class ChooseStep extends AskStep {
  const ChooseStep({
    required super.fen,
    super.shapes,
    required super.ask,
    required super.done,
    required this.options,
    this.judged = const {},
  });

  /// The right one comes first. The app shuffles them.
  final List<LessonOption> options;

  /// Moves the answers are about, and whether the engine has to agree that they lose something.
  final Map<String, bool> judged;
}

/// Walk one piece to every star. Nobody moves in between.
class CollectStep extends AskStep {
  const CollectStep({
    required super.fen,
    super.shapes,
    required super.ask,
    required super.done,
    required this.piece,
    required this.stars,
    required this.moves,
  });

  final Square piece;
  final Set<Square> stars;

  /// The fewest moves it can be done in.
  final int moves;
}

enum PlayGoal { win, draw }

/// Play a position out against the engine.
class PlayStep extends AskStep {
  const PlayStep({
    required super.fen,
    super.shapes,
    required super.ask,
    required super.done,
    required this.goal,
  });

  final PlayGoal goal;
}

/// Solve a few of the bundled puzzles.
class PuzzlesStep extends LessonStep {
  const PuzzlesStep({
    required this.theme,
    required this.lowest,
    required this.highest,
    required this.count,
  }) : super(fen: null);

  /// A Lichess theme such as `fork`.
  final String theme;
  final int lowest;
  final int highest;
  final int count;
}
