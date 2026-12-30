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
  String get threatsFirst =>
      'Always look first at what your opponent\'s move attacks. The plan can wait.';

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
  String get privacyPolicy => 'Privacy policy';

  @override
  String get helpAndContact => 'Help and contact';

  @override
  String get opensInBrowser => 'Opens in your browser';

  @override
  String pageNotOpened(String address) {
    return 'This page could not be opened. Its address is $address';
  }

  @override
  String get licences => 'Licences and credits';

  @override
  String get tabPlay => 'Play';

  @override
  String levelNumber(int number) {
    return 'Level $number';
  }

  @override
  String levelRating(int rating) {
    return 'About $rating points.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'It makes a beginner\'s mistakes, and many of them.',
      'casual': 'It sees simple threats and misses others, as people do.',
      'club': 'It plays like a club player, mistakes included.',
      'held': 'An engine held back. It punishes most mistakes.',
      'other': 'The engine without any handicap, thinking only briefly.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'You have beaten it with the coach.';

  @override
  String get beaten => 'You have beaten it.';

  @override
  String get youPlay => 'You play';

  @override
  String get playWhite => 'White';

  @override
  String get playBlack => 'Black';

  @override
  String get playEither => 'Either';

  @override
  String get helpTitle => 'Help';

  @override
  String get withCoach => 'With the coach';

  @override
  String get serious => 'Serious';

  @override
  String get coachExplained =>
      'The coach warns you before a bad mistake, gives hints and lets you take moves back. The game is not rated.';

  @override
  String get seriousUnrated =>
      'No help and no taking back. The game is not rated, because it does not start from the first move.';

  @override
  String get seriousExplained => 'No help and no taking back. The result changes your rating.';

  @override
  String get clockTitle => 'Clock';

  @override
  String get noClock => 'No clock';

  @override
  String get otherClock => 'Custom';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes each',
      one: '1 minute each',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconds added after every move',
      one: '1 second added after every move',
      zero: 'Nothing added after a move',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'Use this clock';

  @override
  String clockMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes min + $seconds s';
  }

  @override
  String get openingTitle => 'Opening';

  @override
  String get anyOpening => 'Any opening';

  @override
  String get rehearseExplained =>
      'The computer follows the opening as people play it, then plays on by itself.';

  @override
  String get startPosition => 'Your own position';

  @override
  String get pastePosition => 'Paste a position';

  @override
  String get pasteExplained => 'Paste a position in FEN, the one-line format chess programs use.';

  @override
  String get positionInvalid => 'This is not a position a game can start from.';

  @override
  String get usePosition => 'Use this position';

  @override
  String get cancel => 'Cancel';

  @override
  String get startGame => 'Start the game';

  @override
  String get carryOn => 'Carry on';

  @override
  String moveNumber(int move) {
    return 'Move $move';
  }

  @override
  String get twoPlayers => 'Two players';

  @override
  String get twoPlayersExplained => 'Take turns on this device.';

  @override
  String get yourGames => 'Your games';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count finished games.',
      one: '1 finished game.',
      zero: 'No finished game yet.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'Your mistakes';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions from your games to solve.',
      one: '1 position from your games to solve.',
      zero: 'Nothing to solve right now.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'Your rating: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'It settles after $count more serious games.',
      one: 'It settles after 1 more serious game.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'Level $number is thinking';
  }

  @override
  String coachLooking(String move) {
    return 'The coach is looking at $move';
  }

  @override
  String get inCheck => 'You are in check.';

  @override
  String get makeFirstMove => 'Make the first move.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 to move';
  }

  @override
  String get earlierPosition => 'An earlier position';

  @override
  String get earlierPositionExplained => 'Go forward to the last move to play on.';

  @override
  String somethingBetter(String move) {
    return 'There is something better than $move';
  }

  @override
  String get wouldBeDraw => 'This ends the game in a draw.';

  @override
  String get lookAgainExplained => 'Take it back and look for a stronger move, or play on.';

  @override
  String strongAnswer(String reply) {
    return 'The strong answer is $reply.';
  }

  @override
  String get takeItBack => 'Take it back';

  @override
  String get playAnyway => 'Play it anyway';

  @override
  String ownLinePlays(String move) {
    return 'Your own line plays $move here';
  }

  @override
  String coursePlays(String course, String move) {
    return 'The $course plays $move here';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'White\'s $move',
      'other': 'Black\'s $move',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'New game';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move forces mate in $count.',
      one: '$move is checkmate.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$move takes the $_temp0 on $square for nothing.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$move wins the $_temp0 on $square.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    String _temp1 = intl.Intl.selectLogic(lost, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$move takes a $_temp0 back for the lost $_temp1.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$move wins a $_temp0 for a $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$move attacks the $_temp0 and the $_temp1 at once, and wins the $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'knights',
      'bishop': 'bishops',
      'rook': 'rooks',
      'other': 'queens',
    });
    return '$move attacks two $_temp0 at once, and wins one.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$move pins the $_temp0 to the $_temp1, and wins it.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$move attacks the $_temp0. When it moves away, the $_temp1 behind it is lost.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'Look at the queenside.',
      'kingside': 'Look at the kingside.',
      'other': 'Look at the centre.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'Move the marked piece.';

  @override
  String get hintMove => 'Play the marked move.';

  @override
  String get hint => 'Hint';

  @override
  String get takeBack => 'Take back';

  @override
  String get gameMenu => 'More';

  @override
  String get resign => 'Resign';

  @override
  String get resignQuestion => 'Do you want to give up this game?';

  @override
  String get offerDraw => 'Offer a draw';

  @override
  String get agreeDraw => 'Agree to a draw';

  @override
  String drawDeclined(int number) {
    return 'Level $number does not want a draw and plays on.';
  }

  @override
  String get turnBoard => 'Turn the board';

  @override
  String get turnEveryMove => 'Turn the board after every move';

  @override
  String get engineFailed => 'The computer did not answer';

  @override
  String get engineFailedExplained =>
      'Your game is saved. Try again, or close it and carry on later.';

  @override
  String get askAgain => 'Try again';

  @override
  String get youWon => 'You won';

  @override
  String get youLost => 'You lost';

  @override
  String get draw => 'A draw';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 won';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'Checkmate.',
      'stalemate': 'Stalemate: there is no legal move, and the king is not in check.',
      'insufficientMaterial': 'Neither side has enough pieces left to give mate.',
      'repetition': 'The same position came up for the third time.',
      'fiftyMoves': 'Fifty moves went by without a capture or a pawn move.',
      'timeout': 'Time ran out.',
      'resignation': 'The other side gave up.',
      'other': 'Both sides agreed.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'You gave up.';

  @override
  String get timeoutDraw => 'Time ran out, but the other side could never have given mate.';

  @override
  String ratingChanged(int before, int after) {
    return 'Your rating went from $before to $after.';
  }

  @override
  String get reviewGame => 'Review the game';

  @override
  String get playAgain => 'Play again';

  @override
  String get gameReview => 'Game review';

  @override
  String get reviewing => 'Looking at the game';

  @override
  String get reviewWaitsForPhone =>
      'The device is too hot. The review goes on by itself when it has cooled down.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'The device is hot, so the review takes its time.',
      'warm': 'The device is warm, so the review takes its time.',
      'saving': 'The device is saving power, so the review takes its time.',
      'busy': 'The device is busy, so the review takes its time.',
      'other': 'The battery is low, so the review takes its time.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return '$done of $total positions';
  }

  @override
  String get reviewStopped => 'The review stopped';

  @override
  String get reviewStoppedExplained => 'What was found so far is saved.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0: $percent% accuracy';
  }

  @override
  String get chancesGraph => 'White\'s winning chances through the game';

  @override
  String get keyMoments => 'Key moments';

  @override
  String get noKeyMoments => 'No big mistakes on your side in this game.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'A known opening move',
      'best': 'The best move',
      'good': 'A good move',
      'inaccuracy': 'An inaccuracy',
      'mistake': 'A mistake',
      'other': 'A blunder',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'Better was $move.';
  }

  @override
  String get startOfGame => 'The start of the game';

  @override
  String leftOwnLine(String move, String expected) {
    return 'You left your own line with $move. It plays $expected.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return 'You left the $course with $move. The line plays $expected.';
  }

  @override
  String get practiseLine => 'Practise this line';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mistakes from this game are now exercises.',
      one: '1 mistake from this game is now an exercise.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'Solve them';

  @override
  String findBetter(String move) {
    return 'You played $move here. Find something better.';
  }

  @override
  String get showAnswer => 'Show the answer';

  @override
  String goodToo(String move, String best) {
    return '$move is good too. The best was $best.';
  }

  @override
  String notBetter(String move) {
    return '$move is not the answer';
  }

  @override
  String get mistakesDone => 'Nothing left to solve';

  @override
  String get mistakesDoneExplained =>
      'Solved positions come back before you forget them. New ones come from reviewing your games.';

  @override
  String get searchGames => 'Search your games';

  @override
  String get searchGamesHint => 'Opening, level or result';

  @override
  String get noGameFound => 'No game matches.';

  @override
  String get noGamesYet => 'Finished games appear here, ready to be reviewed.';

  @override
  String wonAgainst(int number) {
    return 'Won against level $number';
  }

  @override
  String lostAgainst(int number) {
    return 'Lost against level $number';
  }

  @override
  String drewAgainst(int number) {
    return 'Draw against level $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Two players, White won',
      'black': 'Two players, Black won',
      'other': 'Two players, a draw',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves',
      one: '1 move',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'Play it against the computer';

  @override
  String get playFromHere => 'Play from here';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 has $time left';
  }

  @override
  String get tabLearn => 'Learn';

  @override
  String get learnUnreadable => 'The lessons could not be read. Reinstall the app to repair them.';

  @override
  String get goOnWith => 'Go on with';

  @override
  String get startHere => 'Start here';

  @override
  String get allLessonsDone => 'You have finished every lesson.';

  @override
  String get allLessonsDoneExplained => 'Repeat any of them, or keep going with puzzles.';

  @override
  String get startLesson => 'Start the lesson';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lessons',
      one: '1 lesson',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return '$done of $total lessons done';
  }

  @override
  String get lessonNotStarted => 'Not done yet';

  @override
  String get lessonDoneClean => 'Done without a mistake';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Done with $count mistakes',
      one: 'Done with 1 mistake',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'Lesson finished';

  @override
  String get lessonFinishedClean => 'Not one mistake.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mistakes on the way. That is how it sticks.',
      one: 'One mistake on the way. That is how it sticks.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'Next lesson: $title';
  }

  @override
  String get nextLesson => 'Next lesson';

  @override
  String stepOf(int step, int steps) {
    return 'Step $step of $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return '$found of $wanted found';
  }

  @override
  String get notThatSquare => 'Not that square';

  @override
  String get lookAgainAtBoard => 'Look at the board again.';

  @override
  String get showOneSquare => 'Show one';

  @override
  String notWhatIsAsked(String move) {
    return '$move is allowed, but it is not what the lesson asks for.';
  }

  @override
  String notTheBestMove(String move) {
    return '$move is not it. Look for something stronger.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '$move is good too. The lesson had $expected in mind.';
  }

  @override
  String get notThatAnswer => 'Not that one';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars left',
      one: '1 star left',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves moves, the fewest possible.',
      one: 'One move, the fewest possible.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'You took $moves moves. It can be done in $fewest.';
  }

  @override
  String get tryForFewer => 'Try for fewer';

  @override
  String get winThis => 'Win it. The computer defends as well as it can.';

  @override
  String get holdThis => 'Hold the draw. The computer tries to win.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves so far',
      one: '1 move so far',
      zero: 'Your move',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'The computer is thinking';

  @override
  String winSlips(String move) {
    return '$move lets the win slip';
  }

  @override
  String drawSlips(String move) {
    return '$move loses';
  }

  @override
  String slipAnswer(String reply) {
    return '$reply is the answer. Your move is taken back, so try another one.';
  }

  @override
  String get slipStalemate =>
      'That is stalemate, only a draw. Your move is taken back, so try another one.';

  @override
  String get slipDraw =>
      'After that nobody can win any more. Your move is taken back, so try another one.';

  @override
  String get engineSilent => 'The computer does not answer';

  @override
  String get engineSilentExplained => 'You can go on with the lesson and play this ending later.';

  @override
  String puzzleOf(int number, int total) {
    return 'Puzzle $number of $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 to move. Find the best move.';
  }

  @override
  String get puzzleKeepGoing => 'Right. What comes next?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean of $total at the first try',
      one: '1 of $total at the first try',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'The puzzles could not be read';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Knight',
      'bishop': 'Bishop',
      'rook': 'Rook',
      'other': 'Queen',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'Puzzles';

  @override
  String get puzzlesExplained =>
      'Positions from real games in which one side can win something, or save the game.';

  @override
  String yourPuzzleRating(int rating) {
    return 'Your puzzle rating: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'Your puzzle rating: $rating. It is still settling.';
  }

  @override
  String get puzzlesMixed => 'Mixed puzzles';

  @override
  String get puzzlesMixedExplained => 'All kinds, as hard as you are strong';

  @override
  String get puzzlesAgain => 'The ones you missed';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puzzles due again',
      one: '1 puzzle due again',
      zero: 'Nothing due right now',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'Three-minute run';

  @override
  String get puzzleStormExplained => 'As many as you can. They get harder.';

  @override
  String get puzzleStreak => 'Until the first miss';

  @override
  String get puzzleStreakExplained => 'No clock, but one mistake ends it.';

  @override
  String get puzzlesByTheme => 'By theme';

  @override
  String get puzzlesByThemeExplained => 'Forks, pins, mates and endings';

  @override
  String get puzzlesByOpening => 'By opening';

  @override
  String get puzzlesByOpeningExplained => 'From games that began with it';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puzzles',
      one: '1 puzzle',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'Nothing to repeat right now';

  @override
  String get noPuzzlesDueExplained =>
      'A puzzle you miss comes back the next day, and then later and later.';

  @override
  String get nextPuzzle => 'Next puzzle';

  @override
  String get newRun => 'New run';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return '$solved of $total solved';
  }

  @override
  String timeLeft(String time) {
    return '$time left';
  }

  @override
  String get puzzleSolvedLate => 'Solved, but not at the first try';

  @override
  String puzzleRated(int rating) {
    return 'This puzzle is rated $rating.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'Your puzzle rating is now $rating, up $change.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'Your puzzle rating is now $rating, down $change.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'Your puzzle rating stays at $rating.';
  }

  @override
  String get puzzleComesBack => 'The puzzle comes back tomorrow.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The $count you missed come back tomorrow.',
      one: 'The one you missed comes back tomorrow.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'You have missed this one before.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count solved',
      one: '1 solved',
      zero: 'Every solved puzzle counts.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in a row',
      one: '1 in a row',
      zero: 'One mistake ends the run.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puzzles solved',
      one: '1 puzzle solved',
      zero: 'None solved this time',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'That is your best run so far.';

  @override
  String runBest(int best) {
    return 'Your best is $best.';
  }

  @override
  String get puzzlesDone => 'That was the last one';

  @override
  String get endings => 'Endings';

  @override
  String get endingsExplained =>
      'Play them out against the computer, which defends as well as it can.';

  @override
  String endingsDone(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get endingWin => 'Win it';

  @override
  String get endingDraw => 'Hold the draw';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Won in $moves moves',
      one: 'Won in 1 move',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'Draw held';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'Tactics',
      'mates': 'Checkmates',
      'attack': 'Attacks',
      'pawns': 'Pawns',
      'other': 'Endings',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'Take what is free',
      'fork': 'Fork',
      'pin': 'Pin',
      'skewer': 'Skewer',
      'discoveredAttack': 'Discovered attack',
      'discoveredCheck': 'Discovered check',
      'doubleCheck': 'Double check',
      'capturingDefender': 'Capture the defender',
      'deflection': 'Drag a defender away',
      'attraction': 'Lure a piece to a bad square',
      'interference': 'Cut a line of defence',
      'clearance': 'Clear the way',
      'xRayAttack': 'Attack through a piece',
      'intermezzo': 'In-between move',
      'trappedPiece': 'Trap a piece',
      'sacrifice': 'Sacrifice',
      'quietMove': 'Quiet move',
      'defensiveMove': 'Find the defence',
      'mateIn1': 'Mate in one',
      'mateIn2': 'Mate in two',
      'mateIn3': 'Mate in three',
      'mateIn4': 'Mate in four',
      'backRankMate': 'Back-rank mate',
      'smotheredMate': 'Smothered mate',
      'operaMate': 'Opera mate',
      'anastasiaMate': 'Anastasia\'s mate',
      'arabianMate': 'Arabian mate',
      'bodenMate': 'Boden\'s mate',
      'hookMate': 'Hook mate',
      'epauletteMate': 'Epaulette mate',
      'dovetailMate': 'Dovetail mate',
      'swallowstailMate': 'Swallow\'s tail mate',
      'pillsburysMate': 'Pillsbury\'s mate',
      'morphysMate': 'Morphy\'s mate',
      'doubleBishopMate': 'Two-bishop mate',
      'blindSwineMate': 'Two rooks on the seventh',
      'kingsideAttack': 'Attack on the kingside',
      'queensideAttack': 'Attack on the queenside',
      'exposedKing': 'The king in the open',
      'attackingF2F7': 'Attack on f2 or f7',
      'advancedPawn': 'Far advanced pawn',
      'promotion': 'Promotion',
      'underPromotion': 'Promote to something else',
      'enPassant': 'En passant',
      'pawnEndgame': 'Pawn endings',
      'rookEndgame': 'Rook endings',
      'queenEndgame': 'Queen endings',
      'queenRookEndgame': 'Queen and rook endings',
      'bishopEndgame': 'Bishop endings',
      'knightEndgame': 'Knight endings',
      'other': 'No good move left',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'The answer was $move. The puzzle comes back tomorrow.';
  }

  @override
  String get puzzleStormMiss => 'That costs ten seconds.';

  @override
  String puzzleThemesWere(String themes) {
    return 'Themes: $themes.';
  }

  @override
  String get skip => 'Skip';

  @override
  String get welcomeExplained =>
      'Openings, lessons, puzzles and games against the computer. Everything is on your device and works without a connection.';

  @override
  String get cannotRead => 'Something could not be read';

  @override
  String get cannotReadExplained =>
      'Your progress or the lessons did not open. Nothing has been deleted. Try again, and if that does not help, close the app and open it once more.';

  @override
  String playItAgain(String move) {
    return 'Your $move was not checked and does not count. Play it again, or try another move.';
  }

  @override
  String get howMuchChess => 'How much chess do you know?';

  @override
  String get experienceNone => 'I am new to chess';

  @override
  String get experienceNoneAbout => 'Start with how the pieces move.';

  @override
  String get experienceRules => 'I know the rules';

  @override
  String get experienceRulesAbout => 'I play now and then.';

  @override
  String get experienceClub => 'I play often';

  @override
  String get experienceClubAbout => 'I know some openings and common tactics.';

  @override
  String get experienceAdvanced => 'I play tournaments';

  @override
  String get experienceAdvancedAbout => 'I am looking for depth.';

  @override
  String get whatDoYouWant => 'What do you want most?';

  @override
  String get goalAll => 'A bit of everything';

  @override
  String get goalAllAbout => 'Openings, lessons and puzzles in turn.';

  @override
  String get goalOpenings => 'Learn openings';

  @override
  String get goalOpeningsAbout => 'A new line on most days.';

  @override
  String get goalSkills => 'Play better';

  @override
  String get goalSkillsAbout => 'Tactics, plans and endings before openings.';

  @override
  String get howLongEachDay => 'How long do you want to practise each day?';

  @override
  String get howLongEachDayAbout =>
      'A little every day beats a lot once a week. You can change this at any time.';

  @override
  String minutesADay(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get threeOpenings => 'Three openings for every game';

  @override
  String get threeOpeningsAbout =>
      'These suit you to begin with. Change any of them, now or later.';

  @override
  String get asWhite => 'As White';

  @override
  String get againstE4 => 'As Black against 1. e4';

  @override
  String get againstD4 => 'As Black against 1. d4';

  @override
  String get learnThese => 'Learn these';

  @override
  String get findYourLevel => 'Find your level';

  @override
  String get findYourLevelAbout =>
      'Twelve puzzles that get harder or easier with every answer. They decide which lessons, puzzles and opponents you start with. It takes about five minutes.';

  @override
  String get findYourLevelShort => 'Twelve puzzles, about five minutes';

  @override
  String solveTwelve(int count) {
    return 'Solve $count puzzles';
  }

  @override
  String get withoutTheTest => 'Start without the test';

  @override
  String get iDoNotKnow => 'I don\'t know';

  @override
  String get testGoesOn => 'On to the next one.';

  @override
  String levelFound(int rating) {
    return 'Your puzzle rating is about $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'Your lessons and puzzles start there. Against the computer, level $level should suit you.';
  }

  @override
  String get startWithOneLesson => 'Start with one lesson';

  @override
  String get firstLessonExplained => 'It takes a few minutes, and you move the pieces yourself.';

  @override
  String get stepLesson => 'Take a lesson';

  @override
  String get stepLessonDone => 'Lesson finished';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solve $count puzzles',
      one: 'Solve 1 puzzle',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'Puzzles solved';

  @override
  String get tabAnalyse => 'Analyse';

  @override
  String get newAnalysis => 'Start from the first move';

  @override
  String get setUpPosition => 'Set up a position';

  @override
  String get setUpPositionAbout => 'Put the pieces where you want them';

  @override
  String get pasteGame => 'Paste a game or a position';

  @override
  String get pasteGameAbout => 'PGN and FEN, from any chess app';

  @override
  String get yourAnalyses => 'Your analyses';

  @override
  String get noAnalyses =>
      'Look into any position with the engine and the statistics. What you try is kept here.';

  @override
  String get anAnalysis => 'Analysis';

  @override
  String get panelMoves => 'Moves';

  @override
  String get panelEngine => 'Engine';

  @override
  String get panelOpenings => 'Openings';

  @override
  String get noMovesYet =>
      'Play moves on the board. If you go back and play another one, it becomes a branch.';

  @override
  String editMove(String move) {
    return 'Comment on $move';
  }

  @override
  String get comment => 'Comment';

  @override
  String get moveSign => 'Sign';

  @override
  String get noSign => 'None';

  @override
  String get save => 'Save';

  @override
  String get makeMainLine => 'Make this the main line';

  @override
  String get deleteFromHere => 'Delete from here on';

  @override
  String get moreActions => 'More';

  @override
  String get renameAnalysis => 'Rename';

  @override
  String get nameOfAnalysis => 'Name';

  @override
  String get copyPosition => 'Copy the position';

  @override
  String get copyMoves => 'Copy the moves';

  @override
  String get copied => 'Copied';

  @override
  String get deleteAnalysis => 'Delete this analysis';

  @override
  String get deleteAnalysisQuestion => 'Delete this analysis with all its moves?';

  @override
  String get analysisUnreadable => 'This analysis cannot be read any more. Delete it?';

  @override
  String get delete => 'Delete';

  @override
  String engineThinks(int depth) {
    return 'Thinking, depth $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'Depth $depth';
  }

  @override
  String get engineStarts => 'Starting';

  @override
  String get engineOff => 'Off';

  @override
  String get engineStuck => 'It does not answer.';

  @override
  String get goDeeper => 'Look deeper';

  @override
  String get linesShown => 'Lines';

  @override
  String get showThreat => 'Show what the other side threatens';

  @override
  String get evalEqual => 'About equal';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'slightly better',
      'clearly': 'clearly better',
      'other': 'winning',
    });
    return '$_temp0 is $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 mates in $count';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 wins';
  }

  @override
  String get evalDraw => 'A draw';

  @override
  String get evalExact => 'With this few pieces the result is certain.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return 'Checkmate. $_temp0 has won.';
  }

  @override
  String get gameOverDraw => 'The game is over: a draw.';

  @override
  String get allPlayers => 'All players';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'Players under 1200',
      'from1200': 'Players from 1200 to 1599',
      'from1600': 'Players from 1600 to 1999',
      'other': 'Players from 2000',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'Whose games';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString games',
      one: '1 game',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'White won $white%, $draws% were drawn, Black won $black%';
  }

  @override
  String get gamesRunOut => 'Too few games reach this position. The engine suggests:';

  @override
  String get inYourOwnLines => 'In your own lines';

  @override
  String inYourOpening(String course) {
    return 'In your $course';
  }

  @override
  String get noGamesForSetup =>
      'There are no statistics for positions you set up. The engine suggests:';

  @override
  String get analyseThis => 'Analyse';

  @override
  String get whoMoves => 'Who moves';

  @override
  String get mayCastle => 'May still castle';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0, kingside';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0, queenside';
  }

  @override
  String get firstPosition => 'Starting position';

  @override
  String get clearBoard => 'Empty board';

  @override
  String get eraser => 'Take pieces away';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    String _temp1 = intl.Intl.selectLogic(role, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String get analysePosition => 'Analyse this position';

  @override
  String get setupNeedsKings => 'Each side needs one king.';

  @override
  String get setupPawns => 'Pawns cannot stand on the first or last row.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 is in check, so $_temp1 has to move.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 has more than eight pawns.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 has more pieces than a game allows. Every extra queen, rook, bishop or knight was a pawn once, so take away a pawn for it.';
  }

  @override
  String get setupOver => 'The game is already over in this position.';

  @override
  String get setupImpossible => 'This position cannot arise in a game.';

  @override
  String get pasteFromClipboard => 'Paste';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'Open';

  @override
  String get readingText => 'Reading';

  @override
  String get cannotReadGame => 'No game or position could be read in this text.';

  @override
  String get partlyRead => 'Some moves did not fit and were left out.';

  @override
  String severalGames(int count) {
    return '$count games. Choose one.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '$white against $black';
  }

  @override
  String gameNumber(int number) {
    return 'Game $number';
  }

  @override
  String get underOnePercent => 'under 1%';

  @override
  String get newAnalysisAbout => 'An empty board for any opening';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'The device is hot, so the engine takes its time.',
      'warm': 'The device is warm, so the engine takes its time.',
      'saving': 'The device is saving power, so the engine takes its time.',
      'busy': 'The device is busy, so the engine takes its time.',
      'other': 'The battery is low, so the engine takes its time.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Your lines as White',
      'other': 'Your lines as Black',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout => 'Lines you added yourself. They come up for review like all others.';

  @override
  String get learnMoves => 'Learn these moves';

  @override
  String get whichLines => 'Which moves';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count lines',
      one: 'The whole line',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts =>
      'Where you have two moves in one position, only the first is learned.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return 'There is no move of $_temp0 in it.';
  }

  @override
  String get nameOfLine => 'Name of the line';

  @override
  String get addToMyLines => 'Add to my lines';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines added. You find them under Openings.',
      one: '1 line added. You find it under Openings.',
      zero: 'You have these lines already.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea =>
      'You added this line yourself. Watch the moves first, then play them from memory.';

  @override
  String get ownMove => 'You chose this move yourself.';

  @override
  String get endOfLine => 'That is the whole line';

  @override
  String get deleteLine => 'Delete this line';

  @override
  String get deleteLineQuestion =>
      'Delete this line? Moves that other lines share are still reviewed.';

  @override
  String get upToHere => 'Up to the move on the board';

  @override
  String get yourLine => 'Your line';

  @override
  String branchesAfter(String move) {
    return 'Leaves after $move';
  }

  @override
  String lineOptions(String title) {
    return '$title, options';
  }

  @override
  String get learnThisLine => 'Learn this line';

  @override
  String coverageNow(int percent) {
    return 'You have an answer to $percent% of what people play in the first five moves.';
  }

  @override
  String coverageLater(int percent) {
    return 'Once you know every line of your openings, it will be $percent%.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Your answers as White',
      'other': 'Your answers as Black',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'Counted in the games of $players.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'players under 1200',
      'from1200': 'players from 1200 to 1599',
      'from1600': 'players from 1600 to 1999',
      'from2000': 'players from 2000',
      'other': 'players of every strength',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'Where you have no answer yet';

  @override
  String get gapsNone => 'You have an answer to nearly everything people play here.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent games in 100',
      one: '1 game in 100',
      zero: 'Fewer than 1 game in 100',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count openings',
      one: '1. e4 e5: 1 opening',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 and other replies: $count openings',
      one: '1. e4 and other replies: 1 opening',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count openings',
      one: '1. d4: 1 opening',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Other first moves: $count openings',
      one: 'Other first moves: 1 opening',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Against 1. e4: $count openings',
      one: 'Against 1. e4: 1 opening',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Against 1. e4, the Sicilian: $count openings',
      one: 'Against 1. e4, the Sicilian: 1 opening',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Against 1. d4: $count openings',
      one: 'Against 1. d4: 1 opening',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Against other first moves: $count openings',
      one: 'Against other first moves: 1 opening',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'Puzzles from this opening';

  @override
  String get moveHere => 'The piece you chose can go here';

  @override
  String squareEmpty(String square) {
    return '$square, empty';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece from $from to $to';
  }

  @override
  String get typeMove => 'Type a move';

  @override
  String get typeSquare => 'Type a square';

  @override
  String get typeMoveHow => 'Write it the way you like: Nf3, e2e4, knight f3, O-O.';

  @override
  String get typeSquareHow => 'A letter from a to h and a number from 1 to 8, such as e4.';

  @override
  String get typedNoMove => 'That is not a move here, or more than one piece could make it.';

  @override
  String get typedNoSquare => 'That is not a square.';

  @override
  String get playIt => 'Play it';

  @override
  String get tapIt => 'Choose it';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, marked';
  }

  @override
  String squareStar(String square) {
    return '$square, with a star';
  }

  @override
  String get settingsLearning => 'Learning';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, $minutes a day';
  }

  @override
  String get settingsOpenings => 'Openings you learn';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count openings',
      one: '1 opening',
      zero: 'None chosen',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'Board and look';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageOfPhone => 'The phone\'s language';

  @override
  String get languageMoves =>
      'Moves are written the same in every language: K is the king, Q the queen, R the rook, B the bishop and N the knight.';

  @override
  String get settingsSound => 'Sound and input';

  @override
  String get settingsAbout => 'About Tabiya';

  @override
  String get boardColour => 'Board';

  @override
  String get boardSlate => 'Slate';

  @override
  String get boardGreen => 'Green';

  @override
  String get boardWood => 'Wood';

  @override
  String get boardGrey => 'Grey';

  @override
  String get pieceSet => 'Pieces';

  @override
  String get piecesCburnett => 'Classic';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'Round';

  @override
  String get piecesFantasy => 'Fantasy';

  @override
  String get moveSpeed => 'How fast pieces move';

  @override
  String get speedStill => 'At once';

  @override
  String get speedFast => 'Fast';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedSlow => 'Slowly';

  @override
  String get showCoordinates => 'Letters and numbers on the board';

  @override
  String get appTheme => 'Light or dark';

  @override
  String get themeSystem => 'Like the device';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get playSounds => 'Sounds';

  @override
  String get playSoundsAbout => 'Moves, captures and checks. Silent when the device is.';

  @override
  String get vibrateSetting => 'Vibration';

  @override
  String get vibrateAbout => 'A light tap for a move, a stronger one for a mistake.';

  @override
  String get typeMovesSetting => 'Type moves';

  @override
  String get typeMovesAbout =>
      'Shows a keyboard button at every board. With a screen reader it is always there.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {'true': 'Sounds on', 'other': 'Sounds off'});
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'vibration on',
      'other': 'vibration off',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya teaches chess without a connection, an account or advertising. It sends nothing you do to anyone.';

  @override
  String get aboutFree =>
      'It is free software under the GNU General Public License, version 3. You may use it, study it, change it and pass it on.';

  @override
  String versionNumber(String version) {
    return 'Version $version';
  }

  @override
  String get yourProgress => 'Your progress';

  @override
  String get progressOpenings => 'Openings in your memory';

  @override
  String get progressOpeningsAbout => 'How well you know the moves of each opening.';

  @override
  String get memoryUnseen => 'Not learned yet';

  @override
  String get memoryLearning => 'New';

  @override
  String get memoryFamiliar => 'Familiar';

  @override
  String get memorySolid => 'Known well';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening: $solid moves known well, $familiar familiar, $learning new, $unseen not learned yet';
  }

  @override
  String movesKnown(int known, int all) {
    return '$known of $all moves';
  }

  @override
  String get progressReviews => 'Reviews to come';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves fall due in the next seven days.',
      one: '1 move falls due in the next seven days.',
      zero: 'Nothing falls due in the next seven days.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves',
      one: '1 move',
      zero: 'no moves',
    );
    return '$day: $_temp0';
  }

  @override
  String get progressGames => 'Against the computer';

  @override
  String get progressPuzzles => 'Puzzles';

  @override
  String ratingFrom(int before, String date) {
    return '$before on $date';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name: from $before on $date to $now';
  }

  @override
  String get progressWeak => 'Themes to work on';

  @override
  String get progressWeakAbout => 'These go worse than your other puzzles.';

  @override
  String themeSolved(int solved, int tried) {
    return '$solved of $tried solved';
  }

  @override
  String get progressMilestones => 'Stations on your way';

  @override
  String get milestoneFirstLine => 'First line known by heart';

  @override
  String get milestoneFirstLesson => 'First lesson';

  @override
  String milestoneGroup(String group) {
    return 'Every lesson of $group';
  }

  @override
  String milestoneOpening(String opening) {
    return 'The whole $opening';
  }

  @override
  String milestoneLevel(int level) {
    return 'Level $level beaten';
  }

  @override
  String milestonePuzzles(int count) {
    return '$count puzzles solved';
  }

  @override
  String milestoneDays(int count) {
    return '$count days of practice';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done of $total';
  }

  @override
  String milestonesAll(int count) {
    return 'Show all $count';
  }

  @override
  String get nextStations => 'Next';

  @override
  String get reminders => 'Reminders';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'Around $time', 'other': 'Off'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'Remind me to review';

  @override
  String get remindMeAbout =>
      'On days when moves are waiting for you. Without practice it stops after two weeks.';

  @override
  String get remindAt => 'Around what time';

  @override
  String get remindersRefused =>
      'Your device does not let Tabiya show notifications. You can allow them in its settings.';

  @override
  String get openPhoneSettings => 'Open the device\'s settings';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count moves are waiting for you',
      one: '1 move is waiting for you',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'A review takes about $minutes minutes.',
      one: 'A review takes about a minute.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'This is the last reminder until you open Tabiya again.';

  @override
  String get yourData => 'Your data';

  @override
  String get yourDataAbout =>
      'What you learn is kept on this device, and Tabiya sends it nowhere. Save a copy now and then, and before you change devices.';

  @override
  String get yourDataInBackup =>
      'If your device backs itself up to iCloud or a computer, that backup holds it too.';

  @override
  String get yourDataNow => 'Save a copy or bring one back';

  @override
  String get saveCopy => 'Save a copy';

  @override
  String get saveCopyAbout =>
      'One file with all your progress, games and settings. You choose where it goes.';

  @override
  String get restoreCopy => 'Bring back a copy';

  @override
  String get restoreCopyAbout => 'Choose a file you saved before.';

  @override
  String get copySaved => 'Your copy is saved.';

  @override
  String get copyRestored => 'Your copy is back.';

  @override
  String get copyIsOther => 'This file is not a copy from Tabiya.';

  @override
  String get copyIsDamaged => 'This copy is damaged and cannot be used. Nothing was changed.';

  @override
  String get copyIsNewer => 'This copy comes from a newer Tabiya. Update the app first.';

  @override
  String get copyFailed =>
      'That did not work. Check that there is enough free space, and try again. Nothing was changed.';

  @override
  String get restoreQuestion => 'Bring back this copy?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines lines',
      one: '1 line',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons lessons',
      one: '1 lesson',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles solved puzzles',
      one: '1 solved puzzle',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games finished games',
      one: '1 finished game',
    );
    return 'It holds $_temp0, $_temp1, $_temp2 and $_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'Last practice: $date.';
  }

  @override
  String get restoreWarning =>
      'It takes the place of everything on this device, including your settings.';

  @override
  String get replace => 'Bring it back';

  @override
  String sourceAt(String address) {
    return 'The source of this version is at $address';
  }

  @override
  String get otherReplies => 'Other replies';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more replies to learn',
      one: '1 more reply to learn',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'Every other reply learned';

  @override
  String get otherRepliesAbout =>
      'What else your opponent can play along this line, and your best answer to it. Answers you have learned come back in reviews and quizzes.';

  @override
  String get learnNextReply => 'Learn the next one';

  @override
  String replyTitle(String move) {
    return 'What if $move?';
  }

  @override
  String replyAfterMove(String move) {
    return 'After $move';
  }

  @override
  String get replyAtStart => 'On the first move';

  @override
  String replyInThisLine(String move) {
    return 'This line answers $move.';
  }

  @override
  String replyShare(int percent) {
    return '$percent% play this';
  }

  @override
  String get replyRare => 'Rarely played';

  @override
  String get replyBest => 'Engine\'s first choice';

  @override
  String get replyMistake => 'Mistake';

  @override
  String get replyBlunder => 'Serious mistake';

  @override
  String get replyFalls => 'Falls into a trap';

  @override
  String get replyTraps => 'Sets a trap';

  @override
  String replyTaught(String line) {
    return 'A line of its own: $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return '$percent out of 100 players choose this move.';
  }

  @override
  String get replyIdeaRare => 'Few players choose this move.';

  @override
  String get replyIdeaBest => 'It is the engine\'s first choice.';

  @override
  String get replyIdeaMistake => 'It is a mistake, and you are about to see why.';

  @override
  String get replyIdeaFalls => 'It takes something that only looks free.';

  @override
  String get replyIdeaTraps => 'A natural answer goes wrong here, so take care.';

  @override
  String get replyIdeaSound => 'It is a sound move, so have an answer ready.';

  @override
  String replyNot(String move, String text) {
    return 'Not $move. $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'At the end of this line: $evaluation.';
  }

  @override
  String get replyMates => 'It ends in checkmate.';

  @override
  String get factSame => 'The same move as in the line you know.';

  @override
  String get factTakesBack => 'Takes back.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return 'Takes the $_temp0 on $square.';
  }

  @override
  String get factCheck => 'Gives check.';

  @override
  String get factCastles => 'Brings the king to safety and a rook into play.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'queen', 'other': 'king'});
    return 'Pins the $_temp0 on $square to the $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return 'Attacks the $_temp0 on $square.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return 'Protects the $_temp0 on $square.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return 'Takes the $_temp0 out of danger.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return 'Brings the $_temp0 into play.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'pawn',
      'knight': 'knight',
      'bishop': 'bishop',
      'rook': 'rook',
      'queen': 'queen',
      'other': 'king',
    });
    return 'Makes room for the $_temp0 on $square.';
  }

  @override
  String factCentre(String square) {
    return 'Fights for $square in the centre.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Learn $count other replies',
      one: 'Learn 1 other reply',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'Other replies learned';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'White', 'other': 'Black'});
    return '$_temp0 left your line with $move. You can learn the answer.';
  }

  @override
  String get learnReply => 'Learn the answer';

  @override
  String get unsoundNote =>
      'An honest word: against the best answers this gambit loses. It wins games because those answers are hard to find.';

  @override
  String get unsoundTag => 'The engine does not trust it';
}
