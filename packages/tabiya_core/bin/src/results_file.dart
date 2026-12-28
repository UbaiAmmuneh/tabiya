import 'dart:convert';
import 'dart:io';

/// Adds [found] to the engine results in [file].
///
/// Several checks may run at the same time and share the file: what another one has saved in the
/// meantime stays, and a position both have searched keeps the result that was there first, so that
/// a check says the same the next time. Only a longer result, with more lines, replaces it.
void saveResults(File file, {required int nodes, required Map<String, List<Object?>> found}) {
  final turn = File(
    '${Directory.systemTemp.path}/${file.uri.pathSegments.last}.lock',
  ).openSync(mode: FileMode.append)..lockSync(FileLock.blockingExclusive);
  try {
    final positions = savedResults(file, nodes: nodes);
    for (final MapEntry(:key, :value) in found.entries) {
      if (value.length > (positions[key]?.length ?? 0)) positions[key] = value;
    }
    final keys = positions.keys.toList()..sort();
    File('${file.path}.new')
      ..writeAsStringSync(
        jsonEncode({
          'nodes': nodes,
          'positions': {for (final key in keys) key: positions[key]},
        }),
      )
      // In one step, so that nobody ever reads half a file.
      ..renameSync(file.path);
  } finally {
    turn.closeSync();
  }
}

/// The results in [file]. Those of a different search effort are not comparable and do not count.
Map<String, List<Object?>> savedResults(File file, {required int nodes}) {
  if (!file.existsSync()) return {};
  final saved = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  if (saved['nodes'] != nodes) return {};
  return (saved['positions'] as Map<String, dynamic>).cast<String, List<Object?>>();
}
