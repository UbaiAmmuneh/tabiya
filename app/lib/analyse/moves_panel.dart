import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/theme.dart';
import 'analysis_controller.dart';
import 'edit_move.dart';

/// The moves of an analysis as a text one can tap, with every branch set in under its move.
class MovesPanel extends StatefulWidget {
  const MovesPanel({super.key, required this.analysis, this.onLearn});

  final AnalysisController analysis;

  /// Makes a line to learn out of these moves. Null when that is not possible.
  final VoidCallback? onLearn;

  @override
  State<MovesPanel> createState() => _MovesPanelState();
}

class _MovesPanelState extends State<MovesPanel> {
  final _current = GlobalKey();
  MoveNode? _shown;

  /// Branches inside branches would leave no room for the text on a phone.
  static const _deepest = 4;

  AnalysisController get _analysis => widget.analysis;

  @override
  void initState() {
    super.initState();
    _follow();
  }

  @override
  void didUpdateWidget(MovesPanel old) {
    super.didUpdateWidget(old);
    _follow();
  }

  /// Keeps the move on the board in sight.
  void _follow() {
    if (identical(_shown, _analysis.at)) return;
    _shown = _analysis.at;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final row = _current.currentContext;
      if (row != null && row.mounted) Scrollable.ensureVisible(row, alignment: 0.5);
    });
  }

  @override
  Widget build(BuildContext context) {
    final start = _analysis.tree.start;
    if (_analysis.tree.isEmpty) {
      return Text(context.strings.noMovesYet, style: context.text.bodyLarge);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (start.comment.isNotEmpty) _comment(context, start),
        // Moves run from left to right in every language.
        Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: _line(context, start.children.first, 0),
          ),
        ),
        if (widget.onLearn case final learn?)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: learn,
              icon: const Icon(Icons.bookmark_add_outlined),
              label: Text(context.strings.learnMoves),
            ),
          ),
      ],
    );
  }

  /// A line from [first] to its end, with its branches.
  List<Widget> _line(BuildContext context, MoveNode first, int depth) {
    final blocks = <Widget>[];
    var row = <Widget>[];
    void endRow() {
      if (row.isEmpty) return;
      blocks.add(Wrap(children: row));
      row = [];
    }

    for (MoveNode? node = first; node != null; node = node.next) {
      row.add(_move(context, node, isNumbered: row.isEmpty));
      if (node.comment.isNotEmpty) {
        endRow();
        blocks.add(_comment(context, node));
      }
      // The other choices at this point belong to its first move, which this line follows.
      final others = node == first ? const <MoveNode>[] : node.parent!.children.skip(1);
      if (others.isNotEmpty) {
        endRow();
        blocks.addAll([for (final other in others) _branch(context, other, depth + 1)]);
      }
      if (node == first && node.parent!.isStart) {
        final starts = node.parent!.children.skip(1);
        if (starts.isNotEmpty && identical(node.parent!.next, node)) {
          endRow();
          blocks.addAll([for (final other in starts) _branch(context, other, depth + 1)]);
        }
      }
    }
    endRow();
    return blocks;
  }

  Widget _branch(BuildContext context, MoveNode first, int depth) => Container(
    margin: const EdgeInsetsDirectional.only(start: 4, bottom: 4),
    padding: EdgeInsetsDirectional.only(start: depth > _deepest ? 0 : 10),
    decoration: BoxDecoration(
      border: BorderDirectional(start: BorderSide(color: context.colors.rule, width: 3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: _line(context, first, depth),
    ),
  );

  Widget _move(BuildContext context, MoveNode node, {required bool isNumbered}) {
    final isHere = identical(node, _analysis.at);
    final isFirstOfPair = !node.numbered.contains('...');
    final name = isNumbered || isFirstOfPair ? node.numbered : node.san;
    final move = Semantics(
      button: true,
      selected: isHere,
      child: InkWell(
        key: isHere ? _current : null,
        borderRadius: BorderRadius.circular(8),
        onTap: () => _analysis.go(node),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
              decoration: BoxDecoration(
                color: isHere ? context.colors.ink : null,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '$name${node.sign?.text ?? ''}',
                style: (node.isMain ? context.text.labelLarge : context.text.bodyLarge)!.copyWith(
                  height: 1.2,
                  color: isHere ? context.colors.paper : context.colors.ink,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (!isHere) return move;
    // What can be done with this move stays next to it, however far the panel is scrolled.
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        move,
        IconButton(
          icon: const Icon(Icons.edit_outlined, size: 20),
          tooltip: context.strings.editMove(node.numbered),
          onPressed: () => editMove(context, _analysis, node),
        ),
      ],
    );
  }

  Widget _comment(BuildContext context, MoveNode node) => Padding(
    padding: const EdgeInsets.fromLTRB(7, 0, 7, 8),
    child: Text(
      node.comment,
      textDirection: Directionality.of(context),
      style: context.text.bodyMedium,
    ),
  );
}
