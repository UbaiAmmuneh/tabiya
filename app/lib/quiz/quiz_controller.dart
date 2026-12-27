import 'dart:async';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/board.dart';

/// Runs a list of questions, one answer each.
class QuizController extends ChangeNotifier {
  QuizController({
    required this.questions,
    required this.onDone,
    this.onMissedMove,
    TaughtMoves? taught,
    this.limit,
    this.pause = const Duration(milliseconds: 450),
  }) : assert(questions.isNotEmpty),
       _taught = taught ?? TaughtMoves.none {
    board = ChessboardController(game: boardData(Chess.initial));
    _ask();
  }

  final List<Question> questions;

  /// Called once, with every question that was answered.
  final void Function(List<({Question question, bool correct})> answers) onDone;

  /// A move the learner should have known. It comes back for review sooner.
  final void Function(CourseMove move)? onMissedMove;

  /// In a speed run: the time for the whole run, which also ends at the first miss.
  final Duration? limit;
  final Duration pause;
  final TaughtMoves _taught;

  late final ChessboardController board;
  final answers = <({Question question, bool correct})>[];

  /// Whether the current question was answered right. Null while it is open.
  bool? correct;

  /// The choice picked, in questions with choices.
  int? picked;

  /// The square tapped, in questions about squares.
  Square? tapped;

  /// A good move that is not the one asked for. The question stays open.
  CourseMove? alsoGood;

  bool isDone = false;
  int _index = 0;
  int _step = 0;
  bool _busy = false;
  bool _disposed = false;
  Timer? _clock;
  Duration _left = Duration.zero;

  bool get isSpeedRun => limit != null;
  int get index => _index;
  Question get question => questions[_index];
  Duration get timeLeft => _left;
  int get score => answers.where((a) => a.correct).length;

  /// The move being asked for now, in questions answered on the board.
  CourseMove? get expected => switch (question) {
    final MoveQuestion q => q.moves[_step],
    _ => null,
  };

  void _ask() {
    correct = null;
    picked = null;
    tapped = null;
    alsoGood = null;
    _step = 0;
    if (isSpeedRun && _clock == null) {
      _left = limit!;
      _clock = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    }
    _show();
  }

  void _tick() {
    _left -= const Duration(seconds: 1);
    if (_left <= Duration.zero) {
      _finish();
    } else {
      notifyListeners();
    }
  }

  void _show() {
    final asking = correct == null && !_busy;
    board.updatePosition(switch (question) {
      MoveQuestion(:final chapter) => boardData(
        expected!.before,
        lastMove: expected!.ply == 0 ? null : Move.parse(chapter.moves[expected!.ply - 1].uci),
        player: asking ? chapter.side : null,
      ),
      final ThreatQuestion q => boardData(
        q.position,
        lastMove: Move.parse(q.move.uci),
        player: asking ? q.move.mover : null,
      ),
      final SquareQuestion q => boardData(_without(q.chapter.end, q.home)),
      ChoiceQuestion(kind: QuizKind.structure, :final move) => _pawnsOnly(move),
      ChoiceQuestion(kind: QuizKind.why, :final move) => boardData(move.before),
      ChoiceQuestion(:final move) => _after(move),
      VerdictQuestion(:final move) => boardData(move.before),
      OrderQuestion(:final first) => boardData(first.before),
    });
  }

  static GameData _after(CourseMove move) =>
      boardData(Chess.fromSetup(Setup.parseFen(move.fenAfter)), lastMove: Move.parse(move.uci));

  static Position _without(Position position, Square square) =>
      position.copyWith(board: position.board.removePieceAt(square));

  /// A position without kings is not a chess position, so this shows bare pieces.
  static GameData _pawnsOnly(CourseMove move) {
    final board = Setup.parseFen(move.fenAfter).board;
    var pawns = Board.empty;
    for (final square in board.pawns.squares) {
      pawns = pawns.setPieceAt(square, board.pieceAt(square)!);
    }
    return GameData(
      fen: '${pawns.fen} w - - 0 1',
      playerSide: PlayerSide.none,
      sideToMove: Side.white,
      validMoves: const {},
    );
  }

  /// A move made on the board, for questions answered there.
  void play(Move move) {
    if (correct != null || _busy) return;
    alsoGood = null;
    switch (question) {
      case final ThreatQuestion q:
        final right = Move.parse(q.threat.uci)!;
        final isRight = sameMove(q.position, right, move);
        board.updatePosition(boardData(q.position.play(right), lastMove: right));
        _answer(isRight);
      case final MoveQuestion q:
        final wanted = expected!;
        if (wanted.matches(move)) {
          _played(q, wanted);
          return;
        }
        final other =
            wanted.alternatives
                .where((m) => m.verdict == MoveVerdict.alternative && m.matches(move))
                .firstOrNull ??
            _taught.instead(wanted, move);
        if (other != null) {
          alsoGood = other;
          _show();
          notifyListeners();
          return;
        }
        onMissedMove?.call(wanted);
        // Shows the right move, never the wrong one.
        board.updatePosition(_after(wanted));
        _answer(false);
      default:
        break;
    }
  }

  void _played(MoveQuestion question, CourseMove move) {
    board.updatePosition(_after(move));
    if (_step == question.moves.length - 1) {
      _answer(true);
      return;
    }
    HapticFeedback.lightImpact();
    unawaited(_continueLine());
  }

  /// Plays the opponent's reply, then asks for the next move of the line.
  Future<void> _continueLine() async {
    _busy = true;
    notifyListeners();
    await Future<void>.delayed(pause);
    if (_disposed) return;
    _step++;
    board.updatePosition(_after(expected!));
    await Future<void>.delayed(pause);
    if (_disposed) return;
    _step++;
    _busy = false;
    _show();
    notifyListeners();
  }

  void choose(int choice) {
    if (correct != null) return;
    picked = choice;
    _answer(switch (question) {
      final ChoiceQuestion q => choice == q.answer,
      final VerdictQuestion q => (choice == 0) == q.isGood,
      OrderQuestion() => choice == 0,
      _ => throw StateError('This question has no choices'),
    });
  }

  void tapSquare(Square square) {
    if (question case final SquareQuestion q when correct == null) {
      tapped = square;
      board.updatePosition(_after(q.chapter.moves.last));
      _answer(square == q.home);
    }
  }

  void _answer(bool right) {
    correct = right;
    right ? HapticFeedback.lightImpact() : HapticFeedback.heavyImpact();
    answers.add((question: question, correct: right));
    if (isSpeedRun) {
      unawaited(_nextInSpeedRun(right));
    }
    notifyListeners();
  }

  Future<void> _nextInSpeedRun(bool right) async {
    if (!right) {
      _clock?.cancel();
      return;
    }
    await Future<void>.delayed(pause ~/ 2);
    if (!_disposed && !isDone) next();
  }

  void next() {
    if (_index == questions.length - 1 || (isSpeedRun && correct == false)) {
      _finish();
      return;
    }
    _index++;
    _ask();
    notifyListeners();
  }

  void _finish() {
    if (isDone) return;
    _clock?.cancel();
    isDone = true;
    onDone(answers);
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _clock?.cancel();
    board.dispose();
    super.dispose();
  }
}
