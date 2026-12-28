import 'dart:async';
import 'dart:math';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../analyse/analysis_screen.dart';
import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../ui/board.dart';
import '../ui/board_layout.dart';
import '../ui/line_button.dart';
import '../ui/passage.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import '../ui/type_move.dart';
import 'learning_store.dart';
import 'puzzle_controller.dart';
import 'puzzle_run.dart';
import 'puzzles_screen.dart';

/// Opens puzzles. Completes with true once a run is finished, not when it is left early.
Future<bool> openPuzzles(
  BuildContext context,
  PuzzleMode mode, {
  String? theme,
  String? title,
  int? length,
  bool startsWithDue = false,
}) async =>
    await Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) => PuzzleScreen(
          mode: mode,
          theme: theme,
          title: title,
          length: length,
          startsWithDue: startsWithDue,
        ),
      ),
    ) ??
    false;

/// Solving puzzles, in any mode.
class PuzzleScreen extends ConsumerStatefulWidget {
  const PuzzleScreen({
    super.key,
    required this.mode,
    this.theme,
    this.title,
    this.length,
    this.startsWithDue = false,
    this.placement,
  });

  final PuzzleMode mode;
  final String? theme;
  final String? title;
  final int? length;
  final bool startsWithDue;

  /// Finds the learner's level, in a test of it.
  final Placement? placement;

  @override
  ConsumerState<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends ConsumerState<PuzzleScreen> {
  final _panel = ScrollController();
  late final AppLifecycleListener _lifecycle;
  PuzzleRun? _run;
  bool _hasFailed = false;
  int _shown = 0;

  static const _line = LineStyle.puzzles;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onPause: () => _run?.pause(), onResume: () => _run?.resume());
    unawaited(_start());
  }

  Future<void> _start() async {
    try {
      final content = await ref.read(contentProvider.future);
      if (!mounted) return;
      final run = PuzzleRun(
        mode: widget.mode,
        theme: widget.theme,
        length: widget.placement == null ? widget.length : Placement.length,
        startsWithDue: widget.startsWithDue,
        placement: widget.placement,
        content: content,
        database: ref.read(databaseProvider),
        scheduler: ref.read(puzzleSchedulerProvider),
        clock: ref.read(clockProvider),
        onOver: (run) {
          if (run.mode case PuzzleMode.storm || PuzzleMode.streak) {
            unawaited(ref.read(settingsWriterProvider).best(widget.mode, run.solved));
          }
        },
      );
      final old = _run;
      run.addListener(_changed);
      setState(() => _run = run);
      if (old != null) WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
      await run.start();
    } catch (_) {
      if (mounted) setState(() => _hasFailed = true);
    }
  }

  void _changed() {
    // New words start at the top.
    final run = _run!;
    final words = Object.hash(run.results.length, run.current?.misses, run.isOver);
    if (words != _shown && _panel.hasClients) _panel.jumpTo(0);
    _shown = words;
    setState(() {});
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _run?.dispose();
    _panel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final run = _run;
    final title =
        widget.title ??
        switch (widget.mode) {
          PuzzleMode.storm => strings.puzzleStorm,
          PuzzleMode.streak => strings.puzzleStreak,
          PuzzleMode.again => strings.puzzlesAgain,
          PuzzleMode.placement => strings.findYourLevel,
          _ => strings.puzzles,
        };
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: strings.close,
          onPressed: () => Navigator.of(context).pop(run?.isOver ?? false),
        ),
        title: Text(title, maxLines: 2),
        actions: [
          if (run?.current case final puzzle?)
            TypeMoveButton(controller: puzzle.board, onMove: puzzle.play),
          if (run?.current case final solved? when solved.isSolved && !run!.isRace)
            IconButton(
              icon: const Icon(Icons.manage_search),
              tooltip: strings.analyseThis,
              onPressed: () => openAnalysis(
                context,
                startFen: solved.puzzle.fen,
                moves: solved.puzzle.moves,
                at: 1,
                title: title,
                side: solved.side,
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: _hasFailed
            ? _Alone(Passage(title: strings.puzzlesMissing, body: ''))
            : run == null || (run.current == null && !run.isOver)
            ? const SizedBox.shrink()
            : run.isEmpty
            ? _Alone(Passage(title: strings.noPuzzlesDue, body: strings.noPuzzlesDueExplained))
            : _puzzle(run),
      ),
    );
  }

  Widget _puzzle(PuzzleRun run) {
    final puzzle = run.current!;
    final isRunOver = run.isOver && run.isRace;
    return BoardLayout(
      scroll: _panel,
      top: _Progress(run: run),
      board: PuzzleBoard(puzzle: puzzle, line: _line, showsAnswer: isRunOver && !puzzle.isSolved),
      words: run.isOver ? _RunWords(run: run) : _PuzzleWords(run: run),
      actions: run.isOver ? _overActions(run) : _actions(run),
    );
  }

  Widget _actions(PuzzleRun run) {
    final strings = context.strings;
    final puzzle = run.current!;
    if (run.mode == PuzzleMode.placement) {
      return QuietButton(
        label: strings.iDoNotKnow,
        onPressed: puzzle.isAsking && !run.hasMissed ? run.giveUp : null,
      );
    }
    if (run.isRace) return const SizedBox(height: 52);
    if (puzzle.isSolved) {
      return LineButton(
        line: _line,
        label: run.isLast ? strings.seeResult : strings.nextPuzzle,
        onPressed: run.next,
      );
    }
    final canHint = puzzle.isAsking && puzzle.hintLevel < 2;
    return SizedBox(
      height: 52,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: canHint ? puzzle.hint : null,
          icon: const Icon(Icons.lightbulb_outline),
          label: Text(puzzle.hintLevel == 0 ? strings.showThePiece : strings.showTheMove),
        ),
      ),
    );
  }

  Widget _overActions(PuzzleRun run) {
    final strings = context.strings;
    final finish = Navigator.of(context).pop<bool>;
    if (!run.isRace || run.mode == PuzzleMode.placement) {
      return LineButton(line: _line, label: strings.finish, onPressed: () => finish(true));
    }
    return Row(
      children: [
        Expanded(
          child: QuietButton(label: strings.finish, onPressed: () => finish(true)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: LineButton(
            line: _line,
            label: strings.newRun,
            onPressed: () => unawaited(_start()),
          ),
        ),
      ],
    );
  }
}

/// Words with no board above them.
class _Alone extends StatelessWidget {
  const _Alone(this.child);

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      SingleChildScrollView(padding: const EdgeInsets.all(20), child: child);
}

/// The puzzles so far as stations, solved ones filled, and the clock of a storm.
class _Progress extends StatelessWidget {
  const _Progress({required this.run});

  final PuzzleRun run;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final isOpen = !run.isOver && run.results.length < _number;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            label: strings.puzzlesSolvedOf(run.solved, run.results.length),
            excludeSemantics: true,
            child: SizedBox(
              height: Track.railY * 2,
              child: ClipRect(
                child: OverflowBox(
                  alignment: Alignment.topLeft,
                  maxHeight: Track.heightOf(context),
                  child: Track(
                    line: LineStyle.puzzles,
                    follow: _number,
                    stops: [
                      for (final right in run.results)
                        Stop(
                          label: null,
                          isStation: true,
                          mastery: right ? Mastery.solid : Mastery.unseen,
                        ),
                      if (isOpen)
                        const Stop(label: null, isStation: true, mastery: Mastery.learning),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (run.mode == PuzzleMode.storm) ...[
          const SizedBox(width: 12),
          Semantics(
            label: strings.timeLeft(_clock),
            excludeSemantics: true,
            child: Text(
              _clock,
              style: context.text.titleLarge!.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ],
    );
  }

  /// The number of the puzzle on the board.
  int get _number =>
      run.results.length + (run.current!.isSolved || !run.current!.isClean || run.isOver ? 0 : 1);

  String get _clock {
    final seconds = (run.storm.left.inMilliseconds / 1000).ceil();
    return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
  }
}

/// The board of a puzzle, with its hint or, after a run, its answer.
class PuzzleBoard extends StatelessWidget {
  const PuzzleBoard({
    super.key,
    required this.puzzle,
    required this.line,
    required this.showsAnswer,
  });

  final PuzzleController puzzle;
  final LineStyle line;
  final bool showsAnswer;

  @override
  Widget build(BuildContext context) {
    final (piece, hint) = puzzle.pointer;
    final move = showsAnswer ? puzzle.expected : hint;
    return BoardView(
      controller: puzzle.board,
      orientation: puzzle.side,
      onMove: showsAnswer ? null : puzzle.play,
      shapes: {
        if (piece != null) Circle(color: line.color, orig: piece),
        if (move is NormalMove) moveArrow(move.uci, line.color),
      },
    );
  }
}

/// What to do, and how it went.
class _PuzzleWords extends StatelessWidget {
  const _PuzzleWords({required this.run});

  final PuzzleRun run;

  /// How hard it was and what was in it.
  String _about(Strings strings) {
    final found = run.themes;
    final names = [
      for (final theme in puzzleThemes.values.expand((t) => t))
        if (found.contains(theme)) strings.themeName(theme),
    ];
    final rated = strings.puzzleRated(run.current!.puzzle.rating);
    return names.isEmpty ? rated : '$rated ${strings.puzzleThemesWere(names.take(3).join(', '))}';
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final colors = context.colors;
    final puzzle = run.current!;
    final toMove = strings.puzzleFind(puzzle.side.name);
    if (puzzle.isSolved) {
      final change = run.change?.round();
      return Passage(
        icon: puzzle.isClean ? Icons.check : Icons.trip_origin,
        color: puzzle.isClean ? colors.right : colors.note,
        title: puzzle.isClean ? strings.correct : strings.puzzleSolvedLate,
        body: _about(strings),
        more: switch (change) {
          null => puzzle.isClean || run.isRepeat ? null : strings.puzzleComesBack,
          > 0 => strings.puzzleRatingUp(run.rating.value.round(), change),
          < 0 =>
            '${strings.puzzleRatingDown(run.rating.value.round(), -change)} '
                '${strings.puzzleComesBack}',
          _ => strings.puzzleRatingSame(run.rating.value.round()),
        },
      );
    }
    if (puzzle.wrongMove case final wrong?) {
      return Passage(
        icon: Icons.close,
        color: colors.wrong,
        title: strings.notThatMove,
        body: switch (run.mode) {
          PuzzleMode.storm => strings.puzzleStormMiss,
          PuzzleMode.placement => strings.testGoesOn,
          _ => strings.notTheBestMove(wrong),
        },
        more: run.isRace ? null : toMove,
      );
    }
    return Passage(
      title: puzzle.hasMoved ? strings.puzzleKeepGoing : toMove,
      body: switch (run.mode) {
        PuzzleMode.storm => strings.puzzleStormSoFar(run.solved),
        PuzzleMode.streak => strings.puzzleStreakSoFar(run.solved),
        PuzzleMode.placement => strings.puzzleOf(run.results.length + 1, Placement.length),
        _ => run.isRepeat ? strings.puzzleSeenBefore : '',
      },
    );
  }
}

/// The result of a run.
class _RunWords extends ConsumerWidget {
  const _RunWords({required this.run});

  final PuzzleRun run;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final settings = ref.watch(settingsProvider).value;
    if (run.placement case final test?) {
      return Passage(
        icon: Icons.check,
        color: context.colors.right,
        title: strings.levelFound(test.rating.round()),
        body: strings.levelFoundAbout(botLevelFor(test.rating)),
        more: strings.puzzlesSolved(run.solved, run.results.length),
      );
    }
    if (run.isRace) {
      final best = max(settings?.best(run.mode) ?? 0, run.solved);
      final missed = run.results.length - run.solved;
      return Passage(
        title: strings.runSolved(run.solved),
        body: run.solved == best && run.solved > 0
            ? strings.runIsBest
            : best == 0
            ? ''
            : strings.runBest(best),
        more: missed == 0
            ? null
            : run.mode == PuzzleMode.streak && !run.current!.isSolved
            ? strings.puzzleAnswerWas(run.current!.expectedSan!)
            : strings.missedComeBack(missed),
      );
    }
    final (from, to) = (run.before!.value.round(), run.rating.value.round());
    return Passage(
      icon: Icons.check,
      color: context.colors.right,
      title: strings.puzzlesDone,
      body: strings.puzzlesSolved(run.solved, run.results.length),
      more: !run.mode.isRated || from == to ? null : strings.ratingChanged(from, to),
    );
  }
}
