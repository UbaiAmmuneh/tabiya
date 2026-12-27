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

  /// No description provided for @movesToReview.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 move to review} other{{count} moves to review}}'**
  String movesToReview(int count);

  /// No description provided for @startWithOneLine.
  ///
  /// In en, this message translates to:
  /// **'Start with one line'**
  String get startWithOneLine;

  /// No description provided for @nothingToReview.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review right now'**
  String get nothingToReview;

  /// No description provided for @reviewExplained.
  ///
  /// In en, this message translates to:
  /// **'You will replay each line from the first move and find the ones that are due.'**
  String get reviewExplained;

  /// No description provided for @firstDayExplained.
  ///
  /// In en, this message translates to:
  /// **'Learn a few moves today. They come back for review just before you would forget them.'**
  String get firstDayExplained;

  /// No description provided for @nothingDueExplained.
  ///
  /// In en, this message translates to:
  /// **'Moves you have learned will show up here when it is time to see them again.'**
  String get nothingDueExplained;

  /// No description provided for @reviewNow.
  ///
  /// In en, this message translates to:
  /// **'Review now'**
  String get reviewNow;

  /// No description provided for @learnThisLine.
  ///
  /// In en, this message translates to:
  /// **'Learn this line'**
  String get learnThisLine;

  /// Under the suggested next line: which opening it belongs to and how long it is.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{course}, 1 move to play} other{{course}, {count} moves to play}}'**
  String courseAndMoves(String course, int count);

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
