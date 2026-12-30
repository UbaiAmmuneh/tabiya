import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../play/game_screen.dart';
import '../quiz/quiz_screen.dart';
import '../ui/board.dart';
import '../ui/board_layout.dart';
import '../ui/line_button.dart';
import '../ui/page_list.dart';
import '../ui/passage.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import '../ui/type_move.dart';
import 'lesson_controller.dart';
import 'replies_screen.dart';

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
      reteach: _forgottenTooOften(),
      onRetaught: (move) => ref.read(databaseProvider).markRetaught(move.card),
      judge: ref.read(moveJudgeProvider),
      taught: ref.read(taughtProvider),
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

  Set<String> _forgottenTooOften() {
    final cards = ref.read(cardsProvider).value ?? const {};
    return {
      for (final id in widget.review?.asked ?? const <String>[])
        if (cards[id]?.needsReteaching ?? false) id,
    };
  }

  /// A few questions about the line while it is fresh, then back to where the lesson began. An answer to
  /// another move is too short for that.
  Future<void> _finish() async {
    final navigator = Navigator.of(context);
    if (widget.review == null && widget.chapter.from == 0) {
      final finished = await openQuiz(context, ref, QuizMode.lesson, {widget.chapter.id});
      if (!finished) return;
    }
    navigator.pop(true);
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
          actions: [TypeMoveButton(controller: _lesson.board, onMove: _lesson.play)],
        ),
        body: SafeArea(
          child: OrientationBuilder(
            builder: (context, orientation) {
              final wide = orientation == Orientation.landscape;
              final track = Track(line: line, position: _lesson.index, stops: _stops());
              final panel = ReadingWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _panel,
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                        child: _Words(
                          lesson: _lesson,
                          line: line,
                          replies: widget.review == null && widget.chapter.from == 0
                              ? RepliesButton(course: widget.course, chapter: widget.chapter)
                              : null,
                          onPlay: () => playLine(context, ref, widget.course, widget.chapter),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                      child: _Actions(
                        lesson: _lesson,
                        line: line,
                        onAgain: _again,
                        onFinish: _finish,
                      ),
                    ),
                  ],
                ),
              );
              if (wide) {
                return Row(
                  children: [
                    BoardSquare(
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
                  BoardSquare(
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
    return BoardView(
      controller: lesson.board,
      orientation: lesson.chapter.side,
      onMove: lesson.play,
      shapes: {
        if (piece != null) Circle(color: line.color, orig: piece),
        if (move != null) ...{
          ...courseShapes(move.shapes, context.colors.ink.withValues(alpha: 0.55)),
          moveArrow(move.uci, line.color),
        },
      },
    );
  }
}

/// The words under the board. Their place never changes, so the board never jumps.
class _Words extends StatelessWidget {
  const _Words({
    required this.lesson,
    required this.line,
    required this.replies,
    required this.onPlay,
  });

  final LessonController lesson;
  final LineStyle line;

  /// Leads to what the opponent can play instead.
  final Widget? replies;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final chapter = lesson.chapter;
    if (lesson.stage == LessonStage.idea) {
      return chapter.idea.isEmpty
          ? Passage(title: chapter.title, body: strings.ownIdea)
          : Passage(
              title: chapter.from > 0 ? chapter.title : strings.theIdea,
              body: chapter.idea,
              more: chapter.unsound && chapter.from == 0 ? strings.unsoundNote : null,
            );
    }
    if (lesson.stage == LessonStage.done) {
      final all = lesson.answered;
      final clean = lesson.answeredCleanly;
      final score = clean == all ? strings.allFromMemory : strings.someFromMemory(clean, all);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          chapter.plan.isEmpty
              ? Passage(title: strings.endOfLine, body: score)
              : chapter.from > 0
              ? Passage(title: strings.endOfLine, body: chapter.plan)
              : Passage(
                  title: strings.whatNextInGame,
                  body: chapter.plan,
                  more: strings.threatsFirst,
                ),
          if (chapter.plan.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(score, style: context.text.bodyMedium),
          ],
          const SizedBox(height: 8),
          ?replies,
          TextButton.icon(
            onPressed: onPlay,
            icon: const Icon(Icons.castle_outlined),
            label: Text(strings.playItOut),
          ),
        ],
      );
    }

    final feedback = lesson.feedback;
    final asked = lesson.asked;
    if (feedback != null && feedback.result != TryResult.correct) {
      final move = feedback.move;
      return switch (feedback.result) {
        TryResult.alternative => Passage(
          icon: Icons.thumb_up_outlined,
          color: context.colors.note,
          title: strings.goodButNotThisLine(feedback.played),
          body: move?.why == null ? strings.goodFindOther : strings.findThisLinesMove(move!.why!),
        ),
        TryResult.knownMistake => Passage(
          icon: Icons.warning_amber_rounded,
          color: context.colors.wrong,
          title: strings.isAMistake(move!.san),
          body: move.why!,
          more: move.more,
        ),
        _ => Passage(
          icon: Icons.close,
          color: context.colors.wrong,
          title: lesson.showsAnswer ? strings.theMoveIs(asked!.san) : strings.notThatMove,
          body:
              _allows(strings, feedback) ??
              (lesson.showsAnswer ? asked!.why ?? strings.ownMove : strings.tryAgain),
          more: lesson.showsAnswer && feedback.judgement != null ? asked!.why : null,
        ),
      };
    }
    if (asked != null && lesson.showsAnswer) {
      final before = asked.ply == 0 ? null : chapter.moves[asked.ply - 1];
      final threat = before?.threat;
      return Passage(
        title: lesson.isReteaching
            ? strings.lookAgain(asked.numbered)
            : strings.playMove(asked.numbered),
        // Someone who keeps forgetting a move needs a different explanation, not the same one.
        body: lesson.isReteaching && asked.more != null
            ? asked.more!
            : asked.why ?? strings.ownMove,
        more: [
          if (threat != null) strings.threatens(before!.mover.name, threat.san, threat.text),
          lesson.isReteaching && asked.more != null ? asked.why : asked.more,
        ].nonNulls.join('\n\n').nullIfEmpty,
      );
    }
    final last = feedback?.move;
    final prompt = switch (lesson.help) {
      _ when asked == null =>
        last == null ? strings.watchOpeningMoves : strings.rightMove(last.san),
      Help.piece => strings.whereDoesPieceGo,
      _ => strings.yourMove,
    };
    if (asked == null) {
      return Passage(
        icon: last == null ? null : Icons.check,
        color: context.colors.right,
        title: prompt,
        body: last?.why ?? strings.playFromStart,
      );
    }
    // The reason for the previous move must not read like a hint for this one, so it says whose
    // it is and stands below what the opponent just did.
    final reply = asked.ply == 0 ? null : chapter.moves[asked.ply - 1];
    return Passage(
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

/// What the engine found wrong with a move, or null when it found nothing worth saying.
String? _allows(Strings strings, MoveFeedback feedback) {
  final judgement = feedback.judgement;
  final reply = judgement?.replySan;
  if (judgement == null || reply == null) return null;
  return judgement.mateIn == null
      ? strings.allows(feedback.played, reply)
      : strings.allowsMate(feedback.played, reply, judgement.mateIn!);
}

extension on String {
  String? get nullIfEmpty => isEmpty ? null : this;
}

class _Actions extends StatelessWidget {
  const _Actions({
    required this.lesson,
    required this.line,
    required this.onAgain,
    required this.onFinish,
  });

  final LessonController lesson;
  final LineStyle line;
  final VoidCallback onAgain;
  final VoidCallback onFinish;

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
            child: QuietButton(label: context.strings.practiseAgain, onPressed: onAgain),
          ),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: LineButton(
            line: line,
            label: lesson.review == null ? context.strings.finish : context.strings.continueAction,
            onPressed: onFinish,
          ),
        ),
      ],
    ),
  };
}
