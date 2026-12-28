import 'package:dartchess/dartchess.dart' show Side;
import 'package:drift/drift.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';

/// Saving and reading the lines the learner added.
extension OwnLinesStore on AppDatabase {
  /// Every line, in the order they were added.
  Stream<List<OwnLine>> watchOwnLines() =>
      (select(ownLines)..orderBy([(line) => OrderingTerm.asc(line.id)])).watch();

  /// Adds the lines that are not there yet, and returns how many that were.
  Future<int> addOwnLines(
    Side side,
    List<({String title, List<MoveNode> moves})> lines,
    DateTime now,
  ) => transaction(() async {
    final saved = await (select(ownLines)..where((line) => line.side.equalsValue(side))).get();
    // A line that is the beginning of one already there teaches nothing new.
    final known = {
      for (final line in saved)
        for (final node in MoveTree.fromPgn(line.pgn)?.start.last.path ?? const <MoveNode>[])
          node.moves.join(' '),
    };
    var added = 0;
    for (final (:title, :moves) in lines) {
      if (moves.isEmpty || known.contains(moves.last.moves.join(' '))) continue;
      await into(ownLines)
          .insert(OwnLinesCompanion.insert(at: now, side: side, title: title, pgn: linePgn(moves)));
      known.addAll([for (final node in moves) node.moves.join(' ')]);
      added++;
    }
    return added;
  });

  Future<void> deleteOwnLine(int id) =>
      (delete(ownLines)..where((line) => line.id.equals(id))).go();
}
