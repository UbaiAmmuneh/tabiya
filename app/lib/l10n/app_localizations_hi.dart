// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class StringsHi extends Strings {
  StringsHi([String locale = 'hi']) : super(locale);

  @override
  String get close => 'बंद करें';

  @override
  String get tabToday => 'आज';

  @override
  String get tabOpenings => 'ओपनिंग';

  @override
  String get openingsUnreadable =>
      'ओपनिंग पढ़ी नहीं जा सकीं। ठीक करने के लिए ऐप दोबारा इंस्टॉल करें।';

  @override
  String get whenYouPlayWhite => 'जब आपके मोहरे सफ़ेद हों';

  @override
  String get whenYouPlayBlack => 'जब आपके मोहरे काले हों';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लाइनें',
      one: '1 लाइन',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return '$total में से $learned लाइनें सीखीं';
  }

  @override
  String get learnFirstLine => 'पहली लाइन सीखें';

  @override
  String get learnNextLine => 'अगली लाइन सीखें';

  @override
  String get tierStarter => 'शुरुआती लाइन';

  @override
  String get tierClub => 'क्लब लाइन';

  @override
  String get tierAdvanced => 'एडवांस लाइन';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, $move के बाद अलग';
  }

  @override
  String get lineLearned => 'सीखी हुई';

  @override
  String moveOf(int number, int total) {
    return 'चाल $number / $total';
  }

  @override
  String get chessBoard => 'शतरंज की बिसात';

  @override
  String get theIdea => 'मूल विचार';

  @override
  String get start => 'शुरू करें';

  @override
  String get whatNextInGame => 'बाज़ी में आगे क्या करें';

  @override
  String get threatsFirst =>
      'हमेशा पहले देखें कि सामने वाले की चाल किस पर हमला करती है। योजना बाद में।';

  @override
  String get allFromMemory => 'आपने हर चाल याद से चली।';

  @override
  String someFromMemory(int clean, int total) {
    return 'आपने $total में से $clean चालें बिना मदद के चलीं। बाकी जल्दी दोबारा आएँगी।';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move अच्छी है, पर इस लाइन की नहीं';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason इस लाइन वाली चाल ढूँढें।';
  }

  @override
  String isAMistake(String move) {
    return '$move यहाँ गलती है';
  }

  @override
  String theMoveIs(String move) {
    return 'सही चाल $move है';
  }

  @override
  String get notThatMove => 'यह चाल नहीं';

  @override
  String get tryAgain => 'सोचें कि पिछली चाल से क्या बदला, फिर दोबारा कोशिश करें।';

  @override
  String playMove(String move) {
    return '$move चलें';
  }

  @override
  String get watchOpeningMoves => 'ओपनिंग की चालें देखें';

  @override
  String rightMove(String move) {
    return 'सही: $move';
  }

  @override
  String get whereDoesPieceGo => 'निशान वाला मोहरा कहाँ जाता है?';

  @override
  String get yourMove => 'आपकी चाल';

  @override
  String whitePlayed(String move) {
    return 'सफ़ेद ने $move खेली।';
  }

  @override
  String blackPlayed(String move) {
    return 'काले ने $move खेली।';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'आपकी पिछली चाल, $move: $reason';
  }

  @override
  String get playFromStart => 'लाइन शुरू से खेलें।';

  @override
  String get showThePiece => 'मोहरा दिखाएँ';

  @override
  String get showTheMove => 'चाल दिखाएँ';

  @override
  String get practiseAgain => 'फिर अभ्यास करें';

  @override
  String get finish => 'पूरा करें';

  @override
  String get continueAction => 'आगे बढ़ें';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get startWithOneLine => 'एक लाइन से शुरू करें';

  @override
  String get firstDayExplained =>
      'आज कुछ चालें सीखें। भूलने से ठीक पहले वे दोहराने के लिए लौटेंगी।';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'आज लगभग $minutes मिनट',
      one: 'आज लगभग 1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'कभी भी रुकें और बाद में आगे जारी रखें।';

  @override
  String get doneForToday => 'आज का काम पूरा';

  @override
  String get doneExplained =>
      'आपकी चालें सही समय पर दोबारा आएँगी। ओपनिंग में जाकर कभी भी और सीखें।';

  @override
  String get startSession => 'शुरू करें';

  @override
  String get continueSession => 'जारी रखें';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालें दोहराएँ',
      one: '1 चाल दोहराएँ',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'दोहराने को कुछ नहीं बचा';

  @override
  String get stepNewLine => 'नई लाइन सीखें';

  @override
  String get stepNewLineDone => 'नई लाइन सीख ली';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सवालों के जवाब दें',
      one: '1 सवाल का जवाब दें',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'क्विज़ पूरा';

  @override
  String courseAndLine(String course, String line) {
    return '$course: $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन का अभ्यास',
      one: '1 दिन का अभ्यास',
      zero: 'सिलसिला शुरू करने के लिए आज अभ्यास करें',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'हफ़्ते में दो दिन आराम करने से सिलसिला नहीं टूटता।';

  @override
  String get practise => 'अभ्यास करें';

  @override
  String get quickQuiz => 'झटपट क्विज़';

  @override
  String get quickQuizExplained => 'आपकी लाइनों पर दस मिले-जुले सवाल';

  @override
  String get speedRun => 'स्पीड रन';

  @override
  String get speedRunExplained => 'एक मिनट, पहली चूक पर खत्म';

  @override
  String speedRunBest(int count) {
    return 'एक मिनट, पहली चूक पर खत्म। आपका सबसे अच्छा: $count';
  }

  @override
  String get weeklyExam => 'साप्ताहिक परीक्षा';

  @override
  String get weeklyExamExplained => 'आपकी सीखी हर चीज़ पर बीस सवाल';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'अगली बार $days दिन में',
      one: 'अगली बार कल',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'जो ओपनिंग सीखनी हैं';

  @override
  String get chooseOpeningsExplained =>
      'नई लाइनें इन्हीं से आती हैं। एक सफ़ेद से, एक 1. e4 के खिलाफ़ और एक 1. d4 के खिलाफ़: इतने में हर बाज़ी आ जाती है।';

  @override
  String get learning => 'सीखना जारी';

  @override
  String get addOpening => 'यह ओपनिंग सीखें';

  @override
  String get removeOpening => 'यह ओपनिंग सुझाना बंद करें';

  @override
  String get searchOpenings => 'सभी ओपनिंग खोजें';

  @override
  String get searchHint => 'नाम, कोड या चालें';

  @override
  String get clearSearch => 'मिटाएँ';

  @override
  String get noOpeningFound =>
      'कोई ओपनिंग नहीं मिली। नाम का हिस्सा, C50 जैसा कोड या e4 e5 जैसी चालें लिखें।';

  @override
  String openingCount(int count) {
    return 'सभी $count नाम वाली ओपनिंग';
  }

  @override
  String get back => 'एक चाल पीछे';

  @override
  String get forward => 'एक चाल आगे';

  @override
  String get whatPeoplePlay => 'यहाँ लोग क्या खेलते हैं';

  @override
  String get noStatistics => 'इस पोज़िशन तक बहुत कम बाज़ियाँ पहुँची हैं, कहना मुश्किल है।';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return '$course में सीखें';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालें दोहराएँ',
      one: '1 चाल दोहराएँ',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'क्विज़ लें';

  @override
  String get fromMemory => 'याद से खेलें';

  @override
  String get learnAgain => 'फिर से सीखें';

  @override
  String get punishLine => 'गलती की सज़ा दें';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काला'});
    return '$_temp0 $move की धमकी देता है। $text';
  }

  @override
  String allows(String move, String reply) {
    return '$move से $reply का मौका मिलता है।';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move से $reply और $count चालों में मात का मौका मिलता है।',
      one: '$move से $reply का मौका मिलता है, जो चेकमेट है।',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'यह भी अच्छी चाल है। इस लाइन वाली चाल ढूँढें।';

  @override
  String lookAgain(String move) {
    return '$move को फिर से देखें';
  }

  @override
  String questionOf(int number, int total) {
    return 'सवाल $number / $total';
  }

  @override
  String get askFindMove => 'आपकी चाल क्या होगी?';

  @override
  String get askCompleteLine => 'लाइन की बाकी चालें चलें';

  @override
  String get askBlindfold => 'चालें मन में चलाएँ, फिर अपनी चाल चलें';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद ने', 'other': 'काले ने'});
    return '$_temp0 गलती की है। सज़ा दें';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 की क्या धमकी है?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काला'});
    return 'वह चाल चलें जो अब $_temp0 चलना चाहेगा।';
  }

  @override
  String askWhy(String move) {
    return '$move क्यों?';
  }

  @override
  String get askName => 'यह कौन सी ओपनिंग है?';

  @override
  String get askPlan => 'यहाँ आपकी योजना क्या है?';

  @override
  String get askStructure => 'किस लाइन के अंत में प्यादे ऐसे होते हैं?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'आपका घोड़ा गायब है',
      'bishop': 'आपका ऊँट गायब है',
      'rook': 'आपका हाथी गायब है',
      'other': 'आपका वज़ीर गायब है',
    });
    return '$_temp0। उसकी जगह कहाँ है?';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'उसकी शुरुआत $square से हुई थी। $line में उसके खाने पर टैप करें।';
  }

  @override
  String askVerdict(String move) {
    return 'क्या यहाँ $move अच्छी है?';
  }

  @override
  String get askOrder => 'आपको दोनों चालें चलनी हैं। पहले कौन सी?';

  @override
  String get goodMove => 'अच्छी चाल';

  @override
  String get mistake => 'गलती';

  @override
  String get correct => 'सही';

  @override
  String get incorrect => 'पूरा सही नहीं';

  @override
  String theAnswerIs(String answer) {
    return 'जवाब है $answer।';
  }

  @override
  String isThreatened(String move, String text) {
    return 'धमकी $move की है। $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move अच्छी है। $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move यहाँ गलती है। $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return 'पहले $move। $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'उसका खाना $square है। $reason';
  }

  @override
  String alsoGood(String move) {
    return '$move भी अच्छी है, पर आपकी लाइन में कुछ और है।';
  }

  @override
  String get next => 'अगला';

  @override
  String get seeResult => 'नतीजा देखें';

  @override
  String quizResult(int correct, int total) {
    return '$total में से $correct सही';
  }

  @override
  String get allRight => 'हर जवाब सही।';

  @override
  String get worthAnotherLook => 'एक बार फिर देखने लायक';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चूक',
      one: '1 चूक',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'सवाल के प्रकार के हिसाब से';

  @override
  String scoreOf(int correct, int total) {
    return '$correct / $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालें मिलीं',
      one: '1 चाल मिली',
      zero: 'इस बार कोई चाल नहीं',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'अब तक आपका सबसे अच्छा रन $count है।';
  }

  @override
  String get speedNewBest => 'यह अब तक का आपका सबसे अच्छा रन है।';

  @override
  String secondsLeft(int seconds) {
    return '$seconds से॰';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'चाल ढूँढें',
      'completeLine': 'लाइन पूरी करें',
      'why': 'यह चाल क्यों',
      'nameOpening': 'ओपनिंग पहचानें',
      'plan': 'योजना ढूँढें',
      'punish': 'गलती की सज़ा दें',
      'threat': 'धमकी देखें',
      'structure': 'प्यादे पहचानें',
      'pieceHome': 'मोहरा रखें',
      'goodOrBad': 'अच्छी या बुरी',
      'moveOrder': 'चालों का क्रम',
      'other': 'आँख बंद करके',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'कितना अच्छा याद रखना है';

  @override
  String get recallExplained => 'ऊँचा लक्ष्य यानी ज़्यादा दोहराई और कम भूली हुई चालें।';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'कम दोहराई';

  @override
  String get recallNormal => 'सुझाया गया';

  @override
  String get recallHigh => 'ज़्यादा दोहराई';

  @override
  String get privacyPolicy => 'निजता नीति';

  @override
  String get helpAndContact => 'मदद और संपर्क';

  @override
  String get opensInBrowser => 'ब्राउज़र में खुलता है';

  @override
  String pageNotOpened(String address) {
    return 'यह पेज नहीं खुल सका। इसका पता है: $address';
  }

  @override
  String get licences => 'लाइसेंस और श्रेय';

  @override
  String get tabPlay => 'खेलें';

  @override
  String levelNumber(int number) {
    return 'स्तर $number';
  }

  @override
  String levelRating(int rating) {
    return 'लगभग $rating अंक।';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'यह नौसिखिए जैसी गलतियाँ करता है, और बहुत सारी।',
      'casual': 'यह सीधी-सादी धमकियाँ देख लेता है और बाकी चूक जाता है, जैसे आम लोग।',
      'club': 'यह क्लब खिलाड़ी की तरह खेलता है, गलतियों समेत।',
      'held': 'थोड़ा रोका हुआ इंजन। यह ज़्यादातर गलतियों की सज़ा देता है।',
      'other': 'बिना किसी रोक का इंजन, बस थोड़ी देर सोचता है।',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'आपने कोच के साथ इसे हराया है।';

  @override
  String get beaten => 'आपने इसे हराया है।';

  @override
  String get youPlay => 'आपका रंग';

  @override
  String get playWhite => 'सफ़ेद';

  @override
  String get playBlack => 'काला';

  @override
  String get playEither => 'कोई भी';

  @override
  String get helpTitle => 'मदद';

  @override
  String get withCoach => 'कोच के साथ';

  @override
  String get serious => 'गंभीर';

  @override
  String get coachExplained =>
      'कोच भारी गलती से पहले चेताता है, इशारे देता है और चाल वापस लेने देता है। बाज़ी रेटेड नहीं।';

  @override
  String get seriousUnrated =>
      'कोई मदद नहीं, चाल वापसी नहीं। बाज़ी रेटेड नहीं, क्योंकि यह पहली चाल से शुरू नहीं होती।';

  @override
  String get seriousExplained => 'कोई मदद नहीं, चाल वापसी नहीं। नतीजे से आपकी रेटिंग बदलती है।';

  @override
  String get clockTitle => 'घड़ी';

  @override
  String get noClock => 'बिना घड़ी';

  @override
  String get otherClock => 'अपना समय';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दोनों को $count मिनट',
      one: 'दोनों को 1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर चाल के बाद $count सेकंड जुड़ते हैं',
      one: 'हर चाल के बाद 1 सेकंड जुड़ता है',
      zero: 'चाल के बाद कुछ नहीं जुड़ता',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'यही घड़ी रखें';

  @override
  String clockMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes मिनट + $seconds से॰';
  }

  @override
  String get openingTitle => 'ओपनिंग';

  @override
  String get anyOpening => 'कोई भी ओपनिंग';

  @override
  String get rehearseExplained =>
      'कंप्यूटर ओपनिंग को लोगों की तरह खेलता है, फिर अपने आप आगे खेलता है।';

  @override
  String get startPosition => 'आपकी अपनी पोज़िशन';

  @override
  String get pastePosition => 'पोज़िशन पेस्ट करें';

  @override
  String get pasteExplained =>
      'FEN में पोज़िशन पेस्ट करें, यह एक लाइन वाला फ़ॉर्मैट है जो शतरंज के प्रोग्राम इस्तेमाल करते हैं।';

  @override
  String get positionInvalid => 'इस पोज़िशन से बाज़ी शुरू नहीं हो सकती।';

  @override
  String get usePosition => 'यही पोज़िशन रखें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get startGame => 'बाज़ी शुरू करें';

  @override
  String get carryOn => 'जारी रखें';

  @override
  String moveNumber(int move) {
    return 'चाल $move';
  }

  @override
  String get twoPlayers => 'दो खिलाड़ी';

  @override
  String get twoPlayersExplained => 'इसी डिवाइस पर बारी-बारी से खेलें।';

  @override
  String get yourGames => 'आपकी बाज़ियाँ';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पूरी बाज़ियाँ।',
      one: '1 पूरी बाज़ी।',
      zero: 'अभी कोई बाज़ी पूरी नहीं।',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'आपकी गलतियाँ';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपकी बाज़ियों से हल करने को $count पोज़िशन।',
      one: 'आपकी बाज़ियों से हल करने को 1 पोज़िशन।',
      zero: 'अभी हल करने को कुछ नहीं।',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'आपकी रेटिंग: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और गंभीर बाज़ियों के बाद यह स्थिर होगी।',
      one: '1 और गंभीर बाज़ी के बाद यह स्थिर होगी।',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'स्तर $number सोच रहा है';
  }

  @override
  String coachLooking(String move) {
    return 'कोच $move देख रहा है';
  }

  @override
  String get inCheck => 'आपको चेक है।';

  @override
  String get makeFirstMove => 'पहली चाल चलें।';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 की चाल';
  }

  @override
  String get earlierPosition => 'पहले की पोज़िशन';

  @override
  String get earlierPositionExplained => 'आगे खेलने के लिए आखिरी चाल तक जाएँ।';

  @override
  String somethingBetter(String move) {
    return '$move से बेहतर कुछ है';
  }

  @override
  String get wouldBeDraw => 'इससे बाज़ी ड्रॉ पर खत्म हो जाएगी।';

  @override
  String get lookAgainExplained => 'इसे वापस लेकर और मज़बूत चाल ढूँढें, या आगे खेलें।';

  @override
  String strongAnswer(String reply) {
    return 'मज़बूत जवाब $reply है।';
  }

  @override
  String get takeItBack => 'चाल वापस लें';

  @override
  String get playAnyway => 'फिर भी चलें';

  @override
  String ownLinePlays(String move) {
    return 'आपकी अपनी लाइन में यहाँ $move है';
  }

  @override
  String coursePlays(String course, String move) {
    return '$course में यहाँ $move खेली जाती है';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'सफ़ेद की $move',
      'other': 'काले की $move',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'नई बाज़ी';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move से $count चालों में मात पक्की है।',
      one: '$move चेकमेट है।',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$move से $square का $_temp0 मुफ़्त में मिलता है।';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$move से $square का $_temp0 हाथ आता है।';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(lost, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$move से खोए $_temp0 के बदले एक $_temp1 वापस मिलता है।';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(given, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$move से एक $_temp0 के बदले एक $_temp1 मिलता है।';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$move एक साथ $_temp0 और $_temp1 पर हमला करती है, और $_temp2 हाथ आता है।';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'घोड़ों',
      'bishop': 'ऊँटों',
      'rook': 'हाथियों',
      'other': 'वज़ीरों',
    });
    return '$move एक साथ दो $_temp0 पर हमला करती है, और एक हाथ आता है।';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$move $_temp0 को $_temp1 के सामने पिन करती है, और वह हाथ आ जाता है।';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$move $_temp0 पर हमला करती है। उसके हटते ही पीछे का $_temp1 मारा जाता है।';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'वज़ीर की तरफ़ देखें।',
      'kingside': 'राजा की तरफ़ देखें।',
      'other': 'सेंटर देखें।',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'निशान वाला मोहरा चलें।';

  @override
  String get hintMove => 'निशान वाली चाल चलें।';

  @override
  String get hint => 'इशारा';

  @override
  String get takeBack => 'वापस लें';

  @override
  String get gameMenu => 'और';

  @override
  String get resign => 'हार मानें';

  @override
  String get resignQuestion => 'क्या यह बाज़ी छोड़नी है?';

  @override
  String get offerDraw => 'ड्रॉ पेश करें';

  @override
  String get agreeDraw => 'ड्रॉ पर सहमत हों';

  @override
  String drawDeclined(int number) {
    return 'स्तर $number ड्रॉ नहीं चाहता और खेल जारी रखता है।';
  }

  @override
  String get turnBoard => 'बिसात घुमाएँ';

  @override
  String get turnEveryMove => 'हर चाल के बाद बिसात घुमाएँ';

  @override
  String get engineFailed => 'कंप्यूटर ने जवाब नहीं दिया';

  @override
  String get engineFailedExplained =>
      'आपकी बाज़ी सेव है। दोबारा कोशिश करें, या बंद करके बाद में जारी रखें।';

  @override
  String get askAgain => 'दोबारा कोशिश करें';

  @override
  String get youWon => 'आपकी जीत';

  @override
  String get youLost => 'आपकी हार';

  @override
  String get draw => 'ड्रॉ';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 की जीत';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'चेकमेट।',
      'stalemate': 'स्टेलमेट: नियम के अनुसार कोई चाल नहीं, और राजा पर चेक नहीं।',
      'insufficientMaterial': 'किसी के पास मात देने लायक मोहरे नहीं बचे।',
      'repetition': 'वही पोज़िशन तीसरी बार आ गई।',
      'fiftyMoves': 'पचास चालों तक न कोई मोहरा मरा, न कोई प्यादा चला।',
      'timeout': 'समय खत्म।',
      'resignation': 'सामने वाले ने हार मान ली।',
      'other': 'दोनों सहमत हुए।',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'आपने हार मान ली।';

  @override
  String get timeoutDraw => 'समय खत्म हुआ, पर सामने वाला कभी मात नहीं दे सकता था।';

  @override
  String ratingChanged(int before, int after) {
    return 'आपकी रेटिंग $before से $after हो गई।';
  }

  @override
  String get reviewGame => 'बाज़ी जाँचें';

  @override
  String get playAgain => 'फिर खेलें';

  @override
  String get gameReview => 'बाज़ी की जाँच';

  @override
  String get reviewing => 'बाज़ी देखी जा रही है';

  @override
  String get reviewWaitsForPhone => 'डिवाइस बहुत गर्म है। ठंडा होने पर जाँच अपने आप आगे बढ़ेगी।';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'डिवाइस बहुत गर्म है, इसलिए जाँच में समय लग रहा है।',
      'warm': 'डिवाइस गर्म है, इसलिए जाँच में समय लग रहा है।',
      'saving': 'डिवाइस बिजली बचा रहा है, इसलिए जाँच में समय लग रहा है।',
      'busy': 'डिवाइस व्यस्त है, इसलिए जाँच में समय लग रहा है।',
      'other': 'बैटरी कम है, इसलिए जाँच में समय लग रहा है।',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return '$total में से $done पोज़िशन';
  }

  @override
  String get reviewStopped => 'जाँच रुक गई';

  @override
  String get reviewStoppedExplained => 'अब तक जो मिला, वह सेव है।';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0: $percent% सटीकता';
  }

  @override
  String get chancesGraph => 'पूरी बाज़ी में सफ़ेद की जीत की संभावना';

  @override
  String get keyMoments => 'अहम पल';

  @override
  String get noKeyMoments => 'इस बाज़ी में आपकी तरफ़ से कोई बड़ी गलती नहीं।';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'जानी-पहचानी ओपनिंग चाल',
      'best': 'सबसे अच्छी चाल',
      'good': 'अच्छी चाल',
      'inaccuracy': 'चूक',
      'mistake': 'गलती',
      'other': 'भारी गलती',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return '$move बेहतर थी।';
  }

  @override
  String get startOfGame => 'बाज़ी की शुरुआत';

  @override
  String leftOwnLine(String move, String expected) {
    return '$move पर आपकी अपनी लाइन छूट गई। उसमें $expected है।';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return '$move पर $course की राह छूट गई। लाइन में $expected है।';
  }

  @override
  String get practiseLine => 'इस लाइन का अभ्यास करें';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इस बाज़ी की $count गलतियाँ अब अभ्यास बन गई हैं।',
      one: 'इस बाज़ी की 1 गलती अब अभ्यास बन गई है।',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'इन्हें हल करें';

  @override
  String findBetter(String move) {
    return 'आपने यहाँ $move खेली। कुछ बेहतर ढूँढें।';
  }

  @override
  String get showAnswer => 'जवाब दिखाएँ';

  @override
  String goodToo(String move, String best) {
    return '$move भी अच्छी है। सबसे अच्छी $best थी।';
  }

  @override
  String notBetter(String move) {
    return '$move जवाब नहीं है';
  }

  @override
  String get mistakesDone => 'हल करने को कुछ नहीं बचा';

  @override
  String get mistakesDoneExplained =>
      'हल की हुई पोज़िशन भूलने से पहले लौटती हैं। नई आपकी बाज़ियों की जाँच से आती हैं।';

  @override
  String get searchGames => 'अपनी बाज़ियाँ खोजें';

  @override
  String get searchGamesHint => 'ओपनिंग, स्तर या नतीजा';

  @override
  String get noGameFound => 'कोई बाज़ी नहीं मिली।';

  @override
  String get noGamesYet => 'पूरी हुई बाज़ियाँ यहाँ दिखती हैं, जाँच के लिए तैयार।';

  @override
  String wonAgainst(int number) {
    return 'स्तर $number के खिलाफ़ जीत';
  }

  @override
  String lostAgainst(int number) {
    return 'स्तर $number के खिलाफ़ हार';
  }

  @override
  String drewAgainst(int number) {
    return 'स्तर $number के खिलाफ़ ड्रॉ';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'दो खिलाड़ी, सफ़ेद की जीत',
      'black': 'दो खिलाड़ी, काले की जीत',
      'other': 'दो खिलाड़ी, ड्रॉ',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालें',
      one: '1 चाल',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'कंप्यूटर के खिलाफ़ खेलें';

  @override
  String get playFromHere => 'यहाँ से खेलें';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 के पास $time बचा है';
  }

  @override
  String get tabLearn => 'सीखें';

  @override
  String get learnUnreadable => 'पाठ पढ़े नहीं जा सके। ठीक करने के लिए ऐप दोबारा इंस्टॉल करें।';

  @override
  String get goOnWith => 'आगे जारी रखें';

  @override
  String get startHere => 'यहाँ से शुरू करें';

  @override
  String get allLessonsDone => 'आपने हर पाठ पूरा कर लिया है।';

  @override
  String get allLessonsDoneExplained => 'कोई भी पाठ दोहराएँ, या पहेलियाँ हल करना जारी रखें।';

  @override
  String get startLesson => 'पाठ शुरू करें';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पाठ',
      one: '1 पाठ',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return '$total में से $done पाठ पूरे';
  }

  @override
  String get lessonNotStarted => 'अभी नहीं किया';

  @override
  String get lessonDoneClean => 'बिना गलती पूरा';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गलतियों के साथ पूरा',
      one: '1 गलती के साथ पूरा',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'पाठ पूरा';

  @override
  String get lessonFinishedClean => 'एक भी गलती नहीं।';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'रास्ते में $count गलतियाँ। ऐसे ही बात याद रहती है।',
      one: 'रास्ते में एक गलती। ऐसे ही बात याद रहती है।',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'अगला पाठ: $title';
  }

  @override
  String get nextLesson => 'अगला पाठ';

  @override
  String stepOf(int step, int steps) {
    return 'कदम $step / $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return '$wanted में से $found मिले';
  }

  @override
  String get notThatSquare => 'यह खाना नहीं';

  @override
  String get lookAgainAtBoard => 'बिसात को फिर से देखें।';

  @override
  String get showOneSquare => 'एक दिखाएँ';

  @override
  String notWhatIsAsked(String move) {
    return '$move नियम के अनुसार है, पर पाठ में यह नहीं माँगा गया।';
  }

  @override
  String notTheBestMove(String move) {
    return '$move नहीं। कुछ और मज़बूत ढूँढें।';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '$move भी अच्छी है। पाठ में $expected सोची गई थी।';
  }

  @override
  String get notThatAnswer => 'यह वाला नहीं';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तारे बाकी',
      one: '1 तारा बाकी',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves चालें, सबसे कम मुमकिन।',
      one: 'एक चाल, सबसे कम मुमकिन।',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'आपने $moves चालें लगाईं। यह $fewest में हो सकता है।';
  }

  @override
  String get tryForFewer => 'कम चालों में करें';

  @override
  String get winThis => 'इसे जीतें। कंप्यूटर पूरी ताकत से बचाव करता है।';

  @override
  String get holdThis => 'ड्रॉ बचाए रखें। कंप्यूटर जीतने की कोशिश करता है।';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अब तक $count चालें',
      one: 'अब तक 1 चाल',
      zero: 'आपकी चाल',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'कंप्यूटर सोच रहा है';

  @override
  String winSlips(String move) {
    return '$move से जीत हाथ से निकलती है';
  }

  @override
  String drawSlips(String move) {
    return '$move से हार होती है';
  }

  @override
  String slipAnswer(String reply) {
    return 'जवाब $reply है। आपकी चाल वापस ले ली गई है, दूसरी आज़माएँ।';
  }

  @override
  String get slipStalemate => 'यह स्टेलमेट है, बस ड्रॉ। आपकी चाल वापस ले ली गई है, दूसरी आज़माएँ।';

  @override
  String get slipDraw => 'इसके बाद कोई नहीं जीत सकता। आपकी चाल वापस ले ली गई है, दूसरी आज़माएँ।';

  @override
  String get engineSilent => 'कंप्यूटर जवाब नहीं दे रहा';

  @override
  String get engineSilentExplained => 'पाठ आगे जारी रखें और यह एंडिंग बाद में खेलें।';

  @override
  String puzzleOf(int number, int total) {
    return 'पहेली $number / $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 की चाल। सबसे अच्छी चाल ढूँढें।';
  }

  @override
  String get puzzleKeepGoing => 'सही। आगे क्या?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$total में से $clean पहली कोशिश में',
      one: '$total में से 1 पहली कोशिश में',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'पहेलियाँ पढ़ी नहीं जा सकीं';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'other': 'वज़ीर',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'पहेलियाँ';

  @override
  String get puzzlesExplained =>
      'असली बाज़ियों की पोज़िशन, जिनमें एक पक्ष कुछ जीत सकता है या बाज़ी बचा सकता है।';

  @override
  String yourPuzzleRating(int rating) {
    return 'आपकी पहेली रेटिंग: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'आपकी पहेली रेटिंग: $rating। यह अभी स्थिर हो रही है।';
  }

  @override
  String get puzzlesMixed => 'मिली-जुली पहेलियाँ';

  @override
  String get puzzlesMixedExplained => 'हर तरह की, आपकी ताकत के हिसाब से';

  @override
  String get puzzlesAgain => 'जो आपसे छूटीं';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पहेलियाँ फिर से बाकी',
      one: '1 पहेली फिर से बाकी',
      zero: 'अभी कुछ बाकी नहीं',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'तीन मिनट का रन';

  @override
  String get puzzleStormExplained => 'जितनी हो सकें, हल करें। ये कठिन होती जाती हैं।';

  @override
  String get puzzleStreak => 'पहली चूक तक';

  @override
  String get puzzleStreakExplained => 'घड़ी नहीं, पर एक गलती पर खत्म।';

  @override
  String get puzzlesByTheme => 'थीम के हिसाब से';

  @override
  String get puzzlesByThemeExplained => 'फ़ोर्क, पिन, मात और एंडिंग';

  @override
  String get puzzlesByOpening => 'ओपनिंग के हिसाब से';

  @override
  String get puzzlesByOpeningExplained => 'उस ओपनिंग से शुरू हुई बाज़ियों से';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पहेलियाँ',
      one: '1 पहेली',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'अभी दोहराने को कुछ नहीं';

  @override
  String get noPuzzlesDueExplained => 'छूटी हुई पहेली अगले दिन लौटती है, और फिर बढ़ते अंतर पर।';

  @override
  String get nextPuzzle => 'अगली पहेली';

  @override
  String get newRun => 'नया रन';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return '$total में से $solved हल';
  }

  @override
  String timeLeft(String time) {
    return '$time बाकी';
  }

  @override
  String get puzzleSolvedLate => 'हल हुई, पर पहली कोशिश में नहीं';

  @override
  String puzzleRated(int rating) {
    return 'इस पहेली की रेटिंग $rating है।';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'आपकी पहेली रेटिंग अब $rating है, $change ऊपर।';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'आपकी पहेली रेटिंग अब $rating है, $change नीचे।';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'आपकी पहेली रेटिंग $rating ही है।';
  }

  @override
  String get puzzleComesBack => 'यह पहेली कल फिर आएगी।';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'छूटी हुई $count पहेलियाँ कल फिर आएँगी।',
      one: 'छूटी हुई पहेली कल फिर आएगी।',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'यह पहेली आपसे पहले भी छूटी है।';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count हल',
      one: '1 हल',
      zero: 'हर हल की गई पहेली गिनी जाती है।',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगातार $count',
      one: 'लगातार 1',
      zero: 'एक गलती पर रन खत्म।',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पहेलियाँ हल',
      one: '1 पहेली हल',
      zero: 'इस बार कोई हल नहीं',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'यह अब तक का आपका सबसे अच्छा रन है।';

  @override
  String runBest(int best) {
    return 'आपका सबसे अच्छा $best है।';
  }

  @override
  String get puzzlesDone => 'वह आखिरी थी';

  @override
  String get endings => 'एंडिंग';

  @override
  String get endingsExplained => 'कंप्यूटर के खिलाफ़ पूरा खेलें, वह पूरी ताकत से बचाव करता है।';

  @override
  String endingsDone(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String get endingWin => 'इसे जीतें';

  @override
  String get endingDraw => 'ड्रॉ बचाएँ';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves चालों में जीत',
      one: '1 चाल में जीत',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'ड्रॉ बचा लिया';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'टैक्टिक्स',
      'mates': 'चेकमेट',
      'attack': 'हमले',
      'pawns': 'प्यादे',
      'other': 'एंडिंग',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'मुफ़्त मोहरा लें',
      'fork': 'फ़ोर्क',
      'pin': 'पिन',
      'skewer': 'स्क्यूअर',
      'discoveredAttack': 'डिस्कवर्ड अटैक',
      'discoveredCheck': 'डिस्कवर्ड चेक',
      'doubleCheck': 'डबल चेक',
      'capturingDefender': 'रक्षक को मारें',
      'deflection': 'रक्षक को दूर खींचें',
      'attraction': 'मोहरे को बुरे खाने पर लाएँ',
      'interference': 'बचाव की लाइन काटें',
      'clearance': 'रास्ता साफ़ करें',
      'xRayAttack': 'मोहरे के आर-पार हमला',
      'intermezzo': 'बीच की चाल',
      'trappedPiece': 'मोहरा फँसाएँ',
      'sacrifice': 'बलिदान',
      'quietMove': 'शांत चाल',
      'defensiveMove': 'बचाव ढूँढें',
      'mateIn1': 'एक चाल में मात',
      'mateIn2': 'दो चालों में मात',
      'mateIn3': 'तीन चालों में मात',
      'mateIn4': 'चार चालों में मात',
      'backRankMate': 'बैक रैंक की मात',
      'smotheredMate': 'स्मदर्ड मात',
      'operaMate': 'ओपेरा मात',
      'anastasiaMate': 'अनास्तासिया की मात',
      'arabianMate': 'अरेबियन मात',
      'bodenMate': 'बोडेन की मात',
      'hookMate': 'हुक मात',
      'epauletteMate': 'एपॉलेट मात',
      'dovetailMate': 'डवटेल मात',
      'swallowstailMate': 'स्वैलोटेल मात',
      'pillsburysMate': 'पिल्सबरी की मात',
      'morphysMate': 'मॉर्फ़ी की मात',
      'doubleBishopMate': 'दो ऊँटों की मात',
      'blindSwineMate': 'सातवीं रैंक पर दो हाथी',
      'kingsideAttack': 'राजा की तरफ़ हमला',
      'queensideAttack': 'वज़ीर की तरफ़ हमला',
      'exposedKing': 'खुले में राजा',
      'attackingF2F7': 'f2 या f7 पर हमला',
      'advancedPawn': 'दूर तक बढ़ा प्यादा',
      'promotion': 'प्रमोशन',
      'underPromotion': 'किसी और मोहरे में प्रमोशन',
      'enPassant': 'ऑन पासां',
      'pawnEndgame': 'प्यादों की एंडिंग',
      'rookEndgame': 'हाथी की एंडिंग',
      'queenEndgame': 'वज़ीर की एंडिंग',
      'queenRookEndgame': 'वज़ीर और हाथी की एंडिंग',
      'bishopEndgame': 'ऊँट की एंडिंग',
      'knightEndgame': 'घोड़े की एंडिंग',
      'other': 'कोई अच्छी चाल नहीं बची',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'जवाब $move था। यह पहेली कल फिर आएगी।';
  }

  @override
  String get puzzleStormMiss => 'इसके दस सेकंड कटते हैं।';

  @override
  String puzzleThemesWere(String themes) {
    return 'थीम: $themes।';
  }

  @override
  String get skip => 'छोड़ें';

  @override
  String get welcomeExplained =>
      'ओपनिंग, पाठ, पहेलियाँ और कंप्यूटर से बाज़ियाँ। सब कुछ आपके डिवाइस पर, बिना इंटरनेट।';

  @override
  String get cannotRead => 'कुछ पढ़ा नहीं जा सका';

  @override
  String get cannotReadExplained =>
      'आपकी प्रगति या पाठ नहीं खुले। कुछ भी मिटा नहीं है। दोबारा कोशिश करें, और फिर भी न हो तो ऐप बंद करके फिर खोलें।';

  @override
  String playItAgain(String move) {
    return 'आपकी $move की जाँच नहीं हुई और वह गिनी नहीं गई। इसे फिर चलें, या कोई और चाल आज़माएँ।';
  }

  @override
  String get howMuchChess => 'आपको कितनी शतरंज आती है?';

  @override
  String get experienceNone => 'शतरंज मेरे लिए नई है';

  @override
  String get experienceNoneAbout => 'मोहरों की चाल से शुरू करें।';

  @override
  String get experienceRules => 'मुझे नियम आते हैं';

  @override
  String get experienceRulesAbout => 'कभी-कभार खेलना होता है।';

  @override
  String get experienceClub => 'अक्सर खेलना होता है';

  @override
  String get experienceClubAbout => 'कुछ ओपनिंग और आम टैक्टिक्स पता हैं।';

  @override
  String get experienceAdvanced => 'टूर्नामेंट का अनुभव है';

  @override
  String get experienceAdvancedAbout => 'मुझे गहराई चाहिए।';

  @override
  String get whatDoYouWant => 'आपको सबसे ज़्यादा क्या चाहिए?';

  @override
  String get goalAll => 'सब कुछ थोड़ा-थोड़ा';

  @override
  String get goalAllAbout => 'बारी-बारी से ओपनिंग, पाठ और पहेलियाँ।';

  @override
  String get goalOpenings => 'ओपनिंग सीखें';

  @override
  String get goalOpeningsAbout => 'ज़्यादातर दिन एक नई लाइन।';

  @override
  String get goalSkills => 'बेहतर खेलें';

  @override
  String get goalSkillsAbout => 'ओपनिंग से पहले टैक्टिक्स, योजनाएँ और एंडिंग।';

  @override
  String get howLongEachDay => 'हर दिन कितनी देर अभ्यास करना है?';

  @override
  String get howLongEachDayAbout =>
      'रोज़ थोड़ा, हफ़्ते में एक बार बहुत से बेहतर है। इसे कभी भी बदलें।';

  @override
  String minutesADay(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get threeOpenings => 'हर बाज़ी के लिए तीन ओपनिंग';

  @override
  String get threeOpeningsAbout =>
      'शुरुआत के लिए ये आपके लिए ठीक हैं। कोई भी अभी या बाद में बदलें।';

  @override
  String get asWhite => 'सफ़ेद से';

  @override
  String get againstE4 => 'काले से, 1. e4 के खिलाफ़';

  @override
  String get againstD4 => 'काले से, 1. d4 के खिलाफ़';

  @override
  String get learnThese => 'ये सीखें';

  @override
  String get findYourLevel => 'अपना स्तर जानें';

  @override
  String get findYourLevelAbout =>
      'बारह पहेलियाँ, जो हर जवाब के साथ कठिन या आसान होती हैं। इनसे तय होता है कि पाठ, पहेलियाँ और विरोधी कहाँ से शुरू हों। लगभग पाँच मिनट।';

  @override
  String get findYourLevelShort => 'बारह पहेलियाँ, लगभग पाँच मिनट';

  @override
  String solveTwelve(int count) {
    return '$count पहेलियाँ हल करें';
  }

  @override
  String get withoutTheTest => 'बिना टेस्ट के शुरू करें';

  @override
  String get iDoNotKnow => 'पता नहीं';

  @override
  String get testGoesOn => 'अब अगली।';

  @override
  String levelFound(int rating) {
    return 'आपकी पहेली रेटिंग लगभग $rating है';
  }

  @override
  String levelFoundAbout(int level) {
    return 'आपके पाठ और पहेलियाँ वहीं से शुरू होंगे। कंप्यूटर के खिलाफ़ स्तर $level आपके लिए ठीक रहेगा।';
  }

  @override
  String get startWithOneLesson => 'एक पाठ से शुरू करें';

  @override
  String get firstLessonExplained => 'कुछ मिनट लगते हैं, और मोहरे चलाना आपके हाथ में है।';

  @override
  String get stepLesson => 'एक पाठ लें';

  @override
  String get stepLessonDone => 'पाठ पूरा';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पहेलियाँ हल करें',
      one: '1 पहेली हल करें',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'पहेलियाँ हल हुईं';

  @override
  String get tabAnalyse => 'विश्लेषण';

  @override
  String get newAnalysis => 'पहली चाल से शुरू करें';

  @override
  String get setUpPosition => 'पोज़िशन लगाएँ';

  @override
  String get setUpPositionAbout => 'मोहरे जहाँ चाहें रखें';

  @override
  String get pasteGame => 'बाज़ी या पोज़िशन पेस्ट करें';

  @override
  String get pasteGameAbout => 'किसी भी चेस ऐप से PGN और FEN';

  @override
  String get yourAnalyses => 'आपके विश्लेषण';

  @override
  String get noAnalyses =>
      'इंजन और आँकड़ों से कोई भी पोज़िशन परखें। आपकी आज़माई चालें यहाँ रहती हैं।';

  @override
  String get anAnalysis => 'विश्लेषण';

  @override
  String get panelMoves => 'चालें';

  @override
  String get panelEngine => 'इंजन';

  @override
  String get panelOpenings => 'ओपनिंग';

  @override
  String get noMovesYet => 'बिसात पर चालें चलें। पीछे जाकर कोई और चाल चलने पर नई शाखा बनती है।';

  @override
  String editMove(String move) {
    return '$move पर टिप्पणी';
  }

  @override
  String get comment => 'टिप्पणी';

  @override
  String get moveSign => 'चिह्न';

  @override
  String get noSign => 'कोई नहीं';

  @override
  String get save => 'सेव करें';

  @override
  String get makeMainLine => 'इसे मुख्य लाइन बनाएँ';

  @override
  String get deleteFromHere => 'यहाँ से आगे मिटाएँ';

  @override
  String get moreActions => 'और';

  @override
  String get renameAnalysis => 'नाम बदलें';

  @override
  String get nameOfAnalysis => 'नाम';

  @override
  String get copyPosition => 'पोज़िशन कॉपी करें';

  @override
  String get copyMoves => 'चालें कॉपी करें';

  @override
  String get copied => 'कॉपी हो गया';

  @override
  String get deleteAnalysis => 'यह विश्लेषण मिटाएँ';

  @override
  String get deleteAnalysisQuestion => 'यह विश्लेषण इसकी सारी चालों समेत मिटाना है?';

  @override
  String get analysisUnreadable => 'यह विश्लेषण अब पढ़ा नहीं जा सकता। इसे मिटाएँ?';

  @override
  String get delete => 'मिटाएँ';

  @override
  String engineThinks(int depth) {
    return 'सोच रहा है, गहराई $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'गहराई $depth';
  }

  @override
  String get engineStarts => 'शुरू हो रहा है';

  @override
  String get engineOff => 'बंद';

  @override
  String get engineStuck => 'यह जवाब नहीं दे रहा।';

  @override
  String get goDeeper => 'और गहराई से देखें';

  @override
  String get linesShown => 'लाइनें';

  @override
  String get showThreat => 'सामने वाले की धमकी दिखाएँ';

  @override
  String get evalEqual => 'लगभग बराबर';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काला'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'थोड़ा बेहतर है',
      'clearly': 'साफ़ बेहतर है',
      'other': 'जीत रहा है',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काला'});
    return '$_temp0 $count चालों में मात देता है';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 की जीत';
  }

  @override
  String get evalDraw => 'ड्रॉ';

  @override
  String get evalExact => 'इतने कम मोहरों में नतीजा पक्का है।';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return 'चेकमेट। $_temp0 की जीत हुई।';
  }

  @override
  String get gameOverDraw => 'बाज़ी खत्म: ड्रॉ।';

  @override
  String get allPlayers => 'सभी खिलाड़ी';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': '1200 से कम वाले खिलाड़ी',
      'from1200': '1200 से 1599 वाले खिलाड़ी',
      'from1600': '1600 से 1999 वाले खिलाड़ी',
      'other': '2000 से ऊपर वाले खिलाड़ी',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'किसकी बाज़ियाँ';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString बाज़ियाँ',
      one: '1 बाज़ी',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'सफ़ेद $white% जीता, $draws% ड्रॉ, काला $black% जीता';
  }

  @override
  String get gamesRunOut => 'इस पोज़िशन तक बहुत कम बाज़ियाँ पहुँची हैं। इंजन का सुझाव:';

  @override
  String get inYourOwnLines => 'आपकी अपनी लाइनों में';

  @override
  String inYourOpening(String course) {
    return 'आपके कोर्स $course में';
  }

  @override
  String get noGamesForSetup => 'खुद लगाई पोज़िशन के आँकड़े नहीं होते। इंजन का सुझाव:';

  @override
  String get analyseThis => 'विश्लेषण करें';

  @override
  String get whoMoves => 'कौन चलेगा';

  @override
  String get mayCastle => 'अब भी कैसलिंग हो सकती है';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0, राजा की तरफ़';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0, वज़ीर की तरफ़';
  }

  @override
  String get firstPosition => 'शुरुआती पोज़िशन';

  @override
  String get clearBoard => 'खाली बिसात';

  @override
  String get eraser => 'मोहरे हटाएँ';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काला'});
    String _temp1 = intl.Intl.selectLogic(role, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String get analysePosition => 'इस पोज़िशन का विश्लेषण करें';

  @override
  String get setupNeedsKings => 'दोनों तरफ़ एक-एक राजा चाहिए।';

  @override
  String get setupPawns => 'प्यादे पहली या आखिरी रैंक पर नहीं हो सकते।';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 को चेक है, इसलिए चाल $_temp1 की होनी चाहिए।';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 के आठ से ज़्यादा प्यादे हैं।';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return '$_temp0 के मोहरे बाज़ी की सीमा से ज़्यादा हैं। हर अतिरिक्त वज़ीर, हाथी, ऊँट या घोड़ा कभी प्यादा था, तो उसके बदले एक प्यादा हटाएँ।';
  }

  @override
  String get setupOver => 'इस पोज़िशन में बाज़ी पहले ही खत्म हो चुकी है।';

  @override
  String get setupImpossible => 'यह पोज़िशन किसी बाज़ी में नहीं बन सकती।';

  @override
  String get pasteFromClipboard => 'पेस्ट करें';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'खोलें';

  @override
  String get readingText => 'पढ़ा जा रहा है';

  @override
  String get cannotReadGame => 'इस टेक्स्ट में कोई बाज़ी या पोज़िशन नहीं पढ़ी जा सकी।';

  @override
  String get partlyRead => 'कुछ चालें ठीक नहीं बैठीं और छोड़ दी गईं।';

  @override
  String severalGames(int count) {
    return '$count बाज़ियाँ। एक चुनें।';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '$white बनाम $black';
  }

  @override
  String gameNumber(int number) {
    return 'बाज़ी $number';
  }

  @override
  String get underOnePercent => '1% से कम';

  @override
  String get newAnalysisAbout => 'किसी भी ओपनिंग के लिए खाली बिसात';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'डिवाइस बहुत गर्म है, इसलिए इंजन को समय लग रहा है।',
      'warm': 'डिवाइस गर्म है, इसलिए इंजन को समय लग रहा है।',
      'saving': 'डिवाइस बिजली बचा रहा है, इसलिए इंजन को समय लग रहा है।',
      'busy': 'डिवाइस व्यस्त है, इसलिए इंजन को समय लग रहा है।',
      'other': 'बैटरी कम है, इसलिए इंजन को समय लग रहा है।',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'सफ़ेद से आपकी लाइनें',
      'other': 'काले से आपकी लाइनें',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout =>
      'आपकी खुद जोड़ी लाइनें। बाकी लाइनों की तरह ये भी दोहराने के लिए आती हैं।';

  @override
  String get learnMoves => 'ये चालें सीखें';

  @override
  String get whichLines => 'कौन सी चालें';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी $count लाइनें',
      one: 'पूरी लाइन',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts =>
      'जहाँ एक पोज़िशन में आपकी दो चालें हैं, वहाँ सिर्फ़ पहली सीखी जाती है।';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद', 'other': 'काले'});
    return 'इसमें $_temp0 की कोई चाल नहीं है।';
  }

  @override
  String get nameOfLine => 'लाइन का नाम';

  @override
  String get addToMyLines => 'मेरी लाइनों में जोड़ें';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लाइनें जुड़ीं। ये ओपनिंग में मिलेंगी।',
      one: '1 लाइन जुड़ी। यह ओपनिंग में मिलेगी।',
      zero: 'ये लाइनें आपके पास पहले से हैं।',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea => 'यह लाइन आपने खुद जोड़ी है। पहले चालें देखें, फिर याद से खेलें।';

  @override
  String get ownMove => 'यह चाल आपने खुद चुनी।';

  @override
  String get endOfLine => 'पूरी लाइन हो गई';

  @override
  String get deleteLine => 'यह लाइन मिटाएँ';

  @override
  String get deleteLineQuestion =>
      'यह लाइन मिटानी है? दूसरी लाइनों में भी मौजूद चालें दोहराई जाती रहेंगी।';

  @override
  String get upToHere => 'बिसात पर दिख रही चाल तक';

  @override
  String get yourLine => 'आपकी लाइन';

  @override
  String branchesAfter(String move) {
    return '$move के बाद अलग';
  }

  @override
  String lineOptions(String title) {
    return '$title, विकल्प';
  }

  @override
  String get learnThisLine => 'यह लाइन सीखें';

  @override
  String coverageNow(int percent) {
    return 'पहली पाँच चालों में लोग जो खेलते हैं, उसके $percent% का जवाब आपके पास है।';
  }

  @override
  String coverageLater(int percent) {
    return 'अपनी ओपनिंग की हर लाइन सीखने पर यह $percent% होगा।';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'सफ़ेद से आपके जवाब',
      'other': 'काले से आपके जवाब',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return '$players की बाज़ियों से गिना गया।';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': '1200 से कम वाले खिलाड़ियों',
      'from1200': '1200 से 1599 वाले खिलाड़ियों',
      'from1600': '1600 से 1999 वाले खिलाड़ियों',
      'from2000': '2000 से ऊपर वाले खिलाड़ियों',
      'other': 'हर स्तर के खिलाड़ियों',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'जहाँ अभी आपके पास जवाब नहीं';

  @override
  String get gapsNone => 'यहाँ लोग जो खेलते हैं, उसमें से लगभग हर चाल का जवाब आपके पास है।';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '100 में $percent बाज़ियाँ',
      one: '100 में 1 बाज़ी',
      zero: '100 में 1 से भी कम बाज़ी',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count ओपनिंग',
      one: '1. e4 e5: 1 ओपनिंग',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 और बाकी जवाब: $count ओपनिंग',
      one: '1. e4 और बाकी जवाब: 1 ओपनिंग',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count ओपनिंग',
      one: '1. d4: 1 ओपनिंग',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बाकी पहली चालें: $count ओपनिंग',
      one: 'बाकी पहली चालें: 1 ओपनिंग',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 के खिलाफ़: $count ओपनिंग',
      one: '1. e4 के खिलाफ़: 1 ओपनिंग',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 के खिलाफ़, सिसिलियन: $count ओपनिंग',
      one: '1. e4 के खिलाफ़, सिसिलियन: 1 ओपनिंग',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4 के खिलाफ़: $count ओपनिंग',
      one: '1. d4 के खिलाफ़: 1 ओपनिंग',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बाकी पहली चालों के खिलाफ़: $count ओपनिंग',
      one: 'बाकी पहली चालों के खिलाफ़: 1 ओपनिंग',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'इस ओपनिंग की पहेलियाँ';

  @override
  String get moveHere => 'आपका चुना मोहरा यहाँ जा सकता है';

  @override
  String squareEmpty(String square) {
    return '$square, खाली';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece, $from से $to';
  }

  @override
  String get typeMove => 'चाल टाइप करें';

  @override
  String get typeSquare => 'खाना टाइप करें';

  @override
  String get typeMoveHow => 'जैसे चाहें लिखें: Nf3, e2e4, knight f3, O-O.';

  @override
  String get typeSquareHow => 'a से h तक एक अक्षर और 1 से 8 तक एक अंक, जैसे e4।';

  @override
  String get typedNoMove => 'यहाँ यह चाल नहीं है, या एक से ज़्यादा मोहरे इसे चल सकते हैं।';

  @override
  String get typedNoSquare => 'यह कोई खाना नहीं है।';

  @override
  String get playIt => 'चलें';

  @override
  String get tapIt => 'चुनें';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, निशान वाला';
  }

  @override
  String squareStar(String square) {
    return '$square, तारे वाला';
  }

  @override
  String get settingsLearning => 'सीखना';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, रोज़ $minutes';
  }

  @override
  String get settingsOpenings => 'आपकी ओपनिंग';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ओपनिंग',
      one: '1 ओपनिंग',
      zero: 'कोई नहीं चुनी',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'बिसात और रूप';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get languageOfPhone => 'फ़ोन की भाषा';

  @override
  String get languageMoves =>
      'चालें हर भाषा में एक जैसी लिखी जाती हैं: K राजा, Q वज़ीर, R हाथी, B ऊँट और N घोड़ा।';

  @override
  String get settingsSound => 'आवाज़ और इनपुट';

  @override
  String get settingsAbout => 'Tabiya के बारे में';

  @override
  String get boardColour => 'बिसात';

  @override
  String get boardSlate => 'स्लेट';

  @override
  String get boardGreen => 'हरा';

  @override
  String get boardWood => 'लकड़ी';

  @override
  String get boardGrey => 'धूसर';

  @override
  String get pieceSet => 'मोहरे';

  @override
  String get piecesCburnett => 'क्लासिक';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'गोल';

  @override
  String get piecesFantasy => 'फ़ैंटेसी';

  @override
  String get moveSpeed => 'मोहरों की रफ़्तार';

  @override
  String get speedStill => 'तुरंत';

  @override
  String get speedFast => 'तेज़';

  @override
  String get speedNormal => 'सामान्य';

  @override
  String get speedSlow => 'धीमी';

  @override
  String get showCoordinates => 'बिसात पर अक्षर और अंक';

  @override
  String get appTheme => 'हल्का या गहरा';

  @override
  String get themeSystem => 'डिवाइस जैसा';

  @override
  String get themeLight => 'हल्का';

  @override
  String get themeDark => 'गहरा';

  @override
  String get playSounds => 'आवाज़ें';

  @override
  String get playSoundsAbout => 'चाल, मोहरा मारना और चेक। डिवाइस साइलेंट हो तो आवाज़ नहीं।';

  @override
  String get vibrateSetting => 'वाइब्रेशन';

  @override
  String get vibrateAbout => 'चाल पर हल्की थपकी, गलती पर तेज़।';

  @override
  String get typeMovesSetting => 'चालें टाइप करें';

  @override
  String get typeMovesAbout =>
      'हर बिसात पर कीबोर्ड बटन दिखता है। स्क्रीन रीडर के साथ यह हमेशा रहता है।';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {'true': 'आवाज़ चालू', 'other': 'आवाज़ बंद'});
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'वाइब्रेशन चालू',
      'other': 'वाइब्रेशन बंद',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya बिना इंटरनेट, अकाउंट या विज्ञापन के शतरंज सिखाता है। आपकी कोई भी गतिविधि किसी को नहीं भेजी जाती।';

  @override
  String get aboutFree =>
      'यह GNU General Public License, version 3 के तहत मुक्त सॉफ़्टवेयर है। इसे इस्तेमाल करें, समझें, बदलें और आगे बाँटें।';

  @override
  String versionNumber(String version) {
    return 'वर्शन $version';
  }

  @override
  String get yourProgress => 'आपकी प्रगति';

  @override
  String get progressOpenings => 'आपकी याद में ओपनिंग';

  @override
  String get progressOpeningsAbout => 'हर ओपनिंग की चालें आपको कितनी अच्छी तरह याद हैं।';

  @override
  String get memoryUnseen => 'अभी नहीं सीखी';

  @override
  String get memoryLearning => 'नई';

  @override
  String get memoryFamiliar => 'पहचानी हुई';

  @override
  String get memorySolid => 'पक्की';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening: $solid चालें पक्की, $familiar पहचानी हुई, $learning नई, $unseen अभी नहीं सीखीं';
  }

  @override
  String movesKnown(int known, int all) {
    return '$all में से $known चालें';
  }

  @override
  String get progressReviews => 'आने वाली दोहराई';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अगले सात दिन में $count चालें दोहरानी हैं।',
      one: 'अगले सात दिन में 1 चाल दोहरानी है।',
      zero: 'अगले सात दिन में कुछ दोहराना बाकी नहीं।',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालें',
      one: '1 चाल',
      zero: 'कोई चाल नहीं',
    );
    return '$day: $_temp0';
  }

  @override
  String get progressGames => 'कंप्यूटर के खिलाफ़';

  @override
  String get progressPuzzles => 'पहेलियाँ';

  @override
  String ratingFrom(int before, String date) {
    return '$date को $before';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name: $date को $before से अब $now';
  }

  @override
  String get progressWeak => 'इन थीम पर काम करें';

  @override
  String get progressWeakAbout => 'ये आपकी बाकी पहेलियों से कमज़ोर हैं।';

  @override
  String themeSolved(int solved, int tried) {
    return '$tried में से $solved हल';
  }

  @override
  String get progressMilestones => 'आपके सफ़र के पड़ाव';

  @override
  String get milestoneFirstLine => 'पहली लाइन ज़बानी याद';

  @override
  String get milestoneFirstLesson => 'पहला पाठ';

  @override
  String milestoneGroup(String group) {
    return '$group का हर पाठ';
  }

  @override
  String milestoneOpening(String opening) {
    return 'पूरी ओपनिंग: $opening';
  }

  @override
  String milestoneLevel(int level) {
    return 'स्तर $level को हराया';
  }

  @override
  String milestonePuzzles(int count) {
    return '$count पहेलियाँ हल';
  }

  @override
  String milestoneDays(int count) {
    return '$count दिन का अभ्यास';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$total में से $done';
  }

  @override
  String milestonesAll(int count) {
    return 'सभी $count दिखाएँ';
  }

  @override
  String get nextStations => 'आगे';

  @override
  String get reminders => 'रिमाइंडर';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': '$time के आसपास', 'other': 'बंद'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'दोहराने की याद दिलाएँ';

  @override
  String get remindMeAbout =>
      'जिन दिनों चालें इंतज़ार में हों। अभ्यास न हो तो दो हफ़्ते बाद रुक जाता है।';

  @override
  String get remindAt => 'लगभग किस समय';

  @override
  String get remindersRefused =>
      'आपका डिवाइस Tabiya को नोटिफ़िकेशन नहीं दिखाने देता। सेटिंग्स में इजाज़त दें।';

  @override
  String get openPhoneSettings => 'डिवाइस की सेटिंग्स खोलें';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालें आपका इंतज़ार कर रही हैं',
      one: '$count चाल आपका इंतज़ार कर रही है',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'दोहराने में लगभग $minutes मिनट लगते हैं।',
      one: 'दोहराने में लगभग $minutes मिनट लगता है।',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'Tabiya दोबारा खोलने तक यह आखिरी रिमाइंडर है।';

  @override
  String get yourData => 'आपका डेटा';

  @override
  String get yourDataAbout =>
      'आपका सीखा हुआ इसी डिवाइस पर रहता है, Tabiya उसे कहीं नहीं भेजता। समय-समय पर और डिवाइस बदलने से पहले कॉपी सेव करें।';

  @override
  String get yourDataInBackup =>
      'अगर डिवाइस iCloud या कंप्यूटर पर बैकअप लेता है, तो यह उस बैकअप में भी है।';

  @override
  String get yourDataNow => 'कॉपी सेव करें या वापस लाएँ';

  @override
  String get saveCopy => 'कॉपी सेव करें';

  @override
  String get saveCopyAbout =>
      'आपकी पूरी प्रगति, बाज़ियाँ और सेटिंग्स एक फ़ाइल में। कहाँ रखनी है, यह आपकी पसंद।';

  @override
  String get restoreCopy => 'कॉपी वापस लाएँ';

  @override
  String get restoreCopyAbout => 'पहले सेव की हुई फ़ाइल चुनें।';

  @override
  String get copySaved => 'आपकी कॉपी सेव हो गई।';

  @override
  String get copyRestored => 'आपकी कॉपी वापस आ गई।';

  @override
  String get copyIsOther => 'यह फ़ाइल Tabiya की कॉपी नहीं है।';

  @override
  String get copyIsDamaged => 'यह कॉपी खराब है और काम नहीं आ सकती। कुछ नहीं बदला।';

  @override
  String get copyIsNewer => 'यह कॉपी नए Tabiya की है। पहले ऐप अपडेट करें।';

  @override
  String get copyFailed =>
      'यह नहीं हो पाया। देखें कि काफ़ी खाली जगह है, और दोबारा कोशिश करें। कुछ नहीं बदला।';

  @override
  String get restoreQuestion => 'यह कॉपी वापस लानी है?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines लाइनें',
      one: '$lines लाइन',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons पाठ',
      one: '$lessons पाठ',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles हल पहेलियाँ',
      one: '$puzzles हल पहेली',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games पूरी बाज़ियाँ',
      one: '$games पूरी बाज़ी',
    );
    return 'इसमें $_temp0, $_temp1, $_temp2 और $_temp3 हैं।';
  }

  @override
  String copyLastUsed(String date) {
    return 'आखिरी अभ्यास: $date।';
  }

  @override
  String get restoreWarning => 'यह इस डिवाइस की हर चीज़ की जगह ले लेगी, सेटिंग्स की भी।';

  @override
  String get replace => 'वापस लाएँ';

  @override
  String sourceAt(String address) {
    return 'इस वर्शन का सोर्स कोड यहाँ है: $address';
  }

  @override
  String get otherReplies => 'बाकी जवाब';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और जवाब सीखने बाकी',
      one: '1 और जवाब सीखना बाकी',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'बाकी हर जवाब सीख लिया';

  @override
  String get otherRepliesAbout =>
      'इस लाइन में विरोधी और क्या खेल सकता है, और उस पर आपका सबसे अच्छा जवाब। सीखे हुए जवाब दोहराई और क्विज़ में लौटते हैं।';

  @override
  String get learnNextReply => 'अगला सीखें';

  @override
  String replyTitle(String move) {
    return 'अगर $move हो तो?';
  }

  @override
  String replyAfterMove(String move) {
    return '$move के बाद';
  }

  @override
  String get replyAtStart => 'पहली चाल पर';

  @override
  String replyInThisLine(String move) {
    return 'इस लाइन में $move का जवाब है।';
  }

  @override
  String replyShare(int percent) {
    return '$percent% यह खेलते हैं';
  }

  @override
  String get replyRare => 'कम खेली जाती है';

  @override
  String get replyBest => 'इंजन की पहली पसंद';

  @override
  String get replyMistake => 'गलती';

  @override
  String get replyBlunder => 'गंभीर गलती';

  @override
  String get replyFalls => 'जाल में फँसती है';

  @override
  String get replyTraps => 'जाल बिछाती है';

  @override
  String replyTaught(String line) {
    return 'इसकी अपनी लाइन है: $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return '100 में से $percent खिलाड़ी यह चाल चुनते हैं।';
  }

  @override
  String get replyIdeaRare => 'कम खिलाड़ी यह चाल चुनते हैं।';

  @override
  String get replyIdeaBest => 'यह इंजन की पहली पसंद है।';

  @override
  String get replyIdeaMistake => 'यह गलती है, और अभी पता चलेगा क्यों।';

  @override
  String get replyIdeaFalls => 'यह ऐसी चीज़ लेती है जो बस मुफ़्त दिखती है।';

  @override
  String get replyIdeaTraps => 'यहाँ सीधा-सा जवाब गलत पड़ता है, इसलिए सावधान रहें।';

  @override
  String get replyIdeaSound => 'यह पूरी तरह सही चाल है, इसलिए जवाब तैयार रखें।';

  @override
  String replyNot(String move, String text) {
    return '$move नहीं। $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'इस लाइन के अंत में: $evaluation।';
  }

  @override
  String get replyMates => 'इसका अंत चेकमेट में होता है।';

  @override
  String get factSame => 'आपकी जानी हुई लाइन वाली ही चाल।';

  @override
  String get factTakesBack => 'वापस मारती है।';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादा',
      'knight': 'घोड़ा',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$square का $_temp0 मारती है।';
  }

  @override
  String get factCheck => 'चेक देती है।';

  @override
  String get factCastles => 'राजा को सुरक्षित करती है और एक हाथी को खेल में लाती है।';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'वज़ीर', 'other': 'राजा'});
    return '$square के $_temp0 को $_temp1 के सामने पिन करती है।';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$square के $_temp0 पर हमला करती है।';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$square के $_temp0 की रक्षा करती है।';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$_temp0 को खतरे से निकालती है।';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$_temp0 को खेल में लाती है।';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'प्यादे',
      'knight': 'घोड़े',
      'bishop': 'ऊँट',
      'rook': 'हाथी',
      'queen': 'वज़ीर',
      'other': 'राजा',
    });
    return '$square के $_temp0 के लिए जगह बनाती है।';
  }

  @override
  String factCentre(String square) {
    return 'सेंटर में $square के लिए लड़ती है।';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और जवाब सीखें',
      one: '1 और जवाब सीखें',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'बाकी जवाब सीख लिए';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'सफ़ेद ने', 'other': 'काले ने'});
    return '$_temp0 $move खेलकर आपकी लाइन छोड़ी। अब इसका जवाब सीखें।';
  }

  @override
  String get learnReply => 'जवाब सीखें';

  @override
  String get unsoundNote =>
      'सच बात: सबसे अच्छे जवाबों के आगे यह गैम्बिट हारता है। यह बाज़ियाँ इसलिए जीतता है क्योंकि वे जवाब ढूँढना मुश्किल है।';

  @override
  String get unsoundTag => 'इंजन को इस पर भरोसा नहीं';
}
