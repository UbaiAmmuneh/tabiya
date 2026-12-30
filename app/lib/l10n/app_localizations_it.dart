// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class StringsIt extends Strings {
  StringsIt([String locale = 'it']) : super(locale);

  @override
  String get close => 'Chiudi';

  @override
  String get tabToday => 'Oggi';

  @override
  String get tabOpenings => 'Aperture';

  @override
  String get openingsUnreadable =>
      'Impossibile leggere le aperture. Reinstalla l’app per ripararle.';

  @override
  String get whenYouPlayWhite => 'Quando giochi col Bianco';

  @override
  String get whenYouPlayBlack => 'Quando giochi col Nero';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count varianti',
      one: '1 variante',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return 'Varianti imparate: $learned su $total';
  }

  @override
  String get learnFirstLine => 'Impara la prima variante';

  @override
  String get learnNextLine => 'Impara la prossima variante';

  @override
  String get tierStarter => 'Variante base';

  @override
  String get tierClub => 'Variante da circolo';

  @override
  String get tierAdvanced => 'Variante avanzata';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, si stacca dopo $move';
  }

  @override
  String get lineLearned => 'Imparata';

  @override
  String moveOf(int number, int total) {
    return 'Mossa $number di $total';
  }

  @override
  String get chessBoard => 'Scacchiera';

  @override
  String get theIdea => 'L’idea';

  @override
  String get start => 'Inizia';

  @override
  String get whatNextInGame => 'Cosa fare ora nella partita';

  @override
  String get threatsFirst =>
      'Guarda sempre prima cosa attacca la mossa dell’avversario. Il piano può aspettare.';

  @override
  String get allFromMemory => 'Hai giocato tutte le mosse a memoria.';

  @override
  String someFromMemory(int clean, int total) {
    return 'Mosse giocate senza aiuto: $clean su $total. Le altre torneranno prima.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move è buona, ma non in questa variante';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason Trova la mossa di questa variante.';
  }

  @override
  String isAMistake(String move) {
    return '$move qui è un errore';
  }

  @override
  String theMoveIs(String move) {
    return 'La mossa è $move';
  }

  @override
  String get notThatMove => 'Non è questa';

  @override
  String get tryAgain => 'Pensa a cosa ha cambiato l’ultima mossa, poi riprova.';

  @override
  String playMove(String move) {
    return 'Gioca $move';
  }

  @override
  String get watchOpeningMoves => 'Guarda le mosse d’apertura';

  @override
  String rightMove(String move) {
    return 'Giusto: $move';
  }

  @override
  String get whereDoesPieceGo => 'Dove va il pezzo segnato?';

  @override
  String get yourMove => 'Tocca a te';

  @override
  String whitePlayed(String move) {
    return 'Il Bianco ha giocato $move.';
  }

  @override
  String blackPlayed(String move) {
    return 'Il Nero ha giocato $move.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'La tua ultima mossa, $move: $reason';
  }

  @override
  String get playFromStart => 'Gioca la variante dall’inizio.';

  @override
  String get showThePiece => 'Mostra il pezzo';

  @override
  String get showTheMove => 'Mostra la mossa';

  @override
  String get practiseAgain => 'Allenati ancora';

  @override
  String get finish => 'Fine';

  @override
  String get continueAction => 'Continua';

  @override
  String get settings => 'Impostazioni';

  @override
  String get startWithOneLine => 'Inizia con una variante';

  @override
  String get firstDayExplained =>
      'Impara poche mosse oggi. Tornano in ripasso poco prima che tu le dimentichi.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Circa $minutes minuti oggi',
      one: 'Circa 1 minuto oggi',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'Puoi fermarti quando vuoi e continuare più tardi.';

  @override
  String get doneForToday => 'Per oggi è tutto';

  @override
  String get doneExplained =>
      'Le tue mosse torneranno quando sarà ora di rivederle. In Aperture puoi sempre imparare altro.';

  @override
  String get startSession => 'Inizia';

  @override
  String get continueSession => 'Continua';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ripassa $count mosse',
      one: 'Ripassa 1 mossa',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'Niente più da ripassare';

  @override
  String get stepNewLine => 'Impara una nuova variante';

  @override
  String get stepNewLineDone => 'Nuova variante imparata';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rispondi a $count domande',
      one: 'Rispondi a 1 domanda',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'Quiz finito';

  @override
  String courseAndLine(String course, String line) {
    return '$course: $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni di allenamento',
      one: '1 giorno di allenamento',
      zero: 'Allenati oggi per iniziare una serie',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'Due giorni di riposo a settimana non la interrompono.';

  @override
  String get practise => 'Allenati';

  @override
  String get quickQuiz => 'Quiz veloce';

  @override
  String get quickQuizExplained => 'Dieci domande miste sulle tue varianti';

  @override
  String get speedRun => 'Corsa veloce';

  @override
  String get speedRunExplained => 'Un minuto, finisce al primo errore';

  @override
  String speedRunBest(int count) {
    return 'Un minuto, finisce al primo errore. Il tuo record: $count';
  }

  @override
  String get weeklyExam => 'Esame settimanale';

  @override
  String get weeklyExamExplained => 'Venti domande su tutto ciò che sai';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Di nuovo tra $days giorni',
      one: 'Di nuovo domani',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'Le aperture che studio';

  @override
  String get chooseOpeningsExplained =>
      'Da qui arrivano le nuove varianti. Una col Bianco, una contro 1. e4 e una contro 1. d4 coprono ogni partita.';

  @override
  String get learning => 'In studio';

  @override
  String get addOpening => 'Impara questa apertura';

  @override
  String get removeOpening => 'Non proporre più questa apertura';

  @override
  String get searchOpenings => 'Cerca tra tutte le aperture';

  @override
  String get searchHint => 'Nome, codice o mosse';

  @override
  String get clearSearch => 'Cancella';

  @override
  String get noOpeningFound =>
      'Nessuna apertura trovata. Prova con parte di un nome, un codice come C50 o mosse come e4 e5.';

  @override
  String openingCount(int count) {
    return 'Tutte le $count aperture con un nome';
  }

  @override
  String get back => 'Indietro di una mossa';

  @override
  String get forward => 'Avanti di una mossa';

  @override
  String get whatPeoplePlay => 'Cosa si gioca qui';

  @override
  String get noStatistics => 'Troppo poche partite arrivano a questa posizione per dirlo.';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return 'Imparala nel corso «$course»';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ripassa $count mosse',
      one: 'Ripassa 1 mossa',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'Interrogami';

  @override
  String get fromMemory => 'Giocala a memoria';

  @override
  String get learnAgain => 'Imparala di nuovo';

  @override
  String get punishLine => 'Punisci un errore';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    return '$_temp0 minaccia $move. $text';
  }

  @override
  String allows(String move, String reply) {
    return '$move permette $reply.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move permette $reply e matto in $count.',
      one: '$move permette $reply, che è scacco matto.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'Anche questa è una buona mossa. Trova quella di questa variante.';

  @override
  String lookAgain(String move) {
    return 'Riguardiamo $move';
  }

  @override
  String questionOf(int number, int total) {
    return 'Domanda $number di $total';
  }

  @override
  String get askFindMove => 'Cosa giochi?';

  @override
  String get askCompleteLine => 'Gioca il resto della variante';

  @override
  String get askBlindfold => 'Segui le mosse a mente, poi gioca la tua';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    return '$_temp0 ha sbagliato. Puniscilo';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'il Bianco', 'other': 'il Nero'});
    return 'Cosa minaccia $_temp0?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'il Bianco', 'other': 'il Nero'});
    return 'Gioca la mossa che $_temp0 farebbe ora.';
  }

  @override
  String askWhy(String move) {
    return 'Perché $move?';
  }

  @override
  String get askName => 'Che apertura è?';

  @override
  String get askPlan => 'Qual è il tuo piano qui?';

  @override
  String get askStructure => 'Quale variante finisce con questi pedoni?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Manca il tuo cavallo',
      'bishop': 'Manca il tuo alfiere',
      'rook': 'Manca la tua torre',
      'other': 'Manca la tua donna',
    });
    return '$_temp0. Qual è il suo posto?';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'Partiva da $square. Tocca la sua casa in «$line».';
  }

  @override
  String askVerdict(String move) {
    return '$move è buona qui?';
  }

  @override
  String get askOrder => 'Vuoi giocare entrambe le mosse. Quale viene prima?';

  @override
  String get goodMove => 'Buona mossa';

  @override
  String get mistake => 'Errore';

  @override
  String get correct => 'Giusto';

  @override
  String get incorrect => 'Non proprio';

  @override
  String theAnswerIs(String answer) {
    return 'La risposta è $answer.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'La minaccia è $move. $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move è buona. $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move qui è un errore. $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return 'Prima viene $move. $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'Va in $square. $reason';
  }

  @override
  String alsoGood(String move) {
    return 'Anche $move è buona, ma la tua variante gioca altro.';
  }

  @override
  String get next => 'Avanti';

  @override
  String get seeResult => 'Vedi il risultato';

  @override
  String quizResult(int correct, int total) {
    return 'Risposte giuste: $correct su $total';
  }

  @override
  String get allRight => 'Tutte le risposte giuste.';

  @override
  String get worthAnotherLook => 'Da rivedere';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errori',
      one: '1 errore',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'Per tipo di domanda';

  @override
  String scoreOf(int correct, int total) {
    return '$correct su $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mosse trovate',
      one: '1 mossa trovata',
      zero: 'Nessuna mossa stavolta',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'La tua corsa migliore finora è $count.';
  }

  @override
  String get speedNewBest => 'È la tua corsa migliore di sempre.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'Trova la mossa',
      'completeLine': 'Completa la variante',
      'why': 'Perché questa mossa',
      'nameOpening': 'Nomina l’apertura',
      'plan': 'Trova il piano',
      'punish': 'Punisci l’errore',
      'threat': 'Vedi la minaccia',
      'structure': 'Riconosci i pedoni',
      'pieceHome': 'Rimetti il pezzo',
      'goodOrBad': 'Buona o cattiva',
      'moveOrder': 'Ordine delle mosse',
      'other': 'Alla cieca',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'Quanto bene vuoi ricordare';

  @override
  String get recallExplained =>
      'Un obiettivo più alto significa più ripassi e meno mosse dimenticate.';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'Meno ripassi';

  @override
  String get recallNormal => 'Consigliato';

  @override
  String get recallHigh => 'Più ripassi';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get helpAndContact => 'Aiuto e contatti';

  @override
  String get opensInBrowser => 'Si apre nel browser';

  @override
  String pageNotOpened(String address) {
    return 'Impossibile aprire questa pagina. L’indirizzo della pagina è $address';
  }

  @override
  String get licences => 'Licenze e crediti';

  @override
  String get tabPlay => 'Gioca';

  @override
  String levelNumber(int number) {
    return 'Livello $number';
  }

  @override
  String levelRating(int rating) {
    return 'Circa $rating punti.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'Fa errori da principiante, e tanti.',
      'casual': 'Vede le minacce semplici e altre le sfuggono, come succede a tutti.',
      'club': 'Gioca come chi frequenta un circolo, errori compresi.',
      'held': 'Un motore frenato. Punisce la maggior parte degli errori.',
      'other': 'Il motore senza limiti, che però pensa poco.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'L’hai battuto con l’allenatore.';

  @override
  String get beaten => 'L’hai battuto.';

  @override
  String get youPlay => 'Il tuo colore';

  @override
  String get playWhite => 'Bianco';

  @override
  String get playBlack => 'Nero';

  @override
  String get playEither => 'A caso';

  @override
  String get helpTitle => 'Aiuto';

  @override
  String get withCoach => 'Con l’allenatore';

  @override
  String get serious => 'Sul serio';

  @override
  String get coachExplained =>
      'L’allenatore ti avvisa prima di un grave errore, dà indizi e ti lascia ritirare le mosse. La partita non conta per il punteggio.';

  @override
  String get seriousUnrated =>
      'Senza aiuti e senza ritirare mosse. La partita non conta per il punteggio, perché non parte dalla prima mossa.';

  @override
  String get seriousExplained =>
      'Senza aiuti e senza ritirare mosse. Il risultato cambia il tuo punteggio.';

  @override
  String get clockTitle => 'Orologio';

  @override
  String get noClock => 'Senza orologio';

  @override
  String get otherClock => 'Personalizzato';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti a testa',
      one: '1 minuto a testa',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondi in più dopo ogni mossa',
      one: '1 secondo in più dopo ogni mossa',
      zero: 'Nessun incremento dopo le mosse',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'Usa questo tempo';

  @override
  String clockMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes min + $seconds s';
  }

  @override
  String get openingTitle => 'Apertura';

  @override
  String get anyOpening => 'Qualsiasi apertura';

  @override
  String get rehearseExplained =>
      'Il computer segue l’apertura come la giocano le persone, poi continua da solo.';

  @override
  String get startPosition => 'La tua posizione';

  @override
  String get pastePosition => 'Incolla una posizione';

  @override
  String get pasteExplained =>
      'Incolla una posizione in FEN, il formato di una riga usato dai programmi di scacchi.';

  @override
  String get positionInvalid => 'Da questa posizione non si può iniziare una partita.';

  @override
  String get usePosition => 'Usa questa posizione';

  @override
  String get cancel => 'Annulla';

  @override
  String get startGame => 'Inizia la partita';

  @override
  String get carryOn => 'Continua';

  @override
  String moveNumber(int move) {
    return 'Mossa $move';
  }

  @override
  String get twoPlayers => 'Due giocatori';

  @override
  String get twoPlayersExplained => 'Giocate a turno su questo dispositivo.';

  @override
  String get yourGames => 'Le tue partite';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partite finite.',
      one: '1 partita finita.',
      zero: 'Ancora nessuna partita finita.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'I tuoi errori';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posizioni dalle tue partite da risolvere.',
      one: '1 posizione dalle tue partite da risolvere.',
      zero: 'Niente da risolvere per ora.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'Il tuo punteggio: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Si assesta dopo altre $count partite serie.',
      one: 'Si assesta dopo un’altra partita seria.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'Il livello $number sta pensando';
  }

  @override
  String coachLooking(String move) {
    return 'L’allenatore sta guardando $move';
  }

  @override
  String get inCheck => 'Sei sotto scacco.';

  @override
  String get makeFirstMove => 'Fai la prima mossa.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'il Bianco', 'other': 'il Nero'});
    return 'Muove $_temp0';
  }

  @override
  String get earlierPosition => 'Una posizione precedente';

  @override
  String get earlierPositionExplained =>
      'Vai avanti fino all’ultima mossa per continuare a giocare.';

  @override
  String somethingBetter(String move) {
    return 'C’è di meglio di $move';
  }

  @override
  String get wouldBeDraw => 'Così la partita finisce patta.';

  @override
  String get lookAgainExplained => 'Ritira la mossa e cercane una più forte, oppure vai avanti.';

  @override
  String strongAnswer(String reply) {
    return 'La risposta forte è $reply.';
  }

  @override
  String get takeItBack => 'Ritira la mossa';

  @override
  String get playAnyway => 'Giocala lo stesso';

  @override
  String ownLinePlays(String move) {
    return 'La tua variante qui gioca $move';
  }

  @override
  String coursePlays(String course, String move) {
    return '$course: qui si gioca $move';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': '$move del Bianco',
      'other': '$move del Nero',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'Nuova partita';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move forza il matto in $count.',
      one: '$move è scacco matto.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    return '$move prende gratis $_temp0 in $square.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    return '$move guadagna $_temp0 in $square.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'un pedone',
      'knight': 'un cavallo',
      'bishop': 'un alfiere',
      'rook': 'una torre',
      'queen': 'una donna',
      'other': 'un re',
    });
    String _temp1 = intl.Intl.selectLogic(lost, {
      'pawn': 'del pedone perso',
      'knight': 'del cavallo perso',
      'bishop': 'dell’alfiere perso',
      'rook': 'della torre persa',
      'queen': 'della donna persa',
      'other': 'del re perso',
    });
    return '$move riprende $_temp0 in cambio $_temp1.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'un pedone',
      'knight': 'un cavallo',
      'bishop': 'un alfiere',
      'rook': 'una torre',
      'queen': 'una donna',
      'other': 'un re',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'un pedone',
      'knight': 'un cavallo',
      'bishop': 'un alfiere',
      'rook': 'una torre',
      'queen': 'una donna',
      'other': 'un re',
    });
    return '$move guadagna $_temp0 per $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    return '$move attacca insieme $_temp0 e $_temp1, e guadagna $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'due cavalli insieme e ne guadagna uno',
      'bishop': 'due alfieri insieme e ne guadagna uno',
      'rook': 'due torri insieme e ne guadagna una',
      'other': 'due donne insieme e ne guadagna una',
    });
    return '$move attacca $_temp0.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'al pedone',
      'knight': 'al cavallo',
      'bishop': 'all’alfiere',
      'rook': 'alla torre',
      'queen': 'alla donna',
      'other': 'al re',
    });
    String _temp2 = intl.Intl.selectLogic(pinned, {
      'pawn': 'lo',
      'knight': 'lo',
      'bishop': 'lo',
      'rook': 'la',
      'queen': 'la',
      'other': 'lo',
    });
    return '$move inchioda $_temp0 $_temp1 e $_temp2 guadagna.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'il pedone dietro è perso',
      'knight': 'il cavallo dietro è perso',
      'bishop': 'l’alfiere dietro è perso',
      'rook': 'la torre dietro è persa',
      'queen': 'la donna dietro è persa',
      'other': 'il re dietro è perso',
    });
    return '$move attacca $_temp0. Quando si sposta, $_temp1.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'Guarda l’ala di donna.',
      'kingside': 'Guarda l’ala di re.',
      'other': 'Guarda il centro.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'Muovi il pezzo segnato.';

  @override
  String get hintMove => 'Gioca la mossa segnata.';

  @override
  String get hint => 'Indizio';

  @override
  String get takeBack => 'Ritira';

  @override
  String get gameMenu => 'Altro';

  @override
  String get resign => 'Abbandona';

  @override
  String get resignQuestion => 'Vuoi abbandonare questa partita?';

  @override
  String get offerDraw => 'Offri patta';

  @override
  String get agreeDraw => 'Concorda la patta';

  @override
  String drawDeclined(int number) {
    return 'Il livello $number non vuole la patta e continua a giocare.';
  }

  @override
  String get turnBoard => 'Gira la scacchiera';

  @override
  String get turnEveryMove => 'Gira la scacchiera dopo ogni mossa';

  @override
  String get engineFailed => 'Il computer non ha risposto';

  @override
  String get engineFailedExplained =>
      'La partita è salvata. Riprova, oppure chiudila e continua più tardi.';

  @override
  String get askAgain => 'Riprova';

  @override
  String get youWon => 'Hai vinto';

  @override
  String get youLost => 'Hai perso';

  @override
  String get draw => 'Patta';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'il Bianco', 'other': 'il Nero'});
    return 'Ha vinto $_temp0';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'Scacco matto.',
      'stalemate': 'Stallo: non ci sono mosse legali e il re non è sotto scacco.',
      'insufficientMaterial': 'Nessuno ha più abbastanza pezzi per dare matto.',
      'repetition': 'La stessa posizione si è ripetuta tre volte.',
      'fiftyMoves': 'Sono passate cinquanta mosse senza catture né mosse di pedone.',
      'timeout': 'Tempo scaduto.',
      'resignation': 'L’avversario ha abbandonato.',
      'other': 'Patta d’accordo.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'Hai abbandonato.';

  @override
  String get timeoutDraw => 'Tempo scaduto, ma l’avversario non avrebbe mai potuto dare matto.';

  @override
  String ratingChanged(int before, int after) {
    return 'Il tuo punteggio è passato da $before a $after.';
  }

  @override
  String get reviewGame => 'Rivedi la partita';

  @override
  String get playAgain => 'Gioca ancora';

  @override
  String get gameReview => 'Revisione';

  @override
  String get reviewing => 'Sto guardando la partita';

  @override
  String get reviewWaitsForPhone =>
      'Il dispositivo è troppo caldo. La revisione riprende da sola quando si raffredda.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'Il dispositivo scotta: la revisione va con calma.',
      'warm': 'Il dispositivo è caldo: la revisione va con calma.',
      'saving': 'Il dispositivo risparmia energia: la revisione va con calma.',
      'busy': 'Il dispositivo è occupato: la revisione va con calma.',
      'other': 'La batteria è scarica: la revisione va con calma.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return 'Posizioni: $done su $total';
  }

  @override
  String get reviewStopped => 'La revisione si è fermata';

  @override
  String get reviewStoppedExplained => 'Ciò che è stato trovato finora è salvato.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Bianco', 'other': 'Nero'});
    return '$_temp0: precisione $percent%';
  }

  @override
  String get chancesGraph => 'Probabilità di vittoria del Bianco durante la partita';

  @override
  String get keyMoments => 'Momenti chiave';

  @override
  String get noKeyMoments => 'Nessun errore grosso da parte tua in questa partita.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'Mossa d’apertura nota',
      'best': 'La mossa migliore',
      'good': 'Una buona mossa',
      'inaccuracy': 'Un’imprecisione',
      'mistake': 'Un errore',
      'other': 'Un grave errore',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'Era meglio $move.';
  }

  @override
  String get startOfGame => 'L’inizio della partita';

  @override
  String leftOwnLine(String move, String expected) {
    return 'Con $move hai lasciato la tua variante, che gioca $expected.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return 'Con $move hai lasciato il corso «$course». La variante gioca $expected.';
  }

  @override
  String get practiseLine => 'Allena questa variante';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errori di questa partita ora sono esercizi.',
      one: '1 errore di questa partita ora è un esercizio.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'Risolvili';

  @override
  String findBetter(String move) {
    return 'Qui hai giocato $move. Trova di meglio.';
  }

  @override
  String get showAnswer => 'Mostra la risposta';

  @override
  String goodToo(String move, String best) {
    return 'Anche $move va bene. La migliore era $best.';
  }

  @override
  String notBetter(String move) {
    return '$move non è la risposta';
  }

  @override
  String get mistakesDone => 'Niente più da risolvere';

  @override
  String get mistakesDoneExplained =>
      'Le posizioni risolte tornano prima che tu le dimentichi. Le nuove arrivano dalla revisione delle partite.';

  @override
  String get searchGames => 'Cerca nelle tue partite';

  @override
  String get searchGamesHint => 'Apertura, livello o risultato';

  @override
  String get noGameFound => 'Nessuna partita trovata.';

  @override
  String get noGamesYet => 'Qui compaiono le partite finite, pronte da rivedere.';

  @override
  String wonAgainst(int number) {
    return 'Vittoria contro il livello $number';
  }

  @override
  String lostAgainst(int number) {
    return 'Sconfitta contro il livello $number';
  }

  @override
  String drewAgainst(int number) {
    return 'Patta contro il livello $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Due giocatori, ha vinto il Bianco',
      'black': 'Due giocatori, ha vinto il Nero',
      'other': 'Due giocatori, patta',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mosse',
      one: '1 mossa',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'Giocala contro il computer';

  @override
  String get playFromHere => 'Gioca da qui';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Bianco', 'other': 'Nero'});
    return 'Al $_temp0 restano $time';
  }

  @override
  String get tabLearn => 'Impara';

  @override
  String get learnUnreadable => 'Impossibile leggere le lezioni. Reinstalla l’app per ripararle.';

  @override
  String get goOnWith => 'Continua con';

  @override
  String get startHere => 'Inizia da qui';

  @override
  String get allLessonsDone => 'Hai finito tutte le lezioni.';

  @override
  String get allLessonsDoneExplained => 'Ripeti quelle che vuoi, o continua con i problemi.';

  @override
  String get startLesson => 'Inizia la lezione';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lezioni',
      one: '1 lezione',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return 'Lezioni fatte: $done su $total';
  }

  @override
  String get lessonNotStarted => 'Ancora da fare';

  @override
  String get lessonDoneClean => 'Fatta senza errori';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fatta con $count errori',
      one: 'Fatta con 1 errore',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'Lezione finita';

  @override
  String get lessonFinishedClean => 'Neanche un errore.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errori lungo la strada. È così che si impara.',
      one: 'Un errore lungo la strada. È così che si impara.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'Prossima lezione: $title';
  }

  @override
  String get nextLesson => 'Prossima lezione';

  @override
  String stepOf(int step, int steps) {
    return 'Passo $step di $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return 'Case trovate: $found di $wanted';
  }

  @override
  String get notThatSquare => 'Non è questa casa';

  @override
  String get lookAgainAtBoard => 'Guarda di nuovo la scacchiera.';

  @override
  String get showOneSquare => 'Mostrane una';

  @override
  String notWhatIsAsked(String move) {
    return '$move è legale, ma non è ciò che chiede la lezione.';
  }

  @override
  String notTheBestMove(String move) {
    return '$move non è quella giusta. Cerca qualcosa di più forte.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return 'Anche $move va bene. La lezione pensava a $expected.';
  }

  @override
  String get notThatAnswer => 'Non è questa';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restano $count stelle',
      one: 'Resta 1 stella',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves mosse, il minimo possibile.',
      one: 'Una mossa, il minimo possibile.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'Hai usato $moves mosse. Si può fare in $fewest.';
  }

  @override
  String get tryForFewer => 'Prova con meno';

  @override
  String get winThis => 'Vinci. Il computer si difende meglio che può.';

  @override
  String get holdThis => 'Tieni la patta. Il computer cerca di vincere.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mosse finora',
      one: '1 mossa finora',
      zero: 'Tocca a te',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'Il computer sta pensando';

  @override
  String winSlips(String move) {
    return 'Con $move la vittoria sfugge';
  }

  @override
  String drawSlips(String move) {
    return '$move perde';
  }

  @override
  String slipAnswer(String reply) {
    return 'La risposta è $reply. La tua mossa è ritirata: provane un’altra.';
  }

  @override
  String get slipStalemate => 'È stallo, solo patta. La tua mossa è ritirata: provane un’altra.';

  @override
  String get slipDraw =>
      'Dopo questa nessuno può più vincere. La tua mossa è ritirata: provane un’altra.';

  @override
  String get engineSilent => 'Il computer non risponde';

  @override
  String get engineSilentExplained =>
      'Puoi continuare la lezione e giocare questo finale più tardi.';

  @override
  String puzzleOf(int number, int total) {
    return 'Problema $number di $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'il Bianco', 'other': 'il Nero'});
    return 'Muove $_temp0. Trova la mossa migliore.';
  }

  @override
  String get puzzleKeepGoing => 'Giusto. E adesso?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean su $total al primo tentativo',
      one: '1 su $total al primo tentativo',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'Impossibile leggere i problemi';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Cavallo',
      'bishop': 'Alfiere',
      'rook': 'Torre',
      'other': 'Donna',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'Problemi';

  @override
  String get puzzlesExplained =>
      'Posizioni da partite vere in cui qualcuno può guadagnare qualcosa o salvare la partita.';

  @override
  String yourPuzzleRating(int rating) {
    return 'Il tuo punteggio problemi: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'Il tuo punteggio problemi: $rating. Si sta ancora assestando.';
  }

  @override
  String get puzzlesMixed => 'Problemi misti';

  @override
  String get puzzlesMixedExplained => 'Di ogni tipo, difficili quanto sei forte';

  @override
  String get puzzlesAgain => 'Quelli sbagliati';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemi da rifare',
      one: '1 problema da rifare',
      zero: 'Niente da rifare ora',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'Corsa di tre minuti';

  @override
  String get puzzleStormExplained => 'Quanti più puoi. Diventano più difficili.';

  @override
  String get puzzleStreak => 'Fino al primo errore';

  @override
  String get puzzleStreakExplained => 'Senza orologio, ma un errore la chiude.';

  @override
  String get puzzlesByTheme => 'Per tema';

  @override
  String get puzzlesByThemeExplained => 'Forchette, inchiodature, matti e finali';

  @override
  String get puzzlesByOpening => 'Per apertura';

  @override
  String get puzzlesByOpeningExplained => 'Da partite iniziate così';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemi',
      one: '1 problema',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'Niente da ripetere per ora';

  @override
  String get noPuzzlesDueExplained =>
      'Un problema sbagliato torna il giorno dopo, poi a distanza sempre maggiore.';

  @override
  String get nextPuzzle => 'Prossimo problema';

  @override
  String get newRun => 'Nuova corsa';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return 'Risolti: $solved su $total';
  }

  @override
  String timeLeft(String time) {
    return 'Restano $time';
  }

  @override
  String get puzzleSolvedLate => 'Risolto, ma non al primo tentativo';

  @override
  String puzzleRated(int rating) {
    return 'Questo problema vale $rating punti.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'Il tuo punteggio problemi ora è $rating, $change in più.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'Il tuo punteggio problemi ora è $rating, $change in meno.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'Il tuo punteggio problemi resta $rating.';
  }

  @override
  String get puzzleComesBack => 'Il problema torna domani.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hai sbagliato $count problemi: tornano domani.',
      one: 'Quello che hai sbagliato torna domani.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'Questo l’hai già sbagliato.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risolti',
      one: '1 risolto',
      zero: 'Ogni problema risolto conta.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count di fila',
      one: '1 di fila',
      zero: 'Un errore chiude la corsa.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemi risolti',
      one: '1 problema risolto',
      zero: 'Nessuno risolto stavolta',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'È la tua corsa migliore finora.';

  @override
  String runBest(int best) {
    return 'Il tuo record è $best.';
  }

  @override
  String get puzzlesDone => 'Era l’ultimo';

  @override
  String get endings => 'Finali';

  @override
  String get endingsExplained =>
      'Giocali fino in fondo contro il computer, che si difende meglio che può.';

  @override
  String endingsDone(int done, int total) {
    return 'Fatti: $done su $total';
  }

  @override
  String get endingWin => 'Vinci';

  @override
  String get endingDraw => 'Tieni la patta';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Vinto in $moves mosse',
      one: 'Vinto in 1 mossa',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'Patta tenuta';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'Tattica',
      'mates': 'Scacchi matti',
      'attack': 'Attacchi',
      'pawns': 'Pedoni',
      'other': 'Finali',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'Prendi ciò che è gratis',
      'fork': 'Forchetta',
      'pin': 'Inchiodatura',
      'skewer': 'Infilata',
      'discoveredAttack': 'Attacco di scoperta',
      'discoveredCheck': 'Scacco di scoperta',
      'doubleCheck': 'Scacco doppio',
      'capturingDefender': 'Cattura il difensore',
      'deflection': 'Devia un difensore',
      'attraction': 'Attira un pezzo in una casa cattiva',
      'interference': 'Taglia una linea di difesa',
      'clearance': 'Libera la strada',
      'xRayAttack': 'Attacco attraverso un pezzo',
      'intermezzo': 'Mossa intermedia',
      'trappedPiece': 'Intrappola un pezzo',
      'sacrifice': 'Sacrificio',
      'quietMove': 'Mossa tranquilla',
      'defensiveMove': 'Trova la difesa',
      'mateIn1': 'Matto in una',
      'mateIn2': 'Matto in due',
      'mateIn3': 'Matto in tre',
      'mateIn4': 'Matto in quattro',
      'backRankMate': 'Matto del corridoio',
      'smotheredMate': 'Matto affogato',
      'operaMate': 'Matto dell’Opera',
      'anastasiaMate': 'Matto di Anastasia',
      'arabianMate': 'Matto arabo',
      'bodenMate': 'Matto di Boden',
      'hookMate': 'Matto a uncino',
      'epauletteMate': 'Matto delle spalline',
      'dovetailMate': 'Matto di Cozio',
      'swallowstailMate': 'Matto a coda di rondine',
      'pillsburysMate': 'Matto di Pillsbury',
      'morphysMate': 'Matto di Morphy',
      'doubleBishopMate': 'Matto con due alfieri',
      'blindSwineMate': 'Due torri in settima',
      'kingsideAttack': 'Attacco sull’ala di re',
      'queensideAttack': 'Attacco sull’ala di donna',
      'exposedKing': 'Il re allo scoperto',
      'attackingF2F7': 'Attacco in f2 o f7',
      'advancedPawn': 'Pedone molto avanzato',
      'promotion': 'Promozione',
      'underPromotion': 'Promuovi a un altro pezzo',
      'enPassant': 'En passant',
      'pawnEndgame': 'Finali di pedoni',
      'rookEndgame': 'Finali di torri',
      'queenEndgame': 'Finali di donne',
      'queenRookEndgame': 'Finali di donna e torre',
      'bishopEndgame': 'Finali di alfieri',
      'knightEndgame': 'Finali di cavalli',
      'other': 'Nessuna mossa buona rimasta',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'La risposta era $move. Il problema torna domani.';
  }

  @override
  String get puzzleStormMiss => 'Costa dieci secondi.';

  @override
  String puzzleThemesWere(String themes) {
    return 'Temi: $themes.';
  }

  @override
  String get skip => 'Salta';

  @override
  String get welcomeExplained =>
      'Aperture, lezioni, problemi e partite contro il computer. È tutto sul tuo dispositivo e funziona senza connessione.';

  @override
  String get cannotRead => 'Impossibile leggere qualcosa';

  @override
  String get cannotReadExplained =>
      'I tuoi progressi o le lezioni non si sono aperti. Non è stato cancellato nulla. Riprova e, se non basta, chiudi l’app e riaprila.';

  @override
  String playItAgain(String move) {
    return 'La tua $move non è stata controllata e non conta. Rigiocala o prova un’altra mossa.';
  }

  @override
  String get howMuchChess => 'Quanto conosci gli scacchi?';

  @override
  String get experienceNone => 'Parto da zero';

  @override
  String get experienceNoneAbout => 'Inizia da come muovono i pezzi.';

  @override
  String get experienceRules => 'Conosco le regole';

  @override
  String get experienceRulesAbout => 'Gioco ogni tanto.';

  @override
  String get experienceClub => 'Gioco spesso';

  @override
  String get experienceClubAbout => 'Conosco qualche apertura e le tattiche comuni.';

  @override
  String get experienceAdvanced => 'Gioco nei tornei';

  @override
  String get experienceAdvancedAbout => 'Voglio approfondire.';

  @override
  String get whatDoYouWant => 'A cosa tieni di più?';

  @override
  String get goalAll => 'Un po’ di tutto';

  @override
  String get goalAllAbout => 'Aperture, lezioni e problemi a turno.';

  @override
  String get goalOpenings => 'Imparare le aperture';

  @override
  String get goalOpeningsAbout => 'Una nuova variante quasi ogni giorno.';

  @override
  String get goalSkills => 'Giocare meglio';

  @override
  String get goalSkillsAbout => 'Tattica, piani e finali prima delle aperture.';

  @override
  String get howLongEachDay => 'Quanto vuoi allenarti ogni giorno?';

  @override
  String get howLongEachDayAbout =>
      'Poco ogni giorno vale più di tanto una volta a settimana. Puoi cambiare quando vuoi.';

  @override
  String minutesADay(int minutes) {
    return '$minutes minuti';
  }

  @override
  String get threeOpenings => 'Tre aperture per ogni partita';

  @override
  String get threeOpeningsAbout =>
      'Sono adatte per cominciare. Cambiale quando vuoi, ora o più tardi.';

  @override
  String get asWhite => 'Col Bianco';

  @override
  String get againstE4 => 'Col Nero contro 1. e4';

  @override
  String get againstD4 => 'Col Nero contro 1. d4';

  @override
  String get learnThese => 'Impara queste';

  @override
  String get findYourLevel => 'Trova il tuo livello';

  @override
  String get findYourLevelAbout =>
      'Dodici problemi che diventano più difficili o più facili a ogni risposta. Decidono da quali lezioni, problemi e avversari parti. Ci vogliono circa cinque minuti.';

  @override
  String get findYourLevelShort => 'Dodici problemi, circa cinque minuti';

  @override
  String solveTwelve(int count) {
    return 'Risolvi $count problemi';
  }

  @override
  String get withoutTheTest => 'Inizia senza il test';

  @override
  String get iDoNotKnow => 'Non lo so';

  @override
  String get testGoesOn => 'Passiamo al prossimo.';

  @override
  String levelFound(int rating) {
    return 'Il tuo punteggio problemi è circa $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'Lezioni e problemi partono da lì. Contro il computer dovrebbe fare per te il livello $level.';
  }

  @override
  String get startWithOneLesson => 'Inizia con una lezione';

  @override
  String get firstLessonExplained => 'Bastano pochi minuti, e muovi i pezzi tu.';

  @override
  String get stepLesson => 'Fai una lezione';

  @override
  String get stepLessonDone => 'Lezione finita';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Risolvi $count problemi',
      one: 'Risolvi 1 problema',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'Problemi risolti';

  @override
  String get tabAnalyse => 'Analisi';

  @override
  String get newAnalysis => 'Parti dalla prima mossa';

  @override
  String get setUpPosition => 'Componi una posizione';

  @override
  String get setUpPositionAbout => 'Metti i pezzi dove vuoi';

  @override
  String get pasteGame => 'Incolla una partita o posizione';

  @override
  String get pasteGameAbout => 'PGN e FEN, da qualsiasi app di scacchi';

  @override
  String get yourAnalyses => 'Le tue analisi';

  @override
  String get noAnalyses =>
      'Esplora qualsiasi posizione con il motore e le statistiche. Ciò che provi resta qui.';

  @override
  String get anAnalysis => 'Analisi';

  @override
  String get panelMoves => 'Mosse';

  @override
  String get panelEngine => 'Motore';

  @override
  String get panelOpenings => 'Aperture';

  @override
  String get noMovesYet =>
      'Gioca le mosse sulla scacchiera. Se torni indietro e ne giochi un’altra, nasce una diramazione.';

  @override
  String editMove(String move) {
    return 'Commenta $move';
  }

  @override
  String get comment => 'Commento';

  @override
  String get moveSign => 'Simbolo';

  @override
  String get noSign => 'Nessuno';

  @override
  String get save => 'Salva';

  @override
  String get makeMainLine => 'Rendila la variante principale';

  @override
  String get deleteFromHere => 'Elimina da qui in poi';

  @override
  String get moreActions => 'Altro';

  @override
  String get renameAnalysis => 'Rinomina';

  @override
  String get nameOfAnalysis => 'Nome';

  @override
  String get copyPosition => 'Copia la posizione';

  @override
  String get copyMoves => 'Copia le mosse';

  @override
  String get copied => 'Copiato';

  @override
  String get deleteAnalysis => 'Elimina questa analisi';

  @override
  String get deleteAnalysisQuestion => 'Eliminare questa analisi con tutte le sue mosse?';

  @override
  String get analysisUnreadable => 'Questa analisi non si può più leggere. Eliminarla?';

  @override
  String get delete => 'Elimina';

  @override
  String engineThinks(int depth) {
    return 'Sto pensando, profondità $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'Profondità $depth';
  }

  @override
  String get engineStarts => 'Avvio';

  @override
  String get engineOff => 'Spento';

  @override
  String get engineStuck => 'Non risponde.';

  @override
  String get goDeeper => 'Guarda più a fondo';

  @override
  String get linesShown => 'Varianti';

  @override
  String get showThreat => 'Mostra cosa minaccia l’avversario';

  @override
  String get evalEqual => 'Circa pari';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'sta leggermente meglio',
      'clearly': 'sta nettamente meglio',
      'other': 'sta vincendo',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    return '$_temp0 dà matto in $count';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    return '$_temp0 vince';
  }

  @override
  String get evalDraw => 'Patta';

  @override
  String get evalExact => 'Con così pochi pezzi il risultato è certo.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'il Bianco', 'other': 'il Nero'});
    return 'Scacco matto. Ha vinto $_temp0.';
  }

  @override
  String get gameOverDraw => 'La partita è finita: patta.';

  @override
  String get allPlayers => 'Tutti i giocatori';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'Giocatori sotto 1200',
      'from1200': 'Giocatori da 1200 a 1599',
      'from1600': 'Giocatori da 1600 a 1999',
      'other': 'Giocatori da 2000',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'Partite di chi';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString partite',
      one: '1 partita',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'Vince il Bianco $white%, patta $draws%, vince il Nero $black%';
  }

  @override
  String get gamesRunOut =>
      'Troppo poche partite arrivano a questa posizione. Il motore suggerisce:';

  @override
  String get inYourOwnLines => 'Nelle tue varianti';

  @override
  String inYourOpening(String course) {
    return 'Nel tuo corso: $course';
  }

  @override
  String get noGamesForSetup =>
      'Non ci sono statistiche per le posizioni composte da te. Il motore suggerisce:';

  @override
  String get analyseThis => 'Analizza';

  @override
  String get whoMoves => 'Chi muove';

  @override
  String get mayCastle => 'Può ancora arroccare';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Bianco', 'other': 'Nero'});
    return '$_temp0, ala di re';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Bianco', 'other': 'Nero'});
    return '$_temp0, ala di donna';
  }

  @override
  String get firstPosition => 'Posizione iniziale';

  @override
  String get clearBoard => 'Scacchiera vuota';

  @override
  String get eraser => 'Togli pezzi';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'Pedone bianco',
      'knight': 'Cavallo bianco',
      'bishop': 'Alfiere bianco',
      'rook': 'Torre bianca',
      'queen': 'Donna bianca',
      'other': 'Re bianco',
    });
    String _temp1 = intl.Intl.selectLogic(role, {
      'pawn': 'Pedone nero',
      'knight': 'Cavallo nero',
      'bishop': 'Alfiere nero',
      'rook': 'Torre nera',
      'queen': 'Donna nera',
      'other': 'Re nero',
    });
    String _temp2 = intl.Intl.selectLogic(side, {'white': '$_temp0', 'other': '$_temp1'});
    return '$_temp2';
  }

  @override
  String get analysePosition => 'Analizza questa posizione';

  @override
  String get setupNeedsKings => 'Ogni parte deve avere un re.';

  @override
  String get setupPawns => 'I pedoni non possono stare sulla prima o sull’ultima traversa.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'il Bianco', 'other': 'il Nero'});
    return '$_temp0 è sotto scacco, quindi deve muovere $_temp1.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    return '$_temp0 ha più di otto pedoni.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    return '$_temp0 ha troppi pezzi. Ogni donna, torre, alfiere o cavallo in più era un pedone: togli un pedone per ciascuno.';
  }

  @override
  String get setupOver => 'In questa posizione la partita è già finita.';

  @override
  String get setupImpossible => 'Questa posizione non può capitare in una partita.';

  @override
  String get pasteFromClipboard => 'Incolla';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'Apri';

  @override
  String get readingText => 'Lettura';

  @override
  String get cannotReadGame => 'In questo testo non c’è una partita o una posizione leggibile.';

  @override
  String get partlyRead => 'Alcune mosse non tornavano e sono state saltate.';

  @override
  String severalGames(int count) {
    return '$count partite. Scegline una.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '$white contro $black';
  }

  @override
  String gameNumber(int number) {
    return 'Partita $number';
  }

  @override
  String get underOnePercent => 'meno dell’1%';

  @override
  String get newAnalysisAbout => 'Una scacchiera vuota per qualsiasi apertura';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'Il dispositivo scotta: il motore va con calma.',
      'warm': 'Il dispositivo è caldo: il motore va con calma.',
      'saving': 'Il dispositivo risparmia energia: il motore va con calma.',
      'busy': 'Il dispositivo è occupato: il motore va con calma.',
      'other': 'La batteria è scarica: il motore va con calma.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Le tue varianti col Bianco',
      'other': 'Le tue varianti col Nero',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout => 'Varianti aggiunte da te. Tornano in ripasso come tutte le altre.';

  @override
  String get learnMoves => 'Impara queste mosse';

  @override
  String get whichLines => 'Quali mosse';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutte le $count varianti',
      one: 'Tutta la variante',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts => 'Se in una posizione hai due mosse, si impara solo la prima.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Bianco', 'other': 'Nero'});
    return 'Non contiene mosse del $_temp0.';
  }

  @override
  String get nameOfLine => 'Nome della variante';

  @override
  String get addToMyLines => 'Aggiungi alle mie varianti';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count varianti aggiunte. Le trovi in Aperture.',
      one: '1 variante aggiunta. La trovi in Aperture.',
      zero: 'Hai già queste varianti.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea =>
      'Questa variante l’hai aggiunta tu. Prima guarda le mosse, poi giocale a memoria.';

  @override
  String get ownMove => 'Questa mossa l’hai scelta tu.';

  @override
  String get endOfLine => 'La variante è tutta qui';

  @override
  String get deleteLine => 'Elimina questa variante';

  @override
  String get deleteLineQuestion =>
      'Eliminare questa variante? Le mosse comuni ad altre varianti restano in ripasso.';

  @override
  String get upToHere => 'Fino alla mossa sulla scacchiera';

  @override
  String get yourLine => 'La tua variante';

  @override
  String branchesAfter(String move) {
    return 'Si stacca dopo $move';
  }

  @override
  String lineOptions(String title) {
    return '$title, opzioni';
  }

  @override
  String get learnThisLine => 'Impara questa variante';

  @override
  String coverageNow(int percent) {
    return 'Quanto copri di ciò che si gioca nelle prime cinque mosse: $percent%.';
  }

  @override
  String coverageLater(int percent) {
    return 'Conoscendo tutte le varianti delle tue aperture, arriveresti a: $percent%.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Le tue risposte col Bianco',
      'other': 'Le tue risposte col Nero',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'Calcolato sulle partite di $players.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'giocatori sotto 1200',
      'from1200': 'giocatori da 1200 a 1599',
      'from1600': 'giocatori da 1600 a 1999',
      'from2000': 'giocatori da 2000',
      'other': 'giocatori di ogni forza',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'Dove non hai ancora risposta';

  @override
  String get gapsNone => 'Hai una risposta a quasi tutto ciò che si gioca qui.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent partite su 100',
      one: '1 partita su 100',
      zero: 'Meno di 1 partita su 100',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count aperture',
      one: '1. e4 e5: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e altre risposte: $count aperture',
      one: '1. e4 e altre risposte: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count aperture',
      one: '1. d4: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Altre prime mosse: $count aperture',
      one: 'Altre prime mosse: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contro 1. e4: $count aperture',
      one: 'Contro 1. e4: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contro 1. e4, la Siciliana: $count aperture',
      one: 'Contro 1. e4, la Siciliana: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contro 1. d4: $count aperture',
      one: 'Contro 1. d4: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contro altre prime mosse: $count aperture',
      one: 'Contro altre prime mosse: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'Problemi da questa apertura';

  @override
  String get moveHere => 'Il pezzo scelto può andare qui';

  @override
  String squareEmpty(String square) {
    return '$square, vuota';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece da $from a $to';
  }

  @override
  String get typeMove => 'Scrivi una mossa';

  @override
  String get typeSquare => 'Scrivi una casa';

  @override
  String get typeMoveHow => 'Scrivila come preferisci: Nf3, e2e4, cavallo f3, O-O.';

  @override
  String get typeSquareHow => 'Una lettera da a fino a h e un numero da 1 a 8, per esempio e4.';

  @override
  String get typedNoMove => 'Non è una mossa possibile qui, oppure può farla più di un pezzo.';

  @override
  String get typedNoSquare => 'Non è una casa.';

  @override
  String get playIt => 'Giocala';

  @override
  String get tapIt => 'Scegli';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'pedone',
      'knight': 'cavallo',
      'bishop': 'alfiere',
      'rook': 'torre',
      'queen': 'donna',
      'other': 're',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, segnata';
  }

  @override
  String squareStar(String square) {
    return '$square, con una stella';
  }

  @override
  String get settingsLearning => 'Studio';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, $minutes al giorno';
  }

  @override
  String get settingsOpenings => 'Aperture che studi';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aperture',
      one: '1 apertura',
      zero: 'Nessuna scelta',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'Scacchiera e aspetto';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get languageOfPhone => 'Lingua del telefono';

  @override
  String get languageMoves =>
      'Le mosse si scrivono uguali in tutte le lingue: K è il re, Q la donna, R la torre, B l’alfiere e N il cavallo.';

  @override
  String get settingsSound => 'Suoni e comandi';

  @override
  String get settingsAbout => 'Informazioni su Tabiya';

  @override
  String get boardColour => 'Scacchiera';

  @override
  String get boardSlate => 'Ardesia';

  @override
  String get boardGreen => 'Verde';

  @override
  String get boardWood => 'Legno';

  @override
  String get boardGrey => 'Grigio';

  @override
  String get pieceSet => 'Pezzi';

  @override
  String get piecesCburnett => 'Classici';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'Tondi';

  @override
  String get piecesFantasy => 'Fantasy';

  @override
  String get moveSpeed => 'Velocità dei pezzi';

  @override
  String get speedStill => 'Subito';

  @override
  String get speedFast => 'Veloce';

  @override
  String get speedNormal => 'Normale';

  @override
  String get speedSlow => 'Lenta';

  @override
  String get showCoordinates => 'Lettere e numeri sulla scacchiera';

  @override
  String get appTheme => 'Chiaro o scuro';

  @override
  String get themeSystem => 'Come il dispositivo';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get playSounds => 'Suoni';

  @override
  String get playSoundsAbout => 'Mosse, catture e scacchi. Muti se il dispositivo è muto.';

  @override
  String get vibrateSetting => 'Vibrazione';

  @override
  String get vibrateAbout => 'Un tocco leggero per una mossa, uno più forte per un errore.';

  @override
  String get typeMovesSetting => 'Scrivi le mosse';

  @override
  String get typeMovesAbout =>
      'Mostra il tasto tastiera su ogni scacchiera. Con un lettore di schermo c’è sempre.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {
      'true': 'Suoni attivi',
      'other': 'Suoni spenti',
    });
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'vibrazione attiva',
      'other': 'vibrazione spenta',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya insegna gli scacchi senza connessione, account o pubblicità. Non invia a nessuno ciò che fai.';

  @override
  String get aboutFree =>
      'È software libero con licenza GNU General Public License, versione 3. Puoi usarlo, studiarlo, modificarlo e ridistribuirlo.';

  @override
  String versionNumber(String version) {
    return 'Versione $version';
  }

  @override
  String get yourProgress => 'I tuoi progressi';

  @override
  String get progressOpenings => 'Aperture nella tua memoria';

  @override
  String get progressOpeningsAbout => 'Quanto conosci le mosse di ogni apertura.';

  @override
  String get memoryUnseen => 'Da imparare';

  @override
  String get memoryLearning => 'Nuove';

  @override
  String get memoryFamiliar => 'Familiari';

  @override
  String get memorySolid => 'Sicure';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening: mosse sicure $solid, familiari $familiar, nuove $learning, da imparare $unseen';
  }

  @override
  String movesKnown(int known, int all) {
    return 'Mosse: $known su $all';
  }

  @override
  String get progressReviews => 'Ripassi in arrivo';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mosse in scadenza nei prossimi sette giorni.',
      one: '1 mossa in scadenza nei prossimi sette giorni.',
      zero: 'Niente in scadenza nei prossimi sette giorni.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mosse',
      one: '1 mossa',
      zero: 'nessuna mossa',
    );
    return '$day: $_temp0';
  }

  @override
  String get progressGames => 'Contro il computer';

  @override
  String get progressPuzzles => 'Problemi';

  @override
  String ratingFrom(int before, String date) {
    return '$before il $date';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name: da $before il $date a $now';
  }

  @override
  String get progressWeak => 'Temi da migliorare';

  @override
  String get progressWeakAbout => 'Vanno peggio degli altri tuoi problemi.';

  @override
  String themeSolved(int solved, int tried) {
    return 'Risolti: $solved su $tried';
  }

  @override
  String get progressMilestones => 'Tappe del tuo percorso';

  @override
  String get milestoneFirstLine => 'Prima variante a memoria';

  @override
  String get milestoneFirstLesson => 'Prima lezione';

  @override
  String milestoneGroup(String group) {
    return 'Tutte le lezioni: $group';
  }

  @override
  String milestoneOpening(String opening) {
    return '$opening: tutto completo';
  }

  @override
  String milestoneLevel(int level) {
    return 'Livello $level battuto';
  }

  @override
  String milestonePuzzles(int count) {
    return '$count problemi risolti';
  }

  @override
  String milestoneDays(int count) {
    return '$count giorni di allenamento';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done di $total';
  }

  @override
  String milestonesAll(int count) {
    return 'Mostra tutte le $count';
  }

  @override
  String get nextStations => 'Prossime';

  @override
  String get reminders => 'Promemoria';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'Verso le $time', 'other': 'Spenti'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'Ricordami di ripassare';

  @override
  String get remindMeAbout =>
      'Nei giorni in cui ci sono mosse ad aspettarti. Se non ti alleni, smette dopo due settimane.';

  @override
  String get remindAt => 'Verso che ora';

  @override
  String get remindersRefused =>
      'Il dispositivo non permette a Tabiya di mostrare notifiche. Puoi consentirle nelle sue impostazioni.';

  @override
  String get openPhoneSettings => 'Apri le impostazioni del dispositivo';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mosse ti aspettano',
      one: '1 mossa ti aspetta',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Un ripasso dura circa $minutes minuti.',
      one: 'Un ripasso dura circa un minuto.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'Questo è l’ultimo promemoria finché non riapri Tabiya.';

  @override
  String get yourData => 'I tuoi dati';

  @override
  String get yourDataAbout =>
      'Ciò che impari resta su questo dispositivo e Tabiya non lo invia a nessuno. Salva una copia ogni tanto, e prima di cambiare dispositivo.';

  @override
  String get yourDataInBackup =>
      'Se il dispositivo fa il backup su iCloud o su un computer, anche quel backup li contiene.';

  @override
  String get yourDataNow => 'Salva una copia o ripristinane una';

  @override
  String get saveCopy => 'Salva una copia';

  @override
  String get saveCopyAbout =>
      'Un file con tutti i progressi, le partite e le impostazioni. Scegli tu dove metterlo.';

  @override
  String get restoreCopy => 'Ripristina una copia';

  @override
  String get restoreCopyAbout => 'Scegli un file salvato in precedenza.';

  @override
  String get copySaved => 'La copia è salvata.';

  @override
  String get copyRestored => 'La copia è ripristinata.';

  @override
  String get copyIsOther => 'Questo file non è una copia di Tabiya.';

  @override
  String get copyIsDamaged =>
      'Questa copia è danneggiata e non si può usare. Non è cambiato nulla.';

  @override
  String get copyIsNewer => 'Questa copia viene da un Tabiya più recente. Prima aggiorna l’app.';

  @override
  String get copyFailed =>
      'Non ha funzionato. Controlla che ci sia abbastanza spazio libero e riprova. Non è cambiato nulla.';

  @override
  String get restoreQuestion => 'Ripristinare questa copia?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines varianti',
      one: '1 variante',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons lezioni',
      one: '1 lezione',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles problemi risolti',
      one: '1 problema risolto',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games partite finite',
      one: '1 partita finita',
    );
    return 'Contiene $_temp0, $_temp1, $_temp2 e $_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'Ultimo allenamento: $date.';
  }

  @override
  String get restoreWarning =>
      'Sostituisce tutto ciò che c’è su questo dispositivo, impostazioni comprese.';

  @override
  String get replace => 'Ripristina';

  @override
  String sourceAt(String address) {
    return 'Il codice sorgente di questa versione è su $address';
  }

  @override
  String get otherReplies => 'Altre risposte';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count altre risposte da imparare',
      one: '1 altra risposta da imparare',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'Imparate tutte le altre risposte';

  @override
  String get otherRepliesAbout =>
      'Cos’altro può giocare l’avversario in questa variante, e come rispondere al meglio. Le risposte imparate tornano nei ripassi e nei quiz.';

  @override
  String get learnNextReply => 'Impara la prossima';

  @override
  String replyTitle(String move) {
    return 'E se arriva $move?';
  }

  @override
  String replyAfterMove(String move) {
    return 'Dopo $move';
  }

  @override
  String get replyAtStart => 'Alla prima mossa';

  @override
  String replyInThisLine(String move) {
    return 'Questa variante risponde a $move.';
  }

  @override
  String replyShare(int percent) {
    return 'Scelta: $percent%';
  }

  @override
  String get replyRare => 'Giocata di rado';

  @override
  String get replyBest => 'Prima scelta del motore';

  @override
  String get replyMistake => 'Errore';

  @override
  String get replyBlunder => 'Grave errore';

  @override
  String get replyFalls => 'Cade in trappola';

  @override
  String get replyTraps => 'Tende una trappola';

  @override
  String replyTaught(String line) {
    return 'Ha una sua variante: $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return 'Su 100 giocatori, scelgono questa mossa in $percent.';
  }

  @override
  String get replyIdeaRare => 'Pochi scelgono questa mossa.';

  @override
  String get replyIdeaBest => 'È la prima scelta del motore.';

  @override
  String get replyIdeaMistake => 'È un errore, e stai per vedere perché.';

  @override
  String get replyIdeaFalls => 'Prende qualcosa che è gratis solo in apparenza.';

  @override
  String get replyIdeaTraps => 'Qui la risposta più naturale è sbagliata: fai attenzione.';

  @override
  String get replyIdeaSound => 'È una mossa solida: tieni pronta una risposta.';

  @override
  String replyNot(String move, String text) {
    return '$move no. $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'Alla fine di questa variante: $evaluation.';
  }

  @override
  String get replyMates => 'Finisce con scacco matto.';

  @override
  String get factSame => 'La stessa mossa della variante che conosci.';

  @override
  String get factTakesBack => 'Riprende.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    return 'Prende $_temp0 in $square.';
  }

  @override
  String get factCheck => 'Dà scacco.';

  @override
  String get factCastles => 'Mette il re al sicuro e una torre in gioco.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'alla donna', 'other': 'al re'});
    return 'Inchioda $_temp0 in $square $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    return 'Attacca $_temp0 in $square.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    return 'Protegge $_temp0 in $square.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    return 'Toglie $_temp0 dal pericolo.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'il pedone',
      'knight': 'il cavallo',
      'bishop': 'l’alfiere',
      'rook': 'la torre',
      'queen': 'la donna',
      'other': 'il re',
    });
    return 'Mette in gioco $_temp0.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'al pedone',
      'knight': 'al cavallo',
      'bishop': 'all’alfiere',
      'rook': 'alla torre',
      'queen': 'alla donna',
      'other': 'al re',
    });
    return 'Fa spazio $_temp0 in $square.';
  }

  @override
  String factCentre(String square) {
    return 'Lotta per $square al centro.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impara $count altre risposte',
      one: 'Impara 1 altra risposta',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'Altre risposte imparate';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Il Bianco', 'other': 'Il Nero'});
    return '$_temp0 ha lasciato la tua variante con $move. Puoi imparare la risposta.';
  }

  @override
  String get learnReply => 'Impara la risposta';

  @override
  String get unsoundNote =>
      'A dire il vero, contro le risposte migliori questo gambetto perde. Vince partite perché quelle risposte sono difficili da trovare.';

  @override
  String get unsoundTag => 'Il motore non si fida';
}
