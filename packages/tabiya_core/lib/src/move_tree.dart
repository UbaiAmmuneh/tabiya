import 'package:dartchess/dartchess.dart';

import 'game.dart';
import 'position_key.dart';

/// What someone thinks of a move, as printed behind it.
enum MoveSign {
  brilliant('!!', 3),
  good('!', 1),
  interesting('!?', 5),
  doubtful('?!', 6),
  mistake('?', 2),
  blunder('??', 4);

  const MoveSign(this.text, this.code);
  final String text;

  /// Its number in a PGN.
  final int code;

  static MoveSign? of(int code) => values.where((s) => s.code == code).firstOrNull;
}

/// A position in an analysis, the move that led to it, and what may follow.
class MoveNode {
  MoveNode._root(this.position) : parent = null, uci = '', san = '';
  MoveNode._(MoveNode this.parent, this.position, this.uci, this.san);

  /// Null at the start.
  final MoveNode? parent;
  final Position position;

  /// The move in the form engines use. Empty at the start.
  final String uci;

  /// The move as people write it. Empty at the start.
  final String san;

  /// What may follow. The first one is the main line from here.
  final List<MoveNode> children = [];
  String comment = '';
  MoveSign? sign;
  List<PgnCommentShape> shapes = const [];

  bool get isStart => parent == null;
  MoveNode? get next => children.firstOrNull;

  /// `3. Bc4` or `3... Bc5`.
  String get numbered {
    final before = parent!.position;
    return '${before.fullmoves}.${before.turn == Side.white ? '' : '..'} $san';
  }

  /// Every node from the first move to this one.
  List<MoveNode> get path {
    final nodes = <MoveNode>[];
    for (MoveNode? node = this; node != null && !node.isStart; node = node.parent) {
      nodes.add(node);
    }
    return nodes.reversed.toList();
  }

  /// The moves that lead here.
  List<String> get moves => [for (final node in path) node.uci];

  /// Whether this move belongs to the main line of the whole tree.
  bool get isMain => path.every((node) => node.parent!.next == node);

  /// The end of the main line from here.
  MoveNode get last {
    var node = this;
    while (node.next != null) {
      node = node.next!;
    }
    return node;
  }

  /// This node and everything after it.
  Iterable<MoveNode> get all sync* {
    final waiting = [this];
    while (waiting.isNotEmpty) {
      final node = waiting.removeLast();
      yield node;
      waiting.addAll(node.children.reversed);
    }
  }
}

/// Moves that branch, from one position, with comments. An analysis, or a file with someone's lines.
class MoveTree {
  /// Throws when [startFen] is not a position.
  MoveTree({String? startFen, Map<String, String> headers = const {}})
    : startFen = startFen == Chess.initial.fen ? null : startFen,
      headers = {...headers},
      start = MoveNode._root(
        startFen == null ? Chess.initial : Chess.fromSetup(Setup.parseFen(startFen)),
      );

  /// Null for the normal start.
  final String? startFen;

  /// What a PGN says about its game, such as who played.
  final Map<String, String> headers;
  final MoveNode start;

  /// Whether a move in the text it was read from did not fit, so that something is missing.
  bool isCutShort = false;

  bool get isEmpty => start.children.isEmpty;

  /// The node after [move], which is added as the last choice if it is new. Null if it is illegal.
  MoveNode? play(MoveNode at, Move move) {
    final normal = at.position.normalizeMove(move);
    if (!at.position.isLegal(normal)) return null;
    final uci = standardUci(at.position, normal);
    for (final child in at.children) {
      if (child.uci == uci) return child;
    }
    final (after, san) = at.position.makeSan(normal);
    final node = MoveNode._(at, after, uci, san);
    at.children.add(node);
    return node;
  }

  /// Adds moves one after the other and returns the last node. Stops at the first that does not fit.
  MoveNode playAll(MoveNode at, Iterable<String> moves) {
    var node = at;
    for (final uci in moves) {
      final move = readMove(uci);
      final next = move == null ? null : play(node, move);
      if (next == null) {
        isCutShort = true;
        break;
      }
      node = next;
    }
    return node;
  }

  /// Takes out a move and everything after it. Returns the node before it.
  MoveNode remove(MoveNode node) {
    final parent = node.parent!;
    parent.children.remove(node);
    return parent;
  }

  /// Makes the line that leads to [node] the main line.
  void promote(MoveNode node) {
    for (final step in node.path) {
      step.parent!.children
        ..remove(step)
        ..insert(0, step);
    }
  }

  /// Every line from the first move to an end, main line first.
  List<List<MoveNode>> get lines => [
    for (final node in start.all)
      if (node.children.isEmpty && !node.isStart) node.path,
  ];

  /// Reads the first game of a PGN. Null when there is no move and no position in it.
  ///
  /// With [orComment] a comment alone is enough, as for an analysis whose moves were all taken out.
  static MoveTree? fromPgn(String text, {bool orComment = false}) =>
      _games(text).map((game) => _read(game, orComment: orComment)).nonNulls.firstOrNull;

  /// Reads every game of a PGN, leaving out the empty ones.
  ///
  /// People paste all kinds of text, so whatever cannot be read is skipped and never throws.
  static List<MoveTree> allFromPgn(String text) => _games(text).map(_read).nonNulls.toList();

  static List<PgnGame<PgnNodeData>> _games(String text) =>
      PgnGame.parseMultiGamePgn(text.trim(), initHeaders: PgnGame.emptyHeaders);

  static MoveTree? _read(PgnGame<PgnNodeData> game, {bool orComment = false}) {
    String? fen;
    if (game.headers['FEN'] case final given?) {
      fen = readFen(given);
      if (fen == null) return null;
    }
    final variant = Rule.fromPgn(game.headers['Variant']);
    if (variant != null && variant != Rule.chess) return null;
    final tree = MoveTree(startFen: fen, headers: game.headers);
    tree.start.comment = _comment(tree.start, game.comments);
    final waiting = <(MoveNode, PgnNode<PgnNodeData>)>[(tree.start, game.moves)];
    while (waiting.isNotEmpty) {
      final (at, source) = waiting.removeLast();
      final added = <(MoveNode, PgnNode<PgnNodeData>)>[];
      for (final child in source.children) {
        final move = _parseSan(at.position, child.data.san);
        final node = move == null ? null : tree.play(at, move);
        if (node == null) {
          tree.isCutShort = true;
          continue;
        }
        node
          ..comment = _comment(node, [...?child.data.startingComments, ...?child.data.comments])
          ..sign = child.data.nags?.map(MoveSign.of).nonNulls.firstOrNull;
        added.add((node, child));
      }
      waiting.addAll(added.reversed);
    }
    final isEnough = fen != null || (orComment && tree.start.comment.isNotEmpty);
    return tree.isEmpty && !isEnough ? null : tree;
  }

  /// dartchess throws at some texts that are no moves, such as `xd5`.
  static Move? _parseSan(Position position, String san) {
    try {
      return position.parseSan(san);
    } catch (_) {
      return null;
    }
  }

  static String _comment(MoveNode node, List<String> raw) {
    final parsed = raw.map(PgnComment.fromPgn);
    node.shapes = [for (final comment in parsed) ...comment.shapes];
    return [
      for (final comment in parsed) ?comment.text,
    ].join(' ').replaceAllMapped(_numbered, (sign) => String.fromCharCode(int.parse(sign[1]!)));
  }

  /// What would end a comment, or the whole game, or be taken for a command such as `[%clk 0:01:00]`.
  /// A PGN has no way to write these signs, so they are written as numbers, the way web pages do it.
  static final _unsafe = RegExp(r'\}|\[(?=%)|(?<=\n\s+)\[|&(?=#)');
  static final _numbered = RegExp('&#(38|91|125);');

  /// The whole tree as a PGN that any chess program can open.
  String toPgn() {
    final moves = PgnNode<PgnNodeData>();
    final waiting = <(MoveNode, PgnNode<PgnNodeData>)>[(start, moves)];
    while (waiting.isNotEmpty) {
      final (node, target) = waiting.removeLast();
      for (final child in node.children) {
        final copy = PgnChildNode(
          PgnNodeData(
            san: child.san,
            comments: _written(child),
            nags: child.sign == null ? null : [child.sign!.code],
          ),
        );
        target.children.add(copy);
        waiting.add((child, copy));
      }
    }
    return PgnGame<PgnNodeData>(
      headers: {
        for (final MapEntry(:key, :value) in headers.entries)
          if (key != 'FEN' && key != 'SetUp') key: value,
        if (startFen case final fen?) ...{'SetUp': '1', 'FEN': fen},
      },
      moves: moves,
      comments: _written(start) ?? const [],
    ).makePgn();
  }

  static List<String>? _written(MoveNode node) => node.comment.isEmpty && node.shapes.isEmpty
      ? null
      : [
          PgnComment(
            text: node.comment.isEmpty
                ? null
                : node.comment.replaceAllMapped(_unsafe, (sign) => '&#${sign[0]!.codeUnitAt(0)};'),
            shapes: node.shapes,
          ).makeComment(),
        ];
}
