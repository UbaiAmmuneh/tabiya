import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../analyse/analysis_screen.dart';
import '../data/content_database.dart';
import '../data/providers.dart';
import '../play/game_setup.dart';
import '../play/setup_form.dart';
import '../ui/board.dart';
import '../ui/board_layout.dart';
import '../ui/line_button.dart';
import '../ui/page_list.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import 'course_screen.dart';

/// `1. e4 e5 2. Nf3` for a list of UCI moves.
String movesText(List<String> moves) {
  final words = <String>[];
  for (final (i, (_, san)) in _replay(moves).indexed) {
    words.add(i.isEven ? '${i ~/ 2 + 1}. $san' : san);
  }
  return words.join(' ');
}

/// The position after each move, with the move's name.
Iterable<(Position, String)> _replay(List<String> moves) sync* {
  Position position = Chess.initial;
  for (final uci in moves) {
    final (after, san) = position.makeSan(position.normalizeMove(Move.parse(uci)!));
    position = after;
    yield (after, san);
  }
}

/// One named opening: its moves on the board, and what people play next.
class NamedOpeningScreen extends ConsumerStatefulWidget {
  const NamedOpeningScreen({super.key, required this.opening});

  final NamedOpening opening;

  @override
  ConsumerState<NamedOpeningScreen> createState() => _NamedOpeningScreenState();
}

class _NamedOpeningScreenState extends ConsumerState<NamedOpeningScreen> {
  late final _line = _replay(widget.opening.moves).toList();
  late int _at = _line.length;
  late final _board = ChessboardController(game: _game());

  Position get _position => _at == 0 ? Chess.initial : _line[_at - 1].$1;

  GameData _game() =>
      boardData(_position, lastMove: _at == 0 ? null : Move.parse(widget.opening.moves[_at - 1]));

  void _go(int to) {
    setState(() => _at = to);
    _board.updatePosition(_game());
  }

  /// Leads to a game that begins with the position on the board.
  void _play() {
    final last = ref.read(settingsProvider).value?.play ?? const GameSetup();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => NewGameScreen(
          title: widget.opening.name,
          setup: GameSetup(
            level: last.level,
            side: last.side,
            withCoach: last.withCoach,
            clock: last.clock,
            startMoves: widget.opening.moves.take(_at).toList(),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _board.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final key = positionKey(_position);
    final moves = ref.watch(contentProvider).value?.stats(key) ?? const <MoveStats>[];
    final all = moves.fold(0, (n, m) => n + m.total);
    final courses = ref.watch(bundledCoursesProvider).value ?? const <Course>[];
    // The first course that comes by this position, a sound line before a gambit.
    Course? found;
    var risk = 3;
    for (final each in courses) {
      for (final line in each.chapters) {
        if (line.risk >= risk || !line.moves.any((m) => m.keyAfter == key && m.ply > 2)) continue;
        (found, risk) = (each, line.risk);
      }
    }
    final course = found;

    final board = BoardView(controller: _board, orientation: Side.white);
    final details = PageList(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              tooltip: strings.back,
              onPressed: _at == 0 ? null : () => _go(_at - 1),
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              tooltip: strings.forward,
              onPressed: _at == _line.length ? null : () => _go(_at + 1),
            ),
            const SizedBox(width: 8),
            Text(widget.opening.eco, style: context.text.labelLarge),
          ],
        ),
        if (course != null) ...[
          const SizedBox(height: 12),
          LineButton(
            line: LineStyle.of(course.id),
            label: strings.taughtIn(course.title),
            onPressed: () =>
                Navigator.of(context)
                    .push(MaterialPageRoute<void>(builder: (_) => CourseScreen(course: course))),
          ),
        ],
        // Some openings are named after the mate they end in.
        if (!_position.isGameOver) ...[
          const SizedBox(height: 12),
          QuietButton(label: strings.playFromHere, onPressed: _play),
        ],
        const SizedBox(height: 8),
        QuietButton(
          label: strings.analyseThis,
          onPressed: () => openAnalysis(context, moves: widget.opening.moves, at: _at),
        ),
        const SizedBox(height: 16),
        Text(strings.whatPeoplePlay, style: context.text.titleMedium),
        const SizedBox(height: 8),
        if (moves.isEmpty)
          Text(strings.noStatistics, style: context.text.bodyLarge)
        else
          for (final move in moves.take(6))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  SizedBox(
                    width: 64,
                    child: Text(context.moves(_san(move.uci)), style: context.text.labelLarge),
                  ),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: move.total / all,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                      color: context.colors.ink,
                      backgroundColor: context.colors.panel,
                    ),
                  ),
                  SizedBox(
                    width: 56,
                    child: Text(
                      strings.shareOfGames((100 * move.total / all).round()),
                      textAlign: TextAlign.end,
                      style: context.text.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
      ],
    );

    return Scaffold(
      appBar: AppBar(title: Text(widget.opening.name, maxLines: 2)),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            final track = Track(
              line: const LineStyle('', Color(0xFF52667A)),
              position: _at,
              stops: [for (final (_, san) in _line) Stop(label: san, isStation: true)],
            );
            return orientation == Orientation.landscape
                ? Row(
                    children: [
                      BoardSquare(child: board),
                      Expanded(
                        child: Column(
                          children: [
                            track,
                            Expanded(child: details),
                          ],
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      track,
                      const SizedBox(height: 6),
                      BoardSquare(child: board),
                      Expanded(child: details),
                    ],
                  );
          },
        ),
      ),
    );
  }

  String _san(String uci) => _position.makeSan(_position.normalizeMove(Move.parse(uci)!)).$2;
}
