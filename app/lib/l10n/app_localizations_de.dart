// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class StringsDe extends Strings {
  StringsDe([String locale = 'de']) : super(locale);

  @override
  String get close => 'Schließen';

  @override
  String get tabToday => 'Heute';

  @override
  String get tabOpenings => 'Eröffnungen';

  @override
  String get openingsUnreadable =>
      'Die Eröffnungen konnten nicht gelesen werden. Installiere die App neu, um das zu beheben.';

  @override
  String get whenYouPlayWhite => 'Wenn du Weiß spielst';

  @override
  String get whenYouPlayBlack => 'Wenn du Schwarz spielst';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Varianten',
      one: '1 Variante',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return '$learned von $total Varianten gelernt';
  }

  @override
  String get learnFirstLine => 'Die erste Variante lernen';

  @override
  String get learnNextLine => 'Die nächste Variante lernen';

  @override
  String get tierStarter => 'Einstiegsvariante';

  @override
  String get tierClub => 'Variante auf Vereinsniveau';

  @override
  String get tierAdvanced => 'Variante für Fortgeschrittene';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, zweigt nach $move ab';
  }

  @override
  String get lineLearned => 'Gelernt';

  @override
  String moveOf(int number, int total) {
    return 'Zug $number von $total';
  }

  @override
  String get chessBoard => 'Schachbrett';

  @override
  String get theIdea => 'Die Idee';

  @override
  String get start => 'Start';

  @override
  String get whatNextInGame => 'So geht es in der Partie weiter';

  @override
  String get threatsFirst =>
      'Schau immer zuerst, was der gegnerische Zug angreift. Der Plan kann warten.';

  @override
  String get allFromMemory => 'Du hast jeden Zug aus dem Kopf gespielt.';

  @override
  String someFromMemory(int clean, int total) {
    return 'Du hast $clean von $total Zügen ohne Hilfe gespielt. Die anderen kommen früher wieder.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move ist gut, aber nicht diese Variante';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason Finde den Zug dieser Variante.';
  }

  @override
  String isAMistake(String move) {
    return '$move ist hier ein Fehler';
  }

  @override
  String theMoveIs(String move) {
    return 'Der Zug ist $move';
  }

  @override
  String get notThatMove => 'Nicht dieser Zug';

  @override
  String get tryAgain => 'Überlege, was der letzte Zug verändert hat, und versuche es noch einmal.';

  @override
  String playMove(String move) {
    return 'Spiele $move';
  }

  @override
  String get watchOpeningMoves => 'Sieh dir die Eröffnungszüge an';

  @override
  String rightMove(String move) {
    return 'Richtig: $move';
  }

  @override
  String get whereDoesPieceGo => 'Wohin zieht die markierte Figur?';

  @override
  String get yourMove => 'Du bist am Zug';

  @override
  String whitePlayed(String move) {
    return 'Weiß hat $move gespielt.';
  }

  @override
  String blackPlayed(String move) {
    return 'Schwarz hat $move gespielt.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'Dein letzter Zug, $move: $reason';
  }

  @override
  String get playFromStart => 'Spiele die Variante von Anfang an.';

  @override
  String get showThePiece => 'Figur zeigen';

  @override
  String get showTheMove => 'Zug zeigen';

  @override
  String get practiseAgain => 'Noch einmal üben';

  @override
  String get finish => 'Fertig';

  @override
  String get continueAction => 'Weiter';

  @override
  String get settings => 'Einstellungen';

  @override
  String get startWithOneLine => 'Beginne mit einer Variante';

  @override
  String get firstDayExplained =>
      'Lerne heute ein paar Züge. Sie kommen zur Wiederholung, kurz bevor du sie vergessen würdest.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Heute etwa $minutes Minuten',
      one: 'Heute etwa 1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'Du kannst jederzeit aufhören und später weitermachen.';

  @override
  String get doneForToday => 'Für heute fertig';

  @override
  String get doneExplained =>
      'Deine Züge kommen wieder, wenn es Zeit ist. Unter Eröffnungen kannst du immer mehr lernen.';

  @override
  String get startSession => 'Start';

  @override
  String get continueSession => 'Weitermachen';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Züge wiederholen',
      one: '1 Zug wiederholen',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'Nichts mehr zu wiederholen';

  @override
  String get stepNewLine => 'Eine neue Variante lernen';

  @override
  String get stepNewLineDone => 'Neue Variante gelernt';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fragen beantworten',
      one: '1 Frage beantworten',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'Quiz beendet';

  @override
  String courseAndLine(String course, String line) {
    return '$course: $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Übungstage',
      one: '1 Übungstag',
      zero: 'Übe heute und starte eine Serie',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'Zwei Ruhetage pro Woche unterbrechen sie nicht.';

  @override
  String get practise => 'Üben';

  @override
  String get quickQuiz => 'Kurzes Quiz';

  @override
  String get quickQuizExplained => 'Zehn gemischte Fragen zu deinen Varianten';

  @override
  String get speedRun => 'Tempolauf';

  @override
  String get speedRunExplained => 'Eine Minute, Ende beim ersten Fehler';

  @override
  String speedRunBest(int count) {
    return 'Eine Minute, Ende beim ersten Fehler. Dein Bestwert: $count';
  }

  @override
  String get weeklyExam => 'Wochentest';

  @override
  String get weeklyExamExplained => 'Zwanzig Fragen zu allem, was du kannst';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Wieder in $days Tagen',
      one: 'Morgen wieder',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'Eröffnungen, die ich lerne';

  @override
  String get chooseOpeningsExplained =>
      'Neue Varianten kommen aus diesen. Eine mit Weiß, eine gegen 1. e4 und eine gegen 1. d4 decken jede Partie ab.';

  @override
  String get learning => 'Lerne ich';

  @override
  String get addOpening => 'Diese Eröffnung lernen';

  @override
  String get removeOpening => 'Diese Eröffnung nicht mehr vorschlagen';

  @override
  String get searchOpenings => 'Alle Eröffnungen durchsuchen';

  @override
  String get searchHint => 'Name, Code oder Züge';

  @override
  String get clearSearch => 'Löschen';

  @override
  String get noOpeningFound =>
      'Keine passende Eröffnung. Probiere einen Teil des Namens, einen Code wie C50 oder Züge wie e4 e5.';

  @override
  String openingCount(int count) {
    return 'Alle $count Eröffnungen mit Namen';
  }

  @override
  String get back => 'Einen Zug zurück';

  @override
  String get forward => 'Einen Zug vor';

  @override
  String get whatPeoplePlay => 'Was hier gespielt wird';

  @override
  String get noStatistics => 'Zu wenige Partien erreichen diese Stellung für eine Aussage.';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return 'Im Kurs $course lernen';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Züge wiederholen',
      one: '1 Zug wiederholen',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'Frag mich ab';

  @override
  String get fromMemory => 'Aus dem Kopf spielen';

  @override
  String get learnAgain => 'Neu lernen';

  @override
  String get punishLine => 'Fehler bestrafen';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 droht $move. $text';
  }

  @override
  String allows(String move, String reply) {
    return '$move erlaubt $reply.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move erlaubt $reply und Matt in $count.',
      one: '$move erlaubt $reply, und das ist Matt.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'Das ist auch ein guter Zug. Finde den Zug dieser Variante.';

  @override
  String lookAgain(String move) {
    return 'Sehen wir uns $move noch einmal an';
  }

  @override
  String questionOf(int number, int total) {
    return 'Frage $number von $total';
  }

  @override
  String get askFindMove => 'Was spielst du?';

  @override
  String get askCompleteLine => 'Spiele die Variante zu Ende';

  @override
  String get askBlindfold => 'Verfolge die Züge im Kopf und spiele dann deinen';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 hat einen Fehler gemacht. Bestrafe ihn';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return 'Womit droht $_temp0?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return 'Spiele den Zug, den $_temp0 als Nächstes machen würde.';
  }

  @override
  String askWhy(String move) {
    return 'Warum $move?';
  }

  @override
  String get askName => 'Welche Eröffnung ist das?';

  @override
  String get askPlan => 'Was ist hier dein Plan?';

  @override
  String get askStructure => 'Welche Variante endet mit dieser Bauernstellung?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Dein Springer fehlt',
      'bishop': 'Dein Läufer fehlt',
      'rook': 'Dein Turm fehlt',
      'other': 'Deine Dame fehlt',
    });
    return '$_temp0. Wohin gehört die Figur?';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'Am Anfang stand die Figur auf $square. Tippe in der Variante „$line“ auf ihr Feld.';
  }

  @override
  String askVerdict(String move) {
    return 'Ist $move hier gut?';
  }

  @override
  String get askOrder => 'Du willst beide Züge spielen. Welcher kommt zuerst?';

  @override
  String get goodMove => 'Guter Zug';

  @override
  String get mistake => 'Fehler';

  @override
  String get correct => 'Richtig';

  @override
  String get incorrect => 'Nicht ganz';

  @override
  String theAnswerIs(String answer) {
    return 'Die Antwort ist $answer.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'Es droht $move. $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move ist gut. $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move ist hier ein Fehler. $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return '$move kommt zuerst. $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'Das richtige Feld ist $square. $reason';
  }

  @override
  String alsoGood(String move) {
    return '$move ist auch gut, aber deine Variante spielt etwas anderes.';
  }

  @override
  String get next => 'Weiter';

  @override
  String get seeResult => 'Ergebnis ansehen';

  @override
  String quizResult(int correct, int total) {
    return '$correct von $total richtig';
  }

  @override
  String get allRight => 'Alle Antworten richtig.';

  @override
  String get worthAnotherLook => 'Noch einmal ansehen';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehler',
      one: '1 Fehler',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'Nach Art der Frage';

  @override
  String scoreOf(int correct, int total) {
    return '$correct von $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Züge gefunden',
      one: '1 Zug gefunden',
      zero: 'Diesmal keine Züge',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'Dein bester Lauf bisher: $count.';
  }

  @override
  String get speedNewBest => 'Das ist dein bisher bester Lauf.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'Finde den Zug',
      'completeLine': 'Variante vervollständigen',
      'why': 'Warum dieser Zug',
      'nameOpening': 'Eröffnung benennen',
      'plan': 'Finde den Plan',
      'punish': 'Fehler bestrafen',
      'threat': 'Drohung erkennen',
      'structure': 'Bauernstellungen kennen',
      'pieceHome': 'Figur aufstellen',
      'goodOrBad': 'Gut oder schlecht',
      'moveOrder': 'Zugfolge',
      'other': 'Blindschach',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'Wie gut du dich erinnern willst';

  @override
  String get recallExplained =>
      'Ein höheres Ziel bedeutet mehr Wiederholungen und weniger vergessene Züge.';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'Weniger Wiederholungen';

  @override
  String get recallNormal => 'Empfohlen';

  @override
  String get recallHigh => 'Mehr Wiederholungen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get helpAndContact => 'Hilfe und Kontakt';

  @override
  String get opensInBrowser => 'Öffnet sich im Browser';

  @override
  String pageNotOpened(String address) {
    return 'Diese Seite ließ sich nicht öffnen. Adresse der Seite: $address';
  }

  @override
  String get licences => 'Lizenzen und Danksagungen';

  @override
  String get tabPlay => 'Spielen';

  @override
  String levelNumber(int number) {
    return 'Stufe $number';
  }

  @override
  String levelRating(int rating) {
    return 'Etwa $rating Punkte.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'Macht Anfängerfehler, und zwar viele.',
      'casual': 'Sieht einfache Drohungen und übersieht andere, wie Menschen auch.',
      'club': 'Spielt wie im Schachverein, Fehler inklusive.',
      'held': 'Eine gebremste Engine. Sie bestraft die meisten Fehler.',
      'other': 'Die Engine ohne Handicap, mit sehr kurzer Bedenkzeit.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'Du hast diese Stufe mit dem Trainer besiegt.';

  @override
  String get beaten => 'Du hast diese Stufe besiegt.';

  @override
  String get youPlay => 'Du spielst';

  @override
  String get playWhite => 'Weiß';

  @override
  String get playBlack => 'Schwarz';

  @override
  String get playEither => 'Egal';

  @override
  String get helpTitle => 'Hilfe';

  @override
  String get withCoach => 'Mit Trainer';

  @override
  String get serious => 'Ernsthaft';

  @override
  String get coachExplained =>
      'Der Trainer warnt dich vor groben Fehlern, gibt Tipps und lässt dich Züge zurücknehmen. Die Partie wird nicht gewertet.';

  @override
  String get seriousUnrated =>
      'Keine Hilfe und kein Zurücknehmen. Die Partie wird nicht gewertet, weil sie nicht beim ersten Zug beginnt.';

  @override
  String get seriousExplained =>
      'Keine Hilfe und kein Zurücknehmen. Das Ergebnis ändert deine Wertung.';

  @override
  String get clockTitle => 'Uhr';

  @override
  String get noClock => 'Keine Uhr';

  @override
  String get otherClock => 'Eigene';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten pro Seite',
      one: '1 Minute pro Seite',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden Gutschrift pro Zug',
      one: '1 Sekunde Gutschrift pro Zug',
      zero: 'Keine Zeitgutschrift pro Zug',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'Diese Uhr nehmen';

  @override
  String clockMinutes(int minutes) {
    return '$minutes Min.';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes Min. + $seconds s';
  }

  @override
  String get openingTitle => 'Eröffnung';

  @override
  String get anyOpening => 'Beliebige Eröffnung';

  @override
  String get rehearseExplained =>
      'Der Computer folgt der Eröffnung so, wie sie gespielt wird, und spielt dann selbst weiter.';

  @override
  String get startPosition => 'Eigene Stellung';

  @override
  String get pastePosition => 'Stellung einfügen';

  @override
  String get pasteExplained =>
      'Füge eine Stellung im FEN-Format ein, dem Einzeiler der Schachprogramme.';

  @override
  String get positionInvalid => 'Aus dieser Stellung kann keine Partie beginnen.';

  @override
  String get usePosition => 'Diese Stellung nehmen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get startGame => 'Partie beginnen';

  @override
  String get carryOn => 'Weitermachen';

  @override
  String moveNumber(int move) {
    return 'Zug $move';
  }

  @override
  String get twoPlayers => 'Zu zweit';

  @override
  String get twoPlayersExplained => 'Abwechselnd auf diesem Gerät ziehen.';

  @override
  String get yourGames => 'Deine Partien';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beendete Partien.',
      one: '1 beendete Partie.',
      zero: 'Noch keine beendete Partie.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'Deine Fehler';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stellungen aus deinen Partien zu lösen.',
      one: '1 Stellung aus deinen Partien zu lösen.',
      zero: 'Gerade nichts zu lösen.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'Deine Wertung: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nach $count weiteren ernsthaften Partien hat sie sich eingependelt.',
      one: 'Nach 1 weiteren ernsthaften Partie hat sie sich eingependelt.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'Stufe $number denkt nach';
  }

  @override
  String coachLooking(String move) {
    return 'Der Trainer prüft $move';
  }

  @override
  String get inCheck => 'Du stehst im Schach.';

  @override
  String get makeFirstMove => 'Mach den ersten Zug.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 am Zug';
  }

  @override
  String get earlierPosition => 'Eine frühere Stellung';

  @override
  String get earlierPositionExplained => 'Gehe zum letzten Zug vor, um weiterzuspielen.';

  @override
  String somethingBetter(String move) {
    return 'Es gibt etwas Besseres als $move';
  }

  @override
  String get wouldBeDraw => 'Damit endet die Partie remis.';

  @override
  String get lookAgainExplained =>
      'Nimm den Zug zurück und suche einen stärkeren, oder spiele weiter.';

  @override
  String strongAnswer(String reply) {
    return 'Die starke Antwort ist $reply.';
  }

  @override
  String get takeItBack => 'Zurücknehmen';

  @override
  String get playAnyway => 'Trotzdem spielen';

  @override
  String ownLinePlays(String move) {
    return 'Deine eigene Variante spielt hier $move';
  }

  @override
  String coursePlays(String course, String move) {
    return 'Im Kurs $course kommt hier $move';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': '$move von Weiß',
      'other': '$move von Schwarz',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'Neue Partie';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move erzwingt Matt in $count.',
      one: '$move setzt matt.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return '$move schlägt $_temp0 auf $square umsonst.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return '$move gewinnt $_temp0 auf $square.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(lost, {
      'pawn': 'den verlorenen Bauern',
      'knight': 'den verlorenen Springer',
      'bishop': 'den verlorenen Läufer',
      'rook': 'den verlorenen Turm',
      'queen': 'die verlorene Dame',
      'other': 'den verlorenen König',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'einen Bauern',
      'knight': 'einen Springer',
      'bishop': 'einen Läufer',
      'rook': 'einen Turm',
      'queen': 'eine Dame',
      'other': 'einen König',
    });
    return '$move holt für $_temp0 $_temp1 zurück.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'einen Bauern',
      'knight': 'einen Springer',
      'bishop': 'einen Läufer',
      'rook': 'einen Turm',
      'queen': 'eine Dame',
      'other': 'einen König',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'einen Bauern',
      'knight': 'einen Springer',
      'bishop': 'einen Läufer',
      'rook': 'einen Turm',
      'queen': 'eine Dame',
      'other': 'einen König',
    });
    return '$move gewinnt $_temp0 für $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return '$move greift $_temp0 und $_temp1 zugleich an und gewinnt $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'zwei Springer zugleich an und gewinnt einen davon',
      'bishop': 'zwei Läufer zugleich an und gewinnt einen davon',
      'rook': 'zwei Türme zugleich an und gewinnt einen davon',
      'other': 'zwei Damen zugleich an und gewinnt eine davon',
    });
    return '$move greift $_temp0.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    String _temp2 = intl.Intl.selectLogic(pinned, {
      'pawn': 'ihn',
      'knight': 'ihn',
      'bishop': 'ihn',
      'rook': 'ihn',
      'queen': 'sie',
      'other': 'ihn',
    });
    return '$move fesselt $_temp0 an $_temp1 und gewinnt $_temp2.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'der Bauer',
      'knight': 'der Springer',
      'bishop': 'der Läufer',
      'rook': 'der Turm',
      'queen': 'die Dame',
      'other': 'der König',
    });
    return '$move greift $_temp0 an. Nach dem Wegziehen geht $_temp1 dahinter verloren.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'Schau auf den Damenflügel.',
      'kingside': 'Schau auf den Königsflügel.',
      'other': 'Schau ins Zentrum.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'Ziehe die markierte Figur.';

  @override
  String get hintMove => 'Spiele den markierten Zug.';

  @override
  String get hint => 'Tipp';

  @override
  String get takeBack => 'Zurücknehmen';

  @override
  String get gameMenu => 'Mehr';

  @override
  String get resign => 'Aufgeben';

  @override
  String get resignQuestion => 'Willst du diese Partie aufgeben?';

  @override
  String get offerDraw => 'Remis anbieten';

  @override
  String get agreeDraw => 'Auf Remis einigen';

  @override
  String drawDeclined(int number) {
    return 'Stufe $number will kein Remis und spielt weiter.';
  }

  @override
  String get turnBoard => 'Brett drehen';

  @override
  String get turnEveryMove => 'Brett nach jedem Zug drehen';

  @override
  String get engineFailed => 'Der Computer hat nicht geantwortet';

  @override
  String get engineFailedExplained =>
      'Deine Partie ist gespeichert. Versuche es noch einmal, oder schließe sie und mach später weiter.';

  @override
  String get askAgain => 'Noch einmal versuchen';

  @override
  String get youWon => 'Du hast gewonnen';

  @override
  String get youLost => 'Du hast verloren';

  @override
  String get draw => 'Remis';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 hat gewonnen';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'Matt.',
      'stalemate': 'Patt: Es gibt keinen erlaubten Zug, und der König steht nicht im Schach.',
      'insufficientMaterial': 'Keine Seite hat noch genug Figuren zum Mattsetzen.',
      'repetition': 'Dieselbe Stellung entstand zum dritten Mal.',
      'fiftyMoves': 'Fünfzig Züge ohne Schlagen und ohne Bauernzug.',
      'timeout': 'Die Zeit ist abgelaufen.',
      'resignation': 'Die andere Seite hat aufgegeben.',
      'other': 'Beide Seiten haben sich geeinigt.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'Du hast aufgegeben.';

  @override
  String get timeoutDraw =>
      'Die Zeit ist abgelaufen, aber die andere Seite hätte nie mattsetzen können.';

  @override
  String ratingChanged(int before, int after) {
    return 'Deine Wertung ging von $before auf $after.';
  }

  @override
  String get reviewGame => 'Partie auswerten';

  @override
  String get playAgain => 'Noch einmal spielen';

  @override
  String get gameReview => 'Partieauswertung';

  @override
  String get reviewing => 'Die Partie wird ausgewertet';

  @override
  String get reviewWaitsForPhone =>
      'Das Gerät ist zu heiß. Die Auswertung geht von selbst weiter, wenn es abgekühlt ist.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'Das Gerät ist heiß, daher dauert die Auswertung länger.',
      'warm': 'Das Gerät ist warm, daher dauert die Auswertung länger.',
      'saving': 'Das Gerät spart Strom, daher dauert die Auswertung länger.',
      'busy': 'Das Gerät ist beschäftigt, daher dauert die Auswertung länger.',
      'other': 'Der Akku ist fast leer, daher dauert die Auswertung länger.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return '$done von $total Stellungen';
  }

  @override
  String get reviewStopped => 'Die Auswertung wurde angehalten';

  @override
  String get reviewStoppedExplained => 'Das bisher Gefundene ist gespeichert.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0: $percent% Genauigkeit';
  }

  @override
  String get chancesGraph => 'Gewinnchancen von Weiß im Verlauf der Partie';

  @override
  String get keyMoments => 'Schlüsselmomente';

  @override
  String get noKeyMoments => 'Keine großen Fehler von dir in dieser Partie.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'Ein bekannter Eröffnungszug',
      'best': 'Der beste Zug',
      'good': 'Ein guter Zug',
      'inaccuracy': 'Eine Ungenauigkeit',
      'mistake': 'Ein Fehler',
      'other': 'Ein grober Fehler',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'Besser war $move.';
  }

  @override
  String get startOfGame => 'Der Anfang der Partie';

  @override
  String leftOwnLine(String move, String expected) {
    return 'Mit $move hast du deine eigene Variante verlassen. Sie spielt $expected.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return 'Mit $move bist du vom Kurs $course abgewichen. Die Variante spielt $expected.';
  }

  @override
  String get practiseLine => 'Diese Variante üben';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehler aus dieser Partie sind jetzt Übungen.',
      one: '1 Fehler aus dieser Partie ist jetzt eine Übung.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'Jetzt lösen';

  @override
  String findBetter(String move) {
    return 'Du hast hier $move gespielt. Finde etwas Besseres.';
  }

  @override
  String get showAnswer => 'Antwort zeigen';

  @override
  String goodToo(String move, String best) {
    return '$move ist auch gut. Am besten war $best.';
  }

  @override
  String notBetter(String move) {
    return '$move ist nicht die Antwort';
  }

  @override
  String get mistakesDone => 'Nichts mehr zu lösen';

  @override
  String get mistakesDoneExplained =>
      'Gelöste Stellungen kommen wieder, bevor du sie vergisst. Neue entstehen beim Auswerten deiner Partien.';

  @override
  String get searchGames => 'Partien durchsuchen';

  @override
  String get searchGamesHint => 'Eröffnung, Stufe oder Ergebnis';

  @override
  String get noGameFound => 'Keine passende Partie.';

  @override
  String get noGamesYet => 'Hier erscheinen beendete Partien, bereit zur Auswertung.';

  @override
  String wonAgainst(int number) {
    return 'Gewonnen gegen Stufe $number';
  }

  @override
  String lostAgainst(int number) {
    return 'Verloren gegen Stufe $number';
  }

  @override
  String drewAgainst(int number) {
    return 'Remis gegen Stufe $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Zu zweit, Weiß hat gewonnen',
      'black': 'Zu zweit, Schwarz hat gewonnen',
      'other': 'Zu zweit, remis',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Züge',
      one: '1 Zug',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'Gegen den Computer ausspielen';

  @override
  String get playFromHere => 'Von hier spielen';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 hat noch $time';
  }

  @override
  String get tabLearn => 'Lernen';

  @override
  String get learnUnreadable =>
      'Die Lektionen konnten nicht gelesen werden. Installiere die App neu, um das zu beheben.';

  @override
  String get goOnWith => 'Weiter mit';

  @override
  String get startHere => 'Hier beginnen';

  @override
  String get allLessonsDone => 'Du hast alle Lektionen abgeschlossen.';

  @override
  String get allLessonsDoneExplained => 'Wiederhole eine davon, oder mach mit Aufgaben weiter.';

  @override
  String get startLesson => 'Lektion beginnen';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lektionen',
      one: '1 Lektion',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return '$done von $total Lektionen geschafft';
  }

  @override
  String get lessonNotStarted => 'Noch offen';

  @override
  String get lessonDoneClean => 'Ohne Fehler geschafft';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mit $count Fehlern geschafft',
      one: 'Mit 1 Fehler geschafft',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'Lektion beendet';

  @override
  String get lessonFinishedClean => 'Kein einziger Fehler.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fehler unterwegs. So bleibt es hängen.',
      one: 'Ein Fehler unterwegs. So bleibt es hängen.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'Nächste Lektion: $title';
  }

  @override
  String get nextLesson => 'Nächste Lektion';

  @override
  String stepOf(int step, int steps) {
    return 'Schritt $step von $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return '$found von $wanted gefunden';
  }

  @override
  String get notThatSquare => 'Nicht dieses Feld';

  @override
  String get lookAgainAtBoard => 'Schau noch einmal aufs Brett.';

  @override
  String get showOneSquare => 'Eins zeigen';

  @override
  String notWhatIsAsked(String move) {
    return '$move ist erlaubt, aber nicht das, was die Lektion verlangt.';
  }

  @override
  String notTheBestMove(String move) {
    return '$move ist es nicht. Suche etwas Stärkeres.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '$move ist auch gut. Die Lektion meinte $expected.';
  }

  @override
  String get notThatAnswer => 'Nicht diese';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Sterne',
      one: 'Noch 1 Stern',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves Züge, weniger geht nicht.',
      one: 'Ein Zug, weniger geht nicht.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'Du hast $moves Züge gebraucht. Es geht in $fewest.';
  }

  @override
  String get tryForFewer => 'Mit weniger versuchen';

  @override
  String get winThis => 'Gewinne die Partie. Der Computer verteidigt sich, so gut er kann.';

  @override
  String get holdThis => 'Halte das Remis. Der Computer spielt auf Gewinn.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bisher $count Züge',
      one: 'Bisher 1 Zug',
      zero: 'Du bist am Zug',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'Der Computer denkt nach';

  @override
  String winSlips(String move) {
    return '$move verspielt den Gewinn';
  }

  @override
  String drawSlips(String move) {
    return '$move verliert';
  }

  @override
  String slipAnswer(String reply) {
    return '$reply ist die Antwort. Dein Zug wird zurückgenommen, versuche also einen anderen.';
  }

  @override
  String get slipStalemate =>
      'Das ist Patt, also nur remis. Dein Zug wird zurückgenommen, versuche also einen anderen.';

  @override
  String get slipDraw =>
      'Danach kann niemand mehr gewinnen. Dein Zug wird zurückgenommen, versuche also einen anderen.';

  @override
  String get engineSilent => 'Der Computer antwortet nicht';

  @override
  String get engineSilentExplained =>
      'Du kannst mit der Lektion weitermachen und dieses Endspiel später spielen.';

  @override
  String puzzleOf(int number, int total) {
    return 'Aufgabe $number von $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 am Zug. Finde den besten Zug.';
  }

  @override
  String get puzzleKeepGoing => 'Richtig. Was kommt als Nächstes?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean von $total im ersten Versuch',
      one: '1 von $total im ersten Versuch',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'Die Aufgaben konnten nicht gelesen werden';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Springer',
      'bishop': 'Läufer',
      'rook': 'Turm',
      'other': 'Dame',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'Aufgaben';

  @override
  String get puzzlesExplained =>
      'Stellungen aus echten Partien, in denen eine Seite etwas gewinnen oder die Partie retten kann.';

  @override
  String yourPuzzleRating(int rating) {
    return 'Deine Aufgabenwertung: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'Deine Aufgabenwertung: $rating. Sie pendelt sich noch ein.';
  }

  @override
  String get puzzlesMixed => 'Gemischte Aufgaben';

  @override
  String get puzzlesMixedExplained => 'Alle Arten, so schwer, wie du stark bist';

  @override
  String get puzzlesAgain => 'Deine ungelösten Aufgaben';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben wieder fällig',
      one: '1 Aufgabe wieder fällig',
      zero: 'Gerade nichts fällig',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'Drei-Minuten-Lauf';

  @override
  String get puzzleStormExplained => 'So viele wie möglich. Sie werden schwerer.';

  @override
  String get puzzleStreak => 'Bis zum ersten Fehler';

  @override
  String get puzzleStreakExplained => 'Ohne Uhr, aber ein Fehler beendet den Lauf.';

  @override
  String get puzzlesByTheme => 'Nach Thema';

  @override
  String get puzzlesByThemeExplained => 'Gabeln, Fesselungen, Matts und Endspiele';

  @override
  String get puzzlesByOpening => 'Nach Eröffnung';

  @override
  String get puzzlesByOpeningExplained => 'Aus Partien, die damit begannen';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '1 Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'Gerade nichts zu wiederholen';

  @override
  String get noPuzzlesDueExplained =>
      'Eine nicht gelöste Aufgabe kommt am nächsten Tag wieder, und dann immer später.';

  @override
  String get nextPuzzle => 'Nächste Aufgabe';

  @override
  String get newRun => 'Neuer Lauf';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return '$solved von $total gelöst';
  }

  @override
  String timeLeft(String time) {
    return 'Noch $time';
  }

  @override
  String get puzzleSolvedLate => 'Gelöst, aber nicht im ersten Versuch';

  @override
  String puzzleRated(int rating) {
    return 'Diese Aufgabe hat die Wertung $rating.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'Deine Aufgabenwertung ist jetzt $rating, plus $change.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'Deine Aufgabenwertung ist jetzt $rating, minus $change.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'Deine Aufgabenwertung bleibt bei $rating.';
  }

  @override
  String get puzzleComesBack => 'Die Aufgabe kommt morgen wieder.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Die $count nicht gelösten Aufgaben kommen morgen wieder.',
      one: 'Die nicht gelöste Aufgabe kommt morgen wieder.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'Diese hast du schon einmal nicht gelöst.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gelöst',
      one: '1 gelöst',
      zero: 'Jede gelöste Aufgabe zählt.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in Folge',
      one: '1 in Folge',
      zero: 'Ein Fehler beendet den Lauf.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben gelöst',
      one: '1 Aufgabe gelöst',
      zero: 'Diesmal keine gelöst',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'Das ist dein bisher bester Lauf.';

  @override
  String runBest(int best) {
    return 'Dein Bestwert ist $best.';
  }

  @override
  String get puzzlesDone => 'Das war die letzte';

  @override
  String get endings => 'Endspiele';

  @override
  String get endingsExplained =>
      'Spiele sie gegen den Computer aus, der sich so gut wie möglich verteidigt.';

  @override
  String endingsDone(int done, int total) {
    return '$done von $total geschafft';
  }

  @override
  String get endingWin => 'Gewinne die Partie';

  @override
  String get endingDraw => 'Halte das Remis';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'In $moves Zügen gewonnen',
      one: 'In 1 Zug gewonnen',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'Remis gehalten';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'Taktik',
      'mates': 'Mattbilder',
      'attack': 'Angriffe',
      'pawns': 'Bauern',
      'other': 'Endspiele',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'Ungedeckte Figur schlagen',
      'fork': 'Gabel',
      'pin': 'Fesselung',
      'skewer': 'Spieß',
      'discoveredAttack': 'Abzugsangriff',
      'discoveredCheck': 'Abzugsschach',
      'doubleCheck': 'Doppelschach',
      'capturingDefender': 'Verteidiger schlagen',
      'deflection': 'Verteidiger ablenken',
      'attraction': 'Figur auf ein schlechtes Feld locken',
      'interference': 'Verteidigungslinie unterbrechen',
      'clearance': 'Weg räumen',
      'xRayAttack': 'Röntgenangriff',
      'intermezzo': 'Zwischenzug',
      'trappedPiece': 'Figur fangen',
      'sacrifice': 'Opfer',
      'quietMove': 'Stiller Zug',
      'defensiveMove': 'Verteidigung finden',
      'mateIn1': 'Matt in einem Zug',
      'mateIn2': 'Matt in zwei Zügen',
      'mateIn3': 'Matt in drei Zügen',
      'mateIn4': 'Matt in vier Zügen',
      'backRankMate': 'Grundreihenmatt',
      'smotheredMate': 'Ersticktes Matt',
      'operaMate': 'Opernmatt',
      'anastasiaMate': 'Anastasia-Matt',
      'arabianMate': 'Arabisches Matt',
      'bodenMate': 'Boden-Matt',
      'hookMate': 'Hakenmatt',
      'epauletteMate': 'Epaulettenmatt',
      'dovetailMate': 'Cozio-Matt',
      'swallowstailMate': 'Schwalbenschwanzmatt',
      'pillsburysMate': 'Pillsbury-Matt',
      'morphysMate': 'Morphy-Matt',
      'doubleBishopMate': 'Matt mit zwei Läufern',
      'blindSwineMate': 'Zwei Türme auf der siebten Reihe',
      'kingsideAttack': 'Angriff am Königsflügel',
      'queensideAttack': 'Angriff am Damenflügel',
      'exposedKing': 'Ungeschützter König',
      'attackingF2F7': 'Angriff auf f2 oder f7',
      'advancedPawn': 'Weit vorgerückter Bauer',
      'promotion': 'Umwandlung',
      'underPromotion': 'Unterverwandlung',
      'enPassant': 'En passant',
      'pawnEndgame': 'Bauernendspiele',
      'rookEndgame': 'Turmendspiele',
      'queenEndgame': 'Damenendspiele',
      'queenRookEndgame': 'Endspiele mit Dame und Turm',
      'bishopEndgame': 'Läuferendspiele',
      'knightEndgame': 'Springerendspiele',
      'other': 'Kein guter Zug mehr',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'Die Antwort war $move. Die Aufgabe kommt morgen wieder.';
  }

  @override
  String get puzzleStormMiss => 'Das kostet zehn Sekunden.';

  @override
  String puzzleThemesWere(String themes) {
    return 'Themen: $themes.';
  }

  @override
  String get skip => 'Überspringen';

  @override
  String get welcomeExplained =>
      'Eröffnungen, Lektionen, Aufgaben und Partien gegen den Computer. Alles ist auf deinem Gerät und geht ohne Verbindung.';

  @override
  String get cannotRead => 'Etwas konnte nicht gelesen werden';

  @override
  String get cannotReadExplained =>
      'Dein Fortschritt oder die Lektionen ließen sich nicht öffnen. Nichts wurde gelöscht. Versuche es noch einmal. Hilft das nicht, schließe die App und öffne sie erneut.';

  @override
  String playItAgain(String move) {
    return 'Dein Zug $move wurde nicht geprüft und zählt nicht. Spiele ihn noch einmal oder probiere einen anderen.';
  }

  @override
  String get howMuchChess => 'Wie gut kennst du Schach?';

  @override
  String get experienceNone => 'Schach ist neu für mich';

  @override
  String get experienceNoneAbout => 'Beginne damit, wie die Figuren ziehen.';

  @override
  String get experienceRules => 'Ich kenne die Regeln';

  @override
  String get experienceRulesAbout => 'Ich spiele ab und zu.';

  @override
  String get experienceClub => 'Ich spiele oft';

  @override
  String get experienceClubAbout => 'Ich kenne einige Eröffnungen und gängige Taktiken.';

  @override
  String get experienceAdvanced => 'Ich spiele Turniere';

  @override
  String get experienceAdvancedAbout => 'Ich suche mehr Tiefe.';

  @override
  String get whatDoYouWant => 'Was willst du am meisten?';

  @override
  String get goalAll => 'Von allem etwas';

  @override
  String get goalAllAbout => 'Eröffnungen, Lektionen und Aufgaben im Wechsel.';

  @override
  String get goalOpenings => 'Eröffnungen lernen';

  @override
  String get goalOpeningsAbout => 'An den meisten Tagen eine neue Variante.';

  @override
  String get goalSkills => 'Besser spielen';

  @override
  String get goalSkillsAbout => 'Taktik, Pläne und Endspiele vor Eröffnungen.';

  @override
  String get howLongEachDay => 'Wie lange willst du jeden Tag üben?';

  @override
  String get howLongEachDayAbout =>
      'Jeden Tag ein wenig bringt mehr als einmal pro Woche viel. Du kannst das jederzeit ändern.';

  @override
  String minutesADay(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get threeOpenings => 'Drei Eröffnungen für jede Partie';

  @override
  String get threeOpeningsAbout =>
      'Diese passen für den Anfang zu dir. Du kannst jede ändern, jetzt oder später.';

  @override
  String get asWhite => 'Mit Weiß';

  @override
  String get againstE4 => 'Mit Schwarz gegen 1. e4';

  @override
  String get againstD4 => 'Mit Schwarz gegen 1. d4';

  @override
  String get learnThese => 'Diese lernen';

  @override
  String get findYourLevel => 'Finde dein Niveau';

  @override
  String get findYourLevelAbout =>
      'Zwölf Aufgaben, die mit jeder Antwort schwerer oder leichter werden. Sie bestimmen, mit welchen Lektionen, Aufgaben und Gegnern du startest. Das dauert etwa fünf Minuten.';

  @override
  String get findYourLevelShort => 'Zwölf Aufgaben, etwa fünf Minuten';

  @override
  String solveTwelve(int count) {
    return '$count Aufgaben lösen';
  }

  @override
  String get withoutTheTest => 'Ohne Test starten';

  @override
  String get iDoNotKnow => 'Ich weiß es nicht';

  @override
  String get testGoesOn => 'Weiter zur nächsten.';

  @override
  String levelFound(int rating) {
    return 'Deine Aufgabenwertung ist etwa $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'Dort beginnen deine Lektionen und Aufgaben. Gegen den Computer sollte Stufe $level zu dir passen.';
  }

  @override
  String get startWithOneLesson => 'Beginne mit einer Lektion';

  @override
  String get firstLessonExplained =>
      'Sie dauert ein paar Minuten, und du ziehst die Figuren selbst.';

  @override
  String get stepLesson => 'Eine Lektion machen';

  @override
  String get stepLessonDone => 'Lektion beendet';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben lösen',
      one: '1 Aufgabe lösen',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'Aufgaben gelöst';

  @override
  String get tabAnalyse => 'Analyse';

  @override
  String get newAnalysis => 'Beim ersten Zug beginnen';

  @override
  String get setUpPosition => 'Stellung aufbauen';

  @override
  String get setUpPositionAbout => 'Stell die Figuren hin, wo du sie willst';

  @override
  String get pasteGame => 'Partie oder Stellung einfügen';

  @override
  String get pasteGameAbout => 'PGN und FEN, aus jeder Schach-App';

  @override
  String get yourAnalyses => 'Deine Analysen';

  @override
  String get noAnalyses =>
      'Untersuche jede Stellung mit Engine und Statistik. Was du ausprobierst, wird hier gespeichert.';

  @override
  String get anAnalysis => 'Analyse';

  @override
  String get panelMoves => 'Züge';

  @override
  String get panelEngine => 'Engine';

  @override
  String get panelOpenings => 'Eröffnungen';

  @override
  String get noMovesYet =>
      'Spiele Züge auf dem Brett. Gehst du zurück und spielst einen anderen, entsteht eine Abzweigung.';

  @override
  String editMove(String move) {
    return '$move kommentieren';
  }

  @override
  String get comment => 'Kommentar';

  @override
  String get moveSign => 'Zeichen';

  @override
  String get noSign => 'Keines';

  @override
  String get save => 'Speichern';

  @override
  String get makeMainLine => 'Zur Hauptvariante machen';

  @override
  String get deleteFromHere => 'Ab hier löschen';

  @override
  String get moreActions => 'Mehr';

  @override
  String get renameAnalysis => 'Umbenennen';

  @override
  String get nameOfAnalysis => 'Name';

  @override
  String get copyPosition => 'Stellung kopieren';

  @override
  String get copyMoves => 'Züge kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String get deleteAnalysis => 'Diese Analyse löschen';

  @override
  String get deleteAnalysisQuestion => 'Diese Analyse mit allen Zügen löschen?';

  @override
  String get analysisUnreadable => 'Diese Analyse kann nicht mehr gelesen werden. Löschen?';

  @override
  String get delete => 'Löschen';

  @override
  String engineThinks(int depth) {
    return 'Rechnet, Tiefe $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'Tiefe $depth';
  }

  @override
  String get engineStarts => 'Startet';

  @override
  String get engineOff => 'Aus';

  @override
  String get engineStuck => 'Sie antwortet nicht.';

  @override
  String get goDeeper => 'Tiefer rechnen';

  @override
  String get linesShown => 'Varianten';

  @override
  String get showThreat => 'Drohung der anderen Seite zeigen';

  @override
  String get evalEqual => 'Etwa ausgeglichen';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'etwas besser',
      'clearly': 'klar besser',
      'other': 'auf Gewinn',
    });
    return '$_temp0 steht $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 setzt in $count matt';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 gewinnt';
  }

  @override
  String get evalDraw => 'Remis';

  @override
  String get evalExact => 'Bei so wenigen Figuren steht das Ergebnis fest.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return 'Matt. $_temp0 hat gewonnen.';
  }

  @override
  String get gameOverDraw => 'Die Partie ist vorbei: remis.';

  @override
  String get allPlayers => 'Alle Spielstärken';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'Spielstärke unter 1200',
      'from1200': 'Spielstärke 1200 bis 1599',
      'from1600': 'Spielstärke 1600 bis 1999',
      'other': 'Spielstärke ab 2000',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'Wessen Partien';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Partien',
      one: '1 Partie',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'Weiß gewann $white%, $draws% endeten remis, Schwarz gewann $black%';
  }

  @override
  String get gamesRunOut => 'Zu wenige Partien erreichen diese Stellung. Die Engine schlägt vor:';

  @override
  String get inYourOwnLines => 'In deinen eigenen Varianten';

  @override
  String inYourOpening(String course) {
    return 'In deinem Kurs $course';
  }

  @override
  String get noGamesForSetup =>
      'Für selbst aufgebaute Stellungen gibt es keine Statistik. Die Engine schlägt vor:';

  @override
  String get analyseThis => 'Analysieren';

  @override
  String get whoMoves => 'Wer ist am Zug';

  @override
  String get mayCastle => 'Darf noch rochieren';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0, kurz';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0, lang';
  }

  @override
  String get firstPosition => 'Grundstellung';

  @override
  String get clearBoard => 'Leeres Brett';

  @override
  String get eraser => 'Figuren entfernen';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    String _temp1 = intl.Intl.selectLogic(role, {
      'pawn': 'er Bauer',
      'knight': 'er Springer',
      'bishop': 'er Läufer',
      'rook': 'er Turm',
      'queen': 'e Dame',
      'other': 'er König',
    });
    return '$_temp0$_temp1';
  }

  @override
  String get analysePosition => 'Diese Stellung analysieren';

  @override
  String get setupNeedsKings => 'Jede Seite braucht genau einen König.';

  @override
  String get setupPawns => 'Bauern dürfen nicht auf der ersten oder letzten Reihe stehen.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 steht im Schach, also muss $_temp1 am Zug sein.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 hat mehr als acht Bauern.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 hat mehr Figuren, als in einer Partie möglich ist. Jede zusätzliche Dame, jeder Turm, Läufer oder Springer war einmal ein Bauer. Entferne also dafür einen Bauern.';
  }

  @override
  String get setupOver => 'In dieser Stellung ist die Partie schon vorbei.';

  @override
  String get setupImpossible => 'Diese Stellung kann in einer Partie nicht entstehen.';

  @override
  String get pasteFromClipboard => 'Einfügen';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'Öffnen';

  @override
  String get readingText => 'Wird gelesen';

  @override
  String get cannotReadGame => 'In diesem Text war keine Partie oder Stellung zu lesen.';

  @override
  String get partlyRead => 'Einige Züge passten nicht und wurden ausgelassen.';

  @override
  String severalGames(int count) {
    return '$count Partien. Wähle eine.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '$white gegen $black';
  }

  @override
  String gameNumber(int number) {
    return 'Partie $number';
  }

  @override
  String get underOnePercent => 'unter 1%';

  @override
  String get newAnalysisAbout => 'Ein leeres Brett für jede Eröffnung';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'Das Gerät ist heiß, daher braucht die Engine länger.',
      'warm': 'Das Gerät ist warm, daher braucht die Engine länger.',
      'saving': 'Das Gerät spart Strom, daher braucht die Engine länger.',
      'busy': 'Das Gerät ist beschäftigt, daher braucht die Engine länger.',
      'other': 'Der Akku ist fast leer, daher braucht die Engine länger.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Deine Varianten mit Weiß',
      'other': 'Deine Varianten mit Schwarz',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout =>
      'Varianten, die du selbst hinzugefügt hast. Sie kommen wie alle anderen zur Wiederholung.';

  @override
  String get learnMoves => 'Diese Züge lernen';

  @override
  String get whichLines => 'Welche Züge';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alle $count Varianten',
      one: 'Die ganze Variante',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts => 'Hast du in einer Stellung zwei Züge, wird nur der erste gelernt.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return 'Darin gibt es keinen Zug von $_temp0.';
  }

  @override
  String get nameOfLine => 'Name der Variante';

  @override
  String get addToMyLines => 'Zu meinen Varianten hinzufügen';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Varianten hinzugefügt. Du findest sie unter Eröffnungen.',
      one: '1 Variante hinzugefügt. Du findest sie unter Eröffnungen.',
      zero: 'Diese Varianten hast du schon.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea =>
      'Diese Variante hast du selbst hinzugefügt. Sieh dir zuerst die Züge an und spiele sie dann aus dem Kopf.';

  @override
  String get ownMove => 'Diesen Zug hast du selbst gewählt.';

  @override
  String get endOfLine => 'Das ist die ganze Variante';

  @override
  String get deleteLine => 'Diese Variante löschen';

  @override
  String get deleteLineQuestion =>
      'Diese Variante löschen? Züge, die auch in anderen Varianten vorkommen, werden weiter wiederholt.';

  @override
  String get upToHere => 'Bis zum Zug auf dem Brett';

  @override
  String get yourLine => 'Deine Variante';

  @override
  String branchesAfter(String move) {
    return 'Zweigt nach $move ab';
  }

  @override
  String lineOptions(String title) {
    return '$title, Optionen';
  }

  @override
  String get learnThisLine => 'Diese Variante lernen';

  @override
  String coverageNow(int percent) {
    return 'Du hast eine Antwort auf $percent% von dem, was in den ersten fünf Zügen gespielt wird.';
  }

  @override
  String coverageLater(int percent) {
    return 'Wenn du alle Varianten deiner Eröffnungen kannst, sind es $percent%.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Deine Antworten mit Weiß',
      'other': 'Deine Antworten mit Schwarz',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'Gezählt in den Partien von $players.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'Spielern unter 1200',
      'from1200': 'Spielern von 1200 bis 1599',
      'from1600': 'Spielern von 1600 bis 1999',
      'from2000': 'Spielern ab 2000',
      'other': 'Spielern aller Stärken',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'Wo dir noch eine Antwort fehlt';

  @override
  String get gapsNone => 'Du hast auf fast alles, was hier gespielt wird, eine Antwort.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent von 100 Partien',
      one: '1 von 100 Partien',
      zero: 'Weniger als 1 von 100 Partien',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count Eröffnungen',
      one: '1. e4 e5: 1 Eröffnung',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 und andere Antworten: $count Eröffnungen',
      one: '1. e4 und andere Antworten: 1 Eröffnung',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count Eröffnungen',
      one: '1. d4: 1 Eröffnung',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Andere erste Züge: $count Eröffnungen',
      one: 'Andere erste Züge: 1 Eröffnung',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gegen 1. e4: $count Eröffnungen',
      one: 'Gegen 1. e4: 1 Eröffnung',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gegen 1. e4, Sizilianisch: $count Eröffnungen',
      one: 'Gegen 1. e4, Sizilianisch: 1 Eröffnung',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gegen 1. d4: $count Eröffnungen',
      one: 'Gegen 1. d4: 1 Eröffnung',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gegen andere erste Züge: $count Eröffnungen',
      one: 'Gegen andere erste Züge: 1 Eröffnung',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'Aufgaben aus dieser Eröffnung';

  @override
  String get moveHere => 'Die gewählte Figur kann hierhin';

  @override
  String squareEmpty(String square) {
    return '$square, leer';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece von $from nach $to';
  }

  @override
  String get typeMove => 'Zug eintippen';

  @override
  String get typeSquare => 'Feld eintippen';

  @override
  String get typeMoveHow => 'Schreib ihn, wie du magst: Nf3, e2e4, Springer f3, O-O.';

  @override
  String get typeSquareHow =>
      'Ein Buchstabe von a bis h und eine Zahl von 1 bis 8, zum Beispiel e4.';

  @override
  String get typedNoMove => 'Das ist hier kein Zug, oder mehrere Figuren könnten ihn machen.';

  @override
  String get typedNoSquare => 'Das ist kein Feld.';

  @override
  String get playIt => 'Spielen';

  @override
  String get tapIt => 'Wählen';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'Bauer',
      'knight': 'Springer',
      'bishop': 'Läufer',
      'rook': 'Turm',
      'queen': 'Dame',
      'other': 'König',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, markiert';
  }

  @override
  String squareStar(String square) {
    return '$square, mit Stern';
  }

  @override
  String get settingsLearning => 'Lernen';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, $minutes am Tag';
  }

  @override
  String get settingsOpenings => 'Deine Eröffnungen';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Eröffnungen',
      one: '1 Eröffnung',
      zero: 'Keine gewählt',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'Brett und Aussehen';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get languageOfPhone => 'Sprache des Handys';

  @override
  String get languageMoves =>
      'Züge werden in jeder Sprache gleich geschrieben: K ist der König, Q die Dame, R der Turm, B der Läufer und N der Springer.';

  @override
  String get settingsSound => 'Ton und Eingabe';

  @override
  String get settingsAbout => 'Über Tabiya';

  @override
  String get boardColour => 'Brett';

  @override
  String get boardSlate => 'Schiefer';

  @override
  String get boardGreen => 'Grün';

  @override
  String get boardWood => 'Holz';

  @override
  String get boardGrey => 'Grau';

  @override
  String get pieceSet => 'Figuren';

  @override
  String get piecesCburnett => 'Klassisch';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'Rund';

  @override
  String get piecesFantasy => 'Fantasie';

  @override
  String get moveSpeed => 'Tempo der Figuren';

  @override
  String get speedStill => 'Sofort';

  @override
  String get speedFast => 'Schnell';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedSlow => 'Langsam';

  @override
  String get showCoordinates => 'Buchstaben und Zahlen am Brett';

  @override
  String get appTheme => 'Hell oder dunkel';

  @override
  String get themeSystem => 'Wie das Gerät';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get playSounds => 'Töne';

  @override
  String get playSoundsAbout => 'Züge, Schlagen und Schach. Stumm, wenn das Gerät stumm ist.';

  @override
  String get vibrateSetting => 'Vibration';

  @override
  String get vibrateAbout => 'Ein leichtes Tippen bei einem Zug, ein stärkeres bei einem Fehler.';

  @override
  String get typeMovesSetting => 'Züge eintippen';

  @override
  String get typeMovesAbout =>
      'Zeigt an jedem Brett eine Tastaturtaste. Mit Bildschirmleser ist sie immer da.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {'true': 'Töne an', 'other': 'Töne aus'});
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'Vibration an',
      'other': 'Vibration aus',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya lehrt Schach ohne Verbindung, Konto oder Werbung. Nichts, was du tust, wird an irgendwen gesendet.';

  @override
  String get aboutFree =>
      'Es ist freie Software unter der GNU General Public License, Version 3. Du darfst sie nutzen, untersuchen, ändern und weitergeben.';

  @override
  String versionNumber(String version) {
    return 'Version $version';
  }

  @override
  String get yourProgress => 'Dein Fortschritt';

  @override
  String get progressOpenings => 'Eröffnungen in deinem Gedächtnis';

  @override
  String get progressOpeningsAbout => 'Wie gut du die Züge jeder Eröffnung kennst.';

  @override
  String get memoryUnseen => 'Noch nicht gelernt';

  @override
  String get memoryLearning => 'Neu';

  @override
  String get memoryFamiliar => 'Vertraut';

  @override
  String get memorySolid => 'Sicher';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening: $solid Züge sicher, $familiar vertraut, $learning neu, $unseen noch nicht gelernt';
  }

  @override
  String movesKnown(int known, int all) {
    return '$known von $all Zügen';
  }

  @override
  String get progressReviews => 'Kommende Wiederholungen';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Züge werden in den nächsten sieben Tagen fällig.',
      one: '1 Zug wird in den nächsten sieben Tagen fällig.',
      zero: 'In den nächsten sieben Tagen wird nichts fällig.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Züge',
      one: '1 Zug',
      zero: 'keine Züge',
    );
    return '$day: $_temp0';
  }

  @override
  String get progressGames => 'Gegen den Computer';

  @override
  String get progressPuzzles => 'Aufgaben';

  @override
  String ratingFrom(int before, String date) {
    return '$before am $date';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name: von $before am $date auf $now';
  }

  @override
  String get progressWeak => 'Themen zum Üben';

  @override
  String get progressWeakAbout => 'Diese laufen schlechter als deine anderen Aufgaben.';

  @override
  String themeSolved(int solved, int tried) {
    return '$solved von $tried gelöst';
  }

  @override
  String get progressMilestones => 'Stationen auf deinem Weg';

  @override
  String get milestoneFirstLine => 'Erste Variante auswendig gelernt';

  @override
  String get milestoneFirstLesson => 'Erste Lektion';

  @override
  String milestoneGroup(String group) {
    return 'Alle Lektionen: $group';
  }

  @override
  String milestoneOpening(String opening) {
    return 'Komplett: $opening';
  }

  @override
  String milestoneLevel(int level) {
    return 'Stufe $level besiegt';
  }

  @override
  String milestonePuzzles(int count) {
    return '$count Aufgaben gelöst';
  }

  @override
  String milestoneDays(int count) {
    return '$count Übungstage';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done von $total';
  }

  @override
  String milestonesAll(int count) {
    return 'Alle $count zeigen';
  }

  @override
  String get nextStations => 'Als Nächstes';

  @override
  String get reminders => 'Erinnerungen';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'Gegen $time', 'other': 'Aus'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'An Wiederholungen erinnern';

  @override
  String get remindMeAbout =>
      'An Tagen, an denen Züge auf dich warten. Ohne Üben endet das nach zwei Wochen.';

  @override
  String get remindAt => 'Gegen welche Uhrzeit';

  @override
  String get remindersRefused =>
      'Dein Gerät erlaubt Tabiya keine Mitteilungen. Du kannst sie in seinen Einstellungen erlauben.';

  @override
  String get openPhoneSettings => 'Geräteeinstellungen öffnen';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Züge warten auf dich',
      one: '1 Zug wartet auf dich',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Eine Wiederholung dauert etwa $minutes Minuten.',
      one: 'Eine Wiederholung dauert etwa eine Minute.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'Das ist die letzte Erinnerung, bis du Tabiya wieder öffnest.';

  @override
  String get yourData => 'Deine Daten';

  @override
  String get yourDataAbout =>
      'Was du lernst, bleibt auf diesem Gerät, und Tabiya sendet es nirgendwohin. Speichere ab und zu eine Kopie, auch bevor du das Gerät wechselst.';

  @override
  String get yourDataInBackup =>
      'Wenn dein Gerät sich in iCloud oder auf einem Computer sichert, sind diese Daten auch in der Sicherung enthalten.';

  @override
  String get yourDataNow => 'Kopie speichern oder zurückholen';

  @override
  String get saveCopy => 'Kopie speichern';

  @override
  String get saveCopyAbout =>
      'Eine Datei mit Fortschritt, Partien und Einstellungen. Du wählst, wohin sie kommt.';

  @override
  String get restoreCopy => 'Kopie zurückholen';

  @override
  String get restoreCopyAbout => 'Wähle eine Datei, die du früher gespeichert hast.';

  @override
  String get copySaved => 'Deine Kopie ist gespeichert.';

  @override
  String get copyRestored => 'Deine Kopie ist wieder da.';

  @override
  String get copyIsOther => 'Diese Datei ist keine Kopie von Tabiya.';

  @override
  String get copyIsDamaged =>
      'Diese Kopie ist beschädigt und kann nicht verwendet werden. Nichts wurde geändert.';

  @override
  String get copyIsNewer =>
      'Diese Kopie stammt von einem neueren Tabiya. Aktualisiere zuerst die App.';

  @override
  String get copyFailed =>
      'Das hat nicht geklappt. Prüfe, ob genug Speicher frei ist, und versuche es noch einmal. Nichts wurde geändert.';

  @override
  String get restoreQuestion => 'Diese Kopie zurückholen?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines Varianten',
      one: '1 Variante',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons Lektionen',
      one: '1 Lektion',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles gelöste Aufgaben',
      one: '1 gelöste Aufgabe',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games beendete Partien',
      one: '1 beendete Partie',
    );
    return 'Sie enthält $_temp0, $_temp1, $_temp2 und $_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'Zuletzt geübt: $date.';
  }

  @override
  String get restoreWarning => 'Sie ersetzt alles auf diesem Gerät, auch deine Einstellungen.';

  @override
  String get replace => 'Zurückholen';

  @override
  String sourceAt(String address) {
    return 'Der Quellcode dieser Version steht unter $address';
  }

  @override
  String get otherReplies => 'Andere Antworten';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Antworten zu lernen',
      one: 'Noch 1 Antwort zu lernen',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'Alle anderen Antworten gelernt';

  @override
  String get otherRepliesAbout =>
      'Was dein Gegner in dieser Variante noch spielen kann, und deine beste Antwort darauf. Gelernte Antworten kommen in Wiederholungen und Quiz wieder.';

  @override
  String get learnNextReply => 'Die nächste lernen';

  @override
  String replyTitle(String move) {
    return 'Was, wenn $move?';
  }

  @override
  String replyAfterMove(String move) {
    return 'Nach $move';
  }

  @override
  String get replyAtStart => 'Beim ersten Zug';

  @override
  String replyInThisLine(String move) {
    return 'Diese Variante beantwortet $move.';
  }

  @override
  String replyShare(int percent) {
    return '$percent% spielen das';
  }

  @override
  String get replyRare => 'Selten gespielt';

  @override
  String get replyBest => 'Erste Wahl der Engine';

  @override
  String get replyMistake => 'Fehler';

  @override
  String get replyBlunder => 'Grober Fehler';

  @override
  String get replyFalls => 'Tappt in eine Falle';

  @override
  String get replyTraps => 'Stellt eine Falle';

  @override
  String replyTaught(String line) {
    return 'Hat eine eigene Variante: $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return '$percent von 100 wählen diesen Zug.';
  }

  @override
  String get replyIdeaRare => 'Nur wenige wählen diesen Zug.';

  @override
  String get replyIdeaBest => 'Er ist die erste Wahl der Engine.';

  @override
  String get replyIdeaMistake => 'Er ist ein Fehler, und du siehst gleich, warum.';

  @override
  String get replyIdeaFalls => 'Er schlägt etwas, das nur umsonst aussieht.';

  @override
  String get replyIdeaTraps => 'Hier geht eine natürliche Antwort schief, also pass auf.';

  @override
  String get replyIdeaSound => 'Er ist ein solider Zug, also halte eine Antwort bereit.';

  @override
  String replyNot(String move, String text) {
    return 'Nicht $move. $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'Am Ende dieser Variante: $evaluation.';
  }

  @override
  String get replyMates => 'Das endet mit Matt.';

  @override
  String get factSame => 'Derselbe Zug wie in der Variante, die du kennst.';

  @override
  String get factTakesBack => 'Er schlägt zurück.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return 'Er schlägt $_temp0 auf $square.';
  }

  @override
  String get factCheck => 'Er gibt Schach.';

  @override
  String get factCastles => 'Er bringt den König in Sicherheit und einen Turm ins Spiel.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'die Dame', 'other': 'den König'});
    return 'Er fesselt $_temp0 auf $square an $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return 'Er greift $_temp0 auf $square an.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return 'Er deckt $_temp0 auf $square.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return 'Er bringt $_temp0 aus der Gefahr.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return 'Er bringt $_temp0 ins Spiel.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'den Bauern',
      'knight': 'den Springer',
      'bishop': 'den Läufer',
      'rook': 'den Turm',
      'queen': 'die Dame',
      'other': 'den König',
    });
    return 'Er macht Platz für $_temp0 auf $square.';
  }

  @override
  String factCentre(String square) {
    return 'Er kämpft um $square im Zentrum.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Antworten lernen',
      one: '1 weitere Antwort lernen',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'Andere Antworten gelernt';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Weiß', 'other': 'Schwarz'});
    return '$_temp0 ist mit $move von deiner Variante abgewichen. Du kannst die Antwort lernen.';
  }

  @override
  String get learnReply => 'Antwort lernen';

  @override
  String get unsoundNote =>
      'Ganz ehrlich: Gegen die besten Antworten verliert dieses Gambit. Es gewinnt Partien, weil diese Antworten schwer zu finden sind.';

  @override
  String get unsoundTag => 'Die Engine traut ihm nicht';
}
