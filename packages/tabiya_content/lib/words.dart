/// Takes the sentences out of courses and lessons, and puts translated ones back in their place.
///
/// The same code reads and writes, so what was found in a file is exactly what is replaced in it. Moves,
/// facts, arrows and ids are never touched.
library;

import 'dart:math';

import 'package:tabiya_core/tabiya_core.dart';

/// Gives the translation of a sentence, or notes it down and gives it back.
typedef Say = String Function(String english);

/// Headers of a course whose whole value is read by the learner.
const _headers = {'Course', 'Summary', 'Chapter', 'Idea', 'Structure'};

/// The course with every sentence replaced by what [say] makes of it.
String translateCourse(String pgn, Say say) {
  final out = StringBuffer();
  var at = 0;
  // A header stands on its own line. A comment may go over several.
  final parts = RegExp(r'^\[([A-Za-z0-9]+) "(.*)"\]$|\{([^}]*)\}', multiLine: true);
  for (final part in parts.allMatches(pgn)) {
    out.write(pgn.substring(at, part.start));
    at = part.end;
    if (part[3] case final comment?) {
      out.write('{ ${_comment(comment, say)} }');
    } else {
      final (name, value) = (part[1]!, part[2]!);
      out.write('[$name "${_header(name, value, say)}"]');
    }
  }
  return (out..write(pgn.substring(at))).toString();
}

String _header(String name, String value, Say say) {
  if (value.isEmpty) return value;
  if (_headers.contains(name)) return say(value);
  if (name == 'Plan') {
    // The first sentence is also an answer in the quiz. Other scripts end sentences in other ways, so
    // the file says where it ends.
    final answer = Chapter.shorten(value);
    final rest = value.substring(answer.length).trim();
    return rest.isEmpty ? say(answer) : '${say(answer)} || ${say(rest)}';
  }
  if (name.startsWith('NotPlan')) {
    final [move, plan, why] = _split(value);
    return '$move | ${say(plan)} | ${say(why)}';
  }
  return value;
}

String _comment(String comment, Say say) {
  final (:text, shapes: _, :commands) = readComment(comment);
  final [why, ...more] = text.split('||').map((part) => part.trim()).toList();
  final said = StringBuffer(why.isEmpty ? '' : say(why));
  if (more.isNotEmpty) said.write(' || ${say(more.join(' '))}');
  // `readComment` keeps arrows apart from the other commands, so they are copied as they stand.
  for (final drawn in RegExp(r'\[%c[as]l [^\]]*\]').allMatches(comment)) {
    said.write(' ${drawn[0]}');
  }
  for (final command in commands) {
    final (name, parts) = readCommand(command);
    said.write(
      ' ${switch (name) {
        'right' || 'threat' => '[%$name ${parts[0]} | ${say(parts[1])}]',
        'wrong' => '[%wrong ${parts[0]} | ${say(parts[1])} | ${say(parts[2])}]',
        _ => oneLine(command),
      }}',
    );
  }
  return said.toString().trim();
}

List<String> _split(String text) => [for (final part in text.split('|')) part.trim()];

/// A group of lessons with every sentence replaced by what [say] makes of it.
String translateLessons(String text, Say say) {
  // Lines that start with spaces continue the one before, and notes for the writer are left out.
  final lines = <String>[];
  for (final raw in text.split('\n')) {
    final line = raw.trimRight();
    if (line.startsWith('//')) continue;
    if (line.startsWith(' ') && line.isNotEmpty) {
      lines.last = '${lines.last} ${line.trim()}';
    } else {
      lines.add(line);
    }
  }
  return lines.map((line) => _lessonLine(line, say)).join('\n');
}

String _lessonLine(String line, Say say) {
  if (line.startsWith('# ')) {
    final [id, title] = _split(line.substring(2));
    return '# $id | ${say(title)}';
  }
  final colon = line.indexOf(':');
  if (colon < 0 || line.startsWith('#')) return line;
  final (key, value) = (line.substring(0, colon), line.substring(colon + 1).trim());
  final said = switch (key) {
    'group' => switch (_split(value)) {
      [final id, final title, final summary] => '$id | ${say(title)} | ${say(summary)}',
      _ => throw FormatException(line),
    },
    'goal' || 'text' || 'ask' || 'done' => _isWord(key, value) ? value : say(value),
    // An answer to choose, `answer | fact`.
    'right' => switch (_split(value)) {
      [final answer, final fact] => '${say(answer)} | $fact',
      _ => throw FormatException(line),
    },
    // A wrong move, `move | why`, or a wrong answer, `answer | fact | why`.
    'wrong' => switch (_split(value)) {
      [final move, final why] => '$move | ${say(why)}',
      [final answer, final fact, final why] => '${say(answer)} | $fact | ${say(why)}',
      _ => throw FormatException(line),
    },
    _ => value,
  };
  return '$key: $said';
}

/// In a step that is played out, the goal is a word for the program.
bool _isWord(String key, String value) => key == 'goal' && (value == 'win' || value == 'draw');

const _san = r'(?:O-O-O|O-O|[KQRBN]?[a-h]?[1-8]?x?[a-h][1-8](?:=[QRBN])?)[+#]?';
final _tokens = RegExp(
  '(?<![A-Za-z0-9])(?:\\d+\\.(?:\\.\\.)?(?= ?$_san)|(?:\\.\\.\\.)?$_san)(?![A-Za-z0-9])',
);

/// The moves, squares and move numbers in a sentence. A translation needs the same ones.
List<String> chessWords(String text) =>
    [for (final match in _tokens.allMatches(text)) match[0]!.replaceFirst(RegExp(r'[+#]$'), '')]
      ..sort();

/// The words around them.
String withoutMoves(String text) => text.replaceAll(_tokens, ' ');

/// Reads numbered lines: a number, a tab and the text.
Map<int, String> readLines(String text) => {
  for (final line in text.split('\n'))
    if (line.indexOf('\t') case final tab when tab > 0)
      int.parse(line.substring(0, tab)): line.substring(tab + 1),
};

/// The lines of every file once those that are [needed] are in them. A line that was there keeps its file
/// and number, a new one gets the next number of the first file that needs it.
Map<String, Map<int, String>> addLines(
  Map<String, Map<int, String>> files,
  Map<String, Set<String>> needed,
) {
  final wanted = {for (final sentences in needed.values) ...sentences};
  final result = {
    for (final MapEntry(key: name, value: lines) in files.entries)
      name: {
        for (final MapEntry(key: number, value: line) in lines.entries)
          if (wanted.remove(line)) number: line,
      },
  };
  for (final MapEntry(key: name, value: sentences) in needed.entries) {
    var next = files[name]?.keys.fold(0, max) ?? 0;
    for (final sentence in sentences) {
      if (wanted.remove(sentence)) (result[name] ??= {})[++next] = sentence;
    }
  }
  return result;
}

/// One move or square, or several that belong together, such as `4...Qg5! 5. Nxf7 Qxg2`.
final _run = RegExp(
  '(?<![A-Za-z0-9])(?:\\d+\\.(?:\\.\\.)? ?)?(?:\\.\\.\\.)?$_san[!?]*'
  '(?: (?:\\d+\\.(?:\\.\\.)? ?)?(?:\\.\\.\\.)?$_san[!?]*)*(?![A-Za-z0-9])',
);

/// Keeps moves in one piece inside a sentence that is read from right to left. Without this, the dots of
/// `4...Qg5!` would jump to its other end.
String holdMoves(String text) => text.replaceAllMapped(_run, (match) => '\u2066${match[0]}\u2069');

/// What is wrong with a translation of [english], or null.
String? checkWords(String english, String said) {
  if (said.trim() != said || said.isEmpty) return 'empty, or spaces around it';
  if (RegExp(r'["{}\[\]|\t]').hasMatch(said)) return 'holds one of " { } [ ] |';
  final (wanted, found) = (chessWords(english), chessWords(said));
  if (wanted.join(' ') != found.join(' ')) {
    return 'moves and squares differ: ${wanted.join(' ')} is now ${found.join(' ')}';
  }
  if (said.length > english.length * 1.8 + 25) return 'much longer than the English';
  return null;
}
