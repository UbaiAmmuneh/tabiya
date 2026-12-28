import 'package:drift/drift.dart';

import '../data/database.dart';

/// Saving and reading the learner's own analyses.
extension AnalysisStore on AppDatabase {
  /// Every analysis, the latest first.
  Stream<List<SavedAnalysis>> watchAnalyses() => (select(
    analyses,
  )..orderBy([(a) => OrderingTerm.desc(a.at), (a) => OrderingTerm.desc(a.id)])).watch();

  /// Saves an analysis, a new one when [id] is null, and returns its id.
  Future<int> saveAnalysis({
    required int? id,
    required String pgn,
    required String? title,
    required String? opening,
    required DateTime now,
  }) async {
    final row = AnalysesCompanion.insert(
      at: now,
      pgn: pgn,
      title: Value(title),
      opening: Value(opening),
    );
    if (id == null) return into(analyses).insert(row);
    await (update(analyses)..where((a) => a.id.equals(id))).write(row);
    return id;
  }

  Future<void> deleteAnalysis(int id) => (delete(analyses)..where((a) => a.id.equals(id))).go();
}
