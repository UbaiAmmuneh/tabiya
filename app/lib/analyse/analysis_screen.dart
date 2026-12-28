import 'dart:async';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../engine/effort_keeper.dart';
import '../engine/why_slow.dart';
import '../play/game_setup.dart';
import '../play/setup_form.dart';
import '../ui/board.dart';
import '../ui/board_layout.dart';
import '../ui/theme.dart';
import '../ui/type_move.dart';
import 'analysis_controller.dart';
import 'analysis_store.dart';
import 'engine_panel.dart';
import 'engine_watch.dart';
import 'evaluation.dart';
import 'explorer_panel.dart';
import 'learn_moves.dart';
import 'moves_panel.dart';

/// Opens the moves of a game, an opening or a puzzle for a closer look.
///
/// [at] is how many of [moves] are on the board. All of them when null.
Future<void> openAnalysis(
  BuildContext context, {
  List<String> moves = const [],
  String? startFen,
  int? at,
  String? title,
  Side side = Side.white,
  AnalysisPanel panel = AnalysisPanel.moves,
}) {
  final tree = MoveTree(startFen: startFen);
  final path = [tree.start, ...tree.playAll(tree.start, moves).path];
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => AnalysisScreen(
        tree: tree,
        at: path[(at ?? moves.length).clamp(0, path.length - 1)],
        title: title,
        side: side,
        panel: panel,
      ),
    ),
  );
}

enum AnalysisPanel { moves, engine, openings }

/// A board to try things out on, with the moves, the engine and the statistics under it.
class AnalysisScreen extends ConsumerStatefulWidget {
  const AnalysisScreen({
    super.key,
    required this.tree,
    this.at,
    this.id,
    this.title,
    this.side = Side.white,
    this.panel = AnalysisPanel.moves,
    this.onSaved,
  });

  final MoveTree tree;
  final MoveNode? at;

  /// Its row in the database, if it was saved before.
  final int? id;
  final String? title;

  /// The side at the bottom of the board.
  final Side side;
  final AnalysisPanel panel;

  /// Told the row and the name of the analysis whenever they may have changed, for a page that opens
  /// the same tree again. The row is null when there is none any more.
  final void Function(int? id, String? title)? onSaved;

  @override
  ConsumerState<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends ConsumerState<AnalysisScreen> {
  late final AnalysisController _analysis;
  late final EngineWatch _engine;
  late final EffortKeeper _keeper;
  late final AppLifecycleListener _lifecycle;
  final _scroll = ScrollController();
  late AnalysisPanel _panel = widget.panel;
  late Side _side = widget.side;

  /// The engine rests while the app is away, and while another page is on top.
  bool _isAway = false;
  bool _isCovered = false;

  @override
  void initState() {
    super.initState();
    final store = ref.read(databaseProvider);
    final now = ref.read(clockProvider);
    // The last save may end after the screen is gone.
    final onSaved = widget.onSaved;
    _analysis = AnalysisController(
      tree: widget.tree,
      at: widget.at,
      id: widget.id,
      title: widget.title,
      openingName: (key) => ref.read(contentProvider).value?.openingName(key),
      save: (id, {required pgn, required title, opening}) async {
        final saved = await store.saveAnalysis(
          id: id,
          pgn: pgn,
          title: title,
          opening: opening,
          now: now(),
        );
        onSaved?.call(saved, title);
        return saved;
      },
      delete: (id) async {
        await store.deleteAnalysis(id);
        onSaved?.call(null, _analysis.title);
      },
    )..addListener(_look);
    _engine = EngineWatch(ref.read(engineHubProvider))..addListener(_changed);
    _keeper = ref.read(effortKeeperProvider)..addListener(_changed);
    _lifecycle = AppLifecycleListener(
      onPause: () {
        _isAway = true;
        _restOrGoOn();
      },
      onResume: () {
        _isAway = false;
        _restOrGoOn();
      },
    );
    if (_panel == AnalysisPanel.engine) _engine.turn(on: true);
    _look();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  /// Points the engine at the position on the board, if anyone wants to hear from it.
  void _look() {
    final node = _analysis.at;
    final stats = ref.read(contentProvider).value?.stats(positionKey(node.position));
    _engine.look(
      node,
      startFen: _analysis.tree.startFen,
      isAsked: _panel == AnalysisPanel.openings && (stats ?? const []).isEmpty,
    );
    _changed();
  }

  void _show(AnalysisPanel panel) {
    if (panel == _panel) return;
    setState(() => _panel = panel);
    if (_scroll.hasClients) _scroll.jumpTo(0);
    // Whoever opens this panel wants to hear from it.
    if (panel == AnalysisPanel.engine) _engine.turn(on: true);
    _look();
  }

  void _restOrGoOn() => _isAway || _isCovered ? _engine.pause() : _engine.resume();

  /// Shows another page while the engine rests.
  Future<void> _visit(Widget page) async {
    _isCovered = true;
    _restOrGoOn();
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
    _isCovered = false;
    if (mounted) _restOrGoOn();
  }

  /// Lines begin with the first move of a game, like those of every opening.
  bool get _canLearn => !_analysis.tree.isEmpty && _analysis.tree.startFen == null;

  void _playFromHere() {
    final last = ref.read(settingsProvider).value?.play ?? const GameSetup();
    final node = _analysis.at;
    unawaited(
      _visit(
        NewGameScreen(
          title: context.strings.playFromHere,
          setup: GameSetup(
            level: last.level,
            side: last.side,
            withCoach: last.withCoach,
            clock: last.clock,
            startFen: _analysis.tree.startFen,
            startMoves: node.moves,
          ),
        ),
      ),
    );
  }

  void _learn() => unawaited(
    learnMoves(
      context,
      tree: _analysis.tree,
      at: _analysis.at,
      side: _side,
      openingOf: _analysis.openingOf,
    ),
  );

  Future<void> _copy(String text) async {
    final messenger = ScaffoldMessenger.of(context);
    final copied = context.strings.copied;
    await Clipboard.setData(ClipboardData(text: text));
    messenger.showSnackBar(SnackBar(content: Text(copied)));
  }

  Future<void> _rename() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(initial: _analysis.title ?? _analysis.opening ?? ''),
    );
    if (name != null) _analysis.rename(name);
  }

  Future<void> _delete() async {
    if (!await askToDelete(context, context.strings.deleteAnalysisQuestion)) return;
    final id = await _analysis.forget();
    if (id != null) await ref.read(databaseProvider).deleteAnalysis(id);
    widget.onSaved?.call(null, _analysis.title);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _keeper.removeListener(_changed);
    _lifecycle.dispose();
    _analysis.removeListener(_look);
    _engine
      ..removeListener(_changed)
      ..dispose();
    _analysis.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final opinion = _engine.isOn ? _engine.opinion : null;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: strings.close,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(_analysis.title ?? strings.anAnalysis),
        actions: [
          TypeMoveButton(controller: _analysis.board, onMove: _analysis.play),
          _menu(context),
        ],
      ),
      body: SafeArea(
        child: BoardLayout(
          scroll: _scroll,
          top: opinion == null
              ? _OpeningName(_analysis.opening)
              : EvaluationBar(Evaluation(opinion.lines.first.score, _analysis.at.position)),
          board: BoardView(
            controller: _analysis.board,
            orientation: _side,
            onMove: _analysis.play,
            shapes: _shapes(context, opinion),
          ),
          words: switch (_panel) {
            AnalysisPanel.moves => MovesPanel(
              analysis: _analysis,
              onLearn: _canLearn ? _learn : null,
            ),
            AnalysisPanel.engine => EnginePanel(
              analysis: _analysis,
              engine: _engine,
              slow: whySlow(_keeper),
              onTurn: (on) => _engine.turn(on: on),
            ),
            AnalysisPanel.openings => ExplorerPanel(analysis: _analysis, engine: _engine),
          },
          actions: _actions(context),
        ),
      ),
    );
  }

  Set<Shape> _shapes(BuildContext context, Opinion? opinion) {
    final colors = MapColors.light;
    return {
      ...lessonShapes(_analysis.at.shapes, colors),
      if (_engine.isOn && _panel == AnalysisPanel.engine) ...{
        if (opinion?.lines.first.moves.first case final best?) moveArrow(best, colors.right),
        if (_engine.threat case final threat?) moveArrow(threat, colors.wrong, scale: 0.7),
      },
    };
  }

  Widget _actions(BuildContext context) {
    final strings = context.strings;
    final node = _analysis.at;
    Widget panel(AnalysisPanel panel, String label) => ChoiceChip(
      label: Text(label),
      selected: panel == _panel,
      onSelected: (_) => _show(panel),
      showCheckmark: false,
      padding: EdgeInsets.zero,
      labelStyle: context.text.bodyLarge!.copyWith(
        height: 1.2,
        color: panel == _panel ? context.colors.paper : context.colors.ink,
      ),
      color: WidgetStatePropertyAll(panel == _panel ? context.colors.ink : context.colors.paper),
      side: BorderSide(color: panel == _panel ? context.colors.ink : context.colors.rule),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              tooltip: strings.back,
              onPressed: node.isStart ? null : _analysis.back,
            ),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              tooltip: strings.forward,
              onPressed: node.next == null ? null : _analysis.forward,
            ),
          ],
        ),
        panel(AnalysisPanel.moves, strings.panelMoves),
        panel(AnalysisPanel.engine, strings.panelEngine),
        panel(AnalysisPanel.openings, strings.panelOpenings),
      ],
    );
  }

  Widget _menu(BuildContext context) {
    final strings = context.strings;
    PopupMenuItem<VoidCallback> item(String label, VoidCallback action) => PopupMenuItem(
      value: action,
      child: Text(label, style: context.text.bodyLarge),
    );
    return PopupMenuButton<VoidCallback>(
      tooltip: strings.moreActions,
      color: context.colors.paper,
      onSelected: (action) => action(),
      itemBuilder: (_) => [
        item(
          strings.turnBoard,
          () => setState(() => _side = _side == Side.white ? Side.black : Side.white),
        ),
        if (!_analysis.at.position.isGameOver) item(strings.playFromHere, _playFromHere),
        if (_canLearn) item(strings.learnMoves, _learn),
        item(strings.copyPosition, () => _copy(_analysis.at.position.fen)),
        if (!_analysis.tree.isEmpty) ...[
          item(strings.copyMoves, () => _copy(_analysis.tree.toPgn())),
          item(strings.renameAnalysis, _rename),
        ],
        if (_analysis.id != null) item(strings.deleteAnalysis, _delete),
      ],
    );
  }
}

/// The opening on the board, where the evaluation stands once the engine is on.
class _OpeningName extends StatelessWidget {
  const _OpeningName(this.name);

  final String? name;

  @override
  Widget build(BuildContext context) => Container(
    height: EvaluationBar.height,
    alignment: AlignmentDirectional.centerStart,
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Text(
      name ?? '',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.1),
      style: context.text.bodyMedium!.copyWith(height: 1.2),
    ),
  );
}

class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.initial});

  final String initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _name = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return AlertDialog(
      backgroundColor: context.colors.paper,
      content: TextField(
        controller: _name,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        style: context.text.bodyLarge,
        decoration: InputDecoration(labelText: strings.nameOfAnalysis),
        onSubmitted: (name) => Navigator.of(context).pop(name),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(strings.cancel)),
        TextButton(
          onPressed: () => Navigator.of(context).pop(_name.text),
          child: Text(strings.save),
        ),
      ],
    );
  }
}

/// Asks before an analysis is deleted for good.
Future<bool> askToDelete(BuildContext context, String question) async {
  final strings = context.strings;
  final sure = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      backgroundColor: context.colors.paper,
      content: Text(question, style: context.text.bodyLarge),
      actions: [
        TextButton(onPressed: () => Navigator.of(dialog).pop(false), child: Text(strings.cancel)),
        TextButton(onPressed: () => Navigator.of(dialog).pop(true), child: Text(strings.delete)),
      ],
    ),
  );
  return sure ?? false;
}

/// Opens one the learner made earlier, at the end of its main line. Null when it cannot be read.
Widget? savedAnalysis(SavedAnalysis saved) {
  final tree = MoveTree.fromPgn(saved.pgn, orComment: true);
  if (tree == null) return null;
  return AnalysisScreen(tree: tree, at: tree.start.last, id: saved.id, title: saved.title);
}
