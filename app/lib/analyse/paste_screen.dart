import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/line_button.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import 'analysis_screen.dart';

/// Takes a game or a position from any other chess program.
class PasteScreen extends StatefulWidget {
  const PasteScreen({super.key});

  @override
  State<PasteScreen> createState() => _PasteScreenState();
}

class _PasteScreenState extends State<PasteScreen> {
  final _text = TextEditingController();

  /// Whether the text was tried and nothing was found in it.
  bool _isUnreadable = false;

  /// The games to choose from, when there are several.
  List<MoveTree> _games = const [];

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    if (text == null || !mounted) return;
    _text.text = text;
    _read();
  }

  void _read() {
    final text = _text.text.trim();
    final fen = readFen(text);
    final games = fen != null ? [MoveTree(startFen: fen)] : MoveTree.allFromPgn(text);
    setState(() {
      _isUnreadable = games.isEmpty;
      _games = games.length > 1 ? games : const [];
    });
    if (games.length == 1) _open(games.single);
  }

  void _open(MoveTree tree) {
    if (tree.isCutShort) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.strings.partlyRead)));
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AnalysisScreen(
          tree: tree,
          title: _players(tree),
          side: tree.start.position.turn,
          panel: tree.isEmpty ? AnalysisPanel.engine : AnalysisPanel.moves,
        ),
      ),
    );
  }

  /// Who played, when the text says so.
  String? _players(MoveTree tree) {
    String? name(String header) => switch (tree.headers[header]?.trim()) {
      null || '' || '?' => null,
      final given => given,
    };
    final (white, black) = (name('White'), name('Black'));
    return white == null || black == null
        ? name('Event')
        : context.strings.gameOfPlayers(white, black);
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Scaffold(
      appBar: AppBar(title: Text(strings.pasteGame)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            TextField(
              controller: _text,
              minLines: 4,
              maxLines: 10,
              autocorrect: false,
              enableSuggestions: false,
              style: context.text.bodyLarge,
              onChanged: (_) => setState(() {
                _isUnreadable = false;
                _games = const [];
              }),
              decoration: InputDecoration(
                labelText: strings.pasteGameAbout,
                alignLabelWithHint: true,
                hintText: strings.pasteHint,
                errorText: _isUnreadable ? strings.cannotReadGame : null,
                errorMaxLines: 3,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 12),
            QuietButton(label: strings.pasteFromClipboard, onPressed: _paste),
            const SizedBox(height: 8),
            LineButton(label: strings.openIt, onPressed: _text.text.trim().isEmpty ? null : _read),
            if (_games.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text(strings.severalGames(_games.length), style: context.text.titleMedium),
              for (final (i, game) in _games.indexed)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    _players(game) ?? strings.gameNumber(i + 1),
                    style: context.text.bodyLarge,
                  ),
                  subtitle: game.headers['Date'] == null
                      ? null
                      : Text(game.headers['Date']!, style: context.text.bodyMedium),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _open(game),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
