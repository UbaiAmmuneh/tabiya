import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../ui/board.dart';
import '../ui/line_button.dart';
import '../ui/passage.dart';
import '../ui/theme.dart';
import 'quiz_controller.dart';
import 'quiz_result.dart';

/// Builds and opens a quiz about [chapters]. Completes with true once it is finished.
Future<bool> openQuiz(
  BuildContext context,
  WidgetRef ref,
  QuizMode mode,
  Set<String> chapters,
) async {
  final navigator = Navigator.of(context);
  final maker = await ref.read(quizMakerProvider.future);
  final misses = await ref.read(databaseProvider).quizMisses();
  final questions = maker.make(
    chapters,
    count: switch (mode) {
      QuizMode.daily => 5,
      QuizMode.lesson => 3,
      QuizMode.practice => 10,
      QuizMode.speed => 60,
      QuizMode.exam => 20,
    },
    kinds: mode == QuizMode.speed ? const {QuizKind.findMove, QuizKind.punish} : null,
    // A line missed every time is asked four times as often as one never missed.
    weakness: (chapter) => 1 + 3 * (misses[chapter.id] ?? 0),
  );
  if (questions.isEmpty) return true;
  final finished = await navigator.push(
    MaterialPageRoute<bool>(
      builder: (_) => QuizScreen(mode: mode, questions: questions),
    ),
  );
  return finished ?? false;
}

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key, required this.mode, required this.questions});

  final QuizMode mode;
  final List<Question> questions;

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  final _panel = ScrollController();
  late final _quiz = QuizController(
    questions: widget.questions,
    taught: ref.read(taughtProvider),
    limit: widget.mode == QuizMode.speed ? const Duration(minutes: 1) : null,
    onDone: (answers) {
      if (answers.isEmpty) return;
      ref.read(databaseProvider).saveQuiz(widget.mode.name, ref.read(clockProvider)(), answers);
    },
    onMissedMove: _comeBackSooner,
  );

  /// A move missed in a quiz is treated like one missed in a review, if it was ever learned.
  void _comeBackSooner(CourseMove move) {
    final known = ref.read(cardsProvider).value?.containsKey(move.card) ?? false;
    if (!known) return;
    ref
        .read(databaseProvider)
        .record(
          ref.read(schedulerProvider),
          cardId: move.card,
          courseId: _quiz.question.course.id,
          answer: const Answer(wrongTries: 1, usedHint: false, took: Duration.zero),
          now: ref.read(clockProvider)(),
        );
  }

  @override
  void initState() {
    super.initState();
    _quiz.addListener(_showTop);
  }

  bool _wasOpen = true;

  /// The verdict stands above the answers, which may have been scrolled to.
  void _showTop() {
    final isOpen = _quiz.correct == null;
    if (isOpen != _wasOpen && _panel.hasClients) _panel.jumpTo(0);
    _wasOpen = isOpen;
  }

  @override
  void dispose() {
    _quiz.dispose();
    _panel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _quiz,
    builder: (context, _) {
      if (_quiz.isDone) return QuizResult(mode: widget.mode, answers: _quiz.answers);
      final strings = context.strings;
      final question = _quiz.question;
      final line = LineStyle.of(question.course.id);
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: strings.close,
            onPressed: () => Navigator.of(context).pop(false),
          ),
          title: Text(
            _quiz.isSpeedRun
                ? strings.speedRun
                : strings.questionOf(_quiz.index + 1, _quiz.questions.length),
          ),
          actions: [
            if (_quiz.isSpeedRun)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 20),
                child: Text(
                  strings.secondsLeft(_quiz.timeLeft.inSeconds),
                  style: context.text.titleLarge,
                ),
              ),
          ],
        ),
        body: SafeArea(
          child: OrientationBuilder(
            builder: (context, orientation) {
              final wide = orientation == Orientation.landscape;
              // Written answers need room to be read, so the board steps back for them.
              final small = !wide && question is ChoiceQuestion;
              final board = _QuizBoard(quiz: _quiz, line: line);
              final panel = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _panel,
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
                      child: _Panel(quiz: _quiz, line: line),
                    ),
                  ),
                  if (_quiz.correct != null && (!_quiz.isSpeedRun || _quiz.correct == false))
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                      child: LineButton(
                        line: line,
                        label: _quiz.isSpeedRun || _quiz.index == _quiz.questions.length - 1
                            ? strings.seeResult
                            : strings.next,
                        onPressed: _quiz.next,
                      ),
                    ),
                ],
              );
              if (wide) {
                return Row(
                  children: [
                    AspectRatio(aspectRatio: 1, child: board),
                    Expanded(child: panel),
                  ],
                );
              }
              return Column(
                children: [
                  FractionallySizedBox(
                    widthFactor: small ? 0.66 : 1,
                    child: AspectRatio(aspectRatio: 1, child: board),
                  ),
                  Expanded(child: panel),
                ],
              );
            },
          ),
        ),
      );
    },
  );
}

class _QuizBoard extends StatelessWidget {
  const _QuizBoard({required this.quiz, required this.line});

  final QuizController quiz;
  final LineStyle line;

  @override
  Widget build(BuildContext context) {
    final question = quiz.question;
    final open = quiz.correct == null;
    final colors = context.colors;
    final shapes = <Shape>{
      if (open)
        ...switch (question) {
          ChoiceQuestion(kind: QuizKind.why, :final move) => {moveArrow(move.uci, line.color)},
          VerdictQuestion(:final move) => {moveArrow(move.uci, line.color)},
          OrderQuestion(:final first, :final tooEarly) => {
            moveArrow(first.uci, line.color),
            moveArrow(tooEarly.uci, line.color),
          },
          _ => const <Shape>{},
        }
      else if (question case SquareQuestion(:final home)) ...{
        Circle(color: colors.right, orig: home),
        if (quiz.tapped case final tapped? when tapped != home)
          Circle(color: colors.wrong, orig: tapped),
      },
    };
    return BoardView(
      controller: quiz.board,
      orientation: question.chapter.side,
      onMove: quiz.play,
      shapes: shapes,
      hidePieces: open && question.kind == QuizKind.blindfold,
      onSquare: open && question is SquareQuestion ? quiz.tapSquare : null,
    );
  }
}

/// The question, then the answers or what was right about them.
class _Panel extends StatelessWidget {
  const _Panel({required this.quiz, required this.line});

  final QuizController quiz;
  final LineStyle line;

  @override
  Widget build(BuildContext context) {
    final question = quiz.question;
    final (title, how) = _prompt(context, question);
    if (quiz.correct case final correct?) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Passage(
            icon: correct ? Icons.check : Icons.close,
            color: correct ? context.colors.right : context.colors.wrong,
            title: correct ? context.strings.correct : context.strings.incorrect,
            body: _explanation(context, question),
          ),
          if (question case final ChoiceQuestion q) ...[
            const SizedBox(height: 14),
            for (final (i, choice) in q.choices.indexed) _option(context, i, choice.text),
          ],
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Passage(
          title: title,
          body: quiz.alsoGood == null ? how : context.strings.alsoGood(quiz.alsoGood!.san),
        ),
        const SizedBox(height: 12),
        ...switch (question) {
          final ChoiceQuestion q => [
            for (final (i, choice) in q.choices.indexed) _option(context, i, choice.text),
          ],
          VerdictQuestion() => [
            _option(context, 0, context.strings.goodMove),
            _option(context, 1, context.strings.mistake),
          ],
          // The order on screen must not give the answer away.
          final OrderQuestion q => [
            for (final i in q.first.uci.compareTo(q.tooEarly.uci) < 0 ? [0, 1] : [1, 0])
              _option(context, i, i == 0 ? q.first.san : q.tooEarly.san),
          ],
          _ => const <Widget>[],
        },
      ],
    );
  }

  Widget _option(BuildContext context, int index, String text) {
    final question = quiz.question;
    final right = question is ChoiceQuestion && question.answer == index;
    final (color, icon) = switch (quiz.correct) {
      null => (context.colors.rule, null),
      _ when right => (context.colors.right, Icons.check),
      _ when quiz.picked == index => (context.colors.wrong, Icons.close),
      _ => (context.colors.rule, null),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Semantics(
        button: quiz.correct == null,
        child: InkWell(
          onTap: quiz.correct == null ? () => quiz.choose(index) : null,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            alignment: AlignmentDirectional.centerStart,
            decoration: BoxDecoration(
              border: Border.all(color: color, width: icon == null ? 1.5 : 2.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(child: Text(text, style: context.text.bodyLarge!.copyWith(height: 1.3))),
                if (icon != null) ...[const SizedBox(width: 10), Icon(icon, color: color)],
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _side(Side side) => side.name;

  (String, String) _prompt(BuildContext context, Question question) {
    final strings = context.strings;
    String after(CourseMove move) {
      if (move.ply == 0) return strings.playFromStart;
      final last = question.chapter.moves[move.ply - 1];
      return last.mover == Side.white
          ? strings.whitePlayed(last.san)
          : strings.blackPlayed(last.san);
    }

    return switch (question) {
      MoveQuestion(kind: QuizKind.completeLine) => (strings.askCompleteLine, after(quiz.expected!)),
      MoveQuestion(kind: QuizKind.blindfold, :final first) => (
        strings.askBlindfold,
        _movesUntil(question.chapter, first.ply),
      ),
      MoveQuestion(kind: QuizKind.punish, :final first) => (
        strings.askPunish(_side(question.chapter.side.opposite)),
        after(first),
      ),
      MoveQuestion(:final first) => (strings.askFindMove, after(first)),
      ThreatQuestion(:final move) => (
        strings.askThreat(_side(move.mover)),
        strings.askThreatHow(_side(move.mover)),
      ),
      ChoiceQuestion(kind: QuizKind.why, :final move) => (strings.askWhy(move.san), after(move)),
      ChoiceQuestion(kind: QuizKind.nameOpening) => (
        strings.askName,
        _movesUntil(question.chapter, question.move.ply + 1),
      ),
      ChoiceQuestion(kind: QuizKind.plan) => (
        strings.askPlan,
        strings.courseAndLine(question.course.title, question.chapter.title),
      ),
      ChoiceQuestion() => (strings.askStructure, ''),
      VerdictQuestion(:final move) => (strings.askVerdict(move.san), after(move)),
      OrderQuestion(:final first) => (strings.askOrder, after(first)),
      SquareQuestion(:final piece, :final start) => (
        strings.askHome(piece.role.name),
        strings.askHomeHow(start.name, question.chapter.title),
      ),
    };
  }

  String _explanation(BuildContext context, Question question) {
    final strings = context.strings;
    switch (question) {
      case MoveQuestion():
        final move = quiz.expected!;
        return '${strings.theAnswerIs(move.san)} ${move.why!}';
      case ThreatQuestion(:final threat):
        return strings.isThreatened(threat.san, threat.text);
      case ChoiceQuestion(:final choices, :final answer, :final explanation):
        final why = choices[quiz.picked!].whyNot ?? explanation ?? '';
        return why.isEmpty ? strings.theAnswerIs(choices[answer].text) : why;
      case VerdictQuestion(:final move, :final isGood):
        return isGood
            ? strings.goodMoveIndeed(move.san, move.why!)
            : strings.badMoveIndeed(move.san, move.why!);
      case OrderQuestion(:final first, :final tooEarly):
        return strings.comesFirst(first.san, tooEarly.why!);
      case SquareQuestion(:final home, :final last):
        return strings.goesTo(home.name, last.why!);
    }
  }

  /// `1. e4 e5 2. Nf3` up to [ply].
  static String _movesUntil(Chapter chapter, int ply) => [
    for (final move in chapter.moves.take(ply))
      move.mover == Side.white ? '${move.ply ~/ 2 + 1}. ${move.san}' : move.san,
  ].join(' ');
}
