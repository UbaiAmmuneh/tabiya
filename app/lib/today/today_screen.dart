import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../learn/learn_screen.dart';
import '../learn/learning_store.dart';
import '../learn/puzzle_screen.dart';
import '../openings/course_screen.dart';
import '../openings/lesson_screen.dart';
import '../openings/replies_screen.dart';
import '../play/mistakes_screen.dart';
import '../progress/progress_screen.dart';
import '../quiz/quiz_screen.dart';
import '../settings/settings_screen.dart';
import '../ui/line_badge.dart';
import '../ui/line_button.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import '../ui/trouble.dart';
import 'session.dart';
import 'week_track.dart';

/// One button for today's work: reviews, something new, a short quiz and a few puzzles.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final learned = existingLines(
      ref.watch(coursesProvider).value ?? const [],
      ref.watch(learnedProvider).value ?? const {},
    );
    final session = ref.watch(sessionProvider)?.about(learned, ref.watch(nowProvider));
    if (session == null) return ref.watch(hasTroubleProvider) ? const Trouble() : const Scaffold();
    final strings = context.strings;
    final days = ref.watch(practiceDaysProvider).value ?? const [];
    final isFirstDay = days.isEmpty && !session.isDone;
    final hasMistakes = ref.watch(mistakesProvider).value?.isNotEmpty ?? false;
    Widget inset(Widget child) =>
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: child);

    return Scaffold(
      body: SafeArea(
        child: PageList(
          padding: const EdgeInsets.only(top: 12, bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 20, end: 8),
              child: Row(
                children: [
                  Expanded(child: Text(strings.tabToday, style: context.text.headlineMedium)),
                  IconButton(
                    icon: const Icon(Icons.settings_outlined),
                    tooltip: strings.settings,
                    onPressed: () =>
                        Navigator.of(context)
                            .push(MaterialPageRoute<void>(builder: (_) => const SettingsScreen())),
                  ),
                ],
              ),
            ),
            if (days.isNotEmpty) ...[
              const SizedBox(height: 4),
              InkWell(
                onTap: () =>
                    Navigator.of(context)
                        .push(MaterialPageRoute<void>(builder: (_) => const ProgressScreen())),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: WeekTrack(practised: days, now: ref.watch(nowProvider)),
                ),
              ),
            ],
            const SizedBox(height: 16),
            inset(
              Text(
                isFirstDay
                    ? (session.news?.lesson == null
                          ? strings.startWithOneLine
                          : strings.startWithOneLesson)
                    : session.isDone
                    ? strings.doneForToday
                    : strings.todaysSession(session.minutes),
                style: context.text.titleLarge,
              ),
            ),
            const SizedBox(height: 4),
            inset(
              Text(
                isFirstDay
                    ? (session.news?.lesson == null
                          ? strings.firstDayExplained
                          : strings.firstLessonExplained)
                    : session.isDone
                    ? strings.doneExplained
                    : strings.sessionExplained,
                style: context.text.bodyLarge,
              ),
            ),
            const SizedBox(height: 14),
            if (session.parts.length > 1)
              for (final part in session.parts)
                inset(_Step(isDone: part.isDone, text: _describe(strings, part))),
            if (session.news case final news?) ...[
              const SizedBox(height: 14),
              if (news.line case final line?) _NewLine(line: line) else _NewLesson(news.lesson!),
            ],
            if (!session.isDone) ...[
              const SizedBox(height: 18),
              inset(
                LineButton(
                  label: session.isStarted ? strings.continueSession : strings.startSession,
                  onPressed: () => _run(context, ref, session),
                ),
              ),
            ],
            if (learned.isNotEmpty || hasMistakes) ...[
              const SizedBox(height: 36),
              inset(Text(strings.practise, style: context.text.titleLarge)),
              const SizedBox(height: 4),
              if (hasMistakes) const _MistakesRow(),
              if (learned.isNotEmpty) _Practice(learned: learned.keys.toSet()),
            ],
          ],
        ),
      ),
    );
  }

  static String _describe(Strings strings, SessionPart part) => switch (part.kind) {
    SessionKind.review => part.isDone ? strings.stepReviewDone : strings.stepReview(part.count),
    SessionKind.line => part.isDone ? strings.stepNewLineDone : strings.stepNewLine,
    SessionKind.replies => part.isDone ? strings.stepRepliesDone : strings.stepReplies(part.count),
    SessionKind.lesson => part.isDone ? strings.stepLessonDone : strings.stepLesson,
    SessionKind.quiz => part.isDone ? strings.stepQuizDone : strings.stepQuiz(part.count),
    SessionKind.puzzles => part.isDone ? strings.stepPuzzlesDone : strings.stepPuzzles(part.count),
  };

  /// Works through what is left of today, and stops wherever the learner does.
  static Future<void> _run(BuildContext context, WidgetRef ref, Session session) async {
    for (final part in session.left.toList()) {
      if (!context.mounted || !await _open(context, ref, part)) return;
    }
  }

  static Future<bool> _open(BuildContext context, WidgetRef ref, SessionPart part) async {
    switch (part) {
      case SessionPart(kind: SessionKind.review):
        final courses = ref.read(coursesProvider).value!;
        return openReviews(context, courses, ref.read(dueRunsProvider));
      case SessionPart(line: (final course, final chapter)):
        final finished = await Navigator.of(context).push(
          MaterialPageRoute<bool>(
            builder: (_) => LessonScreen(course: course, chapter: chapter),
          ),
        );
        return finished ?? false;
      case SessionPart(kind: SessionKind.replies, :final replies):
        return learnReplies(context, ref, replies);
      case SessionPart(lesson: (final group, final lesson)):
        return openLesson(context, group, lesson, isPartOfDay: true);
      case SessionPart(kind: SessionKind.quiz):
        final learned = existingLines(
          ref.read(coursesProvider).value!,
          ref.read(learnedProvider).value!,
        );
        final asked = {...learned.keys, ...?ref.read(learnedRepliesProvider).value?.keys};
        return openQuiz(context, ref, QuizMode.daily, asked, length: part.count);
      default:
        return openPuzzles(context, PuzzleMode.mixed, length: part.count, startsWithDue: true);
    }
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.isDone, required this.text});

  final bool isDone;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Icon(
          isDone ? Icons.check_circle : Icons.circle_outlined,
          size: 22,
          color: isDone ? context.colors.right : context.colors.inkSoft,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: context.text.bodyLarge!.copyWith(color: isDone ? context.colors.inkSoft : null),
          ),
        ),
      ],
    ),
  );
}

/// The line that is up next, drawn as it will appear on its map.
class _NewLine extends ConsumerWidget {
  const _NewLine({required this.line});

  final (Course, Chapter) line;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (course, chapter) = line;
    final cards = ref.watch(cardsProvider).value ?? const {};
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              LineBadge(LineStyle.of(course.id)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(chapter.title, style: context.text.titleMedium),
                    Text(course.title, style: context.text.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Align(
          alignment: Alignment.centerLeft,
          child: Track(
            line: LineStyle.of(course.id),
            padding: 8,
            stops: [
              for (final move in chapter.moves)
                Stop(
                  label: move.san,
                  isStation: move.mover == chapter.side,
                  mastery: cards[move.card]?.mastery ?? Mastery.unseen,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The lesson that is up next.
class _NewLesson extends StatelessWidget {
  const _NewLesson(this.next);

  final (LessonGroup, Lesson) next;

  @override
  Widget build(BuildContext context) {
    final (group, lesson) = next;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LineBadge(LineStyle.of(group.id)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(lesson.title, style: context.text.titleMedium),
                Text(lesson.goal, style: context.text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Leads to the mistakes from the learner's own games.
class _MistakesRow extends ConsumerWidget {
  const _MistakesRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    leading: Icon(Icons.healing_outlined, color: context.colors.ink),
    title: Text(context.strings.yourMistakes, style: context.text.titleMedium),
    subtitle: Text(
      context.strings.mistakesToSolve(ref.watch(dueMistakesProvider).length),
      style: context.text.bodyMedium,
    ),
    onTap: () =>
        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const MistakesScreen())),
  );
}

/// Quizzes the learner can take at any time.
class _Practice extends ConsumerWidget {
  const _Practice({required this.learned});

  final Set<String> learned;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final quizzes = ref.watch(quizzesProvider).value ?? const <QuizSession>[];
    final now = ref.watch(nowProvider);
    final runs = quizzes.where((q) => q.mode == QuizMode.speed.name);
    final best = runs.fold(0, (n, q) => q.correct > n ? q.correct : n);
    final lastExam = quizzes.where((q) => q.mode == QuizMode.exam.name).firstOrNull?.at;
    final wait = lastExam == null ? 0 : 7 - now.difference(lastExam).inDays;

    Widget row(IconData icon, String title, String about, QuizMode? mode) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: mode == null ? context.colors.inkSoft : context.colors.ink),
      title: Text(title, style: context.text.titleMedium),
      subtitle: Text(about, style: context.text.bodyMedium),
      onTap: mode == null
          ? null
          : () => openQuiz(context, ref, mode, {
              ...learned,
              ...?ref.read(learnedRepliesProvider).value?.keys,
            }),
    );

    return Column(
      children: [
        row(Icons.help_outline, strings.quickQuiz, strings.quickQuizExplained, QuizMode.practice),
        row(
          Icons.timer_outlined,
          strings.speedRun,
          best == 0 ? strings.speedRunExplained : strings.speedRunBest(best),
          QuizMode.speed,
        ),
        // An exam on one line would only repeat the quick quiz.
        if (learned.length >= 3)
          row(
            Icons.school_outlined,
            strings.weeklyExam,
            wait > 0 ? strings.weeklyExamNext(wait) : strings.weeklyExamExplained,
            wait > 0 ? null : QuizMode.exam,
          ),
      ],
    );
  }
}
