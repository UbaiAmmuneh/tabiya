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

  @override
  String get settings => 'Settings';

  @override
  String get startWithOneLine => 'Start with one line';

  @override
  String get firstDayExplained =>
      'Learn a few moves today. They come back for review just before you would forget them.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'About $minutes minutes today',
      one: 'About 1 minute today',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'You can stop at any point and carry on later.';

  @override
  String get doneForToday => 'Done for today';

  @override
  String get doneExplained =>
      'Your moves will come back when it is time to see them again. You can always learn more under Openings.';

  @override
  String get startSession => 'Start';

  @override
  String get continueSession => 'Carry on';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review $count moves',
      one: 'Review 1 move',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'Nothing left to review';

  @override
  String get stepNewLine => 'Learn a new line';

  @override
  String get stepNewLineDone => 'New line learned';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Answer $count questions',
      one: 'Answer 1 question',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'Quiz finished';

  @override
  String courseAndLine(String course, String line) {
    return '$course: $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days of practice',
      one: '1 day of practice',
      zero: 'Practise today to start a streak',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'Two rest days a week do not break it.';

  @override
  String get practise => 'Practise';

  @override
  String get quickQuiz => 'Quick quiz';

  @override
  String get quickQuizExplained => 'Ten mixed questions on your lines';

  @override
  String get speedRun => 'Speed run';

  @override
  String get speedRunExplained => 'One minute, ends at the first miss';

  @override
  String speedRunBest(int count) {
    return 'One minute, ends at the first miss. Your best: $count';
  }

  @override
  String get weeklyExam => 'Weekly exam';

  @override
  String get weeklyExamExplained => 'Twenty questions on everything you know';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Again in $days days',
      one: 'Again tomorrow',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'Openings I am learning';

  @override
  String get chooseOpeningsExplained =>
      'New lines come from these. One as White, one against 1. e4 and one against 1. d4 cover every game.';

  @override
  String get learning => 'Learning';

  @override
  String get addOpening => 'Learn this opening';

  @override
  String get removeOpening => 'Stop suggesting this opening';

  @override
  String get searchOpenings => 'Search all openings';

  @override
  String get searchHint => 'Name, code or moves';

  @override
  String get clearSearch => 'Clear';

  @override
  String get noOpeningFound =>
      'No opening matches. Try part of a name, a code like C50, or moves like e4 e5.';

  @override
  String openingCount(int count) {
    return 'All $count named openings';
  }

  @override
  String get back => 'Back one move';

  @override
  String get forward => 'Forward one move';

  @override
  String get whatPeoplePlay => 'What people play here';

  @override
  String get noStatistics => 'Too few games reach this position to say.';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return 'Learn it in $course';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review $count moves',
      one: 'Review 1 move',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'Quiz me';

  @override
  String get fromMemory => 'Play it from memory';

  @override
  String get learnAgain => 'Learn it again';

  @override
  String get punishLine => 'Punish a mistake';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 threatens $move. $text';
  }

  @override
  String allows(String move, String reply) {
    return '$move allows $reply.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move allows $reply and mate in $count.',
      one: '$move allows $reply, which is checkmate.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'That is a good move too. Find the one this line plays.';

  @override
  String lookAgain(String move) {
    return 'Let us look at $move again';
  }

  @override
  String questionOf(int number, int total) {
    return 'Question $number of $total';
  }

  @override
  String get askFindMove => 'What do you play?';

  @override
  String get askCompleteLine => 'Play the rest of the line';

  @override
  String get askBlindfold => 'Follow the moves in your head, then play yours';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 has made a mistake. Punish it';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return 'What does $_temp0 threaten?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return 'Play the move $_temp0 would make next.';
  }

  @override
  String askWhy(String move) {
    return 'Why $move?';
  }

  @override
  String get askName => 'Which opening is this?';

  @override
  String get askPlan => 'What is your plan here?';

  @override
  String get askStructure => 'Which line ends with these pawns?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Your knight is missing',
      'bishop': 'Your bishop is missing',
      'rook': 'Your rook is missing',
      'other': 'Your queen is missing',
    });
    return '$_temp0. Where does it belong?';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'It started on $square. Tap its square in $line.';
  }

  @override
  String askVerdict(String move) {
    return 'Is $move good here?';
  }

  @override
  String get askOrder => 'You want to play both moves. Which comes first?';

  @override
  String get goodMove => 'Good move';

  @override
  String get mistake => 'Mistake';

  @override
  String get correct => 'Right';

  @override
  String get incorrect => 'Not quite';

  @override
  String theAnswerIs(String answer) {
    return 'The answer is $answer.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'The threat is $move. $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move is good. $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move is a mistake here. $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return '$move comes first. $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'It goes to $square. $reason';
  }

  @override
  String alsoGood(String move) {
    return '$move is good too, but your line plays something else.';
  }

  @override
  String get next => 'Next';

  @override
  String get seeResult => 'See the result';

  @override
  String quizResult(int correct, int total) {
    return '$correct of $total right';
  }

  @override
  String get allRight => 'Every answer right.';

  @override
  String get worthAnotherLook => 'Worth another look';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count misses',
      one: '1 miss',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'By kind of question';

  @override
  String scoreOf(int correct, int total) {
    return '$correct of $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves found',
      one: '1 move found',
      zero: 'No moves this time',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'Your best run so far is $count.';
  }

  @override
  String get speedNewBest => 'That is your best run yet.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'Find the move',
      'completeLine': 'Complete the line',
      'why': 'Why this move',
      'nameOpening': 'Name the opening',
      'plan': 'Find the plan',
      'punish': 'Punish the mistake',
      'threat': 'See the threat',
      'structure': 'Know the pawns',
      'pieceHome': 'Place the piece',
      'goodOrBad': 'Good or bad',
      'moveOrder': 'Move order',
      'other': 'Blindfold',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'How well you want to remember';

  @override
  String get recallExplained => 'A higher target means more reviews and fewer forgotten moves.';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'Fewer reviews';

  @override
  String get recallNormal => 'Recommended';

  @override
  String get recallHigh => 'More reviews';

  @override
  String get licences => 'Licences and credits';
}
