import 'dart:io';

import 'package:tabiya_content/words.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// The languages the app speaks besides English.
const languages = ['ar', 'de', 'es', 'fr', 'he', 'hi', 'it', 'pt', 'ru', 'tr'];
const _rightToLeft = {'ar', 'he'};
const _notes = '../../content/words';

/// Keeps the sentences of the courses and lessons in every language.
///
///     dart run tabiya_content:words extract            writes content/words/en, one numbered line each
///     dart run tabiya_content:words check es [name..]  compares content/words/es with the English
///     dart run tabiya_content:words build [es ..]      writes the translated courses and lessons for the app
void main(List<String> args) {
  exitCode = switch (args) {
    ['extract'] => _extract(),
    ['check', final language, ...final names] => _check(language, names),
    ['build', ...final chosen] => _build(chosen.isEmpty ? languages : chosen),
    _ => throw ArgumentError('extract, check <language> [name..] or build [language..]'),
  };
}

/// The courses and lessons that are in the app, by name.
Map<String, String> _sources() {
  final drafts = File('../../content/DRAFTS').readAsLinesSync().toSet();
  final files = [
    for (final folder in ['courses', 'lessons'])
      ...Directory('../../content/$folder').listSync().whereType<File>().where(
        (file) =>
            (file.path.endsWith('.pgn') || file.path.endsWith('.txt')) &&
            !drafts.contains(_nameOf(file.path, whole: true)),
      ),
  ]..sort((a, b) => a.path.compareTo(b.path));
  return {for (final file in files) file.path: file.readAsStringSync()};
}

String _nameOf(String path, {bool whole = false}) {
  final name = path.split('/').last;
  return whole ? name : name.substring(0, name.lastIndexOf('.'));
}

String _translate(String path, String text, Say say) =>
    path.endsWith('.pgn') ? translateCourse(text, say) : translateLessons(text, say);

/// The sentences of every file, each only where it comes first.
Map<String, Set<String>> _needed() {
  final found = <String, Set<String>>{};
  final seen = <String>{};
  for (final MapEntry(key: path, value: text) in _sources().entries) {
    final here = found[_nameOf(path)] = {};
    _translate(path, text, (sentence) {
      if (seen.add(sentence)) here.add(sentence);
      return sentence;
    });
  }
  return found;
}

/// The sentences to translate, by file and number.
Map<String, Map<int, String>> _sentences() => {
  for (final file in Directory(
    '$_notes/en',
  ).listSync().whereType<File>().toList()..sort((a, b) => a.path.compareTo(b.path)))
    _nameOf(file.path): readLines(file.readAsStringSync()),
};

/// Adds what is new and takes out what is no longer used. Everything else keeps its number, or every
/// translation would have to be written again.
int _extract() {
  final folder = Directory('$_notes/en')..createSync(recursive: true);
  final needed = _needed();
  final all = {for (final sentences in needed.values) ...sentences};
  final files = addLines(_sentences(), needed);
  for (final MapEntry(key: name, value: lines) in files.entries) {
    final file = File('${folder.path}/$name.txt');
    if (lines.isEmpty) {
      if (file.existsSync()) file.deleteSync();
      continue;
    }
    file.writeAsStringSync(
      [for (final MapEntry(key: number, value: line) in lines.entries) '$number\t$line\n'].join(),
    );
  }
  stdout.writeln(
    '${files.length} files, ${all.length} sentences, '
    '${all.fold(0, (sum, line) => sum + line.split(' ').length)} words',
  );
  return 0;
}

/// Reads one file of translations and says what is wrong with it.
(Map<String, String>, List<String>) _read(String language, String name, Map<int, String> english) {
  final file = File('$_notes/$language/$name.txt');
  if (!file.existsSync()) return (const {}, ['$language/$name: missing']);
  final issues = <String>[];
  final said = <String, String>{};
  final lines = {
    for (final line in file.readAsLinesSync())
      if (line.trim().isNotEmpty)
        if (line.split('\t') case [final number, final text]) number: text else line: '',
  };
  for (final MapEntry(key: number, value: sentence) in english.entries) {
    final text = lines.remove('$number');
    final problem = text == null ? 'missing' : checkWords(sentence, text);
    if (problem != null) issues.add('$language/$name $number: $problem');
    said[sentence] = text ?? sentence;
  }
  for (final extra in lines.keys) {
    issues.add('$language/$name: cannot use the line "$extra"');
  }
  return (said, issues);
}

int _check(String language, List<String> names) {
  final issues = <String>[];
  var count = 0;
  final sentences = _sentences();
  for (final name in names.isEmpty ? sentences.keys : names) {
    final (said, found) = _read(language, name, sentences[name]!);
    issues.addAll(found);
    count += said.length;
    // The same in both languages is right for a name or a row of moves, but not for many lines.
    final same = said.entries
        .where(
          (e) => e.key == e.value && RegExp('[a-z]{2}.*[a-z]{2}').hasMatch(withoutMoves(e.key)),
        )
        .toList();
    if (same.length > 2) {
      issues.add('$language/$name: ${same.length} lines are still English, "${same.first.key}"');
    }
    for (final (word, sentence) in _strayWords(language, said)) {
      issues.add('$language/$name: "$word" is still English in "$sentence"');
    }
  }
  issues.take(60).forEach(stdout.writeln);
  stdout.writeln(issues.isEmpty ? 'OK $language, $count lines' : '${issues.length} problems');
  return issues.isEmpty ? 0 : 1;
}

/// English words left in a language that is written with other letters.
Iterable<(String, String)> _strayWords(String language, Map<String, String> said) sync* {
  if (!{'ar', 'he', 'hi', 'ru'}.contains(language)) return;
  for (final sentence in said.values) {
    final stray = RegExp('[A-Za-z]{2,}').firstMatch(withoutMoves(sentence));
    if (stray != null) yield (stray[0]!, sentence);
  }
}

int _build(List<String> chosen) {
  final issues = <String>[];
  final sentences = _sentences();
  final sources = _sources();
  for (final language in chosen) {
    final said = <String, String>{};
    for (final MapEntry(key: name, value: english) in sentences.entries) {
      final (found, problems) = _read(language, name, english);
      said.addAll(found);
      issues.addAll(problems);
    }
    for (final MapEntry(key: path, value: text) in sources.entries) {
      final isCourse = path.endsWith('.pgn');
      final built = _translate(path, text, (sentence) {
        final words = said[sentence] ?? sentence;
        if (!said.containsKey(sentence)) issues.add('run extract, "$sentence" is new');
        return _rightToLeft.contains(language) ? holdMoves(words) : words;
      });
      final problem = isCourse ? _courseDiffers(text, built) : _lessonsDiffer(text, built);
      if (problem != null) issues.add('$language/${_nameOf(path)}: $problem');
      File('../../app/assets/${isCourse ? 'courses' : 'lessons'}/$language/${path.split('/').last}')
        ..createSync(recursive: true)
        ..writeAsStringSync(built);
    }
    stdout.writeln('$language: ${sources.length} files');
  }
  issues.take(60).forEach(stdout.writeln);
  if (issues.isNotEmpty) stdout.writeln('${issues.length} problems');
  return issues.isEmpty ? 0 : 1;
}

/// Everything in a course that is not a sentence.
String _bonesOf(Course course) => [
  '${course.id} ${course.side} ${course.order}',
  for (final c in course.chapters) ...[
    '${c.id} ${c.tier} ${c.kind} ${c.risky} ${c.unsound} ${c.startAt} ${c.planMoves} '
        '${c.wrongPlans.map((p) => p.uci)}',
    for (final m in c.moves)
      '${m.uci} ${m.claims} ${m.why == null} ${m.more == null} ${m.rightReason == null} '
          '${m.wrongReasons.length} ${m.threat?.uci} ${m.shapes.length} '
          '${m.alternatives.map((a) => '${a.uci} ${a.verdict}')}',
  ],
].join('\n');

String? _courseDiffers(String english, String built) {
  final (was, now) = (
    parseCourse(english, isProven: true).course,
    parseCourse(built, isProven: true).course,
  );
  if (was == null || now == null) return 'cannot be read';
  return _bonesOf(was) == _bonesOf(now) ? null : 'its moves or facts have changed';
}

String? _lessonsDiffer(String english, String built) {
  String bones(LessonGroup group) => [
    group.id,
    for (final lesson in group.lessons)
      '${lesson.id} ${lesson.steps.map((s) => '${s.runtimeType} ${s.fen} ${s.shapes.length}')}',
  ].join('\n');
  final (was, now) = (parseLessons(english).group, parseLessons(built).group);
  if (was == null || now == null) return 'cannot be read';
  return bones(was) == bones(now) ? null : 'its steps have changed';
}
