import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../analyse/analysis_screen.dart';
import '../data/content_database.dart';
import '../data/providers.dart';
import '../learn/learning_store.dart';
import '../learn/puzzle_screen.dart';
import '../play/game_screen.dart';
import '../quiz/quiz_screen.dart';
import '../today/session.dart';
import '../ui/line_badge.dart';
import '../ui/line_button.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import 'lesson_screen.dart';
import 'own_lines_store.dart';
import 'replies_screen.dart';

/// The lines of a course as moves that branch, with the reasons as comments, and the end of [chapter]
/// in it. That chapter is the main line.
(MoveTree, MoveNode) courseTree(Course course, Chapter chapter) {
  final tree = MoveTree();
  var end = tree.start;
  for (final line in [chapter, ...course.chapters.where((c) => c.id != chapter.id)]) {
    var node = tree.start;
    for (final move in line.moves) {
      node = tree.play(node, readMove(move.uci)!)!;
      if (node.comment.isEmpty) node.comment = move.why ?? '';
    }
    if (identical(line, chapter)) end = node;
  }
  return (tree, end);
}

final _puzzlesProvider = Provider.family<PuzzleOpening?, Course>(
  (ref, course) => ref.watch(contentProvider).value?.puzzlesFor(course),
);

/// The Opening Map: every line of an opening, where it branches, and how well it is remembered.
class CourseScreen extends ConsumerWidget {
  const CourseScreen({super.key, required this._course});

  final Course _course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lines of the learner's own come and go while their course is open, and so do learned replies.
    final course =
        (ref.watch(coursesProvider).value ?? (_course.isOwn ? const <Course>[] : [_course]))
            .where((c) => c.id == _course.id)
            .firstOrNull;
    if (course == null) return Scaffold(appBar: AppBar(title: Text(_course.title)));
    final line = LineStyle.of(course.id);
    final cards = ref.watch(cardsProvider).value ?? const {};
    final learned = ref.watch(learnedProvider).value?.keys.toSet() ?? const <String>{};
    final next = nextChapter(course, learned);
    final strings = context.strings;
    final settings = ref.watch(settingsProvider).value;
    final due = planReviews([course], ref.watch(dueCardsProvider));
    final dueCount = due.fold(0, (n, run) => n + run.asked.length);
    final known = {
      for (final c in course.chapters)
        if (learned.contains(c.id)) c.id,
      for (final c in course.replies) c.id,
    };
    void learn(Chapter chapter) => Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) => LessonScreen(course: course, chapter: chapter),
      ),
    );

    void analyse(Chapter chapter) => Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) {
          final (tree, at) = courseTree(course, chapter);
          return AnalysisScreen(tree: tree, at: at, title: chapter.title, side: course.side);
        },
      ),
    );

    Future<void> open(Chapter chapter) async {
      final isLearned = learned.contains(chapter.id);
      if (!isLearned && !course.isOwn) return learn(chapter);
      await showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        backgroundColor: context.colors.paper,
        builder: (sheet) => _LineActions(
          chapter: chapter,
          isLearned: isLearned,
          onReview: () => openReviews(
            context,
            [course],
            [
              ReviewRun(chapter, [for (final move in chapter.learnerMoves) move.card]),
            ],
          ),
          onLearn: () => learn(chapter),
          onQuiz: () => openQuiz(context, ref, QuizMode.practice, {chapter.id}),
          onPlay: () => playLine(context, ref, course, chapter),
          onAnalyse: () => analyse(chapter),
          onDelete: course.isOwn ? () => _delete(context, ref, chapter) : null,
        ),
      );
    }

    final interchanges = _interchanges(course);
    final puzzles = course.isOwn ? null : ref.watch(_puzzlesProvider(course));
    return Scaffold(
      appBar: AppBar(
        title: Text(course.title),
        actions: [
          if (known.isNotEmpty)
            TextButton(
              onPressed: () => openQuiz(context, ref, QuizMode.practice, known),
              child: Text(strings.quizMe),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageList(
                padding: const EdgeInsets.only(bottom: 24),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LineBadge(line, size: 48),
                        const SizedBox(width: 14),
                        Expanded(child: Text(course.summary, style: context.text.bodyLarge)),
                      ],
                    ),
                  ),
                  if (settings != null && !course.isOwn)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                      child: _ChosenSwitch(course: course, settings: settings),
                    ),
                  if (puzzles != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          icon: const Icon(Icons.extension_outlined),
                          label: Text(strings.puzzlesHere),
                          onPressed: () => openPuzzles(
                            context,
                            PuzzleMode.theme,
                            theme: puzzles.theme,
                            title: puzzles.name,
                          ),
                        ),
                      ),
                    ),
                  if (dueCount > 0)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                      child: LineButton(
                        label: strings.reviewMoves(dueCount),
                        onPressed: () => openReviews(context, [course], due),
                      ),
                    ),
                  for (final (i, chapter) in course.chapters.indexed)
                    _Branch(
                      chapter: chapter,
                      isOwn: course.isOwn,
                      line: line,
                      cards: cards,
                      isFirst: i == 0,
                      isLast: i == course.chapters.length - 1,
                      isLearned: learned.contains(chapter.id),
                      interchanges: interchanges,
                      replies: RepliesButton(course: course, chapter: chapter, isInset: false),
                      onTap: () => open(chapter),
                    ),
                ],
              ),
            ),
            if (next != null)
              ReadingWidth(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: LineButton(
                    line: line,
                    label: course.chapters.any((c) => learned.contains(c.id))
                        ? context.strings.learnNextLine
                        : context.strings.learnFirstLine,
                    onPressed: () => learn(next),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Takes one of the learner's own lines out again, once they are sure.
Future<void> _delete(BuildContext context, WidgetRef ref, Chapter chapter) async {
  final strings = context.strings;
  final database = ref.read(databaseProvider);
  final sure = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      backgroundColor: context.colors.paper,
      content: Text(strings.deleteLineQuestion, style: context.text.bodyLarge),
      actions: [
        TextButton(onPressed: () => Navigator.of(dialog).pop(false), child: Text(strings.cancel)),
        TextButton(onPressed: () => Navigator.of(dialog).pop(true), child: Text(strings.delete)),
      ],
    ),
  );
  if (sure ?? false) await database.deleteOwnLine(ownLineId(chapter));
}

/// Positions that lines of the course reach by different moves, like interchange stations.
Set<String> _interchanges(Course course) {
  final routes = <String, Set<String>>{};
  for (final chapter in course.chapters) {
    for (final move in chapter.moves) {
      (routes[move.keyAfter] ??= {}).add(move.keyBefore);
    }
  }
  return {
    for (final MapEntry(:key, :value) in routes.entries)
      if (value.length > 1) key,
  };
}

/// Plays reviews one after another, until they are done or the learner closes one.
Future<bool> openReviews(BuildContext context, List<Course> courses, List<ReviewRun> runs) async {
  final navigator = Navigator.of(context);
  for (final run in runs) {
    final course = courses.firstWhere((c) => c.lines.contains(run.chapter));
    final finished = await navigator.push(
      MaterialPageRoute<bool>(
        builder: (_) => LessonScreen(course: course, chapter: run.chapter, review: run),
      ),
    );
    if (finished != true) return false;
  }
  return true;
}

/// Decides whether Today suggests new lines from this opening.
class _ChosenSwitch extends ConsumerWidget {
  const _ChosenSwitch({required this.course, required this.settings});

  final Course course;
  final AppSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chosen = settings.chosen.contains(course.id);
    return MergeSemantics(
      child: Row(
        children: [
          Expanded(child: Text(context.strings.addOpening, style: context.text.bodyLarge)),
          Switch(
            value: chosen,
            onChanged: (on) => ref.read(settingsWriterProvider).choose(course.id, isLearning: on),
          ),
        ],
      ),
    );
  }
}

/// What can be done with a line that is already learned, or that the learner added.
class _LineActions extends StatelessWidget {
  const _LineActions({
    required this.chapter,
    required this.isLearned,
    required this.onReview,
    required this.onLearn,
    required this.onQuiz,
    required this.onPlay,
    required this.onAnalyse,
    required this.onDelete,
  });

  final Chapter chapter;
  final bool isLearned;
  final VoidCallback onReview;
  final VoidCallback onLearn;
  final VoidCallback onQuiz;
  final VoidCallback onPlay;
  final VoidCallback onAnalyse;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    Widget action(IconData icon, String label, VoidCallback run) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: context.colors.ink),
      title: Text(label, style: context.text.bodyLarge),
      onTap: () {
        Navigator.of(context).pop();
        run();
      },
    );
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(chapter.title, style: context.text.titleLarge),
            ),
            if (isLearned) action(Icons.replay, strings.fromMemory, onReview),
            action(
              Icons.menu_book_outlined,
              isLearned ? strings.learnAgain : strings.learnThisLine,
              onLearn,
            ),
            if (isLearned) action(Icons.help_outline, strings.quizMe, onQuiz),
            action(Icons.castle_outlined, strings.playItOut, onPlay),
            action(Icons.manage_search, strings.analyseThis, onAnalyse),
            if (onDelete case final delete?)
              action(Icons.delete_outline, strings.deleteLine, delete),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

/// One chapter: a branch leaving the trunk on the left.
class _Branch extends StatelessWidget {
  const _Branch({
    required this.chapter,
    required this.isOwn,
    required this.line,
    required this.cards,
    required this.isFirst,
    required this.isLast,
    required this.isLearned,
    required this.interchanges,
    required this.replies,
    required this.onTap,
  });

  final Chapter chapter;

  /// Lines of the learner's own belong to no level.
  final bool isOwn;
  final LineStyle line;
  final Map<String, CardState> cards;
  final bool isFirst;
  final bool isLast;
  final bool isLearned;
  final Set<String> interchanges;

  /// Leads to what the opponent can play instead.
  final Widget replies;
  final VoidCallback onTap;

  static const _bottom = 18.0;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final tier = switch (chapter.tier) {
      Tier.starter => strings.tierStarter,
      Tier.club => strings.tierClub,
      Tier.advanced => strings.tierAdvanced,
    };
    final label = chapter.kind == ChapterKind.punish
        ? strings.courseAndLine(tier, strings.punishLine)
        : tier;
    final from = chapter.startAt > 0 ? chapter.moves[chapter.startAt - 1] : null;
    final place = switch ((isOwn, from?.numbered)) {
      (true, null) => null,
      (true, final move?) => strings.branchesAfter(move),
      (_, null) => label,
      (_, final move?) => strings.tierAndBranch(label, move),
    };
    return Semantics(
      button: true,
      value: isLearned ? strings.lineLearned : null,
      child: InkWell(
        onTap: onTap,
        child: CustomPaint(
          painter: _TrunkPainter(
            line: line,
            colors: context.colors,
            isFirst: isFirst,
            isLast: isLast,
            isLearned: isLearned,
            railFromBottom: _bottom + Track.heightOf(context) - Track.railY,
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 52, top: 10, bottom: _bottom),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Text(chapter.title, style: context.text.titleMedium),
                ),
                const SizedBox(height: 2),
                if (place != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: Text(place, style: context.text.bodyMedium),
                  ),
                if (chapter.unsound) Text(strings.unsoundTag, style: context.text.bodyMedium),
                replies,
                const SizedBox(height: 10),
                // Moves run left to right in every language, so the track always meets the trunk.
                Align(
                  alignment: Alignment.centerLeft,
                  child: Track(
                    line: line,
                    padding: 0,
                    stops: [
                      for (final move in chapter.moves.skip(chapter.startAt))
                        Stop(
                          label: move.san,
                          isStation: move.mover == chapter.side,
                          mastery: cards[move.card]?.mastery ?? Mastery.unseen,
                          isInterchange: interchanges.contains(move.keyAfter),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Draws the trunk on the left and the curve by which a branch leaves it.
///
/// The map keeps this shape in right-to-left languages, because moves run left to right.
class _TrunkPainter extends CustomPainter {
  _TrunkPainter({
    required this.line,
    required this.colors,
    required this.isFirst,
    required this.isLast,
    required this.isLearned,
    required this.railFromBottom,
  });

  final LineStyle line;
  final MapColors colors;
  final bool isFirst;
  final bool isLast;
  final bool isLearned;

  /// The height of the branch's rail above the bottom edge.
  final double railFromBottom;

  @override
  void paint(Canvas canvas, Size size) {
    const x = 28.0;
    const y = 22.0;
    const bend = 22.0;
    final rail = size.height - railFromBottom;
    final path = Path()
      ..moveTo(x, isFirst ? y : 0)
      ..lineTo(x, rail - bend)
      ..quadraticBezierTo(x, rail, x + bend, rail)
      ..lineTo(52 + Track.gap / 2, rail);
    if (!isLast) {
      path
        ..moveTo(x, rail - bend)
        ..lineTo(x, size.height);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = line.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7,
    );
    canvas.drawCircle(const Offset(x, y), 12, Paint()..color = line.color);
    if (!isLearned) canvas.drawCircle(const Offset(x, y), 7.5, Paint()..color = colors.paper);
    if (isLearned) {
      final tick = Path()
        ..moveTo(x - 5, y)
        ..lineTo(x - 1.5, y + 4)
        ..lineTo(x + 5.5, y - 4);
      canvas.drawPath(
        tick,
        Paint()
          ..color = line.onColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_TrunkPainter old) =>
      old.isLearned != isLearned ||
      old.railFromBottom != railFromBottom ||
      old.colors != colors ||
      old.line != line;
}
