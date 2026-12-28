import 'package:dartchess/dartchess.dart' show Position, Side;
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/choices.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import 'evaluation.dart';

import 'analysis_controller.dart';
import 'engine_watch.dart';

/// `3. Bc4 Bc5 4. c3` for the moves an engine expects from [position].
String lineText(Position position, List<String> moves, {int most = 8}) {
  final words = <String>[];
  var at = position;
  for (final uci in moves.take(most)) {
    final move = readMove(uci);
    if (move == null || !at.isLegal(at.normalizeMove(move))) break;
    final (after, san) = at.makeSan(at.normalizeMove(move));
    if (at.turn == Side.white) {
      words.add('${at.fullmoves}. $san');
    } else {
      words.add(words.isEmpty ? '${at.fullmoves}... $san' : san);
    }
    at = after;
  }
  return words.join(' ');
}

/// One line of the engine with its evaluation. A tap plays its first move.
class EngineLineRow extends StatelessWidget {
  const EngineLineRow({
    super.key,
    required this.line,
    required this.position,
    required this.onPlay,
    this.most = 8,
  });

  final EngineLine line;
  final Position position;
  final void Function(String uci) onPlay;

  /// How many half-moves to show.
  final int most;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final evaluation = Evaluation(line.score, position);
    return InkWell(
      onTap: () => onPlay(line.moves.first),
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 52),
              child: Text(
                evaluation.short(strings),
                semanticsLabel: evaluation.long(strings),
                textDirection: TextDirection.ltr,
                style: context.text.labelLarge,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                lineText(position, line.moves, most: most),
                textDirection: TextDirection.ltr,
                style: context.text.bodyLarge!.copyWith(height: 1.25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What the engine thinks, and how hard it should think.
class EnginePanel extends StatelessWidget {
  const EnginePanel({
    super.key,
    required this.analysis,
    required this.engine,
    required this.slow,
    required this.onTurn,
  });

  final AnalysisController analysis;
  final EngineWatch engine;

  /// Why the phone is slow, from `whySlow`, or null when it is not.
  final String? slow;
  final ValueChanged<bool> onTurn;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final position = analysis.at.position;
    final opinion = engine.isOn ? engine.opinion : null;
    final isOver = position.isGameOver;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(strings.panelEngine, style: context.text.titleMedium),
          subtitle: Text(_status(context, opinion), style: context.text.bodyMedium),
          value: engine.isOn,
          onChanged: onTurn,
        ),
        if (engine.isOn && !isOver) ...[
          if (opinion != null) ...[
            Text(
              Evaluation(opinion.lines.first.score, position).long(strings),
              style: context.text.titleLarge,
            ),
            if (Evaluation(opinion.lines.first.score, position).isExact)
              Text(strings.evalExact, style: context.text.bodyLarge),
            const SizedBox(height: 4),
            for (final line in opinion.lines)
              EngineLineRow(
                line: line,
                position: position,
                onPlay: (uci) => analysis.play(readMove(uci)!),
              ),
          ],
          if (slow case final why?) ...[
            const SizedBox(height: 4),
            Text(strings.engineSlow(why), style: context.text.bodyMedium),
          ],
          if (engine.isBroken)
            QuietButton(label: strings.askAgain, onPressed: engine.retry)
          else if (engine.canGoDeeper)
            QuietButton(label: strings.goDeeper, onPressed: engine.deeper),
          Choices<int>(
            title: strings.linesShown,
            options: const {1: '1', 2: '2', 3: '3', 5: '5'},
            value: engine.lines,
            onChanged: engine.showLines,
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(strings.showThreat, style: context.text.bodyLarge),
            value: engine.showsThreat,
            onChanged: (on) => engine.showThreat(on: on),
          ),
        ],
      ],
    );
  }

  String _status(BuildContext context, Opinion? opinion) {
    final strings = context.strings;
    final position = analysis.at.position;
    if (position.isCheckmate) return strings.gameOverMate(position.turn.opposite.name);
    if (position.isGameOver) return strings.gameOverDraw;
    if (!engine.isOn) return strings.engineOff;
    if (engine.isBroken) return strings.engineStuck;
    if (opinion == null) return strings.engineStarts;
    final depth = opinion.lines.first.depth;
    return engine.isThinking ? strings.engineThinks(depth) : strings.engineLooked(depth);
  }
}
