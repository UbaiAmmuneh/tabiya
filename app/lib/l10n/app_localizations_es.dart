// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class StringsEs extends Strings {
  StringsEs([String locale = 'es']) : super(locale);

  @override
  String get close => 'Cerrar';

  @override
  String get tabToday => 'Hoy';

  @override
  String get tabOpenings => 'Aperturas';

  @override
  String get openingsUnreadable =>
      'No se pudieron leer las aperturas. Reinstala la app para repararlas.';

  @override
  String get whenYouPlayWhite => 'Cuando juegas con blancas';

  @override
  String get whenYouPlayBlack => 'Cuando juegas con negras';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas',
      one: '1 línea',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return '$learned de $total líneas aprendidas';
  }

  @override
  String get learnFirstLine => 'Aprender la primera línea';

  @override
  String get learnNextLine => 'Aprender la siguiente línea';

  @override
  String get tierStarter => 'Línea inicial';

  @override
  String get tierClub => 'Línea de club';

  @override
  String get tierAdvanced => 'Línea avanzada';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, se separa después de $move';
  }

  @override
  String get lineLearned => 'Aprendida';

  @override
  String moveOf(int number, int total) {
    return 'Jugada $number de $total';
  }

  @override
  String get chessBoard => 'Tablero de ajedrez';

  @override
  String get theIdea => 'La idea';

  @override
  String get start => 'Empezar';

  @override
  String get whatNextInGame => 'Qué hacer después en la partida';

  @override
  String get threatsFirst =>
      'Mira siempre primero qué ataca la jugada del rival. El plan puede esperar.';

  @override
  String get allFromMemory => 'Hiciste todas las jugadas de memoria.';

  @override
  String someFromMemory(int clean, int total) {
    return 'Hiciste $clean de $total jugadas sin ayuda. Las otras volverán antes.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move es buena, pero no es de esta línea';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason Encuentra la jugada de esta línea.';
  }

  @override
  String isAMistake(String move) {
    return '$move aquí es un error';
  }

  @override
  String theMoveIs(String move) {
    return 'La jugada es $move';
  }

  @override
  String get notThatMove => 'Esa jugada no';

  @override
  String get tryAgain => 'Piensa qué cambió con la última jugada y prueba otra vez.';

  @override
  String playMove(String move) {
    return 'Juega $move';
  }

  @override
  String get watchOpeningMoves => 'Mira las jugadas de la apertura';

  @override
  String rightMove(String move) {
    return 'Correcto: $move';
  }

  @override
  String get whereDoesPieceGo => '¿Adónde va la pieza marcada?';

  @override
  String get yourMove => 'Te toca';

  @override
  String whitePlayed(String move) {
    return 'Las blancas jugaron $move.';
  }

  @override
  String blackPlayed(String move) {
    return 'Las negras jugaron $move.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'Tu última jugada, $move: $reason';
  }

  @override
  String get playFromStart => 'Juega la línea desde el principio.';

  @override
  String get showThePiece => 'Ver la pieza';

  @override
  String get showTheMove => 'Ver la jugada';

  @override
  String get practiseAgain => 'Practicar otra vez';

  @override
  String get finish => 'Terminar';

  @override
  String get continueAction => 'Continuar';

  @override
  String get settings => 'Ajustes';

  @override
  String get startWithOneLine => 'Empieza con una línea';

  @override
  String get firstDayExplained =>
      'Aprende hoy unas pocas jugadas. Volverán para repasarlas justo antes de que las olvides.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Hoy, unos $minutes minutos',
      one: 'Hoy, cerca de 1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'Puedes parar cuando quieras y seguir más tarde.';

  @override
  String get doneForToday => 'Eso es todo por hoy';

  @override
  String get doneExplained =>
      'Tus jugadas volverán cuando toque verlas otra vez. Siempre puedes aprender más en Aperturas.';

  @override
  String get startSession => 'Empezar';

  @override
  String get continueSession => 'Seguir';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Repasar $count jugadas',
      one: 'Repasar 1 jugada',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'No queda nada por repasar';

  @override
  String get stepNewLine => 'Aprender una línea nueva';

  @override
  String get stepNewLineDone => 'Línea nueva aprendida';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Responder $count preguntas',
      one: 'Responder 1 pregunta',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'Cuestionario terminado';

  @override
  String courseAndLine(String course, String line) {
    return '$course: $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días de práctica',
      one: '1 día de práctica',
      zero: 'Practica hoy para empezar una racha',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'Dos días de descanso por semana no rompen la racha.';

  @override
  String get practise => 'Practicar';

  @override
  String get quickQuiz => 'Cuestionario rápido';

  @override
  String get quickQuizExplained => 'Diez preguntas variadas sobre tus líneas';

  @override
  String get speedRun => 'Contrarreloj';

  @override
  String get speedRunExplained => 'Un minuto, termina al primer fallo';

  @override
  String speedRunBest(int count) {
    return 'Un minuto, termina al primer fallo. Tu récord: $count';
  }

  @override
  String get weeklyExam => 'Examen semanal';

  @override
  String get weeklyExamExplained => 'Veinte preguntas sobre todo lo que sabes';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Otra vez en $days días',
      one: 'Otra vez mañana',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'Aperturas que estudio';

  @override
  String get chooseOpeningsExplained =>
      'De ellas salen las líneas nuevas. Una con blancas, una contra 1. e4 y una contra 1. d4 cubren todas las partidas.';

  @override
  String get learning => 'En estudio';

  @override
  String get addOpening => 'Aprender esta apertura';

  @override
  String get removeOpening => 'Dejar de proponer esta apertura';

  @override
  String get searchOpenings => 'Buscar en todas las aperturas';

  @override
  String get searchHint => 'Nombre, código o jugadas';

  @override
  String get clearSearch => 'Borrar';

  @override
  String get noOpeningFound =>
      'Ninguna apertura coincide. Prueba con parte de un nombre, un código como C50 o jugadas como e4 e5.';

  @override
  String openingCount(int count) {
    return 'Las $count aperturas con nombre';
  }

  @override
  String get back => 'Una jugada atrás';

  @override
  String get forward => 'Una jugada adelante';

  @override
  String get whatPeoplePlay => 'Qué se juega aquí';

  @override
  String get noStatistics => 'Muy pocas partidas llegan a esta posición para decirlo.';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return 'Se aprende en: $course';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Repasar $count jugadas',
      one: 'Repasar 1 jugada',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'Ponme a prueba';

  @override
  String get fromMemory => 'Jugar de memoria';

  @override
  String get learnAgain => 'Aprender otra vez';

  @override
  String get punishLine => 'Castigar un error';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Las blancas amenazan',
      'other': 'Las negras amenazan',
    });
    return '$_temp0 $move. $text';
  }

  @override
  String allows(String move, String reply) {
    return '$move permite $reply.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move permite $reply y mate en $count.',
      one: '$move permite $reply, que es jaque mate.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'Esa jugada también es buena. Encuentra la de esta línea.';

  @override
  String lookAgain(String move) {
    return 'Veamos $move otra vez';
  }

  @override
  String questionOf(int number, int total) {
    return 'Pregunta $number de $total';
  }

  @override
  String get askFindMove => '¿Qué juegas?';

  @override
  String get askCompleteLine => 'Juega el resto de la línea';

  @override
  String get askBlindfold => 'Sigue las jugadas en tu cabeza y luego haz la tuya';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Las blancas han cometido',
      'other': 'Las negras han cometido',
    });
    return '$_temp0 un error. Castígalo';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'amenazan las blancas',
      'other': 'amenazan las negras',
    });
    return '¿Qué $_temp0?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'harían las blancas',
      'other': 'harían las negras',
    });
    return 'Haz la jugada que $_temp0 a continuación.';
  }

  @override
  String askWhy(String move) {
    return '¿Por qué $move?';
  }

  @override
  String get askName => '¿Qué apertura es esta?';

  @override
  String get askPlan => '¿Cuál es tu plan aquí?';

  @override
  String get askStructure => '¿Qué línea termina con estos peones?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Falta tu caballo',
      'bishop': 'Falta tu alfil',
      'rook': 'Falta tu torre',
      'other': 'Falta tu dama',
    });
    return '$_temp0. ¿Dónde va?';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'Empezó en $square. Toca su casilla en $line.';
  }

  @override
  String askVerdict(String move) {
    return '¿Es buena $move aquí?';
  }

  @override
  String get askOrder => 'Quieres hacer las dos jugadas. ¿Cuál va primero?';

  @override
  String get goodMove => 'Buena jugada';

  @override
  String get mistake => 'Error';

  @override
  String get correct => 'Correcto';

  @override
  String get incorrect => 'No del todo';

  @override
  String theAnswerIs(String answer) {
    return 'La respuesta es $answer.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'La amenaza es $move. $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move es buena. $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move aquí es un error. $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return '$move va primero. $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'Va a $square. $reason';
  }

  @override
  String alsoGood(String move) {
    return '$move también es buena, pero tu línea juega otra cosa.';
  }

  @override
  String get next => 'Siguiente';

  @override
  String get seeResult => 'Ver el resultado';

  @override
  String quizResult(int correct, int total) {
    return '$correct de $total correctas';
  }

  @override
  String get allRight => 'Todas las respuestas correctas.';

  @override
  String get worthAnotherLook => 'Vale la pena verlo otra vez';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fallos',
      one: '1 fallo',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'Por tipo de pregunta';

  @override
  String scoreOf(int correct, int total) {
    return '$correct de $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadas encontradas',
      one: '1 jugada encontrada',
      zero: 'Ninguna jugada esta vez',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'Tu mejor marca hasta ahora es $count.';
  }

  @override
  String get speedNewBest => 'Es tu mejor marca hasta ahora.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'Encontrar la jugada',
      'completeLine': 'Completar la línea',
      'why': 'Por qué esta jugada',
      'nameOpening': 'Nombrar la apertura',
      'plan': 'Encontrar el plan',
      'punish': 'Castigar el error',
      'threat': 'Ver la amenaza',
      'structure': 'Conocer los peones',
      'pieceHome': 'Colocar la pieza',
      'goodOrBad': 'Buena o mala',
      'moveOrder': 'Orden de jugadas',
      'other': 'A ciegas',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'Cuánto quieres recordar';

  @override
  String get recallExplained =>
      'Un objetivo más alto significa más repasos y menos jugadas olvidadas.';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'Menos repasos';

  @override
  String get recallNormal => 'Recomendado';

  @override
  String get recallHigh => 'Más repasos';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get helpAndContact => 'Ayuda y contacto';

  @override
  String get opensInBrowser => 'Se abre en el navegador';

  @override
  String pageNotOpened(String address) {
    return 'No se pudo abrir esta página. Su dirección es $address';
  }

  @override
  String get licences => 'Licencias y créditos';

  @override
  String get tabPlay => 'Jugar';

  @override
  String levelNumber(int number) {
    return 'Nivel $number';
  }

  @override
  String levelRating(int rating) {
    return 'Unos $rating puntos.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'Comete errores de principiante, y muchos.',
      'casual': 'Ve las amenazas sencillas y se le escapan otras, como a cualquiera.',
      'club': 'Juega como alguien de club, con errores incluidos.',
      'held': 'Un motor contenido. Castiga casi todos los errores.',
      'other': 'El motor sin ninguna limitación, pensando muy poco.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'Ya le ganaste con el entrenador.';

  @override
  String get beaten => 'Ya le ganaste.';

  @override
  String get youPlay => 'Juegas con';

  @override
  String get playWhite => 'Blancas';

  @override
  String get playBlack => 'Negras';

  @override
  String get playEither => 'Cualquiera';

  @override
  String get helpTitle => 'Ayuda';

  @override
  String get withCoach => 'Con entrenador';

  @override
  String get serious => 'En serio';

  @override
  String get coachExplained =>
      'El entrenador te avisa antes de un error grave, da pistas y te deja deshacer jugadas. La partida no puntúa.';

  @override
  String get seriousUnrated =>
      'Sin ayuda y sin deshacer. La partida no puntúa porque no empieza desde la primera jugada.';

  @override
  String get seriousExplained => 'Sin ayuda y sin deshacer. El resultado cambia tu puntuación.';

  @override
  String get clockTitle => 'Reloj';

  @override
  String get noClock => 'Sin reloj';

  @override
  String get otherClock => 'Personalizado';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos cada uno',
      one: '1 minuto cada uno',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se suman $count segundos tras cada jugada',
      one: 'Se suma 1 segundo tras cada jugada',
      zero: 'No se suma nada tras cada jugada',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'Usar este reloj';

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
  String get anyOpening => 'Cualquier apertura';

  @override
  String get rehearseExplained =>
      'La máquina sigue la apertura tal como se juega y luego continúa por su cuenta.';

  @override
  String get startPosition => 'Tu propia posición';

  @override
  String get pastePosition => 'Pegar una posición';

  @override
  String get pasteExplained =>
      'Pega una posición en FEN, el formato de una línea que usan los programas de ajedrez.';

  @override
  String get positionInvalid => 'Desde esta posición no puede empezar una partida.';

  @override
  String get usePosition => 'Usar esta posición';

  @override
  String get cancel => 'Cancelar';

  @override
  String get startGame => 'Empezar la partida';

  @override
  String get carryOn => 'Seguir';

  @override
  String moveNumber(int move) {
    return 'Jugada $move';
  }

  @override
  String get twoPlayers => 'Dos jugadores';

  @override
  String get twoPlayersExplained => 'Se juega por turnos en este dispositivo.';

  @override
  String get yourGames => 'Tus partidas';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partidas terminadas.',
      one: '1 partida terminada.',
      zero: 'Todavía no hay partidas terminadas.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'Tus errores';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posiciones de tus partidas por resolver.',
      one: '1 posición de tus partidas por resolver.',
      zero: 'No hay nada que resolver ahora.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'Tu puntuación: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se ajustará tras $count partidas en serio más.',
      one: 'Se ajustará tras 1 partida en serio más.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'El nivel $number está pensando';
  }

  @override
  String coachLooking(String move) {
    return 'El entrenador está mirando $move';
  }

  @override
  String get inCheck => 'Estás en jaque.';

  @override
  String get makeFirstMove => 'Haz la primera jugada.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Juegan las blancas',
      'other': 'Juegan las negras',
    });
    return '$_temp0';
  }

  @override
  String get earlierPosition => 'Una posición anterior';

  @override
  String get earlierPositionExplained => 'Avanza hasta la última jugada para seguir jugando.';

  @override
  String somethingBetter(String move) {
    return 'Hay algo mejor que $move';
  }

  @override
  String get wouldBeDraw => 'Esto termina la partida en tablas.';

  @override
  String get lookAgainExplained => 'Deshaz la jugada y busca una más fuerte, o sigue jugando.';

  @override
  String strongAnswer(String reply) {
    return 'La respuesta fuerte es $reply.';
  }

  @override
  String get takeItBack => 'Deshacer';

  @override
  String get playAnyway => 'Jugarla igualmente';

  @override
  String ownLinePlays(String move) {
    return 'Tu propia línea juega $move aquí';
  }

  @override
  String coursePlays(String course, String move) {
    return '$course: aquí se juega $move';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'La jugada blanca $move',
      'other': 'La jugada negra $move',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'Nueva partida';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move fuerza mate en $count.',
      one: '$move es jaque mate.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'el peón',
      'knight': 'el caballo',
      'bishop': 'el alfil',
      'rook': 'la torre',
      'queen': 'la dama',
      'other': 'el rey',
    });
    return '$move toma gratis $_temp0 de $square.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'el peón',
      'knight': 'el caballo',
      'bishop': 'el alfil',
      'rook': 'la torre',
      'queen': 'la dama',
      'other': 'el rey',
    });
    return '$move gana $_temp0 de $square.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'un peón',
      'knight': 'un caballo',
      'bishop': 'un alfil',
      'rook': 'una torre',
      'queen': 'una dama',
      'other': 'un rey',
    });
    String _temp1 = intl.Intl.selectLogic(lost, {
      'pawn': 'del peón perdido',
      'knight': 'del caballo perdido',
      'bishop': 'del alfil perdido',
      'rook': 'de la torre perdida',
      'queen': 'de la dama perdida',
      'other': 'del rey perdido',
    });
    return '$move recupera $_temp0 a cambio $_temp1.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'un peón',
      'knight': 'un caballo',
      'bishop': 'un alfil',
      'rook': 'una torre',
      'queen': 'una dama',
      'other': 'un rey',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'un peón',
      'knight': 'un caballo',
      'bishop': 'un alfil',
      'rook': 'una torre',
      'queen': 'una dama',
      'other': 'un rey',
    });
    return '$move gana $_temp0 a cambio de $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'el peón',
      'knight': 'el caballo',
      'bishop': 'el alfil',
      'rook': 'la torre',
      'queen': 'la dama',
      'other': 'el rey',
    });
    return '$move ataca a la vez $_temp0 y $_temp1, y gana $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'dos caballos',
      'bishop': 'dos alfiles',
      'rook': 'dos torres',
      'other': 'dos damas',
    });
    String _temp1 = intl.Intl.selectLogic(piece, {
      'knight': 'uno',
      'bishop': 'uno',
      'rook': 'una',
      'other': 'una',
    });
    return '$move ataca a la vez a $_temp0 y gana $_temp1.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'el peón',
      'knight': 'el caballo',
      'bishop': 'el alfil',
      'rook': 'la torre',
      'queen': 'la dama',
      'other': 'el rey',
    });
    String _temp2 = intl.Intl.selectLogic(pinned, {
      'pawn': 'lo',
      'knight': 'lo',
      'bishop': 'lo',
      'rook': 'la',
      'queen': 'la',
      'other': 'lo',
    });
    return '$move clava $_temp0 contra $_temp1 y $_temp2 gana.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'el peón',
      'knight': 'el caballo',
      'bishop': 'el alfil',
      'rook': 'la torre',
      'queen': 'la dama',
      'other': 'el rey',
    });
    return '$move ataca $_temp0. Cuando se aparte, se pierde $_temp1 que hay detrás.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'Mira el flanco de dama.',
      'kingside': 'Mira el flanco de rey.',
      'other': 'Mira el centro.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'Mueve la pieza marcada.';

  @override
  String get hintMove => 'Haz la jugada marcada.';

  @override
  String get hint => 'Pista';

  @override
  String get takeBack => 'Deshacer';

  @override
  String get gameMenu => 'Más';

  @override
  String get resign => 'Abandonar';

  @override
  String get resignQuestion => '¿Quieres abandonar esta partida?';

  @override
  String get offerDraw => 'Ofrecer tablas';

  @override
  String get agreeDraw => 'Acordar tablas';

  @override
  String drawDeclined(int number) {
    return 'El nivel $number no quiere tablas y sigue jugando.';
  }

  @override
  String get turnBoard => 'Girar el tablero';

  @override
  String get turnEveryMove => 'Girar el tablero tras cada jugada';

  @override
  String get engineFailed => 'La máquina no respondió';

  @override
  String get engineFailedExplained =>
      'Tu partida está guardada. Prueba otra vez, o ciérrala y sigue más tarde.';

  @override
  String get askAgain => 'Probar otra vez';

  @override
  String get youWon => 'Ganaste';

  @override
  String get youLost => 'Perdiste';

  @override
  String get draw => 'Tablas';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Ganaron las blancas',
      'other': 'Ganaron las negras',
    });
    return '$_temp0';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'Jaque mate.',
      'stalemate': 'Ahogado: no hay ninguna jugada legal y el rey no está en jaque.',
      'insufficientMaterial': 'Ningún bando tiene piezas suficientes para dar mate.',
      'repetition': 'La misma posición se repitió por tercera vez.',
      'fiftyMoves': 'Pasaron cincuenta jugadas sin capturas ni jugadas de peón.',
      'timeout': 'Se acabó el tiempo.',
      'resignation': 'El otro bando abandonó.',
      'other': 'Ambos bandos acordaron tablas.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'Abandonaste.';

  @override
  String get timeoutDraw =>
      'Se acabó el tiempo, pero el otro bando no podía dar mate de ninguna forma.';

  @override
  String ratingChanged(int before, int after) {
    return 'Tu puntuación pasó de $before a $after.';
  }

  @override
  String get reviewGame => 'Revisar la partida';

  @override
  String get playAgain => 'Jugar otra vez';

  @override
  String get gameReview => 'Revisión de la partida';

  @override
  String get reviewing => 'Revisando la partida';

  @override
  String get reviewWaitsForPhone =>
      'El dispositivo está demasiado caliente. La revisión seguirá sola cuando se enfríe.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'El dispositivo está muy caliente, así que la revisión va despacio.',
      'warm': 'El dispositivo está caliente, así que la revisión va despacio.',
      'saving': 'El dispositivo está ahorrando energía, así que la revisión va despacio.',
      'busy': 'El dispositivo está ocupado, así que la revisión va despacio.',
      'other': 'Queda poca batería, así que la revisión va despacio.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return '$done de $total posiciones';
  }

  @override
  String get reviewStopped => 'La revisión se detuvo';

  @override
  String get reviewStoppedExplained => 'Lo encontrado hasta ahora está guardado.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Blancas', 'other': 'Negras'});
    return '$_temp0: $percent% de precisión';
  }

  @override
  String get chancesGraph => 'Opciones de victoria de las blancas durante la partida';

  @override
  String get keyMoments => 'Momentos clave';

  @override
  String get noKeyMoments => 'No cometiste errores grandes en esta partida.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'Jugada de apertura conocida',
      'best': 'La mejor jugada',
      'good': 'Buena jugada',
      'inaccuracy': 'Imprecisión',
      'mistake': 'Error',
      'other': 'Error grave',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'Era mejor $move.';
  }

  @override
  String get startOfGame => 'El comienzo de la partida';

  @override
  String leftOwnLine(String move, String expected) {
    return 'Te saliste de tu línea con $move. En ella se juega $expected.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return '$course: te saliste con $move. La línea juega $expected.';
  }

  @override
  String get practiseLine => 'Practicar esta línea';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errores de esta partida son ahora ejercicios.',
      one: '1 error de esta partida es ahora un ejercicio.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'Resolverlos';

  @override
  String findBetter(String move) {
    return 'Aquí jugaste $move. Encuentra algo mejor.';
  }

  @override
  String get showAnswer => 'Ver la respuesta';

  @override
  String goodToo(String move, String best) {
    return '$move también es buena. La mejor era $best.';
  }

  @override
  String notBetter(String move) {
    return '$move no es la respuesta';
  }

  @override
  String get mistakesDone => 'No queda nada por resolver';

  @override
  String get mistakesDoneExplained =>
      'Las posiciones resueltas vuelven antes de que las olvides. Las nuevas salen de la revisión de tus partidas.';

  @override
  String get searchGames => 'Buscar en tus partidas';

  @override
  String get searchGamesHint => 'Apertura, nivel o resultado';

  @override
  String get noGameFound => 'Ninguna partida coincide.';

  @override
  String get noGamesYet => 'Aquí aparecen las partidas terminadas, listas para revisar.';

  @override
  String wonAgainst(int number) {
    return 'Ganaste al nivel $number';
  }

  @override
  String lostAgainst(int number) {
    return 'Perdiste contra el nivel $number';
  }

  @override
  String drewAgainst(int number) {
    return 'Tablas contra el nivel $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Dos jugadores, ganaron las blancas',
      'black': 'Dos jugadores, ganaron las negras',
      'other': 'Dos jugadores, tablas',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadas',
      one: '1 jugada',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'Jugarlo contra la máquina';

  @override
  String get playFromHere => 'Jugar desde aquí';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'A las blancas les quedan',
      'other': 'A las negras les quedan',
    });
    return '$_temp0 $time';
  }

  @override
  String get tabLearn => 'Aprender';

  @override
  String get learnUnreadable =>
      'No se pudieron leer las lecciones. Reinstala la app para repararlas.';

  @override
  String get goOnWith => 'Seguir con';

  @override
  String get startHere => 'Empieza aquí';

  @override
  String get allLessonsDone => 'Terminaste todas las lecciones.';

  @override
  String get allLessonsDoneExplained => 'Repite cualquiera, o sigue con problemas.';

  @override
  String get startLesson => 'Empezar la lección';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lecciones',
      one: '1 lección',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return '$done de $total lecciones hechas';
  }

  @override
  String get lessonNotStarted => 'Sin hacer';

  @override
  String get lessonDoneClean => 'Hecha sin errores';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hecha con $count errores',
      one: 'Hecha con 1 error',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'Lección terminada';

  @override
  String get lessonFinishedClean => 'Ni un solo error.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errores por el camino. Así es como se aprende.',
      one: 'Un error por el camino. Así es como se aprende.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'Siguiente lección: $title';
  }

  @override
  String get nextLesson => 'Siguiente lección';

  @override
  String stepOf(int step, int steps) {
    return 'Paso $step de $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return '$found de $wanted encontradas';
  }

  @override
  String get notThatSquare => 'Esa casilla no';

  @override
  String get lookAgainAtBoard => 'Vuelve a mirar el tablero.';

  @override
  String get showOneSquare => 'Mostrar una';

  @override
  String notWhatIsAsked(String move) {
    return '$move está permitida, pero no es lo que pide la lección.';
  }

  @override
  String notTheBestMove(String move) {
    return 'No es $move. Busca algo más fuerte.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '$move también es buena. La lección pensaba en $expected.';
  }

  @override
  String get notThatAnswer => 'Esa no';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count estrellas',
      one: 'Queda 1 estrella',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves jugadas, lo mínimo posible.',
      one: 'Una jugada, lo mínimo posible.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'Usaste $moves jugadas. Se puede hacer en $fewest.';
  }

  @override
  String get tryForFewer => 'Intentar con menos';

  @override
  String get winThis => 'Gánalo. La máquina se defiende lo mejor que puede.';

  @override
  String get holdThis => 'Aguanta las tablas. La máquina intenta ganar.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadas hasta ahora',
      one: '1 jugada hasta ahora',
      zero: 'Te toca',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'La máquina está pensando';

  @override
  String winSlips(String move) {
    return '$move deja escapar la victoria';
  }

  @override
  String drawSlips(String move) {
    return '$move pierde';
  }

  @override
  String slipAnswer(String reply) {
    return 'La respuesta es $reply. Tu jugada se deshace, así que prueba otra.';
  }

  @override
  String get slipStalemate =>
      'Eso es ahogado, solo tablas. Tu jugada se deshace, así que prueba otra.';

  @override
  String get slipDraw =>
      'Después de eso ya nadie puede ganar. Tu jugada se deshace, así que prueba otra.';

  @override
  String get engineSilent => 'La máquina no responde';

  @override
  String get engineSilentExplained => 'Puedes seguir con la lección y jugar este final más tarde.';

  @override
  String puzzleOf(int number, int total) {
    return 'Problema $number de $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Juegan las blancas',
      'other': 'Juegan las negras',
    });
    return '$_temp0. Encuentra la mejor jugada.';
  }

  @override
  String get puzzleKeepGoing => 'Correcto. ¿Qué viene ahora?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean de $total al primer intento',
      one: '1 de $total al primer intento',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'No se pudieron leer los problemas';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Caballo',
      'bishop': 'Alfil',
      'rook': 'Torre',
      'other': 'Dama',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'Problemas';

  @override
  String get puzzlesExplained =>
      'Posiciones de partidas reales en las que un bando puede ganar algo o salvar la partida.';

  @override
  String yourPuzzleRating(int rating) {
    return 'Tu puntuación en problemas: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'Tu puntuación en problemas: $rating. Todavía se está ajustando.';
  }

  @override
  String get puzzlesMixed => 'Problemas variados';

  @override
  String get puzzlesMixedExplained => 'De todo tipo, a la medida de tu nivel';

  @override
  String get puzzlesAgain => 'Los que fallaste';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas pendientes otra vez',
      one: '1 problema pendiente otra vez',
      zero: 'Nada pendiente ahora',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'Carrera de tres minutos';

  @override
  String get puzzleStormExplained => 'Tantos como puedas. Cada vez más difíciles.';

  @override
  String get puzzleStreak => 'Hasta el primer fallo';

  @override
  String get puzzleStreakExplained => 'Sin reloj, pero un error termina la racha.';

  @override
  String get puzzlesByTheme => 'Por tema';

  @override
  String get puzzlesByThemeExplained => 'Ataques dobles, clavadas, mates y finales';

  @override
  String get puzzlesByOpening => 'Por apertura';

  @override
  String get puzzlesByOpeningExplained => 'De partidas que empezaron con ella';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas',
      one: '1 problema',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'No hay nada que repetir ahora';

  @override
  String get noPuzzlesDueExplained =>
      'Un problema que fallas vuelve al día siguiente, y luego cada vez más tarde.';

  @override
  String get nextPuzzle => 'Siguiente problema';

  @override
  String get newRun => 'Nueva carrera';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return '$solved de $total resueltos';
  }

  @override
  String timeLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String get puzzleSolvedLate => 'Resuelto, pero no al primer intento';

  @override
  String puzzleRated(int rating) {
    return 'Este problema tiene $rating puntos.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'Tu puntuación en problemas es ahora $rating, sube $change.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'Tu puntuación en problemas es ahora $rating, baja $change.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'Tu puntuación en problemas sigue en $rating.';
  }

  @override
  String get puzzleComesBack => 'El problema vuelve mañana.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Los $count que fallaste vuelven mañana.',
      one: 'El que fallaste vuelve mañana.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'Ya fallaste este antes.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resueltos',
      one: '1 resuelto',
      zero: 'Cada problema resuelto cuenta.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seguidos',
      one: '1 seguido',
      zero: 'Un error termina la racha.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas resueltos',
      one: '1 problema resuelto',
      zero: 'Ninguno resuelto esta vez',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'Es tu mejor carrera hasta ahora.';

  @override
  String runBest(int best) {
    return 'Tu récord es $best.';
  }

  @override
  String get puzzlesDone => 'Ese era el último';

  @override
  String get endings => 'Finales';

  @override
  String get endingsExplained => 'Juégalos contra la máquina, que se defiende lo mejor que puede.';

  @override
  String endingsDone(int done, int total) {
    return '$done de $total hechos';
  }

  @override
  String get endingWin => 'Gánalo';

  @override
  String get endingDraw => 'Aguanta las tablas';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Ganado en $moves jugadas',
      one: 'Ganado en 1 jugada',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'Tablas conseguidas';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'Táctica',
      'mates': 'Mates',
      'attack': 'Ataques',
      'pawns': 'Peones',
      'other': 'Finales',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'Tomar lo que está gratis',
      'fork': 'Ataque doble',
      'pin': 'Clavada',
      'skewer': 'Enfilada',
      'discoveredAttack': 'Ataque a la descubierta',
      'discoveredCheck': 'Jaque a la descubierta',
      'doubleCheck': 'Jaque doble',
      'capturingDefender': 'Capturar al defensor',
      'deflection': 'Desviar a un defensor',
      'attraction': 'Atraer una pieza a una mala casilla',
      'interference': 'Cortar una línea de defensa',
      'clearance': 'Despejar el camino',
      'xRayAttack': 'Ataque a través de una pieza',
      'intermezzo': 'Jugada intermedia',
      'trappedPiece': 'Atrapar una pieza',
      'sacrifice': 'Sacrificio',
      'quietMove': 'Jugada tranquila',
      'defensiveMove': 'Encontrar la defensa',
      'mateIn1': 'Mate en una',
      'mateIn2': 'Mate en dos',
      'mateIn3': 'Mate en tres',
      'mateIn4': 'Mate en cuatro',
      'backRankMate': 'Mate del pasillo',
      'smotheredMate': 'Mate de la coz',
      'operaMate': 'Mate de la ópera',
      'anastasiaMate': 'Mate de Anastasia',
      'arabianMate': 'Mate árabe',
      'bodenMate': 'Mate de Boden',
      'hookMate': 'Mate del gancho',
      'epauletteMate': 'Mate de las charreteras',
      'dovetailMate': 'Mate de la cola de paloma',
      'swallowstailMate': 'Mate de la cola de golondrina',
      'pillsburysMate': 'Mate de Pillsbury',
      'morphysMate': 'Mate de Morphy',
      'doubleBishopMate': 'Mate de los dos alfiles',
      'blindSwineMate': 'Dos torres en séptima',
      'kingsideAttack': 'Ataque en el flanco de rey',
      'queensideAttack': 'Ataque en el flanco de dama',
      'exposedKing': 'El rey al descubierto',
      'attackingF2F7': 'Ataque a f2 o f7',
      'advancedPawn': 'Peón muy avanzado',
      'promotion': 'Coronación',
      'underPromotion': 'Coronar otra pieza',
      'enPassant': 'Al paso',
      'pawnEndgame': 'Finales de peones',
      'rookEndgame': 'Finales de torres',
      'queenEndgame': 'Finales de damas',
      'queenRookEndgame': 'Finales de dama y torre',
      'bishopEndgame': 'Finales de alfiles',
      'knightEndgame': 'Finales de caballos',
      'other': 'No queda ninguna buena jugada',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'La respuesta era $move. El problema vuelve mañana.';
  }

  @override
  String get puzzleStormMiss => 'Eso cuesta diez segundos.';

  @override
  String puzzleThemesWere(String themes) {
    return 'Temas: $themes.';
  }

  @override
  String get skip => 'Omitir';

  @override
  String get welcomeExplained =>
      'Aperturas, lecciones, problemas y partidas contra la máquina. Todo está en tu dispositivo y funciona sin conexión.';

  @override
  String get cannotRead => 'No se pudo leer algo';

  @override
  String get cannotReadExplained =>
      'No se abrieron tu progreso o las lecciones. No se ha borrado nada. Prueba otra vez y, si no funciona, cierra la app y ábrela de nuevo.';

  @override
  String playItAgain(String move) {
    return 'Tu jugada $move no se comprobó y no cuenta. Hazla otra vez o prueba otra.';
  }

  @override
  String get howMuchChess => '¿Cuánto ajedrez sabes?';

  @override
  String get experienceNone => 'Estoy empezando con el ajedrez';

  @override
  String get experienceNoneAbout => 'Empieza por cómo se mueven las piezas.';

  @override
  String get experienceRules => 'Conozco las reglas';

  @override
  String get experienceRulesAbout => 'Juego de vez en cuando.';

  @override
  String get experienceClub => 'Juego a menudo';

  @override
  String get experienceClubAbout => 'Conozco algunas aperturas y tácticas comunes.';

  @override
  String get experienceAdvanced => 'Juego torneos';

  @override
  String get experienceAdvancedAbout => 'Busco profundizar.';

  @override
  String get whatDoYouWant => '¿Qué es lo que más quieres?';

  @override
  String get goalAll => 'Un poco de todo';

  @override
  String get goalAllAbout => 'Aperturas, lecciones y problemas por turnos.';

  @override
  String get goalOpenings => 'Aprender aperturas';

  @override
  String get goalOpeningsAbout => 'Una línea nueva casi todos los días.';

  @override
  String get goalSkills => 'Jugar mejor';

  @override
  String get goalSkillsAbout => 'Táctica, planes y finales antes que aperturas.';

  @override
  String get howLongEachDay => '¿Cuánto quieres practicar cada día?';

  @override
  String get howLongEachDayAbout =>
      'Un poco cada día es mejor que mucho una vez por semana. Puedes cambiarlo cuando quieras.';

  @override
  String minutesADay(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get threeOpenings => 'Tres aperturas para cada partida';

  @override
  String get threeOpeningsAbout =>
      'Te van bien para empezar. Cambia la que quieras, ahora o más tarde.';

  @override
  String get asWhite => 'Con blancas';

  @override
  String get againstE4 => 'Con negras contra 1. e4';

  @override
  String get againstD4 => 'Con negras contra 1. d4';

  @override
  String get learnThese => 'Aprender estas';

  @override
  String get findYourLevel => 'Descubre tu nivel';

  @override
  String get findYourLevelAbout =>
      'Doce problemas que se hacen más difíciles o más fáciles según tus respuestas. Deciden con qué lecciones, problemas y rivales empiezas. Lleva unos cinco minutos.';

  @override
  String get findYourLevelShort => 'Doce problemas, unos cinco minutos';

  @override
  String solveTwelve(int count) {
    return 'Resolver $count problemas';
  }

  @override
  String get withoutTheTest => 'Empezar sin la prueba';

  @override
  String get iDoNotKnow => 'No lo sé';

  @override
  String get testGoesOn => 'Vamos con el siguiente.';

  @override
  String levelFound(int rating) {
    return 'Tu puntuación en problemas es de unos $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'Tus lecciones y problemas empiezan ahí. Contra la máquina, el nivel $level debería irte bien.';
  }

  @override
  String get startWithOneLesson => 'Empieza con una lección';

  @override
  String get firstLessonExplained => 'Lleva unos minutos, y las piezas las mueves tú.';

  @override
  String get stepLesson => 'Hacer una lección';

  @override
  String get stepLessonDone => 'Lección terminada';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resolver $count problemas',
      one: 'Resolver 1 problema',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'Problemas resueltos';

  @override
  String get tabAnalyse => 'Analizar';

  @override
  String get newAnalysis => 'Empezar desde la primera jugada';

  @override
  String get setUpPosition => 'Montar una posición';

  @override
  String get setUpPositionAbout => 'Pon las piezas donde quieras';

  @override
  String get pasteGame => 'Pegar una partida o una posición';

  @override
  String get pasteGameAbout => 'PGN y FEN, de cualquier app de ajedrez';

  @override
  String get yourAnalyses => 'Tus análisis';

  @override
  String get noAnalyses =>
      'Examina cualquier posición con el motor y las estadísticas. Lo que pruebes se guarda aquí.';

  @override
  String get anAnalysis => 'Análisis';

  @override
  String get panelMoves => 'Jugadas';

  @override
  String get panelEngine => 'Motor';

  @override
  String get panelOpenings => 'Aperturas';

  @override
  String get noMovesYet =>
      'Haz jugadas en el tablero. Si vuelves atrás y haces otra, se crea una variante.';

  @override
  String editMove(String move) {
    return 'Comentar $move';
  }

  @override
  String get comment => 'Comentario';

  @override
  String get moveSign => 'Signo';

  @override
  String get noSign => 'Ninguno';

  @override
  String get save => 'Guardar';

  @override
  String get makeMainLine => 'Convertir en línea principal';

  @override
  String get deleteFromHere => 'Borrar desde aquí';

  @override
  String get moreActions => 'Más';

  @override
  String get renameAnalysis => 'Cambiar nombre';

  @override
  String get nameOfAnalysis => 'Nombre';

  @override
  String get copyPosition => 'Copiar la posición';

  @override
  String get copyMoves => 'Copiar las jugadas';

  @override
  String get copied => 'Copiado';

  @override
  String get deleteAnalysis => 'Borrar este análisis';

  @override
  String get deleteAnalysisQuestion => '¿Borrar este análisis con todas sus jugadas?';

  @override
  String get analysisUnreadable => 'Este análisis ya no se puede leer. ¿Borrarlo?';

  @override
  String get delete => 'Borrar';

  @override
  String engineThinks(int depth) {
    return 'Pensando, profundidad $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'Profundidad $depth';
  }

  @override
  String get engineStarts => 'Iniciando';

  @override
  String get engineOff => 'Apagado';

  @override
  String get engineStuck => 'No responde.';

  @override
  String get goDeeper => 'Analizar más a fondo';

  @override
  String get linesShown => 'Líneas';

  @override
  String get showThreat => 'Mostrar qué amenaza el otro bando';

  @override
  String get evalEqual => 'Más o menos igualado';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Las blancas', 'other': 'Las negras'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'están algo mejor',
      'clearly': 'están claramente mejor',
      'other': 'van ganando',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Las blancas dan',
      'other': 'Las negras dan',
    });
    return '$_temp0 mate en $count';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Ganan las blancas',
      'other': 'Ganan las negras',
    });
    return '$_temp0';
  }

  @override
  String get evalDraw => 'Tablas';

  @override
  String get evalExact => 'Con tan pocas piezas el resultado es seguro.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Ganaron las blancas',
      'other': 'Ganaron las negras',
    });
    return 'Jaque mate. $_temp0.';
  }

  @override
  String get gameOverDraw => 'La partida terminó en tablas.';

  @override
  String get allPlayers => 'Todos los jugadores';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'Jugadores de menos de 1200',
      'from1200': 'Jugadores de 1200 a 1599',
      'from1600': 'Jugadores de 1600 a 1999',
      'other': 'Jugadores desde 2000',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'Partidas de quién';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString partidas',
      one: '1 partida',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'Ganaron las blancas $white%, tablas $draws%, ganaron las negras $black%';
  }

  @override
  String get gamesRunOut => 'Muy pocas partidas llegan a esta posición. El motor sugiere:';

  @override
  String get inYourOwnLines => 'En tus propias líneas';

  @override
  String inYourOpening(String course) {
    return 'En tu curso: $course';
  }

  @override
  String get noGamesForSetup =>
      'No hay estadísticas para las posiciones que montas. El motor sugiere:';

  @override
  String get analyseThis => 'Analizar';

  @override
  String get whoMoves => 'Quién juega';

  @override
  String get mayCastle => 'Aún pueden enrocar';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Blancas', 'other': 'Negras'});
    return '$_temp0, enroque corto';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Blancas', 'other': 'Negras'});
    return '$_temp0, enroque largo';
  }

  @override
  String get firstPosition => 'Posición inicial';

  @override
  String get clearBoard => 'Tablero vacío';

  @override
  String get eraser => 'Quitar piezas';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'Peón blanco',
      'knight': 'Caballo blanco',
      'bishop': 'Alfil blanco',
      'rook': 'Torre blanca',
      'queen': 'Dama blanca',
      'other': 'Rey blanco',
    });
    String _temp1 = intl.Intl.selectLogic(role, {
      'pawn': 'Peón negro',
      'knight': 'Caballo negro',
      'bishop': 'Alfil negro',
      'rook': 'Torre negra',
      'queen': 'Dama negra',
      'other': 'Rey negro',
    });
    String _temp2 = intl.Intl.selectLogic(side, {'white': '$_temp0', 'other': '$_temp1'});
    return '$_temp2';
  }

  @override
  String get analysePosition => 'Analizar esta posición';

  @override
  String get setupNeedsKings => 'Cada bando necesita un rey.';

  @override
  String get setupPawns => 'No puede haber peones en la primera ni en la última fila.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Las blancas están en jaque, así que les toca jugar.',
      'other': 'Las negras están en jaque, así que les toca jugar.',
    });
    return '$_temp0';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Las blancas tienen',
      'other': 'Las negras tienen',
    });
    return '$_temp0 más de ocho peones.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Las blancas tienen',
      'other': 'Las negras tienen',
    });
    return '$_temp0 más piezas de las que permite una partida. Cada dama, torre, alfil o caballo de más fue antes un peón, así que quita un peón por cada uno.';
  }

  @override
  String get setupOver => 'La partida ya terminó en esta posición.';

  @override
  String get setupImpossible => 'Esta posición no puede darse en una partida.';

  @override
  String get pasteFromClipboard => 'Pegar';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'Abrir';

  @override
  String get readingText => 'Leyendo';

  @override
  String get cannotReadGame => 'No se pudo leer ninguna partida ni posición en este texto.';

  @override
  String get partlyRead => 'Algunas jugadas no encajaban y se omitieron.';

  @override
  String severalGames(int count) {
    return '$count partidas. Elige una.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '$white contra $black';
  }

  @override
  String gameNumber(int number) {
    return 'Partida $number';
  }

  @override
  String get underOnePercent => 'menos del 1%';

  @override
  String get newAnalysisAbout => 'Un tablero limpio para cualquier apertura';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'El dispositivo está muy caliente, así que el motor va despacio.',
      'warm': 'El dispositivo está caliente, así que el motor va despacio.',
      'saving': 'El dispositivo está ahorrando energía, así que el motor va despacio.',
      'busy': 'El dispositivo está ocupado, así que el motor va despacio.',
      'other': 'Queda poca batería, así que el motor va despacio.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Tus líneas con blancas',
      'other': 'Tus líneas con negras',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout => 'Líneas que añadiste tú. Vuelven para repaso como todas las demás.';

  @override
  String get learnMoves => 'Aprender estas jugadas';

  @override
  String get whichLines => 'Qué jugadas';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Las $count líneas',
      one: 'La línea completa',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts =>
      'Cuando tienes dos jugadas en una posición, solo se aprende la primera.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'de las blancas',
      'other': 'de las negras',
    });
    return 'No hay ninguna jugada $_temp0 en ella.';
  }

  @override
  String get nameOfLine => 'Nombre de la línea';

  @override
  String get addToMyLines => 'Añadir a mis líneas';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas añadidas. Las encuentras en Aperturas.',
      one: '1 línea añadida. La encuentras en Aperturas.',
      zero: 'Ya tienes estas líneas.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea =>
      'Esta línea la añadiste tú. Mira primero las jugadas y luego hazlas de memoria.';

  @override
  String get ownMove => 'Esta jugada la elegiste tú.';

  @override
  String get endOfLine => 'Esa es toda la línea';

  @override
  String get deleteLine => 'Borrar esta línea';

  @override
  String get deleteLineQuestion =>
      '¿Borrar esta línea? Las jugadas compartidas con otras líneas se siguen repasando.';

  @override
  String get upToHere => 'Hasta la jugada del tablero';

  @override
  String get yourLine => 'Tu línea';

  @override
  String branchesAfter(String move) {
    return 'Se separa después de $move';
  }

  @override
  String lineOptions(String title) {
    return '$title, opciones';
  }

  @override
  String get learnThisLine => 'Aprender esta línea';

  @override
  String coverageNow(int percent) {
    return 'Tienes respuesta para el $percent% de lo que se juega en las cinco primeras jugadas.';
  }

  @override
  String coverageLater(int percent) {
    return 'Cuando sepas todas las líneas de tus aperturas, será el $percent%.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Tus respuestas con blancas',
      'other': 'Tus respuestas con negras',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'Contado en las partidas de $players.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'jugadores de menos de 1200',
      'from1200': 'jugadores de 1200 a 1599',
      'from1600': 'jugadores de 1600 a 1999',
      'from2000': 'jugadores desde 2000',
      'other': 'jugadores de todos los niveles',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'Donde aún no tienes respuesta';

  @override
  String get gapsNone => 'Tienes respuesta para casi todo lo que se juega aquí.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent partidas de cada 100',
      one: '1 partida de cada 100',
      zero: 'Menos de 1 partida de cada 100',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count aperturas',
      one: '1. e4 e5: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 y otras respuestas: $count aperturas',
      one: '1. e4 y otras respuestas: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count aperturas',
      one: '1. d4: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Otras primeras jugadas: $count aperturas',
      one: 'Otras primeras jugadas: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contra 1. e4: $count aperturas',
      one: 'Contra 1. e4: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contra 1. e4, la Siciliana: $count aperturas',
      one: 'Contra 1. e4, la Siciliana: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contra 1. d4: $count aperturas',
      one: 'Contra 1. d4: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contra otras primeras jugadas: $count aperturas',
      one: 'Contra otras primeras jugadas: 1 apertura',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'Problemas de esta apertura';

  @override
  String get moveHere => 'La pieza que elegiste puede ir aquí';

  @override
  String squareEmpty(String square) {
    return '$square, vacía';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece de $from a $to';
  }

  @override
  String get typeMove => 'Escribir una jugada';

  @override
  String get typeSquare => 'Escribir una casilla';

  @override
  String get typeMoveHow => 'Escríbela como prefieras: Nf3, e2e4, caballo f3, O-O.';

  @override
  String get typeSquareHow => 'Una letra de la a a la h y un número del 1 al 8, como e4.';

  @override
  String get typedNoMove => 'Eso no es una jugada posible aquí, o puede hacerla más de una pieza.';

  @override
  String get typedNoSquare => 'Eso no es una casilla.';

  @override
  String get playIt => 'Jugarla';

  @override
  String get tapIt => 'Elegirla';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'peón',
      'knight': 'caballo',
      'bishop': 'alfil',
      'rook': 'torre',
      'queen': 'dama',
      'other': 'rey',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, marcada';
  }

  @override
  String squareStar(String square) {
    return '$square, con una estrella';
  }

  @override
  String get settingsLearning => 'Aprendizaje';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, $minutes al día';
  }

  @override
  String get settingsOpenings => 'Aperturas que estudias';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aperturas',
      one: '1 apertura',
      zero: 'Ninguna elegida',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'Tablero y aspecto';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get languageOfPhone => 'El idioma del teléfono';

  @override
  String get languageMoves =>
      'Las jugadas se escriben igual en todos los idiomas: K es el rey, Q la dama, R la torre, B el alfil y N el caballo.';

  @override
  String get settingsSound => 'Sonido y escritura';

  @override
  String get settingsAbout => 'Acerca de Tabiya';

  @override
  String get boardColour => 'Tablero';

  @override
  String get boardSlate => 'Pizarra';

  @override
  String get boardGreen => 'Verde';

  @override
  String get boardWood => 'Madera';

  @override
  String get boardGrey => 'Gris';

  @override
  String get pieceSet => 'Piezas';

  @override
  String get piecesCburnett => 'Clásicas';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'Redondas';

  @override
  String get piecesFantasy => 'Fantasía';

  @override
  String get moveSpeed => 'Velocidad de las piezas';

  @override
  String get speedStill => 'Al instante';

  @override
  String get speedFast => 'Rápida';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedSlow => 'Lenta';

  @override
  String get showCoordinates => 'Letras y números en el tablero';

  @override
  String get appTheme => 'Claro u oscuro';

  @override
  String get themeSystem => 'Como el dispositivo';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get playSounds => 'Sonidos';

  @override
  String get playSoundsAbout =>
      'Jugadas, capturas y jaques. En silencio cuando el dispositivo lo está.';

  @override
  String get vibrateSetting => 'Vibración';

  @override
  String get vibrateAbout => 'Un toque suave en cada jugada, uno más fuerte en un error.';

  @override
  String get typeMovesSetting => 'Escribir jugadas';

  @override
  String get typeMovesAbout =>
      'Muestra un botón de teclado en cada tablero. Con un lector de pantalla siempre está.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {
      'true': 'Sonidos activados',
      'other': 'Sonidos desactivados',
    });
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'vibración activada',
      'other': 'vibración desactivada',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya enseña ajedrez sin conexión, sin cuenta y sin publicidad. No envía a nadie nada de lo que haces.';

  @override
  String get aboutFree =>
      'Es software libre bajo la Licencia Pública General de GNU, versión 3. Puedes usarlo, estudiarlo, cambiarlo y compartirlo.';

  @override
  String versionNumber(String version) {
    return 'Versión $version';
  }

  @override
  String get yourProgress => 'Tu progreso';

  @override
  String get progressOpenings => 'Aperturas en tu memoria';

  @override
  String get progressOpeningsAbout => 'Lo bien que sabes las jugadas de cada apertura.';

  @override
  String get memoryUnseen => 'Sin aprender';

  @override
  String get memoryLearning => 'Nueva';

  @override
  String get memoryFamiliar => 'Conocida';

  @override
  String get memorySolid => 'Dominada';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening: $solid jugadas dominadas, $familiar conocidas, $learning nuevas, $unseen sin aprender';
  }

  @override
  String movesKnown(int known, int all) {
    return '$known de $all jugadas';
  }

  @override
  String get progressReviews => 'Próximos repasos';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toca repasar $count jugadas en los próximos siete días.',
      one: 'Toca repasar 1 jugada en los próximos siete días.',
      zero: 'No toca nada en los próximos siete días.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jugadas',
      one: '1 jugada',
      zero: 'ninguna jugada',
    );
    return '$day: $_temp0';
  }

  @override
  String get progressGames => 'Contra la máquina';

  @override
  String get progressPuzzles => 'Problemas';

  @override
  String ratingFrom(int before, String date) {
    return '$before el $date';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name: de $before el $date a $now';
  }

  @override
  String get progressWeak => 'Temas que mejorar';

  @override
  String get progressWeakAbout => 'Se te dan peor que los demás problemas.';

  @override
  String themeSolved(int solved, int tried) {
    return '$solved de $tried resueltos';
  }

  @override
  String get progressMilestones => 'Metas en tu camino';

  @override
  String get milestoneFirstLine => 'Primera línea aprendida de memoria';

  @override
  String get milestoneFirstLesson => 'Primera lección';

  @override
  String milestoneGroup(String group) {
    return 'Todas las lecciones: $group';
  }

  @override
  String milestoneOpening(String opening) {
    return '$opening, al completo';
  }

  @override
  String milestoneLevel(int level) {
    return 'Nivel $level superado';
  }

  @override
  String milestonePuzzles(int count) {
    return '$count problemas resueltos';
  }

  @override
  String milestoneDays(int count) {
    return '$count días de práctica';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done de $total';
  }

  @override
  String milestonesAll(int count) {
    return 'Ver las $count';
  }

  @override
  String get nextStations => 'Siguientes';

  @override
  String get reminders => 'Recordatorios';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'Hacia las $time', 'other': 'Desactivados'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'Recordarme repasar';

  @override
  String get remindMeAbout =>
      'Los días en que tengas jugadas pendientes. Si no practicas, se detiene a las dos semanas.';

  @override
  String get remindAt => 'Hacia qué hora';

  @override
  String get remindersRefused =>
      'Tu dispositivo no deja que Tabiya muestre notificaciones. Puedes permitirlas en sus ajustes.';

  @override
  String get openPhoneSettings => 'Abrir los ajustes del dispositivo';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Te esperan $count jugadas',
      one: 'Te espera 1 jugada',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Un repaso lleva unos $minutes minutos.',
      one: 'Un repaso lleva cerca de un minuto.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'Este es el último recordatorio hasta que vuelvas a abrir Tabiya.';

  @override
  String get yourData => 'Tus datos';

  @override
  String get yourDataAbout =>
      'Lo que aprendes se guarda en este dispositivo, y Tabiya no lo envía a ningún sitio. Guarda una copia de vez en cuando y antes de cambiar de dispositivo.';

  @override
  String get yourDataInBackup =>
      'Si tu dispositivo hace copias en iCloud o en otro equipo, esa copia también lo incluye.';

  @override
  String get yourDataNow => 'Guardar o recuperar una copia';

  @override
  String get saveCopy => 'Guardar una copia';

  @override
  String get saveCopyAbout =>
      'Un archivo con todo tu progreso, partidas y ajustes. Tú eliges dónde va.';

  @override
  String get restoreCopy => 'Recuperar una copia';

  @override
  String get restoreCopyAbout => 'Elige un archivo que guardaste antes.';

  @override
  String get copySaved => 'Tu copia está guardada.';

  @override
  String get copyRestored => 'Tu copia se ha recuperado.';

  @override
  String get copyIsOther => 'Este archivo no es una copia de Tabiya.';

  @override
  String get copyIsDamaged => 'Esta copia está dañada y no se puede usar. No se ha cambiado nada.';

  @override
  String get copyIsNewer =>
      'Esta copia es de una versión más reciente de Tabiya. Actualiza primero la app.';

  @override
  String get copyFailed =>
      'No funcionó. Comprueba que haya espacio libre suficiente y prueba otra vez. No se ha cambiado nada.';

  @override
  String get restoreQuestion => '¿Recuperar esta copia?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines líneas',
      one: '1 línea',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons lecciones',
      one: '1 lección',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles problemas resueltos',
      one: '1 problema resuelto',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games partidas terminadas',
      one: '1 partida terminada',
    );
    return 'Contiene $_temp0, $_temp1, $_temp2 y $_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'Última práctica: $date.';
  }

  @override
  String get restoreWarning =>
      'Sustituye todo lo que hay en este dispositivo, incluidos tus ajustes.';

  @override
  String get replace => 'Recuperar';

  @override
  String sourceAt(String address) {
    return 'El código fuente de esta versión está en $address';
  }

  @override
  String get otherReplies => 'Otras respuestas';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas más por aprender',
      one: '1 respuesta más por aprender',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'Todas las demás respuestas aprendidas';

  @override
  String get otherRepliesAbout =>
      'Qué más puede jugar tu rival en esta línea, y tu mejor respuesta. Las respuestas aprendidas vuelven en repasos y cuestionarios.';

  @override
  String get learnNextReply => 'Aprender la siguiente';

  @override
  String replyTitle(String move) {
    return '¿Y si $move?';
  }

  @override
  String replyAfterMove(String move) {
    return 'Después de $move';
  }

  @override
  String get replyAtStart => 'En la primera jugada';

  @override
  String replyInThisLine(String move) {
    return 'Esta línea responde a $move.';
  }

  @override
  String replyShare(int percent) {
    return 'Lo juega el $percent%';
  }

  @override
  String get replyRare => 'Poco jugada';

  @override
  String get replyBest => 'Favorita del motor';

  @override
  String get replyMistake => 'Error';

  @override
  String get replyBlunder => 'Error grave';

  @override
  String get replyFalls => 'Cae en una celada';

  @override
  String get replyTraps => 'Tiende una celada';

  @override
  String replyTaught(String line) {
    return 'Tiene línea propia: $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return '$percent de cada 100 jugadores eligen esta jugada.';
  }

  @override
  String get replyIdeaRare => 'Pocos jugadores eligen esta jugada.';

  @override
  String get replyIdeaBest => 'Es la primera opción del motor.';

  @override
  String get replyIdeaMistake => 'Es un error, y ahora verás por qué.';

  @override
  String get replyIdeaFalls => 'Toma algo que solo parece gratis.';

  @override
  String get replyIdeaTraps => 'Aquí la respuesta natural sale mal, así que ten cuidado.';

  @override
  String get replyIdeaSound => 'Es una jugada sólida, así que ten lista una respuesta.';

  @override
  String replyNot(String move, String text) {
    return '$move no. $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'Al final de esta línea: $evaluation.';
  }

  @override
  String get replyMates => 'Termina en jaque mate.';

  @override
  String get factSame => 'La misma jugada que en la línea que conoces.';

  @override
  String get factTakesBack => 'Retoma.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'el peón',
      'knight': 'el caballo',
      'bishop': 'el alfil',
      'rook': 'la torre',
      'queen': 'la dama',
      'other': 'el rey',
    });
    return 'Toma $_temp0 de $square.';
  }

  @override
  String get factCheck => 'Da jaque.';

  @override
  String get factCastles => 'Pone el rey a salvo y una torre en juego.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'la dama', 'other': 'el rey'});
    return 'Clava $_temp0 de $square contra $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    return 'Ataca $_temp0 de $square.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    return 'Protege $_temp0 de $square.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    return 'Saca del peligro $_temp0.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'el peón',
      'knight': 'el caballo',
      'bishop': 'el alfil',
      'rook': 'la torre',
      'queen': 'la dama',
      'other': 'el rey',
    });
    return 'Pone en juego $_temp0.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'al peón',
      'knight': 'al caballo',
      'bishop': 'al alfil',
      'rook': 'a la torre',
      'queen': 'a la dama',
      'other': 'al rey',
    });
    return 'Hace espacio $_temp0 de $square.';
  }

  @override
  String factCentre(String square) {
    return 'Lucha por $square en el centro.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aprender $count respuestas más',
      one: 'Aprender 1 respuesta más',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'Otras respuestas aprendidas';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Las blancas se salieron',
      'other': 'Las negras se salieron',
    });
    return '$_temp0 de tu línea con $move. Puedes aprender la respuesta.';
  }

  @override
  String get learnReply => 'Aprender la respuesta';

  @override
  String get unsoundNote =>
      'Para ser sinceros: contra las mejores respuestas, este gambito pierde. Gana partidas porque esas respuestas son difíciles de encontrar.';

  @override
  String get unsoundTag => 'El motor no se fía';
}
