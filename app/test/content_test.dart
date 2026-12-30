import 'dart:io';
import 'dart:typed_data';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya/data/content_database.dart';
import 'package:tabiya/data/language.dart';
import 'package:tabiya/ui/theme.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

Position after(String moves) {
  Position position = Chess.initial;
  for (final san in moves.split(' ')) {
    position = position.play(position.parseSan(san)!);
  }
  return position;
}

void main() {
  test('every opening and every group of lessons has a line of its own', () {
    final styles = Map.fromEntries(LineStyle.all);
    expect({for (final style in styles.values) style.code}, hasLength(styles.length));
    expect(styles.keys, containsAll([for (final course in allCourses) course.id]));
    expect(styles.keys, containsAll(LessonGroup.order));
  });

  test('whatever group the first run recommends is in the app', () {
    final groups = {for (final group in allLessons) group.id};
    expect(groups, LessonGroup.order.toSet());
    for (final experience in Experience.values) {
      for (var rating = 400.0; rating <= 2600; rating += 50) {
        expect(groups, contains(firstGroupFor(experience, rating)));
      }
    }
  });

  test('the app holds what is written and read, and nothing else', () {
    final drafts = File('../content/DRAFTS').readAsLinesSync().toSet();
    for (final (folder, ending) in [('courses', '.pgn'), ('lessons', '.txt')]) {
      Map<String, String> files(String path) => {
        for (final file in Directory(path).listSync().whereType<File>())
          if (file.path.endsWith(ending)) file.uri.pathSegments.last: file.readAsStringSync(),
      };
      final written = files('../content/$folder')..removeWhere((name, _) => drafts.contains(name));
      expect(files('assets/$folder'), written, reason: 'run tools/sync-content.sh');
    }
  });

  // Most languages need more letters than English. Longer texts scroll, as `languages_lessons_test.dart` shows.
  final length = RegExp(r'stands out by its length$|(has|is) \d+ (of \d+ )?characters');
  bool isProblem(CourseIssue issue) => !length.hasMatch(issue.message);

  for (final language in languageNames.keys.where((code) => code != 'en')) {
    test('every course and lesson is there in $language, with the same moves', () {
      Map<String, String> files(String path) => {
        for (final file in Directory(path).listSync().whereType<File>())
          if (!file.uri.pathSegments.last.startsWith('.'))
            file.uri.pathSegments.last: file.readAsStringSync(),
      };
      for (final folder in ['courses', 'lessons']) {
        final english = files('assets/$folder');
        final translated = files('assets/$folder/$language');
        expect(translated.keys.toSet(), english.keys.toSet(), reason: folder);
        for (final MapEntry(key: name, value: text) in translated.entries) {
          if (folder == 'lessons') {
            final read = parseLessons(text);
            expect(read.issues.where(isProblem), isEmpty, reason: name);
            expect(
              [for (final lesson in read.group!.lessons) (lesson.id, lesson.steps.length)],
              [
                for (final lesson in parseLessons(english[name]!).group!.lessons)
                  (lesson.id, lesson.steps.length),
              ],
              reason: name,
            );
            continue;
          }
          List<(String, String)> lines(Course course) => [
            for (final chapter in course.chapters)
              (chapter.id, chapter.moves.map((move) => move.san).join(' ')),
          ];
          final read = parseCourse(text, isProven: true);
          expect(read.issues.where(isProblem), isEmpty, reason: name);
          expect(lines(read.course!), lines(parseCourse(english[name]!, isProven: true).course!));
        }
      }
      expect(
        File('pubspec.yaml').readAsStringSync(),
        allOf(contains('- assets/courses/$language/\n'), contains('- assets/lessons/$language/\n')),
      );
    });
  }

  late final ContentDatabase content;
  setUpAll(
    () => content = ContentDatabase(sqlite3.open('assets/content.db', mode: OpenMode.readOnly)),
  );
  tearDownAll(() => content.close());

  test('every opening leads to puzzles that fit it', () {
    String? puzzles(String id) =>
        content.puzzlesFor(allCourses.firstWhere((course) => course.id == id))?.name;
    expect(puzzles('italian-game'), 'Italian Game');
    expect(puzzles('caro-kann'), 'Caro-Kann Defense');
    expect(puzzles('sicilian-najdorf'), 'Sicilian Defense');
    // Its lines go to many openings, which have only the first moves in common.
    expect(puzzles('open-games-black'), "King's Pawn Game");
    expect(allCourses.where((course) => content.puzzlesFor(course) == null), isEmpty);
  });

  test('new content of the same size replaces the old', () async {
    final folder = Directory.systemTemp.createTempSync('tabiya');
    addTearDown(() => folder.deleteSync(recursive: true));
    ByteData build(int version, String name) {
      final file = File('${folder.path}/$version.db');
      sqlite3.open(file.path)
        ..execute('CREATE TABLE openings (name TEXT)')
        ..execute('INSERT INTO openings VALUES (?)', [name])
        ..execute('PRAGMA user_version = $version')
        ..close();
      return ByteData.sublistView(file.readAsBytesSync());
    }

    final (first, second) = (build(1, 'old'), build(2, 'new'));
    expect(first.lengthInBytes, second.lengthInBytes);
    final installed = File('${folder.path}/content.db');
    await ContentDatabase.install(first, installed);
    final written = installed.lastModifiedSync();
    await ContentDatabase.install(first, installed);
    expect(installed.lastModifiedSync(), written, reason: 'the same version is not written again');
    await ContentDatabase.install(second, installed);
    final db = sqlite3.open(installed.path);
    expect(db.select('SELECT name FROM openings').single['name'], 'new');
    db.close();
  });

  test('openings are named, also when reached in another order', () {
    expect(content.openingName(positionKey(after('e4 e5 Nf3 Nc6 Bc4'))), 'Italian Game');
    expect(content.openingName(positionKey(after('Nf3 Nc6 e4 e5 Bc4'))), 'Italian Game');
    expect(content.openingName(positionKey(after('a3 h5 b3 h4'))), isNull);
  });

  test('statistics are plausible and every counted move is legal', () {
    final first = content.stats(positionKey(Chess.initial));
    expect(first.first.uci, 'e2e4');
    expect(first.fold(0, (n, m) => n + m.total), greaterThan(2000000));
    for (final line in ['e4 e5 Nf3 Nc6 Bc4', 'd4 d5 c4', 'e4 c5 Nf3 d6 d4 cxd4 Nxd4 Nf6 Nc3 a6']) {
      final position = after(line);
      final moves = content.stats(positionKey(position));
      expect(moves, isNotEmpty, reason: line);
      for (final move in moves) {
        expect(position.isLegal(position.normalizeMove(Move.parse(move.uci)!)), isTrue);
      }
    }
  });

  test('a sample of puzzles at every strength is playable to the end', () {
    for (var rating = 500; rating < 2800; rating += 100) {
      final puzzles = content.puzzles(rating: rating, count: 40);
      expect(puzzles, hasLength(40));
      for (final puzzle in puzzles) {
        Position position = Chess.fromSetup(Setup.parseFen(puzzle.fen));
        // The opponent moves first, so the learner always has the last word.
        expect(puzzle.moves.length.isEven, isTrue);
        for (final uci in puzzle.moves) {
          final move = position.normalizeMove(Move.parse(uci)!);
          expect(position.isLegal(move), isTrue, reason: '${puzzle.fen} $uci');
          position = position.play(move);
        }
      }
    }
  });

  test('no text has the same name as another, which would silently replace it', () {
    final names = RegExp(
      r'^  "([^"]+)":',
      multiLine: true,
    ).allMatches(File('lib/l10n/app_en.arb').readAsStringSync()).map((m) => m.group(1)).toList();
    expect(names, isNotEmpty);
    expect(names.toSet().length, names.length);
  });
}
