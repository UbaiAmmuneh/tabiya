// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class StringsEn extends Strings {
  StringsEn([String locale = 'en']) : super(locale);

  @override
  String get close => 'Close';

  @override
  String get tabToday => 'Today';

  @override
  String get tabOpenings => 'Openings';

  @override
  String movesToReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves to review',
      one: '1 move to review',
    );
    return '$_temp0';
  }

  @override
  String get startWithOneLine => 'Start with one line';

  @override
  String get nothingToReview => 'Nothing to review right now';

  @override
  String get reviewExplained =>
      'You will replay each line from the first move and find the ones that are due.';

  @override
  String get firstDayExplained =>
      'Learn a few moves today. They come back for review just before you would forget them.';

  @override
  String get nothingDueExplained =>
      'Moves you have learned will show up here when it is time to see them again.';

  @override
  String get reviewNow => 'Review now';

  @override
  String get learnThisLine => 'Learn this line';

  @override
  String courseAndMoves(String course, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$course, $count moves to play',
      one: '$course, 1 move to play',
    );
    return '$_temp0';
  }

  @override
  String get openingsUnreadable =>
      'The openings could not be read. Reinstall the app to repair them.';

  @override
  String get whenYouPlayWhite => 'When you play White';

  @override
  String get whenYouPlayBlack => 'When you play Black';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines',
      one: '1 line',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return '$learned of $total lines learned';
  }

  @override
  String get learnFirstLine => 'Learn the first line';

  @override
  String get learnNextLine => 'Learn the next line';

  @override
  String get tierStarter => 'Starter line';

  @override
  String get tierClub => 'Club line';

  @override
  String get tierAdvanced => 'Advanced line';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, leaves after $move';
  }

  @override
  String get lineLearned => 'Learned';

  @override
  String moveOf(int number, int total) {
    return 'Move $number of $total';
  }

  @override
  String get chessBoard => 'Chess board';

  @override
  String get theIdea => 'The idea';

  @override
  String get start => 'Start';

  @override
  String get whatNextInGame => 'What to do next in the game';

  @override
  String get allFromMemory => 'You played every move from memory.';

  @override
  String someFromMemory(int clean, int total) {
    return 'You played $clean of $total moves without help. The others will come back sooner.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move is good, but not this line';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason Find the move this line plays.';
  }

  @override
  String isAMistake(String move) {
    return '$move is a mistake here';
  }

  @override
  String theMoveIs(String move) {
    return 'The move is $move';
  }

  @override
  String get notThatMove => 'Not that move';

  @override
  String get tryAgain => 'Think about what the last move changed, then try again.';

  @override
  String playMove(String move) {
    return 'Play $move';
  }

  @override
  String get watchOpeningMoves => 'Watch the opening moves';

  @override
  String rightMove(String move) {
    return 'Right: $move';
  }

  @override
  String get whereDoesPieceGo => 'Where does the marked piece go?';

  @override
  String get yourMove => 'Your move';

  @override
  String whitePlayed(String move) {
    return 'White played $move.';
  }

  @override
  String blackPlayed(String move) {
    return 'Black played $move.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'Your last move, $move: $reason';
  }

  @override
  String get playFromStart => 'Play the line from the start.';

  @override
  String get showThePiece => 'Show the piece';

  @override
  String get showTheMove => 'Show the move';

  @override
  String get practiseAgain => 'Practise again';

  @override
  String get finish => 'Finish';

  @override
  String get continueAction => 'Continue';
}
