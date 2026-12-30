import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../ui/line_button.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'lesson_screen.dart';
import 'reply_line.dart';

/// Every reply beside one line. Null until they have been read.
///
/// [open] is how many answers are left to learn.
({List<ReplyLine> all, List<ReplyLine> open, int learned})? repliesOf(
  WidgetRef ref,
  Course course,
  Chapter chapter,
) {
  final book = ref.watch(replyBookProvider).value;
  if (book == null) return null;
  final known = ref.watch(learnedRepliesProvider).value ?? const {};
  final all = repliesAlong(book, course, chapter);
  final answers = all.where((line) => !line.reply.isTaught).toList();
  final open = answers.where((line) => !known.containsKey(line.id)).toList();
  return (all: all, open: open, learned: answers.length - open.length);
}

/// Teaches replies one after another, until they are done or the learner closes one.
Future<bool> learnReplies(BuildContext context, WidgetRef ref, List<ReplyLine> replies) async {
  final navigator = Navigator.of(context);
  final (strings, taught) = (context.strings, ref.read(taughtProvider));
  for (final line in replies) {
    final finished = await navigator.push(
      MaterialPageRoute<bool>(
        builder: (_) => LessonScreen(course: line.course, chapter: line.chapter(strings, taught)),
      ),
    );
    if (finished != true) return false;
  }
  return true;
}

void openRepliesScreen(BuildContext context, Course course, Chapter chapter) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RepliesScreen(course: course, chapter: chapter),
      ),
    );

/// The button that leads to the replies beside a line, with how many are left. Nothing where there are none.
class RepliesButton extends ConsumerWidget {
  const RepliesButton({
    super.key,
    required this.course,
    required this.chapter,
    this.isInset = true,
  });

  final Course course;
  final Chapter chapter;

  /// Whether the words begin a little further in, as they do on buttons below each other.
  final bool isInset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final replies = repliesOf(ref, course, chapter);
    if (replies == null || replies.open.isEmpty && replies.learned == 0) {
      return const SizedBox.shrink();
    }
    final strings = context.strings;
    final left = replies.open.length;
    return TextButton.icon(
      style: isInset ? null : TextButton.styleFrom(padding: const EdgeInsets.only(right: 12)),
      onPressed: () => openRepliesScreen(context, course, chapter),
      icon: Icon(left == 0 ? Icons.check_circle : Icons.alt_route),
      label: Text(left == 0 ? strings.otherRepliesDone : strings.otherRepliesLeft(left)),
    );
  }
}

/// What the opponent can play instead, move by move along one line.
class RepliesScreen extends ConsumerWidget {
  const RepliesScreen({super.key, required this.course, required this.chapter});

  final Course course;
  final Chapter chapter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final replies = repliesOf(ref, course, chapter);
    final known = ref.watch(learnedRepliesProvider).value ?? const {};
    final taught = ref.watch(taughtProvider);
    final line = LineStyle.of(course.id);
    final children = <Widget>[
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(chapter.title, style: context.text.titleLarge),
            const SizedBox(height: 4),
            Text(strings.otherRepliesAbout, style: context.text.bodyLarge),
          ],
        ),
      ),
    ];
    CourseMove? instead;
    for (final reply in replies?.all ?? const <ReplyLine>[]) {
      if (reply.instead.ply != instead?.ply) {
        instead = reply.instead;
        children.add(_Heading(chapter: chapter, instead: instead));
      }
      if (reply.isOfTheLine) continue;
      children.add(
        _ReplyRow(
          reply: reply,
          line: line,
          isLearned: known.containsKey(reply.id),
          taughtIn: reply.reply.isTaught ? reply.taughtIn(taught) : null,
          onTap: () => learnReplies(context, ref, [reply]),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(strings.otherReplies)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageList(padding: const EdgeInsets.only(bottom: 24), children: children),
            ),
            if (replies != null && replies.open.isNotEmpty)
              ReadingWidth(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: LineButton(
                    line: line,
                    label: strings.learnNextReply,
                    onPressed: () => learnReplies(context, ref, replies.open),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The learner's move that the replies answer, and what the line expects.
class _Heading extends StatelessWidget {
  const _Heading({required this.chapter, required this.instead});

  final Chapter chapter;
  final CourseMove instead;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final before = instead.ply == 0 ? null : chapter.moves[instead.ply - 1];
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            before == null ? strings.replyAtStart : strings.replyAfterMove(before.numbered),
            style: context.text.titleMedium,
          ),
          Text(strings.replyInThisLine(instead.numbered), style: context.text.bodyMedium),
        ],
      ),
    );
  }
}

class _ReplyRow extends StatelessWidget {
  const _ReplyRow({
    required this.reply,
    required this.line,
    required this.isLearned,
    required this.taughtIn,
    required this.onTap,
  });

  final ReplyLine reply;
  final LineStyle line;
  final bool isLearned;
  final (Course, Chapter)? taughtIn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final isLine = reply.reply.isTaught;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(
        isLine
            ? Icons.menu_book_outlined
            : isLearned
            ? Icons.check_circle
            : Icons.circle_outlined,
        color: isLearned && !isLine ? context.colors.right : context.colors.ink,
        semanticLabel: isLearned && !isLine ? strings.lineLearned : null,
      ),
      title: Text(context.moves(reply.numbered), style: context.text.labelLarge),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 14,
            children: [
              for (final (text, color) in _marks(strings, context.colors, reply.reply))
                Text(text, style: context.text.bodyMedium!.copyWith(color: color)),
            ],
          ),
          if (taughtIn case (final course, final chapter)?)
            Text(
              strings.replyTaught(strings.courseAndLine(course.title, chapter.title)),
              style: context.text.bodyMedium,
            ),
        ],
      ),
      onTap: switch (taughtIn) {
        (final course, final chapter)? => () => Navigator.of(context).push(
          MaterialPageRoute<bool>(
            builder: (_) => LessonScreen(course: course, chapter: chapter),
          ),
        ),
        null when isLine => null,
        null => onTap,
      },
    );
  }

  static List<(String, Color?)> _marks(Strings strings, MapColors colors, Reply reply) => [
    if (reply.share case final share?)
      (share < 10 ? strings.replyRare : strings.replyShare((share / 10).round()), null),
    if (reply.isBest) (strings.replyBest, colors.note),
    if (reply.isTrap)
      (strings.replyFalls, colors.right)
    else if (reply.loss >= 300)
      (strings.replyBlunder, colors.right)
    else if (reply.isMistake)
      (strings.replyMistake, colors.right),
    if (reply.slips.isNotEmpty) (strings.replyTraps, colors.wrong),
  ];
}
