import 'dart:async';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/content_database.dart';
import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../ui/answer_button.dart';
import '../ui/board.dart';
import '../ui/board_layout.dart';
import '../ui/feel.dart';
import '../ui/line_button.dart';
import '../ui/passage.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import '../ui/type_move.dart';
import 'learning_store.dart';
import 'puzzle_run.dart';
import 'step_runner.dart';

/// Works through the steps of one lesson. Pops with true once it is finished.
class StepScreen extends ConsumerStatefulWidget {
  const StepScreen({
    super.key,
    required this.group,
    required this.lesson,
    this.firstStep = 0,
    this.isAlone = false,
    this.isPartOfDay = false,
  });

  final LessonGroup group;
  final Lesson lesson;

  /// Where to begin, for opening one step by itself.
  final int firstStep;

  /// Whether only that step is worked on, for practising an ending.
  final bool isAlone;

  /// Whether today's work goes on afterwards, instead of the next lesson.
  final bool isPartOfDay;

  @override
  ConsumerState<StepScreen> createState() => _StepScreenState();
}

class _StepScreenState extends ConsumerState<StepScreen> {
  final _panel = ScrollController();
  late final AppLifecycleListener _lifecycle;
  late final LessonTools _tools;
  late StepRunner _runner;
  int _index = 0;
  int _mistakes = 0;
  bool _isFinished = false;

  List<LessonStep> get _steps => widget.lesson.steps;

  @override
  void initState() {
    super.initState();
    _tools = LessonTools(
      hub: ref.read(engineHubProvider),
      judge: ref.read(moveJudgeProvider),
      clock: ref.read(clockProvider),
      random: ref.read(randomProvider),
      puzzles: _pick,
      onEnding: (play) => unawaited(
        ref
            .read(databaseProvider)
            .saveEndgame(
              '${widget.lesson.id}/${_index + 1}',
              moves: play.moves,
              now: ref.read(clockProvider)(),
            ),
      ),
      onPuzzle: (solved) => unawaited(
        ref
            .read(databaseProvider)
            .savePuzzle(
              solved.puzzle.code,
              isCorrect: solved.isClean,
              mode: PuzzleMode.lesson,
              now: ref.read(clockProvider)(),
              answer: solved.answer,
            ),
      ),
    );
    _open(widget.firstStep);
    // The engine is closed while the app is away.
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (_runner.isBroken) _runner.retry();
      },
    );
  }

  /// The easiest first, so that a series gets harder.
  Future<List<Puzzle>> _pick(PuzzlesStep step) async {
    final now = ref.read(clockProvider)();
    final seen = await ref.read(databaseProvider).puzzlesSince(now.subtract(PuzzleRun.rest));
    final content = await ref.read(contentProvider.future);
    List<Puzzle> find(Set<String> seen) => content.puzzles(
      rating: (step.lowest + step.highest) ~/ 2,
      spread: (step.highest - step.lowest) ~/ 2,
      theme: step.theme,
      count: step.count,
      seen: seen,
    );
    final fresh = find(seen);
    // A rare theme may have none left that are new.
    return (fresh.length < step.count ? find(const {}) : fresh)
      ..sort((a, b) => a.rating.compareTo(b.rating));
  }

  void _open(int index) {
    _index = index;
    // A question without a board keeps the one before it.
    final previous = _steps.take(index).map((s) => s.fen).nonNulls.lastOrNull;
    _runner = StepRunner.of(_steps[index], _tools, previousFen: previous)
      ..addListener(_changed)
      ..start();
  }

  void _changed() {
    if (_panel.hasClients) _panel.jumpTo(0);
    setState(() {});
  }

  void _next() {
    if (widget.isAlone) return Navigator.of(context).pop(true);
    _mistakes += _runner.mistakes;
    if (_index == _steps.length - 1) {
      unawaited(
        ref
            .read(databaseProvider)
            .saveLesson(widget.lesson.id, mistakes: _mistakes, now: ref.read(clockProvider)()),
      );
      feel.play(Sound.done);
      setState(() => _isFinished = true);
      if (_panel.hasClients) _panel.jumpTo(0);
      return;
    }
    final old = _runner;
    setState(() => _open(_index + 1));
    if (_panel.hasClients) _panel.jumpTo(0);
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _runner.dispose();
    _panel.dispose();
    super.dispose();
  }

  /// The lesson after this one, in this group or the next.
  (LessonGroup, Lesson)? get _following {
    final groups = ref.watch(lessonsProvider).value ?? const [];
    final all = [
      for (final group in groups)
        for (final lesson in group.lessons) (group, lesson),
    ];
    final at = all.indexWhere((l) => l.$2.id == widget.lesson.id);
    return at < 0 || at + 1 >= all.length ? null : all[at + 1];
  }

  @override
  Widget build(BuildContext context) {
    final line = LineStyle.of(widget.group.id);
    final strings = context.strings;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: strings.close,
          onPressed: () => Navigator.of(context).pop(_isFinished),
        ),
        title: Text(widget.lesson.title, maxLines: 2),
        actions: [
          TypeMoveButton(
            controller: _runner.board,
            onMove: _runner.play,
            onSquare: _runner.wantsTaps ? _runner.tap : null,
          ),
        ],
      ),
      body: SafeArea(
        child: BoardLayout(
          scroll: _panel,
          top: widget.isAlone
              ? const SizedBox.shrink()
              : Semantics(
                  label: strings.stepOf(_index + 1, _steps.length),
                  excludeSemantics: true,
                  child: Track(
                    line: line,
                    position: _isFinished ? _steps.length : _index,
                    stops: [for (final _ in _steps) const Stop(label: null, isStation: true)],
                  ),
                ),
          board: StepBoard(runner: _runner, line: line),
          words: _isFinished
              ? _finishedWords(strings)
              : _StepWords(runner: _runner, title: _index == 0 ? widget.lesson.title : null),
          actions: _isFinished
              ? _finishedActions(strings, line)
              : widget.isAlone && _runner.isDone
              ? _againActions(strings, line)
              : _StepActions(_runner, line, _next),
        ),
      ),
    );
  }

  Widget _finishedWords(Strings strings) {
    final next = _following;
    return Passage(
      icon: Icons.check,
      color: context.colors.right,
      title: strings.lessonFinished,
      body: _mistakes == 0
          ? strings.lessonFinishedClean
          : strings.lessonFinishedMistakes(_mistakes),
      more: next == null || widget.isPartOfDay ? null : strings.nextLessonIs(next.$2.title),
    );
  }

  Widget _againActions(Strings strings, LineStyle line) => Row(
    children: [
      Expanded(
        child: QuietButton(label: strings.playAgain, onPressed: _again),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: LineButton(line: line, label: strings.finish, onPressed: _next),
      ),
    ],
  );

  void _again() {
    final old = _runner;
    setState(() => _open(_index));
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  Widget _finishedActions(Strings strings, LineStyle line) {
    final navigator = Navigator.of(context);
    if (widget.isPartOfDay) {
      return LineButton(
        line: line,
        label: strings.continueAction,
        onPressed: () => navigator.pop(true),
      );
    }
    final next = _following;
    return Row(
      children: [
        Expanded(
          child: next == null
              ? LineButton(line: line, label: strings.finish, onPressed: () => navigator.pop(true))
              : QuietButton(label: strings.finish, onPressed: () => navigator.pop(true)),
        ),
        if (next case (final group, final lesson)) ...[
          const SizedBox(width: 12),
          Expanded(
            child: LineButton(
              line: LineStyle.of(group.id),
              label: strings.nextLesson,
              onPressed: () => navigator.pushReplacement(
                MaterialPageRoute<bool>(
                  builder: (_) => StepScreen(group: group, lesson: lesson),
                ),
                result: true,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// The board of a step, with the marks that belong to it.
class StepBoard extends StatelessWidget {
  const StepBoard({super.key, required this.runner, required this.line});

  final StepRunner runner;
  final LineStyle line;

  @override
  Widget build(BuildContext context) {
    final (piece, move) = runner.pointer;
    return BoardView(
      controller: runner.board,
      orientation: runner.orientation,
      onMove: runner.play,
      onSquare: runner.wantsTaps ? runner.tap : null,
      stars: runner.goals,
      shapes: {
        ...lessonShapes(runner.step.shapes, context.colors),
        for (final square in runner.found) Circle(color: context.colors.right, orig: square),
        if (piece != null) Circle(color: line.color, orig: piece),
        if (move is NormalMove) moveArrow(move.uci, line.color),
      },
    );
  }
}

/// The words under the board: what to do, what was wrong, and why the answer is right.
class _StepWords extends StatelessWidget {
  const _StepWords({required this.runner, this.title});

  final StepRunner runner;

  /// The lesson's own title, on its first step.
  final String? title;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final colors = context.colors;
    final step = runner.step;
    if (step is SayStep) {
      return title == null
          ? Semantics(liveRegion: true, child: Text(step.text, style: context.text.bodyLarge))
          : Passage(title: title!, body: step.text);
    }
    if (runner case final PuzzlesRunner puzzles) return _puzzles(context, puzzles);

    step as AskStep;
    if (runner.isDone) {
      final also = runner.note?.kind == NoteKind.alsoGood ? runner.note : null;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Passage(
            icon: Icons.check,
            color: colors.right,
            title: strings.correct,
            body: step.done,
            more: switch (runner) {
              CollectRunner(isShortest: true, :final moves) => strings.collectedShortest(moves),
              CollectRunner(:final moves, :final fewest) => strings.collectedLonger(moves, fewest),
              PlayRunner(goal: PlayGoal.win, :final moves) => strings.endingWon(moves),
              FindRunner() when also != null => strings.alsoGoodInLesson(
                also.played!,
                step.position!.makeSan(Move.parse((step as FindStep).line.first)!).$2,
              ),
              _ => null,
            },
          ),
          if (runner case final ChooseRunner choose) ...[
            const SizedBox(height: 14),
            ..._options(context, choose),
          ],
        ],
      );
    }
    if (runner.isBroken) {
      return Passage(title: strings.engineSilent, body: strings.engineSilentExplained);
    }

    final note = runner.note;
    final (heading, reason) = note == null ? (null, null) : _explain(strings, note);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (heading == null)
          Passage(title: step.ask, body: _progress(strings) ?? '')
        else
          // The question stays readable below, for whoever has to think again.
          Passage(
            icon: note!.kind == NoteKind.unchecked ? Icons.replay : Icons.close,
            color: note.kind == NoteKind.unchecked ? colors.note : colors.wrong,
            title: heading,
            body: reason!,
            more: step.ask,
          ),
        if (runner case final ChooseRunner choose) ...[
          const SizedBox(height: 14),
          ..._options(context, choose),
        ],
      ],
    );
  }

  String? _progress(Strings strings) => switch (runner) {
    final TapRunner tap => strings.squaresFound(tap.found.length, tap.wanted),
    final CollectRunner collect => strings.starsLeft(collect.goals.length),
    PlayRunner(isThinking: true) => strings.computerThinks,
    PlayRunner(moves: 0, :final goal) => goal == PlayGoal.win ? strings.winThis : strings.holdThis,
    PlayRunner(:final moves) => strings.movesSoFar(moves),
    _ => null,
  };

  (String, String) _explain(Strings strings, StepNote note) {
    final played = note.played;
    if (note.kind == NoteKind.unchecked) {
      return (strings.engineSilent, strings.playItAgain(played!));
    }
    if (note.slip case final slip?) {
      return (
        slip.goal == PlayGoal.win ? strings.winSlips(played!) : strings.drawSlips(played!),
        slip.isStalemate
            ? strings.slipStalemate
            : slip.reply == null
            ? strings.slipDraw
            : strings.slipAnswer(slip.reply!),
      );
    }
    if (played == null) {
      return runner is TapRunner
          ? (strings.notThatSquare, strings.lookAgainAtBoard)
          : (strings.notThatAnswer, note.text ?? strings.lookAgainAtBoard);
    }
    final judgement = note.judgement;
    return (
      strings.notThatMove,
      note.text ??
          (judgement?.replySan == null
              ? runner is DoRunner
                    ? strings.notWhatIsAsked(played)
                    : strings.notTheBestMove(played)
              : judgement!.mateIn == null
              ? strings.allows(played, judgement.replySan!)
              : strings.allowsMate(played, judgement.replySan!, judgement.mateIn!)),
    );
  }

  List<Widget> _options(BuildContext context, ChooseRunner choose) => [
    for (final option in choose.options)
      switch (choose.picked.contains(option)) {
        true when option.isRight => AnswerButton(
          text: option.text,
          color: context.colors.right,
          icon: Icons.check,
        ),
        true => AnswerButton(text: option.text, color: context.colors.wrong, icon: Icons.close),
        false => AnswerButton(
          text: option.text,
          onTap: choose.isDone ? null : () => choose.choose(option),
        ),
      },
  ];

  Widget _puzzles(BuildContext context, PuzzlesRunner puzzles) {
    final strings = context.strings;
    final current = puzzles.current;
    if (puzzles.isBroken) return Passage(title: strings.puzzlesMissing, body: '');
    if (current == null) return const SizedBox.shrink();
    if (puzzles.isDone) {
      final total = puzzles.puzzles.length;
      return Passage(
        icon: Icons.check,
        color: context.colors.right,
        title: strings.correct,
        body: strings.puzzlesSolved(total - puzzles.mistakes, total),
      );
    }
    final number = strings.puzzleOf(puzzles.index + 1, puzzles.puzzles.length);
    if (current.wrongMove case final wrong?) {
      return Passage(
        icon: Icons.close,
        color: context.colors.wrong,
        title: strings.notThatMove,
        body: strings.notTheBestMove(wrong),
        more: number,
      );
    }
    if (current.isSolved) {
      return Passage(
        icon: Icons.check,
        color: context.colors.right,
        title: strings.correct,
        body: number,
      );
    }
    return Passage(title: strings.puzzleFind(current.side.name), body: number);
  }
}

class _StepActions extends StatelessWidget {
  const _StepActions(this.runner, this.line, this.onNext);

  final StepRunner runner;
  final LineStyle line;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final next = LineButton(line: line, label: strings.continueAction, onPressed: onNext);
    if (runner.isBroken && !runner.isDone) {
      return Row(
        children: [
          Expanded(
            child: QuietButton(label: strings.askAgain, onPressed: runner.retry),
          ),
          const SizedBox(width: 12),
          Expanded(child: next),
        ],
      );
    }
    if (runner.isDone) {
      return switch (runner) {
        final CollectRunner collect when !collect.isShortest => Row(
          children: [
            Expanded(
              child: QuietButton(label: strings.tryForFewer, onPressed: collect.again),
            ),
            const SizedBox(width: 12),
            Expanded(child: next),
          ],
        ),
        _ => next,
      };
    }
    if (runner is ChooseRunner) return const SizedBox.shrink();
    final label = switch (runner) {
      TapRunner() => strings.showOneSquare,
      _ when runner.pointer.$1 != null => strings.showTheMove,
      _ => strings.showThePiece,
    };
    // Its place is kept when there is nothing to show, so that nothing jumps.
    return Visibility(
      visible: runner.canHint,
      maintainSize: true,
      maintainAnimation: true,
      maintainState: true,
      child: SizedBox(
        height: 52,
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(
            onPressed: runner.hint,
            icon: const Icon(Icons.lightbulb_outline),
            label: Text(label),
          ),
        ),
      ),
    );
  }
}
