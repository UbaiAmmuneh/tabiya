// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class StringsTr extends Strings {
  StringsTr([String locale = 'tr']) : super(locale);

  @override
  String get close => 'Kapat';

  @override
  String get tabToday => 'Bugün';

  @override
  String get tabOpenings => 'Açılışlar';

  @override
  String get openingsUnreadable => 'Açılışlar okunamadı. Onarmak için uygulamayı yeniden yükle.';

  @override
  String get whenYouPlayWhite => 'Beyazla oynarken';

  @override
  String get whenYouPlayBlack => 'Siyahla oynarken';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count varyant',
      one: '1 varyant',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return '$total varyanttan $learned tanesi öğrenildi';
  }

  @override
  String get learnFirstLine => 'İlk varyantı öğren';

  @override
  String get learnNextLine => 'Sıradaki varyantı öğren';

  @override
  String get tierStarter => 'Başlangıç varyantı';

  @override
  String get tierClub => 'Kulüp varyantı';

  @override
  String get tierAdvanced => 'İleri varyant';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, ayrıldığı hamle: $move';
  }

  @override
  String get lineLearned => 'Öğrenildi';

  @override
  String moveOf(int number, int total) {
    return 'Hamle $number / $total';
  }

  @override
  String get chessBoard => 'Satranç tahtası';

  @override
  String get theIdea => 'Ana fikir';

  @override
  String get start => 'Başla';

  @override
  String get whatNextInGame => 'Oyunda sırada ne yapmalı';

  @override
  String get threatsFirst =>
      'Önce her zaman rakibin hamlesinin neye saldırdığına bak. Plan bekleyebilir.';

  @override
  String get allFromMemory => 'Bütün hamleleri ezberden oynadın.';

  @override
  String someFromMemory(int clean, int total) {
    return '$total hamlenin $clean tanesini yardımsız oynadın. Diğerleri daha erken geri gelecek.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move iyi ama bu varyant değil';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason Bu varyantta oynanan hamleyi bul.';
  }

  @override
  String isAMistake(String move) {
    return '$move burada hata';
  }

  @override
  String theMoveIs(String move) {
    return 'Doğru hamle: $move';
  }

  @override
  String get notThatMove => 'O hamle değil';

  @override
  String get tryAgain => 'Son hamlenin neyi değiştirdiğini düşün, sonra yeniden dene.';

  @override
  String playMove(String move) {
    return '$move oyna';
  }

  @override
  String get watchOpeningMoves => 'Açılış hamlelerini izle';

  @override
  String rightMove(String move) {
    return 'Doğru: $move';
  }

  @override
  String get whereDoesPieceGo => 'İşaretli taş nereye gider?';

  @override
  String get yourMove => 'Sıra sende';

  @override
  String whitePlayed(String move) {
    return 'Beyaz $move oynadı.';
  }

  @override
  String blackPlayed(String move) {
    return 'Siyah $move oynadı.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'Son hamlen $move: $reason';
  }

  @override
  String get playFromStart => 'Varyantı baştan oyna.';

  @override
  String get showThePiece => 'Taşı göster';

  @override
  String get showTheMove => 'Hamleyi göster';

  @override
  String get practiseAgain => 'Yeniden çalış';

  @override
  String get finish => 'Bitir';

  @override
  String get continueAction => 'Devam';

  @override
  String get settings => 'Ayarlar';

  @override
  String get startWithOneLine => 'Tek varyantla başla';

  @override
  String get firstDayExplained =>
      'Bugün birkaç hamle öğren. Tam unutmak üzereyken tekrar için karşına gelecekler.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Bugün yaklaşık $minutes dakika',
      one: 'Bugün yaklaşık 1 dakika',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'İstediğin yerde durup sonra devam edebilirsin.';

  @override
  String get doneForToday => 'Bugünlük bitti';

  @override
  String get doneExplained =>
      'Hamlelerin yeniden görme zamanı gelince karşına çıkacak. Açılışlar bölümünden her zaman yenilerini öğrenebilirsin.';

  @override
  String get startSession => 'Başla';

  @override
  String get continueSession => 'Devam et';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hamleyi tekrar et',
      one: '1 hamleyi tekrar et',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'Tekrar edilecek bir şey kalmadı';

  @override
  String get stepNewLine => 'Yeni bir varyant öğren';

  @override
  String get stepNewLineDone => 'Yeni varyant öğrenildi';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count soru yanıtla',
      one: '1 soru yanıtla',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'Test bitti';

  @override
  String courseAndLine(String course, String line) {
    return '$course: $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days günlük çalışma',
      one: '1 günlük çalışma',
      zero: 'Seri başlatmak için bugün çalış',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'Haftada iki dinlenme günü seriyi bozmaz.';

  @override
  String get practise => 'Çalış';

  @override
  String get quickQuiz => 'Hızlı test';

  @override
  String get quickQuizExplained => 'Varyantlarından on karışık soru';

  @override
  String get speedRun => 'Hız turu';

  @override
  String get speedRunExplained => 'Bir dakika, ilk hatada biter';

  @override
  String speedRunBest(int count) {
    return 'Bir dakika, ilk hatada biter. En iyin: $count';
  }

  @override
  String get weeklyExam => 'Haftalık sınav';

  @override
  String get weeklyExamExplained => 'Bildiğin her şeyden yirmi soru';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün sonra yeniden',
      one: 'Yarın yeniden',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'Öğrendiğim açılışlar';

  @override
  String get chooseOpeningsExplained =>
      'Yeni varyantlar bunlardan gelir. Beyazla bir, 1. e4 hamlesine karşı bir ve 1. d4 hamlesine karşı bir açılış her oyuna yeter.';

  @override
  String get learning => 'Öğreniliyor';

  @override
  String get addOpening => 'Bu açılışı öğren';

  @override
  String get removeOpening => 'Bu açılışı önerme';

  @override
  String get searchOpenings => 'Tüm açılışlarda ara';

  @override
  String get searchHint => 'Ad, kod veya hamleler';

  @override
  String get clearSearch => 'Temizle';

  @override
  String get noOpeningFound =>
      'Eşleşen açılış yok. Adın bir kısmını, C50 gibi bir kod ya da e4 e5 gibi hamleler yazmayı dene.';

  @override
  String openingCount(int count) {
    return 'Adı olan $count açılışın hepsi';
  }

  @override
  String get back => 'Bir hamle geri';

  @override
  String get forward => 'Bir hamle ileri';

  @override
  String get whatPeoplePlay => 'Burada neler oynanıyor';

  @override
  String get noStatistics => 'Bir şey söylemek için bu konuma ulaşan oyun çok az.';

  @override
  String shareOfGames(int percent) {
    return '%$percent';
  }

  @override
  String taughtIn(String course) {
    return 'Şu kursta öğren: $course';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hamleyi tekrar et',
      one: '1 hamleyi tekrar et',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'Beni sına';

  @override
  String get fromMemory => 'Ezberden oyna';

  @override
  String get learnAgain => 'Yeniden öğren';

  @override
  String get punishLine => 'Hatayı cezalandır';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz’ın', 'other': 'Siyah’ın'});
    return '$_temp0 tehdidi $move. $text';
  }

  @override
  String allows(String move, String reply) {
    return '$move hamlesi $reply cevabına izin veriyor.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move hamlesi $reply cevabına ve $count hamlede mata izin veriyor.',
      one: '$move hamlesi $reply cevabına izin veriyor, bu da mat.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'O da iyi bir hamle. Bu varyantta oynananı bul.';

  @override
  String lookAgain(String move) {
    return '$move hamlesine yeniden bakalım';
  }

  @override
  String questionOf(int number, int total) {
    return 'Soru $number / $total';
  }

  @override
  String get askFindMove => 'Ne oynarsın?';

  @override
  String get askCompleteLine => 'Varyantın devamını oyna';

  @override
  String get askBlindfold => 'Hamleleri aklından takip et, sonra kendi hamleni oyna';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0 hata yaptı. Cezalandır';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0 neyi tehdit ediyor?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz’ın', 'other': 'Siyah’ın'});
    return '$_temp0 sırada oynayacağı hamleyi yap.';
  }

  @override
  String askWhy(String move) {
    return 'Neden $move?';
  }

  @override
  String get askName => 'Bu hangi açılış?';

  @override
  String get askPlan => 'Burada planın ne?';

  @override
  String get askStructure => 'Hangi varyant bu piyon yapısıyla biter?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Atın eksik',
      'bishop': 'Filin eksik',
      'rook': 'Kalen eksik',
      'other': 'Vezirin eksik',
    });
    return '$_temp0. Yeri neresi?';
  }

  @override
  String askHomeHow(String square, String line) {
    return '$square karesinden başlamıştı. Şu varyanttaki karesine dokun: $line.';
  }

  @override
  String askVerdict(String move) {
    return '$move burada iyi mi?';
  }

  @override
  String get askOrder => 'İki hamleyi de oynamak istiyorsun. Hangisi önce?';

  @override
  String get goodMove => 'İyi hamle';

  @override
  String get mistake => 'Hata';

  @override
  String get correct => 'Doğru';

  @override
  String get incorrect => 'Tam değil';

  @override
  String theAnswerIs(String answer) {
    return 'Cevap: $answer.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'Tehdit $move. $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move iyi. $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move burada hata. $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return 'Önce $move gelir. $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'Gideceği kare: $square. $reason';
  }

  @override
  String alsoGood(String move) {
    return '$move de iyi ama senin varyantında başka bir hamle var.';
  }

  @override
  String get next => 'İleri';

  @override
  String get seeResult => 'Sonucu gör';

  @override
  String quizResult(int correct, int total) {
    return '$total sorudan $correct doğru';
  }

  @override
  String get allRight => 'Bütün cevaplar doğru.';

  @override
  String get worthAnotherLook => 'Bir daha bakmaya değer';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yanlış',
      one: '1 yanlış',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'Soru türüne göre';

  @override
  String scoreOf(int correct, int total) {
    return '$correct / $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hamle bulundu',
      one: '1 hamle bulundu',
      zero: 'Bu sefer hamle yok',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'Şimdiye kadarki en iyi turun: $count.';
  }

  @override
  String get speedNewBest => 'Bu şimdiye kadarki en iyi turun.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds sn';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'Hamleyi bul',
      'completeLine': 'Varyantı tamamla',
      'why': 'Neden bu hamle',
      'nameOpening': 'Açılışı bil',
      'plan': 'Planı bul',
      'punish': 'Hatayı cezalandır',
      'threat': 'Tehdidi gör',
      'structure': 'Piyonları tanı',
      'pieceHome': 'Taşı yerleştir',
      'goodOrBad': 'İyi mi kötü mü',
      'moveOrder': 'Hamle sırası',
      'other': 'Gözü kapalı',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'Ne kadar iyi hatırlamak istiyorsun';

  @override
  String get recallExplained => 'Hedef yükseldikçe tekrar artar, unutulan hamle azalır.';

  @override
  String recallOption(int percent) {
    return '%$percent';
  }

  @override
  String get recallLow => 'Daha az tekrar';

  @override
  String get recallNormal => 'Önerilen';

  @override
  String get recallHigh => 'Daha çok tekrar';

  @override
  String get privacyPolicy => 'Gizlilik politikası';

  @override
  String get helpAndContact => 'Yardım ve iletişim';

  @override
  String get opensInBrowser => 'Tarayıcıda açılır';

  @override
  String pageNotOpened(String address) {
    return 'Bu sayfa açılamadı. Adresi: $address';
  }

  @override
  String get licences => 'Lisanslar ve emeği geçenler';

  @override
  String get tabPlay => 'Oyna';

  @override
  String levelNumber(int number) {
    return 'Seviye $number';
  }

  @override
  String levelRating(int rating) {
    return 'Yaklaşık $rating puan.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'Yeni başlayan hataları yapar, hem de bolca.',
      'casual': 'İnsanlar gibi basit tehditleri görür, bazılarını kaçırır.',
      'club': 'Kulüp oyuncusu gibi oynar, hatalarıyla birlikte.',
      'held': 'Gücü kısılmış bir motor. Çoğu hatayı cezalandırır.',
      'other': 'Hiç kısıtlanmamış motor, yalnızca kısa düşünür.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'Antrenörle birlikte yendin.';

  @override
  String get beaten => 'Onu yendin.';

  @override
  String get youPlay => 'Senin rengin';

  @override
  String get playWhite => 'Beyaz';

  @override
  String get playBlack => 'Siyah';

  @override
  String get playEither => 'Fark etmez';

  @override
  String get helpTitle => 'Yardım';

  @override
  String get withCoach => 'Antrenörle';

  @override
  String get serious => 'Ciddi';

  @override
  String get coachExplained =>
      'Antrenör büyük bir hatadan önce uyarır, ipucu verir ve hamleni geri almana izin verir. Oyun puanlanmaz.';

  @override
  String get seriousUnrated =>
      'Yardım yok, geri alma yok. İlk hamleden başlamadığı için oyun puanlanmaz.';

  @override
  String get seriousExplained => 'Yardım yok, geri alma yok. Sonuç puanını değiştirir.';

  @override
  String get clockTitle => 'Saat';

  @override
  String get noClock => 'Saatsiz';

  @override
  String get otherClock => 'Özel';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Her oyuncuya $count dakika',
      one: 'Her oyuncuya 1 dakika',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Her hamleden sonra $count saniye eklenir',
      one: 'Her hamleden sonra 1 saniye eklenir',
      zero: 'Hamleden sonra süre eklenmez',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'Bu saati kullan';

  @override
  String clockMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes dk + $seconds sn';
  }

  @override
  String get openingTitle => 'Açılış';

  @override
  String get anyOpening => 'Herhangi bir açılış';

  @override
  String get rehearseExplained =>
      'Bilgisayar açılışı insanların oynadığı gibi takip eder, sonra kendi başına oynar.';

  @override
  String get startPosition => 'Kendi konumun';

  @override
  String get pastePosition => 'Konum yapıştır';

  @override
  String get pasteExplained =>
      'Satranç programlarının tek satırlık biçimi olan FEN ile bir konum yapıştır.';

  @override
  String get positionInvalid => 'Bu konumdan bir oyun başlayamaz.';

  @override
  String get usePosition => 'Bu konumu kullan';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get startGame => 'Oyunu başlat';

  @override
  String get carryOn => 'Devam et';

  @override
  String moveNumber(int move) {
    return 'Hamle $move';
  }

  @override
  String get twoPlayers => 'İki oyuncu';

  @override
  String get twoPlayersExplained => 'Bu cihazda sırayla oynayın.';

  @override
  String get yourGames => 'Oyunların';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biten oyun.',
      one: '1 biten oyun.',
      zero: 'Henüz biten oyun yok.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'Hataların';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oyunlarından çözülecek $count konum.',
      one: 'Oyunlarından çözülecek 1 konum.',
      zero: 'Şu an çözülecek bir şey yok.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'Puanın: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ciddi oyun daha oynayınca oturur.',
      one: '1 ciddi oyun daha oynayınca oturur.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'Seviye $number düşünüyor';
  }

  @override
  String coachLooking(String move) {
    return 'Antrenör $move hamlesine bakıyor';
  }

  @override
  String get inCheck => 'Şah altındasın.';

  @override
  String get makeFirstMove => 'İlk hamleyi yap.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz’da', 'other': 'Siyah’ta'});
    return 'Sıra $_temp0';
  }

  @override
  String get earlierPosition => 'Önceki bir konum';

  @override
  String get earlierPositionExplained => 'Oynamaya devam etmek için son hamleye git.';

  @override
  String somethingBetter(String move) {
    return '$move hamlesinden daha iyisi var';
  }

  @override
  String get wouldBeDraw => 'Bu, oyunu beraberlikle bitirir.';

  @override
  String get lookAgainExplained => 'Geri al ve daha güçlü bir hamle ara ya da devam et.';

  @override
  String strongAnswer(String reply) {
    return 'Güçlü cevap: $reply.';
  }

  @override
  String get takeItBack => 'Geri al';

  @override
  String get playAnyway => 'Yine de oyna';

  @override
  String ownLinePlays(String move) {
    return 'Kendi varyantında burada $move oynanıyor';
  }

  @override
  String coursePlays(String course, String move) {
    return '$course burada $move oynuyor';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Beyaz’ın $move hamlesi',
      'other': 'Siyah’ın $move hamlesi',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'Yeni oyun';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move ile $count hamlede zorunlu mat.',
      one: '$move ile mat.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'piyonu',
      'knight': 'atı',
      'bishop': 'fili',
      'rook': 'kaleyi',
      'queen': 'veziri',
      'other': 'şahı',
    });
    return '$move hamlesi $square karesindeki $_temp0 bedavaya alıyor.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'piyonu',
      'knight': 'atı',
      'bishop': 'fili',
      'rook': 'kaleyi',
      'queen': 'veziri',
      'other': 'şahı',
    });
    return '$move hamlesi $square karesindeki $_temp0 kazanıyor.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(lost, {
      'pawn': 'piyonun',
      'knight': 'atın',
      'bishop': 'filin',
      'rook': 'kalenin',
      'queen': 'vezirin',
      'other': 'şahın',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'piyon',
      'knight': 'at',
      'bishop': 'fil',
      'rook': 'kale',
      'queen': 'vezir',
      'other': 'şah',
    });
    return '$move hamlesi, kaybedilen $_temp0 karşılığında bir $_temp1 geri alıyor.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(given, {
      'pawn': 'piyon',
      'knight': 'at',
      'bishop': 'fil',
      'rook': 'kale',
      'queen': 'vezir',
      'other': 'şah',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'piyon',
      'knight': 'at',
      'bishop': 'fil',
      'rook': 'kale',
      'queen': 'vezir',
      'other': 'şah',
    });
    return '$move hamlesi bir $_temp0 karşılığında bir $_temp1 kazanıyor.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'piyona',
      'knight': 'ata',
      'bishop': 'file',
      'rook': 'kaleye',
      'queen': 'vezire',
      'other': 'şaha',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'piyona',
      'knight': 'ata',
      'bishop': 'file',
      'rook': 'kaleye',
      'queen': 'vezire',
      'other': 'şaha',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'piyonu',
      'knight': 'atı',
      'bishop': 'fili',
      'rook': 'kaleyi',
      'queen': 'veziri',
      'other': 'şahı',
    });
    return '$move hamlesi aynı anda $_temp0 ve $_temp1 saldırıp $_temp2 kazanıyor.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'iki ata',
      'bishop': 'iki file',
      'rook': 'iki kaleye',
      'other': 'iki vezire',
    });
    return '$move hamlesi aynı anda $_temp0 saldırıp birini kazanıyor.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(behind, {
      'pawn': 'piyon',
      'knight': 'at',
      'bishop': 'fil',
      'rook': 'kale',
      'queen': 'vezir',
      'other': 'şah',
    });
    String _temp1 = intl.Intl.selectLogic(pinned, {
      'pawn': 'piyonu',
      'knight': 'atı',
      'bishop': 'fili',
      'rook': 'kaleyi',
      'queen': 'veziri',
      'other': 'şahı',
    });
    return '$move hamlesi, arkasında $_temp0 duran $_temp1 açmaza alıp kazanıyor.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'piyona',
      'knight': 'ata',
      'bishop': 'file',
      'rook': 'kaleye',
      'queen': 'vezire',
      'other': 'şaha',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'piyon',
      'knight': 'at',
      'bishop': 'fil',
      'rook': 'kale',
      'queen': 'vezir',
      'other': 'şah',
    });
    return '$move hamlesi $_temp0 saldırıyor. O çekilince arkasındaki $_temp1 gidiyor.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'Vezir kanadına bak.',
      'kingside': 'Şah kanadına bak.',
      'other': 'Merkeze bak.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'İşaretli taşı oyna.';

  @override
  String get hintMove => 'İşaretli hamleyi oyna.';

  @override
  String get hint => 'İpucu';

  @override
  String get takeBack => 'Geri al';

  @override
  String get gameMenu => 'Diğer';

  @override
  String get resign => 'Terk et';

  @override
  String get resignQuestion => 'Bu oyunu terk etmek istiyor musun?';

  @override
  String get offerDraw => 'Beraberlik teklif et';

  @override
  String get agreeDraw => 'Beraberlikte anlaş';

  @override
  String drawDeclined(int number) {
    return 'Seviye $number beraberlik istemiyor, oyuna devam ediyor.';
  }

  @override
  String get turnBoard => 'Tahtayı çevir';

  @override
  String get turnEveryMove => 'Her hamleden sonra tahtayı çevir';

  @override
  String get engineFailed => 'Bilgisayar yanıt vermedi';

  @override
  String get engineFailedExplained =>
      'Oyunun kaydedildi. Yeniden dene ya da kapatıp sonra devam et.';

  @override
  String get askAgain => 'Yeniden dene';

  @override
  String get youWon => 'Kazandın';

  @override
  String get youLost => 'Kaybettin';

  @override
  String get draw => 'Berabere';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0 kazandı';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'Mat.',
      'stalemate': 'Pat: kurallı hamle yok ve şah tehdit altında değil.',
      'insufficientMaterial': 'İki tarafta da mat edecek kadar taş kalmadı.',
      'repetition': 'Aynı konum üçüncü kez oluştu.',
      'fiftyMoves': 'Elli hamle boyunca taş alınmadı ve piyon oynanmadı.',
      'timeout': 'Süre bitti.',
      'resignation': 'Karşı taraf terk etti.',
      'other': 'İki taraf anlaştı.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'Oyunu terk ettin.';

  @override
  String get timeoutDraw => 'Süre bitti ama karşı taraf hiçbir şekilde mat edemezdi.';

  @override
  String ratingChanged(int before, int after) {
    return 'Puanın $before iken $after oldu.';
  }

  @override
  String get reviewGame => 'Oyunu incele';

  @override
  String get playAgain => 'Yeniden oyna';

  @override
  String get gameReview => 'Oyun incelemesi';

  @override
  String get reviewing => 'Oyun inceleniyor';

  @override
  String get reviewWaitsForPhone =>
      'Cihaz çok ısındı. Soğuyunca inceleme kendiliğinden devam eder.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'Cihaz sıcak, bu yüzden inceleme ağır ilerliyor.',
      'warm': 'Cihaz ılık, bu yüzden inceleme ağır ilerliyor.',
      'saving': 'Cihaz güç tasarrufunda, bu yüzden inceleme ağır ilerliyor.',
      'busy': 'Cihaz meşgul, bu yüzden inceleme ağır ilerliyor.',
      'other': 'Pil az, bu yüzden inceleme ağır ilerliyor.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return '$total konumdan $done tanesi';
  }

  @override
  String get reviewStopped => 'İnceleme durdu';

  @override
  String get reviewStoppedExplained => 'Şimdiye kadar bulunanlar kaydedildi.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0: %$percent isabet';
  }

  @override
  String get chancesGraph => 'Oyun boyunca Beyaz’ın kazanma şansı';

  @override
  String get keyMoments => 'Kritik anlar';

  @override
  String get noKeyMoments => 'Bu oyunda senin tarafında büyük hata yok.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'Bilinen bir açılış hamlesi',
      'best': 'En iyi hamle',
      'good': 'İyi bir hamle',
      'inaccuracy': 'Küçük bir hata',
      'mistake': 'Bir hata',
      'other': 'Büyük bir hata',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'Daha iyisi $move idi.';
  }

  @override
  String get startOfGame => 'Oyunun başı';

  @override
  String leftOwnLine(String move, String expected) {
    return '$move ile kendi varyantından çıktın. Varyantta $expected oynanıyor.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return '$move ile $course dışına çıktın. Varyantta $expected oynanıyor.';
  }

  @override
  String get practiseLine => 'Bu varyantı çalış';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu oyundaki $count hata artık alıştırma oldu.',
      one: 'Bu oyundaki 1 hata artık alıştırma oldu.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'Çöz';

  @override
  String findBetter(String move) {
    return 'Burada $move oynadın. Daha iyisini bul.';
  }

  @override
  String get showAnswer => 'Cevabı göster';

  @override
  String goodToo(String move, String best) {
    return '$move de iyi. En iyisi $best idi.';
  }

  @override
  String notBetter(String move) {
    return '$move doğru cevap değil';
  }

  @override
  String get mistakesDone => 'Çözülecek bir şey kalmadı';

  @override
  String get mistakesDoneExplained =>
      'Çözdüğün konumlar unutmadan önce geri gelir. Yenileri oyunlarını inceledikçe eklenir.';

  @override
  String get searchGames => 'Oyunlarında ara';

  @override
  String get searchGamesHint => 'Açılış, seviye veya sonuç';

  @override
  String get noGameFound => 'Eşleşen oyun yok.';

  @override
  String get noGamesYet => 'Biten oyunlar burada görünür, incelemeye hazır olur.';

  @override
  String wonAgainst(int number) {
    return 'Seviye $number karşısında galibiyet';
  }

  @override
  String lostAgainst(int number) {
    return 'Seviye $number karşısında yenilgi';
  }

  @override
  String drewAgainst(int number) {
    return 'Seviye $number ile beraberlik';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'İki oyuncu, Beyaz kazandı',
      'black': 'İki oyuncu, Siyah kazandı',
      'other': 'İki oyuncu, berabere',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hamle',
      one: '1 hamle',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'Bilgisayara karşı oyna';

  @override
  String get playFromHere => 'Buradan oyna';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz’ın', 'other': 'Siyah’ın'});
    return '$_temp0 kalan süresi: $time';
  }

  @override
  String get tabLearn => 'Öğren';

  @override
  String get learnUnreadable => 'Dersler okunamadı. Onarmak için uygulamayı yeniden yükle.';

  @override
  String get goOnWith => 'Şuradan devam et';

  @override
  String get startHere => 'Buradan başla';

  @override
  String get allLessonsDone => 'Bütün dersleri bitirdin.';

  @override
  String get allLessonsDoneExplained => 'İstediğini tekrarla ya da bulmacalarla devam et.';

  @override
  String get startLesson => 'Derse başla';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ders',
      one: '1 ders',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return '$total dersten $done tanesi bitti';
  }

  @override
  String get lessonNotStarted => 'Henüz yapılmadı';

  @override
  String get lessonDoneClean => 'Hatasız bitti';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hatayla bitti',
      one: '1 hatayla bitti',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'Ders bitti';

  @override
  String get lessonFinishedClean => 'Tek bir hata yok.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yolda $count hata oldu. Akılda böyle kalır.',
      one: 'Yolda bir hata oldu. Akılda böyle kalır.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'Sıradaki ders: $title';
  }

  @override
  String get nextLesson => 'Sıradaki ders';

  @override
  String stepOf(int step, int steps) {
    return 'Adım $step / $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return '$found / $wanted bulundu';
  }

  @override
  String get notThatSquare => 'O kare değil';

  @override
  String get lookAgainAtBoard => 'Tahtaya yeniden bak.';

  @override
  String get showOneSquare => 'Birini göster';

  @override
  String notWhatIsAsked(String move) {
    return '$move kurallı ama dersin istediği bu değil.';
  }

  @override
  String notTheBestMove(String move) {
    return '$move olmadı. Daha güçlüsünü ara.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '$move de iyi. Dersin aklındaki $expected idi.';
  }

  @override
  String get notThatAnswer => 'O değil';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıldız kaldı',
      one: '1 yıldız kaldı',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves hamle, olabilecek en azı.',
      one: 'Tek hamle, olabilecek en azı.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return '$moves hamlede yaptın. $fewest hamlede yapılabiliyor.';
  }

  @override
  String get tryForFewer => 'Daha azıyla dene';

  @override
  String get winThis => 'Kazan. Bilgisayar elinden geldiğince savunur.';

  @override
  String get holdThis => 'Beraberliği koru. Bilgisayar kazanmaya çalışır.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Şu ana kadar $count hamle',
      one: 'Şu ana kadar 1 hamle',
      zero: 'Sıra sende',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'Bilgisayar düşünüyor';

  @override
  String winSlips(String move) {
    return '$move ile kazanç kaçıyor';
  }

  @override
  String drawSlips(String move) {
    return '$move kaybettiriyor';
  }

  @override
  String slipAnswer(String reply) {
    return 'Cevap $reply. Hamlen geri alındı, başka bir hamle dene.';
  }

  @override
  String get slipStalemate =>
      'Bu pat, yalnızca beraberlik. Hamlen geri alındı, başka bir hamle dene.';

  @override
  String get slipDraw => 'Bundan sonra kimse kazanamaz. Hamlen geri alındı, başka bir hamle dene.';

  @override
  String get engineSilent => 'Bilgisayar yanıt vermiyor';

  @override
  String get engineSilentExplained => 'Derse devam edip bu oyun sonunu sonra oynayabilirsin.';

  @override
  String puzzleOf(int number, int total) {
    return 'Bulmaca $number / $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz’da', 'other': 'Siyah’ta'});
    return 'Sıra $_temp0. En iyi hamleyi bul.';
  }

  @override
  String get puzzleKeepGoing => 'Doğru. Sırada ne var?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$total bulmacadan $clean tanesi ilk denemede',
      one: '$total bulmacadan 1 tanesi ilk denemede',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'Bulmacalar okunamadı';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'At',
      'bishop': 'Fil',
      'rook': 'Kale',
      'other': 'Vezir',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'Bulmacalar';

  @override
  String get puzzlesExplained =>
      'Gerçek oyunlardan konumlar: bir taraf bir şey kazanabilir ya da oyunu kurtarabilir.';

  @override
  String yourPuzzleRating(int rating) {
    return 'Bulmaca puanın: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'Bulmaca puanın: $rating. Henüz oturuyor.';
  }

  @override
  String get puzzlesMixed => 'Karışık bulmacalar';

  @override
  String get puzzlesMixedExplained => 'Her türden, gücüne göre zorlukta';

  @override
  String get puzzlesAgain => 'Kaçırdıkların';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulmacanın sırası yine geldi',
      one: '1 bulmacanın sırası yine geldi',
      zero: 'Şu an sırası gelen yok',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'Üç dakikalık tur';

  @override
  String get puzzleStormExplained => 'Çözebildiğin kadar çöz. Gittikçe zorlaşır.';

  @override
  String get puzzleStreak => 'İlk hataya kadar';

  @override
  String get puzzleStreakExplained => 'Saat yok ama tek hata bitirir.';

  @override
  String get puzzlesByTheme => 'Temaya göre';

  @override
  String get puzzlesByThemeExplained => 'Çatal, açmaz, mat ve oyun sonu';

  @override
  String get puzzlesByOpening => 'Açılışa göre';

  @override
  String get puzzlesByOpeningExplained => 'O açılışla başlayan oyunlardan';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulmaca',
      one: '1 bulmaca',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'Şu an tekrar edilecek bir şey yok';

  @override
  String get noPuzzlesDueExplained =>
      'Kaçırdığın bulmaca ertesi gün geri gelir, sonra gittikçe seyrek.';

  @override
  String get nextPuzzle => 'Sıradaki bulmaca';

  @override
  String get newRun => 'Yeni tur';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return '$total bulmacadan $solved tanesi çözüldü';
  }

  @override
  String timeLeft(String time) {
    return '$time kaldı';
  }

  @override
  String get puzzleSolvedLate => 'Çözüldü ama ilk denemede değil';

  @override
  String puzzleRated(int rating) {
    return 'Bu bulmacanın puanı $rating.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'Bulmaca puanın artık $rating, $change arttı.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'Bulmaca puanın artık $rating, $change düştü.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'Bulmaca puanın $rating olarak kaldı.';
  }

  @override
  String get puzzleComesBack => 'Bulmaca yarın geri gelecek.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kaçırdığın $count bulmaca yarın geri gelecek.',
      one: 'Kaçırdığın bulmaca yarın geri gelecek.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'Bunu daha önce kaçırmıştın.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çözüldü',
      one: '1 çözüldü',
      zero: 'Çözülen her bulmaca sayılır.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Üst üste $count',
      one: 'Üst üste 1',
      zero: 'Tek hata turu bitirir.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulmaca çözüldü',
      one: '1 bulmaca çözüldü',
      zero: 'Bu sefer çözülen yok',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'Bu şimdiye kadarki en iyi turun.';

  @override
  String runBest(int best) {
    return 'En iyin: $best.';
  }

  @override
  String get puzzlesDone => 'Sonuncusu buydu';

  @override
  String get endings => 'Oyun sonları';

  @override
  String get endingsExplained => 'Elinden geldiğince savunan bilgisayara karşı sonuna kadar oyna.';

  @override
  String endingsDone(int done, int total) {
    return '$done / $total bitti';
  }

  @override
  String get endingWin => 'Kazan';

  @override
  String get endingDraw => 'Beraberliği koru';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves hamlede kazanıldı',
      one: '1 hamlede kazanıldı',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'Beraberlik korundu';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'Taktik',
      'mates': 'Matlar',
      'attack': 'Saldırılar',
      'pawns': 'Piyonlar',
      'other': 'Oyun sonları',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'Bedava taşı al',
      'fork': 'Çatal',
      'pin': 'Açmaz',
      'skewer': 'Şiş',
      'discoveredAttack': 'Açarak saldırı',
      'discoveredCheck': 'Açarak şah',
      'doubleCheck': 'Çifte şah',
      'capturingDefender': 'Savunucuyu al',
      'deflection': 'Savunucuyu uzaklaştır',
      'attraction': 'Taşı kötü kareye çek',
      'interference': 'Savunma hattını kes',
      'clearance': 'Yolu boşalt',
      'xRayAttack': 'Taşın içinden saldırı',
      'intermezzo': 'Ara hamle',
      'trappedPiece': 'Taşı tuzağa düşür',
      'sacrifice': 'Feda',
      'quietMove': 'Sessiz hamle',
      'defensiveMove': 'Savunmayı bul',
      'mateIn1': 'Bir hamlede mat',
      'mateIn2': 'İki hamlede mat',
      'mateIn3': 'Üç hamlede mat',
      'mateIn4': 'Dört hamlede mat',
      'backRankMate': 'Son yatay matı',
      'smotheredMate': 'Boğmaca matı',
      'operaMate': 'Opera matı',
      'anastasiaMate': 'Anastasia matı',
      'arabianMate': 'Arap matı',
      'bodenMate': 'Boden matı',
      'hookMate': 'Kanca matı',
      'epauletteMate': 'Apolet matı',
      'dovetailMate': 'Güvercin kuyruğu matı',
      'swallowstailMate': 'Kırlangıç kuyruğu matı',
      'pillsburysMate': 'Pillsbury matı',
      'morphysMate': 'Morphy matı',
      'doubleBishopMate': 'İki fil matı',
      'blindSwineMate': 'Yedinci yatayda iki kale',
      'kingsideAttack': 'Şah kanadında saldırı',
      'queensideAttack': 'Vezir kanadında saldırı',
      'exposedKing': 'Açıkta kalan şah',
      'attackingF2F7': 'f2 veya f7’ye saldırı',
      'advancedPawn': 'İlerlemiş piyon',
      'promotion': 'Terfi',
      'underPromotion': 'Vezir dışı terfi',
      'enPassant': 'Geçerken alma',
      'pawnEndgame': 'Piyon oyun sonları',
      'rookEndgame': 'Kale oyun sonları',
      'queenEndgame': 'Vezir oyun sonları',
      'queenRookEndgame': 'Vezir ve kale oyun sonları',
      'bishopEndgame': 'Fil oyun sonları',
      'knightEndgame': 'At oyun sonları',
      'other': 'İyi hamle kalmadı',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'Cevap $move idi. Bulmaca yarın geri gelecek.';
  }

  @override
  String get puzzleStormMiss => 'Bu on saniyeye mal olur.';

  @override
  String puzzleThemesWere(String themes) {
    return 'Temalar: $themes.';
  }

  @override
  String get skip => 'Atla';

  @override
  String get welcomeExplained =>
      'Açılışlar, dersler, bulmacalar ve bilgisayara karşı oyunlar. Her şey cihazında durur ve bağlantı olmadan çalışır.';

  @override
  String get cannotRead => 'Bir şey okunamadı';

  @override
  String get cannotReadExplained =>
      'İlerlemen veya dersler açılmadı. Hiçbir şey silinmedi. Yeniden dene, işe yaramazsa uygulamayı kapatıp bir daha aç.';

  @override
  String playItAgain(String move) {
    return '$move hamlen kontrol edilmedi ve sayılmıyor. Yeniden oyna ya da başka bir hamle dene.';
  }

  @override
  String get howMuchChess => 'Ne kadar satranç biliyorsun?';

  @override
  String get experienceNone => 'Satrançta yeniyim';

  @override
  String get experienceNoneAbout => 'Taşların nasıl hareket ettiğiyle başla.';

  @override
  String get experienceRules => 'Kuralları biliyorum';

  @override
  String get experienceRulesAbout => 'Ara sıra oynarım.';

  @override
  String get experienceClub => 'Sık oynarım';

  @override
  String get experienceClubAbout => 'Bazı açılışları ve yaygın taktikleri bilirim.';

  @override
  String get experienceAdvanced => 'Turnuvalarda oynarım';

  @override
  String get experienceAdvancedAbout => 'Derinlik arıyorum.';

  @override
  String get whatDoYouWant => 'En çok ne istiyorsun?';

  @override
  String get goalAll => 'Her şeyden biraz';

  @override
  String get goalAllAbout => 'Sırayla açılış, ders ve bulmaca.';

  @override
  String get goalOpenings => 'Açılış öğrenmek';

  @override
  String get goalOpeningsAbout => 'Çoğu gün yeni bir varyant.';

  @override
  String get goalSkills => 'Daha iyi oynamak';

  @override
  String get goalSkillsAbout => 'Açılıştan önce taktik, plan ve oyun sonu.';

  @override
  String get howLongEachDay => 'Her gün ne kadar çalışmak istiyorsun?';

  @override
  String get howLongEachDayAbout =>
      'Her gün biraz, haftada bir çoktan iyidir. Bunu istediğin zaman değiştirebilirsin.';

  @override
  String minutesADay(int minutes) {
    return '$minutes dakika';
  }

  @override
  String get threeOpenings => 'Her oyuna üç açılış';

  @override
  String get threeOpeningsAbout =>
      'Başlangıç için sana uygun olanlar bunlar. İstediğini şimdi ya da sonra değiştir.';

  @override
  String get asWhite => 'Beyazla';

  @override
  String get againstE4 => 'Siyahla, 1. e4 hamlesine karşı';

  @override
  String get againstD4 => 'Siyahla, 1. d4 hamlesine karşı';

  @override
  String get learnThese => 'Bunları öğren';

  @override
  String get findYourLevel => 'Seviyeni bul';

  @override
  String get findYourLevelAbout =>
      'Her cevaba göre zorlaşan ya da kolaylaşan on iki bulmaca. Hangi ders, bulmaca ve rakiplerle başlayacağını belirler. Yaklaşık beş dakika sürer.';

  @override
  String get findYourLevelShort => 'On iki bulmaca, yaklaşık beş dakika';

  @override
  String solveTwelve(int count) {
    return '$count bulmaca çöz';
  }

  @override
  String get withoutTheTest => 'Testsiz başla';

  @override
  String get iDoNotKnow => 'Bilmiyorum';

  @override
  String get testGoesOn => 'Sıradakine geçelim.';

  @override
  String levelFound(int rating) {
    return 'Bulmaca puanın yaklaşık $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'Derslerin ve bulmacaların buradan başlıyor. Bilgisayara karşı $level. seviye sana uygun.';
  }

  @override
  String get startWithOneLesson => 'Tek dersle başla';

  @override
  String get firstLessonExplained => 'Birkaç dakika sürer ve taşları sen oynatırsın.';

  @override
  String get stepLesson => 'Bir ders al';

  @override
  String get stepLessonDone => 'Ders bitti';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulmaca çöz',
      one: '1 bulmaca çöz',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'Bulmacalar çözüldü';

  @override
  String get tabAnalyse => 'Analiz';

  @override
  String get newAnalysis => 'İlk hamleden başla';

  @override
  String get setUpPosition => 'Konum kur';

  @override
  String get setUpPositionAbout => 'Taşları istediğin yere koy';

  @override
  String get pasteGame => 'Oyun veya konum yapıştır';

  @override
  String get pasteGameAbout => 'Herhangi bir satranç uygulamasından PGN ve FEN';

  @override
  String get yourAnalyses => 'Analizlerin';

  @override
  String get noAnalyses =>
      'Herhangi bir konumu motor ve istatistiklerle incele. Denediklerin burada saklanır.';

  @override
  String get anAnalysis => 'Analiz';

  @override
  String get panelMoves => 'Hamleler';

  @override
  String get panelEngine => 'Motor';

  @override
  String get panelOpenings => 'Açılışlar';

  @override
  String get noMovesYet =>
      'Tahtada hamle yap. Geri dönüp başka bir hamle oynarsan yeni bir dal olur.';

  @override
  String editMove(String move) {
    return '$move hamlesine yorum';
  }

  @override
  String get comment => 'Yorum';

  @override
  String get moveSign => 'İşaret';

  @override
  String get noSign => 'Yok';

  @override
  String get save => 'Kaydet';

  @override
  String get makeMainLine => 'Ana varyant yap';

  @override
  String get deleteFromHere => 'Buradan sonrasını sil';

  @override
  String get moreActions => 'Diğer';

  @override
  String get renameAnalysis => 'Adını değiştir';

  @override
  String get nameOfAnalysis => 'Ad';

  @override
  String get copyPosition => 'Konumu kopyala';

  @override
  String get copyMoves => 'Hamleleri kopyala';

  @override
  String get copied => 'Kopyalandı';

  @override
  String get deleteAnalysis => 'Bu analizi sil';

  @override
  String get deleteAnalysisQuestion => 'Bu analiz bütün hamleleriyle silinsin mi?';

  @override
  String get analysisUnreadable => 'Bu analiz artık okunamıyor. Silinsin mi?';

  @override
  String get delete => 'Sil';

  @override
  String engineThinks(int depth) {
    return 'Düşünüyor, derinlik $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'Derinlik $depth';
  }

  @override
  String get engineStarts => 'Başlıyor';

  @override
  String get engineOff => 'Kapalı';

  @override
  String get engineStuck => 'Yanıt vermiyor.';

  @override
  String get goDeeper => 'Daha derine bak';

  @override
  String get linesShown => 'Varyantlar';

  @override
  String get showThreat => 'Karşı tarafın tehdidini göster';

  @override
  String get evalEqual => 'Yaklaşık eşit';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'biraz daha iyi',
      'clearly': 'açıkça daha iyi',
      'other': 'kazanıyor',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0 $count hamlede mat ediyor';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0 kazanıyor';
  }

  @override
  String get evalDraw => 'Berabere';

  @override
  String get evalExact => 'Bu kadar az taşla sonuç kesindir.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return 'Mat. $_temp0 kazandı.';
  }

  @override
  String get gameOverDraw => 'Oyun bitti: berabere.';

  @override
  String get allPlayers => 'Tüm oyuncular';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': '1200 altı oyuncular',
      'from1200': '1200 ile 1599 arası oyuncular',
      'from1600': '1600 ile 1999 arası oyuncular',
      'other': '2000 ve üstü oyuncular',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'Kimin oyunları';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oyun',
      one: '1 oyun',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'Beyaz %$white kazandı, %$draws berabere, Siyah %$black kazandı';
  }

  @override
  String get gamesRunOut => 'Bu konuma çok az oyun ulaşıyor. Motorun önerisi:';

  @override
  String get inYourOwnLines => 'Kendi varyantlarında';

  @override
  String inYourOpening(String course) {
    return 'Kendi kursunda: $course';
  }

  @override
  String get noGamesForSetup => 'Kurduğun konumlar için istatistik yok. Motorun önerisi:';

  @override
  String get analyseThis => 'Analiz et';

  @override
  String get whoMoves => 'Sıra kimde';

  @override
  String get mayCastle => 'Hâlâ rok atabilir';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0, şah kanadı';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0, vezir kanadı';
  }

  @override
  String get firstPosition => 'Başlangıç konumu';

  @override
  String get clearBoard => 'Boş tahta';

  @override
  String get eraser => 'Taş kaldır';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    String _temp1 = intl.Intl.selectLogic(role, {
      'pawn': 'piyon',
      'knight': 'at',
      'bishop': 'fil',
      'rook': 'kale',
      'queen': 'vezir',
      'other': 'şah',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String get analysePosition => 'Bu konumu analiz et';

  @override
  String get setupNeedsKings => 'Her tarafta bir şah olmalı.';

  @override
  String get setupPawns => 'Piyonlar ilk ya da son yatayda duramaz.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'Beyaz’da', 'other': 'Siyah’ta'});
    return '$_temp0 şah altında, bu yüzden sıra $_temp1 olmalı.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz’ın', 'other': 'Siyah’ın'});
    return '$_temp0 sekizden fazla piyonu var.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz’ın', 'other': 'Siyah’ın'});
    return '$_temp0 bir oyunda olabileceğinden fazla taşı var. Her fazladan vezir, kale, fil veya at bir zamanlar piyondu, bu yüzden onun için bir piyon kaldır.';
  }

  @override
  String get setupOver => 'Bu konumda oyun zaten bitmiş.';

  @override
  String get setupImpossible => 'Bu konum bir oyunda oluşamaz.';

  @override
  String get pasteFromClipboard => 'Yapıştır';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'Aç';

  @override
  String get readingText => 'Okunuyor';

  @override
  String get cannotReadGame => 'Bu metinde oyun veya konum okunamadı.';

  @override
  String get partlyRead => 'Bazı hamleler uymadı ve dışarıda bırakıldı.';

  @override
  String severalGames(int count) {
    return '$count oyun. Birini seç.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '$white - $black';
  }

  @override
  String gameNumber(int number) {
    return 'Oyun $number';
  }

  @override
  String get underOnePercent => '%1’den az';

  @override
  String get newAnalysisAbout => 'Her açılış için boş bir tahta';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'Cihaz sıcak, bu yüzden motor ağır çalışıyor.',
      'warm': 'Cihaz ılık, bu yüzden motor ağır çalışıyor.',
      'saving': 'Cihaz güç tasarrufunda, bu yüzden motor ağır çalışıyor.',
      'busy': 'Cihaz meşgul, bu yüzden motor ağır çalışıyor.',
      'other': 'Pil az, bu yüzden motor ağır çalışıyor.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Beyazla varyantların',
      'other': 'Siyahla varyantların',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout =>
      'Kendi eklediğin varyantlar. Diğerleri gibi tekrar için karşına gelir.';

  @override
  String get learnMoves => 'Bu hamleleri öğren';

  @override
  String get whichLines => 'Hangi hamleler';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count varyantın hepsi',
      one: 'Varyantın tamamı',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts => 'Bir konumda iki hamlen varsa yalnızca ilki öğrenilir.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz’ın', 'other': 'Siyah’ın'});
    return 'İçinde $_temp0 hiç hamlesi yok.';
  }

  @override
  String get nameOfLine => 'Varyantın adı';

  @override
  String get addToMyLines => 'Varyantlarıma ekle';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count varyant eklendi. Açılışlar bölümünde bulabilirsin.',
      one: '1 varyant eklendi. Açılışlar bölümünde bulabilirsin.',
      zero: 'Bu varyantlar zaten sende var.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea => 'Bu varyantı sen ekledin. Önce hamleleri izle, sonra ezberden oyna.';

  @override
  String get ownMove => 'Bu hamleyi sen seçtin.';

  @override
  String get endOfLine => 'Varyantın tamamı bu';

  @override
  String get deleteLine => 'Bu varyantı sil';

  @override
  String get deleteLineQuestion =>
      'Bu varyant silinsin mi? Başka varyantlarla ortak hamleler tekrar edilmeye devam eder.';

  @override
  String get upToHere => 'Tahtadaki hamleye kadar';

  @override
  String get yourLine => 'Senin varyantın';

  @override
  String branchesAfter(String move) {
    return 'Ayrıldığı hamle: $move';
  }

  @override
  String lineOptions(String title) {
    return '$title, seçenekler';
  }

  @override
  String get learnThisLine => 'Bu varyantı öğren';

  @override
  String coverageNow(int percent) {
    return 'İlk beş hamlede oynananların %$percent kadarına cevabın var.';
  }

  @override
  String coverageLater(int percent) {
    return 'Açılışlarının her varyantını öğrenince bu oran %$percent olacak.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Beyazla cevapların',
      'other': 'Siyahla cevapların',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'Sayılan oyunlar: $players.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': '1200 altı oyuncular',
      'from1200': '1200 ile 1599 arası oyuncular',
      'from1600': '1600 ile 1999 arası oyuncular',
      'from2000': '2000 ve üstü oyuncular',
      'other': 'her güçten oyuncular',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'Henüz cevabın olmayan yerler';

  @override
  String get gapsNone => 'Burada oynanan neredeyse her şeye cevabın var.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '100 oyunda $percent',
      one: '100 oyunda 1',
      zero: '100 oyunda 1 taneden az',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count açılış',
      one: '1. e4 e5: 1 açılış',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 ve diğer cevaplar: $count açılış',
      one: '1. e4 ve diğer cevaplar: 1 açılış',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count açılış',
      one: '1. d4: 1 açılış',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diğer ilk hamleler: $count açılış',
      one: 'Diğer ilk hamleler: 1 açılış',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 hamlesine karşı: $count açılış',
      one: '1. e4 hamlesine karşı: 1 açılış',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 hamlesine karşı Sicilya: $count açılış',
      one: '1. e4 hamlesine karşı Sicilya: 1 açılış',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4 hamlesine karşı: $count açılış',
      one: '1. d4 hamlesine karşı: 1 açılış',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Diğer ilk hamlelere karşı: $count açılış',
      one: 'Diğer ilk hamlelere karşı: 1 açılış',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'Bu açılıştan bulmacalar';

  @override
  String get moveHere => 'Seçtiğin taş buraya gidebilir';

  @override
  String squareEmpty(String square) {
    return '$square, boş';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece, $from karesinden $to karesine';
  }

  @override
  String get typeMove => 'Hamle yaz';

  @override
  String get typeSquare => 'Kare yaz';

  @override
  String get typeMoveHow => 'İstediğin gibi yaz: Nf3, e2e4, at f3, O-O.';

  @override
  String get typeSquareHow => 'a ile h arası bir harf ve 1 ile 8 arası bir sayı, örneğin e4.';

  @override
  String get typedNoMove => 'Bu burada bir hamle değil ya da birden çok taş bunu yapabilir.';

  @override
  String get typedNoSquare => 'Bu bir kare değil.';

  @override
  String get playIt => 'Oyna';

  @override
  String get tapIt => 'Seç';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'piyon',
      'knight': 'at',
      'bishop': 'fil',
      'rook': 'kale',
      'queen': 'vezir',
      'other': 'şah',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, işaretli';
  }

  @override
  String squareStar(String square) {
    return '$square, yıldızlı';
  }

  @override
  String get settingsLearning => 'Öğrenme';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, günde $minutes';
  }

  @override
  String get settingsOpenings => 'Öğrendiğin açılışlar';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count açılış',
      one: '1 açılış',
      zero: 'Seçim yok',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'Tahta ve görünüm';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get languageOfPhone => 'Telefonun dili';

  @override
  String get languageMoves =>
      'Hamleler her dilde aynı yazılır: K şah, Q vezir, R kale, B fil, N at.';

  @override
  String get settingsSound => 'Ses ve giriş';

  @override
  String get settingsAbout => 'Tabiya hakkında';

  @override
  String get boardColour => 'Tahta';

  @override
  String get boardSlate => 'Arduvaz';

  @override
  String get boardGreen => 'Yeşil';

  @override
  String get boardWood => 'Ahşap';

  @override
  String get boardGrey => 'Gri';

  @override
  String get pieceSet => 'Taşlar';

  @override
  String get piecesCburnett => 'Klasik';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'Yuvarlak';

  @override
  String get piecesFantasy => 'Fantastik';

  @override
  String get moveSpeed => 'Taşların hareket hızı';

  @override
  String get speedStill => 'Anında';

  @override
  String get speedFast => 'Hızlı';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedSlow => 'Yavaş';

  @override
  String get showCoordinates => 'Tahtada harf ve rakamlar';

  @override
  String get appTheme => 'Açık veya koyu';

  @override
  String get themeSystem => 'Cihaz gibi';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get playSounds => 'Sesler';

  @override
  String get playSoundsAbout => 'Hamle, taş alma ve şah sesleri. Cihaz sessizdeyse ses çıkmaz.';

  @override
  String get vibrateSetting => 'Titreşim';

  @override
  String get vibrateAbout => 'Hamlede hafif, hatada daha güçlü bir titreşim.';

  @override
  String get typeMovesSetting => 'Hamle yazma';

  @override
  String get typeMovesAbout =>
      'Her tahtada bir klavye düğmesi gösterir. Ekran okuyucu açıkken hep görünür.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {'true': 'Ses açık', 'other': 'Ses kapalı'});
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'titreşim açık',
      'other': 'titreşim kapalı',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya satrancı bağlantı, hesap ve reklam olmadan öğretir. Yaptıklarını kimseye göndermez.';

  @override
  String get aboutFree =>
      'GNU Genel Kamu Lisansı sürüm 3 altında özgür bir yazılımdır. Onu kullanabilir, inceleyebilir, değiştirebilir ve başkalarına verebilirsin.';

  @override
  String versionNumber(String version) {
    return 'Sürüm $version';
  }

  @override
  String get yourProgress => 'İlerlemen';

  @override
  String get progressOpenings => 'Ezberindeki açılışlar';

  @override
  String get progressOpeningsAbout => 'Her açılışın hamlelerini ne kadar iyi bildiğin.';

  @override
  String get memoryUnseen => 'Öğrenilmedi';

  @override
  String get memoryLearning => 'Yeni';

  @override
  String get memoryFamiliar => 'Tanıdık';

  @override
  String get memorySolid => 'İyi biliniyor';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening: $solid hamle iyi biliniyor, $familiar tanıdık, $learning yeni, $unseen henüz öğrenilmedi';
  }

  @override
  String movesKnown(int known, int all) {
    return '$all hamleden $known tanesi';
  }

  @override
  String get progressReviews => 'Gelecek tekrarlar';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Önümüzdeki yedi günde $count hamlenin sırası geliyor.',
      one: 'Önümüzdeki yedi günde 1 hamlenin sırası geliyor.',
      zero: 'Önümüzdeki yedi günde sırası gelen yok.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hamle',
      one: '1 hamle',
      zero: 'hamle yok',
    );
    return '$day: $_temp0';
  }

  @override
  String get progressGames => 'Bilgisayara karşı';

  @override
  String get progressPuzzles => 'Bulmacalar';

  @override
  String ratingFrom(int before, String date) {
    return '$date tarihinde $before';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name: $date tarihinde $before, şimdi $now';
  }

  @override
  String get progressWeak => 'Üzerinde çalışılacak temalar';

  @override
  String get progressWeakAbout => 'Bunlar diğer bulmacalarından daha kötü gidiyor.';

  @override
  String themeSolved(int solved, int tried) {
    return '$tried denemeden $solved çözüldü';
  }

  @override
  String get progressMilestones => 'Yolundaki duraklar';

  @override
  String get milestoneFirstLine => 'Ezbere bilinen ilk varyant';

  @override
  String get milestoneFirstLesson => 'İlk ders';

  @override
  String milestoneGroup(String group) {
    return '$group: tüm dersler';
  }

  @override
  String milestoneOpening(String opening) {
    return 'Baştan sona: $opening';
  }

  @override
  String milestoneLevel(int level) {
    return 'Seviye $level yenildi';
  }

  @override
  String milestonePuzzles(int count) {
    return '$count bulmaca çözüldü';
  }

  @override
  String milestoneDays(int count) {
    return '$count günlük çalışma';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done / $total';
  }

  @override
  String milestonesAll(int count) {
    return 'Tümünü göster ($count)';
  }

  @override
  String get nextStations => 'Sırada';

  @override
  String get reminders => 'Hatırlatmalar';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'Saat $time civarı', 'other': 'Kapalı'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'Tekrarı hatırlat';

  @override
  String get remindMeAbout => 'Bekleyen hamle olan günlerde. Çalışmazsan iki hafta sonra durur.';

  @override
  String get remindAt => 'Saat kaç civarında';

  @override
  String get remindersRefused =>
      'Cihazın Tabiya’nın bildirim göstermesine izin vermiyor. Cihaz ayarlarından izin verebilirsin.';

  @override
  String get openPhoneSettings => 'Cihaz ayarlarını aç';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hamle seni bekliyor',
      one: '1 hamle seni bekliyor',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Tekrar yaklaşık $minutes dakika sürer.',
      one: 'Tekrar yaklaşık bir dakika sürer.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'Tabiya’yı yeniden açana kadar bu son hatırlatma.';

  @override
  String get yourData => 'Verilerin';

  @override
  String get yourDataAbout =>
      'Öğrendiklerin bu cihazda saklanır ve Tabiya onları hiçbir yere göndermez. Ara sıra ve cihaz değiştirmeden önce bir kopya kaydet.';

  @override
  String get yourDataInBackup =>
      'Cihazın iCloud’a veya bir bilgisayara yedekleniyorsa bu yedek onları da içerir.';

  @override
  String get yourDataNow => 'Kopya kaydet veya geri getir';

  @override
  String get saveCopy => 'Kopya kaydet';

  @override
  String get saveCopyAbout =>
      'Bütün ilerlemen, oyunların ve ayarların tek dosyada. Nereye gideceğini sen seçersin.';

  @override
  String get restoreCopy => 'Kopyayı geri getir';

  @override
  String get restoreCopyAbout => 'Daha önce kaydettiğin bir dosyayı seç.';

  @override
  String get copySaved => 'Kopyan kaydedildi.';

  @override
  String get copyRestored => 'Kopyan geri geldi.';

  @override
  String get copyIsOther => 'Bu dosya bir Tabiya kopyası değil.';

  @override
  String get copyIsDamaged => 'Bu kopya bozuk ve kullanılamıyor. Hiçbir şey değişmedi.';

  @override
  String get copyIsNewer => 'Bu kopya daha yeni bir Tabiya’dan. Önce uygulamayı güncelle.';

  @override
  String get copyFailed =>
      'Olmadı. Yeterli boş alan olduğunu kontrol edip yeniden dene. Hiçbir şey değişmedi.';

  @override
  String get restoreQuestion => 'Bu kopya geri getirilsin mi?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines varyant',
      one: '1 varyant',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons ders',
      one: '1 ders',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles çözülmüş bulmaca',
      one: '1 çözülmüş bulmaca',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games biten oyun',
      one: '1 biten oyun',
    );
    return 'İçinde $_temp0, $_temp1, $_temp2 ve $_temp3 var.';
  }

  @override
  String copyLastUsed(String date) {
    return 'Son çalışma: $date.';
  }

  @override
  String get restoreWarning => 'Ayarların dahil bu cihazdaki her şeyin yerini alır.';

  @override
  String get replace => 'Geri getir';

  @override
  String sourceAt(String address) {
    return 'Bu sürümün kaynak kodu şu adreste: $address';
  }

  @override
  String get otherReplies => 'Diğer cevaplar';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Öğrenilecek $count cevap daha',
      one: 'Öğrenilecek 1 cevap daha',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'Diğer bütün cevaplar öğrenildi';

  @override
  String get otherRepliesAbout =>
      'Rakibinin bu varyant boyunca başka neler oynayabileceği ve senin en iyi cevabın. Öğrendiğin cevaplar tekrarlarda ve testlerde geri gelir.';

  @override
  String get learnNextReply => 'Sıradakini öğren';

  @override
  String replyTitle(String move) {
    return 'Ya $move gelirse?';
  }

  @override
  String replyAfterMove(String move) {
    return '$move sonrasında';
  }

  @override
  String get replyAtStart => 'İlk hamlede';

  @override
  String replyInThisLine(String move) {
    return 'Bu varyant $move hamlesine cevap veriyor.';
  }

  @override
  String replyShare(int percent) {
    return '%$percent bunu oynuyor';
  }

  @override
  String get replyRare => 'Nadiren oynanır';

  @override
  String get replyBest => 'Motorun ilk tercihi';

  @override
  String get replyMistake => 'Hata';

  @override
  String get replyBlunder => 'Ciddi hata';

  @override
  String get replyFalls => 'Tuzağa düşüyor';

  @override
  String get replyTraps => 'Tuzak kuruyor';

  @override
  String replyTaught(String line) {
    return 'Kendi varyantı var: $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return '100 oyuncudan $percent tanesi bu hamleyi seçiyor.';
  }

  @override
  String get replyIdeaRare => 'Bu hamleyi az oyuncu seçiyor.';

  @override
  String get replyIdeaBest => 'Bu, motorun ilk tercihi.';

  @override
  String get replyIdeaMistake => 'Bu bir hata, nedenini birazdan göreceksin.';

  @override
  String get replyIdeaFalls => 'Yalnızca bedava görünen bir şeyi alıyor.';

  @override
  String get replyIdeaTraps => 'Akla gelen cevap burada yanlış, dikkat et.';

  @override
  String get replyIdeaSound => 'Sağlam bir hamle, cevabın hazır olsun.';

  @override
  String replyNot(String move, String text) {
    return '$move oynama. $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'Bu varyantın sonunda: $evaluation.';
  }

  @override
  String get replyMates => 'Matla bitiyor.';

  @override
  String get factSame => 'Bildiğin varyanttaki hamlenin aynısı.';

  @override
  String get factTakesBack => 'Geri alıyor.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'piyonu',
      'knight': 'atı',
      'bishop': 'fili',
      'rook': 'kaleyi',
      'queen': 'veziri',
      'other': 'şahı',
    });
    return '$square karesindeki $_temp0 alıyor.';
  }

  @override
  String get factCheck => 'Şah çekiyor.';

  @override
  String get factCastles => 'Şahı güvene alıyor, bir kaleyi oyuna sokuyor.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'piyonu',
      'knight': 'atı',
      'bishop': 'fili',
      'rook': 'kaleyi',
      'queen': 'veziri',
      'other': 'şahı',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'vezire', 'other': 'şaha'});
    return '$square karesindeki $_temp0 $_temp1 karşı açmaza alıyor.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'piyona',
      'knight': 'ata',
      'bishop': 'file',
      'rook': 'kaleye',
      'queen': 'vezire',
      'other': 'şaha',
    });
    return '$square karesindeki $_temp0 saldırıyor.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'piyonu',
      'knight': 'atı',
      'bishop': 'fili',
      'rook': 'kaleyi',
      'queen': 'veziri',
      'other': 'şahı',
    });
    return '$square karesindeki $_temp0 koruyor.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'Piyonu',
      'knight': 'Atı',
      'bishop': 'Fili',
      'rook': 'Kaleyi',
      'queen': 'Veziri',
      'other': 'Şahı',
    });
    return '$_temp0 tehlikeden çıkarıyor.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'Piyonu',
      'knight': 'Atı',
      'bishop': 'Fili',
      'rook': 'Kaleyi',
      'queen': 'Veziri',
      'other': 'Şahı',
    });
    return '$_temp0 oyuna sokuyor.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'piyona',
      'knight': 'ata',
      'bishop': 'file',
      'rook': 'kaleye',
      'queen': 'vezire',
      'other': 'şaha',
    });
    return '$square karesindeki $_temp0 yer açıyor.';
  }

  @override
  String factCentre(String square) {
    return 'Merkezde $square için savaşıyor.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cevap daha öğren',
      one: '1 cevap daha öğren',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'Diğer cevaplar öğrenildi';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Beyaz', 'other': 'Siyah'});
    return '$_temp0 $move ile varyantından çıktı. Cevabı öğrenebilirsin.';
  }

  @override
  String get learnReply => 'Cevabı öğren';

  @override
  String get unsoundNote =>
      'Açık konuşalım: en iyi cevaplara karşı bu gambit kaybettirir. Oyun kazandırır, çünkü o cevapları bulmak zordur.';

  @override
  String get unsoundTag => 'Motor buna güvenmiyor';
}
