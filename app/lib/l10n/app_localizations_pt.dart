// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class StringsPt extends Strings {
  StringsPt([String locale = 'pt']) : super(locale);

  @override
  String get close => 'Fechar';

  @override
  String get tabToday => 'Hoje';

  @override
  String get tabOpenings => 'Aberturas';

  @override
  String get openingsUnreadable =>
      'Não foi possível ler as aberturas. Reinstale o app para corrigir.';

  @override
  String get whenYouPlayWhite => 'Quando você joga de brancas';

  @override
  String get whenYouPlayBlack => 'Quando você joga de pretas';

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
    return '$learned de $total variantes aprendidas';
  }

  @override
  String get learnFirstLine => 'Aprender a primeira variante';

  @override
  String get learnNextLine => 'Aprender a próxima variante';

  @override
  String get tierStarter => 'Variante inicial';

  @override
  String get tierClub => 'Variante de clube';

  @override
  String get tierAdvanced => 'Variante avançada';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, desvia após $move';
  }

  @override
  String get lineLearned => 'Aprendida';

  @override
  String moveOf(int number, int total) {
    return 'Lance $number de $total';
  }

  @override
  String get chessBoard => 'Tabuleiro de xadrez';

  @override
  String get theIdea => 'A ideia';

  @override
  String get start => 'Começar';

  @override
  String get whatNextInGame => 'O que fazer depois na partida';

  @override
  String get threatsFirst =>
      'Veja sempre primeiro o que o lance do adversário ataca. O plano pode esperar.';

  @override
  String get allFromMemory => 'Você jogou todos os lances de memória.';

  @override
  String someFromMemory(int clean, int total) {
    return 'Você jogou $clean de $total lances sem ajuda. Os outros voltam mais cedo.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move é bom, mas não nesta variante';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason Encontre o lance desta variante.';
  }

  @override
  String isAMistake(String move) {
    return '$move é um erro aqui';
  }

  @override
  String theMoveIs(String move) {
    return 'O lance é $move';
  }

  @override
  String get notThatMove => 'Não é esse lance';

  @override
  String get tryAgain => 'Pense no que o último lance mudou e tente de novo.';

  @override
  String playMove(String move) {
    return 'Jogue $move';
  }

  @override
  String get watchOpeningMoves => 'Veja os lances da abertura';

  @override
  String rightMove(String move) {
    return 'Certo: $move';
  }

  @override
  String get whereDoesPieceGo => 'Para onde vai a peça marcada?';

  @override
  String get yourMove => 'Sua vez';

  @override
  String whitePlayed(String move) {
    return 'As brancas jogaram $move.';
  }

  @override
  String blackPlayed(String move) {
    return 'As pretas jogaram $move.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'Seu último lance, $move: $reason';
  }

  @override
  String get playFromStart => 'Jogue a variante desde o início.';

  @override
  String get showThePiece => 'Mostrar a peça';

  @override
  String get showTheMove => 'Mostrar o lance';

  @override
  String get practiseAgain => 'Praticar de novo';

  @override
  String get finish => 'Concluir';

  @override
  String get continueAction => 'Continuar';

  @override
  String get settings => 'Ajustes';

  @override
  String get startWithOneLine => 'Comece com uma variante';

  @override
  String get firstDayExplained =>
      'Aprenda alguns lances hoje. Eles voltam para revisão pouco antes de você esquecer.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Cerca de $minutes minutos hoje',
      one: 'Cerca de $minutes minuto hoje',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'Você pode parar quando quiser e continuar depois.';

  @override
  String get doneForToday => 'Por hoje é só';

  @override
  String get doneExplained =>
      'Seus lances voltam quando for hora de revê-los. Você sempre pode aprender mais em Aberturas.';

  @override
  String get startSession => 'Começar';

  @override
  String get continueSession => 'Continuar';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Revisar $count lances',
      one: 'Revisar $count lance',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'Nada mais para revisar';

  @override
  String get stepNewLine => 'Aprender uma variante';

  @override
  String get stepNewLineDone => 'Variante nova aprendida';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Responder $count perguntas',
      one: 'Responder $count pergunta',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'Quiz concluído';

  @override
  String courseAndLine(String course, String line) {
    return '$course: $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias de prática',
      one: '1 dia de prática',
      zero: 'Pratique hoje para iniciar uma sequência',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'Dois dias de folga por semana não a interrompem.';

  @override
  String get practise => 'Praticar';

  @override
  String get quickQuiz => 'Quiz rápido';

  @override
  String get quickQuizExplained => 'Dez perguntas variadas sobre suas variantes';

  @override
  String get speedRun => 'Contra o relógio';

  @override
  String get speedRunExplained => 'Um minuto, acaba no primeiro erro';

  @override
  String speedRunBest(int count) {
    return 'Um minuto, acaba no primeiro erro. Seu recorde: $count';
  }

  @override
  String get weeklyExam => 'Prova semanal';

  @override
  String get weeklyExamExplained => 'Vinte perguntas sobre tudo o que você sabe';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'De novo em $days dias',
      one: 'De novo amanhã',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'Aberturas que estou aprendendo';

  @override
  String get chooseOpeningsExplained =>
      'As variantes novas vêm delas. Uma de brancas, uma contra 1. e4 e uma contra 1. d4 cobrem qualquer partida.';

  @override
  String get learning => 'Aprendendo';

  @override
  String get addOpening => 'Aprender esta abertura';

  @override
  String get removeOpening => 'Parar de sugerir esta abertura';

  @override
  String get searchOpenings => 'Buscar em todas as aberturas';

  @override
  String get searchHint => 'Nome, código ou lances';

  @override
  String get clearSearch => 'Limpar';

  @override
  String get noOpeningFound =>
      'Nenhuma abertura encontrada. Tente parte do nome, um código como C50 ou lances como e4 e5.';

  @override
  String openingCount(int count) {
    return 'Todas as $count aberturas com nome';
  }

  @override
  String get back => 'Voltar um lance';

  @override
  String get forward => 'Avançar um lance';

  @override
  String get whatPeoplePlay => 'O que se joga aqui';

  @override
  String get noStatistics => 'Poucas partidas chegam a esta posição para dizer.';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return 'Aprenda no curso $course';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Revisar $count lances',
      one: 'Revisar $count lance',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'Fazer um quiz';

  @override
  String get fromMemory => 'Jogar de memória';

  @override
  String get learnAgain => 'Aprender de novo';

  @override
  String get punishLine => 'Punir um erro';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas ameaçam',
      'other': 'As pretas ameaçam',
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
      other: '$move permite $reply e mate em $count.',
      one: '$move permite $reply, que é xeque-mate.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'Esse também é um bom lance. Encontre o desta variante.';

  @override
  String lookAgain(String move) {
    return 'Vamos olhar $move de novo';
  }

  @override
  String questionOf(int number, int total) {
    return 'Pergunta $number de $total';
  }

  @override
  String get askFindMove => 'O que você joga?';

  @override
  String get askCompleteLine => 'Jogue o resto da variante';

  @override
  String get askBlindfold => 'Acompanhe os lances de cabeça e depois jogue o seu';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas erraram',
      'other': 'As pretas erraram',
    });
    return '$_temp0. Puna o erro';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'as brancas ameaçam',
      'other': 'as pretas ameaçam',
    });
    return 'O que $_temp0?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'as brancas fariam',
      'other': 'as pretas fariam',
    });
    return 'Jogue o lance que $_temp0 em seguida.';
  }

  @override
  String askWhy(String move) {
    return 'Por que $move?';
  }

  @override
  String get askName => 'Que abertura é esta?';

  @override
  String get askPlan => 'Qual é o seu plano aqui?';

  @override
  String get askStructure => 'Que variante termina com estes peões?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Falta o seu cavalo',
      'bishop': 'Falta o seu bispo',
      'rook': 'Falta a sua torre',
      'other': 'Falta a sua dama',
    });
    return '$_temp0. Onde é o lugar dessa peça?';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'Essa peça começou em $square. Toque na casa dela em $line.';
  }

  @override
  String askVerdict(String move) {
    return '$move é bom aqui?';
  }

  @override
  String get askOrder => 'Você quer jogar os dois lances. Qual vem primeiro?';

  @override
  String get goodMove => 'Bom lance';

  @override
  String get mistake => 'Erro';

  @override
  String get correct => 'Certo';

  @override
  String get incorrect => 'Não é bem isso';

  @override
  String theAnswerIs(String answer) {
    return 'A resposta é $answer.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'A ameaça é $move. $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move é bom. $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move é um erro aqui. $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return '$move vem primeiro. $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'O lugar é $square. $reason';
  }

  @override
  String alsoGood(String move) {
    return '$move também é bom, mas sua variante joga outro lance.';
  }

  @override
  String get next => 'Próximo';

  @override
  String get seeResult => 'Ver o resultado';

  @override
  String quizResult(int correct, int total) {
    return '$correct de $total certas';
  }

  @override
  String get allRight => 'Todas as respostas certas.';

  @override
  String get worthAnotherLook => 'Vale rever';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erros',
      one: '$count erro',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'Por tipo de pergunta';

  @override
  String scoreOf(int correct, int total) {
    return '$correct de $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lances encontrados',
      one: '1 lance encontrado',
      zero: 'Nenhum lance desta vez',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'Sua melhor marca até agora é $count.';
  }

  @override
  String get speedNewBest => 'Esse é o seu novo recorde.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'Achar o lance',
      'completeLine': 'Completar a variante',
      'why': 'Por que este lance',
      'nameOpening': 'Dizer a abertura',
      'plan': 'Achar o plano',
      'punish': 'Punir o erro',
      'threat': 'Ver a ameaça',
      'structure': 'Conhecer os peões',
      'pieceHome': 'Colocar a peça',
      'goodOrBad': 'Bom ou ruim',
      'moveOrder': 'Ordem dos lances',
      'other': 'Às cegas',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'Quanto você quer lembrar';

  @override
  String get recallExplained =>
      'Uma meta mais alta significa mais revisões e menos lances esquecidos.';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'Menos revisões';

  @override
  String get recallNormal => 'Recomendado';

  @override
  String get recallHigh => 'Mais revisões';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get helpAndContact => 'Ajuda e contato';

  @override
  String get opensInBrowser => 'Abre no navegador';

  @override
  String pageNotOpened(String address) {
    return 'Não foi possível abrir esta página. O endereço é $address';
  }

  @override
  String get licences => 'Licenças e créditos';

  @override
  String get tabPlay => 'Jogar';

  @override
  String levelNumber(int number) {
    return 'Nível $number';
  }

  @override
  String levelRating(int rating) {
    return 'Cerca de $rating pontos.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'Comete erros de iniciante, e muitos.',
      'casual': 'Vê ameaças simples e deixa passar outras, como as pessoas.',
      'club': 'Joga como um jogador de clube, com erros e tudo.',
      'held': 'Um motor com força reduzida. Pune a maioria dos erros.',
      'other': 'O motor sem nenhuma limitação, pensando pouco.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'Você já venceu este nível com o treinador.';

  @override
  String get beaten => 'Você já venceu este nível.';

  @override
  String get youPlay => 'Suas peças';

  @override
  String get playWhite => 'Brancas';

  @override
  String get playBlack => 'Pretas';

  @override
  String get playEither => 'Tanto faz';

  @override
  String get helpTitle => 'Ajuda';

  @override
  String get withCoach => 'Com treinador';

  @override
  String get serious => 'Para valer';

  @override
  String get coachExplained =>
      'O treinador avisa antes de um erro grave, dá dicas e deixa voltar lances. A partida não conta para o rating.';

  @override
  String get seriousUnrated =>
      'Sem ajuda e sem voltar lances. A partida não conta para o rating, porque não começa no primeiro lance.';

  @override
  String get seriousExplained => 'Sem ajuda e sem voltar lances. O resultado muda o seu rating.';

  @override
  String get clockTitle => 'Relógio';

  @override
  String get noClock => 'Sem relógio';

  @override
  String get otherClock => 'Outro';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos para cada',
      one: '$count minuto para cada',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos a mais por lance',
      one: '1 segundo a mais por lance',
      zero: 'Sem acréscimo por lance',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'Usar este relógio';

  @override
  String clockMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes min + $seconds s';
  }

  @override
  String get openingTitle => 'Abertura';

  @override
  String get anyOpening => 'Qualquer abertura';

  @override
  String get rehearseExplained =>
      'O computador segue a abertura como as pessoas jogam e depois continua por conta própria.';

  @override
  String get startPosition => 'Sua própria posição';

  @override
  String get pastePosition => 'Colar uma posição';

  @override
  String get pasteExplained =>
      'Cole uma posição em FEN, o formato de uma linha usado por programas de xadrez.';

  @override
  String get positionInvalid => 'Uma partida não pode começar desta posição.';

  @override
  String get usePosition => 'Usar esta posição';

  @override
  String get cancel => 'Cancelar';

  @override
  String get startGame => 'Começar a partida';

  @override
  String get carryOn => 'Continuar';

  @override
  String moveNumber(int move) {
    return 'Lance $move';
  }

  @override
  String get twoPlayers => 'Dois jogadores';

  @override
  String get twoPlayersExplained => 'Joguem um de cada vez neste aparelho.';

  @override
  String get yourGames => 'Suas partidas';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partidas concluídas.',
      one: '1 partida concluída.',
      zero: 'Nenhuma partida concluída.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'Seus erros';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posições das suas partidas para resolver.',
      one: '1 posição das suas partidas para resolver.',
      zero: 'Nada para resolver agora.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'Seu rating: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ele se estabiliza após mais $count partidas valendo.',
      one: 'Ele se estabiliza após mais $count partida valendo.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'O nível $number está pensando';
  }

  @override
  String coachLooking(String move) {
    return 'O treinador está olhando $move';
  }

  @override
  String get inCheck => 'Você está em xeque.';

  @override
  String get makeFirstMove => 'Faça o primeiro lance.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'das brancas', 'other': 'das pretas'});
    return 'Vez $_temp0';
  }

  @override
  String get earlierPosition => 'Uma posição anterior';

  @override
  String get earlierPositionExplained => 'Avance até o último lance para continuar jogando.';

  @override
  String somethingBetter(String move) {
    return 'Há algo melhor que $move';
  }

  @override
  String get wouldBeDraw => 'Isso termina a partida em empate.';

  @override
  String get lookAgainExplained => 'Volte o lance e procure um mais forte, ou siga em frente.';

  @override
  String strongAnswer(String reply) {
    return 'A resposta forte é $reply.';
  }

  @override
  String get takeItBack => 'Voltar o lance';

  @override
  String get playAnyway => 'Jogar mesmo assim';

  @override
  String ownLinePlays(String move) {
    return 'Sua própria variante joga $move aqui';
  }

  @override
  String coursePlays(String course, String move) {
    return '$course: o lance aqui é $move';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': '$move das brancas',
      'other': '$move das pretas',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'Nova partida';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move força mate em $count.',
      one: '$move é xeque-mate.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return '$move captura $_temp0 em $square de graça.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return '$move ganha $_temp0 em $square.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'um peão',
      'knight': 'um cavalo',
      'bishop': 'um bispo',
      'rook': 'uma torre',
      'queen': 'uma dama',
      'other': 'um rei',
    });
    String _temp1 = intl.Intl.selectLogic(lost, {
      'pawn': 'do peão perdido',
      'knight': 'do cavalo perdido',
      'bishop': 'do bispo perdido',
      'rook': 'da torre perdida',
      'queen': 'da dama perdida',
      'other': 'do rei perdido',
    });
    return '$move retoma $_temp0 em troca $_temp1.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'um peão',
      'knight': 'um cavalo',
      'bishop': 'um bispo',
      'rook': 'uma torre',
      'queen': 'uma dama',
      'other': 'um rei',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'um peão',
      'knight': 'um cavalo',
      'bishop': 'um bispo',
      'rook': 'uma torre',
      'queen': 'uma dama',
      'other': 'um rei',
    });
    return '$move ganha $_temp0 por $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return '$move ataca $_temp0 e $_temp1 ao mesmo tempo, e ganha $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'dois cavalos',
      'bishop': 'dois bispos',
      'rook': 'duas torres',
      'other': 'duas damas',
    });
    String _temp1 = intl.Intl.selectLogic(piece, {
      'knight': 'um deles',
      'bishop': 'um deles',
      'rook': 'uma delas',
      'other': 'uma delas',
    });
    return '$move ataca $_temp0 ao mesmo tempo e ganha $_temp1.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    String _temp2 = intl.Intl.selectLogic(pinned, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return '$move crava $_temp0 contra $_temp1 e ganha $_temp2.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return '$move ataca $_temp0. Quando essa peça sair, $_temp1 atrás dela se perde.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'Olhe a ala da dama.',
      'kingside': 'Olhe a ala do rei.',
      'other': 'Olhe o centro.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'Mova a peça marcada.';

  @override
  String get hintMove => 'Jogue o lance marcado.';

  @override
  String get hint => 'Dica';

  @override
  String get takeBack => 'Voltar lance';

  @override
  String get gameMenu => 'Mais';

  @override
  String get resign => 'Abandonar';

  @override
  String get resignQuestion => 'Quer desistir desta partida?';

  @override
  String get offerDraw => 'Propor empate';

  @override
  String get agreeDraw => 'Aceitar empate';

  @override
  String drawDeclined(int number) {
    return 'O nível $number não quer empate e segue jogando.';
  }

  @override
  String get turnBoard => 'Girar o tabuleiro';

  @override
  String get turnEveryMove => 'Girar o tabuleiro a cada lance';

  @override
  String get engineFailed => 'O computador não respondeu';

  @override
  String get engineFailedExplained =>
      'Sua partida está salva. Tente de novo, ou feche e continue depois.';

  @override
  String get askAgain => 'Tentar de novo';

  @override
  String get youWon => 'Você venceu';

  @override
  String get youLost => 'Você perdeu';

  @override
  String get draw => 'Empate';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas venceram',
      'other': 'As pretas venceram',
    });
    return '$_temp0';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'Xeque-mate.',
      'stalemate': 'Afogamento: não há lance legal e o rei não está em xeque.',
      'insufficientMaterial': 'Nenhum lado tem peças suficientes para dar mate.',
      'repetition': 'A mesma posição apareceu pela terceira vez.',
      'fiftyMoves': 'Cinquenta lances se passaram sem captura nem lance de peão.',
      'timeout': 'O tempo acabou.',
      'resignation': 'O outro lado abandonou.',
      'other': 'Os dois lados concordaram.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'Você abandonou.';

  @override
  String get timeoutDraw => 'O tempo acabou, mas o outro lado nunca poderia dar mate.';

  @override
  String ratingChanged(int before, int after) {
    return 'Seu rating foi de $before para $after.';
  }

  @override
  String get reviewGame => 'Revisar a partida';

  @override
  String get playAgain => 'Jogar de novo';

  @override
  String get gameReview => 'Revisão da partida';

  @override
  String get reviewing => 'Revisando a partida';

  @override
  String get reviewWaitsForPhone =>
      'O aparelho está quente demais. A revisão continua sozinha quando ele esfriar.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'O aparelho está quente, então a revisão vai devagar.',
      'warm': 'O aparelho está morno, então a revisão vai devagar.',
      'saving': 'O aparelho está economizando energia, então a revisão vai devagar.',
      'busy': 'O aparelho está ocupado, então a revisão vai devagar.',
      'other': 'A bateria está fraca, então a revisão vai devagar.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return '$done de $total posições';
  }

  @override
  String get reviewStopped => 'A revisão parou';

  @override
  String get reviewStoppedExplained => 'O que foi encontrado até agora está salvo.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Brancas', 'other': 'Pretas'});
    return '$_temp0: $percent% de precisão';
  }

  @override
  String get chancesGraph => 'Chances de vitória das brancas ao longo da partida';

  @override
  String get keyMoments => 'Momentos decisivos';

  @override
  String get noKeyMoments => 'Nenhum erro grande do seu lado nesta partida.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'Lance de abertura conhecido',
      'best': 'O melhor lance',
      'good': 'Um bom lance',
      'inaccuracy': 'Uma imprecisão',
      'mistake': 'Um erro',
      'other': 'Um erro grave',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'Melhor era $move.';
  }

  @override
  String get startOfGame => 'O começo da partida';

  @override
  String leftOwnLine(String move, String expected) {
    return 'Você saiu da sua própria variante com $move. Ela joga $expected.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return '$course: você saiu com $move. A variante joga $expected.';
  }

  @override
  String get practiseLine => 'Praticar esta variante';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erros desta partida agora são exercícios.',
      one: '$count erro desta partida agora é um exercício.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'Resolver';

  @override
  String findBetter(String move) {
    return 'Você jogou $move aqui. Encontre algo melhor.';
  }

  @override
  String get showAnswer => 'Mostrar a resposta';

  @override
  String goodToo(String move, String best) {
    return '$move também é bom. O melhor era $best.';
  }

  @override
  String notBetter(String move) {
    return '$move não é a resposta';
  }

  @override
  String get mistakesDone => 'Nada mais para resolver';

  @override
  String get mistakesDoneExplained =>
      'As posições resolvidas voltam antes de você esquecer. Novas surgem da revisão das suas partidas.';

  @override
  String get searchGames => 'Buscar nas suas partidas';

  @override
  String get searchGamesHint => 'Abertura, nível ou resultado';

  @override
  String get noGameFound => 'Nenhuma partida encontrada.';

  @override
  String get noGamesYet => 'As partidas concluídas aparecem aqui, prontas para revisão.';

  @override
  String wonAgainst(int number) {
    return 'Vitória contra o nível $number';
  }

  @override
  String lostAgainst(int number) {
    return 'Derrota contra o nível $number';
  }

  @override
  String drewAgainst(int number) {
    return 'Empate contra o nível $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Dois jogadores, brancas venceram',
      'black': 'Dois jogadores, pretas venceram',
      'other': 'Dois jogadores, empate',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lances',
      one: '$count lance',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'Jogar contra o computador';

  @override
  String get playFromHere => 'Jogar daqui';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas têm',
      'other': 'As pretas têm',
    });
    return '$_temp0 $time';
  }

  @override
  String get tabLearn => 'Aprender';

  @override
  String get learnUnreadable => 'Não foi possível ler as lições. Reinstale o app para corrigir.';

  @override
  String get goOnWith => 'Continuar com';

  @override
  String get startHere => 'Comece aqui';

  @override
  String get allLessonsDone => 'Você concluiu todas as lições.';

  @override
  String get allLessonsDoneExplained => 'Repita qualquer uma ou siga com os problemas.';

  @override
  String get startLesson => 'Começar a lição';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lições',
      one: '$count lição',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return '$done de $total lições concluídas';
  }

  @override
  String get lessonNotStarted => 'Ainda não feita';

  @override
  String get lessonDoneClean => 'Concluída sem erros';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Concluída com $count erros',
      one: 'Concluída com $count erro',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'Lição concluída';

  @override
  String get lessonFinishedClean => 'Nenhum erro.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erros no caminho. É assim que se fixa.',
      one: '$count erro no caminho. É assim que se fixa.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'Próxima lição: $title';
  }

  @override
  String get nextLesson => 'Próxima lição';

  @override
  String stepOf(int step, int steps) {
    return 'Etapa $step de $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return '$found de $wanted encontradas';
  }

  @override
  String get notThatSquare => 'Não é essa casa';

  @override
  String get lookAgainAtBoard => 'Olhe o tabuleiro de novo.';

  @override
  String get showOneSquare => 'Mostrar uma';

  @override
  String notWhatIsAsked(String move) {
    return '$move é permitido, mas não é o que a lição pede.';
  }

  @override
  String notTheBestMove(String move) {
    return 'Não é $move. Procure algo mais forte.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '$move também é bom. A lição esperava $expected.';
  }

  @override
  String get notThatAnswer => 'Não é essa';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count estrelas',
      one: 'Falta $count estrela',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves lances, o mínimo possível.',
      one: '$moves lance, o mínimo possível.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'Você usou $moves lances. Dá para fazer em $fewest.';
  }

  @override
  String get tryForFewer => 'Tentar com menos';

  @override
  String get winThis => 'Vença. O computador defende da melhor forma possível.';

  @override
  String get holdThis => 'Segure o empate. O computador tenta vencer.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lances até agora',
      one: '1 lance até agora',
      zero: 'Sua vez',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'O computador está pensando';

  @override
  String winSlips(String move) {
    return '$move deixa a vitória escapar';
  }

  @override
  String drawSlips(String move) {
    return '$move perde';
  }

  @override
  String slipAnswer(String reply) {
    return 'A resposta é $reply. Seu lance foi desfeito, então tente outro.';
  }

  @override
  String get slipStalemate =>
      'Isso é afogamento, apenas empate. Seu lance foi desfeito, então tente outro.';

  @override
  String get slipDraw =>
      'Depois disso ninguém mais pode vencer. Seu lance foi desfeito, então tente outro.';

  @override
  String get engineSilent => 'O computador não responde';

  @override
  String get engineSilentExplained => 'Você pode seguir com a lição e jogar este final depois.';

  @override
  String puzzleOf(int number, int total) {
    return 'Problema $number de $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'das brancas', 'other': 'das pretas'});
    return 'Vez $_temp0. Encontre o melhor lance.';
  }

  @override
  String get puzzleKeepGoing => 'Certo. E agora?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean de $total na primeira tentativa',
      one: '$clean de $total na primeira tentativa',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesMissing => 'Não foi possível ler os problemas';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Cavalo',
      'bishop': 'Bispo',
      'rook': 'Torre',
      'other': 'Dama',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'Problemas';

  @override
  String get puzzlesExplained =>
      'Posições de partidas reais em que um lado pode ganhar algo ou salvar o jogo.';

  @override
  String yourPuzzleRating(int rating) {
    return 'Seu rating de problemas: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'Seu rating de problemas: $rating. Ainda está se ajustando.';
  }

  @override
  String get puzzlesMixed => 'Problemas variados';

  @override
  String get puzzlesMixedExplained => 'De todos os tipos, no seu nível';

  @override
  String get puzzlesAgain => 'Os que você errou';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas para repetir',
      one: '1 problema para repetir',
      zero: 'Nada para repetir agora',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'Três minutos';

  @override
  String get puzzleStormExplained => 'Quantos você conseguir. Eles ficam mais difíceis.';

  @override
  String get puzzleStreak => 'Até o primeiro erro';

  @override
  String get puzzleStreakExplained => 'Sem relógio, mas um erro encerra.';

  @override
  String get puzzlesByTheme => 'Por tema';

  @override
  String get puzzlesByThemeExplained => 'Garfos, cravadas, mates e finais';

  @override
  String get puzzlesByOpening => 'Por abertura';

  @override
  String get puzzlesByOpeningExplained => 'De partidas que começaram com ela';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas',
      one: '$count problema',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'Nada para repetir agora';

  @override
  String get noPuzzlesDueExplained =>
      'Um problema que você erra volta no dia seguinte, e depois cada vez mais tarde.';

  @override
  String get nextPuzzle => 'Próximo problema';

  @override
  String get newRun => 'Nova rodada';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return '$solved de $total resolvidos';
  }

  @override
  String timeLeft(String time) {
    return 'Restam $time';
  }

  @override
  String get puzzleSolvedLate => 'Resolvido, mas não de primeira';

  @override
  String puzzleRated(int rating) {
    return 'Este problema tem rating $rating.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'Seu rating de problemas agora é $rating, subiu $change.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'Seu rating de problemas agora é $rating, caiu $change.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'Seu rating de problemas continua em $rating.';
  }

  @override
  String get puzzleComesBack => 'O problema volta amanhã.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Os $count que você errou voltam amanhã.',
      one: 'O que você errou volta amanhã.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'Você já errou este antes.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count resolvidos',
      one: '1 resolvido',
      zero: 'Cada problema resolvido conta.',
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
      zero: 'Um erro encerra a rodada.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemas resolvidos',
      one: '1 problema resolvido',
      zero: 'Nenhum resolvido desta vez',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'Essa é a sua melhor rodada até agora.';

  @override
  String runBest(int best) {
    return 'Seu recorde é $best.';
  }

  @override
  String get puzzlesDone => 'Esse foi o último';

  @override
  String get endings => 'Finais';

  @override
  String get endingsExplained =>
      'Jogue até o fim contra o computador, que defende da melhor forma possível.';

  @override
  String endingsDone(int done, int total) {
    return '$done de $total concluídos';
  }

  @override
  String get endingWin => 'Vença';

  @override
  String get endingDraw => 'Segure o empate';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Vitória em $moves lances',
      one: 'Vitória em $moves lance',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'Empate garantido';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'Táticas',
      'mates': 'Xeque-mates',
      'attack': 'Ataques',
      'pawns': 'Peões',
      'other': 'Finais',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'Capture o que está de graça',
      'fork': 'Garfo',
      'pin': 'Cravada',
      'skewer': 'Espeto',
      'discoveredAttack': 'Ataque descoberto',
      'discoveredCheck': 'Xeque descoberto',
      'doubleCheck': 'Xeque duplo',
      'capturingDefender': 'Capture o defensor',
      'deflection': 'Desvio do defensor',
      'attraction': 'Atração para uma casa ruim',
      'interference': 'Corte a linha de defesa',
      'clearance': 'Liberação do caminho',
      'xRayAttack': 'Ataque através de uma peça',
      'intermezzo': 'Lance intermediário',
      'trappedPiece': 'Prenda uma peça',
      'sacrifice': 'Sacrifício',
      'quietMove': 'Lance silencioso',
      'defensiveMove': 'Encontre a defesa',
      'mateIn1': 'Mate em um',
      'mateIn2': 'Mate em dois',
      'mateIn3': 'Mate em três',
      'mateIn4': 'Mate em quatro',
      'backRankMate': 'Mate do corredor',
      'smotheredMate': 'Mate sufocado',
      'operaMate': 'Mate da ópera',
      'anastasiaMate': 'Mate de Anastácia',
      'arabianMate': 'Mate árabe',
      'bodenMate': 'Mate de Boden',
      'hookMate': 'Mate do gancho',
      'epauletteMate': 'Mate das dragonas',
      'dovetailMate': 'Mate da cauda de pombo',
      'swallowstailMate': 'Mate da cauda de andorinha',
      'pillsburysMate': 'Mate de Pillsbury',
      'morphysMate': 'Mate de Morphy',
      'doubleBishopMate': 'Mate com dois bispos',
      'blindSwineMate': 'Duas torres na sétima',
      'kingsideAttack': 'Ataque na ala do rei',
      'queensideAttack': 'Ataque na ala da dama',
      'exposedKing': 'Rei exposto',
      'attackingF2F7': 'Ataque em f2 ou f7',
      'advancedPawn': 'Peão muito avançado',
      'promotion': 'Promoção',
      'underPromotion': 'Subpromoção',
      'enPassant': 'En passant',
      'pawnEndgame': 'Finais de peões',
      'rookEndgame': 'Finais de torres',
      'queenEndgame': 'Finais de damas',
      'queenRookEndgame': 'Finais de dama e torre',
      'bishopEndgame': 'Finais de bispos',
      'knightEndgame': 'Finais de cavalos',
      'other': 'Sem lance bom',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'A resposta era $move. O problema volta amanhã.';
  }

  @override
  String get puzzleStormMiss => 'Isso custa dez segundos.';

  @override
  String puzzleThemesWere(String themes) {
    return 'Temas: $themes.';
  }

  @override
  String get skip => 'Pular';

  @override
  String get welcomeExplained =>
      'Aberturas, lições, problemas e partidas contra o computador. Tudo fica no aparelho e funciona sem conexão.';

  @override
  String get cannotRead => 'Não foi possível ler algo';

  @override
  String get cannotReadExplained =>
      'Seu progresso ou as lições não abriram. Nada foi apagado. Tente de novo e, se não resolver, feche o app e abra outra vez.';

  @override
  String playItAgain(String move) {
    return 'Seu lance $move não foi verificado e não conta. Jogue de novo ou tente outro lance.';
  }

  @override
  String get howMuchChess => 'Quanto você sabe de xadrez?';

  @override
  String get experienceNone => 'Estou começando no xadrez';

  @override
  String get experienceNoneAbout => 'Comece por como as peças se movem.';

  @override
  String get experienceRules => 'Conheço as regras';

  @override
  String get experienceRulesAbout => 'Jogo de vez em quando.';

  @override
  String get experienceClub => 'Jogo com frequência';

  @override
  String get experienceClubAbout => 'Conheço algumas aberturas e táticas comuns.';

  @override
  String get experienceAdvanced => 'Jogo torneios';

  @override
  String get experienceAdvancedAbout => 'Quero me aprofundar.';

  @override
  String get whatDoYouWant => 'O que você mais quer?';

  @override
  String get goalAll => 'Um pouco de tudo';

  @override
  String get goalAllAbout => 'Aberturas, lições e problemas, alternando.';

  @override
  String get goalOpenings => 'Aprender aberturas';

  @override
  String get goalOpeningsAbout => 'Uma variante nova na maioria dos dias.';

  @override
  String get goalSkills => 'Jogar melhor';

  @override
  String get goalSkillsAbout => 'Táticas, planos e finais antes das aberturas.';

  @override
  String get howLongEachDay => 'Quanto tempo por dia você quer praticar?';

  @override
  String get howLongEachDayAbout =>
      'Um pouco todo dia vale mais que muito uma vez por semana. Você pode mudar isso quando quiser.';

  @override
  String minutesADay(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get threeOpenings => 'Três aberturas para toda partida';

  @override
  String get threeOpeningsAbout =>
      'Estas são boas para você começar. Troque qualquer uma, agora ou depois.';

  @override
  String get asWhite => 'De brancas';

  @override
  String get againstE4 => 'De pretas contra 1. e4';

  @override
  String get againstD4 => 'De pretas contra 1. d4';

  @override
  String get learnThese => 'Aprender estas';

  @override
  String get findYourLevel => 'Descobrir seu nível';

  @override
  String get findYourLevelAbout =>
      'Doze problemas que ficam mais difíceis ou mais fáceis a cada resposta. Eles definem por quais lições, problemas e adversários você começa. Leva uns cinco minutos.';

  @override
  String get findYourLevelShort => 'Doze problemas, uns cinco minutos';

  @override
  String solveTwelve(int count) {
    return 'Resolver $count problemas';
  }

  @override
  String get withoutTheTest => 'Começar sem o teste';

  @override
  String get iDoNotKnow => 'Não sei';

  @override
  String get testGoesOn => 'Vamos ao próximo.';

  @override
  String levelFound(int rating) {
    return 'Seu rating de problemas é de cerca de $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'Suas lições e problemas começam aí. Contra o computador, o nível $level deve ser bom para você.';
  }

  @override
  String get startWithOneLesson => 'Comece com uma lição';

  @override
  String get firstLessonExplained => 'Leva poucos minutos, e é você quem move as peças.';

  @override
  String get stepLesson => 'Fazer uma lição';

  @override
  String get stepLessonDone => 'Lição concluída';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Resolver $count problemas',
      one: 'Resolver $count problema',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'Problemas resolvidos';

  @override
  String get tabAnalyse => 'Analisar';

  @override
  String get newAnalysis => 'Começar do primeiro lance';

  @override
  String get setUpPosition => 'Montar uma posição';

  @override
  String get setUpPositionAbout => 'Coloque as peças onde quiser';

  @override
  String get pasteGame => 'Colar partida ou posição';

  @override
  String get pasteGameAbout => 'PGN e FEN, de qualquer app de xadrez';

  @override
  String get yourAnalyses => 'Suas análises';

  @override
  String get noAnalyses =>
      'Examine qualquer posição com o motor e as estatísticas. O que você testar fica guardado aqui.';

  @override
  String get anAnalysis => 'Análise';

  @override
  String get panelMoves => 'Lances';

  @override
  String get panelEngine => 'Motor';

  @override
  String get panelOpenings => 'Aberturas';

  @override
  String get noMovesYet =>
      'Faça lances no tabuleiro. Se voltar e jogar outro, ele vira uma ramificação.';

  @override
  String editMove(String move) {
    return 'Comentar $move';
  }

  @override
  String get comment => 'Comentário';

  @override
  String get moveSign => 'Sinal';

  @override
  String get noSign => 'Nenhum';

  @override
  String get save => 'Salvar';

  @override
  String get makeMainLine => 'Tornar variante principal';

  @override
  String get deleteFromHere => 'Apagar daqui em diante';

  @override
  String get moreActions => 'Mais';

  @override
  String get renameAnalysis => 'Renomear';

  @override
  String get nameOfAnalysis => 'Nome';

  @override
  String get copyPosition => 'Copiar a posição';

  @override
  String get copyMoves => 'Copiar os lances';

  @override
  String get copied => 'Copiado';

  @override
  String get deleteAnalysis => 'Apagar esta análise';

  @override
  String get deleteAnalysisQuestion => 'Apagar esta análise com todos os lances?';

  @override
  String get analysisUnreadable => 'Não é mais possível ler esta análise. Apagar?';

  @override
  String get delete => 'Apagar';

  @override
  String engineThinks(int depth) {
    return 'Pensando, profundidade $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'Profundidade $depth';
  }

  @override
  String get engineStarts => 'Iniciando';

  @override
  String get engineOff => 'Desligado';

  @override
  String get engineStuck => 'Não responde.';

  @override
  String get goDeeper => 'Ir mais fundo';

  @override
  String get linesShown => 'Variantes';

  @override
  String get showThreat => 'Mostrar o que o outro lado ameaça';

  @override
  String get evalEqual => 'Quase igual';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'As brancas', 'other': 'As pretas'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'estão um pouco melhor',
      'clearly': 'estão claramente melhor',
      'other': 'estão ganhando',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'As brancas', 'other': 'As pretas'});
    return '$_temp0 dão mate em $count';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'As brancas', 'other': 'As pretas'});
    return '$_temp0 vencem';
  }

  @override
  String get evalDraw => 'Empate';

  @override
  String get evalExact => 'Com tão poucas peças, o resultado é certo.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas venceram',
      'other': 'As pretas venceram',
    });
    return 'Xeque-mate. $_temp0.';
  }

  @override
  String get gameOverDraw => 'A partida acabou: empate.';

  @override
  String get allPlayers => 'Todos os jogadores';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'Jogadores abaixo de 1200',
      'from1200': 'Jogadores de 1200 a 1599',
      'from1600': 'Jogadores de 1600 a 1999',
      'other': 'Jogadores a partir de 2000',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'Partidas de quem';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString partidas',
      one: '$countString partida',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'Brancas venceram $white%, $draws% foram empates, pretas venceram $black%';
  }

  @override
  String get gamesRunOut => 'Poucas partidas chegam a esta posição. O motor sugere:';

  @override
  String get inYourOwnLines => 'Nas suas variantes';

  @override
  String inYourOpening(String course) {
    return 'No seu repertório: $course';
  }

  @override
  String get noGamesForSetup => 'Não há estatísticas para posições montadas. O motor sugere:';

  @override
  String get analyseThis => 'Analisar';

  @override
  String get whoMoves => 'Quem joga';

  @override
  String get mayCastle => 'Ainda pode rocar';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Brancas', 'other': 'Pretas'});
    return '$_temp0, roque pequeno';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Brancas', 'other': 'Pretas'});
    return '$_temp0, roque grande';
  }

  @override
  String get firstPosition => 'Posição inicial';

  @override
  String get clearBoard => 'Tabuleiro vazio';

  @override
  String get eraser => 'Retirar peças';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'Peão',
      'knight': 'Cavalo',
      'bishop': 'Bispo',
      'rook': 'Torre',
      'queen': 'Dama',
      'other': 'Rei',
    });
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'brancas', 'other': 'pretas'});
    return '$_temp0 das $_temp1';
  }

  @override
  String get analysePosition => 'Analisar esta posição';

  @override
  String get setupNeedsKings => 'Cada lado precisa de um rei.';

  @override
  String get setupPawns => 'Peões não podem ficar na primeira nem na última fileira.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas estão',
      'other': 'As pretas estão',
    });
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'das brancas', 'other': 'das pretas'});
    return '$_temp0 em xeque, então é a vez $_temp1.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas têm',
      'other': 'As pretas têm',
    });
    return '$_temp0 mais de oito peões.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas têm',
      'other': 'As pretas têm',
    });
    return '$_temp0 mais peças do que uma partida permite. Cada dama, torre, bispo ou cavalo extra já foi um peão, então retire um peão por cada um.';
  }

  @override
  String get setupOver => 'A partida já acabou nesta posição.';

  @override
  String get setupImpossible => 'Esta posição não pode surgir em uma partida.';

  @override
  String get pasteFromClipboard => 'Colar';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'Abrir';

  @override
  String get readingText => 'Lendo';

  @override
  String get cannotReadGame => 'Não foi possível ler nenhuma partida ou posição neste texto.';

  @override
  String get partlyRead => 'Alguns lances não se encaixavam e ficaram de fora.';

  @override
  String severalGames(int count) {
    return '$count partidas. Escolha uma.';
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
  String get underOnePercent => 'menos de 1%';

  @override
  String get newAnalysisAbout => 'Um tabuleiro vazio para qualquer abertura';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'O aparelho está quente, então o motor vai devagar.',
      'warm': 'O aparelho está morno, então o motor vai devagar.',
      'saving': 'O aparelho está economizando energia, então o motor vai devagar.',
      'busy': 'O aparelho está ocupado, então o motor vai devagar.',
      'other': 'A bateria está fraca, então o motor vai devagar.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Suas variantes de brancas',
      'other': 'Suas variantes de pretas',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout =>
      'Variantes que você adicionou. Elas entram na revisão como as outras.';

  @override
  String get learnMoves => 'Aprender estes lances';

  @override
  String get whichLines => 'Quais lances';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Todas as $count variantes',
      one: 'A variante inteira',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts =>
      'Onde você tem dois lances na mesma posição, só o primeiro é aprendido.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'das brancas', 'other': 'das pretas'});
    return 'Não há nenhum lance $_temp0 aí.';
  }

  @override
  String get nameOfLine => 'Nome da variante';

  @override
  String get addToMyLines => 'Adicionar às minhas';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count variantes adicionadas. Elas estão em Aberturas.',
      one: '1 variante adicionada. Ela está em Aberturas.',
      zero: 'Você já tem essas variantes.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea =>
      'Você adicionou esta variante. Primeiro veja os lances, depois jogue de memória.';

  @override
  String get ownMove => 'Este lance foi escolha sua.';

  @override
  String get endOfLine => 'A variante termina aqui';

  @override
  String get deleteLine => 'Apagar esta variante';

  @override
  String get deleteLineQuestion =>
      'Apagar esta variante? Os lances que outras variantes compartilham continuam na revisão.';

  @override
  String get upToHere => 'Até o lance no tabuleiro';

  @override
  String get yourLine => 'Sua variante';

  @override
  String branchesAfter(String move) {
    return 'Desvia após $move';
  }

  @override
  String lineOptions(String title) {
    return '$title, opções';
  }

  @override
  String get learnThisLine => 'Aprender esta variante';

  @override
  String coverageNow(int percent) {
    return 'Você tem resposta para $percent% do que se joga nos cinco primeiros lances.';
  }

  @override
  String coverageLater(int percent) {
    return 'Quando souber todas as variantes das suas aberturas, serão $percent%.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Suas respostas de brancas',
      'other': 'Suas respostas de pretas',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'Contado nas partidas de $players.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'jogadores abaixo de 1200',
      'from1200': 'jogadores de 1200 a 1599',
      'from1600': 'jogadores de 1600 a 1999',
      'from2000': 'jogadores a partir de 2000',
      'other': 'jogadores de todos os níveis',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'Onde você ainda não tem resposta';

  @override
  String get gapsNone => 'Você tem resposta para quase tudo o que se joga aqui.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent partidas em 100',
      one: '1 partida em 100',
      zero: 'Menos de 1 partida em 100',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count aberturas',
      one: '1. e4 e5: $count abertura',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e outras respostas: $count aberturas',
      one: '1. e4 e outras respostas: $count abertura',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count aberturas',
      one: '1. d4: $count abertura',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Outros primeiros lances: $count aberturas',
      one: 'Outros primeiros lances: $count abertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contra 1. e4: $count aberturas',
      one: 'Contra 1. e4: $count abertura',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contra 1. e4, a Siciliana: $count aberturas',
      one: 'Contra 1. e4, a Siciliana: $count abertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contra 1. d4: $count aberturas',
      one: 'Contra 1. d4: $count abertura',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Contra outros primeiros lances: $count aberturas',
      one: 'Contra outros primeiros lances: $count abertura',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'Problemas desta abertura';

  @override
  String get moveHere => 'A peça escolhida pode ir para cá';

  @override
  String squareEmpty(String square) {
    return '$square, vazia';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece de $from para $to';
  }

  @override
  String get typeMove => 'Digite um lance';

  @override
  String get typeSquare => 'Digite uma casa';

  @override
  String get typeMoveHow => 'Escreva como preferir: Nf3, e2e4, cavalo f3, O-O.';

  @override
  String get typeSquareHow => 'Uma letra de a até h e um número de 1 a 8, como e4.';

  @override
  String get typedNoMove => 'Esse não é um lance aqui, ou mais de uma peça poderia fazê-lo.';

  @override
  String get typedNoSquare => 'Isso não é uma casa.';

  @override
  String get playIt => 'Jogar';

  @override
  String get tapIt => 'Escolher';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'peão',
      'knight': 'cavalo',
      'bishop': 'bispo',
      'rook': 'torre',
      'queen': 'dama',
      'other': 'rei',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, marcada';
  }

  @override
  String squareStar(String square) {
    return '$square, com estrela';
  }

  @override
  String get settingsLearning => 'Aprendizado';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, $minutes por dia';
  }

  @override
  String get settingsOpenings => 'Aberturas que você aprende';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aberturas',
      one: '1 abertura',
      zero: 'Nenhuma escolhida',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'Tabuleiro e aparência';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get languageOfPhone => 'Idioma do celular';

  @override
  String get languageMoves =>
      'Os lances se escrevem igual em todos os idiomas: K é o rei, Q a dama, R a torre, B o bispo e N o cavalo.';

  @override
  String get settingsSound => 'Som e digitação';

  @override
  String get settingsAbout => 'Sobre o Tabiya';

  @override
  String get boardColour => 'Tabuleiro';

  @override
  String get boardSlate => 'Ardósia';

  @override
  String get boardGreen => 'Verde';

  @override
  String get boardWood => 'Madeira';

  @override
  String get boardGrey => 'Cinza';

  @override
  String get pieceSet => 'Peças';

  @override
  String get piecesCburnett => 'Clássicas';

  @override
  String get piecesMerida => 'Merida';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'Redondas';

  @override
  String get piecesFantasy => 'Fantasia';

  @override
  String get moveSpeed => 'Velocidade das peças';

  @override
  String get speedStill => 'Imediata';

  @override
  String get speedFast => 'Rápida';

  @override
  String get speedNormal => 'Normal';

  @override
  String get speedSlow => 'Lenta';

  @override
  String get showCoordinates => 'Letras e números no tabuleiro';

  @override
  String get appTheme => 'Claro ou escuro';

  @override
  String get themeSystem => 'Como o aparelho';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get playSounds => 'Sons';

  @override
  String get playSoundsAbout =>
      'Lances, capturas e xeques. Sem som quando o aparelho está no silencioso.';

  @override
  String get vibrateSetting => 'Vibração';

  @override
  String get vibrateAbout => 'Um toque leve para um lance, mais forte para um erro.';

  @override
  String get typeMovesSetting => 'Digitar lances';

  @override
  String get typeMovesAbout =>
      'Mostra um botão de teclado em todo tabuleiro. Com leitor de tela, ele sempre aparece.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {'true': 'Som ligado', 'other': 'Som desligado'});
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'vibração ligada',
      'other': 'vibração desligada',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'O Tabiya ensina xadrez sem conexão, conta nem publicidade. Não envia nada do que você faz a ninguém.';

  @override
  String get aboutFree =>
      'É software livre sob a GNU General Public License, versão 3. Você pode usar, estudar, modificar e repassar.';

  @override
  String versionNumber(String version) {
    return 'Versão $version';
  }

  @override
  String get yourProgress => 'Seu progresso';

  @override
  String get progressOpenings => 'Aberturas na sua memória';

  @override
  String get progressOpeningsAbout => 'Quão bem você sabe os lances de cada abertura.';

  @override
  String get memoryUnseen => 'Não aprendidos';

  @override
  String get memoryLearning => 'Novos';

  @override
  String get memoryFamiliar => 'Conhecidos';

  @override
  String get memorySolid => 'Bem sabidos';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening: lances bem sabidos $solid, conhecidos $familiar, novos $learning, não aprendidos $unseen';
  }

  @override
  String movesKnown(int known, int all) {
    return '$known de $all lances';
  }

  @override
  String get progressReviews => 'Próximas revisões';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lances vencem nos próximos sete dias.',
      one: '1 lance vence nos próximos sete dias.',
      zero: 'Nada vence nos próximos sete dias.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lances',
      one: '1 lance',
      zero: 'nenhum lance',
    );
    return '$day: $_temp0';
  }

  @override
  String get progressGames => 'Contra o computador';

  @override
  String get progressPuzzles => 'Problemas';

  @override
  String ratingFrom(int before, String date) {
    return '$before em $date';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name: de $before em $date para $now';
  }

  @override
  String get progressWeak => 'Temas para treinar';

  @override
  String get progressWeakAbout => 'Nestes você vai pior que nos outros problemas.';

  @override
  String themeSolved(int solved, int tried) {
    return '$solved de $tried resolvidos';
  }

  @override
  String get progressMilestones => 'Marcos no seu caminho';

  @override
  String get milestoneFirstLine => 'Primeira variante de cor';

  @override
  String get milestoneFirstLesson => 'Primeira lição';

  @override
  String milestoneGroup(String group) {
    return '$group: todas as lições';
  }

  @override
  String milestoneOpening(String opening) {
    return '$opening: curso completo';
  }

  @override
  String milestoneLevel(int level) {
    return 'Nível $level vencido';
  }

  @override
  String milestonePuzzles(int count) {
    return '$count problemas resolvidos';
  }

  @override
  String milestoneDays(int count) {
    return '$count dias de prática';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done de $total';
  }

  @override
  String milestonesAll(int count) {
    return 'Mostrar todos ($count)';
  }

  @override
  String get nextStations => 'A seguir';

  @override
  String get reminders => 'Lembretes';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {
      'true': 'Por volta de $time',
      'other': 'Desligados',
    });
    return '$_temp0';
  }

  @override
  String get remindMe => 'Lembrar de revisar';

  @override
  String get remindMeAbout =>
      'Nos dias em que há lances esperando. Sem prática, para após duas semanas.';

  @override
  String get remindAt => 'Por volta de que horas';

  @override
  String get remindersRefused =>
      'Seu aparelho não deixa o Tabiya mostrar notificações. Você pode permitir nos ajustes dele.';

  @override
  String get openPhoneSettings => 'Abrir os ajustes do aparelho';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lances estão esperando você',
      one: '$count lance está esperando você',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Uma revisão leva cerca de $minutes minutos.',
      one: 'Uma revisão leva cerca de $minutes minuto.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'Este é o último lembrete até você abrir o Tabiya de novo.';

  @override
  String get yourData => 'Seus dados';

  @override
  String get yourDataAbout =>
      'O que você aprende fica neste aparelho, e o Tabiya não envia a lugar nenhum. Salve uma cópia de vez em quando, e antes de trocar de aparelho.';

  @override
  String get yourDataInBackup =>
      'Se o aparelho faz backup no iCloud ou em um computador, o backup também guarda esses dados.';

  @override
  String get yourDataNow => 'Salvar ou restaurar uma cópia';

  @override
  String get saveCopy => 'Salvar uma cópia';

  @override
  String get saveCopyAbout =>
      'Um arquivo com todo o progresso, as partidas e os ajustes. Você escolhe onde fica.';

  @override
  String get restoreCopy => 'Restaurar uma cópia';

  @override
  String get restoreCopyAbout => 'Escolha um arquivo salvo antes.';

  @override
  String get copySaved => 'Sua cópia foi salva.';

  @override
  String get copyRestored => 'Sua cópia foi restaurada.';

  @override
  String get copyIsOther => 'Este arquivo não é uma cópia do Tabiya.';

  @override
  String get copyIsDamaged => 'Esta cópia está danificada e não pode ser usada. Nada foi alterado.';

  @override
  String get copyIsNewer => 'Esta cópia vem de um Tabiya mais novo. Atualize o app primeiro.';

  @override
  String get copyFailed =>
      'Não funcionou. Verifique se há espaço livre suficiente e tente de novo. Nada foi alterado.';

  @override
  String get restoreQuestion => 'Restaurar esta cópia?';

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
      other: '$lessons lições',
      one: '$lessons lição',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles problemas resolvidos',
      one: '$puzzles problema resolvido',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games partidas concluídas',
      one: '$games partida concluída',
    );
    return 'Ela contém $_temp0, $_temp1, $_temp2 e $_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'Última prática: $date.';
  }

  @override
  String get restoreWarning => 'Ela substitui tudo neste aparelho, inclusive os ajustes.';

  @override
  String get replace => 'Restaurar';

  @override
  String sourceAt(String address) {
    return 'O código-fonte desta versão está em $address';
  }

  @override
  String get otherReplies => 'Outras respostas';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count respostas para aprender',
      one: 'Mais $count resposta para aprender',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'Todas as outras respostas aprendidas';

  @override
  String get otherRepliesAbout =>
      'O que mais o adversário pode jogar nesta variante, e a sua melhor resposta. As respostas aprendidas voltam em revisões e quizzes.';

  @override
  String get learnNextReply => 'Aprender a próxima';

  @override
  String replyTitle(String move) {
    return 'E se vier $move?';
  }

  @override
  String replyAfterMove(String move) {
    return 'Depois de $move';
  }

  @override
  String get replyAtStart => 'No primeiro lance';

  @override
  String replyInThisLine(String move) {
    return 'Esta variante responde a $move.';
  }

  @override
  String replyShare(int percent) {
    return '$percent% jogam isto';
  }

  @override
  String get replyRare => 'Raramente jogado';

  @override
  String get replyBest => 'Primeira escolha do motor';

  @override
  String get replyMistake => 'Erro';

  @override
  String get replyBlunder => 'Erro grave';

  @override
  String get replyFalls => 'Cai numa armadilha';

  @override
  String get replyTraps => 'Arma uma armadilha';

  @override
  String replyTaught(String line) {
    return 'Tem variante própria: $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return '$percent de cada 100 jogadores escolhem este lance.';
  }

  @override
  String get replyIdeaRare => 'Poucos jogadores escolhem este lance.';

  @override
  String get replyIdeaBest => 'É a primeira escolha do motor.';

  @override
  String get replyIdeaMistake => 'É um erro, e você já vai ver por quê.';

  @override
  String get replyIdeaFalls => 'Captura algo que só parece estar de graça.';

  @override
  String get replyIdeaTraps => 'Aqui a resposta natural dá errado, então cuidado.';

  @override
  String get replyIdeaSound => 'É um lance sólido, então tenha uma resposta pronta.';

  @override
  String replyNot(String move, String text) {
    return 'Não jogue $move. $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'No fim desta variante: $evaluation.';
  }

  @override
  String get replyMates => 'Termina em xeque-mate.';

  @override
  String get factSame => 'O mesmo lance da variante que você conhece.';

  @override
  String get factTakesBack => 'Retoma.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return 'Captura $_temp0 em $square.';
  }

  @override
  String get factCheck => 'Dá xeque.';

  @override
  String get factCastles => 'Leva o rei para um lugar seguro e põe uma torre em jogo.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'a dama', 'other': 'o rei'});
    return 'Crava $_temp0 em $square contra $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return 'Ataca $_temp0 em $square.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return 'Protege $_temp0 em $square.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return 'Tira $_temp0 do perigo.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return 'Põe $_temp0 em jogo.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'o peão',
      'knight': 'o cavalo',
      'bishop': 'o bispo',
      'rook': 'a torre',
      'queen': 'a dama',
      'other': 'o rei',
    });
    return 'Abre espaço para $_temp0 em $square.';
  }

  @override
  String factCentre(String square) {
    return 'Luta por $square no centro.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aprender mais $count respostas',
      one: 'Aprender mais $count resposta',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'Outras respostas aprendidas';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'As brancas saíram',
      'other': 'As pretas saíram',
    });
    return '$_temp0 da sua variante com $move. Você pode aprender a resposta.';
  }

  @override
  String get learnReply => 'Aprender a resposta';

  @override
  String get unsoundNote =>
      'Para ser sincero: contra as melhores respostas, este gambito perde. Ele ganha partidas porque é difícil achar essas respostas.';

  @override
  String get unsoundTag => 'O motor não confia nele';
}
