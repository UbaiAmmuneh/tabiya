// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class StringsRu extends Strings {
  StringsRu([String locale = 'ru']) : super(locale);

  @override
  String get close => 'Закрыть';

  @override
  String get tabToday => 'Сегодня';

  @override
  String get tabOpenings => 'Дебюты';

  @override
  String get openingsUnreadable =>
      'Не удалось прочитать дебюты. Переустановите приложение, чтобы исправить это.';

  @override
  String get whenYouPlayWhite => 'Когда вы играете белыми';

  @override
  String get whenYouPlayBlack => 'Когда вы играете чёрными';

  @override
  String linesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count варианта',
      many: '$count вариантов',
      few: '$count варианта',
      one: '$count вариант',
    );
    return '$_temp0';
  }

  @override
  String linesLearned(int learned, int total) {
    return 'Выучено вариантов: $learned из $total';
  }

  @override
  String get learnFirstLine => 'Выучить первый вариант';

  @override
  String get learnNextLine => 'Выучить следующий вариант';

  @override
  String get tierStarter => 'Начальный вариант';

  @override
  String get tierClub => 'Клубный вариант';

  @override
  String get tierAdvanced => 'Сложный вариант';

  @override
  String tierAndBranch(String tier, String move) {
    return '$tier, ответвление после $move';
  }

  @override
  String get lineLearned => 'Выучен';

  @override
  String moveOf(int number, int total) {
    return 'Ход $number из $total';
  }

  @override
  String get chessBoard => 'Шахматная доска';

  @override
  String get theIdea => 'Идея';

  @override
  String get start => 'Начать';

  @override
  String get whatNextInGame => 'Что делать дальше в партии';

  @override
  String get threatsFirst => 'Сначала всегда смотрите, что атакует ход соперника. План подождёт.';

  @override
  String get allFromMemory => 'Вы сделали все ходы по памяти.';

  @override
  String someFromMemory(int clean, int total) {
    return 'Ходов без помощи: $clean из $total. Остальные вернутся раньше.';
  }

  @override
  String goodButNotThisLine(String move) {
    return '$move — хороший ход, но не из этого варианта';
  }

  @override
  String findThisLinesMove(String reason) {
    return '$reason Найдите ход из этого варианта.';
  }

  @override
  String isAMistake(String move) {
    return '$move здесь — ошибка';
  }

  @override
  String theMoveIs(String move) {
    return 'Нужный ход: $move';
  }

  @override
  String get notThatMove => 'Не этот ход';

  @override
  String get tryAgain => 'Подумайте, что изменил последний ход, и попробуйте снова.';

  @override
  String playMove(String move) {
    return 'Сыграйте $move';
  }

  @override
  String get watchOpeningMoves => 'Посмотрите первые ходы дебюта';

  @override
  String rightMove(String move) {
    return 'Верно: $move';
  }

  @override
  String get whereDoesPieceGo => 'Куда идёт отмеченная фигура?';

  @override
  String get yourMove => 'Ваш ход';

  @override
  String whitePlayed(String move) {
    return 'Белые сыграли $move.';
  }

  @override
  String blackPlayed(String move) {
    return 'Чёрные сыграли $move.';
  }

  @override
  String yourLastMove(String move, String reason) {
    return 'Ваш прошлый ход $move: $reason';
  }

  @override
  String get playFromStart => 'Сыграйте вариант с самого начала.';

  @override
  String get showThePiece => 'Показать фигуру';

  @override
  String get showTheMove => 'Показать ход';

  @override
  String get practiseAgain => 'Повторить ещё раз';

  @override
  String get finish => 'Завершить';

  @override
  String get continueAction => 'Далее';

  @override
  String get settings => 'Настройки';

  @override
  String get startWithOneLine => 'Начните с одного варианта';

  @override
  String get firstDayExplained =>
      'Выучите сегодня несколько ходов. Они вернутся на повторение как раз перед тем, как вы их забудете.';

  @override
  String todaysSession(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Сегодня около $minutes минуты',
      many: 'Сегодня около $minutes минут',
      few: 'Сегодня около $minutes минут',
      one: 'Сегодня около $minutes минуты',
    );
    return '$_temp0';
  }

  @override
  String get sessionExplained => 'Можно остановиться в любой момент и продолжить позже.';

  @override
  String get doneForToday => 'На сегодня всё';

  @override
  String get doneExplained =>
      'Ваши ходы вернутся, когда придёт время их повторить. Новое всегда можно выучить в разделе «Дебюты».';

  @override
  String get startSession => 'Начать';

  @override
  String get continueSession => 'Продолжить';

  @override
  String stepReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повторить $count хода',
      many: 'Повторить $count ходов',
      few: 'Повторить $count хода',
      one: 'Повторить $count ход',
    );
    return '$_temp0';
  }

  @override
  String get stepReviewDone => 'Повторять больше нечего';

  @override
  String get stepNewLine => 'Выучить новый вариант';

  @override
  String get stepNewLineDone => 'Новый вариант выучен';

  @override
  String stepQuiz(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ответить на $count вопроса',
      many: 'Ответить на $count вопросов',
      few: 'Ответить на $count вопроса',
      one: 'Ответить на $count вопрос',
    );
    return '$_temp0';
  }

  @override
  String get stepQuizDone => 'Тест пройден';

  @override
  String courseAndLine(String course, String line) {
    return '$course: $line';
  }

  @override
  String streak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня тренировок',
      many: '$days дней тренировок',
      few: '$days дня тренировок',
      one: '$days день тренировок',
      zero: 'Потренируйтесь сегодня, чтобы начать серию',
    );
    return '$_temp0';
  }

  @override
  String get streakExplained => 'Два дня отдыха в неделю не прерывают её.';

  @override
  String get practise => 'Тренировка';

  @override
  String get quickQuiz => 'Быстрый тест';

  @override
  String get quickQuizExplained => 'Десять разных вопросов по вашим вариантам';

  @override
  String get speedRun => 'На скорость';

  @override
  String get speedRunExplained => 'Одна минута, до первой ошибки';

  @override
  String speedRunBest(int count) {
    return 'Одна минута, до первой ошибки. Ваш рекорд: $count';
  }

  @override
  String get weeklyExam => 'Экзамен недели';

  @override
  String get weeklyExamExplained => 'Двадцать вопросов по всему, что вы знаете';

  @override
  String weeklyExamNext(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Снова через $days дня',
      many: 'Снова через $days дней',
      few: 'Снова через $days дня',
      one: 'Снова через $days день',
    );
    return '$_temp0';
  }

  @override
  String get chooseOpenings => 'Дебюты, которые я учу';

  @override
  String get chooseOpeningsExplained =>
      'Новые варианты берутся отсюда. Одного за белых, одного против 1. e4 и одного против 1. d4 хватит на любую партию.';

  @override
  String get learning => 'Изучаю';

  @override
  String get addOpening => 'Учить этот дебют';

  @override
  String get removeOpening => 'Больше не предлагать этот дебют';

  @override
  String get searchOpenings => 'Поиск по всем дебютам';

  @override
  String get searchHint => 'Название, код или ходы';

  @override
  String get clearSearch => 'Очистить';

  @override
  String get noOpeningFound =>
      'Такого дебюта нет. Введите часть названия, код вроде C50 или ходы, например e4 e5.';

  @override
  String openingCount(int count) {
    return 'Все дебюты с названиями: $count';
  }

  @override
  String get back => 'На ход назад';

  @override
  String get forward => 'На ход вперёд';

  @override
  String get whatPeoplePlay => 'Что здесь играют';

  @override
  String get noStatistics => 'Эта позиция встречается слишком редко, чтобы судить.';

  @override
  String shareOfGames(int percent) {
    return '$percent%';
  }

  @override
  String taughtIn(String course) {
    return 'Изучить в курсе «$course»';
  }

  @override
  String reviewMoves(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повторить $count хода',
      many: 'Повторить $count ходов',
      few: 'Повторить $count хода',
      one: 'Повторить $count ход',
    );
    return '$_temp0';
  }

  @override
  String get quizMe => 'Проверить меня';

  @override
  String get fromMemory => 'Сыграть по памяти';

  @override
  String get learnAgain => 'Выучить заново';

  @override
  String get punishLine => 'Наказание за ошибку';

  @override
  String threatens(String side, String move, String text) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0 грозят сыграть $move. $text';
  }

  @override
  String allows(String move, String reply) {
    return '$move позволяет сыграть $reply.';
  }

  @override
  String allowsMate(String move, String reply, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move позволяет $reply и мат в $count хода.',
      many: '$move позволяет $reply и мат в $count ходов.',
      few: '$move позволяет $reply и мат в $count хода.',
      one: '$move позволяет $reply и мат в $count ход.',
    );
    return '$_temp0';
  }

  @override
  String get goodFindOther => 'Это тоже хороший ход. Найдите тот, что играют в этом варианте.';

  @override
  String lookAgain(String move) {
    return 'Посмотрим на $move ещё раз';
  }

  @override
  String questionOf(int number, int total) {
    return 'Вопрос $number из $total';
  }

  @override
  String get askFindMove => 'Что вы сыграете?';

  @override
  String get askCompleteLine => 'Доиграйте вариант до конца';

  @override
  String get askBlindfold => 'Проследите ходы в уме, затем сделайте свой';

  @override
  String askPunish(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0 ошиблись. Накажите за это';
  }

  @override
  String askThreat(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'белые', 'other': 'чёрные'});
    return 'Чем грозят $_temp0?';
  }

  @override
  String askThreatHow(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'белые', 'other': 'чёрные'});
    return 'Сделайте ход, который $_temp0 сыграли бы дальше.';
  }

  @override
  String askWhy(String move) {
    return 'Почему $move?';
  }

  @override
  String get askName => 'Какой это дебют?';

  @override
  String get askPlan => 'Какой у вас здесь план?';

  @override
  String get askStructure => 'Какой вариант приводит к такому расположению пешек?';

  @override
  String askHome(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Вашего коня нет на месте. Где его место?',
      'bishop': 'Вашего слона нет на месте. Где его место?',
      'rook': 'Вашей ладьи нет на месте. Где её место?',
      'other': 'Вашего ферзя нет на месте. Где его место?',
    });
    return '$_temp0';
  }

  @override
  String askHomeHow(String square, String line) {
    return 'Эта фигура начинала с поля $square. Нажмите на её поле в варианте «$line».';
  }

  @override
  String askVerdict(String move) {
    return 'Хорош ли здесь ход $move?';
  }

  @override
  String get askOrder => 'Вы хотите сделать оба хода. Какой из них первый?';

  @override
  String get goodMove => 'Хороший ход';

  @override
  String get mistake => 'Ошибка';

  @override
  String get correct => 'Верно';

  @override
  String get incorrect => 'Не совсем';

  @override
  String theAnswerIs(String answer) {
    return 'Ответ: $answer.';
  }

  @override
  String isThreatened(String move, String text) {
    return 'Угроза: $move. $text';
  }

  @override
  String goodMoveIndeed(String move, String reason) {
    return '$move — хороший ход. $reason';
  }

  @override
  String badMoveIndeed(String move, String reason) {
    return '$move здесь — ошибка. $reason';
  }

  @override
  String comesFirst(String move, String reason) {
    return 'Сначала $move. $reason';
  }

  @override
  String goesTo(String square, String reason) {
    return 'Идёт на $square. $reason';
  }

  @override
  String alsoGood(String move) {
    return '$move тоже хорошо, но в вашем варианте играют другое.';
  }

  @override
  String get next => 'Дальше';

  @override
  String get seeResult => 'Итог';

  @override
  String quizResult(int correct, int total) {
    return 'Верно: $correct из $total';
  }

  @override
  String get allRight => 'Все ответы верны.';

  @override
  String get worthAnotherLook => 'Стоит посмотреть ещё раз';

  @override
  String missesInLine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count промаха',
      many: '$count промахов',
      few: '$count промаха',
      one: '$count промах',
    );
    return '$_temp0';
  }

  @override
  String get byKind => 'По видам вопросов';

  @override
  String scoreOf(int correct, int total) {
    return '$correct из $total';
  }

  @override
  String speedResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Найдено $count хода',
      many: 'Найдено $count ходов',
      few: 'Найдено $count хода',
      one: 'Найден $count ход',
      zero: 'В этот раз ни одного хода',
    );
    return '$_temp0';
  }

  @override
  String speedBest(int count) {
    return 'Ваш лучший результат пока: $count.';
  }

  @override
  String get speedNewBest => 'Это ваш новый рекорд.';

  @override
  String secondsLeft(int seconds) {
    return '$seconds с';
  }

  @override
  String kindName(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'findMove': 'Найдите ход',
      'completeLine': 'Доиграйте вариант',
      'why': 'Почему этот ход',
      'nameOpening': 'Назовите дебют',
      'plan': 'Найдите план',
      'punish': 'Накажите за ошибку',
      'threat': 'Увидьте угрозу',
      'structure': 'Узнайте пешки',
      'pieceHome': 'Поставьте фигуру',
      'goodOrBad': 'Хорошо или плохо',
      'moveOrder': 'Порядок ходов',
      'other': 'Вслепую',
    });
    return '$_temp0';
  }

  @override
  String get recallTitle => 'Насколько прочно запоминать';

  @override
  String get recallExplained => 'Чем выше цель, тем больше повторений и тем меньше забытых ходов.';

  @override
  String recallOption(int percent) {
    return '$percent%';
  }

  @override
  String get recallLow => 'Реже повторять';

  @override
  String get recallNormal => 'Рекомендуем';

  @override
  String get recallHigh => 'Чаще повторять';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get helpAndContact => 'Помощь и связь';

  @override
  String get opensInBrowser => 'Откроется в браузере';

  @override
  String pageNotOpened(String address) {
    return 'Не удалось открыть страницу. Её адрес: $address';
  }

  @override
  String get licences => 'Лицензии и благодарности';

  @override
  String get tabPlay => 'Игра';

  @override
  String levelNumber(int number) {
    return 'Уровень $number';
  }

  @override
  String levelRating(int rating) {
    return 'Рейтинг около $rating.';
  }

  @override
  String levelAbout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'beginner': 'Ошибается как новичок, и часто.',
      'casual': 'Видит простые угрозы, а другие пропускает, как люди.',
      'club': 'Играет как клубный игрок, с ошибками.',
      'held': 'Ослабленный движок. Наказывает большинство ошибок.',
      'other': 'Движок без всякой форы, думает совсем недолго.',
    });
    return '$_temp0';
  }

  @override
  String get beatenWithCoach => 'Вы обыграли этот уровень с тренером.';

  @override
  String get beaten => 'Вы обыграли этот уровень.';

  @override
  String get youPlay => 'Ваш цвет';

  @override
  String get playWhite => 'Белые';

  @override
  String get playBlack => 'Чёрные';

  @override
  String get playEither => 'Любой';

  @override
  String get helpTitle => 'Помощь';

  @override
  String get withCoach => 'С тренером';

  @override
  String get serious => 'Всерьёз';

  @override
  String get coachExplained =>
      'Тренер предупреждает перед грубой ошибкой, даёт подсказки и разрешает возвращать ходы. Партия без рейтинга.';

  @override
  String get seriousUnrated =>
      'Без помощи и возврата ходов. Партия без рейтинга, потому что начинается не с первого хода.';

  @override
  String get seriousExplained => 'Без помощи и возврата ходов. Результат меняет ваш рейтинг.';

  @override
  String get clockTitle => 'Часы';

  @override
  String get noClock => 'Без часов';

  @override
  String get otherClock => 'Свои';

  @override
  String minutesEach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'По $count минуты',
      many: 'По $count минут',
      few: 'По $count минуты',
      one: 'По $count минуте',
    );
    return '$_temp0';
  }

  @override
  String secondsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавляется $count секунды за каждый ход',
      many: 'Добавляется $count секунд за каждый ход',
      few: 'Добавляется $count секунды за каждый ход',
      one: 'Добавляется $count секунда за каждый ход',
      zero: 'Без добавления времени за ход',
    );
    return '$_temp0';
  }

  @override
  String get useThisClock => 'Выбрать эти часы';

  @override
  String clockMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String clockWithIncrement(int minutes, int seconds) {
    return '$minutes мин + $seconds с';
  }

  @override
  String get openingTitle => 'Дебют';

  @override
  String get anyOpening => 'Любой дебют';

  @override
  String get rehearseExplained =>
      'Компьютер разыгрывает дебют так, как играют люди, а дальше играет сам.';

  @override
  String get startPosition => 'Своя позиция';

  @override
  String get pastePosition => 'Вставить позицию';

  @override
  String get pasteExplained =>
      'Вставьте позицию в FEN — это строка, которую понимают шахматные программы.';

  @override
  String get positionInvalid => 'С этой позиции партию начать нельзя.';

  @override
  String get usePosition => 'Взять эту позицию';

  @override
  String get cancel => 'Отмена';

  @override
  String get startGame => 'Начать партию';

  @override
  String get carryOn => 'Продолжить';

  @override
  String moveNumber(int move) {
    return 'Ход $move';
  }

  @override
  String get twoPlayers => 'Два игрока';

  @override
  String get twoPlayersExplained => 'Ходите по очереди на этом устройстве.';

  @override
  String get yourGames => 'Ваши партии';

  @override
  String gamesPlayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count законченной партии.',
      many: '$count законченных партий.',
      few: '$count законченные партии.',
      one: '$count законченная партия.',
      zero: 'Законченных партий пока нет.',
    );
    return '$_temp0';
  }

  @override
  String get yourMistakes => 'Ваши ошибки';

  @override
  String mistakesToSolve(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count позиции из ваших партий ждут решения.',
      many: '$count позиций из ваших партий ждут решения.',
      few: '$count позиции из ваших партий ждут решения.',
      one: '$count позиция из ваших партий ждёт решения.',
      zero: 'Сейчас решать нечего.',
    );
    return '$_temp0';
  }

  @override
  String yourRating(int rating) {
    return 'Ваш рейтинг: $rating';
  }

  @override
  String ratingSettles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Определится ещё через $count партии всерьёз.',
      many: 'Определится ещё через $count партий всерьёз.',
      few: 'Определится ещё через $count партии всерьёз.',
      one: 'Определится ещё через $count партию всерьёз.',
    );
    return '$_temp0';
  }

  @override
  String levelThinking(int number) {
    return 'Уровень $number думает';
  }

  @override
  String coachLooking(String move) {
    return 'Тренер смотрит на $move';
  }

  @override
  String get inCheck => 'Вам шах.';

  @override
  String get makeFirstMove => 'Сделайте первый ход.';

  @override
  String sideToMove(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'белых', 'other': 'чёрных'});
    return 'Ход $_temp0';
  }

  @override
  String get earlierPosition => 'Более ранняя позиция';

  @override
  String get earlierPositionExplained => 'Вернитесь к последнему ходу, чтобы играть дальше.';

  @override
  String somethingBetter(String move) {
    return 'Есть кое-что лучше, чем $move';
  }

  @override
  String get wouldBeDraw => 'Так партия закончится вничью.';

  @override
  String get lookAgainExplained => 'Верните ход и поищите более сильный или играйте дальше.';

  @override
  String strongAnswer(String reply) {
    return 'Сильный ответ: $reply.';
  }

  @override
  String get takeItBack => 'Вернуть ход';

  @override
  String get playAnyway => 'Всё равно сыграть';

  @override
  String ownLinePlays(String move) {
    return 'В вашем собственном варианте здесь играют $move';
  }

  @override
  String coursePlays(String course, String move) {
    return 'В курсе «$course» здесь играют $move';
  }

  @override
  String moveBy(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Ход белых $move',
      'other': 'Ход чёрных $move',
    });
    return '$_temp0';
  }

  @override
  String get newGame => 'Новая партия';

  @override
  String gainMate(String move, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$move: мат в $count хода.',
      many: '$move: мат в $count ходов.',
      few: '$move: мат в $count хода.',
      one: '$move: мат в $count ход.',
    );
    return '$_temp0';
  }

  @override
  String gainFree(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return '$move даром берёт $_temp0 на $square.';
  }

  @override
  String gainPiece(String move, String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return '$move выигрывает $_temp0 на $square.';
  }

  @override
  String gainTakeBack(String move, String won, String lost) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    String _temp1 = intl.Intl.selectLogic(lost, {
      'pawn': 'потерянной пешки',
      'knight': 'потерянного коня',
      'bishop': 'потерянного слона',
      'rook': 'потерянной ладьи',
      'queen': 'потерянного ферзя',
      'other': 'потерянного короля',
    });
    return '$move берёт в ответ $_temp0 взамен $_temp1.';
  }

  @override
  String gainTrade(String move, String won, String given) {
    String _temp0 = intl.Intl.selectLogic(won, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    String _temp1 = intl.Intl.selectLogic(given, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return '$move выигрывает $_temp0 за $_temp1.';
  }

  @override
  String gainFork(String move, String first, String second, String won) {
    String _temp0 = intl.Intl.selectLogic(first, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    String _temp1 = intl.Intl.selectLogic(second, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    String _temp2 = intl.Intl.selectLogic(won, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return '$move разом атакует $_temp0 и $_temp1 и выигрывает $_temp2.';
  }

  @override
  String gainForkSame(String move, String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'двух коней и выигрывает одного',
      'bishop': 'двух слонов и выигрывает одного',
      'rook': 'две ладьи и выигрывает одну',
      'other': 'двух ферзей и выигрывает одного',
    });
    return '$move атакует сразу $_temp0.';
  }

  @override
  String gainPin(String move, String pinned, String behind) {
    String _temp0 = intl.Intl.selectLogic(pinned, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {
      'pawn': 'пешка',
      'knight': 'конь',
      'bishop': 'слон',
      'rook': 'ладья',
      'queen': 'ферзь',
      'other': 'король',
    });
    return '$move связывает и выигрывает $_temp0: позади — $_temp1.';
  }

  @override
  String gainSkewer(String move, String front, String won) {
    String _temp0 = intl.Intl.selectLogic(front, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    String _temp1 = intl.Intl.selectLogic(won, {
      'pawn': 'пешка',
      'knight': 'конь',
      'bishop': 'слон',
      'rook': 'ладья',
      'queen': 'ферзь',
      'other': 'король',
    });
    return '$move атакует $_temp0. После отхода теряется $_temp1 позади.';
  }

  @override
  String hintArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'queenside': 'Посмотрите на ферзевый фланг.',
      'kingside': 'Посмотрите на королевский фланг.',
      'other': 'Посмотрите на центр.',
    });
    return '$_temp0';
  }

  @override
  String get hintPiece => 'Сделайте ход отмеченной фигурой.';

  @override
  String get hintMove => 'Сделайте отмеченный ход.';

  @override
  String get hint => 'Подсказка';

  @override
  String get takeBack => 'Вернуть ход';

  @override
  String get gameMenu => 'Ещё';

  @override
  String get resign => 'Сдаться';

  @override
  String get resignQuestion => 'Хотите сдать эту партию?';

  @override
  String get offerDraw => 'Предложить ничью';

  @override
  String get agreeDraw => 'Согласиться на ничью';

  @override
  String drawDeclined(int number) {
    return 'Уровень $number не хочет ничьей и играет дальше.';
  }

  @override
  String get turnBoard => 'Перевернуть доску';

  @override
  String get turnEveryMove => 'Переворачивать доску после каждого хода';

  @override
  String get engineFailed => 'Компьютер не ответил';

  @override
  String get engineFailedExplained =>
      'Партия сохранена. Попробуйте снова или закройте и продолжите позже.';

  @override
  String get askAgain => 'Повторить';

  @override
  String get youWon => 'Вы победили';

  @override
  String get youLost => 'Вы проиграли';

  @override
  String get draw => 'Ничья';

  @override
  String sideWon(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0 победили';
  }

  @override
  String endingOf(String ending) {
    String _temp0 = intl.Intl.selectLogic(ending, {
      'checkmate': 'Мат.',
      'stalemate': 'Пат: ходов по правилам нет, а король не под шахом.',
      'insufficientMaterial': 'Ни у одной стороны не осталось фигур, чтобы поставить мат.',
      'repetition': 'Одна и та же позиция возникла в третий раз.',
      'fiftyMoves': 'Пятьдесят ходов прошли без взятия и без хода пешкой.',
      'timeout': 'Время вышло.',
      'resignation': 'Соперник сдался.',
      'other': 'Обе стороны согласились.',
    });
    return '$_temp0';
  }

  @override
  String get youResigned => 'Вы сдались.';

  @override
  String get timeoutDraw => 'Время вышло, но соперник не смог бы поставить мат.';

  @override
  String ratingChanged(int before, int after) {
    return 'Ваш рейтинг изменился с $before на $after.';
  }

  @override
  String get reviewGame => 'Разобрать партию';

  @override
  String get playAgain => 'Сыграть ещё';

  @override
  String get gameReview => 'Разбор партии';

  @override
  String get reviewing => 'Изучаем партию';

  @override
  String get reviewWaitsForPhone =>
      'Устройство перегрелось. Разбор продолжится сам, когда оно остынет.';

  @override
  String reviewSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'Устройство горячее, поэтому разбор идёт медленнее.',
      'warm': 'Устройство тёплое, поэтому разбор идёт медленнее.',
      'saving': 'Включено энергосбережение, поэтому разбор идёт медленнее.',
      'busy': 'Устройство занято, поэтому разбор идёт медленнее.',
      'other': 'Низкий заряд, поэтому разбор идёт медленнее.',
    });
    return '$_temp0';
  }

  @override
  String reviewProgress(int done, int total) {
    return 'Позиций: $done из $total';
  }

  @override
  String get reviewStopped => 'Разбор остановлен';

  @override
  String get reviewStoppedExplained => 'Всё найденное сохранено.';

  @override
  String accuracy(String side, int percent) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0: точность $percent%';
  }

  @override
  String get chancesGraph => 'Шансы белых на победу по ходу партии';

  @override
  String get keyMoments => 'Ключевые моменты';

  @override
  String get noKeyMoments => 'В этой партии у вас не было крупных ошибок.';

  @override
  String moveLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'book': 'Известный дебютный ход',
      'best': 'Лучший ход',
      'good': 'Хороший ход',
      'inaccuracy': 'Неточность',
      'mistake': 'Ошибка',
      'other': 'Зевок',
    });
    return '$_temp0';
  }

  @override
  String betterWas(String move) {
    return 'Лучше было $move.';
  }

  @override
  String get startOfGame => 'Начало партии';

  @override
  String leftOwnLine(String move, String expected) {
    return 'Ходом $move вы ушли из своего варианта. В нём играют $expected.';
  }

  @override
  String leftOpening(String course, String move, String expected) {
    return 'Ходом $move вы ушли из курса «$course». В варианте играют $expected.';
  }

  @override
  String get practiseLine => 'Отработать этот вариант';

  @override
  String mistakesKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ошибки из этой партии стали упражнениями.',
      many: '$count ошибок из этой партии стали упражнениями.',
      few: '$count ошибки из этой партии стали упражнениями.',
      one: '$count ошибка из этой партии стала упражнением.',
    );
    return '$_temp0';
  }

  @override
  String get solveMistakes => 'Решить их';

  @override
  String findBetter(String move) {
    return 'Здесь вы сыграли $move. Найдите ход лучше.';
  }

  @override
  String get showAnswer => 'Показать ответ';

  @override
  String goodToo(String move, String best) {
    return '$move тоже хорошо. Лучшим было $best.';
  }

  @override
  String notBetter(String move) {
    return '$move — не тот ответ';
  }

  @override
  String get mistakesDone => 'Решать больше нечего';

  @override
  String get mistakesDoneExplained =>
      'Решённые позиции вернутся, пока вы их не забыли. Новые появятся после разбора ваших партий.';

  @override
  String get searchGames => 'Поиск по вашим партиям';

  @override
  String get searchGamesHint => 'Дебют, уровень или результат';

  @override
  String get noGameFound => 'Таких партий нет.';

  @override
  String get noGamesYet => 'Здесь появятся законченные партии, готовые к разбору.';

  @override
  String wonAgainst(int number) {
    return 'Победа над уровнем $number';
  }

  @override
  String lostAgainst(int number) {
    return 'Поражение от уровня $number';
  }

  @override
  String drewAgainst(int number) {
    return 'Ничья с уровнем $number';
  }

  @override
  String twoPlayersResult(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Два игрока, победили белые',
      'black': 'Два игрока, победили чёрные',
      'other': 'Два игрока, ничья',
    });
    return '$_temp0';
  }

  @override
  String movesAndDate(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хода',
      many: '$count ходов',
      few: '$count хода',
      one: '$count ход',
    );
    return '$_temp0, $date';
  }

  @override
  String get playItOut => 'Доиграть с компьютером';

  @override
  String get playFromHere => 'Играть отсюда';

  @override
  String clockLeft(String side, String time) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'белых', 'other': 'чёрных'});
    return 'У $_temp0 осталось $time';
  }

  @override
  String get tabLearn => 'Уроки';

  @override
  String get learnUnreadable =>
      'Не удалось прочитать уроки. Переустановите приложение, чтобы исправить это.';

  @override
  String get goOnWith => 'Продолжить';

  @override
  String get startHere => 'Начните здесь';

  @override
  String get allLessonsDone => 'Вы прошли все уроки.';

  @override
  String get allLessonsDoneExplained => 'Повторите любой из них или решайте задачи дальше.';

  @override
  String get startLesson => 'Начать урок';

  @override
  String lessonsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count урока',
      many: '$count уроков',
      few: '$count урока',
      one: '$count урок',
    );
    return '$_temp0';
  }

  @override
  String lessonsDone(int done, int total) {
    return 'Пройдено уроков: $done из $total';
  }

  @override
  String get lessonNotStarted => 'Ещё не пройден';

  @override
  String get lessonDoneClean => 'Пройден без ошибок';

  @override
  String lessonDoneMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пройден с $count ошибки',
      many: 'Пройден с $count ошибками',
      few: 'Пройден с $count ошибками',
      one: 'Пройден с $count ошибкой',
    );
    return '$_temp0';
  }

  @override
  String get lessonFinished => 'Урок окончен';

  @override
  String get lessonFinishedClean => 'Ни одной ошибки.';

  @override
  String lessonFinishedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ошибки по пути. Так и запоминается.',
      many: '$count ошибок по пути. Так и запоминается.',
      few: '$count ошибки по пути. Так и запоминается.',
      one: '$count ошибка по пути. Так и запоминается.',
    );
    return '$_temp0';
  }

  @override
  String nextLessonIs(String title) {
    return 'Следующий урок: $title';
  }

  @override
  String get nextLesson => 'Следующий урок';

  @override
  String stepOf(int step, int steps) {
    return 'Шаг $step из $steps';
  }

  @override
  String squaresFound(int found, int wanted) {
    return 'Найдено: $found из $wanted';
  }

  @override
  String get notThatSquare => 'Не это поле';

  @override
  String get lookAgainAtBoard => 'Посмотрите на доску ещё раз.';

  @override
  String get showOneSquare => 'Показать одно';

  @override
  String notWhatIsAsked(String move) {
    return '$move — возможный ход, но урок просит другое.';
  }

  @override
  String notTheBestMove(String move) {
    return '$move — не то. Поищите ход сильнее.';
  }

  @override
  String alsoGoodInLesson(String move, String expected) {
    return '$move тоже хорошо. В уроке имелось в виду $expected.';
  }

  @override
  String get notThatAnswer => 'Не этот ответ';

  @override
  String starsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count звезды',
      many: 'Осталось $count звёзд',
      few: 'Осталось $count звезды',
      one: 'Осталась $count звезда',
    );
    return '$_temp0';
  }

  @override
  String collectedShortest(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: '$moves хода — меньше не бывает.',
      many: '$moves ходов — меньше не бывает.',
      few: '$moves хода — меньше не бывает.',
      one: '$moves ход — меньше не бывает.',
    );
    return '$_temp0';
  }

  @override
  String collectedLonger(int moves, int fewest) {
    return 'Сделано ходов: $moves. Можно уложиться в $fewest.';
  }

  @override
  String get tryForFewer => 'Сделать короче';

  @override
  String get winThis => 'Выиграйте. Компьютер защищается изо всех сил.';

  @override
  String get holdThis => 'Удержите ничью. Компьютер играет на победу.';

  @override
  String movesSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Пока $count хода',
      many: 'Пока $count ходов',
      few: 'Пока $count хода',
      one: 'Пока $count ход',
      zero: 'Ваш ход',
    );
    return '$_temp0';
  }

  @override
  String get computerThinks => 'Компьютер думает';

  @override
  String winSlips(String move) {
    return '$move упускает победу';
  }

  @override
  String drawSlips(String move) {
    return '$move проигрывает';
  }

  @override
  String slipAnswer(String reply) {
    return 'Ответ: $reply. Ваш ход отменён, попробуйте другой.';
  }

  @override
  String get slipStalemate => 'Это пат, то есть лишь ничья. Ваш ход отменён, попробуйте другой.';

  @override
  String get slipDraw =>
      'После этого выиграть уже никто не может. Ваш ход отменён, попробуйте другой.';

  @override
  String get engineSilent => 'Компьютер не отвечает';

  @override
  String get engineSilentExplained => 'Можно продолжить урок и сыграть это окончание позже.';

  @override
  String puzzleOf(int number, int total) {
    return 'Задача $number из $total';
  }

  @override
  String puzzleFind(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'белых', 'other': 'чёрных'});
    return 'Ход $_temp0. Найдите лучший ход.';
  }

  @override
  String get puzzleKeepGoing => 'Верно. Что дальше?';

  @override
  String puzzlesSolved(int clean, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      clean,
      locale: localeName,
      other: '$clean из $total',
      many: '$clean из $total',
      few: '$clean из $total',
      one: '$clean из $total',
    );
    return 'С первой попытки: $_temp0';
  }

  @override
  String get puzzlesMissing => 'Не удалось прочитать задачи';

  @override
  String becomes(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'knight': 'Конь',
      'bishop': 'Слон',
      'rook': 'Ладья',
      'other': 'Ферзь',
    });
    return '$_temp0';
  }

  @override
  String get puzzles => 'Задачи';

  @override
  String get puzzlesExplained =>
      'Позиции из настоящих партий, где одна сторона может что-то выиграть или спасти партию.';

  @override
  String yourPuzzleRating(int rating) {
    return 'Ваш рейтинг в задачах: $rating';
  }

  @override
  String puzzleRatingSettles(int rating) {
    return 'Ваш рейтинг в задачах: $rating. Он ещё уточняется.';
  }

  @override
  String get puzzlesMixed => 'Разные задачи';

  @override
  String get puzzlesMixedExplained => 'Все виды, по вашей силе';

  @override
  String get puzzlesAgain => 'Нерешённые';

  @override
  String puzzlesDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи ждут повторения',
      many: '$count задач ждут повторения',
      few: '$count задачи ждут повторения',
      one: '$count задача ждёт повторения',
      zero: 'Сейчас повторять нечего',
    );
    return '$_temp0';
  }

  @override
  String get puzzleStorm => 'Три минуты';

  @override
  String get puzzleStormExplained => 'Решите сколько сможете. Задачи всё труднее.';

  @override
  String get puzzleStreak => 'До первой ошибки';

  @override
  String get puzzleStreakExplained => 'Без часов, но одна ошибка всё заканчивает.';

  @override
  String get puzzlesByTheme => 'По темам';

  @override
  String get puzzlesByThemeExplained => 'Вилки, связки, маты и окончания';

  @override
  String get puzzlesByOpening => 'По дебютам';

  @override
  String get puzzlesByOpeningExplained => 'Из партий с этим дебютом';

  @override
  String puzzlesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи',
      many: '$count задач',
      few: '$count задачи',
      one: '$count задача',
    );
    return '$_temp0';
  }

  @override
  String get noPuzzlesDue => 'Сейчас повторять нечего';

  @override
  String get noPuzzlesDueExplained =>
      'Задача с ошибкой вернётся на следующий день, а потом всё реже.';

  @override
  String get nextPuzzle => 'Следующая задача';

  @override
  String get newRun => 'Ещё раз';

  @override
  String puzzlesSolvedOf(int solved, int total) {
    return 'Решено: $solved из $total';
  }

  @override
  String timeLeft(String time) {
    return 'Осталось $time';
  }

  @override
  String get puzzleSolvedLate => 'Решено, но не с первой попытки';

  @override
  String puzzleRated(int rating) {
    return 'Рейтинг этой задачи: $rating.';
  }

  @override
  String puzzleRatingUp(int rating, int change) {
    return 'Ваш рейтинг в задачах теперь $rating, плюс $change.';
  }

  @override
  String puzzleRatingDown(int rating, int change) {
    return 'Ваш рейтинг в задачах теперь $rating, минус $change.';
  }

  @override
  String puzzleRatingSame(int rating) {
    return 'Ваш рейтинг в задачах остаётся $rating.';
  }

  @override
  String get puzzleComesBack => 'Задача вернётся завтра.';

  @override
  String missedComeBack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нерешённой задачи вернутся завтра.',
      many: '$count нерешённых задач вернутся завтра.',
      few: '$count нерешённые задачи вернутся завтра.',
      one: '$count нерешённая задача вернётся завтра.',
    );
    return '$_temp0';
  }

  @override
  String get puzzleSeenBefore => 'В этой задаче вы уже ошибались.';

  @override
  String puzzleStormSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено $count',
      many: 'Решено $count',
      few: 'Решено $count',
      one: 'Решена $count',
      zero: 'Считается каждая решённая задача.',
    );
    return '$_temp0';
  }

  @override
  String puzzleStreakSoFar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подряд',
      many: '$count подряд',
      few: '$count подряд',
      one: '$count подряд',
      zero: 'Одна ошибка — и конец.',
    );
    return '$_temp0';
  }

  @override
  String runSolved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено $count задачи',
      many: 'Решено $count задач',
      few: 'Решено $count задачи',
      one: 'Решена $count задача',
      zero: 'В этот раз ничего не решено',
    );
    return '$_temp0';
  }

  @override
  String get runIsBest => 'Это ваш лучший результат.';

  @override
  String runBest(int best) {
    return 'Ваш рекорд: $best.';
  }

  @override
  String get puzzlesDone => 'Это была последняя';

  @override
  String get endings => 'Окончания';

  @override
  String get endingsExplained => 'Доиграйте их против компьютера, который защищается изо всех сил.';

  @override
  String endingsDone(int done, int total) {
    return 'Пройдено: $done из $total';
  }

  @override
  String get endingWin => 'Выиграть';

  @override
  String get endingDraw => 'Удержать ничью';

  @override
  String endingWon(int moves) {
    String _temp0 = intl.Intl.pluralLogic(
      moves,
      locale: localeName,
      other: 'Победа за $moves хода',
      many: 'Победа за $moves ходов',
      few: 'Победа за $moves хода',
      one: 'Победа за $moves ход',
    );
    return '$_temp0';
  }

  @override
  String get endingHeld => 'Ничья удержана';

  @override
  String themeKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'tactics': 'Тактика',
      'mates': 'Маты',
      'attack': 'Атаки',
      'pawns': 'Пешки',
      'other': 'Окончания',
    });
    return '$_temp0';
  }

  @override
  String themeName(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'hangingPiece': 'Берите незащищённое',
      'fork': 'Вилка',
      'pin': 'Связка',
      'skewer': 'Сквозной удар',
      'discoveredAttack': 'Вскрытое нападение',
      'discoveredCheck': 'Вскрытый шах',
      'doubleCheck': 'Двойной шах',
      'capturingDefender': 'Уничтожьте защитника',
      'deflection': 'Отвлечение защитника',
      'attraction': 'Завлечение фигуры',
      'interference': 'Перекрытие',
      'clearance': 'Освобождение пути',
      'xRayAttack': 'Рентген',
      'intermezzo': 'Промежуточный ход',
      'trappedPiece': 'Ловля фигуры',
      'sacrifice': 'Жертва',
      'quietMove': 'Тихий ход',
      'defensiveMove': 'Найдите защиту',
      'mateIn1': 'Мат в 1 ход',
      'mateIn2': 'Мат в 2 хода',
      'mateIn3': 'Мат в 3 хода',
      'mateIn4': 'Мат в 4 хода',
      'backRankMate': 'Мат по последней горизонтали',
      'smotheredMate': 'Спёртый мат',
      'operaMate': 'Оперный мат',
      'anastasiaMate': 'Мат Анастасии',
      'arabianMate': 'Арабский мат',
      'bodenMate': 'Мат Бодена',
      'hookMate': 'Мат «крюк»',
      'epauletteMate': 'Эполетный мат',
      'dovetailMate': 'Мат «голубиный хвост»',
      'swallowstailMate': 'Мат «ласточкин хвост»',
      'pillsburysMate': 'Мат Пильсбери',
      'morphysMate': 'Мат Морфи',
      'doubleBishopMate': 'Мат двумя слонами',
      'blindSwineMate': 'Две ладьи на седьмой',
      'kingsideAttack': 'Атака на королевском фланге',
      'queensideAttack': 'Атака на ферзевом фланге',
      'exposedKing': 'Открытый король',
      'attackingF2F7': 'Удар по f2 или f7',
      'advancedPawn': 'Далеко продвинутая пешка',
      'promotion': 'Превращение',
      'underPromotion': 'Слабое превращение',
      'enPassant': 'Взятие на проходе',
      'pawnEndgame': 'Пешечные окончания',
      'rookEndgame': 'Ладейные окончания',
      'queenEndgame': 'Ферзевые окончания',
      'queenRookEndgame': 'Ферзь и ладья в эндшпиле',
      'bishopEndgame': 'Слоновые окончания',
      'knightEndgame': 'Коневые окончания',
      'other': 'Хороших ходов не осталось',
    });
    return '$_temp0';
  }

  @override
  String puzzleAnswerWas(String move) {
    return 'Правильный ход: $move. Задача вернётся завтра.';
  }

  @override
  String get puzzleStormMiss => 'Это стоит вам десять секунд.';

  @override
  String puzzleThemesWere(String themes) {
    return 'Темы: $themes.';
  }

  @override
  String get skip => 'Пропустить';

  @override
  String get welcomeExplained =>
      'Дебюты, уроки, задачи и партии с компьютером. Всё хранится на вашем устройстве и работает без интернета.';

  @override
  String get cannotRead => 'Что-то не удалось прочитать';

  @override
  String get cannotReadExplained =>
      'Не открылись ваш прогресс или уроки. Ничего не удалено. Попробуйте снова, а если не поможет, закройте приложение и откройте ещё раз.';

  @override
  String playItAgain(String move) {
    return 'Ход $move не был проверен и не засчитан. Сделайте его снова или попробуйте другой.';
  }

  @override
  String get howMuchChess => 'Насколько вы знаете шахматы?';

  @override
  String get experienceNone => 'Я новичок в шахматах';

  @override
  String get experienceNoneAbout => 'Начните с того, как ходят фигуры.';

  @override
  String get experienceRules => 'Я знаю правила';

  @override
  String get experienceRulesAbout => 'Играю время от времени.';

  @override
  String get experienceClub => 'Я часто играю';

  @override
  String get experienceClubAbout => 'Знаю некоторые дебюты и частые тактические приёмы.';

  @override
  String get experienceAdvanced => 'Я играю в турнирах';

  @override
  String get experienceAdvancedAbout => 'Хочу углубить знания.';

  @override
  String get whatDoYouWant => 'Что вам нужно больше всего?';

  @override
  String get goalAll => 'Всего понемногу';

  @override
  String get goalAllAbout => 'Дебюты, уроки и задачи по очереди.';

  @override
  String get goalOpenings => 'Учить дебюты';

  @override
  String get goalOpeningsAbout => 'Новый вариант почти каждый день.';

  @override
  String get goalSkills => 'Играть сильнее';

  @override
  String get goalSkillsAbout => 'Тактика, планы и эндшпиль раньше дебютов.';

  @override
  String get howLongEachDay => 'Сколько вы хотите заниматься каждый день?';

  @override
  String get howLongEachDayAbout =>
      'Понемногу каждый день лучше, чем долго, но раз в неделю. Это можно изменить в любой момент.';

  @override
  String minutesADay(int minutes) {
    return '$minutes мин';
  }

  @override
  String get threeOpenings => 'Три дебюта на любую партию';

  @override
  String get threeOpeningsAbout =>
      'Для начала они вам подойдут. Любой можно заменить сейчас или позже.';

  @override
  String get asWhite => 'За белых';

  @override
  String get againstE4 => 'За чёрных против 1. e4';

  @override
  String get againstD4 => 'За чёрных против 1. d4';

  @override
  String get learnThese => 'Учить эти';

  @override
  String get findYourLevel => 'Определить уровень';

  @override
  String get findYourLevelAbout =>
      'Двенадцать задач: с каждым ответом труднее или легче. По ним подбираются уроки, задачи и соперники для начала. Это около пяти минут.';

  @override
  String get findYourLevelShort => 'Двенадцать задач, около пяти минут';

  @override
  String solveTwelve(int count) {
    return 'Решить задачи: $count';
  }

  @override
  String get withoutTheTest => 'Начать без теста';

  @override
  String get iDoNotKnow => 'Не знаю';

  @override
  String get testGoesOn => 'Переходим к следующей.';

  @override
  String levelFound(int rating) {
    return 'Ваш рейтинг в задачах — около $rating';
  }

  @override
  String levelFoundAbout(int level) {
    return 'С него начнутся уроки и задачи. Против компьютера вам подойдёт уровень $level.';
  }

  @override
  String get startWithOneLesson => 'Начните с одного урока';

  @override
  String get firstLessonExplained => 'Это несколько минут, и фигуры вы двигаете сами.';

  @override
  String get stepLesson => 'Пройти урок';

  @override
  String get stepLessonDone => 'Урок окончен';

  @override
  String stepPuzzles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решить $count задачи',
      many: 'Решить $count задач',
      few: 'Решить $count задачи',
      one: 'Решить $count задачу',
    );
    return '$_temp0';
  }

  @override
  String get stepPuzzlesDone => 'Задачи решены';

  @override
  String get tabAnalyse => 'Анализ';

  @override
  String get newAnalysis => 'Начать с первого хода';

  @override
  String get setUpPosition => 'Расставить позицию';

  @override
  String get setUpPositionAbout => 'Поставьте фигуры куда хотите';

  @override
  String get pasteGame => 'Вставить партию или позицию';

  @override
  String get pasteGameAbout => 'PGN и FEN из любой шахматной программы';

  @override
  String get yourAnalyses => 'Ваши анализы';

  @override
  String get noAnalyses =>
      'Изучайте любую позицию с движком и статистикой. Всё, что вы пробуете, сохраняется здесь.';

  @override
  String get anAnalysis => 'Анализ';

  @override
  String get panelMoves => 'Ходы';

  @override
  String get panelEngine => 'Движок';

  @override
  String get panelOpenings => 'Дебюты';

  @override
  String get noMovesYet =>
      'Делайте ходы на доске. Если вернуться назад и сыграть другой ход, появится ответвление.';

  @override
  String editMove(String move) {
    return 'Комментарий к $move';
  }

  @override
  String get comment => 'Комментарий';

  @override
  String get moveSign => 'Знак';

  @override
  String get noSign => 'Нет';

  @override
  String get save => 'Сохранить';

  @override
  String get makeMainLine => 'Сделать главным вариантом';

  @override
  String get deleteFromHere => 'Удалить отсюда и дальше';

  @override
  String get moreActions => 'Ещё';

  @override
  String get renameAnalysis => 'Переименовать';

  @override
  String get nameOfAnalysis => 'Название';

  @override
  String get copyPosition => 'Копировать позицию';

  @override
  String get copyMoves => 'Копировать ходы';

  @override
  String get copied => 'Скопировано';

  @override
  String get deleteAnalysis => 'Удалить этот анализ';

  @override
  String get deleteAnalysisQuestion => 'Удалить этот анализ со всеми ходами?';

  @override
  String get analysisUnreadable => 'Этот анализ больше не читается. Удалить его?';

  @override
  String get delete => 'Удалить';

  @override
  String engineThinks(int depth) {
    return 'Думает, глубина $depth';
  }

  @override
  String engineLooked(int depth) {
    return 'Глубина $depth';
  }

  @override
  String get engineStarts => 'Запуск';

  @override
  String get engineOff => 'Выкл.';

  @override
  String get engineStuck => 'Не отвечает.';

  @override
  String get goDeeper => 'Считать глубже';

  @override
  String get linesShown => 'Варианты';

  @override
  String get showThreat => 'Показать, чем грозит соперник';

  @override
  String get evalEqual => 'Примерно равно';

  @override
  String evalBetter(String side, String degree) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'У белых', 'other': 'У чёрных'});
    String _temp1 = intl.Intl.selectLogic(degree, {
      'slightly': 'небольшой перевес',
      'clearly': 'явный перевес',
      'other': 'выигранная позиция',
    });
    return '$_temp0 $_temp1';
  }

  @override
  String evalMate(String side, int count) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0 ставят мат в $count';
  }

  @override
  String evalWins(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0 выигрывают';
  }

  @override
  String get evalDraw => 'Ничья';

  @override
  String get evalExact => 'При таком малом числе фигур результат известен точно.';

  @override
  String gameOverMate(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return 'Мат. $_temp0 победили.';
  }

  @override
  String get gameOverDraw => 'Партия окончена: ничья.';

  @override
  String get allPlayers => 'Все игроки';

  @override
  String playersRated(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'Игроки до 1200',
      'from1200': 'Игроки от 1200 до 1599',
      'from1600': 'Игроки от 1600 до 1999',
      'other': 'Игроки от 2000',
    });
    return '$_temp0';
  }

  @override
  String get whoseGames => 'Чьи партии';

  @override
  String gamesHere(int count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString партии',
      many: '$countString партий',
      few: '$countString партии',
      one: '$countString партия',
    );
    return '$_temp0';
  }

  @override
  String resultsOf(int white, int draws, int black) {
    return 'Белые выиграли $white%, ничьи $draws%, чёрные выиграли $black%';
  }

  @override
  String get gamesRunOut => 'Эта позиция встречается слишком редко. Движок предлагает:';

  @override
  String get inYourOwnLines => 'В ваших собственных вариантах';

  @override
  String inYourOpening(String course) {
    return 'В вашем курсе «$course»';
  }

  @override
  String get noGamesForSetup =>
      'Для расставленных вручную позиций статистики нет. Движок предлагает:';

  @override
  String get analyseThis => 'Анализ';

  @override
  String get whoMoves => 'Чей ход';

  @override
  String get mayCastle => 'Рокировка ещё возможна';

  @override
  String castleShort(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0, королевский фланг';
  }

  @override
  String castleLong(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0, ферзевый фланг';
  }

  @override
  String get firstPosition => 'Начальная позиция';

  @override
  String get clearBoard => 'Пустая доска';

  @override
  String get eraser => 'Убирать фигуры';

  @override
  String pieceNamed(String side, String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'белая пешка',
      'knight': 'белый конь',
      'bishop': 'белый слон',
      'rook': 'белая ладья',
      'queen': 'белый ферзь',
      'other': 'белый король',
    });
    String _temp1 = intl.Intl.selectLogic(role, {
      'pawn': 'чёрная пешка',
      'knight': 'чёрный конь',
      'bishop': 'чёрный слон',
      'rook': 'чёрная ладья',
      'queen': 'чёрный ферзь',
      'other': 'чёрный король',
    });
    String _temp2 = intl.Intl.selectLogic(side, {'white': '$_temp0', 'other': '$_temp1'});
    return '$_temp2';
  }

  @override
  String get analysePosition => 'Анализировать эту позицию';

  @override
  String get setupNeedsKings => 'У каждой стороны должен быть один король.';

  @override
  String get setupPawns => 'Пешки не могут стоять на первой и последней горизонтали.';

  @override
  String setupCheck(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    String _temp1 = intl.Intl.selectLogic(side, {'white': 'белых', 'other': 'чёрных'});
    return '$_temp0 под шахом, значит, ход $_temp1.';
  }

  @override
  String setupTooManyPawns(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'белых', 'other': 'чёрных'});
    return 'У $_temp0 больше восьми пешек.';
  }

  @override
  String setupTooManyPieces(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'белых', 'other': 'чёрных'});
    return 'У $_temp0 фигур больше, чем возможно в партии. Каждый лишний ферзь, ладья, слон или конь был пешкой — уберите за него пешку.';
  }

  @override
  String get setupOver => 'Партия в этой позиции уже окончена.';

  @override
  String get setupImpossible => 'Такая позиция не может возникнуть в партии.';

  @override
  String get pasteFromClipboard => 'Вставить';

  @override
  String get pasteHint => '1. e4 e5 2. Nf3 ...';

  @override
  String get openIt => 'Открыть';

  @override
  String get readingText => 'Чтение';

  @override
  String get cannotReadGame => 'В этом тексте не удалось прочитать партию или позицию.';

  @override
  String get partlyRead => 'Некоторые ходы не подошли и были пропущены.';

  @override
  String severalGames(int count) {
    return 'Партий: $count. Выберите одну.';
  }

  @override
  String gameOfPlayers(String white, String black) {
    return '$white — $black';
  }

  @override
  String gameNumber(int number) {
    return 'Партия $number';
  }

  @override
  String get underOnePercent => 'меньше 1%';

  @override
  String get newAnalysisAbout => 'Пустая доска для любого дебюта';

  @override
  String engineSlow(String why) {
    String _temp0 = intl.Intl.selectLogic(why, {
      'hot': 'Устройство горячее, поэтому движок считает медленнее.',
      'warm': 'Устройство тёплое, поэтому движок считает медленнее.',
      'saving': 'Включено энергосбережение, поэтому движок считает медленнее.',
      'busy': 'Устройство занято, поэтому движок считает медленнее.',
      'other': 'Низкий заряд, поэтому движок считает медленнее.',
    });
    return '$_temp0';
  }

  @override
  String yourLines(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Ваши варианты за белых',
      'other': 'Ваши варианты за чёрных',
    });
    return '$_temp0';
  }

  @override
  String get yourLinesAbout => 'Варианты, добавленные вами. Они повторяются наравне с остальными.';

  @override
  String get learnMoves => 'Выучить эти ходы';

  @override
  String get whichLines => 'Какие ходы';

  @override
  String allBranches(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все $count варианта',
      many: 'Все $count вариантов',
      few: 'Все $count варианта',
      one: 'Все варианты: $count',
    );
    return '$_temp0';
  }

  @override
  String get firstMoveCounts => 'Если в одной позиции у вас два хода, учится только первый.';

  @override
  String nothingToLearn(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'белых', 'other': 'чёрных'});
    return 'В этом нет ни одного хода $_temp0.';
  }

  @override
  String get nameOfLine => 'Название варианта';

  @override
  String get addToMyLines => 'Добавить в мои варианты';

  @override
  String linesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count варианта. Они в разделе «Дебюты».',
      many: 'Добавлено $count вариантов. Они в разделе «Дебюты».',
      few: 'Добавлено $count варианта. Они в разделе «Дебюты».',
      one: 'Добавлен $count вариант. Ищите в разделе «Дебюты».',
      zero: 'Эти варианты у вас уже есть.',
    );
    return '$_temp0';
  }

  @override
  String lineAfter(String title, String move) {
    return '$title, $move';
  }

  @override
  String get ownIdea =>
      'Этот вариант добавили вы. Сначала посмотрите ходы, потом сыграйте их по памяти.';

  @override
  String get ownMove => 'Этот ход выбрали вы.';

  @override
  String get endOfLine => 'Это весь вариант';

  @override
  String get deleteLine => 'Удалить этот вариант';

  @override
  String get deleteLineQuestion =>
      'Удалить этот вариант? Ходы, общие с другими вариантами, будут повторяться дальше.';

  @override
  String get upToHere => 'До хода на доске';

  @override
  String get yourLine => 'Ваш вариант';

  @override
  String branchesAfter(String move) {
    return 'Ответвляется после $move';
  }

  @override
  String lineOptions(String title) {
    return '$title, действия';
  }

  @override
  String get learnThisLine => 'Выучить этот вариант';

  @override
  String coverageNow(int percent) {
    return 'У вас есть ответ на $percent% того, что играют в первых пяти ходах.';
  }

  @override
  String coverageLater(int percent) {
    return 'Когда выучите все варианты своих дебютов, будет $percent%.';
  }

  @override
  String coverageTitle(String side) {
    String _temp0 = intl.Intl.selectLogic(side, {
      'white': 'Ваши ответы за белых',
      'other': 'Ваши ответы за чёрных',
    });
    return '$_temp0';
  }

  @override
  String coverageWhose(String players) {
    return 'Подсчитано по партиям, где играли $players.';
  }

  @override
  String playersOf(String band) {
    String _temp0 = intl.Intl.selectLogic(band, {
      'under1200': 'игроки до 1200',
      'from1200': 'игроки от 1200 до 1599',
      'from1600': 'игроки от 1600 до 1999',
      'from2000': 'игроки от 2000',
      'other': 'игроки любой силы',
    });
    return '$_temp0';
  }

  @override
  String get gapsTitle => 'Где у вас пока нет ответа';

  @override
  String get gapsNone => 'У вас есть ответ почти на всё, что здесь играют.';

  @override
  String gapShare(int percent) {
    String _temp0 = intl.Intl.pluralLogic(
      percent,
      locale: localeName,
      other: '$percent партии из 100',
      many: '$percent партий из 100',
      few: '$percent партии из 100',
      one: '$percent партия из 100',
      zero: 'Меньше 1 партии из 100',
    );
    return '$_temp0';
  }

  @override
  String familyE4e5(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 e5: $count дебюта',
      many: '1. e4 e5: $count дебютов',
      few: '1. e4 e5: $count дебюта',
      one: '1. e4 e5: $count дебют',
    );
    return '$_temp0';
  }

  @override
  String familyE4Others(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. e4 и другие ответы: $count дебюта',
      many: '1. e4 и другие ответы: $count дебютов',
      few: '1. e4 и другие ответы: $count дебюта',
      one: '1. e4 и другие ответы: $count дебют',
    );
    return '$_temp0';
  }

  @override
  String familyD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1. d4: $count дебюта',
      many: '1. d4: $count дебютов',
      few: '1. d4: $count дебюта',
      one: '1. d4: $count дебют',
    );
    return '$_temp0';
  }

  @override
  String familyOtherFirst(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Другие первые ходы: $count дебюта',
      many: 'Другие первые ходы: $count дебютов',
      few: 'Другие первые ходы: $count дебюта',
      one: 'Другие первые ходы: $count дебют',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstE4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Против 1. e4: $count дебюта',
      many: 'Против 1. e4: $count дебютов',
      few: 'Против 1. e4: $count дебюта',
      one: 'Против 1. e4: $count дебют',
    );
    return '$_temp0';
  }

  @override
  String familySicilian(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Против 1. e4, сицилианская: $count дебюта',
      many: 'Против 1. e4, сицилианская: $count дебютов',
      few: 'Против 1. e4, сицилианская: $count дебюта',
      one: 'Против 1. e4, сицилианская: $count дебют',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstD4(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Против 1. d4: $count дебюта',
      many: 'Против 1. d4: $count дебютов',
      few: 'Против 1. d4: $count дебюта',
      one: 'Против 1. d4: $count дебют',
    );
    return '$_temp0';
  }

  @override
  String familyAgainstOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Против других первых ходов: $count дебюта',
      many: 'Против других первых ходов: $count дебютов',
      few: 'Против других первых ходов: $count дебюта',
      one: 'Против других первых ходов: $count дебют',
    );
    return '$_temp0';
  }

  @override
  String get puzzlesHere => 'Задачи из этого дебюта';

  @override
  String get moveHere => 'Выбранная фигура может пойти сюда';

  @override
  String squareEmpty(String square) {
    return '$square, пусто';
  }

  @override
  String squareWith(String square, String piece) {
    return '$square, $piece';
  }

  @override
  String spokenMove(String piece, String from, String to) {
    return '$piece с $from на $to';
  }

  @override
  String get typeMove => 'Ввести ход';

  @override
  String get typeSquare => 'Ввести поле';

  @override
  String get typeMoveHow => 'Пишите как удобно: Nf3, e2e4, конь f3, O-O.';

  @override
  String get typeSquareHow => 'Буква от a до h и цифра от 1 до 8, например e4.';

  @override
  String get typedNoMove => 'Такого хода здесь нет, или его могут сделать несколько фигур.';

  @override
  String get typedNoSquare => 'Это не поле.';

  @override
  String get playIt => 'Сыграть';

  @override
  String get tapIt => 'Выбрать';

  @override
  String pieceWord(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'pawn': 'пешка',
      'knight': 'конь',
      'bishop': 'слон',
      'rook': 'ладья',
      'queen': 'ферзь',
      'other': 'король',
    });
    return '$_temp0';
  }

  @override
  String squareMarked(String square) {
    return '$square, отмечено';
  }

  @override
  String squareStar(String square) {
    return '$square, со звездой';
  }

  @override
  String get settingsLearning => 'Обучение';

  @override
  String settingsLearningNow(String goal, String minutes) {
    return '$goal, $minutes в день';
  }

  @override
  String get settingsOpenings => 'Ваши дебюты';

  @override
  String settingsOpeningsNow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дебюта',
      many: '$count дебютов',
      few: '$count дебюта',
      one: '$count дебют',
      zero: 'Не выбраны',
    );
    return '$_temp0';
  }

  @override
  String get settingsLook => 'Доска и оформление';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get languageOfPhone => 'Язык телефона';

  @override
  String get languageMoves =>
      'Ходы пишутся одинаково на всех языках: K — король, Q — ферзь, R — ладья, B — слон, N — конь.';

  @override
  String get settingsSound => 'Звук и ввод';

  @override
  String get settingsAbout => 'О Tabiya';

  @override
  String get boardColour => 'Доска';

  @override
  String get boardSlate => 'Сланец';

  @override
  String get boardGreen => 'Зелёная';

  @override
  String get boardWood => 'Дерево';

  @override
  String get boardGrey => 'Серая';

  @override
  String get pieceSet => 'Фигуры';

  @override
  String get piecesCburnett => 'Классика';

  @override
  String get piecesMerida => 'Мерида';

  @override
  String get piecesChessnut => 'Chessnut';

  @override
  String get piecesRhosgfx => 'Круглые';

  @override
  String get piecesFantasy => 'Фэнтези';

  @override
  String get moveSpeed => 'Скорость движения фигур';

  @override
  String get speedStill => 'Сразу';

  @override
  String get speedFast => 'Быстро';

  @override
  String get speedNormal => 'Обычно';

  @override
  String get speedSlow => 'Медленно';

  @override
  String get showCoordinates => 'Буквы и цифры на доске';

  @override
  String get appTheme => 'Светлая или тёмная';

  @override
  String get themeSystem => 'Как в устройстве';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get playSounds => 'Звуки';

  @override
  String get playSoundsAbout => 'Ходы, взятия и шахи. Если звук устройства выключен, их не слышно.';

  @override
  String get vibrateSetting => 'Вибрация';

  @override
  String get vibrateAbout => 'Лёгкий отклик на ход, сильнее на ошибку.';

  @override
  String get typeMovesSetting => 'Ввод ходов';

  @override
  String get typeMovesAbout =>
      'Кнопка клавиатуры у каждой доски. С программой чтения с экрана она есть всегда.';

  @override
  String soundsNow(String sounds, String vibrates) {
    String _temp0 = intl.Intl.selectLogic(sounds, {
      'true': 'Звуки включены',
      'other': 'Звуки выключены',
    });
    String _temp1 = intl.Intl.selectLogic(vibrates, {
      'true': 'вибрация включена',
      'other': 'вибрация выключена',
    });
    return '$_temp0, $_temp1';
  }

  @override
  String get aboutText =>
      'Tabiya учит шахматам без интернета, аккаунта и рекламы. Приложение никому не отправляет ничего о ваших действиях.';

  @override
  String get aboutFree =>
      'Это свободная программа под лицензией GNU General Public License версии 3. Её можно использовать, изучать, менять и передавать дальше.';

  @override
  String versionNumber(String version) {
    return 'Версия $version';
  }

  @override
  String get yourProgress => 'Ваш прогресс';

  @override
  String get progressOpenings => 'Дебюты в вашей памяти';

  @override
  String get progressOpeningsAbout => 'Насколько хорошо вы знаете ходы каждого дебюта.';

  @override
  String get memoryUnseen => 'Не выучено';

  @override
  String get memoryLearning => 'Новое';

  @override
  String get memoryFamiliar => 'Знакомо';

  @override
  String get memorySolid => 'Крепко';

  @override
  String memorySpoken(String opening, int solid, int familiar, int learning, int unseen) {
    return '$opening: ходов крепко выучено $solid, знакомых $familiar, новых $learning, не выучено $unseen';
  }

  @override
  String movesKnown(int known, int all) {
    return 'Ходов: $known из $all';
  }

  @override
  String get progressReviews => 'Предстоящие повторения';

  @override
  String progressReviewsAbout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В ближайшие семь дней нужно повторить $count хода.',
      many: 'В ближайшие семь дней нужно повторить $count ходов.',
      few: 'В ближайшие семь дней нужно повторить $count хода.',
      one: 'В ближайшие семь дней нужно повторить $count ход.',
      zero: 'В ближайшие семь дней повторять нечего.',
    );
    return '$_temp0';
  }

  @override
  String reviewsOnDay(String day, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хода',
      many: '$count ходов',
      few: '$count хода',
      one: '$count ход',
      zero: 'нет ходов',
    );
    return '$day: $_temp0';
  }

  @override
  String get progressGames => 'Против компьютера';

  @override
  String get progressPuzzles => 'Задачи';

  @override
  String ratingFrom(int before, String date) {
    return '$before ($date)';
  }

  @override
  String ratingSpoken(String name, int before, String date, int now) {
    return '$name: было $before ($date), сейчас $now';
  }

  @override
  String get progressWeak => 'Темы для тренировки';

  @override
  String get progressWeakAbout => 'Они даются хуже других задач.';

  @override
  String themeSolved(int solved, int tried) {
    return 'Решено: $solved из $tried';
  }

  @override
  String get progressMilestones => 'Вехи на вашем пути';

  @override
  String get milestoneFirstLine => 'Первый вариант наизусть';

  @override
  String get milestoneFirstLesson => 'Первый урок';

  @override
  String milestoneGroup(String group) {
    return 'Все уроки раздела «$group»';
  }

  @override
  String milestoneOpening(String opening) {
    return '$opening: весь курс';
  }

  @override
  String milestoneLevel(int level) {
    return 'Уровень $level побеждён';
  }

  @override
  String milestonePuzzles(int count) {
    return 'Решено задач: $count';
  }

  @override
  String milestoneDays(int count) {
    return 'Дней тренировок: $count';
  }

  @override
  String milestoneNext(int done, int total) {
    return '$done из $total';
  }

  @override
  String milestonesAll(int count) {
    return 'Показать все: $count';
  }

  @override
  String get nextStations => 'Далее';

  @override
  String get reminders => 'Напоминания';

  @override
  String remindersNow(String on, String time) {
    String _temp0 = intl.Intl.selectLogic(on, {'true': 'Около $time', 'other': 'Выкл.'});
    return '$_temp0';
  }

  @override
  String get remindMe => 'Напоминать о повторении';

  @override
  String get remindMeAbout =>
      'В дни, когда вас ждут ходы. Без тренировок прекращается через две недели.';

  @override
  String get remindAt => 'Примерно в какое время';

  @override
  String get remindersRefused =>
      'Устройство не разрешает Tabiya показывать уведомления. Это можно разрешить в настройках.';

  @override
  String get openPhoneSettings => 'Открыть настройки устройства';

  @override
  String reminderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хода ждут вас',
      many: '$count ходов ждут вас',
      few: '$count хода ждут вас',
      one: '$count ход ждёт вас',
    );
    return '$_temp0';
  }

  @override
  String reminderText(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Повторение займёт около $minutes минуты.',
      many: 'Повторение займёт около $minutes минут.',
      few: 'Повторение займёт около $minutes минут.',
      one: 'Повторение займёт около $minutes минуты.',
    );
    return '$_temp0';
  }

  @override
  String get reminderLast => 'Это последнее напоминание, пока вы снова не откроете Tabiya.';

  @override
  String get yourData => 'Ваши данные';

  @override
  String get yourDataAbout =>
      'Всё выученное хранится на этом устройстве, и Tabiya никуда это не отправляет. Иногда сохраняйте копию, особенно перед сменой устройства.';

  @override
  String get yourDataInBackup =>
      'Если устройство делает резервные копии в iCloud или на компьютер, данные есть и там.';

  @override
  String get yourDataNow => 'Сохранить копию или восстановить данные';

  @override
  String get saveCopy => 'Сохранить копию';

  @override
  String get saveCopyAbout =>
      'Один файл со всем прогрессом, партиями и настройками. Куда его положить, выбираете вы.';

  @override
  String get restoreCopy => 'Восстановить из копии';

  @override
  String get restoreCopyAbout => 'Выберите сохранённый ранее файл.';

  @override
  String get copySaved => 'Копия сохранена.';

  @override
  String get copyRestored => 'Данные восстановлены из копии.';

  @override
  String get copyIsOther => 'Этот файл не является копией Tabiya.';

  @override
  String get copyIsDamaged => 'Копия повреждена и не может быть использована. Ничего не изменено.';

  @override
  String get copyIsNewer => 'Эта копия из более новой версии Tabiya. Сначала обновите приложение.';

  @override
  String get copyFailed =>
      'Не получилось. Проверьте, достаточно ли свободного места, и попробуйте снова. Ничего не изменено.';

  @override
  String get restoreQuestion => 'Восстановить из этой копии?';

  @override
  String copyHolds(int lines, int lessons, int puzzles, int games) {
    String _temp0 = intl.Intl.pluralLogic(
      lines,
      locale: localeName,
      other: '$lines варианта',
      many: '$lines вариантов',
      few: '$lines варианта',
      one: '$lines вариант',
    );
    String _temp1 = intl.Intl.pluralLogic(
      lessons,
      locale: localeName,
      other: '$lessons урока',
      many: '$lessons уроков',
      few: '$lessons урока',
      one: '$lessons урок',
    );
    String _temp2 = intl.Intl.pluralLogic(
      puzzles,
      locale: localeName,
      other: '$puzzles решённой задачи',
      many: '$puzzles решённых задач',
      few: '$puzzles решённые задачи',
      one: '$puzzles решённая задача',
    );
    String _temp3 = intl.Intl.pluralLogic(
      games,
      locale: localeName,
      other: '$games законченной партии',
      many: '$games законченных партий',
      few: '$games законченные партии',
      one: '$games законченная партия',
    );
    return 'В ней: $_temp0, $_temp1, $_temp2 и $_temp3.';
  }

  @override
  String copyLastUsed(String date) {
    return 'Последняя тренировка: $date.';
  }

  @override
  String get restoreWarning => 'Она заменит всё на этом устройстве, включая настройки.';

  @override
  String get replace => 'Восстановить';

  @override
  String sourceAt(String address) {
    return 'Исходный код этой версии: $address';
  }

  @override
  String get otherReplies => 'Другие ответы';

  @override
  String otherRepliesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось выучить $count ответа',
      many: 'Осталось выучить $count ответов',
      few: 'Осталось выучить $count ответа',
      one: 'Осталось выучить $count ответ',
    );
    return '$_temp0';
  }

  @override
  String get otherRepliesDone => 'Все другие ответы выучены';

  @override
  String get otherRepliesAbout =>
      'Что ещё может сыграть соперник в этом варианте и ваш лучший ответ на это. Выученные ответы возвращаются в повторениях и тестах.';

  @override
  String get learnNextReply => 'Выучить следующий';

  @override
  String replyTitle(String move) {
    return 'Что, если $move?';
  }

  @override
  String replyAfterMove(String move) {
    return 'После $move';
  }

  @override
  String get replyAtStart => 'На первом ходу';

  @override
  String replyInThisLine(String move) {
    return 'Этот вариант отвечает на $move.';
  }

  @override
  String replyShare(int percent) {
    return 'Так играют $percent%';
  }

  @override
  String get replyRare => 'Играют редко';

  @override
  String get replyBest => 'Первый выбор движка';

  @override
  String get replyMistake => 'Ошибка';

  @override
  String get replyBlunder => 'Грубая ошибка';

  @override
  String get replyFalls => 'Попадает в ловушку';

  @override
  String get replyTraps => 'Ставит ловушку';

  @override
  String replyTaught(String line) {
    return 'Отдельный вариант: $line';
  }

  @override
  String replyIdeaShare(int percent) {
    return 'Этот ход выбирают $percent из 100 игроков.';
  }

  @override
  String get replyIdeaRare => 'Этот ход выбирают немногие.';

  @override
  String get replyIdeaBest => 'Это первый выбор движка.';

  @override
  String get replyIdeaMistake => 'Это ошибка, и сейчас вы увидите почему.';

  @override
  String get replyIdeaFalls => 'Берёт то, что только кажется бесплатным.';

  @override
  String get replyIdeaTraps => 'Естественный ответ здесь неудачен, так что будьте внимательны.';

  @override
  String get replyIdeaSound => 'Это крепкий ход, так что держите ответ наготове.';

  @override
  String replyNot(String move, String text) {
    return 'Только не $move. $text';
  }

  @override
  String replyStands(String evaluation) {
    return 'В конце этого варианта: $evaluation.';
  }

  @override
  String get replyMates => 'Заканчивается матом.';

  @override
  String get factSame => 'Тот же ход, что и в знакомом вам варианте.';

  @override
  String get factTakesBack => 'Берёт в ответ.';

  @override
  String factTakes(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return 'Берёт $_temp0 на $square.';
  }

  @override
  String get factCheck => 'Даёт шах.';

  @override
  String get factCastles => 'Уводит короля в безопасное место и вводит в игру ладью.';

  @override
  String factPins(String piece, String square, String behind) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    String _temp1 = intl.Intl.selectLogic(behind, {'queen': 'ферзём', 'other': 'королём'});
    return 'Связывает $_temp0 на $square с $_temp1.';
  }

  @override
  String factAttacks(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return 'Атакует $_temp0 на $square.';
  }

  @override
  String factProtects(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return 'Защищает $_temp0 на $square.';
  }

  @override
  String factSaves(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return 'Уводит $_temp0 из-под удара.';
  }

  @override
  String factDevelops(String piece) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешку',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладью',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return 'Вводит в игру $_temp0.';
  }

  @override
  String factLetsOut(String piece, String square) {
    String _temp0 = intl.Intl.selectLogic(piece, {
      'pawn': 'пешки',
      'knight': 'коня',
      'bishop': 'слона',
      'rook': 'ладьи',
      'queen': 'ферзя',
      'other': 'короля',
    });
    return 'Освобождает место для $_temp0 на $square.';
  }

  @override
  String factCentre(String square) {
    return 'Борется за поле $square в центре.';
  }

  @override
  String stepReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выучить $count других ответа',
      many: 'Выучить $count других ответов',
      few: 'Выучить $count других ответа',
      one: 'Выучить $count другой ответ',
    );
    return '$_temp0';
  }

  @override
  String get stepRepliesDone => 'Другие ответы выучены';

  @override
  String replyMet(String side, String move) {
    String _temp0 = intl.Intl.selectLogic(side, {'white': 'Белые', 'other': 'Чёрные'});
    return '$_temp0 ушли из вашего варианта ходом $move. Можно выучить ответ.';
  }

  @override
  String get learnReply => 'Выучить ответ';

  @override
  String get unsoundNote =>
      'Скажем честно: против лучших ответов этот гамбит проигрывает. Он приносит победы, потому что эти ответы трудно найти.';

  @override
  String get unsoundTag => 'Движок ему не доверяет';
}
