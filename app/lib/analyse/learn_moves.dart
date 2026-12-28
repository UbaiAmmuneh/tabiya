import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../openings/own_lines_store.dart';
import '../ui/choices.dart';
import '../ui/line_button.dart';
import '../ui/theme.dart';

/// Lets the learner turn moves of [tree] into lines that are learned and reviewed like taught ones.
Future<void> learnMoves(
  BuildContext context, {
  required MoveTree tree,
  required MoveNode at,
  required Side side,
  required String? Function(MoveNode node) openingOf,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: context.colors.paper,
  builder: (_) => _LearnMoves(tree: tree, at: at, side: side, openingOf: openingOf),
);

class _LearnMoves extends ConsumerStatefulWidget {
  const _LearnMoves({
    required this.tree,
    required this.at,
    required this.side,
    required this.openingOf,
  });

  final MoveTree tree;
  final MoveNode at;
  final Side side;

  /// The name of the opening a move belongs to.
  final String? Function(MoveNode node) openingOf;

  @override
  ConsumerState<_LearnMoves> createState() => _LearnMovesState();
}

class _LearnMovesState extends ConsumerState<_LearnMoves> {
  late final _name = TextEditingController(text: widget.openingOf(widget.at) ?? '');
  late Side _side = widget.side;

  /// Everything there is, or only the moves up to the one on the board.
  late bool _all = widget.at.isStart;
  bool _isAdding = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  List<List<MoveNode>> get _lines => _all
      ? linesToLearn(widget.tree, _side)
      : [lineTo(widget.at, _side)].where((line) => line.isNotEmpty).toList();

  Future<void> _add(List<List<MoveNode>> lines) async {
    // A second tap would close the page under this one.
    if (_isAdding) return;
    _isAdding = true;
    final (navigator, messenger) = (Navigator.of(context), ScaffoldMessenger.of(context));
    final strings = context.strings;
    final typed = _name.text.trim();
    final titles = lines.length == 1
        ? [typed.isEmpty ? strings.yourLine : typed]
        : _titles(strings, lines);
    final int added;
    try {
      added = await ref.read(databaseProvider).addOwnLines(_side, [
        for (final (i, line) in lines.indexed) (title: titles[i], moves: line),
      ], ref.read(clockProvider)());
    } catch (_) {
      _isAdding = false;
      rethrow;
    }
    navigator.pop();
    messenger.showSnackBar(SnackBar(content: Text(strings.linesAdded(added))));
  }

  /// Each line is called after its opening. Where two have the same one, the later is called after the
  /// move with which it leaves the lines before it, too.
  List<String> _titles(Strings strings, List<List<MoveNode>> lines) {
    final (titles, seen) = (<String>[], <MoveNode>{});
    for (final line in lines) {
      final opening = widget.openingOf(line.last) ?? strings.yourLine;
      final leaves = line.firstWhere((node) => !seen.contains(node));
      titles.add(titles.contains(opening) ? strings.lineAfter(opening, leaves.numbered) : opening);
      seen.addAll(line);
    }
    return titles;
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final lines = _lines;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.learnMoves, style: context.text.titleLarge),
          Choices<Side>(
            title: strings.youPlay,
            options: {Side.white: strings.playWhite, Side.black: strings.playBlack},
            value: _side,
            onChanged: (side) => setState(() => _side = side),
          ),
          if (!widget.at.isStart)
            Choices<bool>(
              title: strings.whichLines,
              options: {
                false: strings.upToHere,
                true: strings.allBranches(linesToLearn(widget.tree, _side).length),
              },
              value: _all,
              onChanged: (all) => setState(() => _all = all),
            ),
          if (_all && hasTwoAnswers(widget.tree, _side)) ...[
            const SizedBox(height: 4),
            Text(strings.firstMoveCounts, style: context.text.bodyMedium),
          ],
          // Several lines are called after their openings.
          if (lines.length == 1) ...[
            const SizedBox(height: 20),
            TextField(
              controller: _name,
              textCapitalization: TextCapitalization.sentences,
              style: context.text.bodyLarge,
              decoration: InputDecoration(
                labelText: strings.nameOfLine,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
          const SizedBox(height: 20),
          if (lines.isEmpty)
            Text(strings.nothingToLearn(_side.name), style: context.text.bodyLarge)
          else
            LineButton(label: strings.addToMyLines, onPressed: () => _add(lines)),
        ],
      ),
    );
  }
}
