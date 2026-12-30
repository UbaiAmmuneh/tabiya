import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../analyse/evaluation.dart';
import '../l10n/app_localizations.dart';
import '../play/reason_text.dart';

/// A move the opponent may play beside a line, and the place where it leaves that line.
class ReplyLine {
  const ReplyLine(this.course, this.parent, this.instead, this.reply);

  final Course course;
  final Chapter parent;

  /// The move of the line that [reply] would replace.
  final CourseMove instead;
  final Reply reply;

  String get id => reply.id;

  /// Whether it is the move that the line itself goes on with.
  bool get isOfTheLine => reply.uci == instead.uci;

  /// `3... d6`.
  String get numbered => _move(reply.before, reply.uci, instead.ply).numbered;

  /// The line in which a course teaches the answer already.
  (Course, Chapter)? taughtIn(TaughtMoves taught) {
    final answers = taught.at(parent.side, positionKey(reply.after));
    // The learner is busy with this course, so its own answer comes before any other.
    final here = answers.where((answer) => answer.$1.id == course.id);
    for (final (course, move) in here.followedBy(answers)) {
      for (final chapter in course.chapters) {
        final isHere = chapter.moves.any(
          (m) => m.ply > 0 && m.card == move.card && chapter.moves[m.ply - 1].uci == reply.uci,
        );
        if (isHere) return (course, chapter);
      }
    }
    return null;
  }

  /// The reply and its answer as a short line to learn.
  Chapter chapter(Strings strings, TaughtMoves taught) {
    final ply = instead.ply;
    final threat = reply.threatens;
    final moves = [
      ...parent.moves.take(ply),
      _move(
        reply.before,
        reply.uci,
        ply,
        threat: threat == null
            ? null
            : Threat(
                uci: reply.threat.first,
                san: threat.move,
                text: gainText(strings, threat, by: parent.side.opposite),
              ),
      ),
    ];
    for (final uci in reply.answer) {
      final last = moves.last;
      final before = Chess.fromSetup(Setup.parseFen(last.fenAfter));
      final isMine = before.turn == parent.side;
      final isFirst = last.ply == ply;
      moves.add(
        _move(
          before,
          uci,
          last.ply + 1,
          why: isMine ? _why(strings, taught, before, uci, last, isFirst: isFirst) : null,
          alternatives: isFirst ? _slips(strings, before, last.ply + 1) : const [],
        ),
      );
    }
    final end = Chess.fromSetup(Setup.parseFen(moves.last.fenAfter));
    return Chapter(
      id: id,
      title: strings.replyTitle(moves[ply].numbered),
      tier: parent.tier,
      kind: ChapterKind.line,
      side: parent.side,
      idea: _idea(strings).join(' '),
      plan: end.isCheckmate
          ? strings.replyMates
          : strings.replyStands(Evaluation(reply.value!.flipped, end).long(strings)),
      structure: '',
      // An unsound gambit stays one, whatever is played against it.
      unsound: parent.unsound,
      moves: moves,
      startAt: ply,
      from: ply,
    );
  }

  List<String> _idea(Strings strings) => [
    if (reply.share case final share?)
      share < 10 ? strings.replyIdeaRare : strings.replyIdeaShare((share / 10).round()),
    if (reply.isBest) strings.replyIdeaBest,
    if (reply.isTrap)
      strings.replyIdeaFalls
    else if (reply.isMistake)
      strings.replyIdeaMistake
    else if (!reply.isBest && reply.slips.isEmpty)
      strings.replyIdeaSound,
    if (reply.slips.isNotEmpty) strings.replyIdeaTraps,
  ];

  /// Why the learner plays [uci]: what a course says about it, what it wins, or what it does.
  String _why(
    Strings strings,
    TaughtMoves taught,
    Position before,
    String uci,
    CourseMove last, {
    required bool isFirst,
  }) {
    final written = taught
        .at(parent.side, positionKey(before))
        .where((t) => t.$2.uci == uci && t.$2.why != null)
        .firstOrNull;
    if (written != null) return written.$2.why!;
    final next = parent.moves.elementAtOrNull(instead.ply + 1);
    final won = isFirst ? reply.won : null;
    return [
      if (won != null)
        gainText(strings, won)
      else ...[
        for (final fact in factsOf(before, Move.parse(uci)!, last: Move.parse(last.uci)).take(2))
          _factText(strings, fact),
        if (isFirst && next?.uci == uci) strings.factSame,
      ],
    ].join(' ');
  }

  /// Wrong answers with what the opponent gets for them.
  List<CourseMove> _slips(Strings strings, Position before, int ply) => [
    for (final slip in reply.slips)
      if (reply.whyNot(slip) case final reason?)
        _move(
          before,
          slip.uci,
          ply,
          verdict: MoveVerdict.mistake,
          why: gainText(strings, reason.gain, by: parent.side.opposite),
        ),
  ];
}

CourseMove _move(
  Position before,
  String uci,
  int ply, {
  MoveVerdict verdict = MoveVerdict.taught,
  String? why,
  List<CourseMove> alternatives = const [],
  Threat? threat,
}) {
  final (after, san) = before.makeSan(before.normalizeMove(Move.parse(uci)!));
  return CourseMove(
    san: san,
    uci: uci,
    fenBefore: before.fen,
    fenAfter: after.fen,
    keyBefore: positionKey(before),
    keyAfter: positionKey(after),
    mover: before.turn,
    ply: ply,
    verdict: verdict,
    why: why == null || why.isEmpty ? null : why,
    alternatives: alternatives,
    threat: threat,
  );
}

String _factText(Strings strings, MoveFact fact) => switch (fact) {
  TakesBackOn() => strings.factTakesBack,
  TakesOn(:final piece, :final square) => strings.factTakes(piece.name, square.name),
  GivesCheck() => strings.factCheck,
  CastlesKing() => strings.factCastles,
  PinsOn(:final piece, :final square, :final behind) => strings.factPins(
    piece.name,
    square.name,
    behind.name,
  ),
  AttacksOn(:final piece, :final square) => strings.factAttacks(piece.name, square.name),
  Protects(:final piece, :final square) => strings.factProtects(piece.name, square.name),
  Saves(:final piece) => strings.factSaves(piece.name),
  Develops(:final piece) => strings.factDevelops(piece.name),
  LetsOut(:final piece, :final square) => strings.factLetsOut(piece.name, square.name),
  GuardsCentre(:final squares) => strings.factCentre(squares.first.name),
};

/// Every reply along [chapter] that has an answer to learn or a line of its own, in the order of the line.
List<ReplyLine> repliesAlong(ReplyBook book, Course course, Chapter chapter) => [
  for (final (move, replies) in book.along(chapter))
    for (final reply in replies)
      // Beside an answer the learner added, the book may know the move of the line itself.
      if (!(reply.uci == move.uci && !reply.isTaught)) ReplyLine(course, chapter, move, reply),
];

/// The answers to learn next: beside the lines the learner knows, what people play most comes first.
List<ReplyLine> nextReplies(
  ReplyBook book,
  Iterable<Course> courses,
  Set<String> learned,
  Set<String> known,
  int count,
) {
  final found = <String, ReplyLine>{};
  for (final course in courses) {
    for (final chapter in course.chapters.where((c) => learned.contains(c.id))) {
      for (final line in repliesAlong(book, course, chapter)) {
        if (line.reply.isTaught || known.contains(line.id)) continue;
        found.putIfAbsent(line.id, () => line);
      }
    }
  }
  final sorted = found.values.toList()
    ..sort((a, b) => (b.reply.share ?? 0).compareTo(a.reply.share ?? 0));
  return sorted.take(count).toList();
}

/// The courses with the replies in [known] beside their lines. Those that the book has lost are left out.
List<Course> withLearnedReplies(
  List<Course> courses,
  ReplyBook book,
  Set<String> known,
  Strings strings,
) {
  final wanted = {...known};
  final taught = TaughtMoves(courses);
  return [
    for (final course in courses)
      if ([
            for (final chapter in course.chapters)
              for (final (move, replies) in book.along(chapter))
                for (final reply in replies)
                  if (!reply.isTaught && wanted.remove(reply.id))
                    ReplyLine(course, chapter, move, reply).chapter(strings, taught),
          ]
          case final replies when replies.isNotEmpty)
        course.withReplies(replies)
      else
        course,
  ];
}

/// The first move of the opponent in [game] that left a line the learner knows, if there is an answer to
/// learn.
ReplyLine? replyMet(
  ChessGame game,
  Side side,
  ReplyBook book,
  Iterable<Course> courses, {
  required Set<String> learned,
  required Set<String> known,
}) {
  for (final (i, uci) in game.moves.indexed) {
    final position = game.positions[i];
    if (position.turn == side) continue;
    final key = positionKey(position);
    final played = standardUci(position, Move.parse(uci)!);
    final reply = book.at(side, key).where((r) => r.uci == played).firstOrNull;
    if (reply == null || reply.isTaught || known.contains(reply.id)) continue;
    for (final course in courses.where((c) => c.side == side)) {
      for (final chapter in course.chapters.where((c) => learned.contains(c.id))) {
        for (final move in chapter.moves) {
          if (move.keyBefore == key) return ReplyLine(course, chapter, move, reply);
        }
      }
    }
  }
  return null;
}
