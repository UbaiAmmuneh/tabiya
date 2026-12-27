import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of Strings
/// returned by `Strings.of(context)`.
///
/// Applications need to include `Strings.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: Strings.localizationsDelegates,
///   supportedLocales: Strings.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the Strings.supportedLocales
/// property.
abstract class Strings {
  Strings(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static Strings of(BuildContext context) {
    return Localizations.of<Strings>(context, Strings)!;
  }

  static const LocalizationsDelegate<Strings> delegate = _StringsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[delegate, ...GlobalMaterialLocalizations.delegates];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @tabToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tabToday;

  /// No description provided for @tabOpenings.
  ///
  /// In en, this message translates to:
  /// **'Openings'**
  String get tabOpenings;

  /// No description provided for @openingsUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The openings could not be read. Reinstall the app to repair them.'**
  String get openingsUnreadable;

  /// No description provided for @whenYouPlayWhite.
  ///
  /// In en, this message translates to:
  /// **'When you play White'**
  String get whenYouPlayWhite;

  /// No description provided for @whenYouPlayBlack.
  ///
  /// In en, this message translates to:
  /// **'When you play Black'**
  String get whenYouPlayBlack;

  /// No description provided for @linesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 line} other{{count} lines}}'**
  String linesCount(int count);

  /// No description provided for @linesLearned.
  ///
  /// In en, this message translates to:
  /// **'{learned} of {total} lines learned'**
  String linesLearned(int learned, int total);

  /// No description provided for @learnFirstLine.
  ///
  /// In en, this message translates to:
  /// **'Learn the first line'**
  String get learnFirstLine;

  /// No description provided for @learnNextLine.
  ///
  /// In en, this message translates to:
  /// **'Learn the next line'**
  String get learnNextLine;

  /// No description provided for @tierStarter.
  ///
  /// In en, this message translates to:
  /// **'Starter line'**
  String get tierStarter;

  /// No description provided for @tierClub.
  ///
  /// In en, this message translates to:
  /// **'Club line'**
  String get tierClub;

  /// No description provided for @tierAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced line'**
  String get tierAdvanced;

  /// On the Opening Map: the difficulty of a line and the move after which it differs.
  ///
  /// In en, this message translates to:
  /// **'{tier}, leaves after {move}'**
  String tierAndBranch(String tier, String move);

  /// Read aloud for a line the learner has finished.
  ///
  /// In en, this message translates to:
  /// **'Learned'**
  String get lineLearned;

  /// No description provided for @moveOf.
  ///
  /// In en, this message translates to:
  /// **'Move {number} of {total}'**
  String moveOf(int number, int total);

  /// No description provided for @chessBoard.
  ///
  /// In en, this message translates to:
  /// **'Chess board'**
  String get chessBoard;

  /// No description provided for @theIdea.
  ///
  /// In en, this message translates to:
  /// **'The idea'**
  String get theIdea;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @whatNextInGame.
  ///
  /// In en, this message translates to:
  /// **'What to do next in the game'**
  String get whatNextInGame;

  /// No description provided for @allFromMemory.
  ///
  /// In en, this message translates to:
  /// **'You played every move from memory.'**
  String get allFromMemory;

  /// No description provided for @someFromMemory.
  ///
  /// In en, this message translates to:
  /// **'You played {clean} of {total} moves without help. The others will come back sooner.'**
  String someFromMemory(int clean, int total);

  /// No description provided for @goodButNotThisLine.
  ///
  /// In en, this message translates to:
  /// **'{move} is good, but not this line'**
  String goodButNotThisLine(String move);

  /// No description provided for @findThisLinesMove.
  ///
  /// In en, this message translates to:
  /// **'{reason} Find the move this line plays.'**
  String findThisLinesMove(String reason);

  /// No description provided for @isAMistake.
  ///
  /// In en, this message translates to:
  /// **'{move} is a mistake here'**
  String isAMistake(String move);

  /// No description provided for @theMoveIs.
  ///
  /// In en, this message translates to:
  /// **'The move is {move}'**
  String theMoveIs(String move);

  /// No description provided for @notThatMove.
  ///
  /// In en, this message translates to:
  /// **'Not that move'**
  String get notThatMove;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Think about what the last move changed, then try again.'**
  String get tryAgain;

  /// No description provided for @playMove.
  ///
  /// In en, this message translates to:
  /// **'Play {move}'**
  String playMove(String move);

  /// No description provided for @watchOpeningMoves.
  ///
  /// In en, this message translates to:
  /// **'Watch the opening moves'**
  String get watchOpeningMoves;

  /// No description provided for @rightMove.
  ///
  /// In en, this message translates to:
  /// **'Right: {move}'**
  String rightMove(String move);

  /// No description provided for @whereDoesPieceGo.
  ///
  /// In en, this message translates to:
  /// **'Where does the marked piece go?'**
  String get whereDoesPieceGo;

  /// No description provided for @yourMove.
  ///
  /// In en, this message translates to:
  /// **'Your move'**
  String get yourMove;

  /// No description provided for @whitePlayed.
  ///
  /// In en, this message translates to:
  /// **'White played {move}.'**
  String whitePlayed(String move);

  /// No description provided for @blackPlayed.
  ///
  /// In en, this message translates to:
  /// **'Black played {move}.'**
  String blackPlayed(String move);

  /// Repeats why the learner's previous move was right, while the next one is asked.
  ///
  /// In en, this message translates to:
  /// **'Your last move, {move}: {reason}'**
  String yourLastMove(String move, String reason);

  /// No description provided for @playFromStart.
  ///
  /// In en, this message translates to:
  /// **'Play the line from the start.'**
  String get playFromStart;

  /// No description provided for @showThePiece.
  ///
  /// In en, this message translates to:
  /// **'Show the piece'**
  String get showThePiece;

  /// No description provided for @showTheMove.
  ///
  /// In en, this message translates to:
  /// **'Show the move'**
  String get showTheMove;

  /// No description provided for @practiseAgain.
  ///
  /// In en, this message translates to:
  /// **'Practise again'**
  String get practiseAgain;

  /// No description provided for @finish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finish;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @startWithOneLine.
  ///
  /// In en, this message translates to:
  /// **'Start with one line'**
  String get startWithOneLine;

  /// No description provided for @firstDayExplained.
  ///
  /// In en, this message translates to:
  /// **'Learn a few moves today. They come back for review just before you would forget them.'**
  String get firstDayExplained;

  /// No description provided for @todaysSession.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{About 1 minute today} other{About {minutes} minutes today}}'**
  String todaysSession(int minutes);

  /// No description provided for @sessionExplained.
  ///
  /// In en, this message translates to:
  /// **'You can stop at any point and carry on later.'**
  String get sessionExplained;

  /// No description provided for @doneForToday.
  ///
  /// In en, this message translates to:
  /// **'Done for today'**
  String get doneForToday;

  /// No description provided for @doneExplained.
  ///
  /// In en, this message translates to:
  /// **'Your moves will come back when it is time to see them again. You can always learn more under Openings.'**
  String get doneExplained;

  /// No description provided for @startSession.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startSession;

  /// No description provided for @continueSession.
  ///
  /// In en, this message translates to:
  /// **'Carry on'**
  String get continueSession;

  /// No description provided for @stepReview.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Review 1 move} other{Review {count} moves}}'**
  String stepReview(int count);

  /// No description provided for @stepReviewDone.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to review'**
  String get stepReviewDone;

  /// No description provided for @stepNewLine.
  ///
  /// In en, this message translates to:
  /// **'Learn a new line'**
  String get stepNewLine;

  /// No description provided for @stepNewLineDone.
  ///
  /// In en, this message translates to:
  /// **'New line learned'**
  String get stepNewLineDone;

  /// No description provided for @stepQuiz.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Answer 1 question} other{Answer {count} questions}}'**
  String stepQuiz(int count);

  /// No description provided for @stepQuizDone.
  ///
  /// In en, this message translates to:
  /// **'Quiz finished'**
  String get stepQuizDone;

  /// A line and the opening it belongs to.
  ///
  /// In en, this message translates to:
  /// **'{course}: {line}'**
  String courseAndLine(String course, String line);

  /// No description provided for @streak.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Practise today to start a streak} =1{1 day of practice} other{{days} days of practice}}'**
  String streak(int days);

  /// No description provided for @streakExplained.
  ///
  /// In en, this message translates to:
  /// **'Two rest days a week do not break it.'**
  String get streakExplained;

  /// No description provided for @practise.
  ///
  /// In en, this message translates to:
  /// **'Practise'**
  String get practise;

  /// No description provided for @quickQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quick quiz'**
  String get quickQuiz;

  /// No description provided for @quickQuizExplained.
  ///
  /// In en, this message translates to:
  /// **'Ten mixed questions on your lines'**
  String get quickQuizExplained;

  /// No description provided for @speedRun.
  ///
  /// In en, this message translates to:
  /// **'Speed run'**
  String get speedRun;

  /// No description provided for @speedRunExplained.
  ///
  /// In en, this message translates to:
  /// **'One minute, ends at the first miss'**
  String get speedRunExplained;

  /// No description provided for @speedRunBest.
  ///
  /// In en, this message translates to:
  /// **'One minute, ends at the first miss. Your best: {count}'**
  String speedRunBest(int count);

  /// No description provided for @weeklyExam.
  ///
  /// In en, this message translates to:
  /// **'Weekly exam'**
  String get weeklyExam;

  /// No description provided for @weeklyExamExplained.
  ///
  /// In en, this message translates to:
  /// **'Twenty questions on everything you know'**
  String get weeklyExamExplained;

  /// No description provided for @weeklyExamNext.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Again tomorrow} other{Again in {days} days}}'**
  String weeklyExamNext(int days);

  /// No description provided for @chooseOpenings.
  ///
  /// In en, this message translates to:
  /// **'Openings I am learning'**
  String get chooseOpenings;

  /// No description provided for @chooseOpeningsExplained.
  ///
  /// In en, this message translates to:
  /// **'New lines come from these. One as White, one against 1. e4 and one against 1. d4 cover every game.'**
  String get chooseOpeningsExplained;

  /// Marks an opening that new lines are taken from.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get learning;

  /// No description provided for @addOpening.
  ///
  /// In en, this message translates to:
  /// **'Learn this opening'**
  String get addOpening;

  /// No description provided for @removeOpening.
  ///
  /// In en, this message translates to:
  /// **'Stop suggesting this opening'**
  String get removeOpening;

  /// No description provided for @searchOpenings.
  ///
  /// In en, this message translates to:
  /// **'Search all openings'**
  String get searchOpenings;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Name, code or moves'**
  String get searchHint;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearSearch;

  /// No description provided for @noOpeningFound.
  ///
  /// In en, this message translates to:
  /// **'No opening matches. Try part of a name, a code like C50, or moves like e4 e5.'**
  String get noOpeningFound;

  /// No description provided for @openingCount.
  ///
  /// In en, this message translates to:
  /// **'All {count} named openings'**
  String openingCount(int count);

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back one move'**
  String get back;

  /// No description provided for @forward.
  ///
  /// In en, this message translates to:
  /// **'Forward one move'**
  String get forward;

  /// No description provided for @whatPeoplePlay.
  ///
  /// In en, this message translates to:
  /// **'What people play here'**
  String get whatPeoplePlay;

  /// No description provided for @noStatistics.
  ///
  /// In en, this message translates to:
  /// **'Too few games reach this position to say.'**
  String get noStatistics;

  /// No description provided for @shareOfGames.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String shareOfGames(int percent);

  /// No description provided for @taughtIn.
  ///
  /// In en, this message translates to:
  /// **'Learn it in {course}'**
  String taughtIn(String course);

  /// No description provided for @reviewMoves.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Review 1 move} other{Review {count} moves}}'**
  String reviewMoves(int count);

  /// No description provided for @quizMe.
  ///
  /// In en, this message translates to:
  /// **'Quiz me'**
  String get quizMe;

  /// No description provided for @fromMemory.
  ///
  /// In en, this message translates to:
  /// **'Play it from memory'**
  String get fromMemory;

  /// No description provided for @learnAgain.
  ///
  /// In en, this message translates to:
  /// **'Learn it again'**
  String get learnAgain;

  /// Marks a line that exploits a common mistake.
  ///
  /// In en, this message translates to:
  /// **'Punish a mistake'**
  String get punishLine;

  /// No description provided for @threatens.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} threatens {move}. {text}'**
  String threatens(String side, String move, String text);

  /// No description provided for @allows.
  ///
  /// In en, this message translates to:
  /// **'{move} allows {reply}.'**
  String allows(String move, String reply);

  /// No description provided for @allowsMate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{move} allows {reply}, which is checkmate.} other{{move} allows {reply} and mate in {count}.}}'**
  String allowsMate(String move, String reply, int count);

  /// No description provided for @goodFindOther.
  ///
  /// In en, this message translates to:
  /// **'That is a good move too. Find the one this line plays.'**
  String get goodFindOther;

  /// No description provided for @lookAgain.
  ///
  /// In en, this message translates to:
  /// **'Let us look at {move} again'**
  String lookAgain(String move);

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {number} of {total}'**
  String questionOf(int number, int total);

  /// No description provided for @askFindMove.
  ///
  /// In en, this message translates to:
  /// **'What do you play?'**
  String get askFindMove;

  /// No description provided for @askCompleteLine.
  ///
  /// In en, this message translates to:
  /// **'Play the rest of the line'**
  String get askCompleteLine;

  /// No description provided for @askBlindfold.
  ///
  /// In en, this message translates to:
  /// **'Follow the moves in your head, then play yours'**
  String get askBlindfold;

  /// No description provided for @askPunish.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} has made a mistake. Punish it'**
  String askPunish(String side);

  /// No description provided for @askThreat.
  ///
  /// In en, this message translates to:
  /// **'What does {side, select, white{White} other{Black}} threaten?'**
  String askThreat(String side);

  /// No description provided for @askThreatHow.
  ///
  /// In en, this message translates to:
  /// **'Play the move {side, select, white{White} other{Black}} would make next.'**
  String askThreatHow(String side);

  /// No description provided for @askWhy.
  ///
  /// In en, this message translates to:
  /// **'Why {move}?'**
  String askWhy(String move);

  /// No description provided for @askName.
  ///
  /// In en, this message translates to:
  /// **'Which opening is this?'**
  String get askName;

  /// No description provided for @askPlan.
  ///
  /// In en, this message translates to:
  /// **'What is your plan here?'**
  String get askPlan;

  /// No description provided for @askStructure.
  ///
  /// In en, this message translates to:
  /// **'Which line ends with these pawns?'**
  String get askStructure;

  /// No description provided for @askHome.
  ///
  /// In en, this message translates to:
  /// **'{piece, select, knight{Your knight is missing} bishop{Your bishop is missing} rook{Your rook is missing} other{Your queen is missing}}. Where does it belong?'**
  String askHome(String piece);

  /// No description provided for @askHomeHow.
  ///
  /// In en, this message translates to:
  /// **'It started on {square}. Tap its square in {line}.'**
  String askHomeHow(String square, String line);

  /// No description provided for @askVerdict.
  ///
  /// In en, this message translates to:
  /// **'Is {move} good here?'**
  String askVerdict(String move);

  /// No description provided for @askOrder.
  ///
  /// In en, this message translates to:
  /// **'You want to play both moves. Which comes first?'**
  String get askOrder;

  /// No description provided for @goodMove.
  ///
  /// In en, this message translates to:
  /// **'Good move'**
  String get goodMove;

  /// No description provided for @mistake.
  ///
  /// In en, this message translates to:
  /// **'Mistake'**
  String get mistake;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get correct;

  /// No description provided for @incorrect.
  ///
  /// In en, this message translates to:
  /// **'Not quite'**
  String get incorrect;

  /// No description provided for @theAnswerIs.
  ///
  /// In en, this message translates to:
  /// **'The answer is {answer}.'**
  String theAnswerIs(String answer);

  /// No description provided for @isThreatened.
  ///
  /// In en, this message translates to:
  /// **'The threat is {move}. {text}'**
  String isThreatened(String move, String text);

  /// No description provided for @goodMoveIndeed.
  ///
  /// In en, this message translates to:
  /// **'{move} is good. {reason}'**
  String goodMoveIndeed(String move, String reason);

  /// No description provided for @badMoveIndeed.
  ///
  /// In en, this message translates to:
  /// **'{move} is a mistake here. {reason}'**
  String badMoveIndeed(String move, String reason);

  /// No description provided for @comesFirst.
  ///
  /// In en, this message translates to:
  /// **'{move} comes first. {reason}'**
  String comesFirst(String move, String reason);

  /// No description provided for @goesTo.
  ///
  /// In en, this message translates to:
  /// **'It goes to {square}. {reason}'**
  String goesTo(String square, String reason);

  /// No description provided for @alsoGood.
  ///
  /// In en, this message translates to:
  /// **'{move} is good too, but your line plays something else.'**
  String alsoGood(String move);

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @seeResult.
  ///
  /// In en, this message translates to:
  /// **'See the result'**
  String get seeResult;

  /// No description provided for @quizResult.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} right'**
  String quizResult(int correct, int total);

  /// No description provided for @allRight.
  ///
  /// In en, this message translates to:
  /// **'Every answer right.'**
  String get allRight;

  /// No description provided for @worthAnotherLook.
  ///
  /// In en, this message translates to:
  /// **'Worth another look'**
  String get worthAnotherLook;

  /// No description provided for @missesInLine.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 miss} other{{count} misses}}'**
  String missesInLine(int count);

  /// No description provided for @byKind.
  ///
  /// In en, this message translates to:
  /// **'By kind of question'**
  String get byKind;

  /// No description provided for @scoreOf.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total}'**
  String scoreOf(int correct, int total);

  /// No description provided for @speedResult.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No moves this time} =1{1 move found} other{{count} moves found}}'**
  String speedResult(int count);

  /// No description provided for @speedBest.
  ///
  /// In en, this message translates to:
  /// **'Your best run so far is {count}.'**
  String speedBest(int count);

  /// No description provided for @speedNewBest.
  ///
  /// In en, this message translates to:
  /// **'That is your best run yet.'**
  String get speedNewBest;

  /// No description provided for @secondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String secondsLeft(int seconds);

  /// No description provided for @kindName.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, findMove{Find the move} completeLine{Complete the line} why{Why this move} nameOpening{Name the opening} plan{Find the plan} punish{Punish the mistake} threat{See the threat} structure{Know the pawns} pieceHome{Place the piece} goodOrBad{Good or bad} moveOrder{Move order} other{Blindfold}}'**
  String kindName(String kind);

  /// No description provided for @recallTitle.
  ///
  /// In en, this message translates to:
  /// **'How well you want to remember'**
  String get recallTitle;

  /// No description provided for @recallExplained.
  ///
  /// In en, this message translates to:
  /// **'A higher target means more reviews and fewer forgotten moves.'**
  String get recallExplained;

  /// No description provided for @recallOption.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String recallOption(int percent);

  /// No description provided for @recallLow.
  ///
  /// In en, this message translates to:
  /// **'Fewer reviews'**
  String get recallLow;

  /// No description provided for @recallNormal.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recallNormal;

  /// No description provided for @recallHigh.
  ///
  /// In en, this message translates to:
  /// **'More reviews'**
  String get recallHigh;

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Licences and credits'**
  String get licences;
}

class _StringsDelegate extends LocalizationsDelegate<Strings> {
  const _StringsDelegate();

  @override
  Future<Strings> load(Locale locale) {
    return SynchronousFuture<Strings>(lookupStrings(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_StringsDelegate old) => false;
}

Strings lookupStrings(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return StringsEn();
  }

  throw FlutterError(
    'Strings.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
