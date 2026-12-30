// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class StringsHe extends Strings {
  StringsHe([String locale = 'he']) : super(locale);

  @override
  String get close => 'סגירה';

  @override
  String get tabToday => 'היום';

  @override
  String get tabOpenings => 'פתיחות';

  @override
  String get openingsUnreadable =>
      'לא ניתן לקרוא את הפתיחות. התקינו את האפליקציה מחדש כדי לתקן אותן.';

  @override
  String get whenYouPlayWhite => 'כשאתם משחקים בלבן';

  @override
  String get whenYouPlayBlack => 'כשאתם משחקים בשחור';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count קווים',
      two: 'שני קווים',
      one: 'קו אחד',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return '$learned מתוך $total קווים נלמדו';
  }

  @override
  String get learnFirstLine => 'ללמוד את הקו הראשון';

  @override
  String get learnNextLine => 'ללמוד את הקו הבא';

  @override
  String get tierStarter => 'קו למתחילים';

  @override
  String get tierClub => 'קו לשחקני מועדון';

  @override
  String get tierAdvanced => 'קו למתקדמים';

  @override
  String tierAndBranch(String tier, String move) {
    return '⁨$tier⁩, מתפצל אחרי ⁨$move⁩';
  }

  @override
  String get lineLearned => 'נלמד';

  @override
  String moveOf(int number, int total) {
    return 'מהלך $number מתוך $total';
  }

  @override
  String get chessBoard => 'לוח שחמט';

  @override
  String get theIdea => 'הרעיון';

  @override
  String get start => 'התחלה';

  @override
  String get whatNextInGame => 'מה לעשות בהמשך המשחק';

  @override
  String get threatsFirst => 'תמיד בדקו קודם מה תוקף המהלך של היריב. התוכנית יכולה לחכות.';

  @override
  String get allFromMemory => 'שיחקתם את כל המהלכים מהזיכרון.';

  @override
  String someFromMemory(int clean, int total) {
    return 'שיחקתם $clean מתוך $total מהלכים בלי עזרה. השאר יחזרו מוקדם יותר.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '⁨$move⁩ מהלך טוב, אבל לא בקו הזה';
  }

  @override
  String findThisLinesMove(String reason) {
    return '⁨$reason⁩ מצאו את המהלך של הקו הזה.';
  }

  @override
  String isAMistake(String move) {
    return '⁨$move⁩ הוא טעות כאן';
  }

  @override
  String theMoveIs(String move) {
    return 'המהלך הוא ⁨$move⁩';
  }

  @override
  String get notThatMove => 'לא המהלך הזה';

  @override
  String get tryAgain => 'חשבו מה המהלך האחרון שינה, ואז נסו שוב.';

  @override
  String playMove(String move) {
    return 'שחקו ⁨$move⁩';
  }

  @override
  String get watchOpeningMoves => 'צפו במהלכי הפתיחה';

  @override
  String rightMove(String move) {
    return 'נכון: ⁨$move⁩';
  }

  @override
  String get whereDoesPieceGo => 'לאן הולך הכלי המסומן?';

  @override
  String get yourMove => 'תורכם';

  @override
  String whitePlayed(String move) {
    return 'הלבן שיחק ⁨$move⁩.';
  }

  @override
  String blackPlayed(String move) {
    return 'השחור שיחק ⁨$move⁩.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'המהלך האחרון שלכם, ⁨$move⁩: ⁨$reason⁩';
  }

  @override
  String get playFromStart => 'שחקו את הקו מההתחלה.';

  @override
  String get showThePiece => 'להראות את הכלי';

  @override
  String get showTheMove => 'להראות את המהלך';

  @override
  String get practiseAgain => 'לתרגל שוב';

  @override
  String get finish => 'סיום';

  @override
  String get continueAction => 'המשך';

  @override
  String get settings => 'הגדרות';

  @override
  String get startWithOneLine => 'מתחילים עם קו אחד';

  @override
  String get firstDayExplained =>
      'למדו היום כמה מהלכים. הם יעלו לחזרה רגע לפני שתספיקו לשכוח אותם.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'בערך $minutes דקות היום',
      two: 'בערך שתי דקות היום',
      one: 'בערך דקה אחת היום',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'אפשר לעצור בכל שלב ולהמשיך אחר כך.';

  @override
  String get doneForToday => 'סיימתם להיום';

  @override
  String get doneExplained =>
      'המהלכים שלכם יחזרו כשיגיע הזמן לראות אותם שוב. תמיד אפשר ללמוד עוד תחת פתיחות.';

  @override
  String get startSession => 'התחלה';

  @override
  String get continueSession => 'המשך';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'חזרה על $count מהלכים',
      two: 'חזרה על שני מהלכים',
      one: 'חזרה על מהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'לא נשאר על מה לחזור';

  @override
  String get stepNewLine => 'ללמוד קו חדש';

  @override
  String get stepNewLineDone => 'נלמד קו חדש';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לענות על $count שאלות',
      two: 'לענות על שתי שאלות',
      one: 'לענות על שאלה אחת',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'החידון הסתיים';

  @override
  String courseAndLine(String course, String line) {
    return '⁨$course⁩: ⁨$line⁩';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ימי אימון',
      two: 'יומיים של אימון',
      one: 'יום אימון אחד',
      zero: 'התאמנו היום כדי להתחיל רצף',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'שני ימי מנוחה בשבוע לא שוברים אותו.';

  @override
  String get practise => 'תרגול';

  @override
  String get quickQuiz => 'חידון מהיר';

  @override
  String get quickQuizExplained => 'עשר שאלות מעורבות על הקווים שלכם';

  @override
  String get speedRun => 'ריצת מהירות';

  @override
  String get speedRunExplained => 'דקה אחת, נגמרת בטעות הראשונה';

  @override
  String speedRunBest(int count) {
    return 'דקה אחת, נגמרת בטעות הראשונה. השיא שלכם: $count';
  }

  @override
  String get weeklyExam => 'מבחן שבועי';

  @override
  String get weeklyExamExplained => 'עשרים שאלות על כל מה שאתם יודעים';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'שוב בעוד $days ימים',
      two: 'שוב בעוד יומיים',
      one: 'שוב מחר',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'הפתיחות שלי';

  @override
  String get chooseOpeningsExplained =>
      'הקווים החדשים מגיעים מהן. אחת בלבן, אחת נגד 1. e4 ואחת נגד 1. d4 מכסות כל משחק.';

  @override
  String get learning => 'בלמידה';

  @override
  String get addOpening => 'ללמוד את הפתיחה הזאת';

  @override
  String get removeOpening => 'להפסיק להציע את הפתיחה הזאת';

  @override
  String get searchOpenings => 'חיפוש בכל הפתיחות';

  @override
  String get searchHint => 'שם, קוד או מהלכים';

  @override
  String get clearSearch => 'ניקוי';

  @override
  String get noOpeningFound => 'אין פתיחה מתאימה. נסו חלק משם, קוד כמו C50, או מהלכים כמו e4 e5.';

  @override
  String openingCount(int count) {
    return 'כל $count הפתיחות בעלות השם';
  }

  @override
  String get back => 'מהלך אחד אחורה';

  @override
  String get forward => 'מהלך אחד קדימה';

  @override
  String get whatPeoplePlay => 'מה משחקים כאן';

  @override
  String get noStatistics => 'מעט מדי משחקים מגיעים לעמדה הזאת כדי לדעת.';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return 'ללמוד בקורס ⁨$course⁩';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'חזרה על $count מהלכים',
      two: 'חזרה על שני מהלכים',
      one: 'חזרה על מהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'בחנו אותי';

  @override
  String get fromMemory => 'לשחק מהזיכרון';

  @override
  String get learnAgain => 'ללמוד שוב';

  @override
  String get punishLine => 'להעניש טעות';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return '$_temp0 מאיים ב-⁨$move⁩. ⁨$text⁩';
  }

  @override
  String allows(String move, String reply) {
    return '⁨$move⁩ מאפשר את ⁨$reply⁩.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$move⁩ מאפשר את ⁨$reply⁩ ומט ב-$count מהלכים.',
      two: '⁨$move⁩ מאפשר את ⁨$reply⁩ ומט בשני מהלכים.',
      one: '⁨$move⁩ מאפשר את ⁨$reply⁩, וזה מט.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'גם זה מהלך טוב. מצאו את המהלך של הקו הזה.';

  @override
  String lookAgain(String move) {
    return 'בואו נסתכל שוב על ⁨$move⁩';
  }

  @override
  String questionOf(int number, int total) {
    return 'שאלה $number מתוך $total';
  }

  @override
  String get askFindMove => 'מה תשחקו?';

  @override
  String get askCompleteLine => 'שחקו את המשך הקו';

  @override
  String get askBlindfold => 'עקבו אחרי המהלכים בראש, ואז שחקו את שלכם';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return '$_temp0 עשה טעות. הענישו אותה';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return 'במה $_temp0 מאיים?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return 'שחקו את המהלך ש$_temp0 היה עושה עכשיו.';
  }

  @override
  String askWhy(String move) {
    return 'למה ⁨$move⁩?';
  }

  @override
  String get askName => 'איזו פתיחה זאת?';

  @override
  String get askPlan => 'מה התוכנית שלכם כאן?';

  @override
  String get askStructure => 'איזה קו מסתיים עם הרגלים האלה?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'הפרש שלכם חסר',
      'bishop': 'הרץ שלכם חסר',
      'rook': 'הצריח שלכם חסר',
      'other': 'המלכה שלכם חסרה',
    });
    return '$_temp0. איפה המקום הנכון?';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'משבצת ההתחלה: ⁨$square⁩. הקישו על המשבצת הנכונה בקו ⁨$line⁩.';
  }

  @override
  String askVerdict(String move) {
    return 'האם ⁨$move⁩ טוב כאן?';
  }

  @override
  String get askOrder => 'אתם רוצים לשחק את שני המהלכים. איזה מהם קודם?';

  @override
  String get goodMove => 'מהלך טוב';

  @override
  String get mistake => 'טעות';

  @override
  String get correct => 'נכון';

  @override
  String get incorrect => 'לא בדיוק';

  @override
  String theAnswerIs(String answer) {
    return 'התשובה היא ⁨$answer⁩.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'האיום הוא ⁨$move⁩. ⁨$text⁩';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '⁨$move⁩ מהלך טוב. ⁨$reason⁩';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '⁨$move⁩ הוא טעות כאן. ⁨$reason⁩';
  }

  @override
  String comesFirst(String move, String reason) {
    return '⁨$move⁩ קודם. ⁨$reason⁩';
  }

  @override
  String goesTo(String square, String reason) {
    return 'המשבצת היא ⁨$square⁩. ⁨$reason⁩';
  }

  @override
  String alsoGood(String move) {
    return 'גם ⁨$move⁩ טוב, אבל בקו שלכם משחקים משהו אחר.';
  }

  @override
  String get next => 'הבא';

  @override
  String get seeResult => 'לתוצאה';

  @override
  String quizResult(int correct, int total) {
    return '$correct מתוך $total נכונות';
  }

  @override
  String get allRight => 'כל התשובות נכונות.';

  @override
  String get worthAnotherLook => 'שווה מבט נוסף';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count טעויות',
      two: 'שתי טעויות',
      one: 'טעות אחת',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'לפי סוג השאלה';

  @override
  String scoreOf(int correct, int total) {
    return '$correct מתוך $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נמצאו $count מהלכים',
      two: 'נמצאו שני מהלכים',
      one: 'נמצא מהלך אחד',
      zero: 'הפעם לא נמצאו מהלכים',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'השיא שלכם עד עכשיו הוא $count.';
  }

  @override
  String get speedNewBest => 'זו הריצה הכי טובה שלכם עד עכשיו.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds שנ׳';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'מצאו את המהלך',
      'completeLine': 'השלימו את הקו',
      'why': 'למה המהלך הזה',
      'nameOpening': 'זהו את הפתיחה',
      'plan': 'מצאו את התוכנית',
      'punish': 'הענישו את הטעות',
      'threat': 'ראו את האיום',
      'structure': 'הכירו את הרגלים',
      'pieceHome': 'מקמו את הכלי',
      'goodOrBad': 'טוב או רע',
      'moveOrder': 'סדר המהלכים',
      'other': 'משחק עיוור',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'כמה טוב אתם רוצים לזכור';

  @override
  String get recallExplained => 'יעד גבוה יותר פירושו יותר חזרות ופחות מהלכים שנשכחים.';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'פחות חזרות';

  @override
  String get recallNormal => 'מומלץ';

  @override
  String get recallHigh => 'יותר חזרות';

  @override
  String get privacyPolicy => 'מדיניות פרטיות';

  @override
  String get helpAndContact => 'עזרה ויצירת קשר';

  @override
  String get opensInBrowser => 'נפתח בדפדפן';

  @override
  String pageNotOpened(String address) {
    return 'לא הצלחנו לפתוח את הדף. הכתובת שלו: ⁨$address⁩';
  }

  @override
  String get licences => 'רישיונות וקרדיטים';

  @override
  String get tabPlay => 'משחק';

  @override
  String levelNumber(int number) {
    return 'רמה $number';
  }

  @override
  String levelRating(int rating) {
    return 'בערך $rating נקודות.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'עושה טעויות של מתחילים, והרבה.',
      'casual': 'רואה איומים פשוטים ומפספס אחרים, כמו אנשים.',
      'club': 'משחק כמו שחקן מועדון, כולל הטעויות.',
      'held': 'מנוע מרוסן. מעניש את רוב הטעויות.',
      'other': 'המנוע בלי שום מגבלה, עם חשיבה קצרה בלבד.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'ניצחתם ברמה הזאת עם המאמן.';

  @override
  String get beaten => 'ניצחתם ברמה הזאת.';

  @override
  String get youPlay => 'אתם משחקים';

  @override
  String get playWhite => 'לבן';

  @override
  String get playBlack => 'שחור';

  @override
  String get playEither => 'לא משנה';

  @override
  String get helpTitle => 'עזרה';

  @override
  String get withCoach => 'עם המאמן';

  @override
  String get serious => 'משחק רציני';

  @override
  String get coachExplained =>
      'המאמן מזהיר אתכם לפני טעות חמורה, נותן רמזים ומאפשר להחזיר מהלכים. המשחק לא משפיע על הדירוג.';

  @override
  String get seriousUnrated =>
      'בלי עזרה ובלי החזרת מהלכים. המשחק לא משפיע על הדירוג, כי הוא לא מתחיל מהמהלך הראשון.';

  @override
  String get seriousExplained => 'בלי עזרה ובלי החזרת מהלכים. התוצאה משנה את הדירוג שלכם.';

  @override
  String get clockTitle => 'שעון';

  @override
  String get noClock => 'בלי שעון';

  @override
  String get otherClock => 'מותאם אישית';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דקות לכל צד',
      two: 'שתי דקות לכל צד',
      one: 'דקה לכל צד',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שניות נוספות אחרי כל מהלך',
      two: 'שתי שניות נוספות אחרי כל מהלך',
      one: 'שנייה נוספת אחרי כל מהלך',
      zero: 'בלי תוספת זמן אחרי מהלך',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'להשתמש בשעון הזה';

  @override
  String clockMinutes(int minutes) {
    return '$minutes דק׳';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes דק׳ + $seconds שנ׳';
  }

  @override
  String get openingTitle => 'פתיחה';

  @override
  String get anyOpening => 'כל פתיחה';

  @override
  String get rehearseExplained =>
      'המחשב משחק את הפתיחה כמו שאנשים משחקים אותה, ואז ממשיך לשחק בעצמו.';

  @override
  String get startPosition => 'עמדה משלכם';

  @override
  String get pastePosition => 'הדבקת עמדה';

  @override
  String get pasteExplained => 'הדביקו עמדה בפורמט FEN, שורה אחת שתוכנות שחמט משתמשות בה.';

  @override
  String get positionInvalid => 'אי אפשר להתחיל משחק מהעמדה הזאת.';

  @override
  String get usePosition => 'להשתמש בעמדה הזאת';

  @override
  String get cancel => 'ביטול';

  @override
  String get startGame => 'להתחיל את המשחק';

  @override
  String get carryOn => 'להמשיך';

  @override
  String moveNumber(int move) {
    return 'מהלך $move';
  }

  @override
  String get twoPlayers => 'שני שחקנים';

  @override
  String get twoPlayersExplained => 'משחקים בתורות על המכשיר הזה.';

  @override
  String get yourGames => 'המשחקים שלכם';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count משחקים הסתיימו.',
      two: 'שני משחקים הסתיימו.',
      one: 'משחק אחד הסתיים.',
      zero: 'עוד אין משחקים שהסתיימו.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'הטעויות שלכם';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count עמדות מהמשחקים שלכם לפתרון.',
      two: 'שתי עמדות מהמשחקים שלכם לפתרון.',
      one: 'עמדה אחת מהמשחקים שלכם לפתרון.',
      zero: 'אין כרגע מה לפתור.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'הדירוג שלכם: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הדירוג יתייצב אחרי עוד $count משחקים רציניים.',
      two: 'הדירוג יתייצב אחרי עוד שני משחקים רציניים.',
      one: 'הדירוג יתייצב אחרי עוד משחק רציני אחד.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'רמה $number חושבת';
  }

  @override
  String coachLooking(String move) {
    return 'המאמן בודק את ⁨$move⁩';
  }

  @override
  String get inCheck => 'אתם בשח.';

  @override
  String get makeFirstMove => 'שחקו את המהלך הראשון.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return 'תור $_temp0';
  }

  @override
  String get earlierPosition => 'עמדה קודמת';

  @override
  String get earlierPositionExplained => 'התקדמו אל המהלך האחרון כדי להמשיך לשחק.';

  @override
  String somethingBetter(String move) {
    return 'יש משהו טוב יותר מאשר ⁨$move⁩';
  }

  @override
  String get wouldBeDraw => 'זה יסיים את המשחק בתיקו.';

  @override
  String get lookAgainExplained => 'החזירו את המהלך וחפשו מהלך חזק יותר, או המשיכו לשחק.';

  @override
  String strongAnswer(String reply) {
    return 'התשובה החזקה היא ⁨$reply⁩.';
  }

  @override
  String get takeItBack => 'להחזיר את המהלך';

  @override
  String get playAnyway => 'לשחק בכל זאת';

  @override
  String ownLinePlays(String move) {
    return 'בקו שלכם משחקים כאן ⁨$move⁩';
  }

  @override
  String coursePlays(String course, String move) {
    return 'לפי ⁨$course⁩, כאן משחקים ⁨$move⁩';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': '⁨$move⁩ של הלבן',
      'other': '⁨$move⁩ של השחור',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'משחק חדש';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '⁨$move⁩ כופה מט ב-$count מהלכים.',
      two: '⁨$move⁩ כופה מט בשני מהלכים.',
      one: '⁨$move⁩ הוא מט.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return '⁨$move⁩ מכה בחינם את $_temp0 ב-⁨$square⁩.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return '⁨$move⁩ מרוויח את $_temp0 ב-⁨$square⁩.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'רגלי',
      'knight': 'פרש',
      'bishop': 'רץ',
      'rook': 'צריח',
      'queen': 'מלכה',
      'other': 'מלך',
    });
    String _temp1 = intl.Intl.selectLogic(lost, {
      'pawn': 'הרגלי שאבד',
      'knight': 'הפרש שאבד',
      'bishop': 'הרץ שאבד',
      'rook': 'הצריח שאבד',
      'queen': 'המלכה שאבדה',
      'other': 'המלך שאבד',
    });
    return '⁨$move⁩ מכה בחזרה $_temp0 תמורת $_temp1.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'רגלי',
      'knight': 'פרש',
      'bishop': 'רץ',
      'rook': 'צריח',
      'queen': 'מלכה',
      'other': 'מלך',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'רגלי',
      'knight': 'פרש',
      'bishop': 'רץ',
      'rook': 'צריח',
      'queen': 'מלכה',
      'other': 'מלך',
    });
    return '⁨$move⁩ מרוויח $_temp0 תמורת $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return '⁨$move⁩ תוקף בבת אחת את $_temp0 ואת $_temp1, ומרוויח את $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'שני פרשים',
      'bishop': 'שני רצים',
      'rook': 'שני צריחים',
      'other': 'שתי מלכות',
    });
    return '⁨$move⁩ תוקף בבת אחת $_temp0, ומרוויח כלי.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return '⁨$move⁩ מרתק את $_temp0 אל $_temp1, ומרוויח את הכלי המרותק.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return '⁨$move⁩ תוקף את $_temp0. אחרי התזוזה אפשר להכות את $_temp1 שמאחור.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'הסתכלו על אגף המלכה.',
      'kingside': 'הסתכלו על אגף המלך.',
      'other': 'הסתכלו על המרכז.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'הזיזו את הכלי המסומן.';

  @override
  String get hintMove => 'שחקו את המהלך המסומן.';

  @override
  String get hint => 'רמז';

  @override
  String get takeBack => 'החזרת מהלך';

  @override
  String get gameMenu => 'עוד';

  @override
  String get resign => 'כניעה';

  @override
  String get resignQuestion => 'להיכנע במשחק הזה?';

  @override
  String get offerDraw => 'להציע תיקו';

  @override
  String get agreeDraw => 'להסכים לתיקו';

  @override
  String drawDeclined(int number) {
    return 'רמה $number לא רוצה תיקו וממשיכה לשחק.';
  }

  @override
  String get turnBoard => 'סיבוב הלוח';

  @override
  String get turnEveryMove => 'לסובב את הלוח אחרי כל מהלך';

  @override
  String get engineFailed => 'המחשב לא ענה';

  @override
  String get engineFailedExplained => 'המשחק שלכם שמור. נסו שוב, או סגרו אותו והמשיכו אחר כך.';

  @override
  String get askAgain => 'לנסות שוב';

  @override
  String get youWon => 'ניצחתם';

  @override
  String get youLost => 'הפסדתם';

  @override
  String get draw => 'תיקו';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return '$_temp0 ניצח';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'מט.',
      'stalemate': 'פט: אין מהלך חוקי, והמלך לא בשח.',
      'insufficientMaterial': 'לאף צד לא נשארו מספיק כלים כדי לתת מט.',
      'repetition': 'אותה עמדה הופיעה בפעם השלישית.',
      'fiftyMoves': 'עברו חמישים מהלכים בלי הכאה ובלי מהלך רגלי.',
      'timeout': 'הזמן נגמר.',
      'resignation': 'הצד השני נכנע.',
      'other': 'שני הצדדים הסכימו.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'נכנעתם.';

  @override
  String get timeoutDraw => 'הזמן נגמר, אבל הצד השני לא היה יכול לתת מט בשום מצב.';

  @override
  String ratingChanged(int before, int after) {
    return 'הדירוג שלכם השתנה מ-$before ל-$after.';
  }

  @override
  String get reviewGame => 'לנתח את המשחק';

  @override
  String get playAgain => 'לשחק שוב';

  @override
  String get gameReview => 'ניתוח המשחק';

  @override
  String get reviewing => 'בודקים את המשחק';

  @override
  String get reviewWaitsForPhone => 'המכשיר חם מדי. הניתוח ימשיך מעצמו כשהוא יתקרר.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'המכשיר חם מאוד, לכן הניתוח לוקח זמן.',
      'warm': 'המכשיר חמים, לכן הניתוח לוקח זמן.',
      'saving': 'המכשיר חוסך בסוללה, לכן הניתוח לוקח זמן.',
      'busy': 'המכשיר עסוק, לכן הניתוח לוקח זמן.',
      'other': 'הסוללה חלשה, לכן הניתוח לוקח זמן.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return '$done מתוך $total עמדות';
  }

  @override
  String get reviewStopped => 'הניתוח נעצר';

  @override
  String get reviewStoppedExplained => 'מה שנמצא עד עכשיו נשמר.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return '$_temp0: דיוק של $percent%';
  }

  @override
  String get chancesGraph => 'סיכויי הניצחון של הלבן לאורך המשחק';

  @override
  String get keyMoments => 'רגעי מפתח';

  @override
  String get noKeyMoments => 'במשחק הזה לא היו טעויות גדולות בצד שלכם.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'מהלך פתיחה מוכר',
      'best': 'המהלך הטוב ביותר',
      'good': 'מהלך טוב',
      'inaccuracy': 'אי-דיוק',
      'mistake': 'טעות',
      'other': 'טעות חמורה',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'עדיף היה ⁨$move⁩.';
  }

  @override
  String get startOfGame => 'תחילת המשחק';

  @override
  String leftOwnLine(String move, String expected) {
    return 'יצאתם מהקו שלכם עם ⁨$move⁩. בקו משחקים ⁨$expected⁩.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return 'עם ⁨$move⁩ יצאתם מתוך ⁨$course⁩. בקו משחקים ⁨$expected⁩.';
  }

  @override
  String get practiseLine => 'לתרגל את הקו הזה';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count טעויות מהמשחק הזה הפכו לתרגילים.',
      two: 'שתי טעויות מהמשחק הזה הפכו לתרגילים.',
      one: 'טעות אחת מהמשחק הזה הפכה לתרגיל.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'לפתור אותן';

  @override
  String findBetter(String move) {
    return 'כאן שיחקתם ⁨$move⁩. מצאו משהו טוב יותר.';
  }

  @override
  String get showAnswer => 'להראות את התשובה';

  @override
  String goodToo(String move, String best) {
    return 'גם ⁨$move⁩ טוב. הטוב ביותר היה ⁨$best⁩.';
  }

  @override
  String notBetter(String move) {
    return '⁨$move⁩ אינו התשובה';
  }

  @override
  String get mistakesDone => 'לא נשאר מה לפתור';

  @override
  String get mistakesDoneExplained =>
      'עמדות שפתרתם חוזרות לפני שתשכחו אותן. חדשות מגיעות מניתוח המשחקים שלכם.';

  @override
  String get searchGames => 'חיפוש במשחקים שלכם';

  @override
  String get searchGamesHint => 'פתיחה, רמה או תוצאה';

  @override
  String get noGameFound => 'אין משחק מתאים.';

  @override
  String get noGamesYet => 'משחקים שהסתיימו מופיעים כאן, מוכנים לניתוח.';

  @override
  String wonAgainst(int number) {
    return 'ניצחון על רמה $number';
  }

  @override
  String lostAgainst(int number) {
    return 'הפסד לרמה $number';
  }

  @override
  String drewAgainst(int number) {
    return 'תיקו נגד רמה $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'שני שחקנים, הלבן ניצח',
      'black': 'שני שחקנים, השחור ניצח',
      'other': 'שני שחקנים, תיקו',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מהלכים',
      two: 'שני מהלכים',
      one: 'מהלך אחד',
    );
    return '$_temp0, ⁨$date⁩';
  }

  @override
  String get playItOut => 'לשחק את זה נגד המחשב';

  @override
  String get playFromHere => 'לשחק מכאן';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'ללבן', 'other': 'לשחור'});
    return '$_temp0 נשארו ⁨$time⁩';
  }

  @override
  String get tabLearn => 'לימוד';

  @override
  String get learnUnreadable =>
      'לא ניתן לקרוא את השיעורים. התקינו את האפליקציה מחדש כדי לתקן אותם.';

  @override
  String get goOnWith => 'להמשיך עם';

  @override
  String get startHere => 'מתחילים כאן';

  @override
  String get allLessonsDone => 'סיימתם את כל השיעורים.';

  @override
  String get allLessonsDoneExplained => 'חזרו על כל שיעור שתרצו, או המשיכו עם חידות.';

  @override
  String get startLesson => 'להתחיל את השיעור';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count שיעורים',
      two: 'שני שיעורים',
      one: 'שיעור אחד',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return '$done מתוך $total שיעורים הושלמו';
  }

  @override
  String get lessonNotStarted => 'עוד לא הושלם';

  @override
  String get lessonDoneClean => 'הושלם בלי טעויות';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'הושלם עם $count טעויות',
      two: 'הושלם עם שתי טעויות',
      one: 'הושלם עם טעות אחת',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'השיעור הסתיים';

  @override
  String get lessonFinishedClean => 'אפילו לא טעות אחת.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count טעויות בדרך. ככה זה נקלט.',
      two: 'שתי טעויות בדרך. ככה זה נקלט.',
      one: 'טעות אחת בדרך. ככה זה נקלט.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'השיעור הבא: ⁨$title⁩';
  }

  @override
  String get nextLesson => 'השיעור הבא';

  @override
  String stepOf(int step, int steps) {
    return 'שלב $step מתוך $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return 'נמצאו $found מתוך $wanted';
  }

  @override
  String get notThatSquare => 'לא המשבצת הזאת';

  @override
  String get lookAgainAtBoard => 'הסתכלו שוב על הלוח.';

  @override
  String get showOneSquare => 'להראות אחת';

  @override
  String notWhatIsAsked(String move) {
    return '⁨$move⁩ הוא מהלך חוקי, אבל לא מה שהשיעור מבקש.';
  }

  @override
  String notTheBestMove(String move) {
    return '⁨$move⁩ אינו המהלך. חפשו משהו חזק יותר.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return 'גם ⁨$move⁩ טוב. השיעור התכוון ל-⁨$expected⁩.';
  }

  @override
  String get notThatAnswer => 'לא זאת';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו $count כוכבים',
      two: 'נשארו שני כוכבים',
      one: 'נשאר כוכב אחד',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves מהלכים, המינימום האפשרי.',
      two: 'שני מהלכים, המינימום האפשרי.',
      one: 'מהלך אחד, המינימום האפשרי.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'מספר המהלכים שלכם: $moves. אפשר לעשות את זה ב-$fewest.';
  }

  @override
  String get tryForFewer => 'לנסות בפחות מהלכים';

  @override
  String get winThis => 'נצחו. המחשב מתגונן כמיטב יכולתו.';

  @override
  String get holdThis => 'שמרו על התיקו. המחשב מנסה לנצח.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מהלכים עד כה',
      two: 'שני מהלכים עד כה',
      one: 'מהלך אחד עד כה',
      zero: 'תורכם',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'המחשב חושב';

  @override
  String winSlips(String move) {
    return '⁨$move⁩ מפספס את הניצחון';
  }

  @override
  String drawSlips(String move) {
    return '⁨$move⁩ מפסיד';
  }

  @override
  String slipAnswer(String reply) {
    return '⁨$reply⁩ היא התשובה. המהלך שלכם מוחזר, אז נסו מהלך אחר.';
  }

  @override
  String get slipStalemate => 'זה פט, רק תיקו. המהלך שלכם מוחזר, אז נסו מהלך אחר.';

  @override
  String get slipDraw => 'אחרי זה אף אחד כבר לא יכול לנצח. המהלך שלכם מוחזר, אז נסו מהלך אחר.';

  @override
  String get engineSilent => 'המחשב לא עונה';

  @override
  String get engineSilentExplained => 'אפשר להמשיך בשיעור ולשחק את הסיום הזה אחר כך.';

  @override
  String puzzleOf(int number, int total) {
    return 'חידה $number מתוך $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return 'תור $_temp0. מצאו את המהלך הטוב ביותר.';
  }

  @override
  String get puzzleKeepGoing => 'נכון. מה בא עכשיו?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean מתוך $total בניסיון הראשון',
      two: '2 מתוך $total בניסיון הראשון',
      one: '1 מתוך $total בניסיון הראשון',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'לא ניתן לקרוא את החידות';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'פרש',
      'bishop': 'רץ',
      'rook': 'צריח',
      'other': 'מלכה',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'חידות';

  @override
  String get puzzlesExplained =>
      'עמדות ממשחקים אמיתיים, שבהן צד אחד יכול להרוויח משהו או להציל את המשחק.';

  @override
  String yourPuzzleRating(int rating) {
    return 'דירוג החידות שלכם: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'דירוג החידות שלכם: $rating. הוא עוד מתייצב.';
  }

  @override
  String get puzzlesMixed => 'חידות מעורבות';

  @override
  String get puzzlesMixedExplained => 'מכל הסוגים, ברמת הקושי שמתאימה לכם';

  @override
  String get puzzlesAgain => 'אלה שפספסתם';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חידות מחכות לחזרה',
      two: 'שתי חידות מחכות לחזרה',
      one: 'חידה אחת מחכה לחזרה',
      zero: 'אין כרגע חידות לחזרה',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'ריצה של שלוש דקות';

  @override
  String get puzzleStormExplained => 'כמה שיותר. הן נעשות קשות יותר.';

  @override
  String get puzzleStreak => 'עד הטעות הראשונה';

  @override
  String get puzzleStreakExplained => 'בלי שעון, אבל טעות אחת מסיימת את הריצה.';

  @override
  String get puzzlesByTheme => 'לפי נושא';

  @override
  String get puzzlesByThemeExplained => 'מזלגות, ריתוקים, מטים וסיומים';

  @override
  String get puzzlesByOpening => 'לפי פתיחה';

  @override
  String get puzzlesByOpeningExplained => 'ממשחקים שהתחילו בה';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count חידות',
      two: 'שתי חידות',
      one: 'חידה אחת',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'אין כרגע על מה לחזור';

  @override
  String get noPuzzlesDueExplained => 'חידה שפספסתם חוזרת למחרת, ואחר כך במרווחים הולכים וגדלים.';

  @override
  String get nextPuzzle => 'החידה הבאה';

  @override
  String get newRun => 'ריצה חדשה';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return '$solved מתוך $total נפתרו';
  }

  @override
  String timeLeft(String time) {
    return 'נשארו ⁨$time⁩';
  }

  @override
  String get puzzleSolvedLate => 'נפתרה, אבל לא בניסיון הראשון';

  @override
  String puzzleRated(int rating) {
    return 'דירוג החידה הזאת: $rating.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'דירוג החידות שלכם עכשיו $rating, עלייה של $change.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'דירוג החידות שלכם עכשיו $rating, ירידה של $change.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'דירוג החידות שלכם נשאר $rating.';
  }

  @override
  String get puzzleComesBack => 'החידה תחזור מחר.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count החידות שפספסתם יחזרו מחר.',
      two: 'השתיים שפספסתם יחזרו מחר.',
      one: 'זו שפספסתם תחזור מחר.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'כבר פספסתם את זו בעבר.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count נפתרו',
      two: 'שתיים נפתרו',
      one: 'אחת נפתרה',
      zero: 'כל חידה שנפתרה נספרת.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ברצף',
      two: 'שתיים ברצף',
      one: 'אחת ברצף',
      zero: 'טעות אחת מסיימת את הריצה.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נפתרו $count חידות',
      two: 'נפתרו שתי חידות',
      one: 'נפתרה חידה אחת',
      zero: 'הפעם לא נפתרו חידות',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'זו הריצה הטובה ביותר שלכם עד עכשיו.';

  @override
  String runBest(int best) {
    return 'השיא שלכם הוא $best.';
  }

  @override
  String get puzzlesDone => 'זו הייתה האחרונה';

  @override
  String get endings => 'סיומים';

  @override
  String get endingsExplained => 'שחקו אותם עד הסוף נגד המחשב, שמתגונן כמיטב יכולתו.';

  @override
  String endingsDone(int done, int total) {
    return '$done מתוך $total הושלמו';
  }

  @override
  String get endingWin => 'לנצח';

  @override
  String get endingDraw => 'לשמור על התיקו';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'ניצחון ב-$moves מהלכים',
      two: 'ניצחון בשני מהלכים',
      one: 'ניצחון במהלך אחד',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'התיקו נשמר';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'טקטיקה',
      'mates': 'מטים',
      'attack': 'התקפות',
      'pawns': 'רגלים',
      'other': 'סיומים',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'קחו את מה שחינם',
      'fork': 'מזלג',
      'pin': 'ריתוק',
      'skewer': 'שיפוד',
      'discoveredAttack': 'התקפה מגולה',
      'discoveredCheck': 'שח מגולה',
      'doubleCheck': 'שח כפול',
      'capturingDefender': 'הכאת המגן',
      'deflection': 'הסטת מגן',
      'attraction': 'משיכת כלי למשבצת רעה',
      'interference': 'ניתוק קו הגנה',
      'clearance': 'פינוי הדרך',
      'xRayAttack': 'התקפה דרך כלי',
      'intermezzo': 'מהלך ביניים',
      'trappedPiece': 'לכידת כלי',
      'sacrifice': 'הקרבה',
      'quietMove': 'מהלך שקט',
      'defensiveMove': 'מצאו את ההגנה',
      'mateIn1': 'מט במהלך אחד',
      'mateIn2': 'מט בשני מהלכים',
      'mateIn3': 'מט בשלושה מהלכים',
      'mateIn4': 'מט בארבעה מהלכים',
      'backRankMate': 'מט בשורה האחרונה',
      'smotheredMate': 'מט חנק',
      'operaMate': 'מט האופרה',
      'anastasiaMate': 'המט של אנסטסיה',
      'arabianMate': 'מט ערבי',
      'bodenMate': 'המט של בודן',
      'hookMate': 'מט הקרס',
      'epauletteMate': 'מט הכותפות',
      'dovetailMate': 'מט זנב היונה',
      'swallowstailMate': 'מט זנב הסנונית',
      'pillsburysMate': 'המט של פילסברי',
      'morphysMate': 'המט של מורפי',
      'doubleBishopMate': 'מט שני הרצים',
      'blindSwineMate': 'שני צריחים בשורה השביעית',
      'kingsideAttack': 'התקפה באגף המלך',
      'queensideAttack': 'התקפה באגף המלכה',
      'exposedKing': 'מלך חשוף',
      'attackingF2F7': 'התקפה על f2 או f7',
      'advancedPawn': 'רגלי מתקדם מאוד',
      'promotion': 'הכתרה',
      'underPromotion': 'הכתרה לכלי אחר',
      'enPassant': 'אן פסאן',
      'pawnEndgame': 'סיומי רגלים',
      'rookEndgame': 'סיומי צריחים',
      'queenEndgame': 'סיומי מלכות',
      'queenRookEndgame': 'סיומי מלכות וצריחים',
      'bishopEndgame': 'סיומי רצים',
      'knightEndgame': 'סיומי פרשים',
      'other': 'לא נשאר מהלך טוב',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'התשובה הייתה ⁨$move⁩. החידה תחזור מחר.';
  }

  @override
  String get puzzleStormMiss => 'זה עולה עשר שניות.';

  @override
  String puzzleThemesWere(String themes) {
    return 'נושאים: ⁨$themes⁩.';
  }

  @override
  String get skip => 'דילוג';

  @override
  String get welcomeExplained =>
      'פתיחות, שיעורים, חידות ומשחקים נגד המחשב. הכול נמצא במכשיר שלכם ועובד בלי חיבור לרשת.';

  @override
  String get cannotRead => 'לא ניתן היה לקרוא משהו';

  @override
  String get cannotReadExplained =>
      'ההתקדמות שלכם או השיעורים לא נפתחו. שום דבר לא נמחק. נסו שוב, ואם זה לא עוזר, סגרו את האפליקציה ופתחו אותה מחדש.';

  @override
  String playItAgain(String move) {
    return 'המהלך ⁨$move⁩ לא נבדק ולא נספר. שחקו אותו שוב, או נסו מהלך אחר.';
  }

  @override
  String get howMuchChess => 'כמה שחמט אתם יודעים?';

  @override
  String get experienceNone => 'השחמט חדש לי';

  @override
  String get experienceNoneAbout => 'מתחילים באופן התנועה של הכלים.';

  @override
  String get experienceRules => 'הכללים מוכרים לי';

  @override
  String get experienceRulesAbout => 'יוצא לי לשחק מדי פעם.';

  @override
  String get experienceClub => 'יוצא לי לשחק הרבה';

  @override
  String get experienceClubAbout => 'יש לי היכרות עם כמה פתיחות וטקטיקות נפוצות.';

  @override
  String get experienceAdvanced => 'יוצא לי לשחק בתחרויות';

  @override
  String get experienceAdvancedAbout => 'חשוב לי להעמיק.';

  @override
  String get whatDoYouWant => 'מה הכי חשוב לכם?';

  @override
  String get goalAll => 'קצת מהכול';

  @override
  String get goalAllAbout => 'פתיחות, שיעורים וחידות לסירוגין.';

  @override
  String get goalOpenings => 'ללמוד פתיחות';

  @override
  String get goalOpeningsAbout => 'קו חדש ברוב הימים.';

  @override
  String get goalSkills => 'לשחק טוב יותר';

  @override
  String get goalSkillsAbout => 'טקטיקה, תוכניות וסיומים לפני פתיחות.';

  @override
  String get howLongEachDay => 'כמה זמן ביום אתם רוצים להתאמן?';

  @override
  String get howLongEachDayAbout => 'קצת בכל יום עדיף על הרבה פעם בשבוע. אפשר לשנות את זה בכל זמן.';

  @override
  String minutesADay(int minutes) {
    return '$minutes דקות';
  }

  @override
  String get threeOpenings => 'שלוש פתיחות לכל משחק';

  @override
  String get threeOpeningsAbout => 'אלה מתאימות לכם להתחלה. אפשר להחליף כל אחת, עכשיו או בהמשך.';

  @override
  String get asWhite => 'בלבן';

  @override
  String get againstE4 => 'בשחור נגד 1. e4';

  @override
  String get againstD4 => 'בשחור נגד 1. d4';

  @override
  String get learnThese => 'ללמוד את אלה';

  @override
  String get findYourLevel => 'מציאת הרמה שלכם';

  @override
  String get findYourLevelAbout =>
      'שתים עשרה חידות שנעשות קשות או קלות יותר עם כל תשובה. הן קובעות מאילו שיעורים, חידות ויריבים תתחילו. זה לוקח כחמש דקות.';

  @override
  String get findYourLevelShort => 'שתים עשרה חידות, כחמש דקות';

  @override
  String solveTwelve(int count) {
    return 'לפתור $count חידות';
  }

  @override
  String get withoutTheTest => 'להתחיל בלי המבחן';

  @override
  String get iDoNotKnow => 'אין לי מושג';

  @override
  String get testGoesOn => 'עוברים לבאה.';

  @override
  String levelFound(int rating) {
    return 'דירוג החידות שלכם הוא בערך $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'השיעורים והחידות שלכם מתחילים שם. נגד המחשב, רמה $level אמורה להתאים לכם.';
  }

  @override
  String get startWithOneLesson => 'מתחילים עם שיעור אחד';

  @override
  String get firstLessonExplained => 'זה לוקח כמה דקות, ואתם מזיזים את הכלים בעצמכם.';

  @override
  String get stepLesson => 'ללמוד שיעור';

  @override
  String get stepLessonDone => 'השיעור הסתיים';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'לפתור $count חידות',
      two: 'לפתור שתי חידות',
      one: 'לפתור חידה אחת',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'החידות נפתרו';

  @override
  String get tabAnalyse => 'ניתוח';

  @override
  String get newAnalysis => 'להתחיל מהמהלך הראשון';

  @override
  String get setUpPosition => 'בניית עמדה';

  @override
  String get setUpPositionAbout => 'מציבים את הכלים איפה שרוצים';

  @override
  String get pasteGame => 'הדבקת משחק או עמדה';

  @override
  String get pasteGameAbout => 'PGN ו-FEN, מכל אפליקציית שחמט';

  @override
  String get yourAnalyses => 'הניתוחים שלכם';

  @override
  String get noAnalyses => 'בדקו כל עמדה עם המנוע והסטטיסטיקה. מה שתנסו יישמר כאן.';

  @override
  String get anAnalysis => 'ניתוח';

  @override
  String get panelMoves => 'מהלכים';

  @override
  String get panelEngine => 'מנוע';

  @override
  String get panelOpenings => 'פתיחות';

  @override
  String get noMovesYet => 'שחקו מהלכים על הלוח. אם תחזרו אחורה ותשחקו מהלך אחר, ייווצר ענף.';

  @override
  String editMove(String move) {
    return 'הערה על ⁨$move⁩';
  }

  @override
  String get comment => 'הערה';

  @override
  String get moveSign => 'סימן';

  @override
  String get noSign => 'ללא';

  @override
  String get save => 'שמירה';

  @override
  String get makeMainLine => 'להפוך לקו הראשי';

  @override
  String get deleteFromHere => 'למחוק מכאן והלאה';

  @override
  String get moreActions => 'עוד';

  @override
  String get renameAnalysis => 'שינוי שם';

  @override
  String get nameOfAnalysis => 'שם';

  @override
  String get copyPosition => 'להעתיק את העמדה';

  @override
  String get copyMoves => 'להעתיק את המהלכים';

  @override
  String get copied => 'הועתק';

  @override
  String get deleteAnalysis => 'למחוק את הניתוח הזה';

  @override
  String get deleteAnalysisQuestion => 'למחוק את הניתוח הזה על כל המהלכים שבו?';

  @override
  String get analysisUnreadable => 'כבר אי אפשר לקרוא את הניתוח הזה. למחוק אותו?';

  @override
  String get delete => 'מחיקה';

  @override
  String engineThinks(int depth) {
    return 'חושב, עומק $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'עומק $depth';
  }

  @override
  String get engineStarts => 'מתחיל לפעול';

  @override
  String get engineOff => 'כבוי';

  @override
  String get engineStuck => 'אין תגובה.';

  @override
  String get goDeeper => 'לבדוק לעומק';

  @override
  String get linesShown => 'קווים';

  @override
  String get showThreat => 'להראות במה הצד השני מאיים';

  @override
  String get evalEqual => 'שוויון בערך';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'עומד קצת יותר טוב',
      'clearly': 'עומד בבירור טוב יותר',
      'other': 'בעמדה מנצחת',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ב-$count מהלכים',
      two: 'בשני מהלכים',
      one: 'במהלך אחד',
    );
    return '$_temp0 נותן מט $_temp1';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return '$_temp0 מנצח';
  }

  @override
  String get evalDraw => 'תיקו';

  @override
  String get evalExact => 'עם כל כך מעט כלים התוצאה ודאית.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return 'מט. $_temp0 ניצח.';
  }

  @override
  String get gameOverDraw => 'המשחק נגמר בתיקו.';

  @override
  String get allPlayers => 'כל השחקנים';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'שחקנים מתחת ל-1200',
      'from1200': 'שחקנים בדירוג 1200 עד 1599',
      'from1600': 'שחקנים בדירוג 1600 עד 1999',
      'other': 'שחקנים מ-2000 ומעלה',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'המשחקים של מי';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString משחקים',
      two: 'שני משחקים',
      one: 'משחק אחד',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'הלבן ניצח ב-$white%, תיקו ב-$draws%, השחור ניצח ב-$black%';
  }

  @override
  String get gamesRunOut => 'מעט מדי משחקים מגיעים לעמדה הזאת. המנוע מציע:';

  @override
  String get inYourOwnLines => 'בקווים שלכם';

  @override
  String inYourOpening(String course) {
    return 'בקורס שלכם: ⁨$course⁩';
  }

  @override
  String get noGamesForSetup => 'אין סטטיסטיקה לעמדות שאתם בונים. המנוע מציע:';

  @override
  String get analyseThis => 'ניתוח';

  @override
  String get whoMoves => 'תור מי';

  @override
  String get mayCastle => 'זכות הצרחה';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'לבן', 'other': 'שחור'});
    return '$_temp0, אגף המלך';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'לבן', 'other': 'שחור'});
    return '$_temp0, אגף המלכה';
  }

  @override
  String get firstPosition => 'עמדת הפתיחה';

  @override
  String get clearBoard => 'לוח ריק';

  @override
  String get eraser => 'להסיר כלים';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'רגלי',
      'knight': 'פרש',
      'bishop': 'רץ',
      'rook': 'צריח',
      'queen': 'מלכה',
      'other': 'מלך',
    });
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return '$_temp0 של $_temp1';
  }

  @override
  String get analysePosition => 'לנתח את העמדה הזאת';

  @override
  String get setupNeedsKings => 'לכל צד צריך להיות מלך אחד.';

  @override
  String get setupPawns => 'רגלים לא יכולים לעמוד בשורה הראשונה או האחרונה.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return '$_temp0 בשח, ולכן התור חייב להיות של $_temp1.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'לבן', 'other': 'שחור'});
    return 'ל$_temp0 יש יותר משמונה רגלים.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'לבן', 'other': 'שחור'});
    return 'ל$_temp0 יש יותר כלים ממה שאפשרי במשחק. כל מלכה, צריח, רץ או פרש נוספים היו פעם רגלי, אז הסירו רגלי תמורתם.';
  }

  @override
  String get setupOver => 'בעמדה הזאת המשחק כבר נגמר.';

  @override
  String get setupImpossible => 'העמדה הזאת לא יכולה להיווצר במשחק.';

  @override
  String get pasteFromClipboard => 'הדבקה';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'לפתוח';

  @override
  String get readingText => 'קריאה מתבצעת';

  @override
  String get cannotReadGame => 'לא נמצאו בטקסט משחק או עמדה שאפשר לקרוא.';

  @override
  String get partlyRead => 'חלק מהמהלכים לא התאימו והושמטו.';

  @override
  String severalGames(int count) {
    return '$count משחקים. בחרו אחד.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '⁨$white⁩ נגד ⁨$black⁩';
  }

  @override
  String gameNumber(int number) {
    return 'משחק $number';
  }

  @override
  String get underOnePercent => 'פחות מ-1%';

  @override
  String get newAnalysisAbout => 'לוח ריק לכל פתיחה';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'המכשיר חם מאוד, לכן המנוע לוקח את הזמן.',
      'warm': 'המכשיר חמים, לכן המנוע לוקח את הזמן.',
      'saving': 'המכשיר חוסך בסוללה, לכן המנוע לוקח את הזמן.',
      'busy': 'המכשיר עסוק, לכן המנוע לוקח את הזמן.',
      'other': 'הסוללה חלשה, לכן המנוע לוקח את הזמן.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'הקווים שלכם בלבן',
      'other': 'הקווים שלכם בשחור',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout => 'קווים שהוספתם בעצמכם. הם עולים לחזרה כמו כל האחרים.';

  @override
  String get learnMoves => 'ללמוד את המהלכים האלה';

  @override
  String get whichLines => 'אילו מהלכים';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'כל $count הקווים',
      two: 'שני הקווים',
      one: 'כל הקו',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts => 'כשיש לכם שני מהלכים באותה עמדה, לומדים רק את הראשון.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return 'אין בזה אף מהלך של $_temp0.';
  }

  @override
  String get nameOfLine => 'שם הקו';

  @override
  String get addToMyLines => 'להוסיף לקווים שלי';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נוספו $count קווים. הם נמצאים תחת פתיחות.',
      two: 'נוספו שני קווים. הם נמצאים תחת פתיחות.',
      one: 'נוסף קו אחד. הוא נמצא תחת פתיחות.',
      zero: 'הקווים האלה כבר אצלכם.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '⁨$title⁩, ⁨$move⁩';
  }

  @override
  String get ownIdea => 'את הקו הזה הוספתם בעצמכם. צפו קודם במהלכים, ואז שחקו אותם מהזיכרון.';

  @override
  String get ownMove => 'את המהלך הזה בחרתם בעצמכם.';

  @override
  String get endOfLine => 'זה כל הקו';

  @override
  String get deleteLine => 'למחוק את הקו הזה';

  @override
  String get deleteLineQuestion =>
      'למחוק את הקו הזה? מהלכים שמשותפים לקווים אחרים עדיין יופיעו בחזרות.';

  @override
  String get upToHere => 'עד המהלך שעל הלוח';

  @override
  String get yourLine => 'הקו שלכם';

  @override
  String branchesAfter(String move) {
    return 'מתפצל אחרי ⁨$move⁩';
  }

  @override
  String lineOptions(String title) {
    return '⁨$title⁩, אפשרויות';
  }

  @override
  String get learnThisLine => 'ללמוד את הקו הזה';

  @override
  String coverageNow(int percent) {
    return 'יש לכם תשובה ל-$percent% ממה שמשחקים בחמשת המהלכים הראשונים.';
  }

  @override
  String coverageLater(int percent) {
    return 'כשתדעו את כל הקווים של הפתיחות שלכם, זה יהיה $percent%.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'התשובות שלכם בלבן',
      'other': 'התשובות שלכם בשחור',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'נספר לפי משחקים של ⁨$players⁩.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'שחקנים מתחת ל-1200',
      'from1200': 'שחקנים בדירוג 1200 עד 1599',
      'from1600': 'שחקנים בדירוג 1600 עד 1999',
      'from2000': 'שחקנים מ-2000 ומעלה',
      'other': 'שחקנים בכל הרמות',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'איפה עוד אין לכם תשובה';

  @override
  String get gapsNone => 'יש לכם תשובה כמעט לכל מה שמשחקים כאן.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent משחקים מתוך 100',
      two: 'שני משחקים מתוך 100',
      one: 'משחק אחד מתוך 100',
      zero: 'פחות ממשחק אחד מתוך 100',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count פתיחות',
      two: '1. e4 e5: שתי פתיחות',
      one: '1. e4 e5: פתיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 ותשובות אחרות: $count פתיחות',
      two: '1. e4 ותשובות אחרות: שתי פתיחות',
      one: '1. e4 ותשובות אחרות: פתיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count פתיחות',
      two: '1. d4: שתי פתיחות',
      one: '1. d4: פתיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'מהלכים ראשונים אחרים: $count פתיחות',
      two: 'מהלכים ראשונים אחרים: שתי פתיחות',
      one: 'מהלכים ראשונים אחרים: פתיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נגד 1. e4: $count פתיחות',
      two: 'נגד 1. e4: שתי פתיחות',
      one: 'נגד 1. e4: פתיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נגד 1. e4, הסיציליאנית: $count פתיחות',
      two: 'נגד 1. e4, הסיציליאנית: שתי פתיחות',
      one: 'נגד 1. e4, הסיציליאנית: פתיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נגד 1. d4: $count פתיחות',
      two: 'נגד 1. d4: שתי פתיחות',
      one: 'נגד 1. d4: פתיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נגד מהלכים ראשונים אחרים: $count פתיחות',
      two: 'נגד מהלכים ראשונים אחרים: שתי פתיחות',
      one: 'נגד מהלכים ראשונים אחרים: פתיחה אחת',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'חידות מהפתיחה הזאת';

  @override
  String get moveHere => 'הכלי שבחרתם יכול להגיע לכאן';

  @override
  String squareEmpty(String square) {
    return '⁨$square⁩, ריקה';
  }

  @override
  String squareWith(String square, String piece) {
    return '⁨$square⁩, ⁨$piece⁩';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '⁨$piece⁩ מ-⁨$from⁩ ל-⁨$to⁩';
  }

  @override
  String get typeMove => 'הקלדת מהלך';

  @override
  String get typeSquare => 'הקלדת משבצת';

  @override
  String get typeMoveHow => 'כתבו איך שנוח לכם: Nf3, e2e4, knight f3, O-O.';

  @override
  String get typeSquareHow => 'אות מ-a עד h ומספר מ-1 עד 8, למשל e4.';

  @override
  String get typedNoMove => 'זה לא מהלך אפשרי כאן, או שיותר מכלי אחד יכול לעשות אותו.';

  @override
  String get typedNoSquare => 'זו לא משבצת.';

  @override
  String get playIt => 'לשחק את זה';

  @override
  String get tapIt => 'לבחור';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'רגלי',
      'knight': 'פרש',
      'bishop': 'רץ',
      'rook': 'צריח',
      'queen': 'מלכה',
      'other': 'מלך',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '⁨$square⁩, מסומנת';
  }

  @override
  String squareStar(String square) {
    return '⁨$square⁩, עם כוכב';
  }

  @override
  String get settingsLearning => 'לימוד';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '⁨$goal⁩, ⁨$minutes⁩ ביום';
  }

  @override
  String get settingsOpenings => 'הפתיחות שאתם לומדים';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פתיחות',
      two: 'שתי פתיחות',
      one: 'פתיחה אחת',
      zero: 'לא נבחרו',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'לוח ומראה';

  @override
  String get settingsLanguage => 'שפה';

  @override
  String get languageOfPhone => 'שפת המכשיר';

  @override
  String get languageMoves =>
      'המהלכים נכתבים באותו אופן בכל שפה: K הוא המלך, Q המלכה, R הצריח, B הרץ ו-N הפרש.';

  @override
  String get settingsSound => 'צליל וקלט';

  @override
  String get settingsAbout => 'אודות Tabiya';

  @override
  String get boardColour => 'לוח';

  @override
  String get boardSlate => 'צפחה';

  @override
  String get boardGreen => 'ירוק';

  @override
  String get boardWood => 'עץ';

  @override
  String get boardGrey => 'אפור';

  @override
  String get pieceSet => 'כלים';

  @override
  String get piecesCburnett => 'קלאסי';

  @override
  String get piecesMerida => 'מרידה';

  @override
  String get piecesChessnut => 'צ׳סנאט';

  @override
  String get piecesRhosgfx => 'עגול';

  @override
  String get piecesFantasy => 'פנטזיה';

  @override
  String get moveSpeed => 'מהירות תנועת הכלים';

  @override
  String get speedStill => 'מיד';

  @override
  String get speedFast => 'מהר';

  @override
  String get speedNormal => 'רגיל';

  @override
  String get speedSlow => 'לאט';

  @override
  String get showCoordinates => 'אותיות ומספרים על הלוח';

  @override
  String get appTheme => 'בהיר או כהה';

  @override
  String get themeSystem => 'כמו במכשיר';

  @override
  String get themeLight => 'בהיר';

  @override
  String get themeDark => 'כהה';

  @override
  String get playSounds => 'צלילים';

  @override
  String get playSoundsAbout => 'מהלכים, הכאות ושחים. שקט כשהמכשיר בשקט.';

  @override
  String get vibrateSetting => 'רטט';

  @override
  String get vibrateAbout => 'רטט קל למהלך, חזק יותר לטעות.';

  @override
  String get typeMovesSetting => 'הקלדת מהלכים';

  @override
  String get typeMovesAbout => 'מציג כפתור מקלדת בכל לוח. עם קורא מסך הוא תמיד שם.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {
      'true': 'צלילים פועלים',
      'other': 'צלילים כבויים',
    });
    String _temp1 = intl.Intl.selectLogic(vibrates, {'true': 'רטט פועל', 'other': 'רטט כבוי'});
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya מלמדת שחמט בלי חיבור לרשת, בלי חשבון ובלי פרסומות. היא לא שולחת לאף אחד שום דבר ממה שאתם עושים.';

  @override
  String get aboutFree =>
      'זו תוכנה חופשית ברישיון GNU General Public License, גרסה 3. מותר להשתמש בה, ללמוד אותה, לשנות אותה ולהעביר אותה הלאה.';

  @override
  String versionNumber(String version) {
    return 'גרסה ⁨$version⁩';
  }

  @override
  String get yourProgress => 'ההתקדמות שלכם';

  @override
  String get progressOpenings => 'הפתיחות שבזיכרון שלכם';

  @override
  String get progressOpeningsAbout => 'כמה טוב אתם זוכרים את המהלכים של כל פתיחה.';

  @override
  String get memoryUnseen => 'עוד לא נלמד';

  @override
  String get memoryLearning => 'חדש';

  @override
  String get memoryFamiliar => 'מוכר';

  @override
  String get memorySolid => 'ידוע היטב';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '⁨$opening⁩: מהלכים ידועים היטב $solid, מוכרים $familiar, חדשים $learning, עוד לא נלמדו $unseen';
  }

  @override
  String movesKnown(int known, int all) {
    return '$known מתוך $all מהלכים';
  }

  @override
  String get progressReviews => 'החזרות הבאות';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מהלכים מגיעים לחזרה בשבעת הימים הקרובים.',
      two: 'שני מהלכים מגיעים לחזרה בשבעת הימים הקרובים.',
      one: 'מהלך אחד מגיע לחזרה בשבעת הימים הקרובים.',
      zero: 'אין חזרות בשבעת הימים הקרובים.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מהלכים',
      two: 'שני מהלכים',
      one: 'מהלך אחד',
      zero: 'אין מהלכים',
    );
    return '⁨$day⁩: $_temp0';
  }

  @override
  String get progressGames => 'נגד המחשב';

  @override
  String get progressPuzzles => 'חידות';

  @override
  String ratingFrom(int before, String date) {
    return '$before בתאריך ⁨$date⁩';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '⁨$name⁩: מ-$before בתאריך ⁨$date⁩ אל $now';
  }

  @override
  String get progressWeak => 'נושאים לחיזוק';

  @override
  String get progressWeakAbout => 'בנושאים האלה הולך לכם פחות טוב משאר החידות.';

  @override
  String themeSolved(int solved, int tried) {
    return '$solved מתוך $tried נפתרו';
  }

  @override
  String get progressMilestones => 'תחנות בדרך שלכם';

  @override
  String get milestoneFirstLine => 'קו ראשון בעל פה';

  @override
  String get milestoneFirstLesson => 'שיעור ראשון';

  @override
  String milestoneGroup(String group) {
    return 'כל השיעורים של ⁨$group⁩';
  }

  @override
  String milestoneOpening(String opening) {
    return '⁨$opening⁩: כל הפתיחה';
  }

  @override
  String milestoneLevel(int level) {
    return 'רמה $level נוצחה';
  }

  @override
  String milestonePuzzles(int count) {
    return '$count חידות נפתרו';
  }

  @override
  String milestoneDays(int count) {
    return '$count ימי אימון';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done מתוך $total';
  }

  @override
  String milestonesAll(int count) {
    return 'להציג את כל $count';
  }

  @override
  String get nextStations => 'הבאות';

  @override
  String get reminders => 'תזכורות';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'בסביבות ⁨$time⁩', 'other': 'כבוי'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'להזכיר לי לחזור על המהלכים';

  @override
  String get remindMeAbout => 'בימים שבהם מהלכים מחכים לכם. בלי אימון זה נפסק אחרי שבועיים.';

  @override
  String get remindAt => 'בסביבות איזו שעה';

  @override
  String get remindersRefused =>
      'המכשיר לא מאפשר ל-Tabiya להציג התראות. אפשר לאשר זאת בהגדרות המכשיר.';

  @override
  String get openPhoneSettings => 'לפתוח את הגדרות המכשיר';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count מהלכים מחכים לכם',
      two: 'שני מהלכים מחכים לכם',
      one: 'מהלך אחד מחכה לכם',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'חזרה לוקחת בערך $minutes דקות.',
      two: 'חזרה לוקחת בערך שתי דקות.',
      one: 'חזרה לוקחת בערך דקה.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'זו התזכורת האחרונה עד שתפתחו שוב את Tabiya.';

  @override
  String get yourData => 'הנתונים שלכם';

  @override
  String get yourDataAbout =>
      'מה שאתם לומדים נשמר במכשיר הזה, ו-Tabiya לא שולחת אותו לשום מקום. שמרו עותק מדי פעם, ולפני שמחליפים מכשיר.';

  @override
  String get yourDataInBackup =>
      'אם המכשיר מגבה את עצמו ל-iCloud או למחשב, הגיבוי הזה כולל גם אותם.';

  @override
  String get yourDataNow => 'שמירת עותק או שחזור';

  @override
  String get saveCopy => 'שמירת עותק';

  @override
  String get saveCopyAbout => 'קובץ אחד עם כל ההתקדמות, המשחקים וההגדרות. אתם בוחרים לאן הוא הולך.';

  @override
  String get restoreCopy => 'שחזור מעותק';

  @override
  String get restoreCopyAbout => 'בחרו קובץ ששמרתם בעבר.';

  @override
  String get copySaved => 'העותק שלכם נשמר.';

  @override
  String get copyRestored => 'העותק שלכם שוחזר.';

  @override
  String get copyIsOther => 'הקובץ הזה אינו עותק של Tabiya.';

  @override
  String get copyIsDamaged => 'העותק הזה פגום ואי אפשר להשתמש בו. שום דבר לא השתנה.';

  @override
  String get copyIsNewer => 'העותק הזה נוצר בגרסה חדשה יותר של Tabiya. עדכנו קודם את האפליקציה.';

  @override
  String get copyFailed => 'זה לא הצליח. בדקו שיש מספיק מקום פנוי ונסו שוב. שום דבר לא השתנה.';

  @override
  String get restoreQuestion => 'לשחזר את העותק הזה?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines קווים',
      two: 'שני קווים',
      one: 'קו אחד',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons שיעורים',
      two: 'שני שיעורים',
      one: 'שיעור אחד',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles חידות פתורות',
      two: 'שתי חידות פתורות',
      one: 'חידה פתורה אחת',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games משחקים שהסתיימו',
      two: 'שני משחקים שהסתיימו',
      one: 'משחק אחד שהסתיים',
    );
    return 'תוכן העותק: $_temp0, $_temp1, $_temp2 ו-$_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'אימון אחרון: ⁨$date⁩.';
  }

  @override
  String get restoreWarning => 'הוא מחליף את כל מה שנמצא במכשיר הזה, כולל ההגדרות שלכם.';

  @override
  String get replace => 'לשחזר';

  @override
  String sourceAt(String address) {
    return 'קוד המקור של הגרסה הזאת נמצא ב-⁨$address⁩';
  }

  @override
  String get otherReplies => 'תגובות אחרות';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'נשארו עוד $count תגובות ללמוד',
      two: 'נשארו עוד שתי תגובות ללמוד',
      one: 'נשארה עוד תגובה אחת ללמוד',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'כל התגובות האחרות נלמדו';

  @override
  String get otherRepliesAbout =>
      'מה עוד היריב יכול לשחק לאורך הקו הזה, והתשובה הטובה ביותר שלכם. תשובות שלמדתם חוזרות בחזרות ובחידונים.';

  @override
  String get learnNextReply => 'ללמוד את הבאה';

  @override
  String replyTitle(String move) {
    return 'ומה אם ⁨$move⁩?';
  }

  @override
  String replyAfterMove(String move) {
    return 'אחרי ⁨$move⁩';
  }

  @override
  String get replyAtStart => 'במהלך הראשון';

  @override
  String replyInThisLine(String move) {
    return 'הקו הזה עונה על ⁨$move⁩.';
  }

  @override
  String replyShare(int percent) {
    return '$percent% משחקים כך';
  }

  @override
  String get replyRare => 'משוחק לעיתים נדירות';

  @override
  String get replyBest => 'בחירת המנוע';

  @override
  String get replyMistake => 'טעות';

  @override
  String get replyBlunder => 'טעות חמורה';

  @override
  String get replyFalls => 'נופל במלכודת';

  @override
  String get replyTraps => 'טומן מלכודת';

  @override
  String replyTaught(String line) {
    return 'קו בפני עצמו: ⁨$line⁩';
  }

  @override
  String replyIdeaShare(int percent) {
    return '$percent מתוך 100 שחקנים בוחרים במהלך הזה.';
  }

  @override
  String get replyIdeaRare => 'מעט שחקנים בוחרים במהלך הזה.';

  @override
  String get replyIdeaBest => 'זו הבחירה הראשונה של המנוע.';

  @override
  String get replyIdeaMistake => 'זו טעות, ומיד תראו למה.';

  @override
  String get replyIdeaFalls => 'הוא מכה משהו שרק נראה חינם.';

  @override
  String get replyIdeaTraps => 'תשובה טבעית משתבשת כאן, אז היזהרו.';

  @override
  String get replyIdeaSound => 'זה מהלך טוב, אז הכינו תשובה.';

  @override
  String replyNot(String move, String text) {
    return 'לא ⁨$move⁩. ⁨$text⁩';
  }

  @override
  String replyStands(String evaluation) {
    return 'בסוף הקו הזה: ⁨$evaluation⁩.';
  }

  @override
  String get replyMates => 'זה מסתיים במט.';

  @override
  String get factSame => 'אותו מהלך כמו בקו שאתם מכירים.';

  @override
  String get factTakesBack => 'מכה בחזרה.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return 'מכה את $_temp0 ב-⁨$square⁩.';
  }

  @override
  String get factCheck => 'נותן שח.';

  @override
  String get factCastles => 'מביא את המלך למקום בטוח ואת הצריח למשחק.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'המלכה', 'other': 'המלך'});
    return 'מרתק את $_temp0 ב-⁨$square⁩ אל $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return 'תוקף את $_temp0 ב-⁨$square⁩.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return 'מגן על $_temp0 ב-⁨$square⁩.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return 'מוציא את $_temp0 מסכנה.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'הרגלי',
      'knight': 'הפרש',
      'bishop': 'הרץ',
      'rook': 'הצריח',
      'queen': 'המלכה',
      'other': 'המלך',
    });
    return 'מכניס את $_temp0 למשחק.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'רגלי',
      'knight': 'פרש',
      'bishop': 'רץ',
      'rook': 'צריח',
      'queen': 'מלכה',
      'other': 'מלך',
    });
    return 'מפנה מקום ל$_temp0 ב-⁨$square⁩.';
  }

  @override
  String factCentre(String square) {
    return 'נלחם על ⁨$square⁩ במרכז.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ללמוד עוד $count תגובות',
      two: 'ללמוד עוד שתי תגובות',
      one: 'ללמוד עוד תגובה אחת',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'התגובות האחרות נלמדו';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'הלבן', 'other': 'השחור'});
    return '$_temp0 יצא מהקו שלכם עם ⁨$move⁩. אפשר ללמוד את התשובה.';
  }

  @override
  String get learnReply => 'ללמוד את התשובה';

  @override
  String get unsoundNote =>
      'בכנות: מול התשובות הטובות ביותר הגמביט הזה מפסיד. הוא מנצח משחקים כי קשה למצוא את התשובות האלה.';

  @override
  String get unsoundTag => 'המנוע לא סומך עליו';
}
