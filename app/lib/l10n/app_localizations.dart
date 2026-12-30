import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('it'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
  ];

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

  /// No description provided for @threatsFirst.
  ///
  /// In en, this message translates to:
  /// **'Always look first at what your opponent\'s move attacks. The plan can wait.'**
  String get threatsFirst;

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

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @helpAndContact.
  ///
  /// In en, this message translates to:
  /// **'Help and contact'**
  String get helpAndContact;

  /// No description provided for @opensInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Opens in your browser'**
  String get opensInBrowser;

  /// No description provided for @pageNotOpened.
  ///
  /// In en, this message translates to:
  /// **'This page could not be opened. Its address is {address}'**
  String pageNotOpened(String address);

  /// No description provided for @licences.
  ///
  /// In en, this message translates to:
  /// **'Licences and credits'**
  String get licences;

  /// No description provided for @tabPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get tabPlay;

  /// No description provided for @levelNumber.
  ///
  /// In en, this message translates to:
  /// **'Level {number}'**
  String levelNumber(int number);

  /// No description provided for @levelRating.
  ///
  /// In en, this message translates to:
  /// **'About {rating} points.'**
  String levelRating(int rating);

  /// No description provided for @levelAbout.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, beginner{It makes a beginner\'s mistakes, and many of them.} casual{It sees simple threats and misses others, as people do.} club{It plays like a club player, mistakes included.} held{An engine held back. It punishes most mistakes.} other{The engine without any handicap, thinking only briefly.}}'**
  String levelAbout(String kind);

  /// No description provided for @beatenWithCoach.
  ///
  /// In en, this message translates to:
  /// **'You have beaten it with the coach.'**
  String get beatenWithCoach;

  /// No description provided for @beaten.
  ///
  /// In en, this message translates to:
  /// **'You have beaten it.'**
  String get beaten;

  /// No description provided for @youPlay.
  ///
  /// In en, this message translates to:
  /// **'You play'**
  String get youPlay;

  /// No description provided for @playWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get playWhite;

  /// No description provided for @playBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get playBlack;

  /// No description provided for @playEither.
  ///
  /// In en, this message translates to:
  /// **'Either'**
  String get playEither;

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpTitle;

  /// No description provided for @withCoach.
  ///
  /// In en, this message translates to:
  /// **'With the coach'**
  String get withCoach;

  /// No description provided for @serious.
  ///
  /// In en, this message translates to:
  /// **'Serious'**
  String get serious;

  /// No description provided for @coachExplained.
  ///
  /// In en, this message translates to:
  /// **'The coach warns you before a bad mistake, gives hints and lets you take moves back. The game is not rated.'**
  String get coachExplained;

  /// No description provided for @seriousUnrated.
  ///
  /// In en, this message translates to:
  /// **'No help and no taking back. The game is not rated, because it does not start from the first move.'**
  String get seriousUnrated;

  /// No description provided for @seriousExplained.
  ///
  /// In en, this message translates to:
  /// **'No help and no taking back. The result changes your rating.'**
  String get seriousExplained;

  /// No description provided for @clockTitle.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get clockTitle;

  /// No description provided for @noClock.
  ///
  /// In en, this message translates to:
  /// **'No clock'**
  String get noClock;

  /// No description provided for @otherClock.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get otherClock;

  /// No description provided for @minutesEach.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute each} other{{count} minutes each}}'**
  String minutesEach(int count);

  /// No description provided for @secondsAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing added after a move} =1{1 second added after every move} other{{count} seconds added after every move}}'**
  String secondsAdded(int count);

  /// No description provided for @useThisClock.
  ///
  /// In en, this message translates to:
  /// **'Use this clock'**
  String get useThisClock;

  /// No description provided for @clockMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String clockMinutes(int minutes);

  /// No description provided for @clockWithIncrement.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min + {seconds} s'**
  String clockWithIncrement(int minutes, int seconds);

  /// No description provided for @openingTitle.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get openingTitle;

  /// No description provided for @anyOpening.
  ///
  /// In en, this message translates to:
  /// **'Any opening'**
  String get anyOpening;

  /// No description provided for @rehearseExplained.
  ///
  /// In en, this message translates to:
  /// **'The computer follows the opening as people play it, then plays on by itself.'**
  String get rehearseExplained;

  /// No description provided for @startPosition.
  ///
  /// In en, this message translates to:
  /// **'Your own position'**
  String get startPosition;

  /// No description provided for @pastePosition.
  ///
  /// In en, this message translates to:
  /// **'Paste a position'**
  String get pastePosition;

  /// No description provided for @pasteExplained.
  ///
  /// In en, this message translates to:
  /// **'Paste a position in FEN, the one-line format chess programs use.'**
  String get pasteExplained;

  /// No description provided for @positionInvalid.
  ///
  /// In en, this message translates to:
  /// **'This is not a position a game can start from.'**
  String get positionInvalid;

  /// No description provided for @usePosition.
  ///
  /// In en, this message translates to:
  /// **'Use this position'**
  String get usePosition;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @startGame.
  ///
  /// In en, this message translates to:
  /// **'Start the game'**
  String get startGame;

  /// No description provided for @carryOn.
  ///
  /// In en, this message translates to:
  /// **'Carry on'**
  String get carryOn;

  /// No description provided for @moveNumber.
  ///
  /// In en, this message translates to:
  /// **'Move {move}'**
  String moveNumber(int move);

  /// No description provided for @twoPlayers.
  ///
  /// In en, this message translates to:
  /// **'Two players'**
  String get twoPlayers;

  /// No description provided for @twoPlayersExplained.
  ///
  /// In en, this message translates to:
  /// **'Take turns on this device.'**
  String get twoPlayersExplained;

  /// No description provided for @yourGames.
  ///
  /// In en, this message translates to:
  /// **'Your games'**
  String get yourGames;

  /// No description provided for @gamesPlayed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No finished game yet.} =1{1 finished game.} other{{count} finished games.}}'**
  String gamesPlayed(int count);

  /// No description provided for @yourMistakes.
  ///
  /// In en, this message translates to:
  /// **'Your mistakes'**
  String get yourMistakes;

  /// No description provided for @mistakesToSolve.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing to solve right now.} =1{1 position from your games to solve.} other{{count} positions from your games to solve.}}'**
  String mistakesToSolve(int count);

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating: {rating}'**
  String yourRating(int rating);

  /// No description provided for @ratingSettles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{It settles after 1 more serious game.} other{It settles after {count} more serious games.}}'**
  String ratingSettles(int count);

  /// No description provided for @levelThinking.
  ///
  /// In en, this message translates to:
  /// **'Level {number} is thinking'**
  String levelThinking(int number);

  /// No description provided for @coachLooking.
  ///
  /// In en, this message translates to:
  /// **'The coach is looking at {move}'**
  String coachLooking(String move);

  /// No description provided for @inCheck.
  ///
  /// In en, this message translates to:
  /// **'You are in check.'**
  String get inCheck;

  /// No description provided for @makeFirstMove.
  ///
  /// In en, this message translates to:
  /// **'Make the first move.'**
  String get makeFirstMove;

  /// No description provided for @sideToMove.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} to move'**
  String sideToMove(String side);

  /// No description provided for @earlierPosition.
  ///
  /// In en, this message translates to:
  /// **'An earlier position'**
  String get earlierPosition;

  /// No description provided for @earlierPositionExplained.
  ///
  /// In en, this message translates to:
  /// **'Go forward to the last move to play on.'**
  String get earlierPositionExplained;

  /// No description provided for @somethingBetter.
  ///
  /// In en, this message translates to:
  /// **'There is something better than {move}'**
  String somethingBetter(String move);

  /// No description provided for @wouldBeDraw.
  ///
  /// In en, this message translates to:
  /// **'This ends the game in a draw.'**
  String get wouldBeDraw;

  /// No description provided for @lookAgainExplained.
  ///
  /// In en, this message translates to:
  /// **'Take it back and look for a stronger move, or play on.'**
  String get lookAgainExplained;

  /// No description provided for @strongAnswer.
  ///
  /// In en, this message translates to:
  /// **'The strong answer is {reply}.'**
  String strongAnswer(String reply);

  /// No description provided for @takeItBack.
  ///
  /// In en, this message translates to:
  /// **'Take it back'**
  String get takeItBack;

  /// No description provided for @playAnyway.
  ///
  /// In en, this message translates to:
  /// **'Play it anyway'**
  String get playAnyway;

  /// No description provided for @ownLinePlays.
  ///
  /// In en, this message translates to:
  /// **'Your own line plays {move} here'**
  String ownLinePlays(String move);

  /// No description provided for @coursePlays.
  ///
  /// In en, this message translates to:
  /// **'The {course} plays {move} here'**
  String coursePlays(String course, String move);

  /// Names a move of the opponent at the start of a sentence, as in: Black's Nxe5 wins a knight.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White\'s {move}} other{Black\'s {move}}}'**
  String moveBy(String side, String move);

  /// No description provided for @newGame.
  ///
  /// In en, this message translates to:
  /// **'New game'**
  String get newGame;

  /// No description provided for @gainMate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{move} is checkmate.} other{{move} forces mate in {count}.}}'**
  String gainMate(String move, int count);

  /// No description provided for @gainFree.
  ///
  /// In en, this message translates to:
  /// **'{move} takes the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} on {square} for nothing.'**
  String gainFree(String move, String piece, String square);

  /// No description provided for @gainPiece.
  ///
  /// In en, this message translates to:
  /// **'{move} wins the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} on {square}.'**
  String gainPiece(String move, String piece, String square);

  /// No description provided for @gainTakeBack.
  ///
  /// In en, this message translates to:
  /// **'{move} takes a {won, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} back for the lost {lost, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}}.'**
  String gainTakeBack(String move, String won, String lost);

  /// No description provided for @gainTrade.
  ///
  /// In en, this message translates to:
  /// **'{move} wins a {won, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} for a {given, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}}.'**
  String gainTrade(String move, String won, String given);

  /// No description provided for @gainFork.
  ///
  /// In en, this message translates to:
  /// **'{move} attacks the {first, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} and the {second, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} at once, and wins the {won, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}}.'**
  String gainFork(String move, String first, String second, String won);

  /// No description provided for @gainForkSame.
  ///
  /// In en, this message translates to:
  /// **'{move} attacks two {piece, select, knight{knights} bishop{bishops} rook{rooks} other{queens}} at once, and wins one.'**
  String gainForkSame(String move, String piece);

  /// No description provided for @gainPin.
  ///
  /// In en, this message translates to:
  /// **'{move} pins the {pinned, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} to the {behind, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}}, and wins it.'**
  String gainPin(String move, String pinned, String behind);

  /// No description provided for @gainSkewer.
  ///
  /// In en, this message translates to:
  /// **'{move} attacks the {front, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}}. When it moves away, the {won, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} behind it is lost.'**
  String gainSkewer(String move, String front, String won);

  /// No description provided for @hintArea.
  ///
  /// In en, this message translates to:
  /// **'{area, select, queenside{Look at the queenside.} kingside{Look at the kingside.} other{Look at the centre.}}'**
  String hintArea(String area);

  /// No description provided for @hintPiece.
  ///
  /// In en, this message translates to:
  /// **'Move the marked piece.'**
  String get hintPiece;

  /// No description provided for @hintMove.
  ///
  /// In en, this message translates to:
  /// **'Play the marked move.'**
  String get hintMove;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @takeBack.
  ///
  /// In en, this message translates to:
  /// **'Take back'**
  String get takeBack;

  /// No description provided for @gameMenu.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get gameMenu;

  /// No description provided for @resign.
  ///
  /// In en, this message translates to:
  /// **'Resign'**
  String get resign;

  /// No description provided for @resignQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do you want to give up this game?'**
  String get resignQuestion;

  /// No description provided for @offerDraw.
  ///
  /// In en, this message translates to:
  /// **'Offer a draw'**
  String get offerDraw;

  /// No description provided for @agreeDraw.
  ///
  /// In en, this message translates to:
  /// **'Agree to a draw'**
  String get agreeDraw;

  /// No description provided for @drawDeclined.
  ///
  /// In en, this message translates to:
  /// **'Level {number} does not want a draw and plays on.'**
  String drawDeclined(int number);

  /// No description provided for @turnBoard.
  ///
  /// In en, this message translates to:
  /// **'Turn the board'**
  String get turnBoard;

  /// No description provided for @turnEveryMove.
  ///
  /// In en, this message translates to:
  /// **'Turn the board after every move'**
  String get turnEveryMove;

  /// No description provided for @engineFailed.
  ///
  /// In en, this message translates to:
  /// **'The computer did not answer'**
  String get engineFailed;

  /// No description provided for @engineFailedExplained.
  ///
  /// In en, this message translates to:
  /// **'Your game is saved. Try again, or close it and carry on later.'**
  String get engineFailedExplained;

  /// No description provided for @askAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get askAgain;

  /// No description provided for @youWon.
  ///
  /// In en, this message translates to:
  /// **'You won'**
  String get youWon;

  /// No description provided for @youLost.
  ///
  /// In en, this message translates to:
  /// **'You lost'**
  String get youLost;

  /// No description provided for @draw.
  ///
  /// In en, this message translates to:
  /// **'A draw'**
  String get draw;

  /// No description provided for @sideWon.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} won'**
  String sideWon(String side);

  /// No description provided for @endingOf.
  ///
  /// In en, this message translates to:
  /// **'{ending, select, checkmate{Checkmate.} stalemate{Stalemate: there is no legal move, and the king is not in check.} insufficientMaterial{Neither side has enough pieces left to give mate.} repetition{The same position came up for the third time.} fiftyMoves{Fifty moves went by without a capture or a pawn move.} timeout{Time ran out.} resignation{The other side gave up.} other{Both sides agreed.}}'**
  String endingOf(String ending);

  /// No description provided for @youResigned.
  ///
  /// In en, this message translates to:
  /// **'You gave up.'**
  String get youResigned;

  /// No description provided for @timeoutDraw.
  ///
  /// In en, this message translates to:
  /// **'Time ran out, but the other side could never have given mate.'**
  String get timeoutDraw;

  /// No description provided for @ratingChanged.
  ///
  /// In en, this message translates to:
  /// **'Your rating went from {before} to {after}.'**
  String ratingChanged(int before, int after);

  /// No description provided for @reviewGame.
  ///
  /// In en, this message translates to:
  /// **'Review the game'**
  String get reviewGame;

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get playAgain;

  /// No description provided for @gameReview.
  ///
  /// In en, this message translates to:
  /// **'Game review'**
  String get gameReview;

  /// No description provided for @reviewing.
  ///
  /// In en, this message translates to:
  /// **'Looking at the game'**
  String get reviewing;

  /// No description provided for @reviewWaitsForPhone.
  ///
  /// In en, this message translates to:
  /// **'The device is too hot. The review goes on by itself when it has cooled down.'**
  String get reviewWaitsForPhone;

  /// No description provided for @reviewSlow.
  ///
  /// In en, this message translates to:
  /// **'{why, select, hot{The device is hot, so the review takes its time.} warm{The device is warm, so the review takes its time.} saving{The device is saving power, so the review takes its time.} busy{The device is busy, so the review takes its time.} other{The battery is low, so the review takes its time.}}'**
  String reviewSlow(String why);

  /// No description provided for @reviewProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} positions'**
  String reviewProgress(int done, int total);

  /// No description provided for @reviewStopped.
  ///
  /// In en, this message translates to:
  /// **'The review stopped'**
  String get reviewStopped;

  /// No description provided for @reviewStoppedExplained.
  ///
  /// In en, this message translates to:
  /// **'What was found so far is saved.'**
  String get reviewStoppedExplained;

  /// No description provided for @accuracy.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}}: {percent}% accuracy'**
  String accuracy(String side, int percent);

  /// No description provided for @chancesGraph.
  ///
  /// In en, this message translates to:
  /// **'White\'s winning chances through the game'**
  String get chancesGraph;

  /// No description provided for @keyMoments.
  ///
  /// In en, this message translates to:
  /// **'Key moments'**
  String get keyMoments;

  /// No description provided for @noKeyMoments.
  ///
  /// In en, this message translates to:
  /// **'No big mistakes on your side in this game.'**
  String get noKeyMoments;

  /// No description provided for @moveLabel.
  ///
  /// In en, this message translates to:
  /// **'{label, select, book{A known opening move} best{The best move} good{A good move} inaccuracy{An inaccuracy} mistake{A mistake} other{A blunder}}'**
  String moveLabel(String label);

  /// No description provided for @betterWas.
  ///
  /// In en, this message translates to:
  /// **'Better was {move}.'**
  String betterWas(String move);

  /// No description provided for @startOfGame.
  ///
  /// In en, this message translates to:
  /// **'The start of the game'**
  String get startOfGame;

  /// No description provided for @leftOwnLine.
  ///
  /// In en, this message translates to:
  /// **'You left your own line with {move}. It plays {expected}.'**
  String leftOwnLine(String move, String expected);

  /// No description provided for @leftOpening.
  ///
  /// In en, this message translates to:
  /// **'You left the {course} with {move}. The line plays {expected}.'**
  String leftOpening(String course, String move, String expected);

  /// No description provided for @practiseLine.
  ///
  /// In en, this message translates to:
  /// **'Practise this line'**
  String get practiseLine;

  /// No description provided for @mistakesKept.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 mistake from this game is now an exercise.} other{{count} mistakes from this game are now exercises.}}'**
  String mistakesKept(int count);

  /// No description provided for @solveMistakes.
  ///
  /// In en, this message translates to:
  /// **'Solve them'**
  String get solveMistakes;

  /// No description provided for @findBetter.
  ///
  /// In en, this message translates to:
  /// **'You played {move} here. Find something better.'**
  String findBetter(String move);

  /// No description provided for @showAnswer.
  ///
  /// In en, this message translates to:
  /// **'Show the answer'**
  String get showAnswer;

  /// No description provided for @goodToo.
  ///
  /// In en, this message translates to:
  /// **'{move} is good too. The best was {best}.'**
  String goodToo(String move, String best);

  /// No description provided for @notBetter.
  ///
  /// In en, this message translates to:
  /// **'{move} is not the answer'**
  String notBetter(String move);

  /// No description provided for @mistakesDone.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to solve'**
  String get mistakesDone;

  /// No description provided for @mistakesDoneExplained.
  ///
  /// In en, this message translates to:
  /// **'Solved positions come back before you forget them. New ones come from reviewing your games.'**
  String get mistakesDoneExplained;

  /// No description provided for @searchGames.
  ///
  /// In en, this message translates to:
  /// **'Search your games'**
  String get searchGames;

  /// No description provided for @searchGamesHint.
  ///
  /// In en, this message translates to:
  /// **'Opening, level or result'**
  String get searchGamesHint;

  /// No description provided for @noGameFound.
  ///
  /// In en, this message translates to:
  /// **'No game matches.'**
  String get noGameFound;

  /// No description provided for @noGamesYet.
  ///
  /// In en, this message translates to:
  /// **'Finished games appear here, ready to be reviewed.'**
  String get noGamesYet;

  /// No description provided for @wonAgainst.
  ///
  /// In en, this message translates to:
  /// **'Won against level {number}'**
  String wonAgainst(int number);

  /// No description provided for @lostAgainst.
  ///
  /// In en, this message translates to:
  /// **'Lost against level {number}'**
  String lostAgainst(int number);

  /// No description provided for @drewAgainst.
  ///
  /// In en, this message translates to:
  /// **'Draw against level {number}'**
  String drewAgainst(int number);

  /// No description provided for @twoPlayersResult.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{Two players, White won} black{Two players, Black won} other{Two players, a draw}}'**
  String twoPlayersResult(String side);

  /// No description provided for @movesAndDate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 move} other{{count} moves}}, {date}'**
  String movesAndDate(int count, String date);

  /// No description provided for @playItOut.
  ///
  /// In en, this message translates to:
  /// **'Play it against the computer'**
  String get playItOut;

  /// No description provided for @playFromHere.
  ///
  /// In en, this message translates to:
  /// **'Play from here'**
  String get playFromHere;

  /// No description provided for @clockLeft.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} has {time} left'**
  String clockLeft(String side, String time);

  /// No description provided for @tabLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get tabLearn;

  /// No description provided for @learnUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The lessons could not be read. Reinstall the app to repair them.'**
  String get learnUnreadable;

  /// No description provided for @goOnWith.
  ///
  /// In en, this message translates to:
  /// **'Go on with'**
  String get goOnWith;

  /// No description provided for @startHere.
  ///
  /// In en, this message translates to:
  /// **'Start here'**
  String get startHere;

  /// No description provided for @allLessonsDone.
  ///
  /// In en, this message translates to:
  /// **'You have finished every lesson.'**
  String get allLessonsDone;

  /// No description provided for @allLessonsDoneExplained.
  ///
  /// In en, this message translates to:
  /// **'Repeat any of them, or keep going with puzzles.'**
  String get allLessonsDoneExplained;

  /// No description provided for @startLesson.
  ///
  /// In en, this message translates to:
  /// **'Start the lesson'**
  String get startLesson;

  /// No description provided for @lessonsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lesson} other{{count} lessons}}'**
  String lessonsCount(int count);

  /// No description provided for @lessonsDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} lessons done'**
  String lessonsDone(int done, int total);

  /// No description provided for @lessonNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not done yet'**
  String get lessonNotStarted;

  /// No description provided for @lessonDoneClean.
  ///
  /// In en, this message translates to:
  /// **'Done without a mistake'**
  String get lessonDoneClean;

  /// No description provided for @lessonDoneMistakes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Done with 1 mistake} other{Done with {count} mistakes}}'**
  String lessonDoneMistakes(int count);

  /// No description provided for @lessonFinished.
  ///
  /// In en, this message translates to:
  /// **'Lesson finished'**
  String get lessonFinished;

  /// No description provided for @lessonFinishedClean.
  ///
  /// In en, this message translates to:
  /// **'Not one mistake.'**
  String get lessonFinishedClean;

  /// No description provided for @lessonFinishedMistakes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One mistake on the way. That is how it sticks.} other{{count} mistakes on the way. That is how it sticks.}}'**
  String lessonFinishedMistakes(int count);

  /// No description provided for @nextLessonIs.
  ///
  /// In en, this message translates to:
  /// **'Next lesson: {title}'**
  String nextLessonIs(String title);

  /// No description provided for @nextLesson.
  ///
  /// In en, this message translates to:
  /// **'Next lesson'**
  String get nextLesson;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {steps}'**
  String stepOf(int step, int steps);

  /// No description provided for @squaresFound.
  ///
  /// In en, this message translates to:
  /// **'{found} of {wanted} found'**
  String squaresFound(int found, int wanted);

  /// No description provided for @notThatSquare.
  ///
  /// In en, this message translates to:
  /// **'Not that square'**
  String get notThatSquare;

  /// No description provided for @lookAgainAtBoard.
  ///
  /// In en, this message translates to:
  /// **'Look at the board again.'**
  String get lookAgainAtBoard;

  /// No description provided for @showOneSquare.
  ///
  /// In en, this message translates to:
  /// **'Show one'**
  String get showOneSquare;

  /// No description provided for @notWhatIsAsked.
  ///
  /// In en, this message translates to:
  /// **'{move} is allowed, but it is not what the lesson asks for.'**
  String notWhatIsAsked(String move);

  /// No description provided for @notTheBestMove.
  ///
  /// In en, this message translates to:
  /// **'{move} is not it. Look for something stronger.'**
  String notTheBestMove(String move);

  /// No description provided for @alsoGoodInLesson.
  ///
  /// In en, this message translates to:
  /// **'{move} is good too. The lesson had {expected} in mind.'**
  String alsoGoodInLesson(String move, String expected);

  /// No description provided for @notThatAnswer.
  ///
  /// In en, this message translates to:
  /// **'Not that one'**
  String get notThatAnswer;

  /// No description provided for @starsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star left} other{{count} stars left}}'**
  String starsLeft(int count);

  /// No description provided for @collectedShortest.
  ///
  /// In en, this message translates to:
  /// **'{moves, plural, =1{One move, the fewest possible.} other{{moves} moves, the fewest possible.}}'**
  String collectedShortest(int moves);

  /// No description provided for @collectedLonger.
  ///
  /// In en, this message translates to:
  /// **'You took {moves} moves. It can be done in {fewest}.'**
  String collectedLonger(int moves, int fewest);

  /// No description provided for @tryForFewer.
  ///
  /// In en, this message translates to:
  /// **'Try for fewer'**
  String get tryForFewer;

  /// No description provided for @winThis.
  ///
  /// In en, this message translates to:
  /// **'Win it. The computer defends as well as it can.'**
  String get winThis;

  /// No description provided for @holdThis.
  ///
  /// In en, this message translates to:
  /// **'Hold the draw. The computer tries to win.'**
  String get holdThis;

  /// No description provided for @movesSoFar.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Your move} =1{1 move so far} other{{count} moves so far}}'**
  String movesSoFar(int count);

  /// No description provided for @computerThinks.
  ///
  /// In en, this message translates to:
  /// **'The computer is thinking'**
  String get computerThinks;

  /// No description provided for @winSlips.
  ///
  /// In en, this message translates to:
  /// **'{move} lets the win slip'**
  String winSlips(String move);

  /// No description provided for @drawSlips.
  ///
  /// In en, this message translates to:
  /// **'{move} loses'**
  String drawSlips(String move);

  /// No description provided for @slipAnswer.
  ///
  /// In en, this message translates to:
  /// **'{reply} is the answer. Your move is taken back, so try another one.'**
  String slipAnswer(String reply);

  /// No description provided for @slipStalemate.
  ///
  /// In en, this message translates to:
  /// **'That is stalemate, only a draw. Your move is taken back, so try another one.'**
  String get slipStalemate;

  /// No description provided for @slipDraw.
  ///
  /// In en, this message translates to:
  /// **'After that nobody can win any more. Your move is taken back, so try another one.'**
  String get slipDraw;

  /// No description provided for @engineSilent.
  ///
  /// In en, this message translates to:
  /// **'The computer does not answer'**
  String get engineSilent;

  /// No description provided for @engineSilentExplained.
  ///
  /// In en, this message translates to:
  /// **'You can go on with the lesson and play this ending later.'**
  String get engineSilentExplained;

  /// No description provided for @puzzleOf.
  ///
  /// In en, this message translates to:
  /// **'Puzzle {number} of {total}'**
  String puzzleOf(int number, int total);

  /// No description provided for @puzzleFind.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} to move. Find the best move.'**
  String puzzleFind(String side);

  /// No description provided for @puzzleKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Right. What comes next?'**
  String get puzzleKeepGoing;

  /// No description provided for @puzzlesSolved.
  ///
  /// In en, this message translates to:
  /// **'{clean, plural, =1{1 of {total} at the first try} other{{clean} of {total} at the first try}}'**
  String puzzlesSolved(int clean, int total);

  /// No description provided for @puzzlesMissing.
  ///
  /// In en, this message translates to:
  /// **'The puzzles could not be read'**
  String get puzzlesMissing;

  /// No description provided for @becomes.
  ///
  /// In en, this message translates to:
  /// **'{piece, select, knight{Knight} bishop{Bishop} rook{Rook} other{Queen}}'**
  String becomes(String piece);

  /// No description provided for @puzzles.
  ///
  /// In en, this message translates to:
  /// **'Puzzles'**
  String get puzzles;

  /// No description provided for @puzzlesExplained.
  ///
  /// In en, this message translates to:
  /// **'Positions from real games in which one side can win something, or save the game.'**
  String get puzzlesExplained;

  /// No description provided for @yourPuzzleRating.
  ///
  /// In en, this message translates to:
  /// **'Your puzzle rating: {rating}'**
  String yourPuzzleRating(int rating);

  /// No description provided for @puzzleRatingSettles.
  ///
  /// In en, this message translates to:
  /// **'Your puzzle rating: {rating}. It is still settling.'**
  String puzzleRatingSettles(int rating);

  /// No description provided for @puzzlesMixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed puzzles'**
  String get puzzlesMixed;

  /// No description provided for @puzzlesMixedExplained.
  ///
  /// In en, this message translates to:
  /// **'All kinds, as hard as you are strong'**
  String get puzzlesMixedExplained;

  /// No description provided for @puzzlesAgain.
  ///
  /// In en, this message translates to:
  /// **'The ones you missed'**
  String get puzzlesAgain;

  /// No description provided for @puzzlesDue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing due right now} =1{1 puzzle due again} other{{count} puzzles due again}}'**
  String puzzlesDue(int count);

  /// No description provided for @puzzleStorm.
  ///
  /// In en, this message translates to:
  /// **'Three-minute run'**
  String get puzzleStorm;

  /// No description provided for @puzzleStormExplained.
  ///
  /// In en, this message translates to:
  /// **'As many as you can. They get harder.'**
  String get puzzleStormExplained;

  /// No description provided for @puzzleStreak.
  ///
  /// In en, this message translates to:
  /// **'Until the first miss'**
  String get puzzleStreak;

  /// No description provided for @puzzleStreakExplained.
  ///
  /// In en, this message translates to:
  /// **'No clock, but one mistake ends it.'**
  String get puzzleStreakExplained;

  /// No description provided for @puzzlesByTheme.
  ///
  /// In en, this message translates to:
  /// **'By theme'**
  String get puzzlesByTheme;

  /// No description provided for @puzzlesByThemeExplained.
  ///
  /// In en, this message translates to:
  /// **'Forks, pins, mates and endings'**
  String get puzzlesByThemeExplained;

  /// No description provided for @puzzlesByOpening.
  ///
  /// In en, this message translates to:
  /// **'By opening'**
  String get puzzlesByOpening;

  /// No description provided for @puzzlesByOpeningExplained.
  ///
  /// In en, this message translates to:
  /// **'From games that began with it'**
  String get puzzlesByOpeningExplained;

  /// No description provided for @puzzlesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 puzzle} other{{count} puzzles}}'**
  String puzzlesCount(int count);

  /// No description provided for @noPuzzlesDue.
  ///
  /// In en, this message translates to:
  /// **'Nothing to repeat right now'**
  String get noPuzzlesDue;

  /// No description provided for @noPuzzlesDueExplained.
  ///
  /// In en, this message translates to:
  /// **'A puzzle you miss comes back the next day, and then later and later.'**
  String get noPuzzlesDueExplained;

  /// No description provided for @nextPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Next puzzle'**
  String get nextPuzzle;

  /// No description provided for @newRun.
  ///
  /// In en, this message translates to:
  /// **'New run'**
  String get newRun;

  /// No description provided for @puzzlesSolvedOf.
  ///
  /// In en, this message translates to:
  /// **'{solved} of {total} solved'**
  String puzzlesSolvedOf(int solved, int total);

  /// No description provided for @timeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String timeLeft(String time);

  /// No description provided for @puzzleSolvedLate.
  ///
  /// In en, this message translates to:
  /// **'Solved, but not at the first try'**
  String get puzzleSolvedLate;

  /// No description provided for @puzzleRated.
  ///
  /// In en, this message translates to:
  /// **'This puzzle is rated {rating}.'**
  String puzzleRated(int rating);

  /// No description provided for @puzzleRatingUp.
  ///
  /// In en, this message translates to:
  /// **'Your puzzle rating is now {rating}, up {change}.'**
  String puzzleRatingUp(int rating, int change);

  /// No description provided for @puzzleRatingDown.
  ///
  /// In en, this message translates to:
  /// **'Your puzzle rating is now {rating}, down {change}.'**
  String puzzleRatingDown(int rating, int change);

  /// No description provided for @puzzleRatingSame.
  ///
  /// In en, this message translates to:
  /// **'Your puzzle rating stays at {rating}.'**
  String puzzleRatingSame(int rating);

  /// No description provided for @puzzleComesBack.
  ///
  /// In en, this message translates to:
  /// **'The puzzle comes back tomorrow.'**
  String get puzzleComesBack;

  /// No description provided for @missedComeBack.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The one you missed comes back tomorrow.} other{The {count} you missed come back tomorrow.}}'**
  String missedComeBack(int count);

  /// No description provided for @puzzleSeenBefore.
  ///
  /// In en, this message translates to:
  /// **'You have missed this one before.'**
  String get puzzleSeenBefore;

  /// No description provided for @puzzleStormSoFar.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Every solved puzzle counts.} =1{1 solved} other{{count} solved}}'**
  String puzzleStormSoFar(int count);

  /// No description provided for @puzzleStreakSoFar.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{One mistake ends the run.} =1{1 in a row} other{{count} in a row}}'**
  String puzzleStreakSoFar(int count);

  /// No description provided for @runSolved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None solved this time} =1{1 puzzle solved} other{{count} puzzles solved}}'**
  String runSolved(int count);

  /// No description provided for @runIsBest.
  ///
  /// In en, this message translates to:
  /// **'That is your best run so far.'**
  String get runIsBest;

  /// No description provided for @runBest.
  ///
  /// In en, this message translates to:
  /// **'Your best is {best}.'**
  String runBest(int best);

  /// No description provided for @puzzlesDone.
  ///
  /// In en, this message translates to:
  /// **'That was the last one'**
  String get puzzlesDone;

  /// No description provided for @endings.
  ///
  /// In en, this message translates to:
  /// **'Endings'**
  String get endings;

  /// No description provided for @endingsExplained.
  ///
  /// In en, this message translates to:
  /// **'Play them out against the computer, which defends as well as it can.'**
  String get endingsExplained;

  /// No description provided for @endingsDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String endingsDone(int done, int total);

  /// No description provided for @endingWin.
  ///
  /// In en, this message translates to:
  /// **'Win it'**
  String get endingWin;

  /// No description provided for @endingDraw.
  ///
  /// In en, this message translates to:
  /// **'Hold the draw'**
  String get endingDraw;

  /// No description provided for @endingWon.
  ///
  /// In en, this message translates to:
  /// **'{moves, plural, =1{Won in 1 move} other{Won in {moves} moves}}'**
  String endingWon(int moves);

  /// No description provided for @endingHeld.
  ///
  /// In en, this message translates to:
  /// **'Draw held'**
  String get endingHeld;

  /// No description provided for @themeKind.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, tactics{Tactics} mates{Checkmates} attack{Attacks} pawns{Pawns} other{Endings}}'**
  String themeKind(String kind);

  /// No description provided for @themeName.
  ///
  /// In en, this message translates to:
  /// **'{theme, select, hangingPiece{Take what is free} fork{Fork} pin{Pin} skewer{Skewer} discoveredAttack{Discovered attack} discoveredCheck{Discovered check} doubleCheck{Double check} capturingDefender{Capture the defender} deflection{Drag a defender away} attraction{Lure a piece to a bad square} interference{Cut a line of defence} clearance{Clear the way} xRayAttack{Attack through a piece} intermezzo{In-between move} trappedPiece{Trap a piece} sacrifice{Sacrifice} quietMove{Quiet move} defensiveMove{Find the defence} mateIn1{Mate in one} mateIn2{Mate in two} mateIn3{Mate in three} mateIn4{Mate in four} backRankMate{Back-rank mate} smotheredMate{Smothered mate} operaMate{Opera mate} anastasiaMate{Anastasia\'s mate} arabianMate{Arabian mate} bodenMate{Boden\'s mate} hookMate{Hook mate} epauletteMate{Epaulette mate} dovetailMate{Dovetail mate} swallowstailMate{Swallow\'s tail mate} pillsburysMate{Pillsbury\'s mate} morphysMate{Morphy\'s mate} doubleBishopMate{Two-bishop mate} blindSwineMate{Two rooks on the seventh} kingsideAttack{Attack on the kingside} queensideAttack{Attack on the queenside} exposedKing{The king in the open} attackingF2F7{Attack on f2 or f7} advancedPawn{Far advanced pawn} promotion{Promotion} underPromotion{Promote to something else} enPassant{En passant} pawnEndgame{Pawn endings} rookEndgame{Rook endings} queenEndgame{Queen endings} queenRookEndgame{Queen and rook endings} bishopEndgame{Bishop endings} knightEndgame{Knight endings} other{No good move left}}'**
  String themeName(String theme);

  /// No description provided for @puzzleAnswerWas.
  ///
  /// In en, this message translates to:
  /// **'The answer was {move}. The puzzle comes back tomorrow.'**
  String puzzleAnswerWas(String move);

  /// No description provided for @puzzleStormMiss.
  ///
  /// In en, this message translates to:
  /// **'That costs ten seconds.'**
  String get puzzleStormMiss;

  /// No description provided for @puzzleThemesWere.
  ///
  /// In en, this message translates to:
  /// **'Themes: {themes}.'**
  String puzzleThemesWere(String themes);

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @welcomeExplained.
  ///
  /// In en, this message translates to:
  /// **'Openings, lessons, puzzles and games against the computer. Everything is on your device and works without a connection.'**
  String get welcomeExplained;

  /// No description provided for @cannotRead.
  ///
  /// In en, this message translates to:
  /// **'Something could not be read'**
  String get cannotRead;

  /// No description provided for @cannotReadExplained.
  ///
  /// In en, this message translates to:
  /// **'Your progress or the lessons did not open. Nothing has been deleted. Try again, and if that does not help, close the app and open it once more.'**
  String get cannotReadExplained;

  /// No description provided for @playItAgain.
  ///
  /// In en, this message translates to:
  /// **'Your {move} was not checked and does not count. Play it again, or try another move.'**
  String playItAgain(String move);

  /// No description provided for @howMuchChess.
  ///
  /// In en, this message translates to:
  /// **'How much chess do you know?'**
  String get howMuchChess;

  /// No description provided for @experienceNone.
  ///
  /// In en, this message translates to:
  /// **'I am new to chess'**
  String get experienceNone;

  /// No description provided for @experienceNoneAbout.
  ///
  /// In en, this message translates to:
  /// **'Start with how the pieces move.'**
  String get experienceNoneAbout;

  /// No description provided for @experienceRules.
  ///
  /// In en, this message translates to:
  /// **'I know the rules'**
  String get experienceRules;

  /// No description provided for @experienceRulesAbout.
  ///
  /// In en, this message translates to:
  /// **'I play now and then.'**
  String get experienceRulesAbout;

  /// No description provided for @experienceClub.
  ///
  /// In en, this message translates to:
  /// **'I play often'**
  String get experienceClub;

  /// No description provided for @experienceClubAbout.
  ///
  /// In en, this message translates to:
  /// **'I know some openings and common tactics.'**
  String get experienceClubAbout;

  /// No description provided for @experienceAdvanced.
  ///
  /// In en, this message translates to:
  /// **'I play tournaments'**
  String get experienceAdvanced;

  /// No description provided for @experienceAdvancedAbout.
  ///
  /// In en, this message translates to:
  /// **'I am looking for depth.'**
  String get experienceAdvancedAbout;

  /// No description provided for @whatDoYouWant.
  ///
  /// In en, this message translates to:
  /// **'What do you want most?'**
  String get whatDoYouWant;

  /// No description provided for @goalAll.
  ///
  /// In en, this message translates to:
  /// **'A bit of everything'**
  String get goalAll;

  /// No description provided for @goalAllAbout.
  ///
  /// In en, this message translates to:
  /// **'Openings, lessons and puzzles in turn.'**
  String get goalAllAbout;

  /// No description provided for @goalOpenings.
  ///
  /// In en, this message translates to:
  /// **'Learn openings'**
  String get goalOpenings;

  /// No description provided for @goalOpeningsAbout.
  ///
  /// In en, this message translates to:
  /// **'A new line on most days.'**
  String get goalOpeningsAbout;

  /// No description provided for @goalSkills.
  ///
  /// In en, this message translates to:
  /// **'Play better'**
  String get goalSkills;

  /// No description provided for @goalSkillsAbout.
  ///
  /// In en, this message translates to:
  /// **'Tactics, plans and endings before openings.'**
  String get goalSkillsAbout;

  /// No description provided for @howLongEachDay.
  ///
  /// In en, this message translates to:
  /// **'How long do you want to practise each day?'**
  String get howLongEachDay;

  /// No description provided for @howLongEachDayAbout.
  ///
  /// In en, this message translates to:
  /// **'A little every day beats a lot once a week. You can change this at any time.'**
  String get howLongEachDayAbout;

  /// No description provided for @minutesADay.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String minutesADay(int minutes);

  /// No description provided for @threeOpenings.
  ///
  /// In en, this message translates to:
  /// **'Three openings for every game'**
  String get threeOpenings;

  /// No description provided for @threeOpeningsAbout.
  ///
  /// In en, this message translates to:
  /// **'These suit you to begin with. Change any of them, now or later.'**
  String get threeOpeningsAbout;

  /// No description provided for @asWhite.
  ///
  /// In en, this message translates to:
  /// **'As White'**
  String get asWhite;

  /// No description provided for @againstE4.
  ///
  /// In en, this message translates to:
  /// **'As Black against 1. e4'**
  String get againstE4;

  /// No description provided for @againstD4.
  ///
  /// In en, this message translates to:
  /// **'As Black against 1. d4'**
  String get againstD4;

  /// No description provided for @learnThese.
  ///
  /// In en, this message translates to:
  /// **'Learn these'**
  String get learnThese;

  /// No description provided for @findYourLevel.
  ///
  /// In en, this message translates to:
  /// **'Find your level'**
  String get findYourLevel;

  /// No description provided for @findYourLevelAbout.
  ///
  /// In en, this message translates to:
  /// **'Twelve puzzles that get harder or easier with every answer. They decide which lessons, puzzles and opponents you start with. It takes about five minutes.'**
  String get findYourLevelAbout;

  /// No description provided for @findYourLevelShort.
  ///
  /// In en, this message translates to:
  /// **'Twelve puzzles, about five minutes'**
  String get findYourLevelShort;

  /// No description provided for @solveTwelve.
  ///
  /// In en, this message translates to:
  /// **'Solve {count} puzzles'**
  String solveTwelve(int count);

  /// No description provided for @withoutTheTest.
  ///
  /// In en, this message translates to:
  /// **'Start without the test'**
  String get withoutTheTest;

  /// No description provided for @iDoNotKnow.
  ///
  /// In en, this message translates to:
  /// **'I don\'t know'**
  String get iDoNotKnow;

  /// No description provided for @testGoesOn.
  ///
  /// In en, this message translates to:
  /// **'On to the next one.'**
  String get testGoesOn;

  /// No description provided for @levelFound.
  ///
  /// In en, this message translates to:
  /// **'Your puzzle rating is about {rating}'**
  String levelFound(int rating);

  /// No description provided for @levelFoundAbout.
  ///
  /// In en, this message translates to:
  /// **'Your lessons and puzzles start there. Against the computer, level {level} should suit you.'**
  String levelFoundAbout(int level);

  /// No description provided for @startWithOneLesson.
  ///
  /// In en, this message translates to:
  /// **'Start with one lesson'**
  String get startWithOneLesson;

  /// No description provided for @firstLessonExplained.
  ///
  /// In en, this message translates to:
  /// **'It takes a few minutes, and you move the pieces yourself.'**
  String get firstLessonExplained;

  /// No description provided for @stepLesson.
  ///
  /// In en, this message translates to:
  /// **'Take a lesson'**
  String get stepLesson;

  /// No description provided for @stepLessonDone.
  ///
  /// In en, this message translates to:
  /// **'Lesson finished'**
  String get stepLessonDone;

  /// No description provided for @stepPuzzles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Solve 1 puzzle} other{Solve {count} puzzles}}'**
  String stepPuzzles(int count);

  /// No description provided for @stepPuzzlesDone.
  ///
  /// In en, this message translates to:
  /// **'Puzzles solved'**
  String get stepPuzzlesDone;

  /// No description provided for @tabAnalyse.
  ///
  /// In en, this message translates to:
  /// **'Analyse'**
  String get tabAnalyse;

  /// No description provided for @newAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Start from the first move'**
  String get newAnalysis;

  /// No description provided for @setUpPosition.
  ///
  /// In en, this message translates to:
  /// **'Set up a position'**
  String get setUpPosition;

  /// No description provided for @setUpPositionAbout.
  ///
  /// In en, this message translates to:
  /// **'Put the pieces where you want them'**
  String get setUpPositionAbout;

  /// No description provided for @pasteGame.
  ///
  /// In en, this message translates to:
  /// **'Paste a game or a position'**
  String get pasteGame;

  /// No description provided for @pasteGameAbout.
  ///
  /// In en, this message translates to:
  /// **'PGN and FEN, from any chess app'**
  String get pasteGameAbout;

  /// No description provided for @yourAnalyses.
  ///
  /// In en, this message translates to:
  /// **'Your analyses'**
  String get yourAnalyses;

  /// No description provided for @noAnalyses.
  ///
  /// In en, this message translates to:
  /// **'Look into any position with the engine and the statistics. What you try is kept here.'**
  String get noAnalyses;

  /// No description provided for @anAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get anAnalysis;

  /// No description provided for @panelMoves.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get panelMoves;

  /// No description provided for @panelEngine.
  ///
  /// In en, this message translates to:
  /// **'Engine'**
  String get panelEngine;

  /// No description provided for @panelOpenings.
  ///
  /// In en, this message translates to:
  /// **'Openings'**
  String get panelOpenings;

  /// No description provided for @noMovesYet.
  ///
  /// In en, this message translates to:
  /// **'Play moves on the board. If you go back and play another one, it becomes a branch.'**
  String get noMovesYet;

  /// No description provided for @editMove.
  ///
  /// In en, this message translates to:
  /// **'Comment on {move}'**
  String editMove(String move);

  /// No description provided for @comment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get comment;

  /// No description provided for @moveSign.
  ///
  /// In en, this message translates to:
  /// **'Sign'**
  String get moveSign;

  /// No description provided for @noSign.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noSign;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @makeMainLine.
  ///
  /// In en, this message translates to:
  /// **'Make this the main line'**
  String get makeMainLine;

  /// No description provided for @deleteFromHere.
  ///
  /// In en, this message translates to:
  /// **'Delete from here on'**
  String get deleteFromHere;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreActions;

  /// No description provided for @renameAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameAnalysis;

  /// No description provided for @nameOfAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameOfAnalysis;

  /// No description provided for @copyPosition.
  ///
  /// In en, this message translates to:
  /// **'Copy the position'**
  String get copyPosition;

  /// No description provided for @copyMoves.
  ///
  /// In en, this message translates to:
  /// **'Copy the moves'**
  String get copyMoves;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @deleteAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Delete this analysis'**
  String get deleteAnalysis;

  /// No description provided for @deleteAnalysisQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this analysis with all its moves?'**
  String get deleteAnalysisQuestion;

  /// No description provided for @analysisUnreadable.
  ///
  /// In en, this message translates to:
  /// **'This analysis cannot be read any more. Delete it?'**
  String get analysisUnreadable;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @engineThinks.
  ///
  /// In en, this message translates to:
  /// **'Thinking, depth {depth}'**
  String engineThinks(int depth);

  /// No description provided for @engineLooked.
  ///
  /// In en, this message translates to:
  /// **'Depth {depth}'**
  String engineLooked(int depth);

  /// No description provided for @engineStarts.
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get engineStarts;

  /// No description provided for @engineOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get engineOff;

  /// No description provided for @engineStuck.
  ///
  /// In en, this message translates to:
  /// **'It does not answer.'**
  String get engineStuck;

  /// No description provided for @goDeeper.
  ///
  /// In en, this message translates to:
  /// **'Look deeper'**
  String get goDeeper;

  /// No description provided for @linesShown.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get linesShown;

  /// No description provided for @showThreat.
  ///
  /// In en, this message translates to:
  /// **'Show what the other side threatens'**
  String get showThreat;

  /// No description provided for @evalEqual.
  ///
  /// In en, this message translates to:
  /// **'About equal'**
  String get evalEqual;

  /// No description provided for @evalBetter.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} is {degree, select, slightly{slightly better} clearly{clearly better} other{winning}}'**
  String evalBetter(String side, String degree);

  /// No description provided for @evalMate.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} mates in {count}'**
  String evalMate(String side, int count);

  /// No description provided for @evalWins.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} wins'**
  String evalWins(String side);

  /// No description provided for @evalDraw.
  ///
  /// In en, this message translates to:
  /// **'A draw'**
  String get evalDraw;

  /// No description provided for @evalExact.
  ///
  /// In en, this message translates to:
  /// **'With this few pieces the result is certain.'**
  String get evalExact;

  /// No description provided for @gameOverMate.
  ///
  /// In en, this message translates to:
  /// **'Checkmate. {side, select, white{White} other{Black}} has won.'**
  String gameOverMate(String side);

  /// No description provided for @gameOverDraw.
  ///
  /// In en, this message translates to:
  /// **'The game is over: a draw.'**
  String get gameOverDraw;

  /// No description provided for @allPlayers.
  ///
  /// In en, this message translates to:
  /// **'All players'**
  String get allPlayers;

  /// No description provided for @playersRated.
  ///
  /// In en, this message translates to:
  /// **'{band, select, under1200{Players under 1200} from1200{Players from 1200 to 1599} from1600{Players from 1600 to 1999} other{Players from 2000}}'**
  String playersRated(String band);

  /// No description provided for @whoseGames.
  ///
  /// In en, this message translates to:
  /// **'Whose games'**
  String get whoseGames;

  /// No description provided for @gamesHere.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 game} other{{count} games}}'**
  String gamesHere(int count);

  /// No description provided for @resultsOf.
  ///
  /// In en, this message translates to:
  /// **'White won {white}%, {draws}% were drawn, Black won {black}%'**
  String resultsOf(int white, int draws, int black);

  /// No description provided for @gamesRunOut.
  ///
  /// In en, this message translates to:
  /// **'Too few games reach this position. The engine suggests:'**
  String get gamesRunOut;

  /// No description provided for @inYourOwnLines.
  ///
  /// In en, this message translates to:
  /// **'In your own lines'**
  String get inYourOwnLines;

  /// No description provided for @inYourOpening.
  ///
  /// In en, this message translates to:
  /// **'In your {course}'**
  String inYourOpening(String course);

  /// No description provided for @noGamesForSetup.
  ///
  /// In en, this message translates to:
  /// **'There are no statistics for positions you set up. The engine suggests:'**
  String get noGamesForSetup;

  /// No description provided for @analyseThis.
  ///
  /// In en, this message translates to:
  /// **'Analyse'**
  String get analyseThis;

  /// No description provided for @whoMoves.
  ///
  /// In en, this message translates to:
  /// **'Who moves'**
  String get whoMoves;

  /// No description provided for @mayCastle.
  ///
  /// In en, this message translates to:
  /// **'May still castle'**
  String get mayCastle;

  /// No description provided for @castleShort.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}}, kingside'**
  String castleShort(String side);

  /// No description provided for @castleLong.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}}, queenside'**
  String castleLong(String side);

  /// No description provided for @firstPosition.
  ///
  /// In en, this message translates to:
  /// **'Starting position'**
  String get firstPosition;

  /// No description provided for @clearBoard.
  ///
  /// In en, this message translates to:
  /// **'Empty board'**
  String get clearBoard;

  /// No description provided for @eraser.
  ///
  /// In en, this message translates to:
  /// **'Take pieces away'**
  String get eraser;

  /// No description provided for @pieceNamed.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} {role, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}}'**
  String pieceNamed(String side, String role);

  /// No description provided for @analysePosition.
  ///
  /// In en, this message translates to:
  /// **'Analyse this position'**
  String get analysePosition;

  /// No description provided for @setupNeedsKings.
  ///
  /// In en, this message translates to:
  /// **'Each side needs one king.'**
  String get setupNeedsKings;

  /// No description provided for @setupPawns.
  ///
  /// In en, this message translates to:
  /// **'Pawns cannot stand on the first or last row.'**
  String get setupPawns;

  /// No description provided for @setupCheck.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} is in check, so {side, select, white{White} other{Black}} has to move.'**
  String setupCheck(String side);

  /// No description provided for @setupTooManyPawns.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} has more than eight pawns.'**
  String setupTooManyPawns(String side);

  /// No description provided for @setupTooManyPieces.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} has more pieces than a game allows. Every extra queen, rook, bishop or knight was a pawn once, so take away a pawn for it.'**
  String setupTooManyPieces(String side);

  /// No description provided for @setupOver.
  ///
  /// In en, this message translates to:
  /// **'The game is already over in this position.'**
  String get setupOver;

  /// No description provided for @setupImpossible.
  ///
  /// In en, this message translates to:
  /// **'This position cannot arise in a game.'**
  String get setupImpossible;

  /// No description provided for @pasteFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get pasteFromClipboard;

  /// No description provided for @pasteHint.
  ///
  /// In en, this message translates to:
  /// **'1. e4 e5 2. Nf3 ...'**
  String get pasteHint;

  /// No description provided for @openIt.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openIt;

  /// No description provided for @readingText.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get readingText;

  /// No description provided for @cannotReadGame.
  ///
  /// In en, this message translates to:
  /// **'No game or position could be read in this text.'**
  String get cannotReadGame;

  /// No description provided for @partlyRead.
  ///
  /// In en, this message translates to:
  /// **'Some moves did not fit and were left out.'**
  String get partlyRead;

  /// No description provided for @severalGames.
  ///
  /// In en, this message translates to:
  /// **'{count} games. Choose one.'**
  String severalGames(int count);

  /// No description provided for @gameOfPlayers.
  ///
  /// In en, this message translates to:
  /// **'{white} against {black}'**
  String gameOfPlayers(String white, String black);

  /// No description provided for @gameNumber.
  ///
  /// In en, this message translates to:
  /// **'Game {number}'**
  String gameNumber(int number);

  /// No description provided for @underOnePercent.
  ///
  /// In en, this message translates to:
  /// **'under 1%'**
  String get underOnePercent;

  /// No description provided for @newAnalysisAbout.
  ///
  /// In en, this message translates to:
  /// **'An empty board for any opening'**
  String get newAnalysisAbout;

  /// No description provided for @engineSlow.
  ///
  /// In en, this message translates to:
  /// **'{why, select, hot{The device is hot, so the engine takes its time.} warm{The device is warm, so the engine takes its time.} saving{The device is saving power, so the engine takes its time.} busy{The device is busy, so the engine takes its time.} other{The battery is low, so the engine takes its time.}}'**
  String engineSlow(String why);

  /// No description provided for @yourLines.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{Your lines as White} other{Your lines as Black}}'**
  String yourLines(String side);

  /// No description provided for @yourLinesAbout.
  ///
  /// In en, this message translates to:
  /// **'Lines you added yourself. They come up for review like all others.'**
  String get yourLinesAbout;

  /// No description provided for @learnMoves.
  ///
  /// In en, this message translates to:
  /// **'Learn these moves'**
  String get learnMoves;

  /// No description provided for @whichLines.
  ///
  /// In en, this message translates to:
  /// **'Which moves'**
  String get whichLines;

  /// No description provided for @allBranches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The whole line} other{All {count} lines}}'**
  String allBranches(int count);

  /// No description provided for @firstMoveCounts.
  ///
  /// In en, this message translates to:
  /// **'Where you have two moves in one position, only the first is learned.'**
  String get firstMoveCounts;

  /// No description provided for @nothingToLearn.
  ///
  /// In en, this message translates to:
  /// **'There is no move of {side, select, white{White} other{Black}} in it.'**
  String nothingToLearn(String side);

  /// No description provided for @nameOfLine.
  ///
  /// In en, this message translates to:
  /// **'Name of the line'**
  String get nameOfLine;

  /// No description provided for @addToMyLines.
  ///
  /// In en, this message translates to:
  /// **'Add to my lines'**
  String get addToMyLines;

  /// No description provided for @linesAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{You have these lines already.} =1{1 line added. You find it under Openings.} other{{count} lines added. You find them under Openings.}}'**
  String linesAdded(int count);

  /// No description provided for @lineAfter.
  ///
  /// In en, this message translates to:
  /// **'{title}, {move}'**
  String lineAfter(String title, String move);

  /// No description provided for @ownIdea.
  ///
  /// In en, this message translates to:
  /// **'You added this line yourself. Watch the moves first, then play them from memory.'**
  String get ownIdea;

  /// No description provided for @ownMove.
  ///
  /// In en, this message translates to:
  /// **'You chose this move yourself.'**
  String get ownMove;

  /// No description provided for @endOfLine.
  ///
  /// In en, this message translates to:
  /// **'That is the whole line'**
  String get endOfLine;

  /// No description provided for @deleteLine.
  ///
  /// In en, this message translates to:
  /// **'Delete this line'**
  String get deleteLine;

  /// No description provided for @deleteLineQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this line? Moves that other lines share are still reviewed.'**
  String get deleteLineQuestion;

  /// No description provided for @upToHere.
  ///
  /// In en, this message translates to:
  /// **'Up to the move on the board'**
  String get upToHere;

  /// No description provided for @yourLine.
  ///
  /// In en, this message translates to:
  /// **'Your line'**
  String get yourLine;

  /// No description provided for @branchesAfter.
  ///
  /// In en, this message translates to:
  /// **'Leaves after {move}'**
  String branchesAfter(String move);

  /// No description provided for @lineOptions.
  ///
  /// In en, this message translates to:
  /// **'{title}, options'**
  String lineOptions(String title);

  /// No description provided for @learnThisLine.
  ///
  /// In en, this message translates to:
  /// **'Learn this line'**
  String get learnThisLine;

  /// No description provided for @coverageNow.
  ///
  /// In en, this message translates to:
  /// **'You have an answer to {percent}% of what people play in the first five moves.'**
  String coverageNow(int percent);

  /// No description provided for @coverageLater.
  ///
  /// In en, this message translates to:
  /// **'Once you know every line of your openings, it will be {percent}%.'**
  String coverageLater(int percent);

  /// No description provided for @coverageTitle.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{Your answers as White} other{Your answers as Black}}'**
  String coverageTitle(String side);

  /// No description provided for @coverageWhose.
  ///
  /// In en, this message translates to:
  /// **'Counted in the games of {players}.'**
  String coverageWhose(String players);

  /// No description provided for @playersOf.
  ///
  /// In en, this message translates to:
  /// **'{band, select, under1200{players under 1200} from1200{players from 1200 to 1599} from1600{players from 1600 to 1999} from2000{players from 2000} other{players of every strength}}'**
  String playersOf(String band);

  /// No description provided for @gapsTitle.
  ///
  /// In en, this message translates to:
  /// **'Where you have no answer yet'**
  String get gapsTitle;

  /// No description provided for @gapsNone.
  ///
  /// In en, this message translates to:
  /// **'You have an answer to nearly everything people play here.'**
  String get gapsNone;

  /// No description provided for @gapShare.
  ///
  /// In en, this message translates to:
  /// **'{percent, plural, =0{Fewer than 1 game in 100} =1{1 game in 100} other{{percent} games in 100}}'**
  String gapShare(int percent);

  /// No description provided for @familyE4e5.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1. e4 e5: 1 opening} other{1. e4 e5: {count} openings}}'**
  String familyE4e5(int count);

  /// No description provided for @familyE4Others.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1. e4 and other replies: 1 opening} other{1. e4 and other replies: {count} openings}}'**
  String familyE4Others(int count);

  /// No description provided for @familyD4.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1. d4: 1 opening} other{1. d4: {count} openings}}'**
  String familyD4(int count);

  /// No description provided for @familyOtherFirst.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Other first moves: 1 opening} other{Other first moves: {count} openings}}'**
  String familyOtherFirst(int count);

  /// No description provided for @familyAgainstE4.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Against 1. e4: 1 opening} other{Against 1. e4: {count} openings}}'**
  String familyAgainstE4(int count);

  /// No description provided for @familySicilian.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Against 1. e4, the Sicilian: 1 opening} other{Against 1. e4, the Sicilian: {count} openings}}'**
  String familySicilian(int count);

  /// No description provided for @familyAgainstD4.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Against 1. d4: 1 opening} other{Against 1. d4: {count} openings}}'**
  String familyAgainstD4(int count);

  /// No description provided for @familyAgainstOthers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Against other first moves: 1 opening} other{Against other first moves: {count} openings}}'**
  String familyAgainstOthers(int count);

  /// No description provided for @puzzlesHere.
  ///
  /// In en, this message translates to:
  /// **'Puzzles from this opening'**
  String get puzzlesHere;

  /// No description provided for @moveHere.
  ///
  /// In en, this message translates to:
  /// **'The piece you chose can go here'**
  String get moveHere;

  /// No description provided for @squareEmpty.
  ///
  /// In en, this message translates to:
  /// **'{square}, empty'**
  String squareEmpty(String square);

  /// No description provided for @squareWith.
  ///
  /// In en, this message translates to:
  /// **'{square}, {piece}'**
  String squareWith(String square, String piece);

  /// No description provided for @spokenMove.
  ///
  /// In en, this message translates to:
  /// **'{piece} from {from} to {to}'**
  String spokenMove(String piece, String from, String to);

  /// No description provided for @typeMove.
  ///
  /// In en, this message translates to:
  /// **'Type a move'**
  String get typeMove;

  /// No description provided for @typeSquare.
  ///
  /// In en, this message translates to:
  /// **'Type a square'**
  String get typeSquare;

  /// No description provided for @typeMoveHow.
  ///
  /// In en, this message translates to:
  /// **'Write it the way you like: Nf3, e2e4, knight f3, O-O.'**
  String get typeMoveHow;

  /// No description provided for @typeSquareHow.
  ///
  /// In en, this message translates to:
  /// **'A letter from a to h and a number from 1 to 8, such as e4.'**
  String get typeSquareHow;

  /// No description provided for @typedNoMove.
  ///
  /// In en, this message translates to:
  /// **'That is not a move here, or more than one piece could make it.'**
  String get typedNoMove;

  /// No description provided for @typedNoSquare.
  ///
  /// In en, this message translates to:
  /// **'That is not a square.'**
  String get typedNoSquare;

  /// No description provided for @playIt.
  ///
  /// In en, this message translates to:
  /// **'Play it'**
  String get playIt;

  /// No description provided for @tapIt.
  ///
  /// In en, this message translates to:
  /// **'Choose it'**
  String get tapIt;

  /// No description provided for @pieceWord.
  ///
  /// In en, this message translates to:
  /// **'{role, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}}'**
  String pieceWord(String role);

  /// No description provided for @squareMarked.
  ///
  /// In en, this message translates to:
  /// **'{square}, marked'**
  String squareMarked(String square);

  /// No description provided for @squareStar.
  ///
  /// In en, this message translates to:
  /// **'{square}, with a star'**
  String squareStar(String square);

  /// No description provided for @settingsLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get settingsLearning;

  /// No description provided for @settingsLearningNow.
  ///
  /// In en, this message translates to:
  /// **'{goal}, {minutes} a day'**
  String settingsLearningNow(String goal, String minutes);

  /// No description provided for @settingsOpenings.
  ///
  /// In en, this message translates to:
  /// **'Openings you learn'**
  String get settingsOpenings;

  /// No description provided for @settingsOpeningsNow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None chosen} =1{1 opening} other{{count} openings}}'**
  String settingsOpeningsNow(int count);

  /// No description provided for @settingsLook.
  ///
  /// In en, this message translates to:
  /// **'Board and look'**
  String get settingsLook;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// The first choice in the list of languages, and its name in the settings.
  ///
  /// In en, this message translates to:
  /// **'The phone\'s language'**
  String get languageOfPhone;

  /// No description provided for @languageMoves.
  ///
  /// In en, this message translates to:
  /// **'Moves are written the same in every language: K is the king, Q the queen, R the rook, B the bishop and N the knight.'**
  String get languageMoves;

  /// No description provided for @settingsSound.
  ///
  /// In en, this message translates to:
  /// **'Sound and input'**
  String get settingsSound;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About Tabiya'**
  String get settingsAbout;

  /// No description provided for @boardColour.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get boardColour;

  /// No description provided for @boardSlate.
  ///
  /// In en, this message translates to:
  /// **'Slate'**
  String get boardSlate;

  /// No description provided for @boardGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get boardGreen;

  /// No description provided for @boardWood.
  ///
  /// In en, this message translates to:
  /// **'Wood'**
  String get boardWood;

  /// No description provided for @boardGrey.
  ///
  /// In en, this message translates to:
  /// **'Grey'**
  String get boardGrey;

  /// No description provided for @pieceSet.
  ///
  /// In en, this message translates to:
  /// **'Pieces'**
  String get pieceSet;

  /// No description provided for @piecesCburnett.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get piecesCburnett;

  /// No description provided for @piecesMerida.
  ///
  /// In en, this message translates to:
  /// **'Merida'**
  String get piecesMerida;

  /// No description provided for @piecesChessnut.
  ///
  /// In en, this message translates to:
  /// **'Chessnut'**
  String get piecesChessnut;

  /// No description provided for @piecesRhosgfx.
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get piecesRhosgfx;

  /// No description provided for @piecesFantasy.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get piecesFantasy;

  /// No description provided for @moveSpeed.
  ///
  /// In en, this message translates to:
  /// **'How fast pieces move'**
  String get moveSpeed;

  /// No description provided for @speedStill.
  ///
  /// In en, this message translates to:
  /// **'At once'**
  String get speedStill;

  /// No description provided for @speedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get speedFast;

  /// No description provided for @speedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get speedNormal;

  /// No description provided for @speedSlow.
  ///
  /// In en, this message translates to:
  /// **'Slowly'**
  String get speedSlow;

  /// No description provided for @showCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Letters and numbers on the board'**
  String get showCoordinates;

  /// No description provided for @appTheme.
  ///
  /// In en, this message translates to:
  /// **'Light or dark'**
  String get appTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Like the device'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @playSounds.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get playSounds;

  /// No description provided for @playSoundsAbout.
  ///
  /// In en, this message translates to:
  /// **'Moves, captures and checks. Silent when the device is.'**
  String get playSoundsAbout;

  /// No description provided for @vibrateSetting.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibrateSetting;

  /// No description provided for @vibrateAbout.
  ///
  /// In en, this message translates to:
  /// **'A light tap for a move, a stronger one for a mistake.'**
  String get vibrateAbout;

  /// No description provided for @typeMovesSetting.
  ///
  /// In en, this message translates to:
  /// **'Type moves'**
  String get typeMovesSetting;

  /// No description provided for @typeMovesAbout.
  ///
  /// In en, this message translates to:
  /// **'Shows a keyboard button at every board. With a screen reader it is always there.'**
  String get typeMovesAbout;

  /// No description provided for @soundsNow.
  ///
  /// In en, this message translates to:
  /// **'{sounds, select, true{Sounds on} other{Sounds off}}, {vibrates, select, true{vibration on} other{vibration off}}'**
  String soundsNow(String sounds, String vibrates);

  /// No description provided for @aboutText.
  ///
  /// In en, this message translates to:
  /// **'Tabiya teaches chess without a connection, an account or advertising. It sends nothing you do to anyone.'**
  String get aboutText;

  /// No description provided for @aboutFree.
  ///
  /// In en, this message translates to:
  /// **'It is free software under the GNU General Public License, version 3. You may use it, study it, change it and pass it on.'**
  String get aboutFree;

  /// No description provided for @versionNumber.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionNumber(String version);

  /// No description provided for @yourProgress.
  ///
  /// In en, this message translates to:
  /// **'Your progress'**
  String get yourProgress;

  /// No description provided for @progressOpenings.
  ///
  /// In en, this message translates to:
  /// **'Openings in your memory'**
  String get progressOpenings;

  /// No description provided for @progressOpeningsAbout.
  ///
  /// In en, this message translates to:
  /// **'How well you know the moves of each opening.'**
  String get progressOpeningsAbout;

  /// No description provided for @memoryUnseen.
  ///
  /// In en, this message translates to:
  /// **'Not learned yet'**
  String get memoryUnseen;

  /// No description provided for @memoryLearning.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get memoryLearning;

  /// No description provided for @memoryFamiliar.
  ///
  /// In en, this message translates to:
  /// **'Familiar'**
  String get memoryFamiliar;

  /// No description provided for @memorySolid.
  ///
  /// In en, this message translates to:
  /// **'Known well'**
  String get memorySolid;

  /// No description provided for @memorySpoken.
  ///
  /// In en, this message translates to:
  /// **'{opening}: {solid} moves known well, {familiar} familiar, {learning} new, {unseen} not learned yet'**
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen);

  /// No description provided for @movesKnown.
  ///
  /// In en, this message translates to:
  /// **'{known} of {all} moves'**
  String movesKnown(int known, int all);

  /// No description provided for @progressReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews to come'**
  String get progressReviews;

  /// No description provided for @progressReviewsAbout.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing falls due in the next seven days.} =1{1 move falls due in the next seven days.} other{{count} moves fall due in the next seven days.}}'**
  String progressReviewsAbout(int count);

  /// No description provided for @reviewsOnDay.
  ///
  /// In en, this message translates to:
  /// **'{day}: {count, plural, =0{no moves} =1{1 move} other{{count} moves}}'**
  String reviewsOnDay(String day, int count);

  /// No description provided for @progressGames.
  ///
  /// In en, this message translates to:
  /// **'Against the computer'**
  String get progressGames;

  /// No description provided for @progressPuzzles.
  ///
  /// In en, this message translates to:
  /// **'Puzzles'**
  String get progressPuzzles;

  /// No description provided for @ratingFrom.
  ///
  /// In en, this message translates to:
  /// **'{before} on {date}'**
  String ratingFrom(int before, String date);

  /// No description provided for @ratingSpoken.
  ///
  /// In en, this message translates to:
  /// **'{name}: from {before} on {date} to {now}'**
  String ratingSpoken(String name, int before, String date, int now);

  /// No description provided for @progressWeak.
  ///
  /// In en, this message translates to:
  /// **'Themes to work on'**
  String get progressWeak;

  /// No description provided for @progressWeakAbout.
  ///
  /// In en, this message translates to:
  /// **'These go worse than your other puzzles.'**
  String get progressWeakAbout;

  /// No description provided for @themeSolved.
  ///
  /// In en, this message translates to:
  /// **'{solved} of {tried} solved'**
  String themeSolved(int solved, int tried);

  /// No description provided for @progressMilestones.
  ///
  /// In en, this message translates to:
  /// **'Stations on your way'**
  String get progressMilestones;

  /// No description provided for @milestoneFirstLine.
  ///
  /// In en, this message translates to:
  /// **'First line known by heart'**
  String get milestoneFirstLine;

  /// No description provided for @milestoneFirstLesson.
  ///
  /// In en, this message translates to:
  /// **'First lesson'**
  String get milestoneFirstLesson;

  /// No description provided for @milestoneGroup.
  ///
  /// In en, this message translates to:
  /// **'Every lesson of {group}'**
  String milestoneGroup(String group);

  /// No description provided for @milestoneOpening.
  ///
  /// In en, this message translates to:
  /// **'The whole {opening}'**
  String milestoneOpening(String opening);

  /// No description provided for @milestoneLevel.
  ///
  /// In en, this message translates to:
  /// **'Level {level} beaten'**
  String milestoneLevel(int level);

  /// No description provided for @milestonePuzzles.
  ///
  /// In en, this message translates to:
  /// **'{count} puzzles solved'**
  String milestonePuzzles(int count);

  /// No description provided for @milestoneDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days of practice'**
  String milestoneDays(int count);

  /// No description provided for @milestoneNext.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String milestoneNext(int done, int total);

  /// No description provided for @milestonesAll.
  ///
  /// In en, this message translates to:
  /// **'Show all {count}'**
  String milestonesAll(int count);

  /// No description provided for @nextStations.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextStations;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @remindersNow.
  ///
  /// In en, this message translates to:
  /// **'{on, select, true{Around {time}} other{Off}}'**
  String remindersNow(String on, String time);

  /// No description provided for @remindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me to review'**
  String get remindMe;

  /// No description provided for @remindMeAbout.
  ///
  /// In en, this message translates to:
  /// **'On days when moves are waiting for you. Without practice it stops after two weeks.'**
  String get remindMeAbout;

  /// No description provided for @remindAt.
  ///
  /// In en, this message translates to:
  /// **'Around what time'**
  String get remindAt;

  /// No description provided for @remindersRefused.
  ///
  /// In en, this message translates to:
  /// **'Your device does not let Tabiya show notifications. You can allow them in its settings.'**
  String get remindersRefused;

  /// No description provided for @openPhoneSettings.
  ///
  /// In en, this message translates to:
  /// **'Open the device\'s settings'**
  String get openPhoneSettings;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 move is waiting for you} other{{count} moves are waiting for you}}'**
  String reminderTitle(int count);

  /// No description provided for @reminderText.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, one{A review takes about a minute.} other{A review takes about {minutes} minutes.}}'**
  String reminderText(int minutes);

  /// No description provided for @reminderLast.
  ///
  /// In en, this message translates to:
  /// **'This is the last reminder until you open Tabiya again.'**
  String get reminderLast;

  /// No description provided for @yourData.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get yourData;

  /// No description provided for @yourDataAbout.
  ///
  /// In en, this message translates to:
  /// **'What you learn is kept on this device, and Tabiya sends it nowhere. Save a copy now and then, and before you change devices.'**
  String get yourDataAbout;

  /// No description provided for @yourDataInBackup.
  ///
  /// In en, this message translates to:
  /// **'If your device backs itself up to iCloud or a computer, that backup holds it too.'**
  String get yourDataInBackup;

  /// No description provided for @yourDataNow.
  ///
  /// In en, this message translates to:
  /// **'Save a copy or bring one back'**
  String get yourDataNow;

  /// No description provided for @saveCopy.
  ///
  /// In en, this message translates to:
  /// **'Save a copy'**
  String get saveCopy;

  /// No description provided for @saveCopyAbout.
  ///
  /// In en, this message translates to:
  /// **'One file with all your progress, games and settings. You choose where it goes.'**
  String get saveCopyAbout;

  /// No description provided for @restoreCopy.
  ///
  /// In en, this message translates to:
  /// **'Bring back a copy'**
  String get restoreCopy;

  /// No description provided for @restoreCopyAbout.
  ///
  /// In en, this message translates to:
  /// **'Choose a file you saved before.'**
  String get restoreCopyAbout;

  /// No description provided for @copySaved.
  ///
  /// In en, this message translates to:
  /// **'Your copy is saved.'**
  String get copySaved;

  /// No description provided for @copyRestored.
  ///
  /// In en, this message translates to:
  /// **'Your copy is back.'**
  String get copyRestored;

  /// No description provided for @copyIsOther.
  ///
  /// In en, this message translates to:
  /// **'This file is not a copy from Tabiya.'**
  String get copyIsOther;

  /// No description provided for @copyIsDamaged.
  ///
  /// In en, this message translates to:
  /// **'This copy is damaged and cannot be used. Nothing was changed.'**
  String get copyIsDamaged;

  /// No description provided for @copyIsNewer.
  ///
  /// In en, this message translates to:
  /// **'This copy comes from a newer Tabiya. Update the app first.'**
  String get copyIsNewer;

  /// No description provided for @copyFailed.
  ///
  /// In en, this message translates to:
  /// **'That did not work. Check that there is enough free space, and try again. Nothing was changed.'**
  String get copyFailed;

  /// No description provided for @restoreQuestion.
  ///
  /// In en, this message translates to:
  /// **'Bring back this copy?'**
  String get restoreQuestion;

  /// No description provided for @copyHolds.
  ///
  /// In en, this message translates to:
  /// **'It holds {lines, plural, one{1 line} other{{lines} lines}}, {lessons, plural, one{1 lesson} other{{lessons} lessons}}, {puzzles, plural, one{1 solved puzzle} other{{puzzles} solved puzzles}} and {games, plural, one{1 finished game} other{{games} finished games}}.'**
  String copyHolds(int lines, int lessons, int puzzles, int games);

  /// No description provided for @copyLastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last practice: {date}.'**
  String copyLastUsed(String date);

  /// No description provided for @restoreWarning.
  ///
  /// In en, this message translates to:
  /// **'It takes the place of everything on this device, including your settings.'**
  String get restoreWarning;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Bring it back'**
  String get replace;

  /// No description provided for @sourceAt.
  ///
  /// In en, this message translates to:
  /// **'The source of this version is at {address}'**
  String sourceAt(String address);

  /// Other moves the opponent can play along a line, with the learner's answers.
  ///
  /// In en, this message translates to:
  /// **'Other replies'**
  String get otherReplies;

  /// No description provided for @otherRepliesLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more reply to learn} other{{count} more replies to learn}}'**
  String otherRepliesLeft(int count);

  /// No description provided for @otherRepliesDone.
  ///
  /// In en, this message translates to:
  /// **'Every other reply learned'**
  String get otherRepliesDone;

  /// No description provided for @otherRepliesAbout.
  ///
  /// In en, this message translates to:
  /// **'What else your opponent can play along this line, and your best answer to it. Answers you have learned come back in reviews and quizzes.'**
  String get otherRepliesAbout;

  /// No description provided for @learnNextReply.
  ///
  /// In en, this message translates to:
  /// **'Learn the next one'**
  String get learnNextReply;

  /// The title of a short lesson about one move of the opponent, such as: What if 3... d6?
  ///
  /// In en, this message translates to:
  /// **'What if {move}?'**
  String replyTitle(String move);

  /// No description provided for @replyAfterMove.
  ///
  /// In en, this message translates to:
  /// **'After {move}'**
  String replyAfterMove(String move);

  /// No description provided for @replyAtStart.
  ///
  /// In en, this message translates to:
  /// **'On the first move'**
  String get replyAtStart;

  /// No description provided for @replyInThisLine.
  ///
  /// In en, this message translates to:
  /// **'This line answers {move}.'**
  String replyInThisLine(String move);

  /// No description provided for @replyShare.
  ///
  /// In en, this message translates to:
  /// **'{percent}% play this'**
  String replyShare(int percent);

  /// No description provided for @replyRare.
  ///
  /// In en, this message translates to:
  /// **'Rarely played'**
  String get replyRare;

  /// No description provided for @replyBest.
  ///
  /// In en, this message translates to:
  /// **'Engine\'s first choice'**
  String get replyBest;

  /// No description provided for @replyMistake.
  ///
  /// In en, this message translates to:
  /// **'Mistake'**
  String get replyMistake;

  /// No description provided for @replyBlunder.
  ///
  /// In en, this message translates to:
  /// **'Serious mistake'**
  String get replyBlunder;

  /// No description provided for @replyFalls.
  ///
  /// In en, this message translates to:
  /// **'Falls into a trap'**
  String get replyFalls;

  /// No description provided for @replyTraps.
  ///
  /// In en, this message translates to:
  /// **'Sets a trap'**
  String get replyTraps;

  /// No description provided for @replyTaught.
  ///
  /// In en, this message translates to:
  /// **'A line of its own: {line}'**
  String replyTaught(String line);

  /// No description provided for @replyIdeaShare.
  ///
  /// In en, this message translates to:
  /// **'{percent} out of 100 players choose this move.'**
  String replyIdeaShare(int percent);

  /// No description provided for @replyIdeaRare.
  ///
  /// In en, this message translates to:
  /// **'Few players choose this move.'**
  String get replyIdeaRare;

  /// No description provided for @replyIdeaBest.
  ///
  /// In en, this message translates to:
  /// **'It is the engine\'s first choice.'**
  String get replyIdeaBest;

  /// No description provided for @replyIdeaMistake.
  ///
  /// In en, this message translates to:
  /// **'It is a mistake, and you are about to see why.'**
  String get replyIdeaMistake;

  /// No description provided for @replyIdeaFalls.
  ///
  /// In en, this message translates to:
  /// **'It takes something that only looks free.'**
  String get replyIdeaFalls;

  /// No description provided for @replyIdeaTraps.
  ///
  /// In en, this message translates to:
  /// **'A natural answer goes wrong here, so take care.'**
  String get replyIdeaTraps;

  /// No description provided for @replyIdeaSound.
  ///
  /// In en, this message translates to:
  /// **'It is a sound move, so have an answer ready.'**
  String get replyIdeaSound;

  /// Warns of a wrong answer. The text says what the opponent gets.
  ///
  /// In en, this message translates to:
  /// **'Not {move}. {text}'**
  String replyNot(String move, String text);

  /// The evaluation is one of evalEqual, evalBetter, evalMate, evalWins and evalDraw.
  ///
  /// In en, this message translates to:
  /// **'At the end of this line: {evaluation}.'**
  String replyStands(String evaluation);

  /// No description provided for @replyMates.
  ///
  /// In en, this message translates to:
  /// **'It ends in checkmate.'**
  String get replyMates;

  /// No description provided for @factSame.
  ///
  /// In en, this message translates to:
  /// **'The same move as in the line you know.'**
  String get factSame;

  /// No description provided for @factTakesBack.
  ///
  /// In en, this message translates to:
  /// **'Takes back.'**
  String get factTakesBack;

  /// No description provided for @factTakes.
  ///
  /// In en, this message translates to:
  /// **'Takes the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} on {square}.'**
  String factTakes(String piece, String square);

  /// No description provided for @factCheck.
  ///
  /// In en, this message translates to:
  /// **'Gives check.'**
  String get factCheck;

  /// No description provided for @factCastles.
  ///
  /// In en, this message translates to:
  /// **'Brings the king to safety and a rook into play.'**
  String get factCastles;

  /// No description provided for @factPins.
  ///
  /// In en, this message translates to:
  /// **'Pins the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} on {square} to the {behind, select, queen{queen} other{king}}.'**
  String factPins(String piece, String square, String behind);

  /// No description provided for @factAttacks.
  ///
  /// In en, this message translates to:
  /// **'Attacks the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} on {square}.'**
  String factAttacks(String piece, String square);

  /// No description provided for @factProtects.
  ///
  /// In en, this message translates to:
  /// **'Protects the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} on {square}.'**
  String factProtects(String piece, String square);

  /// No description provided for @factSaves.
  ///
  /// In en, this message translates to:
  /// **'Takes the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} out of danger.'**
  String factSaves(String piece);

  /// No description provided for @factDevelops.
  ///
  /// In en, this message translates to:
  /// **'Brings the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} into play.'**
  String factDevelops(String piece);

  /// No description provided for @factLetsOut.
  ///
  /// In en, this message translates to:
  /// **'Makes room for the {piece, select, pawn{pawn} knight{knight} bishop{bishop} rook{rook} queen{queen} other{king}} on {square}.'**
  String factLetsOut(String piece, String square);

  /// No description provided for @factCentre.
  ///
  /// In en, this message translates to:
  /// **'Fights for {square} in the centre.'**
  String factCentre(String square);

  /// No description provided for @stepReplies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Learn 1 other reply} other{Learn {count} other replies}}'**
  String stepReplies(int count);

  /// No description provided for @stepRepliesDone.
  ///
  /// In en, this message translates to:
  /// **'Other replies learned'**
  String get stepRepliesDone;

  /// Shown after a game when the opponent played a move the learner has not learned an answer to.
  ///
  /// In en, this message translates to:
  /// **'{side, select, white{White} other{Black}} left your line with {move}. You can learn the answer.'**
  String replyMet(String side, String move);

  /// No description provided for @learnReply.
  ///
  /// In en, this message translates to:
  /// **'Learn the answer'**
  String get learnReply;

  /// No description provided for @unsoundNote.
  ///
  /// In en, this message translates to:
  /// **'An honest word: against the best answers this gambit loses. It wins games because those answers are hard to find.'**
  String get unsoundNote;

  /// No description provided for @unsoundTag.
  ///
  /// In en, this message translates to:
  /// **'The engine does not trust it'**
  String get unsoundTag;
}

class _StringsDelegate extends LocalizationsDelegate<Strings> {
  const _StringsDelegate();

  @override
  Future<Strings> load(Locale locale) {
    return SynchronousFuture<Strings>(lookupStrings(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'he',
    'hi',
    'it',
    'pt',
    'ru',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_StringsDelegate old) => false;
}

Strings lookupStrings(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return StringsAr();
    case 'de':
      return StringsDe();
    case 'en':
      return StringsEn();
    case 'es':
      return StringsEs();
    case 'fr':
      return StringsFr();
    case 'he':
      return StringsHe();
    case 'hi':
      return StringsHi();
    case 'it':
      return StringsIt();
    case 'pt':
      return StringsPt();
    case 'ru':
      return StringsRu();
    case 'tr':
      return StringsTr();
  }

  throw FlutterError(
    'Strings.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
