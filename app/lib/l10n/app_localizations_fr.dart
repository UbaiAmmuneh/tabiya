// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class StringsFr extends Strings {
  StringsFr([String locale = 'fr']) : super(locale);

  @override
  String get close => 'Fermer';

  @override
  String get tabToday => 'Aujourd’hui';

  @override
  String get tabOpenings => 'Ouvertures';

  @override
  String get openingsUnreadable =>
      'Impossible de lire les ouvertures. Réinstalle l’application pour les réparer.';

  @override
  String get whenYouPlayWhite => 'Quand tu joues les Blancs';

  @override
  String get whenYouPlayBlack => 'Quand tu joues les Noirs';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count variantes',
      one: '$count variante',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return 'Variantes apprises : $learned sur $total';
  }

  @override
  String get learnFirstLine => 'Apprendre la première variante';

  @override
  String get learnNextLine => 'Apprendre la variante suivante';

  @override
  String get tierStarter => 'Variante de départ';

  @override
  String get tierClub => 'Variante de club';

  @override
  String get tierAdvanced => 'Variante avancée';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, diverge après $move';
  }

  @override
  String get lineLearned => 'Apprise';

  @override
  String moveOf(int number, int total) {
    return 'Coup $number sur $total';
  }

  @override
  String get chessBoard => 'Échiquier';

  @override
  String get theIdea => 'L’idée';

  @override
  String get start => 'Commencer';

  @override
  String get whatNextInGame => 'Que faire ensuite dans la partie';

  @override
  String get threatsFirst =>
      'Regarde toujours d’abord ce qu’attaque le coup de ton adversaire. Le plan peut attendre.';

  @override
  String get allFromMemory => 'Tu as joué tous les coups de mémoire.';

  @override
  String someFromMemory(int clean, int total) {
    return 'Coups joués sans aide : $clean sur $total. Les autres reviendront plus tôt.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move est bon, mais pas dans cette variante';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason Trouve le coup de cette variante.';
  }

  @override
  String isAMistake(String move) {
    return '$move est une erreur ici';
  }

  @override
  String theMoveIs(String move) {
    return 'Le coup est $move';
  }

  @override
  String get notThatMove => 'Pas ce coup-là';

  @override
  String get tryAgain => 'Réfléchis à ce que le dernier coup a changé, puis réessaie.';

  @override
  String playMove(String move) {
    return 'Joue $move';
  }

  @override
  String get watchOpeningMoves => 'Voir les coups d’ouverture';

  @override
  String rightMove(String move) {
    return 'Juste : $move';
  }

  @override
  String get whereDoesPieceGo => 'Où va la pièce marquée ?';

  @override
  String get yourMove => 'À toi de jouer';

  @override
  String whitePlayed(String move) {
    return 'Les Blancs ont joué $move.';
  }

  @override
  String blackPlayed(String move) {
    return 'Les Noirs ont joué $move.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'Ton dernier coup, $move : $reason';
  }

  @override
  String get playFromStart => 'Joue la variante depuis le début.';

  @override
  String get showThePiece => 'Montrer la pièce';

  @override
  String get showTheMove => 'Montrer le coup';

  @override
  String get practiseAgain => 'S’entraîner encore';

  @override
  String get finish => 'Terminer';

  @override
  String get continueAction => 'Continuer';

  @override
  String get settings => 'Réglages';

  @override
  String get startWithOneLine => 'Commence par une variante';

  @override
  String get firstDayExplained =>
      'Apprends quelques coups aujourd’hui. Ils reviendront en révision juste avant que tu les oublies.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Environ $minutes minutes aujourd’hui',
      one: 'Environ $minutes minute aujourd’hui',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'Tu peux t’arrêter à tout moment et reprendre plus tard.';

  @override
  String get doneForToday => 'Fini pour aujourd’hui';

  @override
  String get doneExplained =>
      'Tes coups reviendront au moment de les revoir. Tu peux toujours en apprendre d’autres dans Ouvertures.';

  @override
  String get startSession => 'Commencer';

  @override
  String get continueSession => 'Reprendre';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réviser $count coups',
      one: 'Réviser $count coup',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'Plus rien à réviser';

  @override
  String get stepNewLine => 'Apprendre une nouvelle variante';

  @override
  String get stepNewLineDone => 'Nouvelle variante apprise';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Répondre à $count questions',
      one: 'Répondre à $count question',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'Quiz terminé';

  @override
  String courseAndLine(String course, String line) {
    return '$course : $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours d’entraînement',
      one: '$days jour d’entraînement',
      zero: 'Entraîne-toi aujourd’hui pour lancer une série',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'Deux jours de repos par semaine ne la brisent pas.';

  @override
  String get practise => 'S’entraîner';

  @override
  String get quickQuiz => 'Quiz rapide';

  @override
  String get quickQuizExplained => 'Dix questions variées sur tes variantes';

  @override
  String get speedRun => 'Contre-la-montre';

  @override
  String get speedRunExplained => 'Une minute, fin à la première erreur';

  @override
  String speedRunBest(int count) {
    return 'Une minute, fin à la première erreur. Ton record : $count';
  }

  @override
  String get weeklyExam => 'Examen de la semaine';

  @override
  String get weeklyExamExplained => 'Vingt questions sur tout ce que tu connais';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'De nouveau dans $days jours',
      one: 'De nouveau demain',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'Les ouvertures que j’apprends';

  @override
  String get chooseOpeningsExplained =>
      'Les nouvelles variantes viennent de là. Une avec les Blancs, une contre 1. e4 et une contre 1. d4 couvrent toutes les parties.';

  @override
  String get learning => 'En cours';

  @override
  String get addOpening => 'Apprendre cette ouverture';

  @override
  String get removeOpening => 'Ne plus proposer cette ouverture';

  @override
  String get searchOpenings => 'Chercher dans toutes les ouvertures';

  @override
  String get searchHint => 'Nom, code ou coups';

  @override
  String get clearSearch => 'Effacer';

  @override
  String get noOpeningFound =>
      'Aucune ouverture trouvée. Essaie une partie d’un nom, un code comme C50 ou des coups comme e4 e5.';

  @override
  String openingCount(int count) {
    return 'Les $count ouvertures nommées';
  }

  @override
  String get back => 'Un coup en arrière';

  @override
  String get forward => 'Un coup en avant';

  @override
  String get whatPeoplePlay => 'Ce qu’on joue ici';

  @override
  String get noStatistics => 'Trop peu de parties atteignent cette position pour le dire.';

  @override
  String shareOfGames(int percent) {
    return '$percent %';
  }

  @override
  String taughtIn(String course) {
    return 'À apprendre dans « $course »';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réviser $count coups',
      one: 'Réviser $count coup',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'Interroge-moi';

  @override
  String get fromMemory => 'Jouer de mémoire';

  @override
  String get learnAgain => 'Réapprendre';

  @override
  String get punishLine => 'Punir une erreur';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs menacent',
      'other': 'Les Noirs menacent',
    });
    return '$_temp0 $move. $text';
  }

  @override
  String allows(String move, String reply) {
    return '$move permet $reply.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move permet $reply et mat en $count.',
      one: '$move permet $reply, et c’est mat.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'C’est aussi un bon coup. Trouve celui de cette variante.';

  @override
  String lookAgain(String move) {
    return 'Revoyons $move';
  }

  @override
  String questionOf(int number, int total) {
    return 'Question $number sur $total';
  }

  @override
  String get askFindMove => 'Que joues-tu ?';

  @override
  String get askCompleteLine => 'Joue la suite de la variante';

  @override
  String get askBlindfold => 'Suis les coups de tête, puis joue le tien';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs ont',
      'other': 'Les Noirs ont',
    });
    return '$_temp0 fait une erreur. Punis-la';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'les Blancs', 'other': 'les Noirs'});
    return 'Que menacent $_temp0 ?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'les Blancs', 'other': 'les Noirs'});
    return 'Joue le coup que $_temp0 joueraient ensuite.';
  }

  @override
  String askWhy(String move) {
    return 'Pourquoi $move ?';
  }

  @override
  String get askName => 'Quelle est cette ouverture ?';

  @override
  String get askPlan => 'Quel est ton plan ici ?';

  @override
  String get askStructure => 'Quelle variante mène à ces pions ?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Il manque ton cavalier',
      'bishop': 'Il manque ton fou',
      'rook': 'Il manque ta tour',
      'other': 'Il manque ta dame',
    });
    return '$_temp0. Où est sa place ?';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'Au départ, cette pièce était en $square. Touche sa case dans $line.';
  }

  @override
  String askVerdict(String move) {
    return 'Est-ce que $move est bon ici ?';
  }

  @override
  String get askOrder => 'Tu veux jouer ces deux coups. Lequel vient d’abord ?';

  @override
  String get goodMove => 'Bon coup';

  @override
  String get mistake => 'Erreur';

  @override
  String get correct => 'Juste';

  @override
  String get incorrect => 'Pas tout à fait';

  @override
  String theAnswerIs(String answer) {
    return 'La réponse est $answer.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'La menace est $move. $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move est bon. $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move est une erreur ici. $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return '$move vient d’abord. $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'Sa case est $square. $reason';
  }

  @override
  String alsoGood(String move) {
    return '$move est bon aussi, mais ta variante joue autre chose.';
  }

  @override
  String get next => 'Suivant';

  @override
  String get seeResult => 'Voir le résultat';

  @override
  String quizResult(int correct, int total) {
    return 'Bonnes réponses : $correct sur $total';
  }

  @override
  String get allRight => 'Tout est juste.';

  @override
  String get worthAnotherLook => 'À revoir';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs',
      one: '$count erreur',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'Par type de question';

  @override
  String scoreOf(int correct, int total) {
    return '$correct sur $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coups trouvés',
      one: '$count coup trouvé',
      zero: 'Aucun coup cette fois',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'Ton meilleur score jusqu’ici : $count.';
  }

  @override
  String get speedNewBest => 'C’est ton meilleur score.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'Trouver le coup',
      'completeLine': 'Compléter la variante',
      'why': 'Pourquoi ce coup',
      'nameOpening': 'Nommer l’ouverture',
      'plan': 'Trouver le plan',
      'punish': 'Punir l’erreur',
      'threat': 'Voir la menace',
      'structure': 'Connaître les pions',
      'pieceHome': 'Placer la pièce',
      'goodOrBad': 'Bon ou mauvais',
      'moveOrder': 'Ordre des coups',
      'other': 'À l’aveugle',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'À quel point tu veux retenir';

  @override
  String get recallExplained =>
      'Un objectif plus élevé donne plus de révisions et moins de coups oubliés.';

  @override
  String recallOption(int percent) {
    return '$percent %';
  }

  @override
  String get recallLow => 'Moins de révisions';

  @override
  String get recallNormal => 'Conseillé';

  @override
  String get recallHigh => 'Plus de révisions';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get helpAndContact => 'Aide et contact';

  @override
  String get opensInBrowser => 'S’ouvre dans le navigateur';

  @override
  String pageNotOpened(String address) {
    return 'Impossible d’ouvrir cette page. Son adresse : $address';
  }

  @override
  String get licences => 'Licences et crédits';

  @override
  String get tabPlay => 'Jouer';

  @override
  String levelNumber(int number) {
    return 'Niveau $number';
  }

  @override
  String levelRating(int rating) {
    return 'Environ $rating points.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'Il fait des erreurs de débutant, et beaucoup.',
      'casual': 'Il voit les menaces simples et en rate d’autres, comme tout le monde.',
      'club': 'Il joue comme un joueur de club, erreurs comprises.',
      'held': 'Un moteur bridé. Il punit la plupart des erreurs.',
      'other': 'Le moteur sans aucun handicap, avec un temps de réflexion très court.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'Tu l’as battu avec le coach.';

  @override
  String get beaten => 'Tu l’as battu.';

  @override
  String get youPlay => 'Tu joues';

  @override
  String get playWhite => 'Les Blancs';

  @override
  String get playBlack => 'Les Noirs';

  @override
  String get playEither => 'Au choix';

  @override
  String get helpTitle => 'Aide';

  @override
  String get withCoach => 'Avec le coach';

  @override
  String get serious => 'Sérieuse';

  @override
  String get coachExplained =>
      'Le coach te prévient avant une grosse erreur, donne des indices et te laisse annuler des coups. La partie ne compte pas pour le classement.';

  @override
  String get seriousUnrated =>
      'Aucune aide et aucun coup annulé. La partie ne compte pas pour le classement, car elle ne part pas du premier coup.';

  @override
  String get seriousExplained =>
      'Aucune aide et aucun coup annulé. Le résultat change ton classement.';

  @override
  String get clockTitle => 'Pendule';

  @override
  String get noClock => 'Sans pendule';

  @override
  String get otherClock => 'Personnalisée';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes chacun',
      one: '$count minute chacun',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes ajoutées après chaque coup',
      one: '$count seconde ajoutée après chaque coup',
      zero: 'Rien n’est ajouté après un coup',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'Utiliser cette pendule';

  @override
  String clockMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes min + $seconds s';
  }

  @override
  String get openingTitle => 'Ouverture';

  @override
  String get anyOpening => 'N’importe quelle ouverture';

  @override
  String get rehearseExplained =>
      'L’ordinateur suit l’ouverture comme on la joue, puis continue seul.';

  @override
  String get startPosition => 'Ta propre position';

  @override
  String get pastePosition => 'Coller une position';

  @override
  String get pasteExplained =>
      'Colle une position en FEN, le format sur une ligne utilisé par les programmes d’échecs.';

  @override
  String get positionInvalid => 'Une partie ne peut pas commencer par cette position.';

  @override
  String get usePosition => 'Utiliser cette position';

  @override
  String get cancel => 'Annuler';

  @override
  String get startGame => 'Commencer la partie';

  @override
  String get carryOn => 'Reprendre';

  @override
  String moveNumber(int move) {
    return 'Coup $move';
  }

  @override
  String get twoPlayers => 'Deux joueurs';

  @override
  String get twoPlayersExplained => 'Jouez à tour de rôle sur cet appareil.';

  @override
  String get yourGames => 'Tes parties';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parties terminées.',
      one: '$count partie terminée.',
      zero: 'Aucune partie terminée pour l’instant.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'Tes erreurs';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count positions de tes parties à résoudre.',
      one: '$count position de tes parties à résoudre.',
      zero: 'Rien à résoudre pour le moment.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'Ton classement : $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il se stabilise après encore $count parties sérieuses.',
      one: 'Il se stabilise après encore $count partie sérieuse.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'Le niveau $number réfléchit';
  }

  @override
  String coachLooking(String move) {
    return 'Le coach examine $move';
  }

  @override
  String get inCheck => 'Tu es en échec.';

  @override
  String get makeFirstMove => 'Joue le premier coup.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Aux Blancs', 'other': 'Aux Noirs'});
    return '$_temp0 de jouer';
  }

  @override
  String get earlierPosition => 'Une position antérieure';

  @override
  String get earlierPositionExplained => 'Avance jusqu’au dernier coup pour continuer à jouer.';

  @override
  String somethingBetter(String move) {
    return 'Il y a mieux que $move';
  }

  @override
  String get wouldBeDraw => 'Ce coup termine la partie par une nulle.';

  @override
  String get lookAgainExplained => 'Annule-le et cherche un coup plus fort, ou continue.';

  @override
  String strongAnswer(String reply) {
    return 'La réponse forte est $reply.';
  }

  @override
  String get takeItBack => 'Annuler ce coup';

  @override
  String get playAnyway => 'Jouer quand même';

  @override
  String ownLinePlays(String move) {
    return 'Ta propre variante joue $move ici';
  }

  @override
  String coursePlays(String course, String move) {
    return 'Dans « $course », on joue $move ici';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Le coup $move des Blancs',
      'other': 'Le coup $move des Noirs',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'Nouvelle partie';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move force le mat en $count.',
      one: '$move fait échec et mat.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return '$move prend gratuitement $_temp0 en $square.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return '$move gagne $_temp0 en $square.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'un pion',
      'knight': 'un cavalier',
      'bishop': 'un fou',
      'rook': 'une tour',
      'queen': 'une dame',
      'other': 'un roi',
    });
    String _temp1 = intl.Intl.selectLogic(lost, {
      'pawn': 'le pion perdu',
      'knight': 'le cavalier perdu',
      'bishop': 'le fou perdu',
      'rook': 'la tour perdue',
      'queen': 'la dame perdue',
      'other': 'le roi perdu',
    });
    return '$move regagne $_temp0 pour compenser $_temp1.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'un pion',
      'knight': 'un cavalier',
      'bishop': 'un fou',
      'rook': 'une tour',
      'queen': 'une dame',
      'other': 'un roi',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'un pion',
      'knight': 'un cavalier',
      'bishop': 'un fou',
      'rook': 'une tour',
      'queen': 'une dame',
      'other': 'un roi',
    });
    return '$move gagne $_temp0 contre $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return '$move attaque à la fois $_temp0 et $_temp1, et gagne $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'cavaliers',
      'bishop': 'fous',
      'rook': 'tours',
      'other': 'dames',
    });
    return '$move attaque deux $_temp0 à la fois et gagne l’une de ces pièces.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return '$move cloue $_temp0 sur $_temp1, et gagne la pièce clouée.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'le pion placé derrière est perdu',
      'knight': 'le cavalier placé derrière est perdu',
      'bishop': 'le fou placé derrière est perdu',
      'rook': 'la tour placée derrière est perdue',
      'queen': 'la dame placée derrière est perdue',
      'other': 'le roi placé derrière est perdu',
    });
    return '$move attaque $_temp0. Après sa fuite, $_temp1.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'Regarde l’aile dame.',
      'kingside': 'Regarde l’aile roi.',
      'other': 'Regarde le centre.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'Joue la pièce marquée.';

  @override
  String get hintMove => 'Joue le coup marqué.';

  @override
  String get hint => 'Indice';

  @override
  String get takeBack => 'Annuler le coup';

  @override
  String get gameMenu => 'Plus';

  @override
  String get resign => 'Abandonner';

  @override
  String get resignQuestion => 'Veux-tu abandonner cette partie ?';

  @override
  String get offerDraw => 'Proposer la nulle';

  @override
  String get agreeDraw => 'Convenir d’une nulle';

  @override
  String drawDeclined(int number) {
    return 'Le niveau $number refuse la nulle et continue.';
  }

  @override
  String get turnBoard => 'Retourner l’échiquier';

  @override
  String get turnEveryMove => 'Retourner l’échiquier après chaque coup';

  @override
  String get engineFailed => 'L’ordinateur n’a pas répondu';

  @override
  String get engineFailedExplained =>
      'Ta partie est enregistrée. Réessaie, ou ferme-la et reprends plus tard.';

  @override
  String get askAgain => 'Réessayer';

  @override
  String get youWon => 'Tu as gagné';

  @override
  String get youLost => 'Tu as perdu';

  @override
  String get draw => 'Partie nulle';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs ont gagné',
      'other': 'Les Noirs ont gagné',
    });
    return '$_temp0';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'Échec et mat.',
      'stalemate': 'Pat : il n’y a aucun coup légal, et le roi n’est pas en échec.',
      'insufficientMaterial': 'Aucun des camps n’a assez de pièces pour mater.',
      'repetition': 'La même position s’est produite pour la troisième fois.',
      'fiftyMoves': 'Cinquante coups ont été joués sans prise ni coup de pion.',
      'timeout': 'Le temps est écoulé.',
      'resignation': 'L’adversaire a abandonné.',
      'other': 'Les deux camps se sont mis d’accord.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'Tu as abandonné.';

  @override
  String get timeoutDraw => 'Le temps est écoulé, mais l’adversaire n’aurait jamais pu mater.';

  @override
  String ratingChanged(int before, int after) {
    return 'Ton classement est passé de $before à $after.';
  }

  @override
  String get reviewGame => 'Voir le bilan';

  @override
  String get playAgain => 'Rejouer';

  @override
  String get gameReview => 'Bilan de la partie';

  @override
  String get reviewing => 'Bilan en cours';

  @override
  String get reviewWaitsForPhone =>
      'L’appareil est trop chaud. Le bilan reprendra tout seul une fois l’appareil refroidi.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'L’appareil est chaud, le bilan prend donc son temps.',
      'warm': 'L’appareil chauffe un peu,le bilan prend donc son temps.',
      'saving': 'L’appareil économise l’énergie, le bilan prend donc son temps.',
      'busy': 'L’appareil est occupé, le bilan prend donc son temps.',
      'other': 'La batterie est faible, le bilan prend donc son temps.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return 'Positions : $done sur $total';
  }

  @override
  String get reviewStopped => 'Le bilan s’est arrêté';

  @override
  String get reviewStoppedExplained => 'Ce qui a déjà été trouvé est enregistré.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Blancs', 'other': 'Noirs'});
    return '$_temp0 : $percent % de précision';
  }

  @override
  String get chancesGraph => 'Les chances de gain des Blancs au fil de la partie';

  @override
  String get keyMoments => 'Moments clés';

  @override
  String get noKeyMoments => 'Aucune grosse erreur de ta part dans cette partie.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'Un coup d’ouverture connu',
      'best': 'Le meilleur coup',
      'good': 'Un bon coup',
      'inaccuracy': 'Une imprécision',
      'mistake': 'Une erreur',
      'other': 'Une gaffe',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'Il valait mieux jouer $move.';
  }

  @override
  String get startOfGame => 'Le début de la partie';

  @override
  String leftOwnLine(String move, String expected) {
    return 'Tu as quitté ta variante avec $move. Elle joue $expected.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return 'Tu as quitté « $course » avec $move. La variante joue $expected.';
  }

  @override
  String get practiseLine => 'Travailler cette variante';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs de cette partie sont devenues des exercices.',
      one: '$count erreur de cette partie est devenue un exercice.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'Les résoudre';

  @override
  String findBetter(String move) {
    return 'Tu as joué $move ici. Trouve mieux.';
  }

  @override
  String get showAnswer => 'Montrer la réponse';

  @override
  String goodToo(String move, String best) {
    return '$move est bon aussi. Le meilleur était $best.';
  }

  @override
  String notBetter(String move) {
    return '$move n’est pas la réponse';
  }

  @override
  String get mistakesDone => 'Plus rien à résoudre';

  @override
  String get mistakesDoneExplained =>
      'Les positions résolues reviennent avant que tu les oublies. Le bilan de tes parties en ajoute de nouvelles.';

  @override
  String get searchGames => 'Chercher dans tes parties';

  @override
  String get searchGamesHint => 'Ouverture, niveau ou résultat';

  @override
  String get noGameFound => 'Aucune partie trouvée.';

  @override
  String get noGamesYet => 'Les parties terminées apparaissent ici, prêtes pour leur bilan.';

  @override
  String wonAgainst(int number) {
    return 'Victoire contre le niveau $number';
  }

  @override
  String lostAgainst(int number) {
    return 'Défaite contre le niveau $number';
  }

  @override
  String drewAgainst(int number) {
    return 'Nulle contre le niveau $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Deux joueurs, victoire des Blancs',
      'black': 'Deux joueurs, victoire des Noirs',
      'other': 'Deux joueurs, nulle',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coups',
      one: '$count coup',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'Jouer contre l’ordinateur';

  @override
  String get playFromHere => 'Jouer à partir d’ici';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'aux Blancs', 'other': 'aux Noirs'});
    return 'Il reste $time $_temp0';
  }

  @override
  String get tabLearn => 'Apprendre';

  @override
  String get learnUnreadable =>
      'Impossible de lire les leçons. Réinstalle l’application pour les réparer.';

  @override
  String get goOnWith => 'Continuer avec';

  @override
  String get startHere => 'Commence ici';

  @override
  String get allLessonsDone => 'Tu as terminé toutes les leçons.';

  @override
  String get allLessonsDoneExplained =>
      'Refais celles que tu veux, ou continue avec les problèmes.';

  @override
  String get startLesson => 'Commencer la leçon';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count leçons',
      one: '$count leçon',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return 'Leçons terminées : $done sur $total';
  }

  @override
  String get lessonNotStarted => 'Pas encore faite';

  @override
  String get lessonDoneClean => 'Faite sans erreur';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faite avec $count erreurs',
      one: 'Faite avec $count erreur',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'Leçon terminée';

  @override
  String get lessonFinishedClean => 'Pas une seule erreur.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs en route. C’est comme ça qu’on retient.',
      one: 'Une erreur en route. C’est comme ça qu’on retient.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'Leçon suivante : $title';
  }

  @override
  String get nextLesson => 'Leçon suivante';

  @override
  String stepOf(int step, int steps) {
    return 'Étape $step sur $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return 'Cases trouvées : $found sur $wanted';
  }

  @override
  String get notThatSquare => 'Pas cette case';

  @override
  String get lookAgainAtBoard => 'Regarde de nouveau l’échiquier.';

  @override
  String get showOneSquare => 'Montrer une case';

  @override
  String notWhatIsAsked(String move) {
    return '$move est permis, mais ce n’est pas ce que demande la leçon.';
  }

  @override
  String notTheBestMove(String move) {
    return '$move n’est pas le bon coup. Cherche un coup plus fort.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '$move est bon aussi. La leçon pensait à $expected.';
  }

  @override
  String get notThatAnswer => 'Pas celle-là';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count étoiles',
      one: 'Encore $count étoile',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves coups, le minimum possible.',
      one: 'Un seul coup, le minimum possible.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'Il t’a fallu $moves coups. C’est possible en $fewest.';
  }

  @override
  String get tryForFewer => 'Essayer en moins de coups';

  @override
  String get winThis => 'Gagne. L’ordinateur se défend aussi bien que possible.';

  @override
  String get holdThis => 'Tiens la nulle. L’ordinateur essaie de gagner.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coups jusqu’ici',
      one: '$count coup jusqu’ici',
      zero: 'À toi de jouer',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'L’ordinateur réfléchit';

  @override
  String winSlips(String move) {
    return '$move laisse échapper le gain';
  }

  @override
  String drawSlips(String move) {
    return '$move perd';
  }

  @override
  String slipAnswer(String reply) {
    return '$reply est la réponse. Ton coup est annulé, essaie-en un autre.';
  }

  @override
  String get slipStalemate =>
      'C’est pat, donc seulement nulle. Ton coup est annulé, essaie-en un autre.';

  @override
  String get slipDraw =>
      'Après cela, plus personne ne peut gagner. Ton coup est annulé, essaie-en un autre.';

  @override
  String get engineSilent => 'L’ordinateur ne répond pas';

  @override
  String get engineSilentExplained => 'Tu peux continuer la leçon et jouer cette finale plus tard.';

  @override
  String puzzleOf(int number, int total) {
    return 'Problème $number sur $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Aux Blancs', 'other': 'Aux Noirs'});
    return '$_temp0 de jouer. Trouve le meilleur coup.';
  }

  @override
  String get puzzleKeepGoing => 'Juste. Et ensuite ?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean sur $total du premier coup',
      one: '$clean sur $total du premier coup',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'Impossible de lire les problèmes';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Cavalier',
      'bishop': 'Fou',
      'rook': 'Tour',
      'other': 'Dame',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'Problèmes';

  @override
  String get puzzlesExplained =>
      'Des positions de vraies parties où un camp peut gagner quelque chose ou sauver la partie.';

  @override
  String yourPuzzleRating(int rating) {
    return 'Ton classement aux problèmes : $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'Ton classement aux problèmes : $rating. Il n’est pas encore stable.';
  }

  @override
  String get puzzlesMixed => 'Problèmes variés';

  @override
  String get puzzlesMixedExplained => 'De toutes sortes, adaptés à ta force';

  @override
  String get puzzlesAgain => 'Ceux que tu as ratés';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problèmes à revoir',
      one: '$count problème à revoir',
      zero: 'Rien à revoir pour le moment',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'Trois minutes chrono';

  @override
  String get puzzleStormExplained => 'Résous-en le plus possible. Ils deviennent plus durs.';

  @override
  String get puzzleStreak => 'Jusqu’à la première erreur';

  @override
  String get puzzleStreakExplained => 'Sans pendule, mais une erreur arrête tout.';

  @override
  String get puzzlesByTheme => 'Par thème';

  @override
  String get puzzlesByThemeExplained => 'Fourchettes, clouages, mats et finales';

  @override
  String get puzzlesByOpening => 'Par ouverture';

  @override
  String get puzzlesByOpeningExplained => 'Issus de parties commencées ainsi';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problèmes',
      one: '$count problème',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'Rien à refaire pour le moment';

  @override
  String get noPuzzlesDueExplained =>
      'Un problème raté revient le lendemain, puis de plus en plus tard.';

  @override
  String get nextPuzzle => 'Problème suivant';

  @override
  String get newRun => 'Nouvelle série';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return 'Résolus : $solved sur $total';
  }

  @override
  String timeLeft(String time) {
    return 'Encore $time';
  }

  @override
  String get puzzleSolvedLate => 'Résolu, mais pas du premier coup';

  @override
  String puzzleRated(int rating) {
    return 'Ce problème est classé $rating.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'Ton classement aux problèmes est maintenant de $rating, en hausse de $change.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'Ton classement aux problèmes est maintenant de $rating, en baisse de $change.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'Ton classement aux problèmes reste à $rating.';
  }

  @override
  String get puzzleComesBack => 'Le problème reviendra demain.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count que tu as ratés reviendront demain.',
      one: 'Celui que tu as raté reviendra demain.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'Tu as déjà raté celui-ci.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résolus',
      one: '$count résolu',
      zero: 'Chaque problème résolu compte.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d’affilée',
      one: '$count d’affilée',
      zero: 'Une erreur arrête la série.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problèmes résolus',
      one: '$count problème résolu',
      zero: 'Aucun résolu cette fois',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'C’est ta meilleure série jusqu’ici.';

  @override
  String runBest(int best) {
    return 'Ton record est de $best.';
  }

  @override
  String get puzzlesDone => 'C’était le dernier';

  @override
  String get endings => 'Finales';

  @override
  String get endingsExplained =>
      'Joue-les contre l’ordinateur, qui se défend aussi bien que possible.';

  @override
  String endingsDone(int done, int total) {
    return 'Finales terminées : $done sur $total';
  }

  @override
  String get endingWin => 'Gagner';

  @override
  String get endingDraw => 'Tenir la nulle';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Gagné en $moves coups',
      one: 'Gagné en $moves coup',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'Nulle tenue';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'Tactique',
      'mates': 'Mats',
      'attack': 'Attaques',
      'pawns': 'Pions',
      'other': 'Finales',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'Pièce en prise',
      'fork': 'Fourchette',
      'pin': 'Clouage',
      'skewer': 'Enfilade',
      'discoveredAttack': 'Attaque à la découverte',
      'discoveredCheck': 'Échec à la découverte',
      'doubleCheck': 'Échec double',
      'capturingDefender': 'Élimination du défenseur',
      'deflection': 'Déviation du défenseur',
      'attraction': 'Attraction sur une mauvaise case',
      'interference': 'Interception d’une ligne',
      'clearance': 'Dégagement',
      'xRayAttack': 'Rayons X à travers une pièce',
      'intermezzo': 'Coup intermédiaire',
      'trappedPiece': 'Pièce enfermée',
      'sacrifice': 'Sacrifice',
      'quietMove': 'Coup tranquille',
      'defensiveMove': 'Coup défensif',
      'mateIn1': 'Mat en un coup',
      'mateIn2': 'Mat en deux coups',
      'mateIn3': 'Mat en trois coups',
      'mateIn4': 'Mat en quatre coups',
      'backRankMate': 'Mat du couloir',
      'smotheredMate': 'Mat à l’étouffée',
      'operaMate': 'Mat de l’Opéra',
      'anastasiaMate': 'Mat d’Anastasie',
      'arabianMate': 'Mat des Arabes',
      'bodenMate': 'Mat de Boden',
      'hookMate': 'Mat du crochet',
      'epauletteMate': 'Mat des épaulettes',
      'dovetailMate': 'Mat en queue d’aronde',
      'swallowstailMate': 'Mat en queue d’hirondelle',
      'pillsburysMate': 'Mat de Pillsbury',
      'morphysMate': 'Mat de Morphy',
      'doubleBishopMate': 'Mat des deux fous',
      'blindSwineMate': 'Deux tours sur la septième',
      'kingsideAttack': 'Attaque à l’aile roi',
      'queensideAttack': 'Attaque à l’aile dame',
      'exposedKing': 'Roi à découvert',
      'attackingF2F7': 'Attaque sur f2 ou f7',
      'advancedPawn': 'Pion très avancé',
      'promotion': 'Promotion',
      'underPromotion': 'Sous-promotion',
      'enPassant': 'Prise en passant',
      'pawnEndgame': 'Finales de pions',
      'rookEndgame': 'Finales de tours',
      'queenEndgame': 'Finales de dames',
      'queenRookEndgame': 'Finales de dames et de tours',
      'bishopEndgame': 'Finales de fous',
      'knightEndgame': 'Finales de cavaliers',
      'other': 'Plus de bon coup',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'La réponse était $move. Le problème reviendra demain.';
  }

  @override
  String get puzzleStormMiss => 'Cela coûte dix secondes.';

  @override
  String puzzleThemesWere(String themes) {
    return 'Thèmes : $themes.';
  }

  @override
  String get skip => 'Passer';

  @override
  String get welcomeExplained =>
      'Ouvertures, leçons, problèmes et parties contre l’ordinateur. Tout est sur ton appareil et marche sans connexion.';

  @override
  String get cannotRead => 'Une lecture a échoué';

  @override
  String get cannotReadExplained =>
      'Ta progression ou les leçons ne se sont pas ouvertes. Rien n’a été supprimé. Réessaie, et si cela ne suffit pas, ferme l’application et rouvre-la.';

  @override
  String playItAgain(String move) {
    return 'Ton coup $move n’a pas été vérifié et ne compte pas. Rejoue-le, ou essaie un autre coup.';
  }

  @override
  String get howMuchChess => 'Que sais-tu des échecs ?';

  @override
  String get experienceNone => 'Je débute aux échecs';

  @override
  String get experienceNoneAbout => 'Commence par la marche des pièces.';

  @override
  String get experienceRules => 'Je connais les règles';

  @override
  String get experienceRulesAbout => 'Je joue de temps en temps.';

  @override
  String get experienceClub => 'Je joue souvent';

  @override
  String get experienceClubAbout => 'Je connais quelques ouvertures et des tactiques courantes.';

  @override
  String get experienceAdvanced => 'Je joue des tournois';

  @override
  String get experienceAdvancedAbout => 'Je veux approfondir.';

  @override
  String get whatDoYouWant => 'Que veux-tu avant tout ?';

  @override
  String get goalAll => 'Un peu de tout';

  @override
  String get goalAllAbout => 'Ouvertures, leçons et problèmes à tour de rôle.';

  @override
  String get goalOpenings => 'Apprendre des ouvertures';

  @override
  String get goalOpeningsAbout => 'Une nouvelle variante presque chaque jour.';

  @override
  String get goalSkills => 'Mieux jouer';

  @override
  String get goalSkillsAbout => 'Tactique, plans et finales avant les ouvertures.';

  @override
  String get howLongEachDay => 'Combien de temps veux-tu t’entraîner par jour ?';

  @override
  String get howLongEachDayAbout =>
      'Un peu chaque jour vaut mieux que beaucoup une fois par semaine. Tu peux changer cela à tout moment.';

  @override
  String minutesADay(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get threeOpenings => 'Trois ouvertures pour toutes les parties';

  @override
  String get threeOpeningsAbout =>
      'Elles te conviennent pour commencer. Change celles que tu veux, maintenant ou plus tard.';

  @override
  String get asWhite => 'Avec les Blancs';

  @override
  String get againstE4 => 'Avec les Noirs contre 1. e4';

  @override
  String get againstD4 => 'Avec les Noirs contre 1. d4';

  @override
  String get learnThese => 'Apprendre celles-ci';

  @override
  String get findYourLevel => 'Trouve ton niveau';

  @override
  String get findYourLevelAbout =>
      'Douze problèmes qui deviennent plus durs ou plus faciles selon tes réponses. Ils décident des leçons, problèmes et adversaires du début. Cela prend environ cinq minutes.';

  @override
  String get findYourLevelShort => 'Douze problèmes, environ cinq minutes';

  @override
  String solveTwelve(int count) {
    return 'Résoudre $count problèmes';
  }

  @override
  String get withoutTheTest => 'Commencer sans le test';

  @override
  String get iDoNotKnow => 'Je ne sais pas';

  @override
  String get testGoesOn => 'Passons au suivant.';

  @override
  String levelFound(int rating) {
    return 'Ton classement aux problèmes est d’environ $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'Tes leçons et tes problèmes partent de là. Contre l’ordinateur, le niveau $level devrait te convenir.';
  }

  @override
  String get startWithOneLesson => 'Commence par une leçon';

  @override
  String get firstLessonExplained =>
      'Elle prend quelques minutes, et tu déplaces les pièces toi-même.';

  @override
  String get stepLesson => 'Suivre une leçon';

  @override
  String get stepLessonDone => 'Leçon terminée';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Résoudre $count problèmes',
      one: 'Résoudre $count problème',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'Problèmes résolus';

  @override
  String get tabAnalyse => 'Analyser';

  @override
  String get newAnalysis => 'Partir du premier coup';

  @override
  String get setUpPosition => 'Composer une position';

  @override
  String get setUpPositionAbout => 'Place les pièces où tu veux';

  @override
  String get pasteGame => 'Coller une partie ou une position';

  @override
  String get pasteGameAbout => 'PGN et FEN, depuis toute application d’échecs';

  @override
  String get yourAnalyses => 'Tes analyses';

  @override
  String get noAnalyses =>
      'Étudie n’importe quelle position avec le moteur et les statistiques. Tes essais sont gardés ici.';

  @override
  String get anAnalysis => 'Analyse';

  @override
  String get panelMoves => 'Coups';

  @override
  String get panelEngine => 'Moteur';

  @override
  String get panelOpenings => 'Ouvertures';

  @override
  String get noMovesYet =>
      'Joue des coups sur l’échiquier. Si tu reviens en arrière et en joues un autre, cela crée une branche.';

  @override
  String editMove(String move) {
    return 'Commenter $move';
  }

  @override
  String get comment => 'Commentaire';

  @override
  String get moveSign => 'Symbole';

  @override
  String get noSign => 'Aucun';

  @override
  String get save => 'Enregistrer';

  @override
  String get makeMainLine => 'En faire la variante principale';

  @override
  String get deleteFromHere => 'Supprimer à partir d’ici';

  @override
  String get moreActions => 'Plus';

  @override
  String get renameAnalysis => 'Renommer';

  @override
  String get nameOfAnalysis => 'Nom';

  @override
  String get copyPosition => 'Copier la position';

  @override
  String get copyMoves => 'Copier les coups';

  @override
  String get copied => 'Copié';

  @override
  String get deleteAnalysis => 'Supprimer cette analyse';

  @override
  String get deleteAnalysisQuestion => 'Supprimer cette analyse et tous ses coups ?';

  @override
  String get analysisUnreadable => 'Cette analyse n’est plus lisible. La supprimer ?';

  @override
  String get delete => 'Supprimer';

  @override
  String engineThinks(int depth) {
    return 'Réflexion, profondeur $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'Profondeur $depth';
  }

  @override
  String get engineStarts => 'Démarrage';

  @override
  String get engineOff => 'Arrêté';

  @override
  String get engineStuck => 'Il ne répond pas.';

  @override
  String get goDeeper => 'Chercher plus loin';

  @override
  String get linesShown => 'Variantes';

  @override
  String get showThreat => 'Montrer ce que menace l’adversaire';

  @override
  String get evalEqual => 'À peu près égal';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Les Blancs', 'other': 'Les Noirs'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'sont un peu mieux',
      'clearly': 'sont nettement mieux',
      'other': 'ont une position gagnante',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs matent',
      'other': 'Les Noirs matent',
    });
    return '$_temp0 en $count';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs gagnent',
      'other': 'Les Noirs gagnent',
    });
    return '$_temp0';
  }

  @override
  String get evalDraw => 'Nulle';

  @override
  String get evalExact => 'Avec si peu de pièces, le résultat est certain.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs ont',
      'other': 'Les Noirs ont',
    });
    return 'Échec et mat. $_temp0 gagné.';
  }

  @override
  String get gameOverDraw => 'La partie est finie : nulle.';

  @override
  String get allPlayers => 'Tous les joueurs';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'Joueurs sous 1200',
      'from1200': 'Joueurs de 1200 à 1599',
      'from1600': 'Joueurs de 1600 à 1999',
      'other': 'Joueurs à partir de 2000',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'Les parties de qui';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString parties',
      one: '$countString partie',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'Blancs gagnants $white %, nulles $draws %, Noirs gagnants $black %';
  }

  @override
  String get gamesRunOut => 'Trop peu de parties atteignent cette position. Le moteur propose :';

  @override
  String get inYourOwnLines => 'Dans tes variantes';

  @override
  String inYourOpening(String course) {
    return 'Dans ton cours « $course »';
  }

  @override
  String get noGamesForSetup =>
      'Il n’y a pas de statistiques pour les positions que tu composes. Le moteur propose :';

  @override
  String get analyseThis => 'Analyser';

  @override
  String get whoMoves => 'Qui joue';

  @override
  String get mayCastle => 'Roque encore permis';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Blancs', 'other': 'Noirs'});
    return '$_temp0, aile roi';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Blancs', 'other': 'Noirs'});
    return '$_temp0, aile dame';
  }

  @override
  String get firstPosition => 'Position de départ';

  @override
  String get clearBoard => 'Échiquier vide';

  @override
  String get eraser => 'Enlever des pièces';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'Pion',
      'knight': 'Cavalier',
      'bishop': 'Fou',
      'rook': 'Tour',
      'queen': 'Dame',
      'other': 'Roi',
    });
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'des Blancs', 'other': 'des Noirs'});
    return '$_temp0 $_temp1';
  }

  @override
  String get analysePosition => 'Analyser cette position';

  @override
  String get setupNeedsKings => 'Chaque camp doit avoir un roi.';

  @override
  String get setupPawns => 'Aucun pion ne peut être sur la première ou la dernière rangée.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs sont',
      'other': 'Les Noirs sont',
    });
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'aux Blancs', 'other': 'aux Noirs'});
    return '$_temp0 en échec, c’est donc $_temp1 de jouer.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs ont',
      'other': 'Les Noirs ont',
    });
    return '$_temp0 plus de huit pions.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs ont',
      'other': 'Les Noirs ont',
    });
    return '$_temp0 plus de pièces que ne le permet une partie. Chaque dame, tour, fou ou cavalier en trop était un pion, alors enlève un pion pour chacun.';
  }

  @override
  String get setupOver => 'La partie est déjà finie dans cette position.';

  @override
  String get setupImpossible => 'Cette position ne peut pas se produire dans une partie.';

  @override
  String get pasteFromClipboard => 'Coller';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'Ouvrir';

  @override
  String get readingText => 'Lecture';

  @override
  String get cannotReadGame => 'Aucune partie ni position n’a pu être lue dans ce texte.';

  @override
  String get partlyRead => 'Certains coups ne convenaient pas et ont été laissés de côté.';

  @override
  String severalGames(int count) {
    return '$count parties. Choisis-en une.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '$white contre $black';
  }

  @override
  String gameNumber(int number) {
    return 'Partie $number';
  }

  @override
  String get underOnePercent => 'moins de 1 %';

  @override
  String get newAnalysisAbout => 'Un échiquier vide pour toute ouverture';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'L’appareil est chaud, le moteur prend donc son temps.',
      'warm': 'L’appareil chauffe un peu,le moteur prend donc son temps.',
      'saving': 'L’appareil économise l’énergie, le moteur prend donc son temps.',
      'busy': 'L’appareil est occupé, le moteur prend donc son temps.',
      'other': 'La batterie est faible, le moteur prend donc son temps.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Tes variantes avec les Blancs',
      'other': 'Tes variantes avec les Noirs',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout =>
      'Les variantes que tu as ajoutées. Elles reviennent en révision comme les autres.';

  @override
  String get learnMoves => 'Apprendre ces coups';

  @override
  String get whichLines => 'Quels coups';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count variantes',
      one: 'Toute la variante',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts =>
      'Si tu as deux coups dans une même position, seul le premier est appris.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'des Blancs', 'other': 'des Noirs'});
    return 'Il n’y a aucun coup $_temp0 à apprendre ici.';
  }

  @override
  String get nameOfLine => 'Nom de la variante';

  @override
  String get addToMyLines => 'Ajouter à mes variantes';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count variantes ajoutées. Elles sont dans Ouvertures.',
      one: '$count variante ajoutée. Elle est dans Ouvertures.',
      zero: 'Tu as déjà ces variantes.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea =>
      'Tu as ajouté cette variante. Regarde d’abord les coups, puis joue-les de mémoire.';

  @override
  String get ownMove => 'Tu as choisi ce coup.';

  @override
  String get endOfLine => 'C’est toute la variante';

  @override
  String get deleteLine => 'Supprimer cette variante';

  @override
  String get deleteLineQuestion =>
      'Supprimer cette variante ? Les coups partagés avec d’autres variantes restent en révision.';

  @override
  String get upToHere => 'Jusqu’au coup sur l’échiquier';

  @override
  String get yourLine => 'Ta variante';

  @override
  String branchesAfter(String move) {
    return 'Diverge après $move';
  }

  @override
  String lineOptions(String title) {
    return '$title, options';
  }

  @override
  String get learnThisLine => 'Apprendre cette variante';

  @override
  String coverageNow(int percent) {
    return 'Tu as une réponse à $percent % de ce qu’on joue dans les cinq premiers coups.';
  }

  @override
  String coverageLater(int percent) {
    return 'Quand tu connaîtras toutes les variantes de tes ouvertures, ce sera $percent %.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Tes réponses avec les Blancs',
      'other': 'Tes réponses avec les Noirs',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'Calculé sur les parties des $players.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'joueurs sous 1200',
      'from1200': 'joueurs de 1200 à 1599',
      'from1600': 'joueurs de 1600 à 1999',
      'from2000': 'joueurs à partir de 2000',
      'other': 'joueurs de toute force',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'Là où tu n’as pas encore de réponse';

  @override
  String get gapsNone => 'Tu as une réponse à presque tout ce qu’on joue ici.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent parties sur 100',
      one: '$percent partie sur 100',
      zero: 'Moins d’une partie sur 100',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5 : $count ouvertures',
      one: '1. e4 e5 : $count ouverture',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 et autres réponses : $count ouvertures',
      one: '1. e4 et autres réponses : $count ouverture',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4 : $count ouvertures',
      one: '1. d4 : $count ouverture',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Autres premiers coups : $count ouvertures',
      one: 'Autres premiers coups : $count ouverture',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contre 1. e4 : $count ouvertures',
      one: 'Contre 1. e4 : $count ouverture',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contre 1. e4, la sicilienne : $count ouvertures',
      one: 'Contre 1. e4, la sicilienne : $count ouverture',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contre 1. d4 : $count ouvertures',
      one: 'Contre 1. d4 : $count ouverture',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contre les autres premiers coups : $count ouvertures',
      one: 'Contre les autres premiers coups : $count ouverture',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'Problèmes de cette ouverture';

  @override
  String get moveHere => 'La pièce choisie peut aller ici';

  @override
  String squareEmpty(String square) {
    return '$square, vide';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece de la case $from à la case $to';
  }

  @override
  String get typeMove => 'Écrire un coup';

  @override
  String get typeSquare => 'Écrire une case';

  @override
  String get typeMoveHow => 'Écris-le comme tu veux : Nf3, e2e4, cavalier f3, O-O.';

  @override
  String get typeSquareHow => 'Une lettre de a à h et un chiffre de 1 à 8, comme e4.';

  @override
  String get typedNoMove =>
      'Ce n’est pas un coup possible ici, ou plusieurs pièces peuvent le jouer.';

  @override
  String get typedNoSquare => 'Ce n’est pas une case.';

  @override
  String get playIt => 'Jouer';

  @override
  String get tapIt => 'Choisir';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'pion',
      'knight': 'cavalier',
      'bishop': 'fou',
      'rook': 'tour',
      'queen': 'dame',
      'other': 'roi',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, marquée';
  }

  @override
  String squareStar(String square) {
    return '$square, avec une étoile';
  }

  @override
  String get settingsLearning => 'Apprentissage';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, $minutes par jour';
  }

  @override
  String get settingsOpenings => 'Les ouvertures que tu apprends';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ouvertures',
      one: '$count ouverture',
      zero: 'Aucune choisie',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'Échiquier et apparence';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get languageOfPhone => 'La langue du téléphone';

  @override
  String get languageMoves =>
      'Les coups s’écrivent de la même façon dans toutes les langues : K désigne le roi, Q la dame, R la tour, B le fou et N le cavalier.';

  @override
  String get settingsSound => 'Son et saisie';

  @override
  String get settingsAbout => 'À propos de Tabiya';

  @override
  String get boardColour => 'Échiquier';

  @override
  String get boardSlate => 'Ardoise';

  @override
  String get boardGreen => 'Vert';

  @override
  String get boardWood => 'Bois';

  @override
  String get boardGrey => 'Gris';

  @override
  String get pieceSet => 'Pièces';

  @override
  String get piecesCburnett => 'Classique';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'Rondes';

  @override
  String get piecesFantasy => 'Fantaisie';

  @override
  String get moveSpeed => 'Vitesse des pièces';

  @override
  String get speedStill => 'Immédiate';

  @override
  String get speedFast => 'Rapide';

  @override
  String get speedNormal => 'Normale';

  @override
  String get speedSlow => 'Lente';

  @override
  String get showCoordinates => 'Lettres et chiffres sur l’échiquier';

  @override
  String get appTheme => 'Clair ou sombre';

  @override
  String get themeSystem => 'Comme l’appareil';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get playSounds => 'Sons';

  @override
  String get playSoundsAbout => 'Coups, prises et échecs. Muet quand l’appareil l’est.';

  @override
  String get vibrateSetting => 'Vibration';

  @override
  String get vibrateAbout => 'Une légère pour un coup, une plus forte pour une erreur.';

  @override
  String get typeMovesSetting => 'Écrire les coups';

  @override
  String get typeMovesAbout =>
      'Affiche un bouton clavier à chaque échiquier. Avec un lecteur d’écran, il est toujours là.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {'true': 'Sons activés', 'other': 'Sons coupés'});
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'vibration activée',
      'other': 'vibration coupée',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya enseigne les échecs sans connexion, sans compte et sans publicité. L’application n’envoie à personne ce que tu fais.';

  @override
  String get aboutFree =>
      'C’est un logiciel libre sous la licence publique générale GNU, version 3. Tu peux l’utiliser, l’étudier, le modifier et le transmettre.';

  @override
  String versionNumber(String version) {
    return 'Version $version';
  }

  @override
  String get yourProgress => 'Ta progression';

  @override
  String get progressOpenings => 'Les ouvertures dans ta mémoire';

  @override
  String get progressOpeningsAbout => 'À quel point tu connais les coups de chaque ouverture.';

  @override
  String get memoryUnseen => 'Pas encore appris';

  @override
  String get memoryLearning => 'Nouveau';

  @override
  String get memoryFamiliar => 'Familier';

  @override
  String get memorySolid => 'Bien connu';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening : coups bien connus $solid, familiers $familiar, nouveaux $learning, pas encore appris $unseen';
  }

  @override
  String movesKnown(int known, int all) {
    return 'Coups : $known sur $all';
  }

  @override
  String get progressReviews => 'Révisions à venir';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coups à revoir dans les sept prochains jours.',
      one: '$count coup à revoir dans les sept prochains jours.',
      zero: 'Rien n’est à revoir dans les sept prochains jours.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coups',
      one: '$count coup',
      zero: 'aucun coup',
    );
    return '$day : $_temp0';
  }

  @override
  String get progressGames => 'Contre l’ordinateur';

  @override
  String get progressPuzzles => 'Problèmes';

  @override
  String ratingFrom(int before, String date) {
    return '$before le $date';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name : de $before le $date à $now';
  }

  @override
  String get progressWeak => 'Thèmes à travailler';

  @override
  String get progressWeakAbout => 'Tu les réussis moins bien que tes autres problèmes.';

  @override
  String themeSolved(int solved, int tried) {
    return 'Résolus : $solved sur $tried';
  }

  @override
  String get progressMilestones => 'Les étapes de ton parcours';

  @override
  String get milestoneFirstLine => 'Première variante sue par cœur';

  @override
  String get milestoneFirstLesson => 'Première leçon';

  @override
  String milestoneGroup(String group) {
    return 'Toutes les leçons : $group';
  }

  @override
  String milestoneOpening(String opening) {
    return '$opening en entier';
  }

  @override
  String milestoneLevel(int level) {
    return 'Niveau $level battu';
  }

  @override
  String milestonePuzzles(int count) {
    return 'Problèmes résolus : $count';
  }

  @override
  String milestoneDays(int count) {
    return 'Jours d’entraînement : $count';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done sur $total';
  }

  @override
  String milestonesAll(int count) {
    return 'Tout voir ($count)';
  }

  @override
  String get nextStations => 'À venir';

  @override
  String get reminders => 'Rappels';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'Vers $time', 'other': 'Désactivés'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'Me rappeler de réviser';

  @override
  String get remindMeAbout =>
      'Les jours où des coups t’attendent. Sans entraînement, les rappels cessent après deux semaines.';

  @override
  String get remindAt => 'Vers quelle heure';

  @override
  String get remindersRefused =>
      'Ton appareil ne laisse pas Tabiya afficher de notifications. Tu peux les autoriser dans ses réglages.';

  @override
  String get openPhoneSettings => 'Ouvrir les réglages de l’appareil';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coups t’attendent',
      one: '$count coup t’attend',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Une révision prend environ $minutes minutes.',
      one: 'Une révision prend environ $minutes minute.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'C’est le dernier rappel jusqu’à ta prochaine visite dans Tabiya.';

  @override
  String get yourData => 'Tes données';

  @override
  String get yourDataAbout =>
      'Ce que tu apprends reste sur cet appareil, et Tabiya ne l’envoie nulle part. Enregistre une copie de temps en temps, et avant de changer d’appareil.';

  @override
  String get yourDataInBackup =>
      'Si ton appareil se sauvegarde sur iCloud ou un ordinateur, cette sauvegarde les contient aussi.';

  @override
  String get yourDataNow => 'Enregistrer ou récupérer une copie';

  @override
  String get saveCopy => 'Enregistrer une copie';

  @override
  String get saveCopyAbout =>
      'Un seul fichier avec ta progression, tes parties et tes réglages. Tu choisis où il va.';

  @override
  String get restoreCopy => 'Récupérer une copie';

  @override
  String get restoreCopyAbout => 'Choisis un fichier enregistré auparavant.';

  @override
  String get copySaved => 'Ta copie est enregistrée.';

  @override
  String get copyRestored => 'Ta copie est rétablie.';

  @override
  String get copyIsOther => 'Ce fichier n’est pas une copie de Tabiya.';

  @override
  String get copyIsDamaged => 'Cette copie est abîmée et inutilisable. Rien n’a été changé.';

  @override
  String get copyIsNewer =>
      'Cette copie vient d’une version plus récente de Tabiya. Mets d’abord l’application à jour.';

  @override
  String get copyFailed =>
      'Cela n’a pas marché. Vérifie qu’il reste assez d’espace libre, puis réessaie. Rien n’a été changé.';

  @override
  String get restoreQuestion => 'Récupérer cette copie ?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines variantes',
      one: '$lines variante',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons leçons',
      one: '$lessons leçon',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles problèmes résolus',
      one: '$puzzles problème résolu',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games parties terminées',
      one: '$games partie terminée',
    );
    return 'Elle contient $_temp0, $_temp1, $_temp2 et $_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'Dernier entraînement : $date.';
  }

  @override
  String get restoreWarning =>
      'Elle remplace tout ce qui est sur cet appareil, y compris tes réglages.';

  @override
  String get replace => 'Récupérer';

  @override
  String sourceAt(String address) {
    return 'Le code source de cette version se trouve à $address';
  }

  @override
  String get otherReplies => 'Autres réponses';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Encore $count réponses à apprendre',
      one: 'Encore $count réponse à apprendre',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'Toutes les autres réponses apprises';

  @override
  String get otherRepliesAbout =>
      'Ce que ton adversaire peut jouer d’autre dans cette variante, et ta meilleure réponse. Les réponses apprises reviennent dans les révisions et les quiz.';

  @override
  String get learnNextReply => 'Apprendre la suivante';

  @override
  String replyTitle(String move) {
    return 'Et si $move ?';
  }

  @override
  String replyAfterMove(String move) {
    return 'Après $move';
  }

  @override
  String get replyAtStart => 'Au premier coup';

  @override
  String replyInThisLine(String move) {
    return 'Cette variante répond à $move.';
  }

  @override
  String replyShare(int percent) {
    return 'Joué à $percent %';
  }

  @override
  String get replyRare => 'Rarement joué';

  @override
  String get replyBest => 'Choix du moteur';

  @override
  String get replyMistake => 'Erreur';

  @override
  String get replyBlunder => 'Grosse erreur';

  @override
  String get replyFalls => 'Tombe dans un piège';

  @override
  String get replyTraps => 'Tend un piège';

  @override
  String replyTaught(String line) {
    return 'Variante à part : $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return 'Ce coup est choisi par $percent % des joueurs.';
  }

  @override
  String get replyIdeaRare => 'Peu de joueurs choisissent ce coup.';

  @override
  String get replyIdeaBest => 'C’est le premier choix du moteur.';

  @override
  String get replyIdeaMistake => 'C’est une erreur, et tu vas voir pourquoi.';

  @override
  String get replyIdeaFalls => 'Il prend quelque chose qui n’est gratuit qu’en apparence.';

  @override
  String get replyIdeaTraps => 'Ici, une réponse naturelle tourne mal, alors attention.';

  @override
  String get replyIdeaSound => 'C’est un coup solide, alors prépare une réponse.';

  @override
  String replyNot(String move, String text) {
    return 'Pas $move. $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'À la fin de cette variante : $evaluation.';
  }

  @override
  String get replyMates => 'Elle se termine par échec et mat.';

  @override
  String get factSame => 'Le même coup que dans la variante que tu connais.';

  @override
  String get factTakesBack => 'Reprend.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return 'Prend $_temp0 en $square.';
  }

  @override
  String get factCheck => 'Donne échec.';

  @override
  String get factCastles => 'Met le roi à l’abri et une tour en jeu.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'la dame', 'other': 'le roi'});
    return 'Cloue $_temp0 en $square sur $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return 'Attaque $_temp0 en $square.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return 'Protège $_temp0 en $square.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return 'Met $_temp0 hors de danger.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'le pion',
      'knight': 'le cavalier',
      'bishop': 'le fou',
      'rook': 'la tour',
      'queen': 'la dame',
      'other': 'le roi',
    });
    return 'Met $_temp0 en jeu.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'au pion',
      'knight': 'au cavalier',
      'bishop': 'au fou',
      'rook': 'à la tour',
      'queen': 'à la dame',
      'other': 'au roi',
    });
    return 'Fait de la place $_temp0 en $square.';
  }

  @override
  String factCentre(String square) {
    return 'Se bat pour $square au centre.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apprendre $count autres réponses',
      one: 'Apprendre $count autre réponse',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'Autres réponses apprises';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Les Blancs ont',
      'other': 'Les Noirs ont',
    });
    return '$_temp0 quitté ta variante avec $move. Tu peux apprendre la réponse.';
  }

  @override
  String get learnReply => 'Apprendre la réponse';

  @override
  String get unsoundNote =>
      'Soyons honnêtes : contre les meilleures réponses, ce gambit perd. Il gagne des parties parce que ces réponses sont difficiles à trouver.';

  @override
  String get unsoundTag => 'Le moteur s’en méfie';
}
