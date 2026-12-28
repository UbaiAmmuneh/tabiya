import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/board.dart';

/// Saves an analysis and gives back its id.
typedef SaveAnalysis = Future<int> Function(
  int? id, {
  required String pgn,
  required String? title,
  String? opening,
});

/// A tree of moves with one of them on the board.
///
/// It is saved after every change. One that was only looked at is not, or every opened game would end
/// up in the list.
class AnalysisController extends ChangeNotifier {
  AnalysisController({
    required this.tree,
    required this.save,
    required this.delete,
    required this.openingName,
    MoveNode? at,
    this._id,
    this._title,
  }) : _at = at ?? tree.start {
    board = ChessboardController(game: _boardData());
  }

  final MoveTree tree;
  final SaveAnalysis save;

  /// Deletes the row with this id.
  final Future<void> Function(int id) delete;

  /// The name of the opening at a position key, if it has one.
  final String? Function(String key) openingName;
  late final ChessboardController board;

  MoveNode get at => _at;
  MoveNode _at;

  /// Its row in the database. Null until something in it was changed.
  int? get id => _id;
  int? _id;

  String? get title => _title;
  String? _title;

  /// Saves wait for each other, or the first two would make two rows.
  Future<void> _saving = Future.value();
  bool _isDeleted = false;
  bool _disposed = false;

  /// The opening on the board: the last named position on the way here.
  String? get opening => openingOf(_at);

  /// The last named position on the way to [node].
  String? openingOf(MoveNode node) {
    if (tree.startFen != null) return null;
    for (final step in node.path.reversed) {
      if (openingName(positionKey(step.position)) case final name?) return name;
    }
    return null;
  }

  GameData _boardData() =>
      boardData(_at.position, lastMove: readMove(_at.uci), player: _at.position.turn);

  void go(MoveNode to) {
    if (identical(to, _at)) return;
    _at = to;
    board.updatePosition(_boardData());
    notifyListeners();
  }

  void back() => _at.isStart ? null : go(_at.parent!);
  void forward() => _at.next == null ? null : go(_at.next!);

  /// Plays a move from here, following the tree where it knows the move already.
  void play(Move move) {
    final known = {..._at.children};
    final node = tree.play(_at, move);
    if (node == null) return;
    go(node);
    if (!known.contains(node)) _changed();
  }

  void describe(MoveNode node, {required String comment, required MoveSign? sign}) {
    if (node.comment == comment && node.sign == sign) return;
    node
      ..comment = comment
      ..sign = sign;
    _changed();
  }

  void promote(MoveNode node) {
    tree.promote(node);
    _changed();
  }

  /// Takes out a move with everything after it.
  void remove(MoveNode node) {
    final isOnBoard = _at.path.contains(node);
    final parent = tree.remove(node);
    if (isOnBoard) go(parent);
    _changed();
  }

  void rename(String title) {
    _title = title.trim().isEmpty ? null : title.trim();
    _changed();
  }

  /// Nothing is saved any more after this, because the row is gone.
  Future<int?> forget() async {
    _isDeleted = true;
    await _saving.then((_) {}, onError: (_) {});
    return _id;
  }

  void _changed() {
    notifyListeners();
    // Without a move and a comment there is nothing to come back to.
    final isGone = tree.isEmpty && tree.start.comment.isEmpty;
    final (pgn, title, opening) = (tree.toPgn(), _title, openingOf(tree.start.last));
    Future<void> job() async {
      if (_isDeleted) return;
      if (!isGone) {
        _id = await save(_id, pgn: pgn, title: title, opening: opening);
      } else if (_id case final id?) {
        await delete(id);
        _id = null;
      }
      if (!_disposed) notifyListeners();
    }

    // One that fails does not stop the next, which saves everything again.
    _saving = _saving.then((_) => job(), onError: (_) => job());
  }

  /// Ends when everything so far is saved.
  @visibleForTesting
  Future<void> get saved => _saving;

  @override
  void dispose() {
    _disposed = true;
    board.dispose();
    super.dispose();
  }
}
