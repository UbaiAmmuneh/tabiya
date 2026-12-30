import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../analyse/analysis_screen.dart';
import '../data/database.dart';
import '../data/providers.dart';
import '../engine/effort_keeper.dart';
import '../engine/why_slow.dart';
import '../openings/lesson_screen.dart';
import '../openings/replies_screen.dart';
import '../openings/reply_line.dart';
import '../ui/board.dart';
import '../ui/board_layout.dart';
import '../ui/line_button.dart';
import '../ui/passage.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import 'chances_graph.dart';
import 'game_reviewer.dart';
import 'games_screen.dart';
import 'mistakes_screen.dart';
import 'reason_text.dart';

/// A finished game, move by move, with what the engine thinks of it.
class ReviewScreen extends ConsumerStatefulWidget {
  const ReviewScreen({super.key, required this.saved});

  final SavedGame saved;

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  late final GameReviewer _reviewer;
  late final AppLifecycleListener _lifecycle;
  late final ChessboardController _board;
  final _panel = ScrollController();
  late final EffortKeeper _keeper;
  bool _wasDone = false;

  /// The review waits while the app is away, and while the analysis board is on top.
  bool _isAway = false;
  bool _isCovered = false;

  /// The number of moves behind the position on the board.
  late int _at;

  ChessGame get _game => _reviewer.game;

  @override
  void initState() {
    super.initState();
    _reviewer = GameReviewer(
      saved: widget.saved,
      store: ref.read(databaseProvider),
      hub: ref.read(engineHubProvider),
      now: ref.read(clockProvider),
      content: ref.read(contentProvider).value,
    )..addListener(_changed);
    _at = _game.length;
    _board = ChessboardController(game: _boardData());
    _lifecycle = AppLifecycleListener(
      onPause: () {
        _isAway = true;
        _waitOrGoOn();
      },
      onResume: () {
        _isAway = false;
        _waitOrGoOn();
      },
    );
    _keeper = ref.read(effortKeeperProvider)..addListener(_changed);
    _reviewer.run();
  }

  void _changed() {
    // Once it is done, the first thing to see is the moment that mattered most.
    if (_reviewer.review case final review? when !_wasDone) {
      _wasDone = true;
      final first = _moments(review).firstOrNull;
      if (first != null) _at = first.index + 1;
      _board.updatePosition(_boardData());
    }
    setState(() {});
  }

  void _go(int to) {
    if (to < 0 || to > _game.length) return;
    setState(() => _at = to);
    _board.updatePosition(_boardData());
    if (_panel.hasClients) _panel.jumpTo(0);
  }

  void _waitOrGoOn() => _isAway || _isCovered ? _reviewer.pause() : _reviewer.run();

  /// Leads to a board on which other moves can be tried. The review waits meanwhile.
  Future<void> _analyse() async {
    final side = widget.saved.learner ?? Side.white;
    _isCovered = true;
    _waitOrGoOn();
    await openAnalysis(
      context,
      moves: _game.moves,
      startFen: widget.saved.startFen,
      at: _at,
      title: gameTitle(context.strings, widget.saved),
      side: side,
    );
    _isCovered = false;
    if (mounted) _waitOrGoOn();
  }

  GameData _boardData() =>
      boardData(_game.positions[_at], lastMove: _at == 0 ? null : readMove(_game.moves[_at - 1]));

  /// The learner's big mistakes, or everybody's when two people played.
  List<ReviewedMove> _moments(GameReview review) => widget.saved.learner == null
      ? ([...review.keyMoments(Side.white, count: 3), ...review.keyMoments(Side.black, count: 3)]
          ..sort((a, b) => a.index.compareTo(b.index)))
      : review.keyMoments(widget.saved.learner!);

  @override
  void dispose() {
    _keeper.removeListener(_changed);
    _lifecycle.dispose();
    _reviewer
      ..removeListener(_changed)
      ..dispose();
    _board.dispose();
    _panel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final review = _reviewer.review;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: strings.close,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(strings.gameReview),
        actions: [
          IconButton(
            icon: const Icon(Icons.manage_search),
            tooltip: strings.analyseThis,
            onPressed: _analyse,
          ),
        ],
      ),
      body: SafeArea(
        child: BoardLayout(
          scroll: _panel,
          top: SizedBox(
            height: ChancesGraph.height,
            child: review == null
                ? _progress(context)
                : ChancesGraph(
                    chances: review.whiteChances,
                    at: _at,
                    moments: {for (final move in _moments(review)) move.index + 1},
                    onChanged: _go,
                  ),
          ),
          board: BoardView(
            controller: _board,
            orientation: widget.saved.learner ?? Side.white,
            shapes: _shapes(context, review),
          ),
          words: review == null ? _waiting(context) : _findings(context, review),
          actions: _reviewer.hasStopped
              ? LineButton(label: strings.askAgain, onPressed: _reviewer.run)
              : Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left),
                      tooltip: strings.back,
                      onPressed: _at == 0 ? null : () => _go(_at - 1),
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      tooltip: strings.forward,
                      onPressed: _at == _game.length ? null : () => _go(_at + 1),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Set<Shape> _shapes(BuildContext context, GameReview? review) {
    final move = review == null || _at == 0 ? null : review.moves[_at - 1];
    if (move == null || !move.isError) return const {};
    final reply = _reviewer.replyAfter(_at);
    return {
      if (move.reason?.isMissed != true && reply != null) moveArrow(reply, context.colors.wrong),
    };
  }

  Widget _progress(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Center(
      child: LinearProgressIndicator(
        value: _reviewer.done / _reviewer.total,
        minHeight: 8,
        borderRadius: BorderRadius.circular(4),
        color: context.colors.ink,
        backgroundColor: context.colors.panel,
        semanticsLabel: context.strings.reviewing,
      ),
    ),
  );

  Widget _waiting(BuildContext context) {
    final strings = context.strings;
    return _reviewer.hasStopped
        ? Passage(title: strings.reviewStopped, body: strings.reviewStoppedExplained)
        : Passage(
            title: strings.reviewing,
            body: [
              strings.reviewProgress(_reviewer.done, _reviewer.total),
              if (_keeper.effort == Effort.waiting)
                strings.reviewWaitsForPhone
              else if (whySlow(_keeper) case final why?)
                strings.reviewSlow(why),
            ].join('\n\n'),
          );
  }

  Widget _findings(BuildContext context, GameReview review) {
    final strings = context.strings;
    final moments = _moments(review);
    final left = _leftOpening();
    final met = _replyMet();
    // What came first is what the game turned on.
    final isMetFirst = met != null && (left == null || met.instead.ply < left.ply);
    final line = left == null || isMetFirst ? null : _lineWith(left);
    Widget gap(double height) => SizedBox(height: height);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_at == 0)
          Passage(title: strings.startOfGame, body: '')
        else
          _MoveVerdict(move: review.moves[_at - 1]),
        gap(20),
        for (final side in Side.values)
          if (review.accuracy[side] case final accuracy?)
            Text(strings.accuracy(side.name, accuracy.round()), style: context.text.bodyLarge),
        gap(20),
        Text(strings.keyMoments, style: context.text.titleMedium),
        if (moments.isEmpty) Text(strings.noKeyMoments, style: context.text.bodyLarge),
        for (final move in moments)
          InkWell(
            onTap: () => _go(move.index + 1),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                children: [
                  Icon(_iconOf(move.label), color: _colorOf(context, move.label), size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(context.moves(move.numbered), style: context.text.labelLarge),
                  ),
                  Text(strings.moveLabel(move.label.name), style: context.text.bodyMedium),
                ],
              ),
            ),
          ),
        if (left != null && line != null) ...[
          gap(20),
          Text(
            line.$1.isOwn
                ? strings.leftOwnLine(_game.names[left.ply], left.expected.san)
                : strings.leftOpening(line.$1.title, _game.names[left.ply], left.expected.san),
            style: context.text.bodyLarge,
          ),
          gap(8),
          QuietButton(label: strings.practiseLine, onPressed: () => _practise(line.$1, line.$2)),
        ],
        if (isMetFirst) ...[
          gap(20),
          Text(
            strings.replyMet(met.parent.side.opposite.name, met.numbered),
            style: context.text.bodyLarge,
          ),
          gap(8),
          QuietButton(
            label: strings.learnReply,
            onPressed: () => learnReplies(context, ref, [met]),
          ),
        ],
        if (_reviewer.kept > 0) ...[
          gap(20),
          Text(strings.mistakesKept(_reviewer.kept), style: context.text.bodyLarge),
          gap(8),
          QuietButton(
            label: strings.solveMistakes,
            onPressed: () =>
                Navigator.of(context)
                    .push(MaterialPageRoute<void>(builder: (_) => const MistakesScreen())),
          ),
        ],
      ],
    );
  }

  /// Where the opponent left a line the learner knows, with a move there is an answer to.
  ReplyLine? _replyMet() {
    final side = widget.saved.learner;
    final book = ref.watch(replyBookProvider).value;
    if (side == null || book == null || widget.saved.startFen != null) return null;
    return replyMet(
      _game,
      side,
      book,
      ref.watch(coursesProvider).value ?? const [],
      learned: {...?ref.watch(learnedProvider).value?.keys},
      known: {...?ref.watch(learnedRepliesProvider).value?.keys},
    );
  }

  LeftOpening? _leftOpening() {
    final side = widget.saved.learner;
    if (side == null || widget.saved.startFen != null) return null;
    final cards = ref.watch(cardsProvider).value ?? const {};
    return leftOpening(
      _game,
      side,
      ref.watch(taughtProvider),
      knows: cards.containsKey,
      givenMoves: widget.saved.givenMoves,
    );
  }

  /// The line to practise. Several lines share their first moves, so one the learner has finished
  /// comes first: the others hold moves they never saw.
  (Course, Chapter) _lineWith(LeftOpening left) {
    final learned = ref.watch(learnedProvider).value ?? const {};
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    bool teaches(Chapter chapter) =>
        chapter.learnerMoves.any((move) => move.card == left.expected.card);
    for (final course in courses) {
      for (final chapter in course.lines) {
        final isKnown = chapter.from > 0 || learned.containsKey(chapter.id);
        if (isKnown && teaches(chapter)) return (course, chapter);
      }
    }
    return (left.course, left.course.lines.firstWhere(teaches));
  }

  /// Replays a line from memory.
  void _practise(Course course, Chapter chapter) {
    Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) => LessonScreen(
          course: course,
          chapter: chapter,
          review: ReviewRun(chapter, [for (final move in chapter.learnerMoves) move.card]),
        ),
      ),
    );
  }
}

IconData _iconOf(MoveLabel label) => switch (label) {
  MoveLabel.book => Icons.menu_book_outlined,
  MoveLabel.best => Icons.star_outline,
  MoveLabel.good => Icons.check,
  MoveLabel.inaccuracy => Icons.trending_down,
  MoveLabel.mistake => Icons.warning_amber_rounded,
  MoveLabel.blunder => Icons.close,
};

Color _colorOf(BuildContext context, MoveLabel label) => switch (label) {
  MoveLabel.book => context.colors.inkSoft,
  MoveLabel.best || MoveLabel.good => context.colors.right,
  MoveLabel.inaccuracy => context.colors.note,
  MoveLabel.mistake || MoveLabel.blunder => context.colors.wrong,
};

class _MoveVerdict extends StatelessWidget {
  const _MoveVerdict({required this.move});

  final ReviewedMove move;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final reason = move.reason;
    final better = move.isError && move.bestName != null ? strings.betterWas(move.bestName!) : null;
    return Passage(
      icon: _iconOf(move.label),
      color: _colorOf(context, move.label),
      title: strings.courseAndLine(move.numbered, strings.moveLabel(move.label.name)),
      body: !move.isError
          ? ''
          : [
              if (move.draw case final draw?) drawText(strings, draw),
              if (reason != null && !reason.isMissed)
                gainText(strings, reason.gain, by: move.side.opposite),
              if (reason == null && move.reply != null) strings.strongAnswer(move.reply!),
              ?better,
              if (reason != null && reason.isMissed) gainText(strings, reason.gain),
            ].join(' '),
    );
  }
}
