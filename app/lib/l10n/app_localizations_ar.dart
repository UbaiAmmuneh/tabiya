// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class StringsAr extends Strings {
  StringsAr([String locale = 'ar']) : super(locale);

  @override
  String get close => 'إغلاق';

  @override
  String get tabToday => 'اليوم';

  @override
  String get tabOpenings => 'الافتتاحيات';

  @override
  String get openingsUnreadable => 'تعذرت قراءة الافتتاحيات. أعد تثبيت التطبيق لإصلاحها.';

  @override
  String get whenYouPlayWhite => 'حين تلعب بالأبيض';

  @override
  String get whenYouPlayBlack => 'حين تلعب بالأسود';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خط',
      many: '$count خطًا',
      few: '$count خطوط',
      two: 'خطان',
      one: 'خط واحد',
      zero: 'لا خطوط',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return 'الخطوط التي تعلمتها: $learned من $total';
  }

  @override
  String get learnFirstLine => 'تعلم الخط الأول';

  @override
  String get learnNextLine => 'تعلم الخط التالي';

  @override
  String get tierStarter => 'خط للمبتدئين';

  @override
  String get tierClub => 'خط للاعبي الأندية';

  @override
  String get tierAdvanced => 'خط للمتقدمين';

  @override
  String tierAndBranch(String tier, String move) {
    return '⁨$tier⁩، يتفرع بعد ⁨$move⁩';
  }

  @override
  String get lineLearned => 'تم تعلمه';

  @override
  String moveOf(int number, int total) {
    return 'النقلة $number من $total';
  }

  @override
  String get chessBoard => 'رقعة الشطرنج';

  @override
  String get theIdea => 'الفكرة';

  @override
  String get start => 'ابدأ';

  @override
  String get whatNextInGame => 'ما تفعله بعد ذلك في المباراة';

  @override
  String get threatsFirst => 'انظر أولًا دائمًا إلى ما تهاجمه نقلة خصمك. يمكن للخطة أن تنتظر.';

  @override
  String get allFromMemory => 'لعبت كل النقلات من ذاكرتك.';

  @override
  String someFromMemory(int clean, int total) {
    return 'النقلات التي لعبتها دون مساعدة: $clean من $total. ستعود النقلات الأخرى في وقت أقرب.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '⁨$move⁩ نقلة جيدة، لكنها ليست من هذا الخط';
  }

  @override
  String findThisLinesMove(String reason) {
    return '⁨$reason⁩ اعثر على النقلة التي يلعبها هذا الخط.';
  }

  @override
  String isAMistake(String move) {
    return '⁨$move⁩ خطأ هنا';
  }

  @override
  String theMoveIs(String move) {
    return 'النقلة هي ⁨$move⁩';
  }

  @override
  String get notThatMove => 'ليست هذه النقلة';

  @override
  String get tryAgain => 'فكر فيما غيرته النقلة الأخيرة، ثم حاول مرة أخرى.';

  @override
  String playMove(String move) {
    return 'العب ⁨$move⁩';
  }

  @override
  String get watchOpeningMoves => 'شاهد نقلات الافتتاح';

  @override
  String rightMove(String move) {
    return 'صحيح: ⁨$move⁩';
  }

  @override
  String get whereDoesPieceGo => 'إلى أين تذهب القطعة المحددة؟';

  @override
  String get yourMove => 'دورك';

  @override
  String whitePlayed(String move) {
    return 'لعب الأبيض ⁨$move⁩.';
  }

  @override
  String blackPlayed(String move) {
    return 'لعب الأسود ⁨$move⁩.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'نقلتك الأخيرة ⁨$move⁩: ⁨$reason⁩';
  }

  @override
  String get playFromStart => 'العب الخط من البداية.';

  @override
  String get showThePiece => 'أرني القطعة';

  @override
  String get showTheMove => 'أرني النقلة';

  @override
  String get practiseAgain => 'التدرب مرة أخرى';

  @override
  String get finish => 'إنهاء';

  @override
  String get continueAction => 'متابعة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get startWithOneLine => 'ابدأ بخط واحد';

  @override
  String get firstDayExplained => 'تعلم بضع نقلات اليوم. ستعود إليك للمراجعة قبل أن تنساها بقليل.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'نحو $minutes دقيقة اليوم',
      many: 'نحو $minutes دقيقة اليوم',
      few: 'نحو $minutes دقائق اليوم',
      two: 'نحو دقيقتين اليوم',
      one: 'نحو دقيقة واحدة اليوم',
      zero: 'لا شيء اليوم',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'يمكنك التوقف في أي وقت والمتابعة لاحقًا.';

  @override
  String get doneForToday => 'انتهيت لهذا اليوم';

  @override
  String get doneExplained =>
      'ستعود نقلاتك حين يحين وقت رؤيتها من جديد. ويمكنك دائمًا تعلم المزيد من قسم الافتتاحيات.';

  @override
  String get startSession => 'ابدأ';

  @override
  String get continueSession => 'تابع';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'راجع $count نقلة',
      many: 'راجع $count نقلة',
      few: 'راجع $count نقلات',
      two: 'راجع نقلتين',
      one: 'راجع نقلة واحدة',
      zero: 'لا نقلات للمراجعة',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'لم يبق شيء للمراجعة';

  @override
  String get stepNewLine => 'تعلم خطًا جديدًا';

  @override
  String get stepNewLineDone => 'تعلمت خطًا جديدًا';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أجب عن $count سؤال',
      many: 'أجب عن $count سؤالًا',
      few: 'أجب عن $count أسئلة',
      two: 'أجب عن سؤالين',
      one: 'أجب عن سؤال واحد',
      zero: 'لا أسئلة',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'انتهى الاختبار';

  @override
  String courseAndLine(String course, String line) {
    return '⁨$course⁩: ⁨$line⁩';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم من التدريب',
      many: '$days يومًا من التدريب',
      few: '$days أيام من التدريب',
      two: 'يومان من التدريب',
      one: 'يوم تدريب واحد',
      zero: 'تدرب اليوم لتبدأ المواظبة',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'يومان للراحة في الأسبوع لا يقطعان المواظبة.';

  @override
  String get practise => 'التدرب';

  @override
  String get quickQuiz => 'اختبار سريع';

  @override
  String get quickQuizExplained => 'عشرة أسئلة متنوعة عن خطوطك';

  @override
  String get speedRun => 'سباق السرعة';

  @override
  String get speedRunExplained => 'دقيقة واحدة، وتنتهي عند أول خطأ';

  @override
  String speedRunBest(int count) {
    return 'دقيقة واحدة، وتنتهي عند أول خطأ. أفضل نتيجة لك: $count';
  }

  @override
  String get weeklyExam => 'الامتحان الأسبوعي';

  @override
  String get weeklyExamExplained => 'عشرون سؤالًا عن كل ما تعرفه';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بعد $days يوم من جديد',
      many: 'بعد $days يومًا من جديد',
      few: 'بعد $days أيام من جديد',
      two: 'بعد يومين من جديد',
      one: 'غدًا من جديد',
      zero: 'اليوم من جديد',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'الافتتاحيات التي أتعلمها';

  @override
  String get chooseOpeningsExplained =>
      'تأتي الخطوط الجديدة من هذه. افتتاح بالأبيض، وآخر ضد 1. e4، وآخر ضد 1. d4، تكفي لكل مباراة.';

  @override
  String get learning => 'قيد التعلم';

  @override
  String get addOpening => 'تعلم هذا الافتتاح';

  @override
  String get removeOpening => 'التوقف عن اقتراح هذا الافتتاح';

  @override
  String get searchOpenings => 'البحث في كل الافتتاحيات';

  @override
  String get searchHint => 'الاسم أو الرمز أو النقلات';

  @override
  String get clearSearch => 'مسح';

  @override
  String get noOpeningFound =>
      'لا يوجد افتتاح مطابق. جرب جزءًا من اسم، أو رمزًا مثل C50، أو نقلات مثل e4 e5.';

  @override
  String openingCount(int count) {
    return 'كل الافتتاحيات المسماة ($count)';
  }

  @override
  String get back => 'نقلة إلى الوراء';

  @override
  String get forward => 'نقلة إلى الأمام';

  @override
  String get whatPeoplePlay => 'ما يلعبه الناس هنا';

  @override
  String get noStatistics => 'المباريات التي تصل إلى هذا الوضع قليلة جدًا للحكم.';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return 'تعلمه في ⁨$course⁩';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مراجعة $count نقلة',
      many: 'مراجعة $count نقلة',
      few: 'مراجعة $count نقلات',
      two: 'مراجعة نقلتين',
      one: 'مراجعة نقلة واحدة',
      zero: 'لا نقلات للمراجعة',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'اختبرني';

  @override
  String get fromMemory => 'العبه من الذاكرة';

  @override
  String get learnAgain => 'تعلمه من جديد';

  @override
  String get punishLine => 'معاقبة خطأ';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return '$_temp0 يهدد بالنقلة ⁨$move⁩. ⁨$text⁩';
  }

  @override
  String allows(String move, String reply) {
    return '⁨$move⁩ تسمح بالرد ⁨$reply⁩.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' وبمات في $count.',
      many: ' وبمات في $count.',
      few: ' وبمات في $count.',
      two: ' وبمات في 2.',
      one: '، وهو كش مات.',
      zero: ' وبالمات.',
    );
    return '⁨$move⁩ تسمح بالرد ⁨$reply⁩$_temp0';
  }

  @override
  String get goodFindOther => 'هذه أيضًا نقلة جيدة. اعثر على النقلة التي يلعبها هذا الخط.';

  @override
  String lookAgain(String move) {
    return 'لننظر إلى ⁨$move⁩ من جديد';
  }

  @override
  String questionOf(int number, int total) {
    return 'السؤال $number من $total';
  }

  @override
  String get askFindMove => 'ماذا تلعب؟';

  @override
  String get askCompleteLine => 'العب بقية الخط';

  @override
  String get askBlindfold => 'تابع النقلات في ذهنك، ثم العب نقلتك';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'ارتكب $_temp0 خطأ. عاقبه عليه';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'بماذا يهدد $_temp0؟';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'العب النقلة التي سيلعبها $_temp0 بعد ذلك.';
  }

  @override
  String askWhy(String move) {
    return 'لماذا ⁨$move⁩؟';
  }

  @override
  String get askName => 'ما هذا الافتتاح؟';

  @override
  String get askPlan => 'ما خطتك هنا؟';

  @override
  String get askStructure => 'أي خط ينتهي بهذه البيادق؟';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'حصانك مفقود',
      'bishop': 'فيلك مفقود',
      'rook': 'رخك مفقود',
      'other': 'وزيرك مفقود',
    });
    return '$_temp0. أين مكانه؟';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'كانت بدايته على ⁨$square⁩. انقر على مربعه في ⁨$line⁩.';
  }

  @override
  String askVerdict(String move) {
    return 'هل ⁨$move⁩ نقلة جيدة هنا؟';
  }

  @override
  String get askOrder => 'تريد أن تلعب النقلتين. أيهما أولًا؟';

  @override
  String get goodMove => 'نقلة جيدة';

  @override
  String get mistake => 'خطأ';

  @override
  String get correct => 'صحيح';

  @override
  String get incorrect => 'ليس تمامًا';

  @override
  String theAnswerIs(String answer) {
    return 'الجواب هو ⁨$answer⁩.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'التهديد هو ⁨$move⁩. ⁨$text⁩';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '⁨$move⁩ نقلة جيدة. ⁨$reason⁩';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '⁨$move⁩ خطأ هنا. ⁨$reason⁩';
  }

  @override
  String comesFirst(String move, String reason) {
    return '⁨$move⁩ أولًا. ⁨$reason⁩';
  }

  @override
  String goesTo(String square, String reason) {
    return 'مكانه ⁨$square⁩. ⁨$reason⁩';
  }

  @override
  String alsoGood(String move) {
    return '⁨$move⁩ جيدة أيضًا، لكن خطك يلعب نقلة أخرى.';
  }

  @override
  String get next => 'التالي';

  @override
  String get seeResult => 'عرض النتيجة';

  @override
  String quizResult(int correct, int total) {
    return 'الإجابات الصحيحة: $correct من $total';
  }

  @override
  String get allRight => 'كل الإجابات صحيحة.';

  @override
  String get worthAnotherLook => 'تستحق نظرة أخرى';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطأ',
      many: '$count خطأً',
      few: '$count أخطاء',
      two: 'خطآن',
      one: 'خطأ واحد',
      zero: 'لا أخطاء',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'حسب نوع السؤال';

  @override
  String scoreOf(int correct, int total) {
    return '$correct من $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وجدت $count نقلة',
      many: 'وجدت $count نقلة',
      few: 'وجدت $count نقلات',
      two: 'وجدت نقلتين',
      one: 'وجدت نقلة واحدة',
      zero: 'لا نقلات هذه المرة',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'أفضل محاولة لك حتى الآن: $count.';
  }

  @override
  String get speedNewBest => 'هذه أفضل محاولة لك حتى الآن.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds ث';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'ابحث عن النقلة',
      'completeLine': 'أكمل الخط',
      'why': 'لماذا هذه النقلة',
      'nameOpening': 'سم الافتتاح',
      'plan': 'ابحث عن الخطة',
      'punish': 'عاقب الخطأ',
      'threat': 'اكتشف التهديد',
      'structure': 'اعرف البيادق',
      'pieceHome': 'ضع القطعة',
      'goodOrBad': 'جيدة أم سيئة',
      'moveOrder': 'ترتيب النقلات',
      'other': 'دون رؤية القطع',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'إلى أي حد تريد أن تتذكر';

  @override
  String get recallExplained => 'الهدف الأعلى يعني مراجعات أكثر ونسيانًا أقل للنقلات.';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'مراجعات أقل';

  @override
  String get recallNormal => 'الموصى به';

  @override
  String get recallHigh => 'مراجعات أكثر';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get helpAndContact => 'المساعدة والتواصل';

  @override
  String get opensInBrowser => 'تفتح في المتصفح';

  @override
  String pageNotOpened(String address) {
    return 'تعذر فتح هذه الصفحة. عنوانها ⁨$address⁩';
  }

  @override
  String get licences => 'التراخيص والشكر';

  @override
  String get tabPlay => 'اللعب';

  @override
  String levelNumber(int number) {
    return 'المستوى $number';
  }

  @override
  String levelRating(int rating) {
    return 'نحو $rating نقطة.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'يرتكب أخطاء المبتدئين، وكثيرًا منها.',
      'casual': 'يرى التهديدات البسيطة وتفوته أخرى، كما يحدث للناس.',
      'club': 'يلعب مثل لاعبي الأندية، بأخطائهم.',
      'held': 'محرك مقيد القوة. يعاقب على معظم الأخطاء.',
      'other': 'المحرك دون أي قيد، لكنه يفكر وقتًا قصيرًا.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'لقد هزمته مع المدرب.';

  @override
  String get beaten => 'لقد هزمته.';

  @override
  String get youPlay => 'تلعب بلون';

  @override
  String get playWhite => 'الأبيض';

  @override
  String get playBlack => 'الأسود';

  @override
  String get playEither => 'أي منهما';

  @override
  String get helpTitle => 'المساعدة';

  @override
  String get withCoach => 'مع المدرب';

  @override
  String get serious => 'جدية';

  @override
  String get coachExplained =>
      'يحذرك المدرب قبل الخطأ الكبير، ويقدم التلميحات ويتيح لك التراجع عن النقلات. المباراة لا تحتسب في التصنيف.';

  @override
  String get seriousUnrated =>
      'لا مساعدة ولا تراجع. المباراة لا تحتسب في التصنيف لأنها لا تبدأ من النقلة الأولى.';

  @override
  String get seriousExplained => 'لا مساعدة ولا تراجع. النتيجة تغير تصنيفك.';

  @override
  String get clockTitle => 'الساعة';

  @override
  String get noClock => 'دون ساعة';

  @override
  String get otherClock => 'مخصص';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة لكل لاعب',
      many: '$count دقيقة لكل لاعب',
      few: '$count دقائق لكل لاعب',
      two: 'دقيقتان لكل لاعب',
      one: 'دقيقة واحدة لكل لاعب',
      zero: 'دون وقت',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تضاف $count ثانية بعد كل نقلة',
      many: 'تضاف $count ثانية بعد كل نقلة',
      few: 'تضاف $count ثوان بعد كل نقلة',
      two: 'تضاف ثانيتان بعد كل نقلة',
      one: 'تضاف ثانية واحدة بعد كل نقلة',
      zero: 'لا يضاف شيء بعد النقلة',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'استخدام هذه الساعة';

  @override
  String clockMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes د + $seconds ث';
  }

  @override
  String get openingTitle => 'الافتتاح';

  @override
  String get anyOpening => 'أي افتتاح';

  @override
  String get rehearseExplained => 'يتبع الحاسوب الافتتاح كما يلعبه الناس، ثم يكمل اللعب وحده.';

  @override
  String get startPosition => 'وضع من اختيارك';

  @override
  String get pastePosition => 'لصق وضع';

  @override
  String get pasteExplained => 'الصق وضعًا بصيغة FEN، وهي صيغة من سطر واحد تستخدمها برامج الشطرنج.';

  @override
  String get positionInvalid => 'لا يمكن أن تبدأ مباراة من هذا الوضع.';

  @override
  String get usePosition => 'استخدام هذا الوضع';

  @override
  String get cancel => 'إلغاء';

  @override
  String get startGame => 'ابدأ المباراة';

  @override
  String get carryOn => 'تابع';

  @override
  String moveNumber(int move) {
    return 'النقلة $move';
  }

  @override
  String get twoPlayers => 'لاعبان';

  @override
  String get twoPlayersExplained => 'تبادلا الأدوار على هذا الجهاز.';

  @override
  String get yourGames => 'مبارياتك';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مباراة منتهية.',
      many: '$count مباراة منتهية.',
      few: '$count مباريات منتهية.',
      two: 'مباراتان منتهيتان.',
      one: 'مباراة منتهية واحدة.',
      zero: 'لا مباريات منتهية بعد.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'أخطاؤك';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وضع من مبارياتك لحلها.',
      many: '$count وضعًا من مبارياتك لحلها.',
      few: '$count أوضاع من مبارياتك لحلها.',
      two: 'وضعان من مبارياتك لحلهما.',
      one: 'وضع واحد من مبارياتك لحله.',
      zero: 'لا شيء لحله الآن.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'تصنيفك: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يستقر بعد $count مباراة جدية أخرى.',
      many: 'يستقر بعد $count مباراة جدية أخرى.',
      few: 'يستقر بعد $count مباريات جدية أخرى.',
      two: 'يستقر بعد مباراتين جديتين أخريين.',
      one: 'يستقر بعد مباراة جدية أخرى.',
      zero: 'استقر تصنيفك.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'المستوى $number يفكر';
  }

  @override
  String coachLooking(String move) {
    return 'المدرب ينظر في ⁨$move⁩';
  }

  @override
  String get inCheck => 'ملكك في كش.';

  @override
  String get makeFirstMove => 'العب النقلة الأولى.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'الدور على $_temp0';
  }

  @override
  String get earlierPosition => 'وضع سابق';

  @override
  String get earlierPositionExplained => 'تقدم إلى آخر نقلة لتواصل اللعب.';

  @override
  String somethingBetter(String move) {
    return 'توجد نقلة أفضل من ⁨$move⁩';
  }

  @override
  String get wouldBeDraw => 'هذه تنهي المباراة بالتعادل.';

  @override
  String get lookAgainExplained => 'تراجع عنها وابحث عن نقلة أقوى، أو واصل اللعب.';

  @override
  String strongAnswer(String reply) {
    return 'الرد القوي هو ⁨$reply⁩.';
  }

  @override
  String get takeItBack => 'تراجع عنها';

  @override
  String get playAnyway => 'العبها رغم ذلك';

  @override
  String ownLinePlays(String move) {
    return 'خطك يلعب ⁨$move⁩ هنا';
  }

  @override
  String coursePlays(String course, String move) {
    return 'دورة ⁨$course⁩ تلعب ⁨$move⁩ هنا';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'نقلة الأبيض ⁨$move⁩',
      'other': 'نقلة الأسود ⁨$move⁩',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'مباراة جديدة';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تفرض المات في $count.',
      many: 'تفرض المات في $count.',
      few: 'تفرض المات في $count.',
      two: 'تفرض المات في 2.',
      one: 'كش مات.',
      zero: 'تفرض المات.',
    );
    return '⁨$move⁩ $_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return '⁨$move⁩ تأخذ $_temp0 على ⁨$square⁩ دون مقابل.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return '⁨$move⁩ تكسب $_temp0 على ⁨$square⁩.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'بيدقًا',
      'knight': 'حصانًا',
      'bishop': 'فيلًا',
      'rook': 'رخًا',
      'queen': 'وزيرًا',
      'other': 'ملكًا',
    });
    String _temp1 = intl.Intl.selectLogic(lost, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return '⁨$move⁩ تسترد $_temp0 عوضًا عن $_temp1 المفقود.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'بيدقًا',
      'knight': 'حصانًا',
      'bishop': 'فيلًا',
      'rook': 'رخًا',
      'queen': 'وزيرًا',
      'other': 'ملكًا',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'بيدق',
      'knight': 'حصان',
      'bishop': 'فيل',
      'rook': 'رخ',
      'queen': 'وزير',
      'other': 'ملك',
    });
    return '⁨$move⁩ تكسب $_temp0 مقابل $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return '⁨$move⁩ تهاجم $_temp0 و$_temp1 معًا، وتكسب $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'حصانين',
      'bishop': 'فيلين',
      'rook': 'رخين',
      'other': 'وزيرين',
    });
    return '⁨$move⁩ تهاجم $_temp0 معًا، وتكسب أحدهما.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return '⁨$move⁩ تثبّت $_temp0 أمام $_temp1، وتكسبه.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return '⁨$move⁩ تهاجم $_temp0. وحين يبتعد، يضيع $_temp1 الذي خلفه.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'انظر إلى جناح الوزير.',
      'kingside': 'انظر إلى جناح الملك.',
      'other': 'انظر إلى المركز.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'حرك القطعة المحددة.';

  @override
  String get hintMove => 'العب النقلة المحددة.';

  @override
  String get hint => 'تلميح';

  @override
  String get takeBack => 'تراجع';

  @override
  String get gameMenu => 'المزيد';

  @override
  String get resign => 'انسحاب';

  @override
  String get resignQuestion => 'هل تريد الانسحاب من هذه المباراة؟';

  @override
  String get offerDraw => 'عرض التعادل';

  @override
  String get agreeDraw => 'الاتفاق على التعادل';

  @override
  String drawDeclined(int number) {
    return 'المستوى $number لا يريد التعادل ويواصل اللعب.';
  }

  @override
  String get turnBoard => 'قلب الرقعة';

  @override
  String get turnEveryMove => 'قلب الرقعة بعد كل نقلة';

  @override
  String get engineFailed => 'لم يرد الحاسوب';

  @override
  String get engineFailedExplained => 'مباراتك محفوظة. حاول مرة أخرى، أو أغلقها وتابع لاحقًا.';

  @override
  String get askAgain => 'إعادة المحاولة';

  @override
  String get youWon => 'فزت';

  @override
  String get youLost => 'خسرت';

  @override
  String get draw => 'تعادل';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'فاز $_temp0';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'كش مات.',
      'stalemate': 'جمود: لا توجد نقلة قانونية، والملك ليس في كش.',
      'insufficientMaterial': 'لم يبق لدى أي طرف ما يكفي من القطع للمات.',
      'repetition': 'تكرر الوضع نفسه للمرة الثالثة.',
      'fiftyMoves': 'مرت خمسون نقلة دون أخذ أو نقلة بيدق.',
      'timeout': 'انتهى الوقت.',
      'resignation': 'انسحب الطرف الآخر.',
      'other': 'اتفق الطرفان.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'لقد انسحبت.';

  @override
  String get timeoutDraw => 'انتهى الوقت، لكن الطرف الآخر لم يكن ليستطيع إعطاء المات أبدًا.';

  @override
  String ratingChanged(int before, int after) {
    return 'تغير تصنيفك من $before إلى $after.';
  }

  @override
  String get reviewGame => 'مراجعة المباراة';

  @override
  String get playAgain => 'العب من جديد';

  @override
  String get gameReview => 'مراجعة المباراة';

  @override
  String get reviewing => 'جار فحص المباراة';

  @override
  String get reviewWaitsForPhone => 'الجهاز ساخن جدًا. تستمر المراجعة وحدها بعد أن يبرد.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'الجهاز ساخن، لذا تأخذ المراجعة وقتها.',
      'warm': 'الجهاز دافئ، لذا تأخذ المراجعة وقتها.',
      'saving': 'الجهاز يوفر الطاقة، لذا تأخذ المراجعة وقتها.',
      'busy': 'الجهاز مشغول، لذا تأخذ المراجعة وقتها.',
      'other': 'البطارية ضعيفة، لذا تأخذ المراجعة وقتها.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return '$done من $total من الأوضاع';
  }

  @override
  String get reviewStopped => 'توقفت المراجعة';

  @override
  String get reviewStoppedExplained => 'ما عثر عليه حتى الآن محفوظ.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return '$_temp0: الدقة $percent%';
  }

  @override
  String get chancesGraph => 'فرص فوز الأبيض خلال المباراة';

  @override
  String get keyMoments => 'اللحظات الحاسمة';

  @override
  String get noKeyMoments => 'لا أخطاء كبيرة من جانبك في هذه المباراة.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'نقلة افتتاح معروفة',
      'best': 'أفضل نقلة',
      'good': 'نقلة جيدة',
      'inaccuracy': 'نقلة غير دقيقة',
      'mistake': 'خطأ',
      'other': 'خطأ فادح',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'كانت ⁨$move⁩ أفضل.';
  }

  @override
  String get startOfGame => 'بداية المباراة';

  @override
  String leftOwnLine(String move, String expected) {
    return 'خرجت عن خطك بالنقلة ⁨$move⁩. خطك يلعب ⁨$expected⁩.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return 'خرجت من ⁨$course⁩ بالنقلة ⁨$move⁩. الخط يلعب ⁨$expected⁩.';
  }

  @override
  String get practiseLine => 'التدرب على هذا الخط';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'صار $count خطأ من هذه المباراة تمارين.',
      many: 'صار $count خطأً من هذه المباراة تمارين.',
      few: 'صارت $count أخطاء من هذه المباراة تمارين.',
      two: 'صار خطآن من هذه المباراة تمرينين.',
      one: 'صار خطأ واحد من هذه المباراة تمرينًا.',
      zero: 'لا أخطاء من هذه المباراة.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'حلها';

  @override
  String findBetter(String move) {
    return 'لعبت ⁨$move⁩ هنا. اعثر على نقلة أفضل.';
  }

  @override
  String get showAnswer => 'عرض الجواب';

  @override
  String goodToo(String move, String best) {
    return '⁨$move⁩ جيدة أيضًا. وأفضل نقلة كانت ⁨$best⁩.';
  }

  @override
  String notBetter(String move) {
    return '⁨$move⁩ ليست الجواب';
  }

  @override
  String get mistakesDone => 'لم يبق شيء لحله';

  @override
  String get mistakesDoneExplained =>
      'الأوضاع المحلولة تعود قبل أن تنساها. والجديدة تأتي من مراجعة مبارياتك.';

  @override
  String get searchGames => 'البحث في مبارياتك';

  @override
  String get searchGamesHint => 'الافتتاح أو المستوى أو النتيجة';

  @override
  String get noGameFound => 'لا توجد مباراة مطابقة.';

  @override
  String get noGamesYet => 'تظهر المباريات المنتهية هنا، جاهزة للمراجعة.';

  @override
  String wonAgainst(int number) {
    return 'فوز على المستوى $number';
  }

  @override
  String lostAgainst(int number) {
    return 'خسارة أمام المستوى $number';
  }

  @override
  String drewAgainst(int number) {
    return 'تعادل مع المستوى $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'لاعبان، فاز الأبيض',
      'black': 'لاعبان، فاز الأسود',
      'other': 'لاعبان، تعادل',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقلة',
      many: '$count نقلة',
      few: '$count نقلات',
      two: 'نقلتان',
      one: 'نقلة واحدة',
      zero: 'دون نقلات',
    );
    return '$_temp0، ⁨$date⁩';
  }

  @override
  String get playItOut => 'العبه ضد الحاسوب';

  @override
  String get playFromHere => 'العب من هنا';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'بقي لدى $_temp0 ⁨$time⁩';
  }

  @override
  String get tabLearn => 'التعلم';

  @override
  String get learnUnreadable => 'تعذرت قراءة الدروس. أعد تثبيت التطبيق لإصلاحها.';

  @override
  String get goOnWith => 'تابع مع';

  @override
  String get startHere => 'ابدأ من هنا';

  @override
  String get allLessonsDone => 'أنهيت كل الدروس.';

  @override
  String get allLessonsDoneExplained => 'أعد أي درس منها، أو واصل مع الألغاز.';

  @override
  String get startLesson => 'ابدأ الدرس';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درس',
      many: '$count درسًا',
      few: '$count دروس',
      two: 'درسان',
      one: 'درس واحد',
      zero: 'لا دروس',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return 'الدروس المنتهية: $done من $total';
  }

  @override
  String get lessonNotStarted => 'لم ينجز بعد';

  @override
  String get lessonDoneClean => 'أنجز دون أي خطأ';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أنجز مع $count خطأ',
      many: 'أنجز مع $count خطأً',
      few: 'أنجز مع $count أخطاء',
      two: 'أنجز بخطأين',
      one: 'أنجز بخطأ واحد',
      zero: 'أنجز دون أخطاء',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'انتهى الدرس';

  @override
  String get lessonFinishedClean => 'ولا خطأ واحد.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطأ في الطريق. هكذا ترسخ المعلومة.',
      many: '$count خطأً في الطريق. هكذا ترسخ المعلومة.',
      few: '$count أخطاء في الطريق. هكذا ترسخ المعلومة.',
      two: 'خطآن في الطريق. هكذا ترسخ المعلومة.',
      one: 'خطأ واحد في الطريق. هكذا ترسخ المعلومة.',
      zero: 'لا أخطاء في الطريق.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'الدرس التالي: ⁨$title⁩';
  }

  @override
  String get nextLesson => 'الدرس التالي';

  @override
  String stepOf(int step, int steps) {
    return 'الخطوة $step من $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return 'وجدت $found من $wanted';
  }

  @override
  String get notThatSquare => 'ليس هذا المربع';

  @override
  String get lookAgainAtBoard => 'انظر إلى الرقعة مرة أخرى.';

  @override
  String get showOneSquare => 'أرني واحدًا';

  @override
  String notWhatIsAsked(String move) {
    return '⁨$move⁩ مسموحة، لكنها ليست ما يطلبه الدرس.';
  }

  @override
  String notTheBestMove(String move) {
    return 'ليست ⁨$move⁩. ابحث عن نقلة أقوى.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '⁨$move⁩ جيدة أيضًا. وكان الدرس يقصد ⁨$expected⁩.';
  }

  @override
  String get notThatAnswer => 'ليس هذا';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count نجمة',
      many: 'بقيت $count نجمة',
      few: 'بقيت $count نجوم',
      two: 'بقيت نجمتان',
      one: 'بقيت نجمة واحدة',
      zero: 'لم تبق نجوم',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves نقلة',
      many: '$moves نقلة',
      few: '$moves نقلات',
      two: 'نقلتان',
      one: 'نقلة واحدة',
      zero: 'دون نقلات',
    );
    return '$_temp0، وهذا أقل عدد ممكن.';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'عدد نقلاتك: $moves. ويمكن إنجاز ذلك بعدد أقل: $fewest.';
  }

  @override
  String get tryForFewer => 'حاول بنقلات أقل';

  @override
  String get winThis => 'اكسب هذا الوضع. سيدافع الحاسوب بأفضل ما يستطيع.';

  @override
  String get holdThis => 'حافظ على التعادل. سيحاول الحاسوب الفوز.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقلة حتى الآن',
      many: '$count نقلة حتى الآن',
      few: '$count نقلات حتى الآن',
      two: 'نقلتان حتى الآن',
      one: 'نقلة واحدة حتى الآن',
      zero: 'دورك',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'الحاسوب يفكر';

  @override
  String winSlips(String move) {
    return '⁨$move⁩ تضيع الفوز';
  }

  @override
  String drawSlips(String move) {
    return '⁨$move⁩ تخسر';
  }

  @override
  String slipAnswer(String reply) {
    return '⁨$reply⁩ هو الرد. تم التراجع عن نقلتك، فجرب نقلة أخرى.';
  }

  @override
  String get slipStalemate => 'هذا جمود، أي تعادل فقط. تم التراجع عن نقلتك، فجرب نقلة أخرى.';

  @override
  String get slipDraw => 'بعد ذلك لا يستطيع أحد أن يفوز. تم التراجع عن نقلتك، فجرب نقلة أخرى.';

  @override
  String get engineSilent => 'الحاسوب لا يرد';

  @override
  String get engineSilentExplained => 'يمكنك متابعة الدرس ولعب هذه النهاية لاحقًا.';

  @override
  String puzzleOf(int number, int total) {
    return 'اللغز $number من $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'الدور على $_temp0. اعثر على أفضل نقلة.';
  }

  @override
  String get puzzleKeepGoing => 'صحيح. ماذا بعد ذلك؟';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean',
      many: '$clean',
      few: '$clean',
      two: '$clean',
      one: '1',
      zero: '0',
    );
    return '$_temp0 من $total من المحاولة الأولى';
  }

  @override
  String get puzzlesMissing => 'تعذرت قراءة الألغاز';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'حصان',
      'bishop': 'فيل',
      'rook': 'رخ',
      'other': 'وزير',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'الألغاز';

  @override
  String get puzzlesExplained =>
      'أوضاع من مباريات حقيقية يستطيع فيها أحد الطرفين أن يكسب شيئًا، أو ينقذ المباراة.';

  @override
  String yourPuzzleRating(int rating) {
    return 'تصنيفك في الألغاز: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'تصنيفك في الألغاز: $rating. ولم يستقر بعد.';
  }

  @override
  String get puzzlesMixed => 'ألغاز متنوعة';

  @override
  String get puzzlesMixedExplained => 'من كل الأنواع، بصعوبة تناسب قوتك';

  @override
  String get puzzlesAgain => 'التي أخطأت فيها';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لغز مستحق من جديد',
      many: '$count لغزًا مستحقًا من جديد',
      few: '$count ألغاز مستحقة من جديد',
      two: 'لغزان مستحقان من جديد',
      one: 'لغز واحد مستحق من جديد',
      zero: 'لا شيء مستحق الآن',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'سباق الدقائق الثلاث';

  @override
  String get puzzleStormExplained => 'حل أكبر عدد ممكن. تزداد صعوبتها.';

  @override
  String get puzzleStreak => 'حتى أول خطأ';

  @override
  String get puzzleStreakExplained => 'دون ساعة، لكن خطأ واحدًا ينهي المحاولة.';

  @override
  String get puzzlesByTheme => 'حسب الموضوع';

  @override
  String get puzzlesByThemeExplained => 'الشوكات والتثبيتات والمات والنهايات';

  @override
  String get puzzlesByOpening => 'حسب الافتتاح';

  @override
  String get puzzlesByOpeningExplained => 'من مباريات بدأت به';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count لغز',
      many: '$count لغزًا',
      few: '$count ألغاز',
      two: 'لغزان',
      one: 'لغز واحد',
      zero: 'لا ألغاز',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'لا شيء لإعادته الآن';

  @override
  String get noPuzzlesDueExplained =>
      'اللغز الذي تخطئ فيه يعود في اليوم التالي، ثم على فترات أطول فأطول.';

  @override
  String get nextPuzzle => 'اللغز التالي';

  @override
  String get newRun => 'محاولة جديدة';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return 'الألغاز المحلولة: $solved من $total';
  }

  @override
  String timeLeft(String time) {
    return 'الوقت المتبقي: ⁨$time⁩';
  }

  @override
  String get puzzleSolvedLate => 'حللته، لكن ليس من المحاولة الأولى';

  @override
  String puzzleRated(int rating) {
    return 'تصنيف هذا اللغز $rating.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'تصنيفك في الألغاز الآن $rating، بزيادة $change.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'تصنيفك في الألغاز الآن $rating، بنقص $change.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'تصنيفك في الألغاز ما زال $rating.';
  }

  @override
  String get puzzleComesBack => 'يعود اللغز غدًا.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أخطاؤك ($count) تعود',
      many: 'أخطاؤك ($count) تعود',
      few: 'أخطاؤك ($count) تعود',
      two: 'اللذان أخطأت فيهما يعودان',
      one: 'ما أخطأت فيه يعود',
      zero: 'لا شيء يعود',
    );
    return '$_temp0 غدًا.';
  }

  @override
  String get puzzleSeenBefore => 'سبق أن أخطأت في هذا اللغز.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حللت $count لغز',
      many: 'حللت $count لغزًا',
      few: 'حللت $count ألغاز',
      two: 'حللت لغزين',
      one: 'حللت لغزًا واحدًا',
      zero: 'كل لغز تحله يحتسب.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count على التوالي',
      many: '$count على التوالي',
      few: '$count على التوالي',
      two: '2 على التوالي',
      one: '1 على التوالي',
      zero: 'خطأ واحد ينهي المحاولة.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حللت $count لغز',
      many: 'حللت $count لغزًا',
      few: 'حللت $count ألغاز',
      two: 'حللت لغزين',
      one: 'حللت لغزًا واحدًا',
      zero: 'لم تحل شيئًا هذه المرة',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'هذه أفضل محاولة لك حتى الآن.';

  @override
  String runBest(int best) {
    return 'أفضل نتيجة لك $best.';
  }

  @override
  String get puzzlesDone => 'كان هذا آخر لغز';

  @override
  String get endings => 'النهايات';

  @override
  String get endingsExplained => 'العبها حتى آخرها ضد الحاسوب، الذي يدافع بأفضل ما يستطيع.';

  @override
  String endingsDone(int done, int total) {
    return 'المنجز: $done من $total';
  }

  @override
  String get endingWin => 'اكسبها';

  @override
  String get endingDraw => 'حافظ على التعادل';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'فزت في $moves نقلة',
      many: 'فزت في $moves نقلة',
      few: 'فزت في $moves نقلات',
      two: 'فزت في نقلتين',
      one: 'فزت في نقلة واحدة',
      zero: 'فزت دون نقلات',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'حافظت على التعادل';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'التكتيك',
      'mates': 'المات',
      'attack': 'الهجوم',
      'pawns': 'البيادق',
      'other': 'النهايات',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'خذ القطعة المجانية',
      'fork': 'الشوكة',
      'pin': 'التثبيت',
      'skewer': 'السيخ',
      'discoveredAttack': 'الهجوم المكشوف',
      'discoveredCheck': 'الكش المكشوف',
      'doubleCheck': 'الكش المزدوج',
      'capturingDefender': 'أخذ المدافع',
      'deflection': 'إبعاد المدافع',
      'attraction': 'استدراج قطعة إلى مربع سيئ',
      'interference': 'قطع خط الدفاع',
      'clearance': 'إخلاء الطريق',
      'xRayAttack': 'الهجوم عبر قطعة',
      'intermezzo': 'النقلة البينية',
      'trappedPiece': 'حبس قطعة',
      'sacrifice': 'التضحية',
      'quietMove': 'النقلة الهادئة',
      'defensiveMove': 'ابحث عن الدفاع',
      'mateIn1': 'مات في نقلة',
      'mateIn2': 'مات في نقلتين',
      'mateIn3': 'مات في 3 نقلات',
      'mateIn4': 'مات في 4 نقلات',
      'backRankMate': 'مات الصف الأخير',
      'smotheredMate': 'المات المخنوق',
      'operaMate': 'مات الأوبرا',
      'anastasiaMate': 'مات أناستاسيا',
      'arabianMate': 'المات العربي',
      'bodenMate': 'مات بودن',
      'hookMate': 'مات الخطاف',
      'epauletteMate': 'مات الكتفيات',
      'dovetailMate': 'مات ذيل الحمامة',
      'swallowstailMate': 'مات ذيل السنونو',
      'pillsburysMate': 'مات بيلسبري',
      'morphysMate': 'مات مورفي',
      'doubleBishopMate': 'مات الفيلين',
      'blindSwineMate': 'الرخان على الصف السابع',
      'kingsideAttack': 'الهجوم على جناح الملك',
      'queensideAttack': 'الهجوم على جناح الوزير',
      'exposedKing': 'الملك المكشوف',
      'attackingF2F7': 'الهجوم على f2 أو f7',
      'advancedPawn': 'البيدق المتقدم جدًا',
      'promotion': 'الترقية',
      'underPromotion': 'الترقية إلى غير الوزير',
      'enPassant': 'الأخذ بالمرور',
      'pawnEndgame': 'نهايات البيادق',
      'rookEndgame': 'نهايات الرخاخ',
      'queenEndgame': 'نهايات الوزراء',
      'queenRookEndgame': 'نهايات الوزير والرخ',
      'bishopEndgame': 'نهايات الفيلة',
      'knightEndgame': 'نهايات الأحصنة',
      'other': 'لم تبق نقلة جيدة',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'كان الجواب ⁨$move⁩. يعود اللغز غدًا.';
  }

  @override
  String get puzzleStormMiss => 'هذا يكلفك عشر ثوان.';

  @override
  String puzzleThemesWere(String themes) {
    return 'المواضيع: ⁨$themes⁩.';
  }

  @override
  String get skip => 'تخطي';

  @override
  String get welcomeExplained =>
      'افتتاحيات ودروس وألغاز ومباريات ضد الحاسوب. كل شيء على جهازك ويعمل دون اتصال.';

  @override
  String get cannotRead => 'تعذرت قراءة شيء ما';

  @override
  String get cannotReadExplained =>
      'لم يفتح تقدمك أو الدروس. لم يحذف شيء. حاول مرة أخرى، وإن لم ينفع ذلك فأغلق التطبيق وافتحه من جديد.';

  @override
  String playItAgain(String move) {
    return 'نقلتك ⁨$move⁩ لم تفحص ولا تحتسب. العبها من جديد، أو جرب نقلة أخرى.';
  }

  @override
  String get howMuchChess => 'ما مقدار معرفتك بالشطرنج؟';

  @override
  String get experienceNone => 'الشطرنج جديد عليّ';

  @override
  String get experienceNoneAbout => 'ابدأ بطريقة حركة القطع.';

  @override
  String get experienceRules => 'أعرف القواعد';

  @override
  String get experienceRulesAbout => 'ألعب من حين لآخر.';

  @override
  String get experienceClub => 'ألعب كثيرًا';

  @override
  String get experienceClubAbout => 'أعرف بعض الافتتاحيات والتكتيكات الشائعة.';

  @override
  String get experienceAdvanced => 'ألعب في البطولات';

  @override
  String get experienceAdvancedAbout => 'أبحث عن العمق.';

  @override
  String get whatDoYouWant => 'ما أكثر ما تريده؟';

  @override
  String get goalAll => 'قليل من كل شيء';

  @override
  String get goalAllAbout => 'الافتتاحيات والدروس والألغاز بالتناوب.';

  @override
  String get goalOpenings => 'تعلم الافتتاحيات';

  @override
  String get goalOpeningsAbout => 'خط جديد في معظم الأيام.';

  @override
  String get goalSkills => 'اللعب بشكل أفضل';

  @override
  String get goalSkillsAbout => 'التكتيك والخطط والنهايات قبل الافتتاحيات.';

  @override
  String get howLongEachDay => 'كم من الوقت تريد أن تتدرب كل يوم؟';

  @override
  String get howLongEachDayAbout =>
      'القليل كل يوم أفضل من الكثير مرة في الأسبوع. يمكنك تغيير ذلك في أي وقت.';

  @override
  String minutesADay(int minutes) {
    return '$minutes د';
  }

  @override
  String get threeOpenings => 'ثلاث افتتاحيات لكل مباراة';

  @override
  String get threeOpeningsAbout => 'هذه تناسبك في البداية. غير أيًا منها الآن أو لاحقًا.';

  @override
  String get asWhite => 'بالأبيض';

  @override
  String get againstE4 => 'بالأسود ضد 1. e4';

  @override
  String get againstD4 => 'بالأسود ضد 1. d4';

  @override
  String get learnThese => 'تعلم هذه';

  @override
  String get findYourLevel => 'اعرف مستواك';

  @override
  String get findYourLevelAbout =>
      'اثنا عشر لغزًا تزداد صعوبة أو سهولة مع كل إجابة. وهي تحدد الدروس والألغاز والخصوم الذين تبدأ بهم. يستغرق ذلك نحو خمس دقائق.';

  @override
  String get findYourLevelShort => 'اثنا عشر لغزًا، نحو خمس دقائق';

  @override
  String solveTwelve(int count) {
    return 'حل $count لغزًا';
  }

  @override
  String get withoutTheTest => 'ابدأ دون الاختبار';

  @override
  String get iDoNotKnow => 'لا أعرف';

  @override
  String get testGoesOn => 'إلى التالي.';

  @override
  String levelFound(int rating) {
    return 'تصنيفك في الألغاز نحو $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'تبدأ دروسك وألغازك من هناك. وضد الحاسوب، يناسبك المستوى $level.';
  }

  @override
  String get startWithOneLesson => 'ابدأ بدرس واحد';

  @override
  String get firstLessonExplained => 'يستغرق بضع دقائق، وتحرك القطع بنفسك.';

  @override
  String get stepLesson => 'خذ درسًا';

  @override
  String get stepLessonDone => 'انتهى الدرس';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حل $count لغز',
      many: 'حل $count لغزًا',
      few: 'حل $count ألغاز',
      two: 'حل لغزين',
      one: 'حل لغزًا واحدًا',
      zero: 'لا ألغاز',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'تم حل الألغاز';

  @override
  String get tabAnalyse => 'التحليل';

  @override
  String get newAnalysis => 'ابدأ من النقلة الأولى';

  @override
  String get setUpPosition => 'إعداد وضع';

  @override
  String get setUpPositionAbout => 'ضع القطع حيث تريد';

  @override
  String get pasteGame => 'لصق مباراة أو وضع';

  @override
  String get pasteGameAbout => 'PGN وFEN، من أي تطبيق شطرنج';

  @override
  String get yourAnalyses => 'تحليلاتك';

  @override
  String get noAnalyses => 'افحص أي وضع بالمحرك والإحصاءات. ما تجربه يحفظ هنا.';

  @override
  String get anAnalysis => 'تحليل';

  @override
  String get panelMoves => 'النقلات';

  @override
  String get panelEngine => 'المحرك';

  @override
  String get panelOpenings => 'الافتتاحيات';

  @override
  String get noMovesYet => 'العب النقلات على الرقعة. وإذا رجعت ولعبت نقلة أخرى، تصبح تفريعة.';

  @override
  String editMove(String move) {
    return 'التعليق على ⁨$move⁩';
  }

  @override
  String get comment => 'تعليق';

  @override
  String get moveSign => 'العلامة';

  @override
  String get noSign => 'بلا';

  @override
  String get save => 'حفظ';

  @override
  String get makeMainLine => 'اجعله الخط الرئيسي';

  @override
  String get deleteFromHere => 'الحذف من هنا فصاعدًا';

  @override
  String get moreActions => 'المزيد';

  @override
  String get renameAnalysis => 'إعادة تسمية';

  @override
  String get nameOfAnalysis => 'الاسم';

  @override
  String get copyPosition => 'نسخ الوضع';

  @override
  String get copyMoves => 'نسخ النقلات';

  @override
  String get copied => 'تم النسخ';

  @override
  String get deleteAnalysis => 'حذف هذا التحليل';

  @override
  String get deleteAnalysisQuestion => 'هل تريد حذف هذا التحليل مع كل نقلاته؟';

  @override
  String get analysisUnreadable => 'لم يعد من الممكن قراءة هذا التحليل. هل تريد حذفه؟';

  @override
  String get delete => 'حذف';

  @override
  String engineThinks(int depth) {
    return 'يفكر، العمق $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'العمق $depth';
  }

  @override
  String get engineStarts => 'جار التشغيل';

  @override
  String get engineOff => 'متوقف';

  @override
  String get engineStuck => 'إنه لا يرد.';

  @override
  String get goDeeper => 'فحص أعمق';

  @override
  String get linesShown => 'الخطوط';

  @override
  String get showThreat => 'أظهر ما يهدد به الطرف الآخر';

  @override
  String get evalEqual => 'متعادل تقريبًا';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    String _temp2 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    String _temp3 = intl.Intl.selectLogic(degree, {
      'slightly': '$_temp0 أفضل قليلًا',
      'clearly': '$_temp1 أفضل بوضوح',
      'other': '$_temp2 فائز',
    });
    return '$_temp3';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return '$_temp0: مات في $count';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return '$_temp0 يفوز';
  }

  @override
  String get evalDraw => 'تعادل';

  @override
  String get evalExact => 'مع هذا العدد القليل من القطع، النتيجة مؤكدة.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'كش مات. فاز $_temp0.';
  }

  @override
  String get gameOverDraw => 'انتهت المباراة: تعادل.';

  @override
  String get allPlayers => 'كل اللاعبين';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'لاعبون دون 1200',
      'from1200': 'لاعبون من 1200 إلى 1599',
      'from1600': 'لاعبون من 1600 إلى 1999',
      'other': 'لاعبون من 2000',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'مباريات مَن';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString مباراة',
      many: '$countString مباراة',
      few: '$countString مباريات',
      two: 'مباراتان',
      one: 'مباراة واحدة',
      zero: 'لا مباريات',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'فاز الأبيض $white%، وتعادل $draws%، وفاز الأسود $black%';
  }

  @override
  String get gamesRunOut => 'المباريات التي تصل إلى هذا الوضع قليلة جدًا. المحرك يقترح:';

  @override
  String get inYourOwnLines => 'في خطوطك الخاصة';

  @override
  String inYourOpening(String course) {
    return 'في دورتك: ⁨$course⁩';
  }

  @override
  String get noGamesForSetup => 'لا توجد إحصاءات للأوضاع التي تعدها بنفسك. المحرك يقترح:';

  @override
  String get analyseThis => 'تحليل';

  @override
  String get whoMoves => 'على من الدور';

  @override
  String get mayCastle => 'حق التبييت الباقي';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return '$_temp0، جناح الملك';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return '$_temp0، جناح الوزير';
  }

  @override
  String get firstPosition => 'وضع البداية';

  @override
  String get clearBoard => 'رقعة فارغة';

  @override
  String get eraser => 'إزالة القطع';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'بيدق',
      'knight': 'حصان',
      'bishop': 'فيل',
      'rook': 'رخ',
      'queen': 'وزير',
      'other': 'ملك',
    });
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'أبيض', 'other': 'أسود'});
    return '$_temp0 $_temp1';
  }

  @override
  String get analysePosition => 'تحليل هذا الوضع';

  @override
  String get setupNeedsKings => 'يحتاج كل طرف إلى ملك واحد.';

  @override
  String get setupPawns => 'لا يمكن أن تقف البيادق على الصف الأول أو الأخير.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return '$_temp0 في كش، لذا الدور على $_temp1.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'لدى $_temp0 أكثر من ثمانية بيادق.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'لدى $_temp0 قطع أكثر مما تسمح به المباراة. كل وزير أو رخ أو فيل أو حصان إضافي كان بيدقًا، فأزل بيدقًا مقابله.';
  }

  @override
  String get setupOver => 'المباراة منتهية بالفعل في هذا الوضع.';

  @override
  String get setupImpossible => 'لا يمكن أن ينشأ هذا الوضع في مباراة.';

  @override
  String get pasteFromClipboard => 'لصق';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'فتح';

  @override
  String get readingText => 'جار القراءة';

  @override
  String get cannotReadGame => 'تعذرت قراءة أي مباراة أو وضع من هذا النص.';

  @override
  String get partlyRead => 'بعض النقلات غير مناسبة فتم تجاهلها.';

  @override
  String severalGames(int count) {
    return 'عدد المباريات: $count. اختر واحدة.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '⁨$white⁩ ضد ⁨$black⁩';
  }

  @override
  String gameNumber(int number) {
    return 'المباراة $number';
  }

  @override
  String get underOnePercent => 'أقل من 1%';

  @override
  String get newAnalysisAbout => 'رقعة خالية لأي افتتاح';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'الجهاز ساخن، لذا يأخذ المحرك وقته.',
      'warm': 'الجهاز دافئ، لذا يأخذ المحرك وقته.',
      'saving': 'الجهاز يوفر الطاقة، لذا يأخذ المحرك وقته.',
      'busy': 'الجهاز مشغول، لذا يأخذ المحرك وقته.',
      'other': 'البطارية ضعيفة، لذا يأخذ المحرك وقته.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'خطوطك بالأبيض',
      'other': 'خطوطك بالأسود',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout => 'خطوط أضفتها بنفسك. تعود للمراجعة مثل غيرها.';

  @override
  String get learnMoves => 'تعلم هذه النقلات';

  @override
  String get whichLines => 'أي النقلات';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'كل الخطوط وعددها $count',
      many: 'كل الخطوط وعددها $count',
      few: 'كل الخطوط وعددها $count',
      two: 'الخطان كلاهما',
      one: 'الخط كله',
      zero: 'الخط كله',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts => 'حين تكون لديك نقلتان في وضع واحد، تتعلم الأولى فقط.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'للأبيض', 'other': 'للأسود'});
    return 'لا توجد فيه أي نقلة $_temp0.';
  }

  @override
  String get nameOfLine => 'اسم الخط';

  @override
  String get addToMyLines => 'إضافة إلى خطوطي';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أضيف $count خط. تجدها في الافتتاحيات.',
      many: 'أضيف $count خطًا. تجدها في الافتتاحيات.',
      few: 'أضيفت $count خطوط. تجدها في الافتتاحيات.',
      two: 'أضيف خطان. تجدهما في الافتتاحيات.',
      one: 'أضيف خط واحد. تجده في الافتتاحيات.',
      zero: 'هذه الخطوط لديك بالفعل.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '⁨$title⁩، ⁨$move⁩';
  }

  @override
  String get ownIdea => 'أنت أضفت هذا الخط. شاهد النقلات أولًا، ثم العبها من الذاكرة.';

  @override
  String get ownMove => 'أنت اخترت هذه النقلة.';

  @override
  String get endOfLine => 'هذا هو الخط كله';

  @override
  String get deleteLine => 'حذف هذا الخط';

  @override
  String get deleteLineQuestion =>
      'هل تريد حذف هذا الخط؟ النقلات التي تشترك فيها خطوط أخرى تبقى للمراجعة.';

  @override
  String get upToHere => 'حتى النقلة التي على الرقعة';

  @override
  String get yourLine => 'خطك';

  @override
  String branchesAfter(String move) {
    return 'يتفرع بعد ⁨$move⁩';
  }

  @override
  String lineOptions(String title) {
    return '⁨$title⁩، خيارات';
  }

  @override
  String get learnThisLine => 'تعلم هذا الخط';

  @override
  String coverageNow(int percent) {
    return 'لديك رد على $percent% مما يلعبه الناس في النقلات الخمس الأولى.';
  }

  @override
  String coverageLater(int percent) {
    return 'حين تعرف كل خطوط افتتاحياتك، ستصبح النسبة $percent%.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'ردودك بالأبيض',
      'other': 'ردودك بالأسود',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'محسوبة من مباريات ⁨$players⁩.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'لاعبين دون 1200',
      'from1200': 'لاعبين من 1200 إلى 1599',
      'from1600': 'لاعبين من 1600 إلى 1999',
      'from2000': 'لاعبين من 2000',
      'other': 'لاعبين من كل المستويات',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'حيث لا رد لديك بعد';

  @override
  String get gapsNone => 'لديك رد على كل ما يلعبه الناس هنا تقريبًا.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent مباراة من كل 100',
      many: '$percent مباراة من كل 100',
      few: '$percent مباريات من كل 100',
      two: 'مباراتان من كل 100',
      one: 'مباراة من كل 100',
      zero: 'أقل من مباراة من كل 100',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لا افتتاحيات',
    );
    return '1. e4 e5: $_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لا افتتاحيات',
    );
    return '1. e4 وردود أخرى: $_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لا افتتاحيات',
    );
    return '1. d4: $_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لا افتتاحيات',
    );
    return 'نقلات أولى أخرى: $_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لا افتتاحيات',
    );
    return 'ضد 1. e4: $_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لا افتتاحيات',
    );
    return 'ضد 1. e4، الصقلي: $_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لا افتتاحيات',
    );
    return 'ضد 1. d4: $_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لا افتتاحيات',
    );
    return 'ضد نقلات أولى أخرى: $_temp0';
  }

  @override
  String get puzzlesHere => 'ألغاز من هذا الافتتاح';

  @override
  String get moveHere => 'يمكن للقطعة التي اخترتها أن تذهب إلى هنا';

  @override
  String squareEmpty(String square) {
    return '⁨$square⁩، فارغ';
  }

  @override
  String squareWith(String square, String piece) {
    return '⁨$square⁩، ⁨$piece⁩';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '⁨$piece⁩ من ⁨$from⁩ إلى ⁨$to⁩';
  }

  @override
  String get typeMove => 'كتابة نقلة';

  @override
  String get typeSquare => 'كتابة مربع';

  @override
  String get typeMoveHow => 'اكتبها كما تحب: Nf3 أو e2e4 أو حصان f3 أو O-O.';

  @override
  String get typeSquareHow => 'حرف من a إلى h ورقم من 1 إلى 8، مثل e4.';

  @override
  String get typedNoMove => 'هذه ليست نقلة هنا، أو يمكن لأكثر من قطعة أن تلعبها.';

  @override
  String get typedNoSquare => 'هذا ليس مربعًا.';

  @override
  String get playIt => 'العبها';

  @override
  String get tapIt => 'اختره';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'بيدق',
      'knight': 'حصان',
      'bishop': 'فيل',
      'rook': 'رخ',
      'queen': 'وزير',
      'other': 'ملك',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '⁨$square⁩، محدد';
  }

  @override
  String squareStar(String square) {
    return '⁨$square⁩، عليه نجمة';
  }

  @override
  String get settingsLearning => 'التعلم';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '⁨$goal⁩، ⁨$minutes⁩ يوميًا';
  }

  @override
  String get settingsOpenings => 'الافتتاحيات التي تتعلمها';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count افتتاح',
      many: '$count افتتاحًا',
      few: '$count افتتاحيات',
      two: 'افتتاحان',
      one: 'افتتاح واحد',
      zero: 'لم يختر شيء',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'الرقعة والمظهر';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get languageOfPhone => 'لغة الهاتف';

  @override
  String get languageMoves =>
      'تكتب النقلات بالطريقة نفسها في كل اللغات: K للملك، وQ للوزير، وR للرخ، وB للفيل، وN للحصان.';

  @override
  String get settingsSound => 'الصوت والإدخال';

  @override
  String get settingsAbout => 'عن Tabiya';

  @override
  String get boardColour => 'الرقعة';

  @override
  String get boardSlate => 'رمادي مزرق';

  @override
  String get boardGreen => 'أخضر';

  @override
  String get boardWood => 'خشبي';

  @override
  String get boardGrey => 'رمادي';

  @override
  String get pieceSet => 'القطع';

  @override
  String get piecesCburnett => 'كلاسيكي';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'مستدير';

  @override
  String get piecesFantasy => 'خيالي';

  @override
  String get moveSpeed => 'سرعة حركة القطع';

  @override
  String get speedStill => 'فورية';

  @override
  String get speedFast => 'سريعة';

  @override
  String get speedNormal => 'عادية';

  @override
  String get speedSlow => 'بطيئة';

  @override
  String get showCoordinates => 'الحروف والأرقام على الرقعة';

  @override
  String get appTheme => 'فاتح أم داكن';

  @override
  String get themeSystem => 'مثل الجهاز';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get playSounds => 'الأصوات';

  @override
  String get playSoundsAbout => 'النقلات والأخذ والكش. صامتة حين يكون الجهاز صامتًا.';

  @override
  String get vibrateSetting => 'الاهتزاز';

  @override
  String get vibrateAbout => 'نقرة خفيفة للنقلة، وأقوى للخطأ.';

  @override
  String get typeMovesSetting => 'كتابة النقلات';

  @override
  String get typeMovesAbout =>
      'يظهر زر لوحة المفاتيح عند كل رقعة. ومع قارئ الشاشة يكون موجودًا دائمًا.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {
      'true': 'الأصوات مفعلة',
      'other': 'الأصوات متوقفة',
    });
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'الاهتزاز مفعل',
      'other': 'الاهتزاز متوقف',
    });
    return '$_temp0، $_temp1';
  }

  @override
  String get aboutText =>
      'يعلم Tabiya الشطرنج دون اتصال أو حساب أو إعلانات. ولا يرسل ما تفعله إلى أحد.';

  @override
  String get aboutFree =>
      'إنه برنامج حر تحت رخصة GNU العمومية، الإصدار 3. يمكنك استخدامه ودراسته وتغييره وتمريره إلى غيرك.';

  @override
  String versionNumber(String version) {
    return 'الإصدار ⁨$version⁩';
  }

  @override
  String get yourProgress => 'تقدمك';

  @override
  String get progressOpenings => 'الافتتاحيات في ذاكرتك';

  @override
  String get progressOpeningsAbout => 'مدى معرفتك بنقلات كل افتتاح.';

  @override
  String get memoryUnseen => 'لم تتعلم بعد';

  @override
  String get memoryLearning => 'جديدة';

  @override
  String get memoryFamiliar => 'مألوفة';

  @override
  String get memorySolid => 'متقنة';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '⁨$opening⁩: نقلات متقنة $solid، مألوفة $familiar، جديدة $learning، لم تتعلم بعد $unseen';
  }

  @override
  String movesKnown(int known, int all) {
    return '$known من $all من النقلات';
  }

  @override
  String get progressReviews => 'المراجعات القادمة';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقلة مستحقة في الأيام السبعة القادمة.',
      many: '$count نقلة مستحقة في الأيام السبعة القادمة.',
      few: '$count نقلات مستحقة في الأيام السبعة القادمة.',
      two: 'نقلتان مستحقتان في الأيام السبعة القادمة.',
      one: 'نقلة واحدة مستحقة في الأيام السبعة القادمة.',
      zero: 'لا شيء مستحق في الأيام السبعة القادمة.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقلة',
      many: '$count نقلة',
      few: '$count نقلات',
      two: 'نقلتان',
      one: 'نقلة واحدة',
      zero: 'لا نقلات',
    );
    return '⁨$day⁩: $_temp0';
  }

  @override
  String get progressGames => 'ضد الحاسوب';

  @override
  String get progressPuzzles => 'الألغاز';

  @override
  String ratingFrom(int before, String date) {
    return '$before في ⁨$date⁩';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '⁨$name⁩: من $before في ⁨$date⁩ إلى $now';
  }

  @override
  String get progressWeak => 'مواضيع تحتاج إلى عمل';

  @override
  String get progressWeakAbout => 'نتائجك فيها أضعف من بقية ألغازك.';

  @override
  String themeSolved(int solved, int tried) {
    return 'المحلول: $solved من $tried';
  }

  @override
  String get progressMilestones => 'محطات في طريقك';

  @override
  String get milestoneFirstLine => 'أول خط تحفظه عن ظهر قلب';

  @override
  String get milestoneFirstLesson => 'الدرس الأول';

  @override
  String milestoneGroup(String group) {
    return 'كل دروس ⁨$group⁩';
  }

  @override
  String milestoneOpening(String opening) {
    return '⁨$opening⁩ بالكامل';
  }

  @override
  String milestoneLevel(int level) {
    return 'هزمت المستوى $level';
  }

  @override
  String milestonePuzzles(int count) {
    return 'الألغاز المحلولة: $count';
  }

  @override
  String milestoneDays(int count) {
    return 'أيام التدريب: $count';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done من $total';
  }

  @override
  String milestonesAll(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get nextStations => 'التالية';

  @override
  String get reminders => 'التذكيرات';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'حوالي ⁨$time⁩', 'other': 'متوقفة'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'ذكرني بالمراجعة';

  @override
  String get remindMeAbout =>
      'في الأيام التي تنتظرك فيها نقلات. وتتوقف التذكيرات بعد أسبوعين دون تدريب.';

  @override
  String get remindAt => 'في أي وقت تقريبًا';

  @override
  String get remindersRefused =>
      'جهازك لا يسمح لتطبيق Tabiya بعرض الإشعارات. يمكنك السماح بها من إعداداته.';

  @override
  String get openPhoneSettings => 'فتح إعدادات الجهاز';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقلة بانتظارك',
      many: '$count نقلة بانتظارك',
      few: '$count نقلات بانتظارك',
      two: 'نقلتان بانتظارك',
      one: 'نقلة واحدة بانتظارك',
      zero: 'لا نقلات بانتظارك',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'المراجعة تستغرق نحو $minutes دقيقة.',
      many: 'المراجعة تستغرق نحو $minutes دقيقة.',
      few: 'المراجعة تستغرق نحو $minutes دقائق.',
      two: 'المراجعة تستغرق نحو دقيقتين.',
      one: 'المراجعة تستغرق نحو دقيقة.',
      zero: 'المراجعة تستغرق أقل من دقيقة.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'هذا آخر تذكير حتى تفتح Tabiya من جديد.';

  @override
  String get yourData => 'بياناتك';

  @override
  String get yourDataAbout =>
      'ما تتعلمه محفوظ على هذا الجهاز، ولا يرسله Tabiya إلى أي مكان. احفظ نسخة من حين لآخر، وقبل تغيير جهازك.';

  @override
  String get yourDataInBackup =>
      'إذا كان جهازك ينسخ بياناته احتياطيًا إلى iCloud أو حاسوب، فتلك النسخة تضمها أيضًا.';

  @override
  String get yourDataNow => 'حفظ نسخة أو استرجاعها';

  @override
  String get saveCopy => 'حفظ نسخة';

  @override
  String get saveCopyAbout => 'ملف واحد فيه كل تقدمك ومبارياتك وإعداداتك. وأنت تختار مكانه.';

  @override
  String get restoreCopy => 'استرجاع نسخة';

  @override
  String get restoreCopyAbout => 'اختر ملفًا حفظته من قبل.';

  @override
  String get copySaved => 'تم حفظ نسختك.';

  @override
  String get copyRestored => 'عادت نسختك.';

  @override
  String get copyIsOther => 'هذا الملف ليس نسخة من Tabiya.';

  @override
  String get copyIsDamaged => 'هذه النسخة تالفة ولا يمكن استخدامها. لم يتغير شيء.';

  @override
  String get copyIsNewer => 'هذه النسخة من إصدار أحدث من Tabiya. حدث التطبيق أولًا.';

  @override
  String get copyFailed =>
      'لم ينجح ذلك. تأكد من وجود مساحة فارغة كافية، ثم حاول مرة أخرى. لم يتغير شيء.';

  @override
  String get restoreQuestion => 'استرجاع هذه النسخة؟';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines خط',
      many: '$lines خطًا',
      few: '$lines خطوط',
      two: 'خطان',
      one: 'خط واحد',
      zero: 'لا خطوط',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons درس',
      many: '$lessons درسًا',
      few: '$lessons دروس',
      two: 'درسان',
      one: 'درس واحد',
      zero: 'لا دروس',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles لغز محلول',
      many: '$puzzles لغزًا محلولًا',
      few: '$puzzles ألغاز محلولة',
      two: 'لغزان محلولان',
      one: 'لغز محلول واحد',
      zero: 'لا ألغاز محلولة',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games مباراة منتهية',
      many: '$games مباراة منتهية',
      few: '$games مباريات منتهية',
      two: 'مباراتان منتهيتان',
      one: 'مباراة منتهية واحدة',
      zero: 'لا مباريات منتهية',
    );
    return 'تضم: $_temp0، $_temp1، $_temp2، $_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'آخر تدريب: ⁨$date⁩.';
  }

  @override
  String get restoreWarning => 'ستحل محل كل ما على هذا الجهاز، بما في ذلك إعداداتك.';

  @override
  String get replace => 'استرجاعها';

  @override
  String sourceAt(String address) {
    return 'الشيفرة المصدرية لهذا الإصدار على ⁨$address⁩';
  }

  @override
  String get otherReplies => 'ردود أخرى';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count رد للتعلم',
      many: 'بقي $count ردًا للتعلم',
      few: 'بقيت $count ردود للتعلم',
      two: 'بقي ردان للتعلم',
      one: 'بقي رد واحد للتعلم',
      zero: 'لم تبق ردود للتعلم',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'تعلمت كل الردود الأخرى';

  @override
  String get otherRepliesAbout =>
      'ما يمكن لخصمك أن يلعبه أيضًا في هذا الخط، وأفضل جواب لك عليه. الأجوبة التي تعلمتها تعود في المراجعات والاختبارات.';

  @override
  String get learnNextReply => 'تعلم الرد التالي';

  @override
  String replyTitle(String move) {
    return 'ماذا لو ⁨$move⁩؟';
  }

  @override
  String replyAfterMove(String move) {
    return 'بعد ⁨$move⁩';
  }

  @override
  String get replyAtStart => 'في النقلة الأولى';

  @override
  String replyInThisLine(String move) {
    return 'هذا الخط يرد على ⁨$move⁩.';
  }

  @override
  String replyShare(int percent) {
    return 'يلعبها $percent%';
  }

  @override
  String get replyRare => 'نادرة';

  @override
  String get replyBest => 'خيار المحرك الأول';

  @override
  String get replyMistake => 'خطأ';

  @override
  String get replyBlunder => 'خطأ فادح';

  @override
  String get replyFalls => 'تقع في فخ';

  @override
  String get replyTraps => 'تنصب فخًا';

  @override
  String replyTaught(String line) {
    return 'لها خط خاص: ⁨$line⁩';
  }

  @override
  String replyIdeaShare(int percent) {
    return 'يختار هذه النقلة $percent من كل 100 لاعب.';
  }

  @override
  String get replyIdeaRare => 'قلة من اللاعبين تختار هذه النقلة.';

  @override
  String get replyIdeaBest => 'إنها خيار المحرك الأول.';

  @override
  String get replyIdeaMistake => 'إنها خطأ، وسترى السبب الآن.';

  @override
  String get replyIdeaFalls => 'تأخذ شيئًا يبدو مجانيًا فقط.';

  @override
  String get replyIdeaTraps => 'الجواب البديهي هنا خاطئ، فانتبه.';

  @override
  String get replyIdeaSound => 'إنها نقلة سليمة، فجهز لها جوابًا.';

  @override
  String replyNot(String move, String text) {
    return 'لا تلعب ⁨$move⁩. ⁨$text⁩';
  }

  @override
  String replyStands(String evaluation) {
    return 'في نهاية هذا الخط: ⁨$evaluation⁩.';
  }

  @override
  String get replyMates => 'تنتهي بكش مات.';

  @override
  String get factSame => 'النقلة نفسها التي في الخط الذي تعرفه.';

  @override
  String get factTakesBack => 'استرداد.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return 'أخذ $_temp0 على ⁨$square⁩.';
  }

  @override
  String get factCheck => 'إعطاء كش.';

  @override
  String get factCastles => 'إيصال الملك إلى الأمان وإدخال رخ إلى اللعب.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'الوزير', 'other': 'الملك'});
    return 'تثبيت $_temp0 على ⁨$square⁩ أمام $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return 'الهجوم على $_temp0 على ⁨$square⁩.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return 'حماية $_temp0 على ⁨$square⁩.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return 'إبعاد $_temp0 عن الخطر.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return 'إدخال $_temp0 إلى اللعب.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'البيدق',
      'knight': 'الحصان',
      'bishop': 'الفيل',
      'rook': 'الرخ',
      'queen': 'الوزير',
      'other': 'الملك',
    });
    return 'إفساح المجال أمام $_temp0 على ⁨$square⁩.';
  }

  @override
  String factCentre(String square) {
    return 'منافسة على ⁨$square⁩ في المركز.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعلم $count رد آخر',
      many: 'تعلم $count ردًا آخر',
      few: 'تعلم $count ردود أخرى',
      two: 'تعلم ردين آخرين',
      one: 'تعلم ردًا آخر',
      zero: 'لا ردود أخرى',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'تعلمت الردود الأخرى';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'الأبيض', 'other': 'الأسود'});
    return 'خرج $_temp0 عن خطك بالنقلة ⁨$move⁩. يمكنك تعلم الجواب.';
  }

  @override
  String get learnReply => 'تعلم الجواب';

  @override
  String get unsoundNote =>
      'كلمة صادقة: هذا الجامبيت يخسر أمام أفضل الأجوبة. وهو يفوز بمباريات لأن العثور على تلك الأجوبة صعب.';

  @override
  String get unsoundTag => 'المحرك لا يثق به';
}
