import 'dart:async';

import 'package:dartchess/dartchess.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart' hide Evaluation;
import 'package:tabiya/analyse/analysis_controller.dart';
import 'package:tabiya/analyse/analysis_screen.dart';
import 'package:tabiya/analyse/analysis_store.dart';
import 'package:tabiya/analyse/engine_watch.dart';
import 'package:tabiya/analyse/evaluation.dart';
import 'package:tabiya/analyse/explorer_panel.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/l10n/app_localizations_en.dart';
import 'package:tabiya/openings/course_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

Move move(String uci) => Move.parse(uci)!;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('an analysis', () {
    late AppDatabase database;
    var now = DateTime(2027, 1, 4, 9);
    setUp(
      () =>
          database = AppDatabase(executor: NativeDatabase.memory(), courses: () async => const []),
    );
    tearDown(() => database.close());

    AnalysisController open({MoveTree? tree, int? id, String? title}) {
      final analysis = AnalysisController(
        tree: tree ?? MoveTree(),
        id: id,
        title: title,
        openingName: (key) => key.startsWith('rnbqkbnr/pppp1ppp/8/4p3/4P3/') ? "King's Pawn" : null,
        save: (id, {required pgn, required title, opening}) =>
            database.saveAnalysis(id: id, pgn: pgn, title: title, opening: opening, now: now),
        delete: database.deleteAnalysis,
      );
      addTearDown(analysis.dispose);
      return analysis;
    }

    Future<List<SavedAnalysis>> rows() => database.watchAnalyses().first;

    test('is saved once a move is added, and in one row however fast they come', () async {
      final analysis = open();
      await analysis.saved;
      expect(await rows(), isEmpty);
      analysis
        ..play(move('e2e4'))
        ..play(move('e7e5'))
        ..play(move('g1f3'));
      await analysis.saved;
      final saved = (await rows()).single;
      expect(saved.pgn, contains('1. e4 e5 2. Nf3'));
      expect((saved.title, saved.opening), (null, "King's Pawn"));
      expect(analysis.id, saved.id);
    });

    test('is not saved for only stepping through it', () async {
      final analysis = open(tree: MoveTree.fromPgn('1. e4 e5 2. Nf3 (2. f4) *'));
      analysis
        ..forward()
        ..forward()
        ..play(move('f2f4'))
        ..back();
      await analysis.saved;
      expect(analysis.at.san, 'e5');
      expect(await rows(), isEmpty);
    });

    test('keeps comments, signs, branches and its name', () async {
      final analysis = open(title: 'A game')..play(move('e2e4'));
      analysis
        ..describe(analysis.at, comment: 'Takes the centre', sign: MoveSign.good)
        ..back()
        ..play(move('d2d4'))
        ..promote(analysis.at)
        ..rename('  My start ');
      await analysis.saved;
      final saved = (await rows()).single;
      expect(saved.title, 'My start');
      final again = MoveTree.fromPgn(saved.pgn)!;
      expect([for (final node in again.start.children) node.san], ['d4', 'e4']);
      final e4 = again.start.children.last;
      expect((e4.comment, e4.sign), ('Takes the centre', MoveSign.good));
    });

    test('taking out the move on the board steps back', () async {
      final analysis = open(tree: MoveTree.fromPgn('1. e4 e5 2. Nf3 Nc6 *'));
      for (var i = 0; i < 4; i++) {
        analysis.forward();
      }
      analysis.remove(analysis.tree.start.next!.next!);
      expect(analysis.at.san, 'e4');
      expect(analysis.tree.start.last.san, 'e4');
    });

    test('a deleted one is not saved again', () async {
      final analysis = open()..play(move('e2e4'));
      final id = await analysis.forget();
      if (id != null) await database.deleteAnalysis(id);
      analysis.play(move('e7e5'));
      await analysis.saved;
      expect(await rows(), isEmpty);
    });

    test('leaves no row once every move is taken out, and gets one again with the next', () async {
      final analysis = open()..play(move('e2e4'));
      await analysis.saved;
      expect(await rows(), hasLength(1));
      analysis.remove(analysis.at);
      await analysis.saved;
      expect(await rows(), isEmpty);
      expect(analysis.id, isNull);
      analysis.play(move('d2d4'));
      await analysis.saved;
      final saved = (await rows()).single;
      expect(saved.pgn, contains('1. d4'));
      expect(analysis.id, saved.id);
    });

    test('stays without a move while there is a comment, and can be opened again', () async {
      final analysis = open(tree: MoveTree.fromPgn('{ My plan } 1. e4 *'));
      analysis.remove(analysis.tree.start.next!);
      await analysis.saved;
      final page = savedAnalysis((await rows()).single)! as AnalysisScreen;
      expect(page.tree.isEmpty, isTrue);
      expect(page.tree.start.comment, 'My plan');
    });

    test('goes on saving after a save that failed, and can still be deleted', () async {
      var isFull = true;
      AnalysisController failing() {
        final analysis = AnalysisController(
          tree: MoveTree(),
          openingName: (_) => null,
          save: (id, {required pgn, required title, opening}) async {
            if (isFull) throw StateError('disk full');
            return database.saveAnalysis(
              id: id,
              pgn: pgn,
              title: title,
              opening: opening,
              now: now,
            );
          },
          delete: database.deleteAnalysis,
        );
        addTearDown(analysis.dispose);
        return analysis;
      }

      final lost = failing()..play(move('e2e4'));
      expect(await lost.forget(), isNull);
      final analysis = failing()..play(move('e2e4'));
      final first = expectLater(analysis.saved, throwsStateError);
      analysis.play(move('e7e5'));
      await first;
      isFull = false;
      analysis.play(move('g1f3'));
      await analysis.saved;
      expect((await rows()).single.pgn, contains('1. e4 e5 2. Nf3'));
      expect(await analysis.forget(), analysis.id);
    });

    test('the one changed last comes first', () async {
      final first = open()..play(move('e2e4'));
      await first.saved;
      now = now.add(const Duration(minutes: 1));
      final second = open()..play(move('d2d4'));
      await second.saved;
      now = now.add(const Duration(minutes: 1));
      first.play(move('c7c5'));
      await first.saved;
      expect([for (final row in await rows()) row.id], [first.id, second.id]);
    });
  });

  group('the engine beside the board', () {
    final tree = MoveTree.fromPgn('1. e4 e5 2. Nf3 Nc6 *')!;
    final e4 = tree.start.next!;

    Future<void> wait() => Future<void>.delayed(const Duration(milliseconds: 5));
    EngineWatch watch(FakeHub hub) {
      final engine = EngineWatch(hub);
      addTearDown(engine.dispose);
      return engine;
    }

    test('stays silent until it is asked', () async {
      final hub = FakeHub();
      final engine = watch(hub)..look(e4, startFen: null);
      await wait();
      expect((hub.looks, engine.opinion), (0, null));
      engine.turn(on: true);
      await wait();
      expect((hub.looks, engine.isThinking), (1, false));
      expect(engine.opinion!.lines.first.moves, isNotEmpty);
    });

    test('knows a position it has seen', () async {
      final hub = FakeHub();
      final engine = watch(hub)
        ..turn(on: true)
        ..look(e4, startFen: null);
      await wait();
      engine.look(e4.next!, startFen: null);
      await wait();
      engine.look(e4, startFen: null);
      await wait();
      expect(hub.looks, 2);
      expect(engine.opinion, isNotNull);
    });

    test('forgets the last position when the learner moves on quickly', () async {
      final hub = FakeHub()..gate = Completer<void>();
      final engine = watch(hub)
        ..turn(on: true)
        ..look(e4, startFen: null)
        ..look(e4.next!, startFen: null);
      hub.gate!.complete();
      await wait();
      expect(engine.opinion, isNotNull);
      expect(engine.isThinking, isFalse);
      // The search for the first position was given up, so nothing was learned about it.
      hub.gate = Completer<void>();
      engine.look(e4, startFen: null);
      expect(engine.opinion, isNull);
      hub.gate!.complete();
      await wait();
    });

    test('goes deeper step by step, and no further than the last one', () async {
      final hub = FakeHub();
      final engine = watch(hub)
        ..turn(on: true)
        ..look(e4, startFen: null);
      await wait();
      for (var i = 1; i < EngineWatch.steps.length; i++) {
        expect(engine.canGoDeeper, isTrue);
        engine.deeper();
        await wait();
        expect(engine.opinion!.effort, i);
      }
      expect(engine.canGoDeeper, isFalse);
    });

    test('rests while the app is away and goes on afterwards', () async {
      final hub = FakeHub();
      final engine = watch(hub)
        ..pause()
        ..turn(on: true)
        ..look(e4, startFen: null);
      await wait();
      expect(hub.looks, 0);
      engine.resume();
      await wait();
      expect((hub.looks, engine.opinion != null), (1, true));
    });

    test('says when it does not answer, and can be asked again', () async {
      final hub = FakeHub()..isBroken = true;
      final engine = watch(hub)
        ..turn(on: true)
        ..look(e4, startFen: null);
      await wait();
      expect((engine.isBroken, engine.isThinking), (true, false));
      hub.isBroken = false;
      engine.retry();
      await wait();
      expect((engine.isBroken, engine.opinion != null), (false, true));
    });

    test('says so too when the engine cannot even start', () async {
      final hub = _CannotStart();
      final engine = watch(hub)
        ..turn(on: true)
        ..look(e4, startFen: null);
      await wait();
      expect((engine.isBroken, engine.isThinking), (true, false));
      hub.isMissing = false;
      engine.retry();
      await wait();
      expect((engine.isBroken, engine.opinion != null), (false, true));
    });

    test('shows what the other side would do if it could move', () async {
      final position = tree.start.last.position;
      final engine = watch(FakeHub())
        ..turn(on: true)
        ..look(tree.start.last, startFen: null)
        ..showThreat(on: true);
      await wait();
      final from = Square.parse(engine.threat!.substring(0, 2))!;
      expect(position.board.pieceAt(from)!.color, position.turn.opposite);
      engine.showThreat(on: false);
      expect(engine.threat, isNull);
    });
  });

  test('a side in check has no threat to look for', () {
    final tree = MoveTree.fromPgn('1. e4 f5 2. Qh5+ *')!;
    expect(afterPassing(tree.start.last.position), isNull);
    expect(afterPassing(Chess.initial), contains(' b KQkq - '));
  });

  test('scores are told from the side of White', () {
    final strings = StringsEn();
    final white = Chess.initial;
    final black = white.play(move('e2e4'));
    String both(Score score, Position position) {
      final evaluation = Evaluation(score, position);
      return '${evaluation.short(strings)}: ${evaluation.long(strings)}';
    }

    expect(both(const Score.centipawns(130), white), '+1.3: White is slightly better');
    expect(both(const Score.centipawns(230), black), '−2.3: Black is clearly better');
    expect(both(const Score.centipawns(-3), white), '0.0: About equal');
    expect(both(const Score.centipawns(-900), black), '+9.0: White is winning');
    expect(both(const Score.mate(3), black), '−M3: Black mates in 3');
    final ending = Chess.fromSetup(Setup.parseFen('8/8/8/4k3/8/8/4PK2/8 b - - 0 1'));
    expect(both(const Score.centipawns(-20000), ending), '1–0: White wins');
    expect(both(const Score.centipawns(40), ending), '½: A draw');
    expect(Evaluation(const Score.centipawns(40), ending).share, 0.5);
  });

  test('statistics can be read for some of the players', () {
    const stats = [
      MoveStats('e2e4', [MoveCount(1, 0, 0), MoveCount(9, 1, 5), MoveCount.zero, MoveCount.zero]),
      MoveStats('d2d4', [MoveCount(3, 0, 2), MoveCount(1, 0, 1), MoveCount.zero, MoveCount.zero]),
    ];
    expect([for (final m in popularMoves(stats, null)) m.uci], ['e2e4', 'd2d4']);
    expect([for (final m in popularMoves(stats, RatingBand.under1200)) m.uci], ['d2d4', 'e2e4']);
    expect(popularMoves(stats, RatingBand.from2000), isEmpty);
  });

  test('a course opens as a tree that holds all its lines', () {
    final chapter = italian.chapters[2];
    final (tree, at) = courseTree(italian, chapter);
    expect(at.moves, [for (final move in chapter.moves) move.uci]);
    expect(at.isMain, isTrue);
    expect(at.path.first.comment, chapter.moves.first.why ?? '');
    final lines = {for (final line in tree.lines) line.last.moves.join(' ')};
    for (final chapter in italian.chapters) {
      final moves = [for (final move in chapter.moves) move.uci].join(' ');
      expect(lines.any((line) => line.startsWith(moves)), isTrue, reason: chapter.id);
    }
  });
}

/// An engine whose plugin fails, which is no `EngineFailure`.
class _CannotStart extends FakeHub {
  bool isMissing = true;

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
    if (isMissing) throw StateError('the plugin could not start');
    return super.analyse(startFen: startFen, moves: moves, cancellation: cancellation);
  }
}
