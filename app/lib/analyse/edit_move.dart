import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/choices.dart';
import '../ui/line_button.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import 'analysis_controller.dart';

/// Lets the learner comment on a move, or change its place in the tree.
Future<void> editMove(BuildContext context, AnalysisController analysis, MoveNode node) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: context.colors.paper,
      builder: (_) => _EditMove(analysis: analysis, node: node),
    );

class _EditMove extends StatefulWidget {
  const _EditMove({required this.analysis, required this.node});

  final AnalysisController analysis;
  final MoveNode node;

  @override
  State<_EditMove> createState() => _EditMoveState();
}

class _EditMoveState extends State<_EditMove> {
  late final _comment = TextEditingController(text: widget.node.comment);
  late MoveSign? _sign = widget.node.sign;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _close(void Function() change) {
    Navigator.of(context).pop();
    change();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final (analysis, node) = (widget.analysis, widget.node);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.editMove(node.numbered), style: context.text.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _comment,
            minLines: 1,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            style: context.text.bodyLarge,
            decoration: InputDecoration(
              labelText: strings.comment,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          Choices<MoveSign?>(
            title: strings.moveSign,
            options: {null: strings.noSign, for (final sign in MoveSign.values) sign: sign.text},
            value: _sign,
            onChanged: (sign) => setState(() => _sign = sign),
          ),
          const SizedBox(height: 20),
          LineButton(
            label: strings.save,
            onPressed: () =>
                _close(() => analysis.describe(node, comment: _comment.text.trim(), sign: _sign)),
          ),
          if (!node.isMain) ...[
            const SizedBox(height: 8),
            QuietButton(
              label: strings.makeMainLine,
              onPressed: () => _close(() => analysis.promote(node)),
            ),
          ],
          const SizedBox(height: 8),
          QuietButton(
            label: strings.deleteFromHere,
            onPressed: () => _close(() => analysis.remove(node)),
          ),
        ],
      ),
    );
  }
}
