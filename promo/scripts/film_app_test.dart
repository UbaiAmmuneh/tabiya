import 'dart:io';
import 'dart:ui' show ImageByteFormat;

import 'package:chessground/chessground.dart';
import 'package:flutter/material.dart' show Icons;
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/analyse/analysis_screen.dart';
import 'package:tabiya/engine/engine_hub.dart';
import 'package:tabiya/learn/puzzle_screen.dart';
import 'package:tabiya/openings/course_screen.dart';
import 'package:tabiya/openings/lesson_screen.dart';
import 'package:tabiya/openings/openings_screen.dart';
import 'package:tabiya/openings/replies_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// `flutter test` runs in the app's folder.
const out = '../promo/app';

/// Records what is on the screen, one picture for every 1/30 s of the app's own clock.
class Rec {
  Rec(this.tester, this.name);
  final WidgetTester tester;
  final String name;
  late final Process ffmpeg;
  int frames = 0;
  int _shown = 0;

  Future<void> start() async => ffmpeg = (await tester.runAsync(() => Process.start('ffmpeg', [
        '-v', 'error', '-y', '-f', 'rawvideo', '-pix_fmt', 'rgba', '-s', '1170x2532', '-r', '30', '-i', '-',
        '-vf', 'scale=out_color_matrix=bt709:out_range=tv,format=yuv420p', '-c:v', 'libx264', '-preset', 'medium', '-crf', '6',
        '-colorspace', 'bt709', '-color_primaries', 'bt709', '-color_trc', 'bt709', '$out/$name.mp4',
      ])))!;

  Future<void> shoot([int times = 1]) async {
    final layer = tester.renderObject<RenderRepaintBoundary>(
      find.descendant(of: find.byType(WidgetsApp), matching: find.byType(RepaintBoundary)).first,
    );
    await tester.runAsync(() async {
      final image = await layer.toImage(pixelRatio: 3);
      final bytes = (await image.toByteData(format: ImageByteFormat.rawRgba))!.buffer.asUint8List();
      image.dispose();
      for (var i = 0; i < times; i++) {
        ffmpeg.stdin.add(bytes);
      }
      await ffmpeg.stdin.flush();
    });
    frames += times;
  }

  /// Lets the app run up to this many frames since the start, and records them.
  Future<void> until(int frame) async {
    while (frames < frame) {
      _shown++;
      await tester.pump(Duration(microseconds: _shown * 100000 ~/ 3 - (_shown - 1) * 100000 ~/ 3));
      await shoot();
    }
  }

  Future<void> end() async {
    await tester.runAsync(() async {
      await ffmpeg.stdin.close();
      stderr.write(await ffmpeg.stderr.transform(const SystemEncoding().decoder).join());
      await ffmpeg.exitCode;
    });
    // ignore: avoid_print
    print('TAKE $name $frames');
  }
}

/// What Stockfish says about these positions, as asked on this Mac.
class RealAnswers extends FakeHub {
  /// By the number of moves played and the last of them: score and line for the side to move.
  static const _known = {
    '9 h2h3': [(-55, 'g4f3 d1f3 g8f6 c3e2 c6a5 c4b5 c7c6 b5d3'), (-59, 'g4e6 c4b3 g8f6 d2d4 c6d4 f3d4 e5d4 d1d4'), (-89, 'g4d7 d2d4 e5d4 f3d4 g8f6 c1e3 g7g6 d1d2')],
    '10 g4h5': [(238, 'f3e5 c6e5 d1h5 e5c4 h5b5 c7c6 b5c4 g8f6'), (126, 'g2g4 h5g6 d2d4 g8f6 d4d5 c6b8 c4d3 c7c6'), (101, 'a2a3 g8f6 g2g4 h5g6 d2d3 c6d4 c1e3 d4e6')],
    '10 g4f3': [(54, 'd1f3 g8f6 c3e2 c6a5 c4b5 c7c6 b5d3 d6d5'), (-11, 'g2f3 g7g6 d2d3 f8g7 f3f4 g8f6 f4e5 d6e5'), (-558, 'c4f7 e8f7 d1f3 g8f6 e1g1 f8e7 c3d5 c6d4')],
    '11 d1f3': [(-55, 'g8f6 c3e2 c6a5 c4b5 c7c6 b5d3 d6d5 e1g1'), (-59, 'd8d7 c3e2 c6a5 c4d3 g7g6 c2c3 f8g7 d3c2'), (-118, 'd8f6 f3d1 f6d8 a2a4 g8f6 d2d3 f8e7 e1g1')],
    '11 f3e5': [(-238, 'c6e5 d1h5 e5c4 h5b5 c7c6 b5c4 g8f6 c4b3'), (-272, 'd6e5 d1h5 d8d7 h5g4 d7d6 a2a3 g8h6 g4g5'), (-329, 'd8g5 e5g4 g5h4 g2g3 h5g4 d1g4 h4e7 g4d1')],
  };

  @override
  Future<SearchResult> analyse({
    String? startFen,
    List<String> moves = const [],
    SearchLimit limit = const SearchLimit(),
    int lines = 1,
    void Function(List<EngineLine>)? onUpdate,
    SearchPriority priority = SearchPriority.coach,
    Cancellation? cancellation,
  }) async {
    List<EngineLine> found;
    if (moves.length == 12 && moves.last == 'h5d1') {
      // What White has after the queen is taken.
      found = const [
        EngineLine(rank: 1, depth: 21, score: Score.mate(2), moves: ['c4f7', 'e8e7', 'c3d5']),
        EngineLine(rank: 2, depth: 21, score: Score.centipawns(-552), moves: ['e5f7', 'd8f6', 'f7h8', 'd1c2', 'd2d4', 'd6d5']),
        EngineLine(rank: 3, depth: 21, score: Score.centipawns(-694), moves: ['e5c6', 'b7c6', 'c3d1', 'a8b8', 'e1g1', 'd6d5']),
      ];
    } else if (moves.length == 13) {
      found = const [EngineLine(rank: 1, depth: 21, score: Score.mate(-1), moves: ['e8e7', 'c3d5'])];
    } else if (moves.length == 14) {
      found = const [
        EngineLine(rank: 1, depth: 21, score: Score.mate(1), moves: ['c3d5']),
        EngineLine(rank: 2, depth: 21, score: Score.centipawns(-646), moves: ['e5c6', 'b7c6', 'f7g8', 'h8g8', 'c3d1', 'e7e8']),
        EngineLine(rank: 3, depth: 21, score: Score.centipawns(-797), moves: ['f7g8', 'd6e5', 'g8b3', 'd1h5', 'd2d4', 'e7e8']),
      ];
    } else {
      final known = _known['${moves.length} ${moves.lastOrNull}'];
      if (known == null) return super.analyse(startFen: startFen, moves: moves, cancellation: cancellation);
      found = [
        for (final (i, (score, line)) in known.indexed)
          EngineLine(rank: i + 1, depth: 21, score: Score.centipawns(score), moves: line.split(' ')),
      ];
    }
    return SearchResult(bestMove: found.first.moves.first, lines: found.take(lines).toList());
  }
}

Future<void> pieces(WidgetTester tester) async {
  await tester.runAsync(
    () => ChessgroundImages.instance.loadAll(PieceSet.cburnettAssets, devicePixelRatio: 3),
  );
  await tester.pump();
}

void main() {
  final book = ReplyBook.parse(File('assets/replies.txt').readAsStringSync());
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
    Directory(out).createSync(recursive: true);
  });

  testWidgets('trap', (tester) async {
    final app = TestApp(courses: allCourses, hub: RealAnswers());
    final tree = MoveTree.fromPgn('1. e4 e5 2. Nf3 Nc6 3. Bc4 d6 4. Nc3 Bg4 5. h3 Bh5 6. Nxe5 Bxd1 7. Bxf7+ Ke7 8. Nd5# *')!;
    var node = tree.start;
    while (node.next != null) {
      node = node.next!;
    }
    await app.pump(tester, home: AnalysisScreen(tree: tree, at: node.parent!));
    await pieces(tester);
    await settle(tester);
    await tester.tap(find.text('Engine').last);
    await settle(tester);
    await tester.tap(find.text('3'));
    await settle(tester);
    await tester.tap(find.byTooltip('Forward one move'));
    await settle(tester);
    final rec = Rec(tester, 'trap');
    await rec.start();
    // Back to 5. h3 in eighth notes, and there the move that saves Black.
    for (final at in [15, 23, 30, 38, 45, 53]) {
      await rec.until(at);
      await tester.tap(find.byTooltip('Back one move'));
    }
    await rec.until(84);
    await tapSquare(tester, 'g4');
    await rec.until(88);
    await tapSquare(tester, 'f3');
    await rec.until(114);
    await tapSquare(tester, 'd1');
    await rec.until(118);
    await tapSquare(tester, 'f3');
    await rec.until(195);
    await rec.end();
    await app.close(tester);
  });

  testWidgets('map', (tester) async {
    final app = TestApp(courses: allCourses, replies: book);
    for (final chapter in italian.chapters.take(7)) {
      await live(tester, () => app.database.markLearned(chapter.id, app.now));
    }
    await app.pump(tester, home: CourseScreen(course: italian));
    await settle(tester);
    final rec = Rec(tester, 'map');
    await rec.start();
    final list = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    for (var i = 0; i < 90; i++) {
      final u = i / 89;
      list.jumpTo(2600 * (u * u * (3 - 2 * u)));
      await rec.until(i + 1);
    }
    await rec.end();
    await tester.pumpWidget(const SizedBox());
    await app.pump(tester, home: RepliesScreen(course: italian, chapter: italian.chapters.first));
    await settle(tester);
    final more = Rec(tester, 'replies');
    await more.start();
    final other = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    for (var i = 0; i < 75; i++) {
      final u = i / 74;
      other.jumpTo(other.maxScrollExtent.clamp(0, 2400) * (u * u * (3 - 2 * u)));
      await more.until(i + 1);
    }
    await more.end();
    await app.close(tester);
  });

  testWidgets('warn', (tester) async {
    // An Italian Game in which White takes on e5 too early. The numbers are Stockfish's.
    const bot = {1: 'e7e5', 3: 'b8c6', 5: 'g8f6'};
    const lines = ['e2e4 e7e5', 'e7e5 g1f3', 'g1f3 b8c6', 'b8c6 f1c4', 'f1c4 g8f6', 'g8f6 d2d3', 'd2d3 f8c5 c2c3', 'c6e5 c4b3 f8c5'];
    const scores = [30, -25, 30, -25, 30, -20, 25, 320];
    final app = TestApp(
      courses: allCourses,
      hub: FakeHub(
        bot: (moves) => bot[moves.length],
        eval: (moves) => PositionEval(Score.centipawns(scores[moves.length]), lines[moves.length].split(' ')),
      ),
    );
    await app.pump(tester);
    await pieces(tester);
    await settle(tester);
    await tapText(tester, 'Play');
    await settle(tester);
    await tapText(tester, 'White');
    await settle(tester);
    await tapText(tester, 'Start the game');
    await settle(tester);
    for (final move in ['e2e4', 'g1f3', 'f1c4']) {
      await tapMove(tester, move);
      await settle(tester);
    }
    final rec = Rec(tester, 'warn');
    await rec.start();
    await rec.until(8);
    await tapSquare(tester, 'f3');
    await rec.until(12);
    await tapSquare(tester, 'e5');
    await rec.until(66);
    await tester.tap(find.text('Take it back'));
    await rec.until(100);
    await rec.end();
    await app.close(tester);
  });

  testWidgets('list', (tester) async {
    final app = TestApp(courses: allCourses, replies: book);
    await app.pump(tester);
    await tester.tap(find.text('Openings'));
    await settle(tester);
    for (var i = 0; i < 12; i++) {
      final closed = find.byIcon(Icons.expand_more);
      if (closed.evaluate().isEmpty) break;
      await tester.ensureVisible(closed.first);
      await tester.pump();
      await tester.tap(closed.first);
      await settle(tester);
    }
    final list = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    // ignore: avoid_print
    print('LOOK list ${list.maxScrollExtent}');
    list.jumpTo(0);
    await settle(tester);
    final rec = Rec(tester, 'list');
    await rec.start();
    for (var i = 0; i < 75; i++) {
      final u = i / 74;
      list.jumpTo(list.maxScrollExtent * (u * u * (3 - 2 * u)));
      await rec.until(i + 1);
    }
    await rec.end();
    await app.close(tester);
  });

  testWidgets('english', (tester) async {
    final app = TestApp(courses: allCourses, replies: book);
    final chapter = italian.chapters.first;
    await live(tester, () => app.database.markLearned(chapter.id, app.now.subtract(const Duration(days: 1))));
    await app.pump(tester, home: LessonScreen(course: italian, chapter: chapter));
    await pieces(tester);
    await settle(tester);
    final rec = Rec(tester, 'english');
    await rec.start();
    await rec.shoot(4);
    await rec.end();
    await app.close(tester);
  });

  testWidgets('puzzles', (tester) async {
    final app = TestApp(courses: allCourses);
    await app.pump(tester);
    await pieces(tester);
    await tester.tap(find.text('Learn'));
    await settle(tester);
    await tapText(tester, 'Puzzles');
    await settle(tester);
    await tapText(tester, 'Mixed puzzles');
    await settle(tester);
    final rec = Rec(tester, 'puzzles');
    await rec.start();
    for (var n = 0; n < 8; n++) {
      final puzzle = tester.widget<PuzzleBoard>(find.byType(PuzzleBoard)).puzzle;
      final moves = puzzle.puzzle.moves;
      final from = rec.frames;
      await rec.until(from + 4);
      for (var i = 1; i < moves.length; i += 2) {
        await tapSquare(tester, moves[i].substring(0, 2));
        await rec.until(rec.frames + 2);
        await tapSquare(tester, moves[i].substring(2, 4));
        if (moves[i].length > 4) {
          await settle(tester);
          await tapSquare(tester, '${moves[i][2]}${moves[i][3] == '8' ? 8 - 'qnrb'.indexOf(moves[i][4]) : 1 + 'qnrb'.indexOf(moves[i][4])}');
        }
        await rec.until(rec.frames + 34);
      }
      // ignore: avoid_print
      print('PUZZLE $n from $from to ${rec.frames} moves ${moves.join(' ')}');
      if (find.text('Next puzzle').evaluate().isEmpty) break;
      await tester.tap(find.text('Next puzzle'));
      await settle(tester);
    }
    await rec.end();
    await app.close(tester);
  });
}
