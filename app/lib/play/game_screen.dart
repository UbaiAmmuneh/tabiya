import 'dart:async';

import 'dart:math';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../engine/device.dart';
import '../l10n/app_localizations.dart';
import '../ui/board.dart';
import '../ui/board_layout.dart';
import '../ui/line_button.dart';
import '../ui/passage.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import '../ui/type_move.dart';
import 'game_controller.dart';
import 'game_setup.dart';
import 'game_store.dart';
import 'reason_text.dart';
import 'review_screen.dart';

/// Starts a new game and shows it.
Future<void> openNewGame(
  BuildContext context,
  WidgetRef ref,
  GameSetup setup, {
  bool replace = false,
}) async {
  final navigator = Navigator.of(context);
  final learner = setup.level == null
      ? null
      : setup.side ?? (Random().nextBool() ? Side.white : Side.black);
  final game = await ref
      .read(databaseProvider)
      .startGame(setup, learner: learner, now: ref.read(clockProvider)());
  final route = MaterialPageRoute<void>(builder: (_) => GameScreen(saved: game));
  await (replace ? navigator.pushReplacement(route) : navigator.push(route));
}

/// Plays one line of a course against the bot chosen last, with the coach.
Future<void> playLine(BuildContext context, WidgetRef ref, Course course, Chapter chapter) {
  final last = ref.read(settingsProvider).value?.play ?? const GameSetup();
  return openNewGame(
    context,
    ref,
    GameSetup(level: last.level, side: chapter.side, courseId: course.id, chapterId: chapter.id),
  );
}

/// Who a game was played against, as a title.
String opponentName(BuildContext context, SavedGame game) =>
    game.level == null ? context.strings.twoPlayers : context.strings.levelNumber(game.level!);

/// A game being played.
class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key, required this.saved});

  final SavedGame saved;

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  late final GameController _game;
  late final AppLifecycleListener _lifecycle;
  final _panel = ScrollController();
  bool _turned = false;

  @override
  void initState() {
    super.initState();
    // The game may still ask for these after the screen is gone, when `ref` no longer works.
    final container = ProviderScope.containerOf(context, listen: false);
    final courses = container.read(coursesProvider).value ?? const <Course>[];
    _game = GameController(
      saved: widget.saved,
      store: container.read(databaseProvider),
      hub: container.read(engineHubProvider),
      now: container.read(clockProvider),
      taught: container.read(taughtProvider),
      isLearning: (course) => container.read(chosenProvider).contains(course.id),
      statistics: (key) => container.read(contentProvider).value?.stats(key) ?? const [],
      openingName: (key) => container.read(contentProvider).value?.openingName(key),
      course: courses.where((c) => c.id == widget.saved.courseId).firstOrNull,
    );
    _game.addListener(_changed);
    if (_game.clock != null) unawaited(keepScreenOn(isOn: true));
    _lifecycle = AppLifecycleListener(onPause: _game.pause, onResume: _game.resume);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _game.begin();
    });
  }

  void _changed() {
    if (_game.clock != null && _game.result != null) unawaited(keepScreenOn(isOn: false));
    if (_panel.hasClients) _panel.jumpTo(0);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    if (_game.clock != null) unawaited(keepScreenOn(isOn: false));
    _game
      ..removeListener(_changed)
      ..leave()
      ..dispose();
    _panel.dispose();
    super.dispose();
  }

  Side _orientation(bool turnsBoard) {
    final side =
        _game.learner ?? (turnsBoard && _game.result == null ? _game.position.turn : Side.white);
    return _turned ? side.opposite : side;
  }

  Future<void> _resign() async {
    final strings = context.strings;
    final sure = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        backgroundColor: context.colors.paper,
        content: Text(strings.resignQuestion, style: context.text.bodyLarge),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialog).pop(false), child: Text(strings.cancel)),
          TextButton(onPressed: () => Navigator.of(dialog).pop(true), child: Text(strings.resign)),
        ],
      ),
    );
    if (sure ?? false) _game.resign();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final turnsBoard = ref.watch(settingsProvider).value?.turnsBoard ?? true;
    final course = _game.course;
    final line = course == null ? null : LineStyle.of(course.id);
    return ListenableBuilder(
      listenable: _game,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: strings.close,
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            course == null
                ? opponentName(context, _game.saved)
                : strings.courseAndLine(course.title, opponentName(context, _game.saved)),
            maxLines: 2,
          ),
          actions: [
            TypeMoveButton(controller: _game.board, onMove: _game.play),
            PopupMenuButton<VoidCallback>(
              tooltip: strings.gameMenu,
              color: context.colors.paper,
              onSelected: (run) => run(),
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: () => setState(() => _turned = !_turned),
                  child: Text(strings.turnBoard, style: context.text.bodyLarge),
                ),
                if (_game.result == null) ...[
                  if (_game.canOfferDraw)
                    PopupMenuItem(
                      value: _game.offerDraw,
                      child: Text(
                        _game.isBotGame ? strings.offerDraw : strings.agreeDraw,
                        style: context.text.bodyLarge,
                      ),
                    ),
                  PopupMenuItem(
                    value: _resign,
                    child: Text(strings.resign, style: context.text.bodyLarge),
                  ),
                ],
              ],
            ),
          ],
        ),
        body: SafeArea(
          child: BoardLayout(
            scroll: _panel,
            top: _Top(game: _game, line: line ?? _ownLine(context)),
            board: BoardView(
              controller: _game.board,
              orientation: _orientation(turnsBoard),
              onMove: _game.play,
              shapes: _shapes(context, line?.color ?? context.colors.right),
            ),
            words: _Words(game: _game),
            actions: _Actions(game: _game, line: line),
          ),
        ),
      ),
    );
  }

  Set<Shape> _shapes(BuildContext context, Color color) {
    if (_game.note case MistakeNote(:final replyUci?, :final reason) when _game.isAtEnd) {
      return {if (reason?.isMissed != true) moveArrow(replyUci, context.colors.wrong)};
    }
    final hint = _game.hintMove;
    if (hint == null || !_game.isAtEnd) return const {};
    return switch (_game.hintStep) {
      2 => {Circle(color: color, orig: Square.parse(hint.substring(0, 2))!)},
      3 => {moveArrow(hint, color)},
      _ => const {},
    };
  }
}

/// The line of a game that rehearses no opening.
LineStyle _ownLine(BuildContext context) => LineStyle('', context.colors.inkSoft);

/// The moves so far, and the clocks if there are any.
class _Top extends StatelessWidget {
  const _Top({required this.game, required this.line});

  final GameController game;
  final LineStyle line;

  /// Below this height the clocks are all there is room for.
  static const _roomForTrack = 640.0;

  @override
  Widget build(BuildContext context) {
    final names = game.game.names;
    final whiteStarts = game.game.positions.first.turn == Side.white;
    final hasClock = game.clock != null;
    final upright = MediaQuery.orientationOf(context) == Orientation.portrait;
    final hasRoom = !hasClock || !upright || MediaQuery.sizeOf(context).height >= _roomForTrack;
    return Column(
      children: [
        if (hasRoom)
          Track(
            line: line,
            position: game.shown,
            onStop: (index) => game.go(min(index, game.game.length)),
            stops: [
              for (final (i, name) in names.indexed)
                Stop(
                  label: name,
                  isStation:
                      game.learner == null ||
                      (i.isEven == whiteStarts) == (game.learner == Side.white),
                ),
              // The move that is still to be made.
              if (game.result == null) const Stop(label: null, isStation: true),
            ],
          ),
        if (hasClock) _Clocks(game: game),
      ],
    );
  }
}

class _Clocks extends StatelessWidget {
  const _Clocks({required this.game});

  final GameController game;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
    child: ValueListenableBuilder(
      valueListenable: game.ticks,
      builder: (context, _, _) => Row(
        children: [
          for (final side in Side.values) ...[
            if (side == Side.black) const SizedBox(width: 12),
            Expanded(child: _face(context, side)),
          ],
        ],
      ),
    ),
  );

  Widget _face(BuildContext context, Side side) {
    final colors = context.colors;
    final left = game.clock!.left(side, game.now);
    final isRunning = game.clock!.running == side;
    final isLow = left < const Duration(seconds: 20);
    final time = _time(left);
    final foreground = isRunning ? colors.paper : colors.ink;
    return Semantics(
      label: context.strings.clockLeft(side.name, time),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: isRunning ? (isLow ? colors.wrong : colors.ink) : colors.panel,
          borderRadius: BorderRadius.circular(8),
        ),
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: Row(
            children: [
              Icon(
                side == Side.white ? Icons.circle_outlined : Icons.circle,
                size: 14,
                color: foreground,
              ),
              const Spacer(),
              Text(time, style: context.text.titleLarge!.copyWith(color: foreground)),
            ],
          ),
        ),
      ),
    );
  }

  /// `4:05`, and `9.3` in the last ten seconds.
  static String _time(Duration left) {
    if (left < const Duration(seconds: 10)) {
      return (left.inMilliseconds / 1000).toStringAsFixed(1);
    }
    final minutes = left.inMinutes;
    return '$minutes:${(left.inSeconds % 60).toString().padLeft(2, '0')}';
  }
}

/// The words under the board: whose turn it is, what the coach says, how the game ended.
class _Words extends StatelessWidget {
  const _Words({required this.game});

  final GameController game;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final colors = context.colors;
    if (game.result case final result?) {
      return Passage(title: _resultTitle(strings, result), body: _resultBody(context, result));
    }
    if (game.hasFailed) {
      return Passage(
        icon: Icons.warning_amber_rounded,
        color: colors.wrong,
        title: strings.engineFailed,
        body: strings.engineFailedExplained,
      );
    }
    if (!game.isAtEnd) {
      return Passage(title: strings.earlierPosition, body: strings.earlierPositionExplained);
    }
    switch (game.note) {
      case MistakeNote(:final played, :final reason, :final reply):
        final isMissed = reason?.isMissed ?? false;
        return Passage(
          icon: Icons.warning_amber_rounded,
          color: colors.wrong,
          title: isMissed ? strings.somethingBetter(played) : strings.isAMistake(played),
          // What was missed is for the learner to find, so only its existence is given away.
          body: isMissed
              ? strings.lookAgainExplained
              : reason != null
              ? gainText(strings, reason.gain, by: game.learner!.opposite)
              : reply == null
              ? strings.lookAgainExplained
              : strings.strongAnswer(reply),
        );
      case DrawNote(:final played, :final ending):
        return Passage(
          icon: Icons.warning_amber_rounded,
          color: colors.wrong,
          title: strings.isAMistake(played),
          body: drawText(strings, ending),
        );
      case LeftLineNote(:final course, :final expected):
        return Passage(
          icon: Icons.alt_route,
          color: colors.note,
          title: course.isOwn
              ? strings.ownLinePlays(expected.san)
              : strings.coursePlays(course.title, expected.san),
          body: expected.why ?? '',
        );
      case null:
        break;
    }
    final names = game.game.names;
    final position = game.position;
    if (game.isThinking) return Passage(title: strings.levelThinking(game.level!.number), body: '');
    if (game.isChecking) return Passage(title: strings.coachLooking(names.last), body: '');
    final last = names.isEmpty
        ? strings.makeFirstMove
        : position.turn == Side.white
        ? strings.blackPlayed(names.last)
        : strings.whitePlayed(names.last);
    return Passage(
      title: game.isBotGame ? strings.yourMove : strings.sideToMove(position.turn.name),
      body: [last, if (position.isCheck) strings.inCheck].join(' '),
      more: switch (game.hintStep) {
        1 => strings.hintArea(areaOf(Square.parse(game.hintMove!.substring(2, 4))!)),
        2 => strings.hintPiece,
        3 => strings.hintMove,
        _ => game.isDrawDeclined ? strings.drawDeclined(game.level!.number) : null,
      },
    );
  }

  String _resultTitle(Strings strings, GameResult result) => switch (result.winner) {
    null => strings.draw,
    final side when game.learner == null => strings.sideWon(side.name),
    final side => side == game.learner ? strings.youWon : strings.youLost,
  };

  String _resultBody(BuildContext context, GameResult result) {
    final strings = context.strings;
    final ending = switch (result.ending) {
      GameEnding.resignation when game.isBotGame => strings.youResigned,
      GameEnding.timeout when result.winner == null => strings.timeoutDraw,
      final ending => strings.endingOf(ending.name),
    };
    return switch (game.saved) {
      SavedGame(:final ratingBefore?, :final ratingAfter?) =>
        '$ending ${strings.ratingChanged(ratingBefore.round(), ratingAfter.round())}',
      _ => ending,
    };
  }
}

class _Actions extends ConsumerWidget {
  const _Actions({required this.game, required this.line});

  final GameController game;
  final LineStyle? line;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    Widget pair(Widget first, Widget second) => Row(
      children: [
        Expanded(child: first),
        const SizedBox(width: 12),
        Expanded(child: second),
      ],
    );
    if (game.result != null) {
      final saved = game.saved;
      return pair(
        QuietButton(
          label: strings.playAgain,
          onPressed: () => openNewGame(context, ref, _again(saved), replace: true),
        ),
        LineButton(
          line: line,
          label: strings.reviewGame,
          onPressed: game.game.length == saved.givenMoves
              ? null
              : () async {
                  final navigator = Navigator.of(context);
                  await game.written;
                  await navigator.pushReplacement(
                    MaterialPageRoute<void>(builder: (_) => ReviewScreen(saved: game.saved)),
                  );
                },
        ),
      );
    }
    if (game.hasFailed) return LineButton(label: strings.askAgain, onPressed: game.retry);
    if (game.note != null && game.isAtEnd) {
      return pair(
        QuietButton(label: strings.playAnyway, onPressed: game.keepMove),
        LineButton(line: line, label: strings.takeItBack, onPressed: game.takeBack),
      );
    }
    // Large text leaves no room for words on these buttons, only for their pictures.
    final small =
        MediaQuery.sizeOf(context).width < 360 || MediaQuery.textScalerOf(context).scale(10) > 13;
    Widget button(IconData icon, String label, VoidCallback? run) => small
        ? IconButton(icon: Icon(icon), tooltip: label, onPressed: run)
        : TextButton.icon(icon: Icon(icon), label: Text(label), onPressed: run);
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          tooltip: strings.back,
          onPressed: game.shown == 0 ? null : () => game.go(game.shown - 1),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          tooltip: strings.forward,
          onPressed: game.isAtEnd ? null : () => game.go(game.shown + 1),
        ),
        const Spacer(),
        if (game.saved.withCoach || !game.isBotGame)
          button(Icons.undo, strings.takeBack, game.canTakeBack ? game.takeBack : null),
        if (game.saved.withCoach)
          button(Icons.lightbulb_outline, strings.hint, game.canHint ? game.hint : null),
      ],
    );
  }

  /// The same game once more.
  static GameSetup _again(SavedGame saved) => GameSetup(
    level: saved.level,
    side: saved.learner,
    withCoach: saved.withCoach,
    clock: TimeControl.parse(saved.clock ?? ''),
    courseId: saved.courseId,
    chapterId: saved.chapterId,
    startFen: saved.startFen,
    startMoves: saved.moves.split(' ').take(saved.givenMoves).toList(),
  );
}
