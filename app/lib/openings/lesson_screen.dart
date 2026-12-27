import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Side, Square;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../ui/line_button.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import 'lesson_controller.dart';

/// Teaches one chapter, or replays it as a review.
class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({super.key, required this.course, required this.chapter, this.review});

  final Course course;
  final Chapter chapter;
  final ReviewRun? review;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  late LessonController _lesson = _create();
  final _panel = ScrollController();
  bool _finished = false;

  LessonController _create() {
    final controller = LessonController(
      chapter: widget.chapter,
      review: widget.review,
      clock: ref.read(clockProvider),
      onAnswer: (move, answer) => ref
          .read(databaseProvider)
          .record(
            ref.read(schedulerProvider),
            cardId: move.card,
            courseId: widget.course.id,
            answer: answer,
            now: ref.read(clockProvider)(),
          ),
    );
    controller.addListener(_changed);
    if (widget.review != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => controller.begin());
    }
    return controller;
  }

  void _changed() {
    if (_panel.hasClients) _panel.jumpTo(0);
    if (_lesson.stage == LessonStage.done && !_finished) {
      _finished = true;
      if (widget.review == null) {
        ref.read(databaseProvider).markLearned(widget.chapter.id, ref.read(clockProvider)());
      }
    }
  }

  void _again() {
    final old = _lesson;
    setState(() {
      _finished = false;
      _lesson = _create()..begin();
    });
    old.dispose();
  }

  @override
  void dispose() {
    _lesson.dispose();
    _panel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final line = LineStyle.of(widget.course.id);
    return ListenableBuilder(
      listenable: _lesson,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: context.strings.close,
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(widget.chapter.title, maxLines: 2),
        ),
        body: SafeArea(
          child: OrientationBuilder(
            builder: (context, orientation) {
              final wide = orientation == Orientation.landscape;
              final track = Track(line: line, position: _lesson.index, stops: _stops());
              final panel = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _panel,
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                      child: _Words(lesson: _lesson, line: line),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                    child: _Actions(lesson: _lesson, line: line, onAgain: _again),
                  ),
                ],
              );
              if (wide) {
                return Row(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: _Board(lesson: _lesson, line: line),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          track,
                          Expanded(child: panel),
                        ],
                      ),
                    ),
                  ],
                );
              }
              return Column(
                children: [
                  const SizedBox(height: 4),
                  track,
                  const SizedBox(height: 6),
                  AspectRatio(
                    aspectRatio: 1,
                    child: _Board(lesson: _lesson, line: line),
                  ),
                  Expanded(child: panel),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  List<Stop> _stops() => [
    for (final (i, move) in widget.chapter.moves.indexed)
      Stop(
        label: i < _lesson.revealed ? move.san : null,
        isStation: move.mover == widget.chapter.side,
      ),
  ];
}

class _Board extends StatelessWidget {
  const _Board({required this.lesson, required this.line});

  final LessonController lesson;
  final LineStyle line;

  @override
  Widget build(BuildContext context) {
    final (piece, move) = lesson.pointer;
    final shapes = <Shape>{
      if (piece != null) Circle(color: line.color, orig: piece),
      if (move != null) ...[
        Arrow(
          color: line.color,
          orig: Square.parse(move.uci.substring(0, 2))!,
          dest: Square.parse(move.uci.substring(2, 4))!,
        ),
      ],
    };
    return LayoutBuilder(
      builder: (context, box) => Semantics(
        label: context.strings.chessBoard,
        child: Chessboard(
          size: box.biggest.shortestSide,
          controller: lesson.board,
          orientation: lesson.chapter.side,
          onMove: (move, {viaDragAndDrop}) => lesson.play(move),
          shapes: shapes,
          settings: ChessboardSettings(
            colorScheme: boardColors,
            pieceAssets: PieceSet.cburnettAssets,
            enablePremoves: false,
            animationDuration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
          ),
        ),
      ),
    );
  }
}

/// The words under the board. Their place never changes, so the board never jumps.
class _Words extends StatelessWidget {
  const _Words({required this.lesson, required this.line});

  final LessonController lesson;
  final LineStyle line;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final chapter = lesson.chapter;
    if (lesson.stage == LessonStage.idea) {
      return _Passage(title: strings.theIdea, body: chapter.idea);
    }
    if (lesson.stage == LessonStage.done) {
      final all = lesson.answered;
      final clean = lesson.answeredCleanly;
      final score = clean == all ? strings.allFromMemory : strings.someFromMemory(clean, all);
      return _Passage(title: strings.whatNextInGame, body: chapter.plan, more: score);
    }

    final feedback = lesson.feedback;
    final asked = lesson.asked;
    if (feedback != null && feedback.result != TryResult.correct) {
      final move = feedback.move;
      return switch (feedback.result) {
        TryResult.alternative => _Passage(
          icon: Icons.thumb_up_outlined,
          color: context.colors.note,
          title: strings.goodButNotThisLine(move!.san),
          body: strings.findThisLinesMove(move.why!),
        ),
        TryResult.knownMistake => _Passage(
          icon: Icons.warning_amber_rounded,
          color: context.colors.wrong,
          title: strings.isAMistake(move!.san),
          body: move.why!,
          more: move.more,
        ),
        _ => _Passage(
          icon: Icons.close,
          color: context.colors.wrong,
          title: lesson.showsAnswer ? strings.theMoveIs(asked!.san) : strings.notThatMove,
          body: lesson.showsAnswer ? asked!.why! : strings.tryAgain,
        ),
      };
    }
    if (asked != null && lesson.showsAnswer) {
      return _Passage(title: strings.playMove(asked.numbered), body: asked.why!, more: asked.more);
    }
    final last = feedback?.move;
    final prompt = switch (lesson.help) {
      _ when asked == null =>
        last == null ? strings.watchOpeningMoves : strings.rightMove(last.san),
      Help.piece => strings.whereDoesPieceGo,
      _ => strings.yourMove,
    };
    if (asked == null) {
      return _Passage(
        icon: last == null ? null : Icons.check,
        color: context.colors.right,
        title: prompt,
        body: last?.why ?? strings.playFromStart,
      );
    }
    // The reason for the previous move must not read like a hint for this one, so it says whose
    // it is and stands below what the opponent just did.
    final reply = asked.ply == 0 ? null : chapter.moves[asked.ply - 1];
    return _Passage(
      title: prompt,
      body: switch (reply?.mover) {
        null => strings.playFromStart,
        Side.white => strings.whitePlayed(reply!.san),
        Side.black => strings.blackPlayed(reply!.san),
      },
      more: last?.why == null ? null : strings.yourLastMove(last!.san, last.why!),
    );
  }
}

class _Passage extends StatelessWidget {
  const _Passage({required this.title, required this.body, this.more, this.icon, this.color});

  final String title;
  final String body;
  final String? more;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (icon != null) ...[Icon(icon, color: color, size: 26), const SizedBox(width: 8)],
            Expanded(child: Text(title, style: context.text.titleLarge)),
          ],
        ),
        const SizedBox(height: 6),
        Text(body, style: context.text.bodyLarge),
        if (more != null) ...[
          const SizedBox(height: 10),
          Text(more!, style: context.text.bodyMedium),
        ],
      ],
    ),
  );
}

class _Actions extends StatelessWidget {
  const _Actions({required this.lesson, required this.line, required this.onAgain});

  final LessonController lesson;
  final LineStyle line;
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) => switch (lesson.stage) {
    LessonStage.idea => LineButton(
      line: line,
      label: context.strings.start,
      onPressed: lesson.begin,
    ),
    // Gone while the move is already shown, but its place is kept so that nothing jumps.
    LessonStage.playing => Visibility(
      visible: lesson.help != Help.shown && lesson.hintLevel < 2,
      maintainSize: true,
      maintainAnimation: true,
      maintainState: true,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: lesson.asked == null ? null : lesson.hint,
          icon: const Icon(Icons.lightbulb_outline),
          label: Text(
            lesson.hintLevel == 0 && lesson.help == Help.none
                ? context.strings.showThePiece
                : context.strings.showTheMove,
          ),
        ),
      ),
    ),
    LessonStage.done => Row(
      children: [
        if (lesson.review == null) ...[
          Expanded(
            child: OutlinedButton(
              onPressed: onAgain,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                foregroundColor: context.colors.ink,
                side: BorderSide(color: context.colors.ink, width: 1.5),
                textStyle: context.text.labelLarge,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(context.strings.practiseAgain),
            ),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: LineButton(
            line: line,
            label: lesson.review == null ? context.strings.finish : context.strings.continueAction,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ),
      ],
    ),
  };
}
