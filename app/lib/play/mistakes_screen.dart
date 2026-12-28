import 'dart:convert';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../ui/board.dart';
import '../ui/board_layout.dart';
import '../ui/line_button.dart';
import '../ui/page_list.dart';
import '../ui/passage.dart';
import '../ui/theme.dart';
import '../ui/type_move.dart';
import 'game_store.dart';
import 'reason_text.dart';

/// Positions from the learner's own games in which they went wrong, one after another.
class MistakesScreen extends ConsumerStatefulWidget {
  const MistakesScreen({super.key});

  @override
  ConsumerState<MistakesScreen> createState() => _MistakesScreenState();
}

enum _Stage { asking, checking, wrong, solved }

class _MistakesScreenState extends ConsumerState<MistakesScreen> {
  /// Null until read. Fixed for the whole visit, so that solving one does not renumber the rest.
  List<Mistake>? _due;
  final _panel = ScrollController();
  int _index = 0;
  late ChessboardController _board;
  _Stage _stage = _Stage.asking;
  int _wrongTries = 0;
  bool _isShown = false;
  late DateTime _askedAt;
  String _tried = '';

  Mistake? get _mistake => _due?.elementAtOrNull(_index);
  late Position _position;
  late PositionEval _before;
  late PositionEval _after;

  @override
  void initState() {
    super.initState();
    _board = ChessboardController(game: boardData(Chess.initial));
    _read();
  }

  /// Asks the database itself: providers rest while the screen that watches them is covered, so
  /// they may not know yet about a mistake found a moment ago.
  Future<void> _read() async {
    final due = await ref.read(databaseProvider).dueMistakes(ref.read(clockProvider)());
    if (!mounted) return;
    setState(() {
      _due = due;
      _ask();
    });
  }

  @override
  void dispose() {
    _board.dispose();
    _panel.dispose();
    super.dispose();
  }

  void _ask() {
    final mistake = _mistake;
    if (mistake == null) return;
    PositionEval read(String json) => PositionEval.fromJson(jsonDecode(json) as List<dynamic>);
    _position = Chess.fromSetup(Setup.parseFen(mistake.fen));
    _before = read(mistake.before);
    _after = read(mistake.after);
    _stage = _Stage.asking;
    _wrongTries = 0;
    _isShown = false;
    _askedAt = ref.read(clockProvider)();
    _show();
  }

  void _show() => _board.updatePosition(
    boardData(
      _position,
      lastMove: readMove(_mistake!.lastMove),
      player: _stage == _Stage.checking ? null : _position.turn,
    ),
  );

  Move get _best => _position.normalizeMove(readMove(_before.line.first)!);

  String _name(Move move) => _position.makeSan(_position.normalizeMove(move)).$2;

  Future<void> _try(Move move) async {
    final mistake = _mistake!;
    if (_stage == _Stage.checking || _stage == _Stage.solved) return;
    _tried = _name(move);
    var isGood = sameMove(_position, _best, move);
    if (!isGood && !sameMove(_position, readMove(mistake.played)!, move)) {
      // Another move may be just as good, and calling it wrong would teach something false.
      setState(() => _stage = _Stage.checking);
      _show();
      final judgement = await ref.read(moveJudgeProvider)?.judge(_position, move);
      if (!mounted || _mistake != mistake) return;
      isGood = judgement?.isGood ?? false;
    }
    if (_panel.hasClients) _panel.jumpTo(0);
    if (!isGood) {
      setState(() {
        _stage = _Stage.wrong;
        _wrongTries++;
      });
      return _show();
    }
    final after = _position.play(_position.normalizeMove(move));
    _board.updatePosition(boardData(after, lastMove: move));
    setState(() => _stage = _Stage.solved);
    final now = ref.read(clockProvider)();
    await ref
        .read(databaseProvider)
        .recordMistake(
          ref.read(schedulerProvider),
          mistake,
          Answer(wrongTries: _wrongTries, usedHint: _isShown, took: now.difference(_askedAt)),
          now,
        );
  }

  void _next() => setState(() {
    _index++;
    _ask();
  });

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final due = _due;
    if (due == null) return const Scaffold();
    final mistake = _mistake;
    if (mistake == null) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.yourMistakes)),
        body: SafeArea(
          child: PageList(
            padding: const EdgeInsets.all(20),
            children: [
              Passage(title: strings.mistakesDone, body: strings.mistakesDoneExplained),
              const SizedBox(height: 24),
              LineButton(label: strings.finish, onPressed: () => Navigator.of(context).pop()),
            ],
          ),
        ),
      );
    }
    final color = context.colors.right;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: strings.close,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(strings.yourMistakes),
        actions: [TypeMoveButton(controller: _board, onMove: _try)],
      ),
      body: SafeArea(
        child: BoardLayout(
          scroll: _panel,
          top: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                strings.questionOf(_index + 1, due.length),
                style: context.text.bodyMedium,
              ),
            ),
          ),
          board: BoardView(
            controller: _board,
            orientation: _position.turn,
            onMove: _try,
            shapes: {if (_isShown && _stage != _Stage.solved) moveArrow(_before.line.first, color)},
          ),
          words: _words(context, mistake),
          actions: _stage == _Stage.solved
              ? LineButton(
                  label: _index == due.length - 1 ? strings.finish : strings.next,
                  onPressed: _next,
                )
              : Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    icon: const Icon(Icons.lightbulb_outline),
                    label: Text(strings.showAnswer),
                    onPressed: _isShown || _stage == _Stage.checking
                        ? null
                        : () => setState(() => _isShown = true),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _words(BuildContext context, Mistake mistake) {
    final strings = context.strings;
    final played = readMove(mistake.played)!;
    final reason = explain(
      before: _position,
      played: played,
      best: _before.line,
      reply: _after.line,
      bestScore: _before.score,
      replyScore: _after.score,
      justLost: switch ((mistake.lastTaken, readMove(mistake.lastMove))) {
        (final taken?, NormalMove(:final to)) => (taken, to),
        _ => null,
      },
    );
    final why = reason == null
        ? null
        : gainText(strings, reason.gain, by: reason.isMissed ? null : _position.turn.opposite);
    final end = ChessGame(startFen: mistake.fen, moves: [mistake.played]).result;
    final draw = end == null || end.winner != null ? null : drawText(strings, end.ending);
    final prompt = strings.findBetter(_name(played));
    switch (_stage) {
      case _Stage.solved:
        final best = _name(_best);
        return Passage(
          icon: Icons.check,
          color: context.colors.right,
          title: _tried == best ? strings.rightMove(best) : strings.goodToo(_tried, best),
          body: switch (reason) {
            _ when draw != null => '${strings.isAMistake(_name(played))}. $draw',
            null => '',
            Reason(isMissed: true) => why!,
            _ => '${strings.isAMistake(_name(played))}. $why',
          },
        );
      case _Stage.wrong:
        // Why the old move was wrong may be told, but not what was missed: that is the question.
        final isOld = _tried == _name(played);
        return Passage(
          icon: Icons.close,
          color: context.colors.wrong,
          title: strings.notBetter(_tried),
          body: switch (reason) {
            _ when isOld && draw != null => draw,
            Reason(isMissed: false) when isOld => why!,
            _ => strings.tryAgain,
          },
        );
      case _Stage.asking || _Stage.checking:
        return Passage(
          title: _stage == _Stage.checking ? strings.coachLooking(_tried) : strings.askFindMove,
          body: prompt,
        );
    }
  }
}
