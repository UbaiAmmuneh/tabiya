import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'line_button.dart';
import 'look.dart';
import 'theme.dart';

/// Lets the learner type what others do with a finger on the board. It is there with a screen reader,
/// and for everyone who asks for it in the settings.
class TypeMoveButton extends ConsumerWidget {
  const TypeMoveButton({super.key, required this.controller, required this.onMove, this.onSquare});

  final ChessboardController controller;
  final void Function(Move move)? onMove;

  /// When set, a square is asked for and not a move.
  final void Function(Square square)? onSquare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isWanted = ref.watch(lookProvider.select((look) => look.typesMoves));
    if (!isWanted && !MediaQuery.accessibleNavigationOf(context)) return const SizedBox.shrink();
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final isOpen = onSquare != null || (onMove != null && controller.interactive);
        return IconButton(
          icon: const Icon(Icons.keyboard_outlined),
          tooltip: onSquare == null ? context.strings.typeMove : context.strings.typeSquare,
          onPressed: !isOpen ? null : () => _ask(context),
        );
      },
    );
  }

  /// The sheet covers the board, so the keyboard cannot push it out of shape.
  Future<void> _ask(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: context.colors.paper,
    builder: (_) => _TypeMove(
      isSquare: onSquare != null,
      take: (text, words) {
        if (onSquare case final choose?) {
          final square = Square.parse(text.trim().toLowerCase());
          if (square != null) choose(square);
          return square != null;
        }
        final position = Position.setupPosition(Rule.chess, Setup.parseFen(controller.fen));
        final move = readTypedMove(position, text, words: words);
        if (move != null) onMove!(move);
        return move != null;
      },
    ),
  );
}

class _TypeMove extends StatefulWidget {
  const _TypeMove({required this.isSquare, required this.take});

  final bool isSquare;

  /// Plays what was typed, or says that it cannot be played.
  final bool Function(String text, Map<String, Role> words) take;

  @override
  State<_TypeMove> createState() => _TypeMoveState();
}

class _TypeMoveState extends State<_TypeMove> {
  final _text = TextEditingController();
  bool _isWrong = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _play() {
    final strings = context.strings;
    final navigator = Navigator.of(context);
    final taken = widget.take(_text.text, {
      for (final role in Role.values) strings.pieceWord(role.name): role,
    });
    taken ? navigator.pop() : setState(() => _isWrong = true);
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.isSquare ? strings.typeSquareHow : strings.typeMoveHow),
          const SizedBox(height: 16),
          TextField(
            controller: _text,
            autofocus: true,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.done,
            style: context.text.bodyLarge,
            onChanged: (_) {
              if (_isWrong) setState(() => _isWrong = false);
            },
            onSubmitted: (_) => _play(),
            decoration: InputDecoration(
              labelText: widget.isSquare ? strings.typeSquare : strings.typeMove,
              errorText: !_isWrong
                  ? null
                  : (widget.isSquare ? strings.typedNoSquare : strings.typedNoMove),
              errorMaxLines: 3,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          const SizedBox(height: 16),
          LineButton(label: widget.isSquare ? strings.tapIt : strings.playIt, onPressed: _play),
        ],
      ),
    );
  }
}
