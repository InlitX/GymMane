// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get languageName => 'Русский';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% к прошлому месяцу';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Уровень $level · $streak';
  }

  @override
  String get save => 'СОХРАНИТЬ';

  @override
  String get cancel => 'Отмена';

  @override
  String get cancelCaps => 'ОТМЕНА';

  @override
  String get deleteCaps => 'УДАЛИТЬ';

  @override
  String get done => 'ГОТОВО';

  @override
  String get set => 'Задать';

  @override
  String get home => 'ГЛАВНАЯ';

  @override
  String get progress => 'ПРОГРЕСС';

  @override
  String get exercises => 'УПРАЖНЕНИЯ';

  @override
  String get settings => 'НАСТРОЙКИ';

  @override
  String get today => 'СЕГОДНЯ';

  @override
  String get thisWeek => 'ЭТА НЕДЕЛЯ';

  @override
  String get recommended => 'РЕКОМЕНДУЕМ';

  @override
  String get goal => 'ЦЕЛЬ';

  @override
  String get volume => 'ОБЪЁМ';

  @override
  String get setsToday => 'ПОДХОДОВ СЕГОДНЯ';

  @override
  String get prs => 'РЕКОРДЫ';

  @override
  String get todaysFocus => 'ФОКУС ДНЯ';

  @override
  String get todaysRoutine => 'ПРОГРАММА НА СЕГОДНЯ';

  @override
  String get startWorkout => 'НАЧАТЬ ТРЕНИРОВКУ';

  @override
  String get routines => 'ПРОГРАММЫ';

  @override
  String get tools => 'ИНСТРУМЕНТЫ';

  @override
  String get firstSessionHint => 'Выбери мышцы и запиши первую тренировку';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n упражнения',
      many: '$n упражнений',
      few: '$n упражнения',
      one: '$n упражнение',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'ЖИМОВОЙ ДЕНЬ';

  @override
  String get pullDay => 'ТЯГОВЫЙ ДЕНЬ';

  @override
  String get legDay => 'ДЕНЬ НОГ';

  @override
  String get pushFocus => 'Грудь · Плечи · Трицепс';

  @override
  String get pullFocus => 'Спина · Бицепс · Трапеции';

  @override
  String get legFocus => 'Квадрицепс · Задняя поверхность бедра · Ягодицы';

  @override
  String get train => 'ТРЕНИРОВКА';

  @override
  String get step1 => 'ШАГ 1 ИЗ 2';

  @override
  String get step2 => 'ШАГ 2 ИЗ 2';

  @override
  String get chooseFocus => 'ВЫБЕРИ ФОКУС';

  @override
  String get buildSession => 'СОБЕРИ ТРЕНИРОВКУ';

  @override
  String get tapMuscles => 'Нажми на мышцы, которые хочешь нагрузить — спереди и сзади.';

  @override
  String get continueBtn => 'ДАЛЬШЕ';

  @override
  String get nothingForFocus => 'Для этого фокуса пока ничего нет';

  @override
  String get goBackPick => 'Вернись и выбери мышцу, для которой в библиотеке есть упражнения.';

  @override
  String pickedHint(int n) {
    return 'Мы собрали тренировку за тебя — нажми, чтобы добавить или убрать любое из $n упражнений.';
  }

  @override
  String get pickAnExercise => 'ВЫБЕРИ УПРАЖНЕНИЕ';

  @override
  String get searchAllExercises => 'Найти любое упражнение…';

  @override
  String get noExercisesMatch => 'Ничего не найдено';

  @override
  String get createItInstead => 'Создать своё упражнение';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n УПРАЖНЕНИЯ',
      many: '$n УПРАЖНЕНИЙ',
      few: '$n УПРАЖНЕНИЯ',
      one: '$n УПРАЖНЕНИЕ',
    );
    return 'СТАРТ · $_temp0';
  }

  @override
  String get inProgress => 'ИДЁТ';

  @override
  String get paused => 'ПАУЗА';

  @override
  String get last => 'ПРОШЛЫЙ';

  @override
  String get rest => 'ОТДЫХ';

  @override
  String get skip => 'ПРОПУСТИТЬ';

  @override
  String get addSet => '+ ПОДХОД';

  @override
  String get finishSession => 'ЗАВЕРШИТЬ';

  @override
  String get setDone => 'ПОДХОД СДЕЛАН';

  @override
  String get nextExercise => 'СЛЕДУЮЩЕЕ УПРАЖНЕНИЕ';

  @override
  String get dropExerciseAction => 'Убрать упражнение';

  @override
  String get restOff => 'Выключен';

  @override
  String get miniRest => 'Отдых в рест-паузе и кластере';

  @override
  String get miniRestHint => 'Перед подходами rest-pause или cluster';

  @override
  String get gymPass => 'Абонемент в зал';

  @override
  String get gymPassEmpty => 'Храните здесь код своего зала и проходите без карты';

  @override
  String get gymPassAdd => 'Добавить абонемент';

  @override
  String get gymPassScan => 'Сфотографировать код';

  @override
  String get gymPassScanHint => 'Камерой телефона';

  @override
  String get gymPassPhoto => 'Из фото или скриншота';

  @override
  String get gymPassPhotoHint => 'Например, скриншот из приложения вашего зала';

  @override
  String get gymPassType => 'Ввести номер';

  @override
  String get gymPassTypeHint => 'Для штрихкодов: номер, напечатанный под ним';

  @override
  String get gymPassNotFound => 'На этом изображении нет QR-кода. Попробуйте более чёткое или введите номер.';

  @override
  String get gymPassName => 'Название зала';

  @override
  String get gymPassDefaultName => 'Мой зал';

  @override
  String get gymPassCode => 'Код';

  @override
  String get gymPassFormat => 'Тип кода';

  @override
  String get gymPassInvalid => 'Этот номер не подходит для этого типа кода';

  @override
  String get gymPassShowHint => 'Поднесите к считывателю. Яркость поднимется сама.';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => 'Абонемент удалён';

  @override
  String get gymPassEdit => 'Изменить абонемент';

  @override
  String get gymPassShow => 'Показать на входе';

  @override
  String get gymPassPrivate => 'Хранится только на вашем телефоне. Ничего не загружается.';

  @override
  String get gymPassColor => 'Цвет';

  @override
  String get gymPassRescan => 'Считать код заново';

  @override
  String get gymPassReading => 'Считываем код…';

  @override
  String get gymPassSettingHint => 'Карта зала в профиле';

  @override
  String get gymPassMember => 'Участник';

  @override
  String get widgetHintActivity => 'Ваша карта тренировочных дней';

  @override
  String get widgetHintStats => 'Серия, объём и тренировки за неделю';

  @override
  String get widgetHintBody => 'Мышцы, которые вы проработали';

  @override
  String get widgetHintToday => 'Коротко: тренировались ли вы сегодня?';

  @override
  String get widgetHintWeek => 'План недели по дням';

  @override
  String get supportHintBug => 'Расскажите на GitHub, что сломалось';

  @override
  String get supportHintFeature => 'Предложите идею для приложения';

  @override
  String get supportHintStar => 'Помогает другим его найти';

  @override
  String get supportHintCoffee => 'Поддержка разработки. Бесплатно и без рекламы';

  @override
  String get bodyweightNoteHint => 'Добавьте заметку: самочувствие, что пробуете… (необязательно)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Использовать $unit в этом упражнении';
  }

  @override
  String get setCol => '№';

  @override
  String get repsCol => 'ПОВТОРЫ';

  @override
  String weightCol(String unit) {
    return 'ВЕС ($unit)';
  }

  @override
  String get repsTitle => 'ПОВТОРЫ';

  @override
  String weightTitle(String unit) {
    return 'ВЕС ($unit)';
  }

  @override
  String get sessionComplete => 'ТРЕНИРОВКА ЗАПИСАНА';

  @override
  String get finishHeadlinePr => 'Новый личный рекорд';

  @override
  String get finishHeadlineGoal => 'Недельная цель взята';

  @override
  String get finishHeadlineStreak => 'Серия продолжается';

  @override
  String get finishHeadlineDefault => 'Ещё одна в копилку';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs упражнениях',
      many: '$prs упражнениях',
      few: '$prs упражнениях',
      one: '$prs упражнении',
    );
    return 'Ты поднял больше, чем когда-либо, в $_temp0. Теперь это в твоих рекордах.';
  }

  @override
  String get finishBodyGoal => 'Ты сделал столько тренировок, сколько наметил на эту неделю.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak дн. подряд. Самое трудное — не останавливаться.';
  }

  @override
  String get finishBodyDefault => 'Записано и учтено. Цифры двигает регулярность.';

  @override
  String get vsLastTime => 'ПО СРАВНЕНИЮ С ПРОШЛЫМ РАЗОМ';

  @override
  String get firstTime => 'Записано впервые';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n нового рекорда',
      many: '$n новых рекордов',
      few: '$n новых рекорда',
      one: '$n новый рекорд',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'ДЛИТЕЛЬНОСТЬ';

  @override
  String get setsCaps => 'ПОДХОДЫ';

  @override
  String exerciseXofY(int i, int n) {
    return 'УПРАЖНЕНИЕ $i ИЗ $n';
  }

  @override
  String get decrease => 'Уменьшить';

  @override
  String get increase => 'Увеличить';

  @override
  String markSet(int n) {
    return 'Отметить подход $n как выполненный';
  }

  @override
  String get pauseWorkout => 'Поставить тренировку на паузу';

  @override
  String get resumeWorkout => 'Продолжить тренировку';

  @override
  String get discardTitle => 'Отменить тренировку?';

  @override
  String get discardBody => 'Подходы этой тренировки будут потеряны.';

  @override
  String get keepTraining => 'Продолжить';

  @override
  String get discard => 'Отменить';

  @override
  String get notifRestChannel => 'Таймер отдыха';

  @override
  String get notifRestChannelWhy => 'Сообщает, когда отдых между подходами закончился';

  @override
  String get notifAlertChannel => 'Таймер отдыха (сигнал)';

  @override
  String get notifAlertChannelWhy => 'Показывает баннер, как только отдых закончился';

  @override
  String get restOverTitle => 'Отдых окончен';

  @override
  String get restOverBody => 'Возвращайся — следующий подход ждёт.';

  @override
  String get allTimeSessions => 'ТРЕНИРОВОК';

  @override
  String get allTimeTime => 'ВРЕМЯ';

  @override
  String get allTimeSets => 'ПОДХОДОВ';

  @override
  String get consistency => 'РЕГУЛЯРНОСТЬ';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'записано $n тренировки',
      many: 'записано $n тренировок',
      few: 'записаны $n тренировки',
      one: 'записана $n тренировка',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return 'серия: $n дн.';
  }

  @override
  String get bodyweight => 'ВЕС ТЕЛА';

  @override
  String get logBodyweight => 'ЗАПИСАТЬ ВЕС';

  @override
  String get trackWeight => 'Следи за своим весом со временем';

  @override
  String get muscleMap => 'КАРТА МЫШЦ';

  @override
  String get bodyMap => 'Карта тела';

  @override
  String get days7 => '7Д';

  @override
  String get days30 => '30Д';

  @override
  String get days90 => '90Д';

  @override
  String get days365 => '1Г';

  @override
  String get daysAll => 'Всё';

  @override
  String get weeklyAvgTitle => 'Среднее за неделю';

  @override
  String weekOfDate(String date) {
    return 'Неделя с $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change за этот период';
  }

  @override
  String get heatLow => 'Без нагрузки';

  @override
  String get heatHigh => 'Полный объём';

  @override
  String get muscleMapEmpty => 'Запиши тренировку — и тело начнёт подсвечиваться здесь.';

  @override
  String get muscleSeeExercises => 'Упражнения';

  @override
  String get muscleMapHint => 'Нажми на мышцу, чтобы увидеть, сколько ей досталось.';

  @override
  String muscleMapBehind(String names) {
    return 'Отстают: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% от цели';
  }

  @override
  String get muscleSplit => 'РАСПРЕДЕЛЕНИЕ ОБЪЁМА';

  @override
  String get personalRecords => 'ЛИЧНЫЕ РЕКОРДЫ';

  @override
  String get strength1rm => 'СИЛА · ОЦЕНКА 1ПМ';

  @override
  String get strengthEmpty => 'Запиши упражнение дважды — и здесь появится кривая силы.';

  @override
  String oneRmEst(String w) {
    return '1ПМ ≈ $w';
  }

  @override
  String get restDayShort => 'День отдыха';

  @override
  String get restDay => 'День отдыха — ничего не записано.';

  @override
  String get delete => 'Удалить';

  @override
  String get deleteEntry => 'Удалить эту запись?';

  @override
  String deleteEntryBody(String name) {
    return '«$name» исчезнет из этого дня, а также из рекордов и графиков.';
  }

  @override
  String get bodyweightHistory => 'ИСТОРИЯ';

  @override
  String get exercisesCaps => 'УПРАЖНЕНИЯ';

  @override
  String get timeCaps => 'ВРЕМЯ';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n упражнения в твоей библиотеке',
      many: '$n упражнений в твоей библиотеке',
      few: '$n упражнения в твоей библиотеке',
      one: '$n упражнение в твоей библиотеке',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Поиск упражнений';

  @override
  String get muscleFilter => 'МЫШЦА';

  @override
  String get levelFilter => 'УРОВЕНЬ';

  @override
  String get kindLabel => 'ТИП';

  @override
  String get kindStrength => 'Силовые';

  @override
  String get kindCalisthenics => 'Калистеника';

  @override
  String get kindCardio => 'Кардио';

  @override
  String get kindStretch => 'Растяжка';

  @override
  String get newExercise => 'НОВОЕ УПРАЖНЕНИЕ';

  @override
  String get exerciseName => 'Название упражнения';

  @override
  String get equipmentLabel => 'ИНВЕНТАРЬ';

  @override
  String get addExercise => 'ДОБАВИТЬ УПРАЖНЕНИЕ';

  @override
  String get advanced => 'ДОПОЛНИТЕЛЬНО';

  @override
  String get demoMedia => 'ДЕМО';

  @override
  String get addMedia => 'Добавить медиа';

  @override
  String get mediaHint => 'Изображение, GIF или видео';

  @override
  String get changeMedia => 'Заменить';

  @override
  String get videoSelected => 'Видео выбрано';

  @override
  String get favouritesOnly => 'Избранное';

  @override
  String get noFavouritesYet => 'Пока нет избранного';

  @override
  String get noFavouritesHint => 'Нажми на звёздочку у упражнения, чтобы оно осталось здесь.';

  @override
  String get clearFilters => 'Сбросить фильтры';

  @override
  String get quickAddAmount => 'Сколько ты съел';

  @override
  String get homeCardsTitle => 'Карточки на главной';

  @override
  String get homeCardsHint => 'Что включишь, появится на главной';

  @override
  String get homeCardFocus => 'Сегодня';

  @override
  String get homeCardSteps => 'Шаги';

  @override
  String get homeCardWeek => 'Эта неделя';

  @override
  String get homeCardRoutines => 'Программы';

  @override
  String get homeCardRecommended => 'Рекомендации';

  @override
  String get textSizeSetting => 'Размер текста';

  @override
  String get textSizeSmall => 'Мелкий';

  @override
  String get textSizeNormal => 'Обычный';

  @override
  String get textSizeLarge => 'Крупный';

  @override
  String get textSizeHint => 'Поверх размера текста телефона';

  @override
  String get calmMotionSetting => 'Меньше анимаций';

  @override
  String get calmMotionHint => 'Экраны появляются без скольжения';

  @override
  String get dishArchive => 'В архив';

  @override
  String get dishUnarchive => 'Восстановить';

  @override
  String get dishArchivedToast => 'Блюдо в архиве';

  @override
  String get filterShowLabel => 'Показать';

  @override
  String get noExercisesFound => 'Упражнения не найдены';

  @override
  String get noExercisesHint => 'Попробуй другой запрос или сбрось фильтры.';

  @override
  String get personalRecord => 'ЛИЧНЫЙ РЕКОРД';

  @override
  String get history => 'ИСТОРИЯ';

  @override
  String get noHistory => 'Тренировок пока нет. Записывай это упражнение, чтобы здесь появилась история.';

  @override
  String get notes => 'ЗАМЕТКИ';

  @override
  String get notePlaceholder => 'Подсказки, настройка, ощущения…';

  @override
  String notHere(String gear, String place) {
    return 'Нет «$gear» в «$place»';
  }

  @override
  String get notHereWhy => 'Замени на упражнение с инвентарём, который доступен сегодня.';

  @override
  String get altHere => 'ЧТО МОЖНО ДЕЛАТЬ ЗДЕСЬ';

  @override
  String get places => 'МОИ МЕСТА';

  @override
  String get placesHint =>
      'Укажи, что есть в каждом месте, и библиотека покажет только то, что там реально можно сделать.';

  @override
  String get placeAll => 'Везде';

  @override
  String get placeNew => 'Новое место';

  @override
  String get placeNamePlaceholder => 'Дом, зал, парк…';

  @override
  String get placeGearLabel => 'ЧТО ТАМ ЕСТЬ';

  @override
  String placeExercises(int n) {
    return 'Упражнений здесь: $n';
  }

  @override
  String get placeEmptyTitle => 'Тренируйся где угодно';

  @override
  String get placeEmptyBody =>
      'Место — это список инвентаря, который там есть. Выбери одно для начала, потом отредактируешь.';

  @override
  String get placeDeleteTitle => 'Удалить место';

  @override
  String get placeDeleteBody => 'Удалится только место — упражнения и тренировки останутся.';

  @override
  String get placeGym => 'Зал';

  @override
  String get placeHome => 'Дом';

  @override
  String get placeOutdoors => 'Улица';

  @override
  String get placeFilterLabel => 'МЕСТО';

  @override
  String get noGearOnly => 'Без инвентаря';

  @override
  String placeActive(String name) {
    return 'Тренируешься здесь: $name';
  }

  @override
  String get journal => 'ДНЕВНИК';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n заметки',
      many: '$n заметок',
      few: '$n заметки',
      one: '$n заметка',
      zero: 'Нет заметок',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Заметка';

  @override
  String get noteKindPlan => 'План';

  @override
  String get noteKindDone => 'Победа';

  @override
  String get noteKindPain => 'Болячка';

  @override
  String get noteFilterAll => 'Все';

  @override
  String get newNote => 'Новая заметка';

  @override
  String get editNote => 'Изменить заметку';

  @override
  String get addNote => 'ДОБАВИТЬ ЗАМЕТКУ';

  @override
  String get noteEmptyTitle => 'Пока ничего не записано';

  @override
  String get noteEmptyBody =>
      'Подсказки, планы на следующий раз, ощущения от тренировки — с фото или видео, если хочешь.';

  @override
  String get noteNoneForExercise => 'Заметок по этому упражнению пока нет.';

  @override
  String get noteKindLabel => 'ТИП';

  @override
  String get noteTextLabel => 'ЗАМЕТКА';

  @override
  String get noteDateLabel => 'ДАТА';

  @override
  String get noteExerciseLabel => 'УПРАЖНЕНИЕ';

  @override
  String get noteMediaLabel => 'ФОТО И ВИДЕО';

  @override
  String get noteGeneral => 'Без упражнения';

  @override
  String get noteAttach => 'Прикрепить';

  @override
  String get noteRemoveMedia => 'Убрать вложение';

  @override
  String get deleteNoteTitle => 'Удалить заметку';

  @override
  String get deleteNoteBody => 'Заметка и всё вложенное исчезнут навсегда.';

  @override
  String get noteToday => 'Сегодня';

  @override
  String get noteYesterday => 'Вчера';

  @override
  String get noteAllNotes => 'Все заметки';

  @override
  String get noteCalendar => 'Календарь';

  @override
  String get noteNoneOnDay => 'В этот день ничего не записано';

  @override
  String get noteAddOnDay => 'Заметка на этот день';

  @override
  String get notePrevMonth => 'Предыдущий месяц';

  @override
  String get noteNextMonth => 'Следующий месяц';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n заметки в этом месяце',
      many: '$n заметок в этом месяце',
      few: '$n заметки в этом месяце',
      one: '$n заметка в этом месяце',
      zero: 'В этом месяце нет заметок',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'ЗАМЕРЫ';

  @override
  String get measuresHint => 'От шеи до икр — следи за изменениями тела, а не только за весом штанги.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n замера',
      many: '$n замеров',
      few: '$n замера',
      one: '$n замер',
      zero: 'Ничего не записано',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Ещё не записано';

  @override
  String get measureHistory => 'ИСТОРИЯ';

  @override
  String get measureNeck => 'Шея';

  @override
  String get measureShoulders => 'Плечи';

  @override
  String get measureChest => 'Грудь';

  @override
  String get measureArm => 'Рука';

  @override
  String get measureForearm => 'Предплечье';

  @override
  String get measureWaist => 'Талия';

  @override
  String get measureHips => 'Бёдра';

  @override
  String get measureThigh => 'Бедро';

  @override
  String get measureCalf => 'Икра';

  @override
  String get measureBodyfat => 'Процент жира';

  @override
  String get timeline => 'ЛЕНТА';

  @override
  String get hidePhotos => 'Скрыть фото';

  @override
  String get showPhotos => 'Показать фото';

  @override
  String get timelineHint => 'Та же поза, то же место, тот же свет. Через год сам не поверишь.';

  @override
  String get timelineEmptyTitle => 'Первое фото запускает отсчёт';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n фото',
      many: '$n фото',
      few: '$n фото',
      one: '$n фото',
      zero: 'Нет фото',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Спереди';

  @override
  String get poseSide => 'Сбоку';

  @override
  String get poseBack => 'Сзади';

  @override
  String get photoEvery => 'НАПОМИНАТЬ';

  @override
  String photoEveryDays(int n) {
    return 'Раз в $n дн.';
  }

  @override
  String get photoEveryOff => 'Никогда';

  @override
  String get timelineEvery => 'ГРУППИРОВАТЬ КАЖДЫЕ';

  @override
  String get custom => 'Другое';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Следующее фото через $n дня',
      many: 'Следующее фото через $n дней',
      few: 'Следующее фото через $n дня',
      one: 'Следующее фото через $n день',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Пора сделать фото — прямо сегодня';

  @override
  String get addTodayPhotos => 'ДОБАВИТЬ ФОТО ЗА СЕГОДНЯ';

  @override
  String posePhoto(String pose) {
    return 'Фото: $pose';
  }

  @override
  String get compare => 'СРАВНИТЬ';

  @override
  String get compareNeedTwo => 'Сними одну и ту же позу в два разных дня — и сможешь сравнить их здесь.';

  @override
  String dayNumber(int n) {
    return 'День $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'разница $n дня',
      many: 'разница $n дней',
      few: 'разница $n дня',
      one: 'разница $n день',
      zero: 'Тот же день',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Удалить этот день';

  @override
  String get deleteDayBody => 'Его фото уйдут вместе с ним, навсегда.';

  @override
  String get timelinePhotos => 'Фото';

  @override
  String get timelineBody => 'Карта мышц';

  @override
  String get timelineBodyEmpty =>
      'Запиши тренировку — и карта мышц начнёт заполняться здесь, без всяких фото.';

  @override
  String get timelineBodyHint => 'Построена по твоим подходам — ничего загружать не нужно.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки',
      many: '$n тренировок',
      few: '$n тренировки',
      one: '$n тренировка',
      zero: 'Нет тренировок',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Фото прогресса';

  @override
  String get notifPhotoChannelWhy => 'Напоминание, когда пора сделать следующее фото прогресса.';

  @override
  String get notifPhotoTitle => 'Пора сделать фото прогресса';

  @override
  String notifPhotoBody(int n) {
    return '$n дн. с прошлого раза. Та же поза, тот же свет.';
  }

  @override
  String get share => 'ПОДЕЛИТЬСЯ';

  @override
  String get sharePick => 'Что показать?';

  @override
  String get shareStreak => 'Серию и регулярность';

  @override
  String get shareBody => 'Проработанные мышцы';

  @override
  String get shareCompare => 'До и после';

  @override
  String get shareHint =>
      'Карточка собирается на твоём телефоне. Никуда ничего не уйдёт, пока сам не выберешь куда.';

  @override
  String get shareFailed => 'Не удалось собрать карточку';

  @override
  String get shareWeekOf => 'ПОСЛЕДНИЕ 7 ДНЕЙ';

  @override
  String get shareStreakLabel => 'ДНЕЙ ПОДРЯД';

  @override
  String get shareSessionsLabel => 'ТРЕНИРОВОК';

  @override
  String get shareVolumeLabel => 'ОБЪЁМ';

  @override
  String get restForExercise => 'ОТДЫХ ДЛЯ ЭТОГО УПРАЖНЕНИЯ';

  @override
  String get restUsingDefault => 'Как по умолчанию';

  @override
  String get restCustom => 'Только для этого';

  @override
  String get setType => 'ТИП ПОДХОДА';

  @override
  String get setTypeNormal => 'Рабочий';

  @override
  String get setTypeWarmup => 'Разминочный';

  @override
  String get setTypeDrop => 'Дроп-сет';

  @override
  String get setTypeFailure => 'До отказа';

  @override
  String get addWarmup => 'РАЗМИНКА';

  @override
  String platesPerSide(String plates) {
    return 'На сторону: $plates';
  }

  @override
  String get howTo => 'КАК ДЕЛАТЬ';

  @override
  String get similar => 'ПОХОЖИЕ';

  @override
  String get primaryLabel => 'ОСНОВНЫЕ';

  @override
  String get secondaryLabel => 'ВСПОМОГАТЕЛЬНЫЕ';

  @override
  String get none => 'Нет';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n подхода',
      many: '$n подходов',
      few: '$n подхода',
      one: '$n подход',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return 'объём $v';
  }

  @override
  String get weeklyPlan => 'ПЛАН НА НЕДЕЛЮ';

  @override
  String get yourRoutines => 'ТВОИ ПРОГРАММЫ';

  @override
  String get noRoutines => 'Программ пока нет. Создай одну и добавь упражнения.';

  @override
  String get newRoutine => 'НОВАЯ ПРОГРАММА';

  @override
  String get routineName => 'Название программы';

  @override
  String get schedule => 'РАСПИСАНИЕ';

  @override
  String get addFromList => 'Добавь упражнения из списка ниже.';

  @override
  String get addExercises => 'Добавить упражнения';

  @override
  String get deleteRoutine => 'Удалить эту программу?';

  @override
  String exercisesWithCount(int n) {
    return 'УПРАЖНЕНИЯ · $n';
  }

  @override
  String setDay(String day) {
    return 'НАЗНАЧИТЬ НА $day';
  }

  @override
  String get newRoutineName => 'Новая программа';

  @override
  String get dragToReorder =>
      'Потяни за ручку с точками, чтобы изменить порядок — в этом порядке ты и тренируешься.';

  @override
  String reorderHandle(String name) {
    return 'Переместить $name';
  }

  @override
  String get removeFromRoutine => 'Убрать из программы';

  @override
  String get dropExercise => 'Убрать это упражнение?';

  @override
  String dropExerciseBody(String name) {
    return '«$name» уйдёт из этой тренировки. Ничего записанного не потеряется.';
  }

  @override
  String get drop => 'Убрать';

  @override
  String get resetData => 'Удалить все мои данные';

  @override
  String get resetTitle => 'Удалить всё?';

  @override
  String get resetBody =>
      'Тренировки, рекорды, программы, заметки и профиль. Это необратимо — сначала выгрузи резервную копию, если она может понадобиться.';

  @override
  String get resetConfirm => 'Удалить всё';

  @override
  String get resetDone => 'Все данные удалены';

  @override
  String get support => 'ПОДДЕРЖКА';

  @override
  String get reportBug => 'Сообщить об ошибке';

  @override
  String get requestFeature => 'Предложить функцию';

  @override
  String get starOnGithub => 'Звезда на GitHub';

  @override
  String get buyCoffee => 'Купить мне кофе';

  @override
  String get cantOpenLink => 'Не удалось открыть ссылку';

  @override
  String get theme => 'Тема';

  @override
  String get darkTheme => 'Тёмная';

  @override
  String get lightTheme => 'Светлая';

  @override
  String get amoledTheme => 'Чёрная AMOLED';

  @override
  String get editDuration => 'Длительность тренировки';

  @override
  String get sessionName => 'Название тренировки';

  @override
  String get nameWorkout => 'Назвать';

  @override
  String get sessionNameHint => 'напр. Ноги, Жимы, Всё тело';

  @override
  String get secondaryPickHint => 'Отметь другие мышцы, которые работают в этом упражнении.';

  @override
  String get languageLabel => 'Язык';

  @override
  String get unitsLabel => 'Единицы';

  @override
  String get restTimer => 'Таймер отдыха';

  @override
  String get alarmBlockedTitle => 'Уведомления выключены';

  @override
  String get alarmBlockedBody => 'Сигнал отдыха не сработает при заблокированном экране';

  @override
  String get alarmBlockedAction => 'ВКЛЮЧИТЬ';

  @override
  String get alarmSound => 'Звук сигнала';

  @override
  String get alarmDefaultName => 'Стандартный';

  @override
  String get alarmSoundHint => 'Поставь свой — до 15 секунд';

  @override
  String get alarmChoose => 'Выбрать звук…';

  @override
  String get alarmPreview => 'Проиграть текущий звук';

  @override
  String get alarmReset => 'Вернуть стандартный';

  @override
  String get alarmTooLong => 'Этот звук длиннее 15 секунд';

  @override
  String get alarmInvalid => 'Не удалось прочитать этот аудиофайл';

  @override
  String alarmChanged(String name) {
    return 'Звук сигнала: «$name»';
  }

  @override
  String get alarmChangedDefault => 'Вернулись к стандартному звуку';

  @override
  String get addActivityWidget => 'Добавить виджет активности';

  @override
  String get addStatsWidget => 'Добавить виджет статистики';

  @override
  String get pinUnsupported => 'Добавь его из меню виджетов твоего лаунчера';

  @override
  String get background => 'Фон';

  @override
  String get bgNone => 'Нет';

  @override
  String get bgDots => 'Точки';

  @override
  String get bgGrid => 'Сетка';

  @override
  String get exportCsv => 'Выгрузить тренировки (CSV)';

  @override
  String get exportBackup => 'Выгрузить резервную копию (ZIP)';

  @override
  String get importBackup => 'Загрузить резервную копию';

  @override
  String get importHint =>
      'Выбери .zip (или старый .json), выгруженный из GymMane. Это заменит текущие данные вместе с медиа.';

  @override
  String get import => 'Загрузить';

  @override
  String get chooseFile => 'Выбрать файл';

  @override
  String get importFromApp => 'Импорт из другого приложения';

  @override
  String get importUnknownFormat => 'В файле нужны столбцы с датой, упражнением, числом повторений и весом';

  @override
  String get importZipNoWeights => 'В этом zip нет файла с весом';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Загружено $n взвешивания',
      many: 'Загружено $n взвешиваний',
      few: 'Загружено $n взвешивания',
      one: 'Загружено $n взвешивание',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Не удалось прочитать этот файл';

  @override
  String get importUnitTitle => 'В каких единицах этот файл?';

  @override
  String get importUnitBody => 'В этой выгрузке не сказано, в каких единицах указан вес.';

  @override
  String get importNothing => 'Нового для загрузки нет';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Загружено $n тренировки',
      many: 'Загружено $n тренировок',
      few: 'Загружены $n тренировки',
      one: 'Загружена $n тренировка',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'О GymMane';

  @override
  String get yourProfile => 'ТВОЙ ПРОФИЛЬ';

  @override
  String get autofills => 'Подставляется в калькуляторы';

  @override
  String get onbUnitsWhy =>
      'Для весов, замеров и расстояний. Это можно изменить в любой момент в Настройках.';

  @override
  String get nameLabel => 'ИМЯ';

  @override
  String get sexLabel => 'ПОЛ';

  @override
  String get macroProtein => 'БЕЛКИ';

  @override
  String get macroCarbs => 'УГЛЕВОДЫ';

  @override
  String get macroFat => 'ЖИРЫ';

  @override
  String get male => 'Мужской';

  @override
  String get female => 'Женский';

  @override
  String get ageLabel => 'ВОЗРАСТ';

  @override
  String get birthDate => 'Дата рождения';

  @override
  String get heightLabel => 'РОСТ';

  @override
  String get weightLabel => 'ВЕС';

  @override
  String get weeklyGoal => 'ЦЕЛЬ НА НЕДЕЛЮ';

  @override
  String get activityLabel => 'АКТИВНОСТЬ';

  @override
  String get addPhoto => 'Добавить фото';

  @override
  String get removePhoto => 'Убрать фото';

  @override
  String get takePhoto => 'Сделать фото';

  @override
  String get chooseGallery => 'Выбрать из галереи';

  @override
  String get backupImported => 'Резервная копия загружена';

  @override
  String get backupFailed => 'Не удалось прочитать эту копию';

  @override
  String get nothingToExport => 'Выгружать пока нечего — сначала запиши тренировку';

  @override
  String calculatorsCount(int n) {
    return 'Калькуляторов для твоих тренировок: $n';
  }

  @override
  String get result => 'РЕЗУЛЬТАТ';

  @override
  String get weightLifted => 'ПОДНЯТЫЙ ВЕС';

  @override
  String get repsPerformed => 'СДЕЛАНО ПОВТОРОВ';

  @override
  String get neck => 'ШЕЯ';

  @override
  String get waist => 'ТАЛИЯ';

  @override
  String get hip => 'БЁДРА (для женщин)';

  @override
  String get targetWeight => 'ЦЕЛЕВОЙ ВЕС';

  @override
  String get workingWeight => 'РАБОЧИЙ ВЕС';

  @override
  String get activityLevel => 'УРОВЕНЬ АКТИВНОСТИ';

  @override
  String get barWeight => 'ВЕС ГРИФА';

  @override
  String get perSide => 'НА СТОРОНУ';

  @override
  String get justTheBar => 'Только гриф.';

  @override
  String perSideCount(int n) {
    return '× $n на сторону';
  }

  @override
  String get toolNameRm => '1ПМ';

  @override
  String get toolNameBmi => 'ИМТ';

  @override
  String get toolNameCal => 'Калории';

  @override
  String get toolNameBf => 'Жир';

  @override
  String get toolNamePlate => 'Блины';

  @override
  String get toolNameWarmup => 'Разминка';

  @override
  String get toolTitleRm => 'Калькулятор 1ПМ';

  @override
  String get toolTitleBmi => 'Калькулятор ИМТ';

  @override
  String get toolTitleCal => 'Калории и БЖУ';

  @override
  String get toolTitleBf => 'Процент жира';

  @override
  String get toolTitlePlate => 'Калькулятор блинов';

  @override
  String get toolTitleWarmup => 'Разминочные подходы';

  @override
  String get toolHintRm => 'Оценка максимума на 1 повтор (формула Эпли)';

  @override
  String get toolHintCal => 'Оценка суточной нормы поддержания';

  @override
  String get toolHintBf => 'Оценка по методу ВМС США';

  @override
  String get toolHintPlate => 'Общий вес штанги';

  @override
  String get toolHintWarmup => 'Целевой рабочий вес';

  @override
  String get toolDescRm => 'Расчётный максимум на 1 повтор';

  @override
  String get toolDescBmi => 'Индекс массы тела';

  @override
  String get toolDescCal => 'Калории и БЖУ';

  @override
  String get toolDescBf => 'Процент жира в теле';

  @override
  String get toolDescPlate => 'Расчёт блинов на штангу';

  @override
  String get toolDescWarmup => 'Подводящие подходы';

  @override
  String get bmiUnderweight => 'Недовес';

  @override
  String get bmiNormal => 'Норма';

  @override
  String get bmiOverweight => 'Избыток';

  @override
  String get bmiObese => 'Ожирение';

  @override
  String get actSedentary => 'Сидячая';

  @override
  String get actLight => 'Лёгкая';

  @override
  String get actActive => 'Высокая';

  @override
  String get actModerate => 'Умеренная';

  @override
  String get actSedentaryHint => 'Сидячая работа, почти без тренировок';

  @override
  String get actLightHint => 'Тренируешься 1–2 дня в неделю';

  @override
  String get actModerateHint => 'Тренируешься 3–5 дней в неделю';

  @override
  String get actActiveHint => 'Тренируешься 6–7 дней в неделю или работаешь физически';

  @override
  String activityFromWorkouts(String level) {
    return 'По твоим тренировкам: $level';
  }

  @override
  String get activityUse => 'Применить';

  @override
  String get muscleChest => 'Грудь';

  @override
  String get muscleBack => 'Спина';

  @override
  String get muscleLowerBack => 'Поясница';

  @override
  String get muscleShoulders => 'Плечи';

  @override
  String get muscleBiceps => 'Бицепс';

  @override
  String get muscleTriceps => 'Трицепс';

  @override
  String get muscleForearm => 'Предплечье';

  @override
  String get muscleTrapezius => 'Трапеция';

  @override
  String get muscleAbdomen => 'Пресс';

  @override
  String get muscleObliques => 'Косые';

  @override
  String get muscleQuads => 'Квадрицепс';

  @override
  String get muscleHamstrings => 'Задняя поверхность бедра';

  @override
  String get muscleGlutes => 'Ягодицы';

  @override
  String get muscleCalves => 'Икры';

  @override
  String get mgChest => 'Грудь';

  @override
  String get mgBack => 'Спина';

  @override
  String get mgLegs => 'Ноги';

  @override
  String get mgShoulders => 'Плечи';

  @override
  String get mgArms => 'Руки';

  @override
  String get mgCore => 'Кор';

  @override
  String get equipBarbell => 'Штанга';

  @override
  String get equipDumbbell => 'Гантели';

  @override
  String get equipCable => 'Блок';

  @override
  String get equipMachine => 'Тренажёр';

  @override
  String get equipBodyweight => 'Свой вес';

  @override
  String get equipWeighted => 'С отягощением';

  @override
  String get equipBand => 'Резина';

  @override
  String get equipKettlebell => 'Гиря';

  @override
  String get equipRings => 'Кольца';

  @override
  String get equipOther => 'Другое';

  @override
  String get diffBeginner => 'Новичок';

  @override
  String get diffAdvanced => 'Продвинутый';

  @override
  String get diffIntermediate => 'Средний';

  @override
  String get about => 'О ПРИЛОЖЕНИИ';

  @override
  String version(String v) {
    return 'Версия $v';
  }

  @override
  String get freeForever => 'Бесплатно навсегда';

  @override
  String get freeForeverWhy => 'Без подписок, рекламы и платных ограничений.';

  @override
  String get fullyOffline => 'Полностью офлайн';

  @override
  String get fullyOfflineWhy => 'Без аккаунта и серверов. Твои тренировки не покидают этот телефон.';

  @override
  String get yoursToTake => 'Данные — твои';

  @override
  String get yoursToTakeWhy => 'Выгружай их в CSV когда захочешь и удали всё одним нажатием.';

  @override
  String get whatsInside => 'ЧТО ВНУТРИ';

  @override
  String exercisesInside(int n) {
    return '$n упражнений';
  }

  @override
  String get exercisesInsideWhy => 'Каждое с анимацией и пошаговой инструкцией.';

  @override
  String get calculatorsInside => '12 калькуляторов';

  @override
  String get calculatorsInsideWhy =>
      '1ПМ, блины, ИМТ, калории, жир, FFMI, разминка, вес по RPE и очки силы DOTS и Wilks — все по опубликованным формулам.';

  @override
  String get mathInside => 'Честная математика';

  @override
  String get mathInsideWhy =>
      'Объём, рекорды и серии считаются по твоим подходам. Здесь ничего не нарисовано для красоты.';

  @override
  String get aboutToolsTitle => 'Калькуляторы';

  @override
  String get aboutToolsWhy => '1ПМ, блины, калории и другое — у каждого есть своя формула.';

  @override
  String get aboutContact => 'Связь и поддержка';

  @override
  String get writeToMe => 'Написать мне';

  @override
  String get streakCaps => 'СЕРИЯ';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'дня',
      many: 'дней',
      few: 'дня',
      one: 'день',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'СБРОС';

  @override
  String get welcomeKicker => 'ДОБРО ПОЖАЛОВАТЬ В';

  @override
  String get welcomeBlurb => 'Всё остаётся на твоём телефоне. Без аккаунта, без интернета, без оплаты.';

  @override
  String get welcomeStart => 'НАЧАТЬ';

  @override
  String onbStep(int i, int n) {
    return 'ШАГ $i ИЗ $n';
  }

  @override
  String get onbNameTitle => 'Как к тебе обращаться?';

  @override
  String get onbNameHint => 'Твоё имя';

  @override
  String get onbPhotoAdd => 'Добавить фото';

  @override
  String get onbPhotoChange => 'Сменить фото';

  @override
  String get onbPhotoTitle => 'Добавь фото в профиль';

  @override
  String get onbPhotoWhy =>
      'Необязательно. Фото останется на телефоне, его можно сменить в профиле в любой момент.';

  @override
  String get onbPhotoLater => 'ПОЗЖЕ';

  @override
  String get onbNameWhy => 'Нужно только для приветствия. Телефон оно не покидает.';

  @override
  String get onbBodyTitle => 'Пара цифр';

  @override
  String get onbBodyWhy => 'Эти данные нужны калькуляторам. Их можно изменить в настройках в любой момент.';

  @override
  String get onbGoalTitle => 'Как часто ты тренируешься?';

  @override
  String get onbGoalWhy => 'От этого зависит кольцо недельной цели. Выбери реалистичное число тренировок.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки в неделю',
      many: '$n тренировок в неделю',
      few: '$n тренировки в неделю',
      one: '$n тренировка в неделю',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Килограммы или фунты?';

  @override
  String get next => 'ДАЛЕЕ';

  @override
  String get back => 'НАЗАД';

  @override
  String get skip2 => 'Пропустить';

  @override
  String get madeWithLoveBy => 'СДЕЛАНО С ЛЮБОВЬЮ';

  @override
  String get sourceCode => 'ИСХОДНЫЙ КОД';

  @override
  String get suggested => 'ПОДБОРКА';

  @override
  String get results => 'РЕЗУЛЬТАТЫ';

  @override
  String get noMatches => 'По этому запросу упражнений нет.';

  @override
  String get tapToEdit => 'Нажми на карандаш, чтобы исправить запись, или на корзину, чтобы удалить.';

  @override
  String get editEntry => 'Изменить';

  @override
  String get editEntryHint => 'Исправь повторы или вес в любом подходе.';

  @override
  String get removeSet => 'Убрать подход';

  @override
  String get continueWorkout => 'ПРОДОЛЖИТЬ';

  @override
  String get continueWorkoutBody =>
      'Тренировка снова станет активной, с уже отмеченными подходами. Повторное завершение сохранит её в исходный день.';

  @override
  String get addBodyWidget => 'Добавить виджет карты мышц';

  @override
  String get repsOnly => 'Только повторы';

  @override
  String get repsOnlyHint => 'Записывать это упражнение без веса.';

  @override
  String get eachSide => 'Каждая сторона';

  @override
  String get eachSideHint => 'Таймер идёт на каждую сторону, отдых начинается после обеих.';

  @override
  String get useDefaultArt => 'Вернуть стандартную картинку';

  @override
  String daysShort(int n) {
    return '$n дн.';
  }

  @override
  String get focusCard => 'Фокус на сегодня';

  @override
  String get autoAdvance => 'Переходить дальше автоматически';

  @override
  String get keepScreenOn => 'Не гасить экран во время тренировки';

  @override
  String get hrStrapSetting => 'Пульсометр';

  @override
  String get hrStrapHint => 'Нагрудный датчик или часы, передающие пульс по Bluetooth';

  @override
  String get hrStrapConnect => 'Подключить';

  @override
  String get hrStrapForgetTitle => 'Забыть этот пульсометр?';

  @override
  String get hrStrapForgetBody => 'GymMane перестанет считывать с него пульс во время тренировок.';

  @override
  String get hrStrapForget => 'Забыть';

  @override
  String get lockWorkout => 'Заблокировать экран';

  @override
  String get unlockWorkout => 'Разблокировать';

  @override
  String get holdToUnlock => 'Удерживай, чтобы разблокировать';

  @override
  String get liveChannel => 'Текущая тренировка';

  @override
  String get liveChannelWhy => 'Показывает упражнение, подход и отдых во время тренировки';

  @override
  String liveSet(int n, int total) {
    return 'Подход $n из $total';
  }

  @override
  String get liveResting => 'Отдых';

  @override
  String get liveAllDone => 'Все подходы выполнены';

  @override
  String get autoAdvanceHint => 'Переходит дальше после последнего подхода';

  @override
  String get placePlates => 'Блины и гриф';

  @override
  String get platesAll => 'Всё доступно';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n размера',
      many: '$n размеров',
      few: '$n размера',
      one: '$n размер',
    );
    return '$_temp0';
  }

  @override
  String get platePairs => 'ПАРЫ';

  @override
  String plateAchievable(String w) {
    return 'Ближайший вес, который соберётся: $w';
  }

  @override
  String get autoWarmup => 'Начинать с разминки';

  @override
  String get autoWarmupHint => 'Добавляет разминочные подходы при открытии тренировки.';

  @override
  String get trainReminder => 'Напоминание о тренировке';

  @override
  String get trainReminderHint => 'Напомнит в это время, только в те дни, на которые стоит программа.';

  @override
  String get reminderExactTime => 'Точное время';

  @override
  String get toastSoundSetting => 'Звук уведомлений';

  @override
  String get toastSoundHint => 'Мягкий звук при каждом уведомлении';

  @override
  String get notifTrainChannel => 'Напоминание о тренировке';

  @override
  String get notifTrainChannelWhy => 'Напоминание о тренировках в запланированные дни.';

  @override
  String get notifTrainTitle => 'Пора тренироваться';

  @override
  String get notifTrainBody => 'Твоя программа ждёт.';

  @override
  String get planIntro => 'Составь мне программу тренировок, используя только упражнения из этого списка.';

  @override
  String get planFormat => 'Ответь только в JSON, вот в таком виде:';

  @override
  String get planNothing => 'Ни одного упражнения из этого файла нет в твоей библиотеке';

  @override
  String get planFailed => 'Этот файл — не программа, его не прочитать';

  @override
  String get routineGroup => 'Группа';

  @override
  String get newGroup => 'Новая группа';

  @override
  String get noGroup => 'Без группы';

  @override
  String get groupNameHint => 'Жимы / Тяги / Ноги, 5×5…';

  @override
  String get filters => 'Фильтры';

  @override
  String get setsPlannedHint => 'Выбери, сколько подходов хочешь в каждом. Тренировка откроется уже с ними.';

  @override
  String get nextTime => 'В СЛЕДУЮЩИЙ РАЗ';

  @override
  String get nextHold => 'тот же вес, пока не сделаешь все повторения';

  @override
  String get bgPhoto => 'Твоё фото';

  @override
  String get bgPhotoPick => 'Выбрать фото';

  @override
  String get bgPhotoChange => 'Поменять фото';

  @override
  String get bgPhotoRemove => 'Убрать фото';

  @override
  String get bgDim => 'НАСКОЛЬКО ТЕМНО';

  @override
  String get dimSoft => 'Слабо';

  @override
  String get dimMedium => 'Средне';

  @override
  String get dimStrong => 'Сильно';

  @override
  String get bgPhotoHint => 'Фото будет фоном. Затемнение сохранит текст читаемым.';

  @override
  String get reminderSmart => 'Умное';

  @override
  String get reminderFixed => 'В точное время';

  @override
  String get reminderSmartHint =>
      'Берёт дни и время, когда ты реально тренируешься, и молчит, если в этот день ты уже потренировался.';

  @override
  String get reminderSmartEmpty =>
      'Запиши ещё несколько тренировок, и напоминание подстроится под твой график.';

  @override
  String habitFocus(String day) {
    return 'что ты обычно тренируешь в $day';
  }

  @override
  String get duplicateRoutine => 'Дублировать программу';

  @override
  String copySuffix(String name) {
    return '$name (копия)';
  }

  @override
  String get saveAsRoutine => 'СОХРАНИТЬ КАК ПРОГРАММУ';

  @override
  String get savedAsRoutine => 'Сохранено как программа';

  @override
  String get templates => 'Готовые программы';

  @override
  String get templatesHint =>
      'Классические программы, собранные из твоей библиотеки. Потом можно поменять что угодно.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'добавлено $n программы',
      many: 'добавлено $n программ',
      few: 'добавлено $n программы',
      one: 'добавлена $n программа',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Три дня в неделю на всё тело. С этого и начинают.';

  @override
  String get tplPpl => 'Жим, тяга и ноги. Три или шесть дней в неделю.';

  @override
  String get tplArnold => 'Грудь и спина, плечи и руки, ноги. Классический шестидневный сплит.';

  @override
  String get tplUpperlower => 'Верх и низ, четыре дня в неделю.';

  @override
  String get tplStronglifts => 'Две тренировки, пять подходов по пять, по очереди.';

  @override
  String get tplStartingstrength => 'Присед каждый раз, две чередующиеся тренировки.';

  @override
  String get tplHome => 'Только перекладина и пол.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get logRpe => 'Записывать усилие (RPE)';

  @override
  String get rpeHint => '10 — больше ни одного повторения; 8 — оставалось ещё два.';

  @override
  String get superset => 'Суперсет';

  @override
  String get supersetLink => 'Связать со следующим';

  @override
  String get supersetUnlink => 'Отвязать от следующего';

  @override
  String get supersetHint => 'Между связанными упражнениями отдыха нет: сразу идёшь к следующему.';

  @override
  String get jumpSet => 'Прыжковый сет';

  @override
  String get jumpSetHint => 'Отдыхай и после каждого связанного упражнения, потом переходи к следующему.';

  @override
  String get jumpSetLink => 'Сделать прыжковым сетом';

  @override
  String get aiRoutine => 'Программа с ИИ';

  @override
  String get aiIntro =>
      'GymMane ни с каким ИИ не общается. Ты сам выгружаешь список упражнений, вставляешь его в тот ассистент, которым уже пользуешься, и приносишь ответ обратно. С телефона само ничего не уходит.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n названий не нашлось в твоей библиотеке',
      many: '$n названий не нашлось в твоей библиотеке',
      few: '$n названия не нашлись в твоей библиотеке',
      one: '$n название не нашлось в твоей библиотеке',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv => 'Любой другой CSV с датой, упражнением, повторениями и весом';

  @override
  String get importAppsHint =>
      'Новые тренировки добавляются к уже сохранённым. Ничего не перезаписывается, а уже импортированные тренировки пропускаются.';

  @override
  String get importAskApp => 'Нужно другое приложение? Попроси';

  @override
  String get awardFirstStepName => 'Первый шаг';

  @override
  String get awardFirstStepLine => 'Добро пожаловать в GymMane. Эта медаль — за счёт заведения.';

  @override
  String get awardFirstWorkoutName => 'Первая тренировка';

  @override
  String get awardFirstWorkoutLine => 'Первая записана. Она и есть самая трудная.';

  @override
  String get awardFirstRoutineName => 'Первая программа';

  @override
  String get awardFirstRoutineLine => 'Теперь есть план, к которому возвращаться.';

  @override
  String get awardFirstRecordName => 'Первый рекорд';

  @override
  String get awardFirstRecordLine => 'Ты побил свой лучший результат в упражнении.';

  @override
  String get awardStreak3Name => 'Три подряд';

  @override
  String get awardStreak3Line => 'Три дня подряд. Так всё и начинается.';

  @override
  String get awardTonne1Name => 'Одна тонна';

  @override
  String get awardTonne1Line => 'Тысяча килограммов, поднятая за все подходы.';

  @override
  String get awardSets100Name => 'Сто подходов';

  @override
  String get awardSets100Line => 'Сто подходов сделано, по одному за раз.';

  @override
  String get awardHours10Name => 'Десять часов';

  @override
  String get awardHours10Line => 'Десять часов тренировок по секундомеру.';

  @override
  String get awardWorkouts50Name => 'Пятьдесят тренировок';

  @override
  String get awardWorkouts50Line => 'Пятьдесят занятий позади.';

  @override
  String get awardHours50Name => 'Пятьдесят часов';

  @override
  String get awardHours50Line => 'Пятьдесят часов в зале.';

  @override
  String get awardsTitle => 'Медали';

  @override
  String get yearTitle => 'Твой год';

  @override
  String get yearBestMonth => 'Лучший месяц';

  @override
  String get yearMonths => 'месяцы';

  @override
  String get awardSpinHint => 'Потяни медаль, чтобы покрутить';

  @override
  String get awardUnlocked => 'Новое достижение открыто';

  @override
  String get awardNice => 'Отлично!';

  @override
  String get awardSaveImage => 'Сохранить картинку';

  @override
  String get awardSaved => 'Сохранено в галерею';

  @override
  String get awardStreak7Name => 'Семь дней';

  @override
  String get awardStreak7Line => 'Целая неделя без единого пропуска.';

  @override
  String get awardStreak30Name => 'Тридцать дней';

  @override
  String get awardStreak30Line => 'Месяц подряд. Это уже привычка.';

  @override
  String get awardWorkouts100Name => 'Сто тренировок';

  @override
  String get awardWorkouts100Line => 'Сто занятий записано от начала до конца.';

  @override
  String get awardTonnes100Name => 'Сто тонн';

  @override
  String get awardTonnes100Line => 'Всё, что ты поднял, складывается в 100 000 кг.';

  @override
  String get awardSets1000Name => 'Тысяча подходов';

  @override
  String get awardSets1000Line => 'По одному подходу за раз — и вот их тысяча.';

  @override
  String get profile => 'Профиль';

  @override
  String get editProfile => 'Изменить профиль';

  @override
  String get pickBadge => 'Значок';

  @override
  String get statWorkouts => 'Тренировки';

  @override
  String get statTrained => 'Тренировался';

  @override
  String get statSets => 'Подходы';

  @override
  String get statLifted => 'Поднято';

  @override
  String get statStreak => 'Серия';

  @override
  String get statDays => 'дней';

  @override
  String get unitHours => 'ч';

  @override
  String get unitDays => 'дней';

  @override
  String get snapshots => 'Фото';

  @override
  String get snapNow => 'Сделать фото';

  @override
  String get addCover => 'Поставь обложку';

  @override
  String get addTodayWidget => 'Сегодня: сделано или нет';

  @override
  String get photosCard => 'Твои фото';

  @override
  String get handleLabel => 'Имя пользователя';

  @override
  String get setupTitle => 'Заполни это, и остальная страница заполнится сама';

  @override
  String get setupHint =>
      'Каждая цифра здесь берётся из того, что ты записываешь. Никуда ничего не отправляется.';

  @override
  String get setupWorkout => 'Запиши первую тренировку';

  @override
  String get setupWeight => 'Запиши свой вес';

  @override
  String get setupMeasures => 'Сними мерки';

  @override
  String get setupPhoto => 'Сделай первое фото прогресса';

  @override
  String get progressTitle => 'Прогресс';

  @override
  String get tileVolume30 => 'Объём · 30 дн';

  @override
  String get tileAddWeight => 'Записать';

  @override
  String get heatToneTitle => 'Цвет карты';

  @override
  String get heatToneHint => 'Меняет только то, каким цветом рисуются сетка и тело.';

  @override
  String get thisWeekTitle => 'Эта неделя';

  @override
  String get momentsEmptyTitle => 'Здесь пока пусто';

  @override
  String get deletePhotoTitle => 'Удалить это фото?';

  @override
  String get deletePhotoBody => 'Уйдёт навсегда.';

  @override
  String get awardsEarned => 'Получены';

  @override
  String get awardsLocked => 'Закрыты';

  @override
  String get awardStreak100Name => 'Сто дней';

  @override
  String get awardWorkouts10Name => 'Десять тренировок';

  @override
  String get awardWorkouts10Line => 'Первые десять — те, что всё решают.';

  @override
  String get awardWorkouts365Name => 'Триста шестьдесят пять';

  @override
  String get awardWorkouts365Line => 'Тренировка на каждый день года — одна за другой.';

  @override
  String get awardFood1Name => 'Первый кусочек';

  @override
  String get awardFood1Line => 'Первый приём пищи записан.';

  @override
  String get awardFood7Name => 'Неделя на тарелке';

  @override
  String get awardFood7Line => 'Еда записана в семь разных дней.';

  @override
  String get awardWater30Name => 'Водный баланс';

  @override
  String get awardWater30Line => 'Вода записана в тридцать разных дней.';

  @override
  String get awardFood30Name => 'Привычка питания';

  @override
  String get awardFood30Line => 'Еда записана в тридцать разных дней.';

  @override
  String get awardFood100Name => 'Хранитель рациона';

  @override
  String get awardFood100Line => 'Сто дней с записанными приёмами пищи.';

  @override
  String get awardKm5Name => 'Первые 5 км';

  @override
  String get awardKm5Line => 'Пять километров кардио в сумме.';

  @override
  String get awardKm21Name => 'Полумарафон';

  @override
  String get awardKm21Line => 'Двадцать один километр в сумме.';

  @override
  String get awardKm42Name => 'Марафон';

  @override
  String get awardKm42Line => 'Целая марафонская дистанция — шаг за шагом.';

  @override
  String get awardKm100Name => 'Сотня';

  @override
  String get awardKm100Line => 'Сто километров позади.';

  @override
  String get awardKm250Name => 'Длинная дорога';

  @override
  String get awardKm250Line => 'Двести пятьдесят километров пройдено.';

  @override
  String get awardStreak365Name => 'Целый год';

  @override
  String get awardStreak365Line => 'Серия из 365 дней. Сюда доходят немногие.';

  @override
  String get awardWorkouts500Name => 'Пятьсот';

  @override
  String get awardWorkouts500Line => 'Пятьсот тренировок записано.';

  @override
  String get awardWorkouts1000Name => 'Тысяча';

  @override
  String get awardWorkouts1000Line => 'Тысяча тренировок. Целая жизнь в спорте.';

  @override
  String get awardTonnes1000Name => 'Тысяча тонн';

  @override
  String get awardTonnes1000Line => 'Миллион килограммов, поднятый за все подходы.';

  @override
  String get awardHours500Name => 'Пятьсот часов';

  @override
  String get awardHours500Line => 'Пятьсот часов тренировок по секундомеру.';

  @override
  String get awardRecords100Name => 'Охотник за рекордами';

  @override
  String get awardRecords100Line => 'Сто личных рекордов побито.';

  @override
  String get awardHeavyDayName => 'Тяжёлый день';

  @override
  String get awardHeavyDayLine => 'Десять тонн, поднятых за одну тренировку.';

  @override
  String get awardEarlyBirdName => 'Ранняя пташка';

  @override
  String get awardEarlyBirdLine => 'Двадцать пять тренировок, начатых до 7 утра.';

  @override
  String get awardExercises75Name => 'Исследователь';

  @override
  String get awardExercises75Line => 'Семьдесят пять разных упражнений выполнено.';

  @override
  String get awardSets10000Name => 'Десять тысяч';

  @override
  String get awardSets10000Line => 'Десять тысяч подходов сделано, по одному за раз.';

  @override
  String get awardWinterName => 'Зимний выпуск';

  @override
  String get awardWinterLine => 'Пять тренировок с 20 декабря по 6 января. Только пока длится зима.';

  @override
  String get festiveSetting => 'Рождество';

  @override
  String get festiveSettingHint => 'Снег, шапка и гирлянда до 6 января';

  @override
  String get festiveEve => 'Сочельник';

  @override
  String get festiveChristmas => 'Рождество';

  @override
  String get festiveNewYearsEve => 'Канун Нового года';

  @override
  String get festiveNewYear => 'Новый год';

  @override
  String get festiveKings => 'Богоявление';

  @override
  String yearCardTitle(String year) {
    return 'Твой $year';
  }

  @override
  String get awardTonnes10Name => 'Десять тонн';

  @override
  String get awardTonnes10Line => 'Десять тысяч килограммов прошли через твои руки.';

  @override
  String get awardHours100Name => 'Сто часов';

  @override
  String get awardHours100Line => 'Сто часов под штангой, с секундомером в руке.';

  @override
  String awardWonOn(String date) {
    return 'Получена $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Золотой',
      'blue': 'Синий',
      'green': 'Зелёный',
      'other': 'Значок',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'С $date';
  }

  @override
  String levelShort(int n) {
    return 'Уровень $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки до уровня $next',
      many: '$n тренировок до уровня $next',
      few: '$n тренировки до уровня $next',
      one: '$n тренировка до уровня $next',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n см';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'Тлеющий уголь',
      'green': 'Зелёный',
      'blue': 'Синий',
      'mono': 'Серый',
      'other': 'Цвет',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return 'подходов: $n';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n из $goal на этой неделе';
  }

  @override
  String momentCount(int n) {
    return '$n фото';
  }

  @override
  String photosSelected(int n) {
    return 'Выбрано: $n';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'Удалить фото ($n)?';
  }

  @override
  String get momentsEmptyHint =>
      'Сфотографируй зал, доску с планом или собранную штангу — всё, что хочешь запомнить. Фото останутся в телефоне, и видишь их только ты.';

  @override
  String get awardStreak100Line => 'Сто дней подряд. Это уже не мотивация, это ты.';

  @override
  String get coverLabel => 'ОБЛОЖКА';

  @override
  String get removeCover => 'Убрать обложку';

  @override
  String get startTitle => 'Начать тренировку';

  @override
  String get logTitle => 'Записать тренировку';

  @override
  String get logHint => 'Без секундомера: просто заполни, что ты сделал.';

  @override
  String get orStartFrom => 'Или начни с';

  @override
  String get pickExercisesOption => 'Выбрать упражнения';

  @override
  String get chooseFocusOption => 'Выбрать по мышцам';

  @override
  String get plannedRoutine => 'ЗАПЛАНИРОВАНО';

  @override
  String get logWorkoutAction => 'ЗАПИСАТЬ ТРЕНИРОВКУ';

  @override
  String get logging => 'ЗАПИСЬ';

  @override
  String get placesLabel => 'Мои места';

  @override
  String get undo => 'Отменить';

  @override
  String get deleteSet => 'Удалить подход';

  @override
  String get setDeleted => 'Подход удалён';

  @override
  String get removeWarmup => 'Убрать разминку';

  @override
  String get addWeightAction => 'Добавить вес';

  @override
  String get workoutOverview => 'Эта тренировка';

  @override
  String get allExercisesShort => 'Все';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total подх.';
  }

  @override
  String get nowLabel => 'Сейчас';

  @override
  String get deleteWorkout => 'Удалить тренировку';

  @override
  String get deleteWorkoutBody => 'Тренировка и все её подходы будут удалены из истории.';

  @override
  String get themeAuto => 'Авто';

  @override
  String get themeAutoHint => 'Как в системе';

  @override
  String get demoSizeTitle => 'Демонстрация во время тренировки';

  @override
  String get demoLarge => 'Крупно';

  @override
  String get demoSmall => 'Мелко';

  @override
  String get demoOff => 'Скрыта';

  @override
  String get demoLoopTitle => 'Анимация демо';

  @override
  String get demoLoopAlways => 'По кругу';

  @override
  String get demoLoopShort => '10 секунд';

  @override
  String get demoLoopHint =>
      'Анимация идёт около 10 секунд и останавливается в исходной позе. Нажми на неё, чтобы посмотреть снова.';

  @override
  String get alarmStyleTitle => 'Когда отдых закончится';

  @override
  String get alarmStyleLoud => 'Всегда звонить';

  @override
  String get alarmStyleQuiet => 'Учитывать беззвучный режим';

  @override
  String get alarmStyleVibrate => 'Только вибрация';

  @override
  String get alarmStyleHint =>
      '«Всегда звонить» использует громкость будильника даже в беззвучном режиме. «Учитывать беззвучный режим» использует громкость уведомлений и только вибрирует, если звук выключен.';

  @override
  String get suggestedPicks => 'Рекомендуем';

  @override
  String get moreOptions => 'Ещё варианты';

  @override
  String get suggestInWorkouts => 'Предлагать в быстрых тренировках';

  @override
  String get suggestInWorkoutsHint =>
      'Если выключить, упражнение не попадёт в подборку. Добавить его вручную всё равно можно.';

  @override
  String get onbPlaceTitle => 'Где ты тренируешься?';

  @override
  String get onbPlaceWhy =>
      'Отметь все места, где тренируешься. Предложим только то, что можно сделать в каждом.';

  @override
  String get onbPlaceGear => 'Что у тебя там есть?';

  @override
  String distanceCol(String unit) {
    return 'ДИСТАНЦИЯ ($unit)';
  }

  @override
  String get timeCol => 'ВРЕМЯ';

  @override
  String get timePerSideCol => 'ВРЕМЯ / СТОРОНА';

  @override
  String get timeMinutesTitle => 'Время (минуты)';

  @override
  String get timeSecondsTitle => 'Время (секунды)';

  @override
  String distanceTitle(String unit) {
    return 'Дистанция ($unit)';
  }

  @override
  String get holdLabel => 'Держи';

  @override
  String get stopLabel => 'Стоп';

  @override
  String startHold(String time) {
    return 'Начать · $time';
  }

  @override
  String get exerciseTypeLabel => 'Что записывать';

  @override
  String get typeReps => 'Повторы и вес';

  @override
  String get typeTime => 'Время';

  @override
  String get typeCardio => 'Дистанция и время';

  @override
  String get exerciseTypeHint =>
      'Кардио, например бег или плавание, записывается дистанцией и временем. Статика, как планка, — временем.';

  @override
  String get howToLabel => 'Техника (необязательно)';

  @override
  String get howToHint => 'Один шаг на строку';

  @override
  String get editExercise => 'Изменить упражнение';

  @override
  String get saveChanges => 'Сохранить';

  @override
  String get noStepsYet => 'Шагов пока нет. Запиши свои, чтобы не забыть, как ты это делаешь.';

  @override
  String get addSteps => 'Записать шаги';

  @override
  String get setTypeRestPause => 'Отдых-пауза';

  @override
  String get setTypeNormalInfo => 'Обычный подход. Учитывается в объёме и рекордах.';

  @override
  String get setTypeWarmupInfo => 'Лёгкие подходы для разминки. Не учитываются в объёме и рекордах.';

  @override
  String get setTypeDropInfo => 'Сразу после подхода снизь вес и продолжай без отдыха.';

  @override
  String get setTypeFailureInfo =>
      'Продолжай, пока не сможешь сделать ещё одно повторение с правильной техникой. Запиши, сколько повторений удалось выполнить.';

  @override
  String get setTypeRestPauseInfo => 'Отдохни 10–20 секунд после подхода и сделай ещё несколько повторений.';

  @override
  String get planFormatNotes =>
      'Используй названия упражнений точно как в списке. \"sets\", \"reps\", \"weight\" (в указанных единицах), \"rest\" в секундах и \"days\" необязательны. \"superset\": true связывает упражнение со следующим. Для нескольких недель сгруппируй тренировки внутри \"weeks\", как во втором примере.';

  @override
  String get planSets => 'Спланировать подходы';

  @override
  String get planSetsHint =>
      'Выбери тип, повторы и вес каждого подхода. Оставь вес на «Авто», чтобы начать с прошлой тренировки.';

  @override
  String get planHintReps =>
      'Выбери тип и число повторений каждого подхода. «Авто» берёт данные прошлой тренировки.';

  @override
  String get planHintTime => 'Выбери тип и время каждого подхода. «Авто» берёт данные прошлой тренировки.';

  @override
  String get planHintTimeWeight =>
      'Выбери тип, время и вес каждого подхода. «Авто» берёт данные прошлой тренировки.';

  @override
  String get planHintCardio =>
      'Выбери дистанцию и время каждого подхода. «Авто» берёт данные прошлой тренировки.';

  @override
  String get timeOnly => 'Только время';

  @override
  String get autoValue => 'Авто';

  @override
  String get clearPlan => 'Сбросить план';

  @override
  String get shareRoutine => 'Поделиться программой';

  @override
  String get shareWeek => 'Поделиться неделей';

  @override
  String get shareWeekHint => 'Все твои программы и дни, на которые они назначены.';

  @override
  String shareMessage(String name) {
    return '$name — открой файл в GymMane, чтобы добавить.';
  }

  @override
  String get importRoutines => 'Импорт программ';

  @override
  String get importPasteHint => 'Вставь сюда программу: из GymMane, из ответа ИИ, в формате JSON или CSV.';

  @override
  String get pasteAction => 'Вставить';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n программы',
      many: '$n программ',
      few: '$n программы',
      one: '$n программа',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Применить и расписание по дням';

  @override
  String get useTheirScheduleHint => 'Дни из файла заменят то, что у тебя на них запланировано.';

  @override
  String get addToMyRoutines => 'Добавить в мои программы';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Добавлено $n программы',
      many: 'Добавлено $n программ',
      few: 'Добавлены $n программы',
      one: 'Добавлена $n программа',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Здесь нет ничего, что GymMane может импортировать';

  @override
  String get aiStepCopy =>
      'Скопируй запрос. В нём твой список упражнений и формат, который понимает GymMane.';

  @override
  String get aiStepAsk => 'Вставь его в любой ИИ и скажи, что нужно: дни в неделю, цель, сколько недель.';

  @override
  String get aiStepPaste => 'Вставь ответ ниже и импортируй. Никаких файлов.';

  @override
  String get copyForAi => 'Скопировать для ИИ';

  @override
  String get copiedDone => 'Скопировано';

  @override
  String get aiPasteHint => 'Вставь сюда ответ ИИ';

  @override
  String get importAction => 'Импортировать';

  @override
  String get showFormat => 'Показать формат';

  @override
  String get shareAsFile => 'Отправить файлом';

  @override
  String get recoveryTab => 'Полное восстановление';

  @override
  String recoveryOverall(int pct) {
    return 'Тело восстановлено на $pct%';
  }

  @override
  String get recoveryAllFresh => 'Всё восстановлено. Хороший день, чтобы тренировать что угодно.';

  @override
  String recoveryStill(String muscles) {
    return 'Ещё восстанавливаются: $muscles';
  }

  @override
  String get recoveryTired => 'Усталость';

  @override
  String get recoveryFresh => 'Полное восстановление';

  @override
  String get recoveryHint =>
      'Нажми на мышцу, чтобы увидеть, насколько она восстановилась. Недавние подходы влияют сильнее, а тяжёлые (по RPE) — ещё сильнее.';

  @override
  String recoveryPct(int pct) {
    return 'восстановлено на $pct%';
  }

  @override
  String readyInHours(int h) {
    return 'восстановление через ~$h ч';
  }

  @override
  String get tplAbcd => 'Четыре дня: грудь и трицепс, спина и бицепс, ноги, плечи и пресс.';

  @override
  String get tplAbcde => 'Пять дней, по группе мышц на каждый: грудь, спина, ноги, плечи, руки.';

  @override
  String get elapsedCaps => 'ПРОШЛО';

  @override
  String get tapToChange => 'Нажми, чтобы изменить';

  @override
  String get swipeToSkipHint => 'Смахни таймер в сторону, чтобы пропустить отдых.';

  @override
  String get screenLocked => 'Экран заблокирован';

  @override
  String get lockedHint => 'Нажми и удерживай отпечаток сверху, чтобы разблокировать';

  @override
  String get liveDoneSet => 'Подход готов';

  @override
  String get liveSkipRest => 'Пропустить отдых';

  @override
  String get livePause => 'Пауза';

  @override
  String get liveResume => 'Продолжить';

  @override
  String get liveNext => 'Дальше';

  @override
  String liveUpNext(String name) {
    return 'Дальше: $name';
  }

  @override
  String get stickerOpen => 'Поделиться на фото';

  @override
  String get stickerNoPhoto => 'Без фото';

  @override
  String get stickerWorkout => 'Тренировка';

  @override
  String get stickerStreak => 'Серия';

  @override
  String get stickerDate => 'Дата';

  @override
  String get stickerHint => 'Перетащи, чтобы сдвинуть, и сведи пальцы, чтобы изменить размер или повернуть';

  @override
  String get stickerSaved => 'Сохранено в галерею';

  @override
  String get stickerAnimated => 'Анимация';

  @override
  String get stickerMakingVideo => 'Создаём видео…';

  @override
  String get stickerVideoSaved => 'Видео сохранено в галерею';

  @override
  String get stickerMotionDraw => 'Линия';

  @override
  String get stickerMotionComet => 'Комета';

  @override
  String get stickerWeek => 'Эта неделя';

  @override
  String get getReady => 'Приготовься';

  @override
  String sideOfTwo(String n) {
    return 'Сторона $n из 2';
  }

  @override
  String get switchSides => 'Смени сторону';

  @override
  String get stickerGallery => 'Галерея';

  @override
  String get stickerCamera => 'Камера';

  @override
  String get shareIntroTitle => 'Поделись этой программой';

  @override
  String get shareIntroBody =>
      'Отправь её партнёру, другу или семье. Они получат небольшой файл, который открывается в GymMane и добавляет программу одним касанием, с подходами и весами.';

  @override
  String get removedFromRoutine => 'Убрано из программы';

  @override
  String get radarTitle => 'Последние 30 дней';

  @override
  String get radarHint => 'Посмотри, каким зонам нужно больше работы';

  @override
  String get radarEmpty => 'Потренируйся несколько дней, чтобы увидеть баланс';

  @override
  String get radarBalanced => 'Пока всё сбалансировано';

  @override
  String radarFocus(String list) {
    return 'Нужно больше: $list';
  }

  @override
  String get countdownReady => 'Приготовься';

  @override
  String get countdownSkip => 'Нажми, чтобы начать сразу';

  @override
  String get countdownSetting => 'Обратный отсчёт перед стартом';

  @override
  String get effortSetting => 'Отмечать усилие';

  @override
  String get effortHint =>
      'RPE: 10 — больше ни одного повтора, 8 — оставалось два. RIR — сколько повторов оставалось в запасе. Если у подхода есть оценка, 1ПМ считается по таблице RPE.';

  @override
  String get rirHint => '0 — больше ни одного повтора, 2 — оставалось два.';

  @override
  String get addWeekWidget => 'Добавить виджет недели';

  @override
  String get gamificationSetting => 'Медали и уровни';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n повтора',
      many: '$n повторов',
      few: '$n повтора',
      one: '$n повтор',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Лучший подход';

  @override
  String get weekStartSetting => 'Неделя начинается с';

  @override
  String get streakByGoalSetting => 'Серия по недельной цели';

  @override
  String get stepOutOfWorkout => 'Пауза и выход';

  @override
  String get saveToRoutine => 'СОХРАНИТЬ ИЗМЕНЕНИЯ В ПРОГРАММЕ';

  @override
  String get routineUpdated => 'Программа обновлена';

  @override
  String saveChangesTitle(String name) {
    return 'Сохранить изменения в $name?';
  }

  @override
  String get saveChangesBody => 'В следующий раз, когда ты её начнёшь, в программе будут эти изменения.';

  @override
  String get routineOrderChanged => 'Новый порядок упражнений';

  @override
  String get mineOnly => 'Созданные тобой';

  @override
  String createNamed(String name) {
    return 'Нет в списке? Создать «$name»';
  }

  @override
  String get orStartWith => 'Или начни с';

  @override
  String get warmupFocus => 'Разминка';

  @override
  String get warmupFocusHint => 'Подвижность и активация, с инвентарём или без';

  @override
  String get cardioFocus => 'Кардио';

  @override
  String get cardioFocusHint => 'Бег, велосипед, гребля или скакалка — по дистанции и времени';

  @override
  String get homeRecommended => 'Рекомендации на главной';

  @override
  String get homeRoutines => 'Программы на главной';

  @override
  String get homeRoutinesHint => 'Твои тренировки, сначала новые';

  @override
  String get homeWeekStats => 'Эта неделя на главной';

  @override
  String get homeWeekStatsHint => 'Объём, подходы и рекорды за неделю';

  @override
  String get stepsSetting => 'Шаги из Health Connect';

  @override
  String get stepsSettingHint => 'Шаги за сегодня на Главной';

  @override
  String get stepsToday => 'Шаги сегодня';

  @override
  String stepsOfGoal(String goal) {
    return 'из $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return 'Сегодня шагов: $count';
  }

  @override
  String get stepsGoal => 'Дневная цель по шагам';

  @override
  String get stepsNoAccess => 'Нет доступа к шагам';

  @override
  String get stepsGrant => 'Нажми, чтобы разрешить в Health Connect';

  @override
  String get stepsInfoRead =>
      'Читает только число шагов. Больше ничего не читает и ничего не пишет в Health Connect.';

  @override
  String get stepsInfoLocal => 'Шаги остаются на телефоне. GymMane никогда не подключается к интернету.';

  @override
  String get stepsInfoOff => 'Можно отключить в любой момент в Настройках или в Health Connect.';

  @override
  String get stepsManage => 'Управлять разрешением';

  @override
  String get routineDoneToday => 'На сегодня всё · отличная работа';

  @override
  String get trainAgain => 'Тренироваться ещё';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня назад',
      many: '$n дней назад',
      few: '$n дня назад',
      one: '$n день назад',
      zero: 'Сделано сегодня',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Архив';

  @override
  String get archiveExercise => 'Архивировать упражнение';

  @override
  String get restoreExercise => 'Восстановить';

  @override
  String get archivedToast => 'Упражнение в архиве';

  @override
  String get archivedToastHint => 'Оно в разделе Упражнения › Архив';

  @override
  String get archivedBanner => 'В архиве. Не показывается в списках и подсказках; история сохраняется.';

  @override
  String get videoMarksHint =>
      'Поставь видео на паузу на нужном шаге и нажми на булавку, чтобы в следующий раз перейти к этому моменту.';

  @override
  String get videoMarkHere => 'Отметить этот шаг здесь';

  @override
  String get sectionGeneral => 'Общие';

  @override
  String get sectionTraining => 'Тренировка';

  @override
  String get sectionAlerts => 'Напоминания и сигнал';

  @override
  String get sectionHome => 'Главная';

  @override
  String get sectionWidgets => 'Виджеты';

  @override
  String get sectionData => 'Данные и резервная копия';

  @override
  String get multiPlanSetting => 'Несколько программ в день';

  @override
  String get multiPlanHint => 'Отметь все программы на этот день. Они идут в порядке добавления.';

  @override
  String routineOfDay(int n, int total) {
    return '$n из $total сегодня';
  }

  @override
  String get nextToday => 'Далее сегодня';

  @override
  String get planAboutMe => 'Обо мне:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age лет, рост $height, вес $weight.';
  }

  @override
  String planDays(int n) {
    return 'Хочу тренироваться $n дней в неделю.';
  }

  @override
  String get planNoHistory =>
      'Тренировок пока нет: считай меня новичком и будь осторожен с объёмом и весами.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки за последние 30 дней.',
      many: '$n тренировок за последние 30 дней.',
      few: '$n тренировки за последние 30 дней.',
      one: '$n тренировка за последние 30 дней.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Лучшие недавние подходы';

  @override
  String get planAskFirst =>
      'Если ты не знаешь мою цель (сила, мышцы, сжигание жира или общая форма) или сколько может длиться тренировка, сначала спроси меня одним коротким сообщением. Потом отвечай только JSON.';

  @override
  String get backToTop => 'Наверх';

  @override
  String get deleteExerciseTitle => 'Удалить это упражнение?';

  @override
  String deleteExerciseBody(String name) {
    return '«$name» будет удалено из библиотеки и программ. Прошлые подходы сохранятся.';
  }

  @override
  String get exportForStravaHint =>
      'Загрузи файл в браузере на strava.com/upload/select (приложение Strava не импортирует файлы). Он появится как силовая тренировка с твоими подходами.';

  @override
  String get manualStartTime => 'Время начала';

  @override
  String get manualDuration => 'Длительность';

  @override
  String get manualDurationUnset => 'Указать длительность';

  @override
  String get stravaRow => 'Экспорт в Strava';

  @override
  String get stravaBeta => 'БЕТА';

  @override
  String get stravaIntro =>
      'Выбери тренировку для Strava. Ты получишь файл .fit: загрузи его в браузере на strava.com/upload/select, и он появится как силовая тренировка с подходами.';

  @override
  String get stravaEmpty => 'Пока нет тренировок для экспорта.';

  @override
  String get tapToPause => 'Нажми для паузы';

  @override
  String get holdPausedHint => 'Пауза · нажми, чтобы продолжить';

  @override
  String get finishHoldNow => 'Завершить подход сейчас';

  @override
  String get barWeightExercise => 'Вес грифа или платформы';

  @override
  String get barWeightHint => 'Используется калькулятором блинов';

  @override
  String get barWeightCustom => 'Свой · нажми, чтобы сбросить';

  @override
  String get groupRename => 'Переименовать группу';

  @override
  String get groupUngroup => 'Убрать группу, оставить программы';

  @override
  String get groupDeleteAll => 'Удалить группу и программы';

  @override
  String groupDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String groupDeleteBody(String count) {
    return 'Будут удалены: $count. История тренировок сохранится.';
  }

  @override
  String get tplRr =>
      'Классика r/bodyweightfitness: всё тело три дня в неделю. Переходи на следующую ступень, когда станет легко.';

  @override
  String get levelUpKicker => 'СЛЕДУЮЩИЙ ШАГ';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps в «$name» две тренировки подряд. Готов к следующему шагу?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Заменить в «$routine»';
  }

  @override
  String get levelUpSee => 'Как выполнять';

  @override
  String get levelUpLater => 'Не сейчас';

  @override
  String get levelUpStay => 'Оставить это';

  @override
  String levelUpSwapped(String name, String routine) {
    return '«$name» теперь в «$routine»';
  }

  @override
  String get levelUpStayed => 'Больше не предлагать усложнение для этого';

  @override
  String get levelHintsSetting => 'Предлагать следующий шаг';

  @override
  String get heatmapLabelsSetting => 'Дни и месяцы на карте активности';

  @override
  String get rmPercent => 'ПРОЦЕНТ';

  @override
  String rmAtPercent(String pct) {
    return '$pct от твоего максимума';
  }

  @override
  String get copyWorkout => 'Скопировать текстом';

  @override
  String get goalSet => 'Поставить цель';

  @override
  String get goalTargetReps => 'ЦЕЛЕВЫЕ ПОВТОРЫ';

  @override
  String goalToGo(String value) {
    return 'Осталось $value';
  }

  @override
  String get goalReached => 'Цель достигнута';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Осталось $n дня',
      many: 'Осталось $n дней',
      few: 'Осталось $n дня',
      one: 'Остался $n день',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Срок прошёл';

  @override
  String get goalDeadline => 'СРОК';

  @override
  String get goalNoDeadline => 'Без срока';

  @override
  String get goalRemove => 'Убрать цель';

  @override
  String get exerciseNameMissing => 'Дай название';

  @override
  String get aliasesLabel => 'Другие названия (необязательно)';

  @override
  String get aliasesHint => 'Другие названия через запятую';

  @override
  String alsoCalled(String names) {
    return 'Ещё: $names';
  }

  @override
  String get addToRoutine => 'Добавить в программу';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'В $n программы',
      many: 'В $n программах',
      few: 'В $n программах',
      one: 'В $n программе',
      zero: 'Пока ни в одной программе',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Уже есть';

  @override
  String get restInRoutine => 'Отдых в этой программе';

  @override
  String get restInRoutineHint => 'Как у упражнения';

  @override
  String get restInRoutineReset => 'Только здесь · нажми, чтобы сбросить';

  @override
  String get swapExercise => 'Заменить упражнение';

  @override
  String get swapShort => 'Заменить';

  @override
  String swapHint(String name) {
    return 'Вместо «$name», только сегодня. В конце можно оставить его в программе.';
  }

  @override
  String get swapKeepsDone => 'Сделанные подходы останутся; новое продолжит оставшиеся.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Та же мышца · $muscle';
  }

  @override
  String get swapDoneBefore => 'Уже делали';

  @override
  String get multiPlanSettingHint => 'Больше одной программы в один день недели';

  @override
  String get levelHintsHint => 'Предлагает более сложный вариант';

  @override
  String get focusCardHint => 'Программа на сегодня — вверху главного экрана';

  @override
  String get gamificationHint => 'Медали, уровень и празднование';

  @override
  String get exerciseSettings => 'Настройки упражнения';

  @override
  String get exerciseSettingsHint => 'Отдых, прогрессия, разминка и другое';

  @override
  String get appIcon => 'Значок приложения';

  @override
  String get appIconHint => 'Как GymMane выглядит на главном экране';

  @override
  String get appIconColors => 'Цвета';

  @override
  String get appIconDesigns => 'Дизайны';

  @override
  String get appIconNote => 'Главному экрану может понадобиться несколько секунд, чтобы показать изменение.';

  @override
  String get appIconDefault => 'Оригинал';

  @override
  String get appIconLight => 'Светлый';

  @override
  String get appIconSand => 'Песок';

  @override
  String get appIconGraphite => 'Графит';

  @override
  String get appIconSage => 'Шалфей';

  @override
  String get appIconNight => 'Ночь';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Медаль';

  @override
  String get appIconGlass => 'Стекло';

  @override
  String get appIconStopwatch => 'Секундомер';

  @override
  String get appIconMarble => 'Мрамор';

  @override
  String get nfcRow => 'NFC-метка';

  @override
  String get nfcRowHint => 'Поднесите телефон и увидите тренировку на сегодня';

  @override
  String get nfcTitle => 'NFC-метка';

  @override
  String get nfcSubtitle => 'Одна метка на всю неделю';

  @override
  String get nfcPoint1 => 'Сегодняшняя тренировка готова';

  @override
  String get nfcPoint1Body =>
      'Поднесите телефон, и откроется программа на сегодня с упражнениями. Начинаете, когда будете готовы.';

  @override
  String get nfcPoint2 => 'В день отдыха она подскажет';

  @override
  String get nfcPoint2Body =>
      'Если сегодня день отдыха, вы это увидите, и всё равно сможете потренироваться.';

  @override
  String get nfcPoint3 => 'Записывается один раз';

  @override
  String get nfcPoint3Body =>
      'Меняйте план когда угодно: метка всегда открывает то, что запланировано на этот день.';

  @override
  String get nfcUse => 'Использовать метку';

  @override
  String get nfcUseHint => 'Если выключено, метка ничего не делает';

  @override
  String get nfcWrite => 'Записать метку';

  @override
  String get nfcOn => 'Вкл.';

  @override
  String get nfcOff => 'Выкл.';

  @override
  String get todayRestBody => 'Отдых тоже часть плана. Мышцы растут, пока вы восстанавливаетесь.';

  @override
  String get todayNotNow => 'Не сейчас';

  @override
  String get nfcWaitTitle => 'Поднесите метку к телефону';

  @override
  String get nfcWaitBody =>
      'Приложите её к задней стороне телефона, рядом с камерой, пока он не завибрирует.';

  @override
  String get nfcTip =>
      'Подойдёт любая метка NTAG213, 215 или 216. Они самые распространённые и стоят очень мало.';

  @override
  String get nfcDoneTitle => 'Метка готова';

  @override
  String get nfcDoneBody => 'Приклейте её там, где увидите, когда придёте: на сумку, бутылку или шкафчик.';

  @override
  String get nfcOffTitle => 'NFC выключен';

  @override
  String get nfcOffBody => 'Включите NFC в настройках телефона, чтобы записать метку.';

  @override
  String get nfcOpenSettings => 'Открыть настройки';

  @override
  String get nfcFailTitle => 'Не удалось записать';

  @override
  String get nfcErrLocked => 'Эта метка заблокирована, на неё нельзя записать.';

  @override
  String get nfcErrSmall => 'Не помещается на эту метку. Используйте NTAG213 или больше.';

  @override
  String get nfcErrLost => 'Метка сдвинулась раньше времени. Держите её неподвижно и попробуйте ещё раз.';

  @override
  String get nfcErrUnsupported => 'Эта метка не поддерживается. Используйте NTAG213, 215 или 216.';

  @override
  String get nfcRetry => 'Попробовать ещё раз';

  @override
  String get raceTitle => 'Против прошлой тренировки';

  @override
  String raceSince(String date) {
    return 'По сравнению с $date';
  }

  @override
  String get raceAhead => 'Вы впереди';

  @override
  String get raceBehind => 'Ещё догоняете';

  @override
  String get raceEven => 'Ноздря в ноздрю';

  @override
  String get raceToday => 'Сегодня';

  @override
  String get raceThen => 'Тогда';

  @override
  String get raceHint =>
      'Сравниваются только одинаковые подходы: если вы сделали 2, то с вашими первыми 2 в тот день.';

  @override
  String get placeActiveNow => 'Ты здесь';

  @override
  String get placeTapToUse => 'нажми, чтобы тренироваться здесь';

  @override
  String get intervalDays => 'дней';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target дн.';
  }

  @override
  String get toolNameRpe => 'Вес по RPE';

  @override
  String get toolTitleRpe => 'Вес по RPE';

  @override
  String get toolDescRpe => 'Какой вес взять под нужное усилие';

  @override
  String get toolNameDots => 'Уровень силы';

  @override
  String get toolTitleDots => 'Уровень силы (DOTS)';

  @override
  String get toolDescDots => 'Твоя сила относительно веса тела';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'На $reps повт. при RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Подход, который ты только что сделал';

  @override
  String get rpeGoal => 'Что хочешь сделать';

  @override
  String rpeOneRmLine(String value) {
    return 'Расчётный 1ПМ: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 — больше ни одного повтора; 8 — оставалось два.';

  @override
  String get dotsBestLifts => 'Твои лучшие результаты';

  @override
  String get dotsSquat => 'ПРИСЕД';

  @override
  String get dotsBench => 'ЖИМ ЛЁЖА';

  @override
  String get dotsDeadlift => 'СТАНОВАЯ ТЯГА';

  @override
  String dotsTotalLine(String value) {
    return 'Сумма: $value';
  }

  @override
  String get dotsExplain =>
      'Сравнивает твою силу с силой других людей независимо от их веса. Используй лучший результат на одно повторение или расчётный 1ПМ.';

  @override
  String get dotsLevel0 => 'Новичок';

  @override
  String get dotsLevel1 => 'Средний';

  @override
  String get dotsLevel2 => 'Продвинутый';

  @override
  String get dotsLevel3 => 'Очень продвинутый';

  @override
  String get dotsLevel4 => 'Элита';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Очки Wilks';

  @override
  String get toolDescWilks => 'Классическая оценка в пауэрлифтинге';

  @override
  String get wilksExplain =>
      'Классическая формула пауэрлифтинга. В 2020 её заменила DOTS, но многие соревнования и рейтинги всё ещё её используют.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Индекс безжировой массы';

  @override
  String get toolDescFfmi => 'Сколько мышц для твоего роста';

  @override
  String get ffmiBodyFat => 'ПРОЦЕНТ ЖИРА';

  @override
  String ffmiLeanLine(String value) {
    return 'Безжировая масса: $value';
  }

  @override
  String get ffmiExplain =>
      'Как ИМТ, но без жира: учитывается только безжировая масса. С поправкой на рост, чтобы честно сравнивать высоких и невысоких.';

  @override
  String get ffmiLevel0 => 'Ниже среднего';

  @override
  String get ffmiLevel1 => 'Средний';

  @override
  String get ffmiLevel2 => 'Выше среднего';

  @override
  String get ffmiLevel3 => 'Отличный';

  @override
  String get ffmiLevel4 => 'Исключительный';

  @override
  String get rpeEffortLabel => 'Усилие (RPE)';

  @override
  String get restRowHint => 'Между подходами, если у упражнения нет своего';

  @override
  String get effortRowHint => 'Отмечайте RPE или RIR в каждом подходе';

  @override
  String get countdownHint => '3, 2, 1 перед первым подходом';

  @override
  String get keepScreenOnHint => 'Экран не гаснет во время тренировки';

  @override
  String get librePodsHrmSetting => 'Пульс AirPods через LibrePods';

  @override
  String get librePodsHrmHint =>
      'Включает пульсометр AirPods Pro 3 вместе с тренировкой, показывает пульс в реальном времени и выключает в конце';

  @override
  String get librePodsHrmMissing => 'LibrePods не установлен, поэтому эта настройка пока ничего не делает';

  @override
  String get demoSizeRowHint => 'Рисунок упражнения во время тренировки';

  @override
  String get demoLoopRowHint => 'Повторяется анимация или останавливается';

  @override
  String get trainReminderRowHint => 'Напоминание в дни тренировок';

  @override
  String get alarmSoundRowHint => 'Что звучит в конце отдыха';

  @override
  String get alarmStyleRowHint => 'Звонит ли в беззвучном режиме';

  @override
  String get recommendedRowHint => 'Упражнения, которые мы предлагаем на главной';

  @override
  String get weightStepSetting => 'Шаг веса';

  @override
  String get weightStepHint => 'Сколько добавляют кнопки − и +';

  @override
  String get prBestWorkout => 'Лучшая тренировка';

  @override
  String get mergeExercise => 'Объединить';

  @override
  String mergeExerciseInto(String name) {
    return 'Объединить $name с…';
  }

  @override
  String get mergeExerciseTitle => 'Объединить упражнения?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Вся история «$from» перейдёт в «$to». «$from» останется в библиотеке. Это нельзя отменить.';
  }

  @override
  String get mergedToast => 'История объединена';

  @override
  String get nutrition => 'Питание';

  @override
  String get nutritionHomeEmpty => 'Вода, белок и калории';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein г белка';
  }

  @override
  String get nutritionToday => 'Сегодня';

  @override
  String get nutritionYesterday => 'Вчера';

  @override
  String get nutritionGoals => 'Цели на день';

  @override
  String get kcalLabel => 'КАЛОРИИ';

  @override
  String get kcalOver => 'сверх';

  @override
  String get waterLabel => 'ВОДА';

  @override
  String get waterDone => 'Цель достигнута';

  @override
  String get waterCustom => 'Другое количество';

  @override
  String get glassSize => 'Размер стакана';

  @override
  String get supplementsLabel => 'ДОБАВКИ';

  @override
  String get supplementsEmpty => 'Нажми, чтобы добавить, или + для своей.';

  @override
  String get addSupplement => 'Новая добавка';

  @override
  String get supplementNameHint => 'Креатин, витамин D…';

  @override
  String removeSupplementTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get removeSupplementBody => 'Дни, когда ты её отмечал, удалятся вместе с ней.';

  @override
  String get suppCreatine => 'Креатин';

  @override
  String get suppVitaminD => 'Витамин D';

  @override
  String get suppOmega3 => 'Омега-3';

  @override
  String get suppMagnesium => 'Магний';

  @override
  String get suppMultivitamin => 'Мультивитамины';

  @override
  String get suppCaffeine => 'Кофеин';

  @override
  String get myFoods => 'Мои продукты';

  @override
  String get newFood => 'Новый продукт';

  @override
  String get editFood => 'Изменить продукт';

  @override
  String get foodNameHint => 'Протеин, овсянка, хлеб…';

  @override
  String get servingLabel => 'ПОРЦИЯ';

  @override
  String get servingHint => '1 мерная ложка · 30 г';

  @override
  String get perServing => 'НА ПОРЦИЮ';

  @override
  String get servingsLabel => 'Порции';

  @override
  String get foodPhotoHint => 'На однотонном фоне превращается в стикер.';

  @override
  String get cutoutWorking => 'Вырезаем…';

  @override
  String get cutoutTry => 'Вырезать';

  @override
  String get cutoutKeep => 'Всё фото';

  @override
  String deleteFoodTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get deleteFoodBody => 'Исчезнет из твоих продуктов. Уже записанное останется.';

  @override
  String get mealBreakfast => 'Завтрак';

  @override
  String get mealLunch => 'Обед';

  @override
  String get mealDinner => 'Ужин';

  @override
  String get mealSnacks => 'Перекусы';

  @override
  String get nothingLogged => 'Пока ничего не записано.';

  @override
  String addToMeal(String meal) {
    return 'Добавить: $meal';
  }

  @override
  String get quickAdd => 'Быстро добавить';

  @override
  String get quickAddHint => 'Только цифры, без сохранения продукта.';

  @override
  String get quickAddName => 'Что это было? (необязательно)';

  @override
  String get logFood => 'Добавить';

  @override
  String loggedToast(String meal) {
    return 'Добавлено: $meal';
  }

  @override
  String get entryRemoved => 'Удалено';

  @override
  String get goalsFromProfile => 'Рассчитать по профилю';

  @override
  String get goalsFromProfileHint => 'Калории из профиля, 1,8 г белка и 35 мл воды на кг веса.';

  @override
  String get kcalEaten => 'Съедено';

  @override
  String get kcalRemaining => 'Осталось';

  @override
  String waterTapHint(String amount) {
    return 'Нажми на стакан: + $amount';
  }

  @override
  String get shakeEmpty => 'Нажми, чтобы выбрать коктейль';

  @override
  String shakeTapHint(String name) {
    return 'Нажми: + $name';
  }

  @override
  String get shakePick => 'Твой коктейль';

  @override
  String get shakePickHint => 'Нажми на шейкер — и коктейль сразу запишется.';

  @override
  String get proteinLetter => 'Б';

  @override
  String get carbsLetter => 'У';

  @override
  String get fatLetter => 'Ж';

  @override
  String get addBurnedLabel => 'Учитывать сожжённые калории';

  @override
  String get addBurnedHint =>
      'Твоя цель уже учитывает обычную активность. Включай только при сидячем уровне активности: к цели добавятся калории, сожжённые на тренировках сверх расхода в покое.';

  @override
  String get amountLabel => 'Количество';

  @override
  String amountIn(String unit) {
    return 'Количество ($unit)';
  }

  @override
  String get bodyweightLabel => 'Вес';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопировано $count продукта',
      many: 'Скопировано $count продуктов',
      few: 'Скопированы $count продукта',
      one: 'Скопирован $count продукт',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Уже записанное останется как есть.';

  @override
  String get fiberLabel => 'Клетчатка';

  @override
  String get sugarLabel => 'Сахар';

  @override
  String get sodiumLabel => 'Натрий';

  @override
  String get foodDatabase => 'База продуктов';

  @override
  String get kcalBurned => 'Сожжено';

  @override
  String get mealOptions => 'Параметры приёма пищи';

  @override
  String get moreNutrients => 'Клетчатка, сахар и натрий';

  @override
  String ofGoal(int goal, String unit) {
    return 'из $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'на 100 $unit';
  }

  @override
  String get perServingShort => 'на порцию';

  @override
  String get foodCategory => 'КАТЕГОРИЯ';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count штуки',
      many: '$count штук',
      few: '$count штуки',
      one: '$count штука',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ломтика',
      many: '$count ломтиков',
      few: '$count ломтика',
      one: '$count ломтик',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мерной ложки',
      many: '$count мерных ложек',
      few: '$count мерные ложки',
      one: '$count мерная ложка',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    return '$count ст. л.';
  }

  @override
  String portionTsp(int count) {
    return '$count ч. л.';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чашки',
      many: '$count чашек',
      few: '$count чашки',
      one: '$count чашка',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стакана',
      many: '$count стаканов',
      few: '$count стакана',
      one: '$count стакан',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Недавние';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продукта',
      many: '$count продуктов',
      few: '$count продукта',
      one: '$count продукт',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Переименовать';

  @override
  String get repeatFrom => 'Повторить из';

  @override
  String get repeatNone => 'В другие дни для этого приёма пищи ещё ничего нет.';

  @override
  String get restDayGoals => 'Другие цели в дни отдыха';

  @override
  String get trainingDays => 'Дни тренировок';

  @override
  String get restDays => 'Дни отдыха';

  @override
  String get trainingDay => 'День тренировки';

  @override
  String get saveAsMeal => 'Сохранить как приём пищи';

  @override
  String get savedMealNameHint => 'напр. Обычный завтрак';

  @override
  String get savedMealToast => 'Сохранено';

  @override
  String get savedMeals => 'Сохранённые приёмы пищи';

  @override
  String get searchFoodsHint => 'Поиск продуктов';

  @override
  String get searchFoodsEmpty => 'Ищи среди более чем 500 продуктов с фото или добавь свои.';

  @override
  String searchFoodsNone(String query) {
    return 'По запросу «$query» ничего. Создай его как свой продукт.';
  }

  @override
  String get servingWeight => 'ГРАММЫ';

  @override
  String get weekAverage => 'Эта неделя';

  @override
  String get weekAvgEnergy => 'В среднем в день';

  @override
  String get weekAvgProtein => 'Белок в день';

  @override
  String get weekEnergyOnTarget => 'Цель по калориям';

  @override
  String get weekProteinOnTarget => 'Цель по белку';

  @override
  String weekProteinAvg(int grams) {
    return '$grams г белка в день';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return 'Цель достигнута в $met из $days дн.';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Записано $count дня',
      many: 'Записано $count дней',
      few: 'Записаны $count дня',
      one: 'Записан $count день',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Пока ничего не записано';

  @override
  String get weekOnTargetHint =>
      'Цель достигнута, если калории в пределах ±10% от цели, а белок — не меньше 90% от цели.';

  @override
  String get weightGoalLabel => 'Целевой вес';

  @override
  String weightGoalTitle(String unit) {
    return 'Целевой вес ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Цель $weight';
  }

  @override
  String get weightGoalNone => 'Удерживай, чтобы задать цель';

  @override
  String get weightGoalReached => 'Цель достигнута';

  @override
  String weightToLose(String weight) {
    return 'Сбросить ещё $weight';
  }

  @override
  String weightToGain(String weight) {
    return 'Набрать ещё $weight';
  }

  @override
  String get aminoHis => 'гистидин';

  @override
  String get aminoIle => 'изолейцин';

  @override
  String get aminoLeu => 'лейцин';

  @override
  String get aminoLys => 'лизин';

  @override
  String get aminoSaa => 'метионин';

  @override
  String get aminoAaa => 'фенилаланин';

  @override
  String get aminoThr => 'треонин';

  @override
  String get aminoTrp => 'триптофан';

  @override
  String get aminoVal => 'валин';

  @override
  String get animalProtein => 'Животный белок';

  @override
  String get proteinQuality => 'Качество белка';

  @override
  String get qualityComplete => 'Полноценный';

  @override
  String get qualityAlmost => 'Почти полноценный';

  @override
  String get qualityIncomplete => 'Неполноценный';

  @override
  String get qualityNoData => 'Данных пока нет';

  @override
  String get qualityNoDataHint => 'Записывай продукты из базы, чтобы видеть свои аминокислоты.';

  @override
  String get qualityAllCovered => 'Все девять незаменимых аминокислот — в достаточном количестве.';

  @override
  String qualityLimiting(String amino) {
    return 'Недостаточно: $amino. Добавь продукты, богатые этой аминокислотой.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Посчитано по $pct % белка: в своих продуктах нет данных об аминокислотах.';
  }

  @override
  String get fatTypes => 'Виды жиров';

  @override
  String get fatSaturated => 'Насыщенные';

  @override
  String get fatMono => 'Мононенас.';

  @override
  String get fatPoly => 'Полиненас.';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Насыщенные $grams г из макс. $limit г (10 % калорий)';
  }

  @override
  String get sugarSodium => 'Сахар и натрий';

  @override
  String get shakeCard => 'Протеиновый коктейль';

  @override
  String get mealOther => 'Приём пищи';

  @override
  String get mealAdd => 'Добавить приём пищи';

  @override
  String get mealAddHint => 'напр. Перед тренировкой';

  @override
  String get mealsOfDay => 'Приёмы пищи за день';

  @override
  String get mealsHint => 'Создавай сколько хочешь. При удалении его записи переходят в тот, что выше.';

  @override
  String get trackersTitle => 'Настроить';

  @override
  String get trackersHint => 'Оставь только то, что хочешь отслеживать.';

  @override
  String get trackersDaily => 'Итоги дня';

  @override
  String get trackersDetail => 'Подробно';

  @override
  String get trackersCards => 'Карточки';

  @override
  String get prepTitle => 'Заготовки';

  @override
  String get prepNewShort => 'Новая заготовка';

  @override
  String get prepNew => 'Новая заготовка';

  @override
  String get prepEdit => 'Изменить заготовку';

  @override
  String get prepHint => 'Запиши всю кастрюлю один раз и ешь понемногу.';

  @override
  String get prepEmpty =>
      'Приготовил на несколько дней? Запиши один раз, а потом просто укажи, сколько съел от остатка.';

  @override
  String get prepNameHint => 'напр. Курица с рисом';

  @override
  String get prepDefaultName => 'Заготовка';

  @override
  String get prepIngredients => 'Ингредиенты';

  @override
  String get prepAddIngredient => 'Добавить ингредиент';

  @override
  String get prepCookedWeight => 'ВЕС ГОТОВОГО';

  @override
  String prepCookedHint(String grams) {
    return 'Взвесь кастрюлю после готовки для точных цифр. Пусто = общий сырой вес ($grams г).';
  }

  @override
  String get prepNeedWeight => 'Укажи вес готового: у некоторых ингредиентов нет граммов.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Осталось $left из $total';
  }

  @override
  String get prepOfWhatsLeft => '% от остатка';

  @override
  String get prepAll => 'Всё';

  @override
  String prepLogAmount(String grams) {
    return 'Записать $grams';
  }

  @override
  String get prepWeighLeft => 'Взвесить остаток';

  @override
  String get prepFinished => 'Эта заготовка закончилась.';

  @override
  String get approxValues => 'Приблизительно';

  @override
  String get editValues => 'Изменить значения';

  @override
  String get editValuesHint =>
      'Меняет только эту запись. Чтобы исправить продукт на будущее, измени его в «Мои продукты».';

  @override
  String get editLibraryHint => 'Сохранится как твой продукт, с тем же фото';

  @override
  String per100Line(String energy, String unit) {
    return '$energy на 100 $unit';
  }

  @override
  String get rawLabel => 'Сырой';

  @override
  String get cookedLabel => 'Готовый';

  @override
  String get rawHint => 'Вес до готовки';

  @override
  String cookedHint(String factor) {
    return 'Вес после готовки (×$factor от сырого)';
  }

  @override
  String get servingsUnit => 'порций';

  @override
  String logAmount(String energy) {
    return 'Записать · $energy';
  }

  @override
  String get catFruit => 'Фрукты';

  @override
  String get catVeg => 'Овощи';

  @override
  String get catMeat => 'Мясо';

  @override
  String get catFish => 'Рыба';

  @override
  String get catEgg => 'Яйца';

  @override
  String get catDairy => 'Молочное';

  @override
  String get catGrain => 'Крупы';

  @override
  String get catBakery => 'Выпечка';

  @override
  String get catLegume => 'Бобовые';

  @override
  String get catNut => 'Орехи';

  @override
  String get catOil => 'Масла';

  @override
  String get catPantry => 'Бакалея';

  @override
  String get catDrink => 'Напитки';

  @override
  String get catSauce => 'Соусы';

  @override
  String get catSpice => 'Специи';

  @override
  String get searchFoodsPrompt => 'Что ты съел?';

  @override
  String get shelfEmpty =>
      'Найди продукт или сфотографируй свой: здесь появятся те, что ты записываешь чаще всего.';

  @override
  String get repeatEntry => 'Повторить';

  @override
  String get notifSuppChannel => 'Добавки';

  @override
  String get notifSuppChannelWhy => 'Ежедневное напоминание о добавках';

  @override
  String get energySplit => 'Откуда калории';

  @override
  String get typicalServing => 'Обычная порция';

  @override
  String cookedYieldLine(String factor) {
    return 'Вес после готовки: $factor× от сырого';
  }

  @override
  String get readyDishes => 'Блюда';

  @override
  String weightLastLine(String weight) {
    return 'Последнее взвешивание: $weight';
  }

  @override
  String get proteinAnimalShort => 'Животный';

  @override
  String get proteinPlantShort => 'Растительный';

  @override
  String kcalFromMacros(String value) {
    return 'Эти БЖУ дают примерно $value';
  }

  @override
  String get useValue => 'Использовать';

  @override
  String get suppRowHint => 'Нажми, чтобы отметить · удерживай для подробностей';

  @override
  String get suppPhoto => 'Фото';

  @override
  String get suppDose => 'Доза';

  @override
  String get suppDoseHint => '5 г, 2 капсулы…';

  @override
  String get suppRemind => 'Напоминать';

  @override
  String mealPlanDefault(int n) {
    return 'План $n';
  }

  @override
  String get mealPlansTitle => 'Планы питания';

  @override
  String get mealPlanNew => 'Новый план';

  @override
  String fromPlan(String name) {
    return 'Из плана «$name»';
  }

  @override
  String get logPlan => 'Записать';

  @override
  String get planFromDay => 'Скопировать этот день';

  @override
  String get planNewHint =>
      'Планируй питание по дням, как тренировки, и записывай целый приём пищи одним нажатием.';

  @override
  String get planLogDay => 'Записать незаполненные приёмы пищи';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Записано $n продукта',
      many: 'Записано $n продуктов',
      few: 'Записаны $n продукта',
      one: 'Записан $n продукт',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Без плана';

  @override
  String get planWeekHint => 'Нажми на день, чтобы назначить план.';

  @override
  String get planDuplicate => 'Дублировать';

  @override
  String planDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get planDeleteBody => 'Записи за прошлые дни останутся без изменений.';

  @override
  String get sectionBeta => 'Бета';

  @override
  String get nutritionBeta => 'Питание';

  @override
  String get nutritionBetaHint => 'Еда, вода и добавки';

  @override
  String get nutritionAboutTitle => 'О питании';

  @override
  String get nutritionAboutSub => 'Что это и чем оно никогда не станет.';

  @override
  String get nutritionAboutWhatTitle => 'Часть твоих тренировок';

  @override
  String get nutritionAboutWhat =>
      'Простой способ записывать еду, воду, белок и добавки рядом с тренировками. GymMane — прежде всего приложение для зала: питание здесь, чтобы всё было в одном месте, а не чтобы заменить приложение для диеты.';

  @override
  String get nutritionAboutScanTitle => 'Сканера нет и не будет';

  @override
  String get nutritionAboutScan =>
      'Отсканировать штрихкод и получить всё заполненным было бы удобно. Но для этого нужны интернет и огромная онлайн-база продуктов, а то, что ты ешь, оказывается на чужих серверах. Эти данные показывают, когда ты ешь, что ты ешь и как следишь за своим телом, и их могут использовать для рекламы или передать крупным компаниям. Поэтому сканера нет и не будет.';

  @override
  String get nutritionAboutLocalTitle => 'Всё на твоём телефоне';

  @override
  String get nutritionAboutLocal =>
      'В приложении уже есть более 500 продуктов с фото. Можно добавлять свои, менять им фото и редактировать значения. Всё остаётся на твоём телефоне, как и всё остальное в GymMane.';

  @override
  String get nutritionAboutBetaTitle => 'Пока в бете';

  @override
  String get nutritionAboutIdeasTitle => 'Идеи и предложения';

  @override
  String get nutritionAboutBeta =>
      'Если чего-то не хватает, предложи это на GitHub. Только не сканер и не расширение базы продуктов: это не только вопрос приватности, но и размера приложения. Питание не нужно? Отключи его в настройках — данные сохранятся.';

  @override
  String get nutritionAboutSuggest => 'Предложить идею';

  @override
  String get betaAboutTitle => 'О бета-версии';

  @override
  String get betaAboutWhyTitle => 'Почему они в бете';

  @override
  String get betaAboutWhy =>
      'Маршруты и Восстановление уже работают, но ещё совсем новые. Некоторые экраны и детали ещё могут измениться, пока мы их дорабатываем.';

  @override
  String get betaAboutDataTitle => 'Твои данные в безопасности';

  @override
  String get betaAboutData =>
      'Всё, что ты здесь записываешь, сохраняется как обычно и попадает в резервную копию. Отключение беты лишь скрывает её — данные останутся.';

  @override
  String get betaAboutNextTitle => 'Что дальше';

  @override
  String get betaAboutNext =>
      'Они становятся лучше с каждой версией, во многом благодаря твоим отзывам. Когда будут готовы, выйдут из беты — как это уже сделало Питание.';

  @override
  String get betaAboutIdeas =>
      'Нашёл что-то странное или не хватает функции? Напиши на GitHub, и я добавлю это в список.';

  @override
  String get nutritionAboutOk => 'Понятно';

  @override
  String get planShare => 'Поделиться';

  @override
  String get planImport => 'Импортировать план';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Импортировано $n плана',
      many: 'Импортировано $n планов',
      few: 'Импортированы $n плана',
      one: 'Импортирован $n план',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'В этом файле нет планов питания.';

  @override
  String get planMoveUp => 'Выше';

  @override
  String get planMoveDown => 'Ниже';

  @override
  String get cutoutEdit => 'Уточнить вырезанный контур';

  @override
  String get cutoutEditHint =>
      'Веди пальцем, чтобы стереть или восстановить. Нажми на область, чтобы убрать или вернуть её целиком. Разводи и своди пальцы для изменения масштаба.';

  @override
  String get cutoutErase => 'Стереть';

  @override
  String get cutoutRestore => 'Восстановить';

  @override
  String get cutoutReset => 'Вернуть автоматический результат';

  @override
  String get cutoutByHand => 'Вырезать вручную';

  @override
  String notifSuppTitleFor(String names) {
    return 'Пора принять: $names';
  }

  @override
  String get notifSuppTap => 'Отметь приём в GymMane, когда примешь добавки.';

  @override
  String get suppNoneToday => 'Сегодня ничего принимать не нужно.';

  @override
  String get suppOtherDays => 'Другие дни';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Раз в $n дня',
      many: 'Раз в $n дней',
      few: 'Раз в $n дня',
      one: 'Раз в $n день',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Каждый день';

  @override
  String suppFromDate(String date) {
    return 'с $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'до $date';
  }

  @override
  String get suppSomeDays => 'По дням недели';

  @override
  String get suppEveryShort => 'Раз в X дней';

  @override
  String get suppWhen => 'Когда';

  @override
  String get suppEveryLead => 'Раз в';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'дня',
      many: 'дней',
      few: 'дня',
      one: 'день',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Начало';

  @override
  String get suppEnds => 'Окончание';

  @override
  String get suppTomorrow => 'Завтра';

  @override
  String get suppPickDate => 'Выбрать дату';

  @override
  String get suppNever => 'Никогда';

  @override
  String get suppOneWeek => 'Через 1 неделю';

  @override
  String get suppOneMonth => 'Через 1 месяц';

  @override
  String get planPickHint => 'Выбери план на этот день или создай новый.';

  @override
  String planSetForDay(String day) {
    return 'План назначен: $day';
  }

  @override
  String get planSaved => 'План сохранён';

  @override
  String get planDiscardTitle => 'Отменить изменения?';

  @override
  String get planDiscardBody => 'Твои изменения не сохранятся.';

  @override
  String get planDiscard => 'Отменить изменения';

  @override
  String get planEdit => 'Изменить план';

  @override
  String get planNameHint => 'Название плана';

  @override
  String get planDaysQuestion => 'В какие дни?';

  @override
  String get planDaysHint =>
      'В эти дни план появится в разделе «Питание», чтобы записать его одним нажатием.';

  @override
  String get planDaysNone => 'Выбери хотя бы один день, иначе план нигде не появится.';

  @override
  String get planNothingToLog => 'Эти приёмы пищи уже записаны';

  @override
  String get planSave => 'Сохранить план';

  @override
  String get planToday => 'План на сегодня';

  @override
  String get planLogRest => 'Записать остальное';

  @override
  String get dishNew => 'Создать своё блюдо';

  @override
  String get dishNewHint =>
      'Выбери ингредиенты и их количество, сохрани блюдо и записывай его одним нажатием.';

  @override
  String get dishEdit => 'Изменить блюдо';

  @override
  String get dishNameHint => 'Например, мамина чечевица';

  @override
  String get dishIngredients => 'Ингредиенты';

  @override
  String get dishEmptyHint => 'Добавь ингредиенты в том количестве, которое обычно съедаешь.';

  @override
  String get dishSave => 'Сохранить блюдо';

  @override
  String get dishNeedsName => 'Дай название';

  @override
  String get dishNeedsItems => 'Добавь хотя бы один ингредиент';

  @override
  String get suppHistory => 'Последние 14 дней';

  @override
  String suppTakenOf(int n, int total) {
    return 'Принято: $n из $total';
  }

  @override
  String get suppNoReminder => 'Без напоминания';

  @override
  String get suppMarkTaken => 'Отметить приём';

  @override
  String get suppUnmark => 'Снять отметку';

  @override
  String get suppEdit => 'Изменить';

  @override
  String get mealMoveTo => 'Переместить в';

  @override
  String get mealClear => 'Очистить приём пищи';

  @override
  String get mealCleared => 'Приём пищи очищен';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Перемещено $count продукта',
      many: 'Перемещено $count продуктов',
      few: 'Перемещены $count продукта',
      one: 'Перемещён $count продукт',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Повторить весь день';

  @override
  String createFoodNamed(String name) {
    return 'Создать «$name»';
  }

  @override
  String get entryDay => 'День';

  @override
  String get movedToDay => 'Перенесено';

  @override
  String get favFoodsHint => 'Нажми ☆ на продукте';

  @override
  String get favFoodsEmpty => 'Нажми на звёздочку у продукта — он появится здесь для быстрого доступа.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приёма пищи',
      many: '$count приёмов пищи',
      few: '$count приёма пищи',
      one: '$count приём пищи',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'Сохрани приём пищи через его меню ••• или создай своё блюдо.';

  @override
  String get sugarLimitLabel => 'Лимит сахара';

  @override
  String get sodiumLimitLabel => 'Лимит натрия';

  @override
  String get waterOptions => 'Настройки воды';

  @override
  String get waterNone => 'Вода пока не записана.';

  @override
  String get waterDailyGoal => 'Вода за день';

  @override
  String get trackersScreen => 'Экран';

  @override
  String get vesselMotion => 'Анимация воды и коктейля';

  @override
  String get vesselMotionHint =>
      'Отключи, если экран тормозит: стаканы по-прежнему будут наполняться, но без анимации.';

  @override
  String get planFixedWeek => 'Фикс. неделя';

  @override
  String get planRotation => 'Ротация';

  @override
  String get rotationTitle => 'РОТАЦИЯ';

  @override
  String get rotationHint => 'Следующая — та, что идёт после последней тренировки, в любой день.';

  @override
  String get rotationEmpty => 'Добавь программы в том порядке, в каком будешь их делать: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done из $total сделано в этом круге';
  }

  @override
  String get rotationNext => 'Следующая';

  @override
  String get rotationAdd => 'Добавить программы';

  @override
  String get rotationPickHint => 'Добавляются в том порядке, в каком нажимаешь.';

  @override
  String get rotationSkip => 'Перейти к следующей';

  @override
  String get rotationRestart => 'Начать новый круг';

  @override
  String get rotationMakeNext => 'Сделать следующей';

  @override
  String get rotationRemove => 'Убрать из ротации';

  @override
  String rotationPlace(int n, int total) {
    return '$n из $total в ротации';
  }

  @override
  String get moveToDay => 'Перенести на другой день';

  @override
  String get moveToDayHint => 'Только в этот раз; план на неделю не меняется.';

  @override
  String get movedToast => 'Тренировка перенесена';

  @override
  String get backToPlan => 'Вернуть недельный план';

  @override
  String get tomorrow => 'Завтра';

  @override
  String get untrainedTab => 'Без нагрузки';

  @override
  String get untrainedRecent => 'Недавно';

  @override
  String get untrainedLong => 'Давно';

  @override
  String untrainedWaiting(String list) {
    return 'Дольше всех ждут: $list';
  }

  @override
  String get untrainedAllRecent => 'Все мышцы поработали на этой неделе. Отлично.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня назад',
      many: '$n дней назад',
      few: '$n дня назад',
      one: '$n день назад',
      zero: 'Сегодня',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Ещё не тренировалась';

  @override
  String get layoutSetting => 'Вид тренировки';

  @override
  String get layoutCards => 'Карточки';

  @override
  String get layoutList => 'Список';

  @override
  String get layoutHint =>
      'Карточки показывают по одному упражнению. Список — всю тренировку на одном экране, подход за подходом.';

  @override
  String get layoutRowHint => 'По одному упражнению или всё списком';

  @override
  String get previousCol => 'ПРОШЛЫЙ РАЗ';

  @override
  String get usePrevious => 'Взять прошлые значения';

  @override
  String get skipShort => 'Пропустить';

  @override
  String get moveUp => 'Выше';

  @override
  String get moveDown => 'Ниже';

  @override
  String get widgetNutritionOff =>
      'Включи питание в разделе «Настройки › Бета», чтобы пользоваться этим виджетом.';

  @override
  String get widgetNutritionOffHome =>
      'Включи Питание в разделе «Настройки › Главная», чтобы пользоваться этим виджетом.';

  @override
  String get widgetPickShake => 'Выбери коктейль';

  @override
  String get heatRangeSetting => 'Календарь активности';

  @override
  String get heatRangeWeeks => '12 недель';

  @override
  String get heatRangeYear => '12 месяцев';

  @override
  String get heatRangeHint =>
      '12 месяцев показывают весь год. Листай вбок, чтобы вернуться назад, до первой тренировки.';

  @override
  String get pdfPlan => 'План в PDF';

  @override
  String get pdfPlanHint =>
      'Аккуратный лист с неделей и всеми программами — можно распечатать или отправить.';

  @override
  String get pdfExport => 'Экспорт в PDF';

  @override
  String get pdfFooter => 'Бесплатно, с открытым кодом и офлайн';

  @override
  String get shakeTag => 'Это коктейль';

  @override
  String get shakeTagHint => 'Появится в разделе «Твой коктейль»';

  @override
  String get shakeNone => 'Отметь свои коктейли — здесь появятся только они.';

  @override
  String get shakeMarkLabel => 'ОТМЕТИТЬ КАК КОКТЕЙЛЬ';

  @override
  String get shakeNew => 'Новый коктейль';

  @override
  String get shakeUntag => 'Не коктейль';

  @override
  String get pdfKicker => 'ПЛАН ТРЕНИРОВОК';

  @override
  String get pdfStatDays => 'ДНЕЙ / НЕД.';

  @override
  String get pdfStatMinutes => 'МИН / ТРЕНИРОВКА';

  @override
  String pdfMinutes(int n) {
    return '≈ $n мин';
  }

  @override
  String get workoutNotesTitle => 'Заметки к упражнению';

  @override
  String get workoutNoteEvery => 'Каждый раз';

  @override
  String get workoutNoteNext => 'В следующий раз';

  @override
  String get workoutNoteEveryHint => 'Показывается каждый раз. Удобно для настроек сиденья или блока.';

  @override
  String get workoutNoteNextHint => 'Покажется только в следующий раз, потом исчезнет.';

  @override
  String workoutNoteFromLast(String date) {
    return 'С прошлого раза · $date';
  }

  @override
  String get workoutNoteHint => 'Сиденье на 2, блок на 19…';

  @override
  String get notePinWorkout => 'Показывать на тренировке';

  @override
  String get assistedSetting => 'Гравитрон';

  @override
  String get assistedSettingHint =>
      'Вес помогает, поэтому меньше — лучше: для рекордов и рекомендаций лучше меньший вес помощи.';

  @override
  String get assistedRecordHint => 'Меньше всего помощи';

  @override
  String get trainAgainLabel => 'Ещё не тренировался? Напомнить снова';

  @override
  String get trainAgainOff => 'Нет';

  @override
  String trainAgainAfter(int n) {
    return '+$n ч';
  }

  @override
  String get trainAgainHint => 'Один раз и только если в этот день ты ещё не записал тренировку.';

  @override
  String get notifTrainAgainBody => 'Ещё есть время потренироваться сегодня.';

  @override
  String nextDeload(int n) {
    return 'легче: $n тренировок подряд без выполнения всех повторов';
  }

  @override
  String get historyTitle => 'История';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ТРЕНИРОВКИ',
      many: '$n ТРЕНИРОВОК',
      few: '$n ТРЕНИРОВКИ',
      one: '$n ТРЕНИРОВКА',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'В этом месяце тренировок нет';

  @override
  String get historyEmptyHint => 'Листай вбок или нажимай стрелки, чтобы увидеть другие месяцы.';

  @override
  String historyMore(int n) {
    return 'ещё $n';
  }

  @override
  String get stopwatch => 'Секундомер';

  @override
  String get proteinSource => 'Источник белка';

  @override
  String get proteinMixedShort => 'Смешанный';

  @override
  String get kcalActive => 'активные';

  @override
  String get kcalEstimated => 'оценка';

  @override
  String get kcalYours => 'твоё значение';

  @override
  String kcalTotalRest(String value) {
    return '$value всего, с учётом расхода в покое';
  }

  @override
  String get inclineLabel => 'Наклон';

  @override
  String get kcalUseOwn => 'Указать своё';

  @override
  String get kcalBackToEstimate => 'Вернуть оценку';

  @override
  String get kcalNeedsData => 'Добавь дистанцию и время, чтобы оценить расход калорий';

  @override
  String get kcalHowEstimated => 'Оценка по дистанции, времени, наклону и твоему весу (формула ACSM).';

  @override
  String get kcalOwnTitle => 'Активные калории';

  @override
  String get planMine => 'Мой план';

  @override
  String get planNew => 'Новый план';

  @override
  String get planSaveWeek => 'Сохранить эту неделю';

  @override
  String get planSaveWeekHint => 'Сохрани текущую неделю как план, к которому можно вернуться';

  @override
  String get planEmptyWeek => 'Начать пустую неделю';

  @override
  String get planEmptyWeekHint => 'Текущая неделя останется сохранённой как план';

  @override
  String get planName => 'Название плана';

  @override
  String get planRename => 'Переименовать';

  @override
  String get planDelete => 'Удалить план';

  @override
  String get plansHint => 'Изменения недели сохраняются в выбранном плане';

  @override
  String get progression => 'Прогрессия';

  @override
  String get progManual => 'Вручную';

  @override
  String get progManualHint => 'Без подсказок: ты сам выбираешь каждый вес.';

  @override
  String get progLinear => 'Линейная';

  @override
  String get progLinearHint => 'Выполни все повторения — вес увеличится.';

  @override
  String get progDouble => 'Двойная прогрессия';

  @override
  String get progDoubleHint => 'Больше повторений до верхней границы, затем больший вес.';

  @override
  String get progVolume => 'Повторы, подходы и вес';

  @override
  String get progVolumeHint => 'Повторы до верхней границы, затем ещё один подход, затем больший вес.';

  @override
  String get progAmrap => 'Последний подход до отказа';

  @override
  String get progAmrapHint =>
      'Последний подход: столько повторений, сколько сможешь. Выполни вдвое больше цели — прибавка к весу удвоится.';

  @override
  String get progStep => 'Шаг веса';

  @override
  String get progRange => 'Диапазон повторений';

  @override
  String get progSets => 'Подходы';

  @override
  String get progDeload => 'Легче после';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n неудачи',
      many: '$n неудач',
      few: '$n неудач',
      one: '$n неудачи',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Снизить на';

  @override
  String get progApply => 'Заполнять следующую тренировку';

  @override
  String get progApplyHint => 'Выключено: только подсказка.';

  @override
  String get nextMoreReps => 'тот же вес, на повтор больше';

  @override
  String get nextAddSet => 'на подход больше';

  @override
  String get nextAmrap => 'последний подход: сколько сможешь';

  @override
  String fillDay(String amount) {
    return 'Дополнить рацион · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return 'Останется $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Останется $kcal и $grams г белка';
  }

  @override
  String leftAfterOver(String kcal) {
    return 'На $kcal больше цели';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit в день';
  }

  @override
  String get byZone => 'По зонам';

  @override
  String get importAlreadyHave => 'Эти программы у тебя уже есть. Можно добавить их ещё раз как копию.';

  @override
  String get importAsCopy => 'Добавить копию';

  @override
  String get routineExerciseNote => 'Заметка программы';

  @override
  String get importRoutineNotes => 'Добавить недостающие заметки программы';

  @override
  String get routineNotesAdded => 'Заметки программы добавлены';

  @override
  String get importOwned => 'Уже есть';

  @override
  String get setDuplicated => 'Подход скопирован';

  @override
  String get setTypeCluster => 'Кластер';

  @override
  String get setTypeClusterInfo =>
      'Подход, разбитый на короткие блоки с паузами 15–30 секунд. Записывай общее число повторений.';

  @override
  String timesBodyweight(String value) {
    return '$value× твоего веса';
  }

  @override
  String get archiveRoutine => 'Архивировать программу';

  @override
  String get routineArchived => 'Программа в архиве';

  @override
  String get archivedRoutines => 'Архив';

  @override
  String get autoBackup => 'Автокопия';

  @override
  String get autoBackupHint =>
      'Сохраняет ZIP со всеми данными в выбранную папку. Синхронизируй её через Nextcloud, Syncthing или другое приложение, чтобы копия была не только на телефоне.';

  @override
  String get autoBackupFolder => 'Выбрать папку';

  @override
  String get autoBackupNoFolder => 'Папка не выбрана';

  @override
  String get autoBackupOff => 'Выключено';

  @override
  String get autoBackupWorkout => 'После каждой тренировки';

  @override
  String get autoBackupDaily => 'Раз в день';

  @override
  String get autoBackupWeekly => 'Раз в неделю';

  @override
  String get autoBackupOnLeave => 'При выходе из приложения';

  @override
  String get autoBackupKeep => 'Хранить копий';

  @override
  String get autoBackupNow => 'Сделать копию сейчас';

  @override
  String autoBackupLast(String when) {
    return 'Последняя копия $when';
  }

  @override
  String get autoBackupNever => 'Копий пока нет';

  @override
  String get autoBackupLost => 'Не удалось сохранить последнюю копию. Выбери папку заново.';

  @override
  String get autoBackupSaved => 'Копия сохранена';

  @override
  String get prepPortions => 'Порции';

  @override
  String get rotationAddRest => 'Добавить день отдыха';

  @override
  String get rotationRestHint => 'Сам сменится на следующий день';

  @override
  String get rotationRestToday => 'Сегодня';

  @override
  String get rotationSkipRest => 'Пропустить этот отдых';

  @override
  String rotationRestUpNext(String name) {
    return 'Дальше: $name';
  }

  @override
  String get trainAnyway => 'Всё равно тренироваться';

  @override
  String get healthTitle => 'Здоровье';

  @override
  String get healthSetting => 'Данные о здоровье';

  @override
  String get healthSettingHint => 'Данные Health Connect в Прогрессе';

  @override
  String get healthPickTitle => 'Данные о здоровье';

  @override
  String get healthPickHint =>
      'Выберите, что брать из Health Connect. Android спросит один раз для каждого. Данные только читаются и не покидают телефон.';

  @override
  String get healthGroupHeart => 'Сердце';

  @override
  String get healthGroupVitals => 'Показатели';

  @override
  String get healthGroupActivity => 'Активность';

  @override
  String get healthRestingHr => 'Пульс в покое';

  @override
  String get healthHeartRate => 'Средний пульс';

  @override
  String get healthHrv => 'Вариабельность пульса';

  @override
  String get healthSpo2 => 'Кислород в крови';

  @override
  String get healthRespiration => 'Частота дыхания';

  @override
  String get healthBloodPressure => 'Давление';

  @override
  String get healthTemperature => 'Температура тела';

  @override
  String get healthSleep => 'Сон';

  @override
  String get healthDistance => 'Дистанция';

  @override
  String get healthFloors => 'Пройдено этажей';

  @override
  String get healthElevation => 'Набор высоты';

  @override
  String get healthActiveKcal => 'Активные калории';

  @override
  String get healthNoData => 'Пока нет данных';

  @override
  String get healthReadFailed => 'Не удалось прочитать';

  @override
  String get healthAllow => 'Нажмите, чтобы разрешить';

  @override
  String get healthLast7 => 'Последние 7 дней';

  @override
  String get healthAvg30 => 'Среднее за 30 дней';

  @override
  String get healthLow => 'Минимум';

  @override
  String get healthHigh => 'Максимум';

  @override
  String get healthFrom => 'Из Health Connect · последние 30 дней';

  @override
  String get healthBpm => 'уд/мин';

  @override
  String get healthBreaths => 'вд/мин';

  @override
  String get weekTab => 'Неделя';

  @override
  String get muscleSetsList => 'Подходы по мышцам';

  @override
  String get fatTrans => 'Транс';

  @override
  String get fatTypesHint => 'Необязательно. Оставь пустым то, чего нет на этикетке.';

  @override
  String get sessionPhotos => 'Фото тренировки';

  @override
  String get sessionPhotosAdd => 'Добавить фото';

  @override
  String get sessionPhotosHint => 'Они сохраняются и в «Твои фото».';

  @override
  String get ladderTitle => 'Прогрессия';

  @override
  String get ladderHint =>
      'Расставьте шаги от лёгкого к трудному. Когда сделаете 3 подхода по 8 две тренировки подряд (5 в медленных), GymMane предложит следующий.';

  @override
  String get ladderBuiltIn =>
      'Основана на прогрессии приложения. Добавьте, уберите или переставьте шаги — и она станет прогрессией этой тренировки.';

  @override
  String get ladderNone => 'Пока нет. Нажмите, чтобы создать.';

  @override
  String ladderStep(int n, int total) {
    return 'Шаг $n из $total';
  }

  @override
  String get ladderAdd => 'Добавить шаг';

  @override
  String get ladderInRoutine => 'В тренировке';

  @override
  String get ladderClear => 'Взять из приложения';

  @override
  String get ladderPick => 'Выберите шаг';

  @override
  String get periodWeek => 'на этой неделе';

  @override
  String get periodMonth => 'в этом месяце';

  @override
  String get periodYear => 'в этом году';

  @override
  String get periodAll => 'за всё время';

  @override
  String get settingsSearch => 'Поиск по настройкам';

  @override
  String get settingsNoResults => 'Нет настройки с таким названием';

  @override
  String get settingsGroupApp => 'Ваше приложение';

  @override
  String get settingsGroupHome => 'Главная и дополнительно';

  @override
  String get settingsGroupData => 'Данные и помощь';

  @override
  String get healthAllowAll => 'Включить всё';

  @override
  String get healthSeeAll => 'Смотреть все';

  @override
  String get healthPinTitle => 'На карточке';

  @override
  String get healthPinHint => 'Выберите до 3 для карточки «Прогресс».';

  @override
  String get blurSetting => 'Эффекты размытия';

  @override
  String get blurSettingHint => 'Отключите, если телефон тормозит';

  @override
  String get lowEndTitle => 'На телефоне мало памяти';

  @override
  String get lowEndBody => 'Без размытия всё работает плавнее. Вернуть можно в Настройки → Общие.';

  @override
  String get lowEndOff => 'Отключить размытие';

  @override
  String get lowEndKeep => 'Оставить';

  @override
  String get momentsThisMonth => 'В этом месяце';

  @override
  String get momentsDays => 'Дни с фото';

  @override
  String get awardsPick => 'Выбрать для профиля';

  @override
  String get awardsPickHint => 'Нажмите на те, что хотите видеть в профиле';

  @override
  String get gymPassPicture => 'Сохранить фото кода';

  @override
  String get gymPassPictureHint =>
      'Для кодов, которые приложение не читает: показывает фото на полной яркости';

  @override
  String get gymPassPictureFormat => 'Фото';

  @override
  String get gymPassUsePicture => 'Сохранить фото';

  @override
  String get gymPassChangePicture => 'Сменить фото';

  @override
  String get cropTitle => 'Обрежьте код';

  @override
  String get cropHint => 'Потяните углы, чтобы остался только код';

  @override
  String get rotatePhoto => 'Повернуть';

  @override
  String get cardioNoSets => 'Кардио не идёт в недельные подходы по мышцам';

  @override
  String get countsAsWater => 'Считается водой';

  @override
  String get countsAsWaterHint => 'Для шейков на воде: запись добавляется и к твоей воде';

  @override
  String get waterPerServing => 'Вода на порцию';

  @override
  String get estOneRm => 'расчётный 1ПМ';

  @override
  String get newInWorkout => 'Новое в этой тренировке';

  @override
  String newInWorkoutHint(String routine) {
    return 'Добавь его в $routine с подходами, которые ты только что сделал. Остальная программа не изменится.';
  }

  @override
  String get addedToRoutine => 'Добавлено';

  @override
  String get addShort => 'Добавить';

  @override
  String get allTimeLifted => 'ПОДНЯТО';

  @override
  String get pctBodyweight => '% от веса тела';

  @override
  String get ofBodyweight => 'от твоего веса';

  @override
  String get recoveryStateMid => 'Восстанавливается';

  @override
  String get recoveryStateReady => 'Готова';

  @override
  String recoveringIn(String time) {
    return 'Восстановится через $time';
  }

  @override
  String readyIn(String time) {
    return 'Готова через $time';
  }

  @override
  String get recoveryReadyNow => 'Можно тренировать снова';

  @override
  String get restAfterThisSet => 'Отдых после этого подхода';

  @override
  String restUsual(String time) {
    return 'Обычно: $time';
  }

  @override
  String get restJustToday => 'Только для этого подхода, сегодня';

  @override
  String get restUseUsual => 'Вернуть обычный отдых';

  @override
  String get restChange => 'Изменить';

  @override
  String get noRestTimer => 'Без таймера';

  @override
  String get sessionMuscles => 'Мышцы этой тренировки';

  @override
  String get sessionMusclesHint =>
      'Бледное ещё впереди, яркое уже сделано. Подходы на мышцу, вспомогательные считаются наполовину.';

  @override
  String get miniBodySetting => 'Маленькая карта мышц у программ';

  @override
  String get miniBodySettingHint => 'Мышцы каждой программы';

  @override
  String get balanceTitle => 'Баланс силы';

  @override
  String get balanceWhy => 'Как это работает';

  @override
  String get balanceGood => 'Базовые упражнения в балансе';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift отстаёт: не хватает примерно $gap';
  }

  @override
  String get balanceHint =>
      'Сравнивает твои расчётные 1ПМ за последние 4 месяца с классическими пропорциями: присед 100%, становая 120%, жим лёжа 75%, тяга в наклоне 52%, жим стоя 45%. Упражнение сильно ниже остальных обычно слабое место.';

  @override
  String get balanceEven => 'В балансе';

  @override
  String get balanceBehindShort => 'Отстаёт';

  @override
  String get balanceAheadShort => 'Опережает';

  @override
  String get holdProgress => 'Прогресс по времени';

  @override
  String get holdProgressHint => 'Добавляет секунды, когда ты выдерживаешь все подходы';

  @override
  String holdProgressOn(int s) {
    return '+$s с каждый раз, когда выдерживаешь все подходы';
  }

  @override
  String get paceTitle => 'Темп за неделю';

  @override
  String get paceOn => 'В темпе';

  @override
  String get paceTooFast => 'Быстрее твоего диапазона';

  @override
  String get paceTooSlow => 'Медленнее твоего диапазона';

  @override
  String get paceWrongWay => 'В обратную сторону';

  @override
  String get paceDrifting => 'Колеблется больше, чем допускает поддержание';

  @override
  String get paceSetAim => 'Нажми, чтобы выбрать цель';

  @override
  String get paceBasis => 'Тренд взвешиваний за последние 3 недели, чтобы солёный ужин тебя не обманул.';

  @override
  String get paceAimTitle => 'Какая у тебя цель?';

  @override
  String get paceAimHint => 'Карточка скажет, подходит ли темп';

  @override
  String get paceLose => 'Сбросить';

  @override
  String get paceHold => 'Держать';

  @override
  String get paceGain => 'Набрать';

  @override
  String get paceAuto => 'Автоматически';

  @override
  String get paceLoseRange => '0,5–1% веса в неделю';

  @override
  String get paceHoldRange => 'В пределах 0,25% в неделю';

  @override
  String get paceGainRange => '0,25–0,5% веса в неделю';

  @override
  String get paceAutoHint => 'По твоему целевому весу';

  @override
  String get weekShort => 'нед.';

  @override
  String get weightStack => 'Стек блинов';

  @override
  String get weightStackHint =>
      'Реальные веса этого тренажёра. Кнопки + и −, прогресс и разгрузка попадают только на них.';

  @override
  String get weightStackOff => 'Выключен: обычный шаг веса';

  @override
  String get stackFrom => 'От';

  @override
  String get stackTo => 'До';

  @override
  String get stackEvery => 'Каждые';

  @override
  String get stackFill => 'Заполнить стек';

  @override
  String get stackTapToFix => 'Нажми на вес, чтобы исправить странный или удалить.';

  @override
  String get stackAddWeight => 'Добавить вес';

  @override
  String get stackEditWeight => 'Вес на штифте';

  @override
  String get stackClear => 'Удалить стек';

  @override
  String stackCount(int n) {
    return 'Весов: $n';
  }

  @override
  String get healthLinksTitle => 'С твоими тренировками';

  @override
  String get healthLinkHeart => 'Пульс с часов';

  @override
  String get healthLinkHeartHint => 'Средний и максимальный пульс каждой тренировки, с любых часов';

  @override
  String get healthLinkWorkouts => 'Тренировки с часов';

  @override
  String get healthLinkWorkoutsHint =>
      'Пробежки, заезды, плавание и спорт за последние 30 дней. Никогда не дублирует те, что ты записал здесь.';

  @override
  String get healthLinkWeight => 'Взвешивания из других приложений';

  @override
  String get healthLinkWeightHint =>
      'Взвешивания с весов за последние 30 дней. Никогда не заменяет те, что ты ввёл сам.';

  @override
  String get healthLinkDenied => 'Health Connect не дал разрешения';

  @override
  String get healthOpenSettings => 'Открыть';

  @override
  String hrMaxShort(int bpm) {
    return 'макс. $bpm';
  }

  @override
  String get setNote => 'Заметка к подходу';

  @override
  String get setNoteHint => 'Хват, дискомфорт, подсказка, которая сработала…';

  @override
  String setNoteLast(String note) {
    return 'В прошлый раз: $note';
  }

  @override
  String get lastTimeNotes => 'В прошлый раз';

  @override
  String setNoteLine(int n, String note) {
    return 'Подход $n · $note';
  }

  @override
  String get newMeasure => 'Новый замер';

  @override
  String get newMeasureHint => 'Что хочешь отслеживать: запястье, пульс в покое, воду в теле…';

  @override
  String get measureKindLength => 'Длина';

  @override
  String get measureKindLengthHint => 'В см или дюймах, как остальные';

  @override
  String get measureKindOther => 'Другое';

  @override
  String get measureKindOtherHint => 'Со своей единицей';

  @override
  String get measureUnit => 'Единица';

  @override
  String get measureUnitHint => 'мм, уд/мин, кг…';

  @override
  String get measureNameHint => 'Запястье, пульс в покое…';

  @override
  String get measureRename => 'Переименовать';

  @override
  String measureDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get measureDeleteBody => 'Все записанные значения тоже удалятся.';

  @override
  String get measureDelete => 'Удалить этот замер';

  @override
  String get measureEvery => 'Напоминать о замерах';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Через $n дня',
      many: 'Через $n дней',
      few: 'Через $n дня',
      one: 'Завтра',
      zero: 'Сегодня',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Пора замериться';

  @override
  String get notifMeasureChannel => 'Замеры тела';

  @override
  String get notifMeasureChannelWhy => 'Напоминание, когда пора снова замериться.';

  @override
  String get notifMeasureTitle => 'Пора замериться';

  @override
  String notifMeasureBody(int n) {
    return 'Прошло дней: $n. То же место, то же время дня.';
  }

  @override
  String get healthLinkWrite => 'Сохранять тренировки';

  @override
  String get healthLinkWriteHint =>
      'Каждая завершённая тренировка уходит в Health Connect со временем и типом, чтобы её учитывали и другие приложения. Также отправит последние 30 дней.';

  @override
  String get healthWorkoutTitle => 'Тренировка';

  @override
  String get circuits => 'Круговые на время';

  @override
  String get circuitsHint => 'Работа и отдых по таймеру, круг за кругом';

  @override
  String get newCircuit => 'Новая круговая';

  @override
  String get editCircuit => 'Изменить круговую';

  @override
  String get circuitDefaultName => 'Круговая';

  @override
  String get circuitNameHint => 'Название, например Финишер на пресс';

  @override
  String get circuitRounds => 'Круги';

  @override
  String get circuitRoundRest => 'Отдых между кругами';

  @override
  String get circuitWork => 'Работа';

  @override
  String get circuitRest => 'Отдых';

  @override
  String get circuitAdd => 'Добавить упражнение';

  @override
  String get circuitEmpty =>
      'Добавь упражнения в том порядке, в котором будешь их делать. Одно может быть дважды, как боковая планка на каждую сторону.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps упражнения',
      many: '$steps упражнений',
      few: '$steps упражнения',
      one: '1 упражнение',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds круга',
      many: '$rounds кругов',
      few: '$rounds круга',
      one: '1 круг',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Начать';

  @override
  String get circuitGetReady => 'Приготовься';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Круг $n из $total';
  }

  @override
  String circuitNext(String name) {
    return 'Дальше: $name';
  }

  @override
  String get circuitFinishLine => 'Последнее, и всё';

  @override
  String get circuitDone => 'Круговая готова';

  @override
  String circuitDoneBody(String time) {
    return '$time · сохранено в истории';
  }

  @override
  String get circuitStopTitle => 'Остановить круговую?';

  @override
  String get circuitStopBody => 'Всё, что уже сделано, сохранится в истории.';

  @override
  String get circuitStop => 'Остановить';

  @override
  String get circuitKeepGoing => 'Продолжить';

  @override
  String circuitDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get circuitDeleteBody => 'Тренировки, уже сделанные с ней, останутся в истории.';

  @override
  String get circuitPickExercise => 'Выбери упражнение';

  @override
  String get circuitNoSteps => 'Добавь хотя бы одно упражнение';

  @override
  String get circuitPrevious => 'Назад';

  @override
  String get circuitUpNext => 'Сейчас будет';

  @override
  String get foodGroupNew => 'Новая категория';

  @override
  String get foodGroupHint => 'Готовая еда, заморозка…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n продукта',
      many: '$n продуктов',
      few: '$n продукта',
      one: '$n продукт',
      zero: 'Пока нет продуктов',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get foodGroupDeleteBody => 'Твои продукты останутся, просто без этой категории.';

  @override
  String onbHello(String name) {
    return 'Привет, $name';
  }

  @override
  String get onbPlaceHero => 'упражнений тебе доступно';

  @override
  String get settingsRests => 'Отдых';

  @override
  String get settingsDuring => 'Во время тренировки';

  @override
  String get settingsLook => 'Внешний вид';

  @override
  String get importCardTitle => 'Перенесите сюда свои тренировки';

  @override
  String get importCardBody => 'Из Hevy, Strong, FitNotes и других';

  @override
  String get checkInTitle => 'Как ты себя чувствовал?';

  @override
  String get checkInSleep => 'Сон';

  @override
  String get checkInEnergy => 'Энергия';

  @override
  String get checkInSkip => 'Необязательно';

  @override
  String get checkInLevel1 => 'Ужасно';

  @override
  String get checkInLevel2 => 'Слабо';

  @override
  String get checkInLevel3 => 'Нормально';

  @override
  String get checkInLevel4 => 'Хорошо';

  @override
  String get checkInLevel5 => 'Отлично';

  @override
  String get checkInSetting => 'Сон и энергия';

  @override
  String get checkInSettingHint => 'Спрашивать после каждой тренировки';

  @override
  String get readinessTitle => 'Сон и энергия';

  @override
  String get readinessWaiting => 'Продолжай оценивать тренировки';

  @override
  String get readinessWaitingHint =>
      'После нескольких хороших и плохих дней ты увидишь, как они меняют твои веса.';

  @override
  String readinessSleepLess(int n) {
    return 'В дни с плохим сном ты поднимаешь на $n% меньше';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Забавно: в дни с плохим сном ты поднимаешь на $n% больше';
  }

  @override
  String get readinessSleepNone => 'Сон почти не влияет на твои веса';

  @override
  String readinessEnergyLess(int n) {
    return 'В дни с низкой энергией ты поднимаешь на $n% меньше';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'В дни с низкой энергией ты всё равно поднимаешь на $n% больше';
  }

  @override
  String get readinessEnergyNone => 'Энергия почти не влияет на твои веса';

  @override
  String get readinessHint => 'Сравнивает каждый оценённый 1ПМ с твоим лучшим за предыдущие 90 дней.';

  @override
  String get readinessLast30 => 'Среднее за последние 30 дней';

  @override
  String get kindSport => 'Спорт';

  @override
  String get clearWorkouts => 'Удалить только тренировки';

  @override
  String get clearWorkoutsNone => 'Нет тренировок для удаления';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Удалить $n тренировки?',
      many: 'Удалить $n тренировок?',
      few: 'Удалить $n тренировки?',
      one: 'Удалить $n тренировку?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Уйдут история, рекорды и медали. Останутся программы, упражнения, фото, замеры, питание и настройки. Сначала сделай резервную копию, если захочешь их вернуть.';

  @override
  String get clearWorkoutsConfirm => 'Удалить тренировки';

  @override
  String get clearWorkoutsDone => 'Тренировки удалены';

  @override
  String get reportTitle => 'Отчёт';

  @override
  String get reportHint => 'Выбери даты и поделись PDF или CSV';

  @override
  String get reportCustom => 'Другое';

  @override
  String get reportPickRange => 'Выбрать даты';

  @override
  String get reportEmpty => 'Между этими датами ничего не записано.';

  @override
  String get reportKicker => 'ОТЧЁТ О ТРЕНИРОВКАХ';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'ТРЕНИРОВКИ';

  @override
  String get reportPerWeek => 'В НЕДЕЛЮ';

  @override
  String get reportHours => 'ЧАСЫ';

  @override
  String get reportVsPrev => 'Проценты сравниваются с таким же числом дней сразу перед этим.';

  @override
  String get reportRecords => 'Новые рекорды';

  @override
  String get reportLifts => 'Упражнения';

  @override
  String get reportSessionsCol => 'ДНИ';

  @override
  String get reportBestCol => 'ЛУЧШИЙ 1ПМ';

  @override
  String get reportChangeCol => 'ИЗМЕНЕНИЕ';

  @override
  String get reportBestHint =>
      'Лучший 1ПМ оценивается по твоим подходам. Изменение сравнивает первый и последний день упражнения в этом отчёте.';

  @override
  String get reportMuscles => 'Подходы на мышцу';

  @override
  String get reportBody => 'Тело и восстановление';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Питание · среднее за $n дня',
      many: 'Питание · среднее за $n дней',
      few: 'Питание · среднее за $n дня',
      one: 'Питание · среднее за $n день',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n нового рекорда',
      many: '$n новых рекордов',
      few: '$n новых рекорда',
      one: '$n новый рекорд',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n упражнения',
      many: '$n упражнений',
      few: '$n упражнения',
      one: '$n упражнение',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal и $protein г белка в день · записано дней: $days';
  }

  @override
  String get reportShareCsv => 'Экспорт CSV';

  @override
  String get reportChooseCsv => 'Выберите, какими CSV-файлами поделиться.';

  @override
  String get reportWeighIns => 'Взвешивания';

  @override
  String get reportSessionDetails => 'Подробности тренировок';

  @override
  String get reportShareCsvBoth => 'Экспорт CSV (тренировки и питание)';

  @override
  String fastMinutes(int n) {
    return '$n мин';
  }

  @override
  String fastHours(int n) {
    return '$n ч';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String get fastTracker => 'Интервальное голодание';

  @override
  String fastTitle(int fast, int eat) {
    return 'Голодание $fast:$eat';
  }

  @override
  String get fastOptions => 'Настройки голодания';

  @override
  String get fastWindowOpen => 'Окно питания открыто';

  @override
  String get fastLeft => 'Осталось';

  @override
  String get fastDoneLabel => 'Цель достигнута';

  @override
  String get fastIdle => 'Запусти после последнего приёма пищи';

  @override
  String fastLast(String time) {
    return 'Последнее голодание: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n подряд';
  }

  @override
  String fastReached(String time) {
    return '$time сверх цели';
  }

  @override
  String fastEndsAt(String time) {
    return 'Закончится в $time';
  }

  @override
  String fastSince(String time) {
    return 'С $time';
  }

  @override
  String get fastStartedAt => 'Когда ты начал голодание?';

  @override
  String get fastStart => 'Начать голодание';

  @override
  String fastFromMeal(String time) {
    return 'С $time';
  }

  @override
  String get fastEnd => 'Завершить голодание';

  @override
  String get fastCancel => 'Отменить это голодание';

  @override
  String get fastPlan => 'План голодания';

  @override
  String get fastPlanHint => 'Часы голодания : часы питания';

  @override
  String get fastThisWeek => 'Последние 7 дней';

  @override
  String get fastCount => 'Голодания';

  @override
  String get fastReachedCount => 'Достигнуто';

  @override
  String get fastAverage => 'В среднем';

  @override
  String get fastHistory => 'Недавние голодания';

  @override
  String get notifFastLiveChannel => 'Идёт голодание';

  @override
  String get notifFastLiveChannelWhy => 'Тихий обратный отсчёт, пока ты голодаешь.';

  @override
  String get notifRecoveryChannel => 'Таймер восстановления';

  @override
  String get notifRecoveryChannelWhy => 'Сообщает, когда этап сауны или холодной ванны закончился';

  @override
  String get notifRecoveryLiveChannel => 'Идёт восстановление';

  @override
  String get notifRecoveryLiveChannelWhy => 'Показывает текущий таймер сауны или холодной ванны.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'Цель в $time';
  }

  @override
  String get notifRecoveryGoal => 'Цель достигнута';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done завершён · сейчас: $next';
  }

  @override
  String get notifFastChannel => 'Голодание';

  @override
  String get notifFastChannelWhy => 'Сообщает, когда голодание завершено.';

  @override
  String get notifFastLiveTitle => 'Голодание';

  @override
  String notifFastLiveBody(String time) {
    return 'Окно питания откроется в $time';
  }

  @override
  String get notifFastDoneTitle => 'Голодание завершено';

  @override
  String notifFastDoneBody(int n) {
    return '$n ч. Окно питания открыто.';
  }

  @override
  String get newExerciseHint => 'Нужно только название. Остальное помогает, но его можно добавить позже.';

  @override
  String get supportThanksTitle => 'Спасибо, что ты здесь 🤍';

  @override
  String get supportThanksBody =>
      'GymMane бесплатен и всегда будет бесплатным, без рекламы и подвохов.\n\nЕсли он помогает тебе тренироваться, угости меня кофе — это поднимет мне настроение ☕\nА если не можешь, ничего страшного: звезда на GitHub тоже ⭐';

  @override
  String get perfSetting => 'Производительность';

  @override
  String get perfSheetHint =>
      'Сколько ресурсов телефона использует GymMane. Каждую часть можно изменить ниже.';

  @override
  String get perfLite => 'Экономный';

  @override
  String get perfLiteHint => 'Без размытия и со спокойными движениями. Для телефонов, которым тяжело.';

  @override
  String get perfBalanced => 'Сбалансированный';

  @override
  String get perfBalancedHint => 'Размытие и анимации без разряда батареи.';

  @override
  String get perfMax => 'Максимальный';

  @override
  String perfMaxHint(int hz) {
    return 'Более тонкое размытие и экран $hz Гц. Для флагманов.';
  }

  @override
  String get perfMaxHintNoHz => 'Более тонкое размытие везде. Для флагманов.';

  @override
  String get perfCustom => 'Свой';

  @override
  String get perfTweak => 'Тонкая настройка';

  @override
  String get perfFine => 'Тонкое размытие';

  @override
  String get perfFineHint => 'Мягче края и чётче фон за панелями';

  @override
  String perfHz(int hz) {
    return 'Экран $hz Гц';
  }

  @override
  String get perfHzHint => 'Всё прокручивается плавнее, за чуть больший расход батареи';

  @override
  String get lowEndLiteBody =>
      'В экономном режиме (без размытия, спокойные движения) на нём будет плавнее. Изменить можно в Настройки → Общие → Производительность.';

  @override
  String get lowEndLiteOn => 'Включить экономный режим';

  @override
  String get dayOffHint => 'Серия и напоминание не тронут этот день';

  @override
  String get dayOffTrained => 'Я тренировался, просто не записал';

  @override
  String startMoreRoutines(int n) {
    return '$n more routines';
  }

  @override
  String get showLess => 'Show less';

  @override
  String get pdfView => 'View PDF';

  @override
  String get pdfSaved => 'PDF saved';

  @override
  String get pdfFailed => 'The PDF could not be created';

  @override
  String get resetPicks => 'Clear or restore the selection';

  @override
  String get trainedWhat => 'What did you do?';

  @override
  String get trainedWhatHint => 'The day already counts. Log the workout too, if you like.';

  @override
  String get trainedJustMark => 'Just keep the day marked';

  @override
  String get templateHave => 'Already in your routines';

  @override
  String get dayOffSick => 'Болезнь';

  @override
  String get dayOffTravel => 'Поездка';

  @override
  String get dayOffInjury => 'Травма';

  @override
  String get dayOffRest => 'Отдых';

  @override
  String get altsTitle => 'Замены';

  @override
  String get altsHint => 'На случай, если тренажёр занят';

  @override
  String altsPickHint(int count) {
    return 'Выбери до $count. Если тренажёр занят, заменишь одним касанием.';
  }

  @override
  String get placeDumbbells => 'Гантели';

  @override
  String get dumbbellsHint =>
      'Вес одной гантели. Прогрессия и кнопки + и − здесь будут попадать только на эти значения.';

  @override
  String get dumbbellOther => 'Другой вес';

  @override
  String get tuneTitle => 'Объём сегодня';

  @override
  String get tuneHint => 'Расскажи, как ощущалась каждая мышца, и я подстрою подходы на следующий раз.';

  @override
  String get tuneLess => 'Мало';

  @override
  String get tuneRight => 'В самый раз';

  @override
  String get tuneMore => 'Много';

  @override
  String tuneNext(String sets, String name) {
    return 'В следующий раз: $sets для $name';
  }

  @override
  String get tuneSame => 'В следующий раз без изменений';

  @override
  String get tuneSetting => 'Подходы под каждую мышцу';

  @override
  String get tuneSettingHint => 'После тренировки оцени каждую мышцу, и подходы подстроятся';

  @override
  String insightLoad(int pct) {
    return 'На $pct % больше подходов, чем в твою обычную неделю. Следи за восстановлением.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: без нагрузки $days дн.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Ты больше жмёшь, чем тянешь: $a подходов против $b за четыре недели.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Ты больше тянешь, чем жмёшь: $a подходов против $b за четыре недели.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: на $pct % сильнее, чем в прошлом месяце.';
  }

  @override
  String recapPull(String month) {
    return 'Тяни дальше, чтобы увидеть свой $month';
  }

  @override
  String get recapRelease => 'Отпусти';

  @override
  String recapHi(String name) {
    return 'Привет, $name';
  }

  @override
  String recapReady(String month) {
    return 'Посмотрим, что ты сделал за $month?';
  }

  @override
  String get recapGo => 'Поехали';

  @override
  String recapEmpty(String month) {
    return 'За $month пока нет тренировок. Первая всё откроет.';
  }

  @override
  String get recapClose => 'Закрыть';

  @override
  String get recapShare => 'Поделиться';

  @override
  String get recapWorkoutsKicker => 'В этом месяце у тебя';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'тренировки',
      many: 'тренировок',
      few: 'тренировки',
      one: 'тренировка',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'За $n разных дня',
      many: 'За $n разных дней',
      few: 'За $n разных дня',
      one: 'За $n разный день',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Время под штангой';

  @override
  String recapLongest(String time, String date) {
    return 'Самая долгая тренировка: $time, $date';
  }

  @override
  String get recapVolumeKicker => 'Ты поднял';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Как поднять $count машины',
      many: 'Как поднять $count машин',
      few: 'Как поднять $count машины',
      one: 'Как поднять $count машину',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Больше всего: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Мышца месяца';

  @override
  String get recapRecordsKicker => 'Новые рекорды';

  @override
  String recapNoRecords(int n) {
    return 'В этот раз без рекордов, но подходов в копилке: $n.';
  }

  @override
  String get recapHabitKicker => 'Твоё время';

  @override
  String recapHabitStart(String time) {
    return 'Обычно ты начинаешь в $time';
  }

  @override
  String get recapShareKicker => 'Твой месяц, готов к публикации';

  @override
  String get recapTickWorkouts => 'Тренировки';

  @override
  String get recapTickTime => 'Время';

  @override
  String get recapTickVolume => 'Нагрузка';

  @override
  String get recapTickRecords => 'Рекорды';

  @override
  String recapAvg(int n) {
    return 'В среднем $n мин на тренировку';
  }

  @override
  String get recapLiftKicker => 'Упражнение месяца';

  @override
  String get recapBest => 'Лучший';

  @override
  String get recapTimes => 'Дни';

  @override
  String get recapDaysLabel => 'Дни';

  @override
  String get recapAvgLabel => 'Среднее';

  @override
  String recapCalendarLine(int workouts, int days) {
    return 'Тренировок: $workouts, дней: $days';
  }

  @override
  String get recapFavLabel => 'Твой день';

  @override
  String get recapWatermark => 'бесплатный дневник тренировок';

  @override
  String get recapTickSteps => 'Шаги';

  @override
  String get recapTickFood => 'Еда';

  @override
  String get recapCardioKicker => 'Кардио';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки',
      many: '$n тренировок',
      few: '$n тренировки',
      one: '$n тренировку',
    );
    return '$minutes мин за $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n кардиотренировки',
      many: '$n кардиотренировок',
      few: '$n кардиотренировки',
      one: '$n кардиотренировка',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Твой любимый: $name';
  }

  @override
  String get recapStepsKicker => 'Ты прошёл';

  @override
  String get recapStepsWord => 'шагов';

  @override
  String recapStepsAvg(String value) {
    return 'В среднем $value в день';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Лучший день: $value, $date';
  }

  @override
  String get recapFoodKicker => 'В твоей тарелке';

  @override
  String get recapLiftRest => 'Следом идут';

  @override
  String recapSameAs(String month) {
    return 'Как и за $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return 'На $value больше, чем за $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return 'На $value меньше, чем за $month';
  }

  @override
  String get recapTickMedals => 'Медали';

  @override
  String get recapTickSleep => 'Сон';

  @override
  String get recapMedalsKicker => 'Полученные медали';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'И ещё $n', one: 'И ещё одна');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Ты спал';

  @override
  String get recapSleepAvg => 'за ночь в среднем';

  @override
  String recapSleepBest(String value, String date) {
    return 'Лучшая ночь: $value, $date';
  }

  @override
  String get recapCardSummary => 'Итоги';

  @override
  String get recapCardCalendar => 'Календарь';

  @override
  String get recapCardLift => 'Упражнение';

  @override
  String get recapPeakKicker => 'Твоя самая тяжёлая тренировка';

  @override
  String get recapTickPeak => 'Тренировка';

  @override
  String get recapFreshKicker => 'Впервые в этом месяце';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'новых упражнения',
      many: 'новых упражнений',
      few: 'новых упражнения',
      one: 'новое упражнение',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Новое';

  @override
  String get recapYearWorkoutsKicker => 'В этом году у тебя';

  @override
  String get recapYearMuscleKicker => 'Мышца года';

  @override
  String get recapYearShareKicker => 'Твой год, готов к публикации';

  @override
  String get recapYearLiftKicker => 'Упражнение года';

  @override
  String get recapYearFreshKicker => 'Впервые в этом году';

  @override
  String get recapYearFoodStarKicker => 'Твоя еда года';

  @override
  String recapBestMonth(String month, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки',
      many: '$n тренировок',
      few: '$n тренировки',
      one: '$n тренировка',
    );
    return 'Лучший месяц: $month — $_temp0';
  }

  @override
  String recapStreak(int n) {
    return 'Дней подряд: $n, твоя самая длинная серия';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки',
      many: '$n тренировок',
      few: '$n тренировки',
      one: '$n тренировка',
    );
    return 'Год назад: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'В этом месяце забыто: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'белка в день · цель $goal г';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'В тарелке $n дня',
      many: 'В тарелке $n дней',
      few: 'В тарелке $n дня',
      one: 'В тарелке $n день',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Белок · г/день';

  @override
  String get recapFoodGoalDays => 'Цель выполнена';

  @override
  String get recapFoodWaterLabel => 'Вода/день';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Твоя еда месяца';

  @override
  String get onbSpeedTitle => 'Чтобы всё шло плавно';

  @override
  String get onbSpeedWhy =>
      'Похоже, твоему телефону тяжело. Выключи это, и всё станет плавнее: попробуй и посмотри на превью.';

  @override
  String get onbSpeedMotion => 'Анимации';

  @override
  String get onbSpeedBlurHint => 'Матовое стекло за панелями и полосами';

  @override
  String get onbSpeedMotionHint => 'Выезжающие экраны и панели';

  @override
  String get onbSpeedLater => 'Изменить можно в любой момент в Настройки › Общие › Производительность.';

  @override
  String get notifSoundSetting => 'Звуки уведомлений';

  @override
  String get notifSoundRowHint => 'Как звучит каждый тип напоминания';

  @override
  String get notifSoundHint =>
      'Выбери звук для каждого типа напоминания. «С телефона» открывает звуки телефона, и на большинстве телефонов там можно добавить свою песню.';

  @override
  String get notifSoundTrain => 'Тренировки';

  @override
  String get notifSoundFood => 'Еда, добавки и голодание';

  @override
  String get notifSoundOther => 'Фото и замеры';

  @override
  String get notifSoundNormal => 'Обычный';

  @override
  String get notifSoundPhone => 'С телефона';

  @override
  String get notifSoundSilent => 'Без звука';

  @override
  String get notifSoundPhoneHint => 'Нажми, чтобы послушать. Сохраняется сразу.';

  @override
  String get notifSoundMore => 'Другой файл…';

  @override
  String get notifSoundChange => 'Изменить';

  @override
  String get workoutNoteAdd => 'Закреплённая заметка: сиденье, хват, тренажёр…';

  @override
  String get autoProgressSetting => 'Автопрогрессия';

  @override
  String get autoProgressRowHint => 'Что она предлагает на следующий раз';

  @override
  String get autoProgressOff => 'Выключена';

  @override
  String get autoProgressWeight => 'Добавлять вес';

  @override
  String get autoProgressReps => 'Добавлять повторы';

  @override
  String get autoProgressHint =>
      'Когда ты начинаешь тренировку, GymMane заполняет следующий шаг для каждого упражнения. С «Добавлять повторы» ты добавляешь один повтор на подход до 12, потом вес растёт и ты снова начинаешь с 8. Каждое упражнение всё равно можно настроить на его странице.';

  @override
  String get noteFolders => 'Папки';

  @override
  String get noteFolderNew => 'Новая папка';

  @override
  String get noteFolderEdit => 'Изменить папку';

  @override
  String get noteFolderName => 'Название папки';

  @override
  String get noteFolderLabel => 'Папка';

  @override
  String get noteFolderNone => 'Без папки';

  @override
  String get noteFolderDelete => 'Удалить папку?';

  @override
  String get noteFolderDeleteBody => 'Заметки останутся: они просто выйдут из папки.';

  @override
  String get foodArchivedToast => 'Продукт в архиве';

  @override
  String get planArchivedToast => 'План в архиве';

  @override
  String get suppArchivedToast => 'Добавка в архиве';

  @override
  String get voiceSetting => 'Голос тренировки';

  @override
  String get voiceSettingHint => 'Называет следующий подход и отсчитывает конец отдыха голосом телефона';

  @override
  String get voiceHello => 'Голос включён';

  @override
  String voiceRest(String time) {
    return 'Отдых $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Дальше: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps повторов с $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps повторов';
  }

  @override
  String get voiceGo => 'Поехали!';

  @override
  String get deloadSetting => 'Разгрузочная неделя';

  @override
  String get deloadOff => 'Никогда';

  @override
  String deloadEvery(int weeks) {
    return 'Каждые $weeks нед.';
  }

  @override
  String get deloadHint =>
      'Раз в несколько недель лёгкая неделя для восстановления: половина подходов и на 10 % меньше вес. Эта неделя не засчитывается в прогрессию.';

  @override
  String get deloadRowHint => 'Лёгкая неделя раз в несколько недель';

  @override
  String get deloadNow => 'Разгрузочная неделя';

  @override
  String get deloadNowHint => 'Сегодня половина подходов и на 10 % меньше вес';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Через $weeks недели',
      many: 'Через $weeks недель',
      few: 'Через $weeks недели',
      one: 'На следующей неделе',
      zero: 'На этой неделе',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Тренироваться как обычно';

  @override
  String get voiceSheetTitle => 'Как работает голос';

  @override
  String get voicePointRest => 'Когда ты отмечаешь подход, он называет время отдыха и что будет дальше.';

  @override
  String get voicePointCount => 'Он считает 3, 2, 1 в конце отдыха и зовёт тебя обратно.';

  @override
  String get voicePointPhone => 'Он использует голос твоего телефона и звучит поверх музыки.';

  @override
  String get voiceTry => 'Проверить голос';

  @override
  String get voiceNoEngine => 'На твоём телефоне не включён синтезатор речи.';

  @override
  String get voiceNoLang => 'Нет голоса для твоего языка. Скачай его в настройках голоса телефона.';

  @override
  String get voiceOpenSettings => 'Настройки голоса';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунды',
      many: '$count секунд',
      few: '$count секунды',
      one: '1 секунда',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'и';

  @override
  String get repRecordsTitle => 'Лучший вес по повторам';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'капсулы',
      many: 'капсул',
      few: 'капсулы',
      one: 'капсула',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'таблетки',
      many: 'таблеток',
      few: 'таблетки',
      one: 'таблетка',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'мерной ложки',
      many: 'мерных ложек',
      few: 'мерные ложки',
      one: 'мерная ложка',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'капли',
      many: 'капель',
      few: 'капли',
      one: 'капля',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'порции',
      many: 'порций',
      few: 'порции',
      one: 'порция',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'МЕ';

  @override
  String get suppLeft => 'Остаток';

  @override
  String get suppLeftHint => 'Необязательно';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Хватит на $n дня',
      many: 'Хватит на $n дней',
      few: 'Хватит на $n дня',
      one: 'Хватит на $n день',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Закончилось';

  @override
  String get lightSession => 'Лёгкая тренировка';

  @override
  String get lightSessionHint => 'Сохраняется в истории и статистике, но не меняет твои следующие цели.';

  @override
  String get lightSessionNote => 'Не засчитывается в прогрессию';

  @override
  String get lightSessionOff => 'Выключить';

  @override
  String get eachSideRepsHint =>
      'Записывай повторы левой и правой стороны отдельно. Прогрессия ориентируется на более слабую сторону.';

  @override
  String get repsLeftCol => 'ПОВТ. Л';

  @override
  String get repsRightCol => 'ПОВТ. П';

  @override
  String get repsLeftTitle => 'ПОВТОРЫ СЛЕВА';

  @override
  String get repsRightTitle => 'ПОВТОРЫ СПРАВА';

  @override
  String sidesReps(int l, int r) {
    return 'Л$l П$r';
  }

  @override
  String get progSchemeTitle => 'Прогрессия веса';

  @override
  String get groupMoveUp => 'Переместить группу вверх';

  @override
  String get groupMoveDown => 'Переместить группу вниз';

  @override
  String get mealAiRow => 'Спросить ИИ';

  @override
  String get mealAiRowHint => 'Скопируй запрос, вставь ответ';

  @override
  String get mealAiTitle => 'Еда с ИИ';

  @override
  String get mealAiSubtitle => 'Работает с любым чат-ботом. Приложение остаётся офлайн.';

  @override
  String get mealAiStepAsk => 'Спросить';

  @override
  String get mealAiStepPaste => 'Вставить';

  @override
  String get mealAiWholeDay => 'Весь день';

  @override
  String get mealAiTarget => 'Цель';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Сегодня у тебя осталось $kcal и $protein г белка';
  }

  @override
  String get mealAiStyle => 'Твой вкус';

  @override
  String get mealAiTagProtein => 'Много белка';

  @override
  String get mealAiTagVeggie => 'Вегетарианское';

  @override
  String get mealAiTagVegan => 'Веганское';

  @override
  String get mealAiTagNoGluten => 'Без глютена';

  @override
  String get mealAiTagNoLactose => 'Без лактозы';

  @override
  String get mealAiTagQuick => 'Быстро';

  @override
  String get mealAiTagNoCook => 'Без готовки';

  @override
  String get mealAiTagCheap => 'Бюджетно';

  @override
  String get mealAiNotesHint => 'Дома есть… Не люблю… аллергии…';

  @override
  String get mealAiOptions => 'Варианты';

  @override
  String get mealAiCopy => 'Скопировать запрос';

  @override
  String get mealAiCopied => 'Запрос скопирован';

  @override
  String get mealAiCopiedHint => 'Вставь его в свой ИИ и вернись сюда с ответом';

  @override
  String get mealAiShowText => 'Показать запрос';

  @override
  String get mealAiHideText => 'Скрыть запрос';

  @override
  String get mealAiPasteHint => 'Вставь сюда ответ ИИ';

  @override
  String get mealAiReview => 'Проверить ответ';

  @override
  String get mealAiUnreadable => 'Я не нашёл в этом тексте ни одного продукта';

  @override
  String get mealAiUnreadableHint => 'Попроси ИИ прислать только JSON, одним блоком кода, в формате запроса.';

  @override
  String get mealAiCopyFix => 'Скопировать эту фразу';

  @override
  String mealAiOption(int n) {
    return 'Вариант $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Добавить в: $meal';
  }

  @override
  String get mealAiAddDay => 'Добавить на сегодня';

  @override
  String get mealAiAddPick => 'Добавить';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Добавлено $n продукта',
      many: 'Добавлено $n продуктов',
      few: 'Добавлено $n продукта',
      one: 'Добавлен $n продукт',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Сохранить как рецепт';

  @override
  String get mealAiSavePlan => 'Сохранить как план';

  @override
  String get mealAiRecipeSaved => 'Рецепт сохранён';

  @override
  String get mealAiPlanSaved => 'План сохранён';

  @override
  String get mealAiFlagEstimated => 'Оценка ИИ';

  @override
  String get mealAiFlagAdjusted => 'Калории исправлены по макросам';

  @override
  String get mealAiFlagDoubtful => 'Не сходится, проверь';

  @override
  String get mealAiFlagNoValues => 'Нет пищевой ценности';

  @override
  String get mealAiFlagNoAmount => 'Количество не указано';

  @override
  String get mealAiTruncated => 'Похоже, ответ обрезан. Я оставил полные продукты.';

  @override
  String get mealAiAmount => 'Количество';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Цель $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Включи хотя бы один продукт';

  @override
  String get cholesterolLabel => 'Холестерин';

  @override
  String get mealAiFlagMatched => 'Такой же, как сохранённый продукт';

  @override
  String get mealAiNotSame => 'Не то же самое';

  @override
  String get homeOrderRow => 'Порядок разделов';

  @override
  String get homeOrderHint => 'Удерживай и перетаскивай, чтобы изменить порядок на Главной.';

  @override
  String get homeOrderFolders => 'Ярлыки';

  @override
  String get equipNew => 'Новое';

  @override
  String get equipNewTitle => 'Новый инвентарь';

  @override
  String get equipNewHint => 'напр. Атлетический пояс';

  @override
  String get homeOrderWeekdays => 'Отметки недели';

  @override
  String get repsMaxTitle => 'Повторов до';

  @override
  String get repsRangeHint => 'Удерживай повторы, чтобы задать диапазон, например 8-12.';

  @override
  String get repsRangeClear => 'Убрать диапазон';

  @override
  String get noteLinksLabel => 'ССЫЛКИ';

  @override
  String get noteLinkAdd => 'Добавить ссылку';

  @override
  String get noteLinkEdit => 'Изменить ссылку';

  @override
  String get noteLinkNameHint => 'Название';

  @override
  String get noteLinkUrlHint => 'Веб-адрес';

  @override
  String get noteLinkInvalid => 'Этот адрес выглядит неправильно';

  @override
  String get changeRest => 'Отдых между упражнениями';

  @override
  String get changeRestHint => 'После последнего подхода, перед следующим упражнением';

  @override
  String get notifSuppTake => 'Принято';

  @override
  String get sideRest => 'Отдых между сторонами';

  @override
  String get sideRestHint => 'Упражнения на каждую сторону: первая ✓ завершает одну сторону';

  @override
  String get gfxCompat => 'Совместимая графика';

  @override
  String get gfxCompatHint =>
      'Для телефонов, где буквы выглядят сломанными. Размытие остаётся, некоторые эффекты упрощаются';

  @override
  String get gfxRestartTitle => 'Перезапустить GymMane?';

  @override
  String get gfxRestartBody =>
      'Приложение закроется и откроется снова, чтобы изменить способ отрисовки экрана. Ничего сохранённого не пропадёт.';

  @override
  String get gfxRestart => 'Перезапустить';

  @override
  String get webSynced => 'Обновлено изменениями с другого устройства';

  @override
  String get webSyncedPhone => 'Изменения с телефона уже здесь';

  @override
  String get webWelcomeBlurb =>
      'Всё остаётся на твоём собственном сервере. Без аккаунта, без облака, без оплаты.';

  @override
  String get webOwnServer => 'Твой сервер, твои правила';

  @override
  String get webOwnServerWhy =>
      'Без аккаунтов и чужого облака. Твои данные живут там, где ты это запускаешь.';

  @override
  String get webServerSaved => 'Сохранено на твоём сервере';

  @override
  String get webServerOffline => 'Нет связи с твоим сервером';

  @override
  String get webServerLocal => 'Сохранено в этом браузере';

  @override
  String get webServerTitle => 'Твой сервер';

  @override
  String webPhoneLast(String date) {
    return 'Последняя копия с телефона: $date';
  }

  @override
  String get webPhoneNone => 'Копий с телефона пока нет';

  @override
  String get webPhoneScan => 'Забрать с телефона';

  @override
  String get webPhoneExport => 'Отправить на телефон';

  @override
  String get webPhoneExportDone => 'Оставлено в общей папке. Телефон заберёт это при синхронизации';

  @override
  String get webPhoneImported => 'Изменения с телефона уже здесь';

  @override
  String get webPhoneNothing => 'С телефона ничего нового';

  @override
  String get webPhoneHow =>
      'Включи на телефоне автокопию в папку, которую синхронизируешь через Syncthing. Сервер и телефон сами забирают изменения друг друга, а объединение никогда ничего не удаляет.';

  @override
  String get webPhoneGuide => 'Как это настроить';

  @override
  String get webSignOut => 'Выйти';

  @override
  String get wearSyncTitle => 'Телефон';

  @override
  String get wearSyncNever => 'Ещё не синхронизировано';

  @override
  String wearSyncLast(String when) {
    return 'Синхронизировано $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренировки ждут отправки на телефон',
      many: '$n тренировок ждут отправки на телефон',
      few: '$n тренировки ждут отправки на телефон',
      one: '$n тренировка ждёт отправки на телефон',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Синхронизировать';

  @override
  String get wearSyncHow => 'На телефоне включи Настройки › Часы Wear OS и открой GymMane на обоих.';

  @override
  String get routinesOrder => 'Изменить порядок программ';

  @override
  String get routinesOrderHint => 'Перетаскивай, чтобы поменять порядок.';

  @override
  String get webPhoneOff => 'Синхронизация с телефоном на этом сервере выключена';

  @override
  String get toolGroupBody => 'Тело';

  @override
  String get toolNameProtein => 'Белок';

  @override
  String get toolTitleProtein => 'Белок в день';

  @override
  String get toolDescProtein => 'Сколько белка в день';

  @override
  String get toolHintProtein => 'Граммов в день, разделённых на приёмы пищи';

  @override
  String get proteinGoalLabel => 'Цель';

  @override
  String get proteinExplain =>
      'Основано на диапазоне, с которым согласно большинство исследований для тех, кто тренируется: больше, когда худеешь, чтобы сохранить мышцы. Превышать его безопасно, просто пользы немного.';

  @override
  String get toolNameWater => 'Вода';

  @override
  String get toolTitleWater => 'Вода в день';

  @override
  String get toolDescWater => 'Сколько пить в день';

  @override
  String get toolHintWater => 'Литров в день, с учётом еды';

  @override
  String get waterTrainingLabel => 'Тренировка в день';

  @override
  String get waterExplain =>
      'Около 35 мл на килограмм веса тела, плюс немного за каждую минуту тренировки. В жару пей больше.';

  @override
  String get autoBackupSync => 'Синхронизировать сейчас';

  @override
  String get autoBackupMerged => 'Изменения с других устройств уже здесь';

  @override
  String get autoBackupShareHint =>
      'Поделись этой папкой через Syncthing, и каждое устройство подтянет то, что сохранили остальные.';

  @override
  String get autoBackupKeepSync => 'Синхронизировать устройства';

  @override
  String get autoBackupKeepSyncHint =>
      'Сохраняет после каждого изменения и проверяет папку каждые несколько минут';

  @override
  String get webPhoneFolder => 'Общая папка';

  @override
  String get webPhoneFolderHow =>
      'Выбирается при установке сервера. Чтобы изменить, задай GYMMANE_SYNC в файле .env сервера и перезапусти его.';

  @override
  String get webPhoneOffHow =>
      'Чтобы включить, убери GYMMANE_SYNC=off из файла .env сервера и перезапусти его.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Синхронизировано $n телефона',
      many: 'Синхронизировано $n телефонов',
      few: 'Синхронизировано $n телефона',
      one: 'Синхронизирован $n телефон',
      zero: 'Ни один телефон ещё не синхронизировался',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Не удалось прочитать папку: $error';
  }

  @override
  String get duplicateExercise => 'Дублировать';

  @override
  String exerciseCopyName(String name) {
    return '$name (копия)';
  }

  @override
  String get foodAiRow => 'Заполнить с помощью ИИ';

  @override
  String get foodAiRowHint => 'По этикетке, скриншоту или ссылке';

  @override
  String get foodAiTitle => 'Продукт с ИИ';

  @override
  String get foodAiHow =>
      'Скопируй запрос и вставь его в любой чат-бот вместе с фото этикетки с пищевой ценностью, скриншотом продукта или ссылкой на него. Затем вставь ответ сюда.';

  @override
  String get foodAiCheck => 'Форма заполнится сама. Сверь значения с этикеткой перед сохранением.';

  @override
  String get foodAiFill => 'Заполнить продукт';

  @override
  String get foodAiFilled => 'Продукт заполнен';

  @override
  String get foodAiFilledHint => 'Проверь значения перед сохранением';

  @override
  String get fastAdd => 'Добавить прошлое голодание';

  @override
  String get fastAddTitle => 'Добавить голодание';

  @override
  String get fastEditTitle => 'Изменить голодание';

  @override
  String get fastStartRow => 'Начало';

  @override
  String get fastEndRow => 'Конец';

  @override
  String get fastEndedAt => 'Когда ты завершил голодание?';

  @override
  String fastLasted(String time) {
    return 'Длилось $time';
  }

  @override
  String get fastErrFuture => 'Конец не может быть позже текущего времени';

  @override
  String get fastErrOrder => 'Конец должен быть позже начала';

  @override
  String get fastErrShort => 'Голодание длится не меньше 10 минут';

  @override
  String get fastErrOverlap => 'Пересекается с другим голоданием';

  @override
  String get fastSaved => 'Голодание сохранено';

  @override
  String get fastAdjust => 'Изменить';

  @override
  String get keepCounting => 'Считать дальше';

  @override
  String get keepCountingHint => 'Сигналит на твоём времени и идёт дальше, пока не остановишь';

  @override
  String get holdOvertime => 'Сверх времени';

  @override
  String get pairSetting => 'Пара гантелей';

  @override
  String get pairSettingHint => 'Записывай вес одной. Объём считает обе.';

  @override
  String get helpCommon => 'Частые вопросы';

  @override
  String get helpQuestions => 'Вопросы';

  @override
  String get helpNoResults => 'Ничего не нашлось. Попробуй другое слово';

  @override
  String get helpLbQ => 'Можно ли использовать фунты только для одного упражнения?';

  @override
  String helpLbA(String option) {
    return 'Да. Во время тренировки открой меню ⋯ упражнения и выбери «$option».';
  }

  @override
  String get helpSupersetQ => 'Как сделать суперсет?';

  @override
  String get helpSupersetA =>
      'В редакторе программы нажми на связь между двумя упражнениями, чтобы соединить их.';

  @override
  String get helpRangeQ => 'Как задать диапазон повторений, например 8-12?';

  @override
  String get helpRangeA => 'В редакторе программы зажми повторения.';

  @override
  String get helpRestQ => 'Может ли у каждого упражнения быть свой отдых?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Да: открой упражнение › $settings › $rest. Отдых по умолчанию в Настройках › $section.';
  }

  @override
  String get helpSidesQ => 'Как записывать левую и правую сторону отдельно?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Открой упражнение › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Гантели: записывать одну или обе?';

  @override
  String helpPairA(String pair) {
    return 'Одну. Включи «$pair» в настройках упражнения, и объём посчитает обе.';
  }

  @override
  String get helpKeepQ => 'Может ли подход на время идти дольше?';

  @override
  String helpKeepA(String keep) {
    return 'Да: включи «$keep» в настройках упражнения. Сигналит на твоём времени и считает дальше, пока не остановишь.';
  }

  @override
  String get helpDayOffQ => 'Как отметить день отдыха, болезни или поездки?';

  @override
  String get helpDayOffA => 'На главной зажми день в своей неделе. Серия и напоминание его не тронут.';

  @override
  String get helpImportQ => 'Можно перенести тренировки из Hevy, Strong или другого приложения?';

  @override
  String helpImportA(String section, String row) {
    return 'Да: Настройки › $section › $row. Ещё читает FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur и Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Как перенести данные на новый телефон?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Экспортируй копию в Настройках › $section и открой её на новом телефоне через «$import».';
  }

  @override
  String get helpSlowQ => 'Приложение тормозит на моём телефоне';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Настройки › $section › $perf › $lite. Это выключает размытие, самую тяжёлую часть.';
  }

  @override
  String get helpStreakQ => 'Почему прервалась моя серия?';

  @override
  String helpStreakA(String section, String row) {
    return 'При плане на неделю запланированный день без тренировки прерывает серию. Отметь этот день как выходной долгим нажатием на Главной или включи Настройки › $section › $row, чтобы учитывалась только недельная цель.';
  }

  @override
  String get helpPlatesQ => 'Сколько блинов вешать на гриф?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Используй «$tool» в Инструментах. Блины и гриф твоего зала задаются в «$places».';
  }

  @override
  String get helpRaceQ => 'Как сравнить себя с прошлой тренировкой?';

  @override
  String helpRaceA(String race) {
    return 'Во время тренировки нажми на плашку сверху: «$race».';
  }

  @override
  String get helpFastQ => 'Я забыл закончить голодание';

  @override
  String helpFastA(String adjust) {
    return 'Закончи его и нажми «$adjust» в уведомлении или нажми на голодание в окне голодания, чтобы поменять время.';
  }

  @override
  String get helpGo => 'Показать';

  @override
  String get helpHomeOrderQ => 'Можно поменять порядок на главной?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Да: Настройки › $section › «$row». Зажми и перетаскивай разделы или выключи те, которыми не пользуешься.';
  }

  @override
  String get helpCustomQ => 'Можно создать своё упражнение?';

  @override
  String helpCustomA(String button) {
    return 'Да: в Упражнениях нажми «$button». Выбираешь название, мышцы и инвентарь, и оно работает как любое другое.';
  }

  @override
  String get helpWarmupQ => 'Может ли приложение само добавить разминочные подходы?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Да: открой упражнение › $settings › «$warm». Чтобы посчитать вручную, используй «$tool» в Инструментах.';
  }

  @override
  String get helpPassQ => 'Можно хранить карту зала в приложении?';

  @override
  String helpPassA(String row, String section) {
    return 'Да: «$row» в Настройках › $section. Показывает штрихкод или QR-код для входа.';
  }

  @override
  String get helpStepsQ => 'Почему я не вижу свои шаги?';

  @override
  String helpStepsA(String row, String section) {
    return 'Шаги берутся из Health Connect, который есть в Android 14 и новее. На старых телефонах его нет. Если он у тебя есть, включи «$row» в Настройках › $section.';
  }

  @override
  String get helpNfcQ => 'Можно начать тренировку касанием телефона?';

  @override
  String helpNfcA(String row, String section) {
    return 'Да, с NFC-меткой: «$row» в Настройках › $section. Приклей её в зале, и касание откроет сегодняшнюю тренировку.';
  }

  @override
  String get helpCleanQ => 'Как сделать экран Питания чище?';

  @override
  String helpCleanA(String button) {
    return 'В Питании нажми кнопку с ползунками сверху («$button») и выключи то, что не отслеживаешь.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Также работают $muscles';
  }

  @override
  String get wearSyncAllow => 'Разрешить Bluetooth';

  @override
  String get wearSyncSearching => 'Ищу телефон…';

  @override
  String get wearSyncNotFound => 'Телефон не найден';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth выключен';

  @override
  String get watchRow => 'Часы Wear OS';

  @override
  String get watchTitle => 'Часы Wear OS';

  @override
  String get watchSubtitle => 'Программы на запястье, тренировки обратно на телефоне';

  @override
  String get watchPoint1 => 'Установи GymMane на часы';

  @override
  String get watchPoint1Body =>
      'Это то же приложение, что и на телефоне. Нажми, чтобы открыть инструкцию по установке.';

  @override
  String get watchPoint2 => 'Открой GymMane на обоих';

  @override
  String get watchPoint2Body =>
      'Они синхронизируются сами через Bluetooth, который уже связывает телефон и часы. Без интернета.';

  @override
  String get watchPoint3 => 'Тренируйся с часами';

  @override
  String get watchPoint3Body =>
      'То, что делаешь на часах, попадает на телефон, когда оба снова будут открыты.';

  @override
  String get watchUse => 'Синхронизация с часами';

  @override
  String get watchUseHint => 'Только если у тебя есть часы. Попросит доступ к Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Включить Bluetooth';

  @override
  String get watchSyncNow => 'Синхронизировать';

  @override
  String get watchSearching => 'Ищу часы…';

  @override
  String get watchSearchingHint => 'Открой GymMane на часах, если ещё не открыто.';

  @override
  String get watchBluetoothOff => 'Bluetooth выключен.';

  @override
  String get watchNotFound => 'Часы не найдены. Открой на них GymMane и попробуй снова.';

  @override
  String get watchNever => 'Ещё не синхронизировано.';

  @override
  String watchLast(String when) {
    return 'Синхронизировано $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Синхронизировано с $name $when.';
  }

  @override
  String get watchTip => 'Бета: ещё проверено не на всех часах. Если не работает, напиши на GitHub.';

  @override
  String get mineralsTracker => 'Железо и калий';

  @override
  String get ironLabel => 'Железо';

  @override
  String get potassiumLabel => 'Калий';

  @override
  String mineralsCoverage(int known, int total) {
    return 'У $known из $total продуктов за сегодня указаны железо и калий';
  }

  @override
  String get mineralsHint =>
      'Лишь у части продуктов в списке указаны железо и калий, поэтому в сумме учитываются только они. Добавь их в свои продукты или с помощью ИИ.';

  @override
  String get qsRow => 'Плитки в быстрых настройках';

  @override
  String get qsRowHint => 'Тренировка на сегодня или абонемент, из верхней панели';

  @override
  String get qsTitle => 'Плитки в быстрых настройках';

  @override
  String get qsSubtitle => 'Опустите быстрые настройки и попадайте туда одним нажатием, не ища приложение';

  @override
  String get qsToday => 'Тренировка на сегодня';

  @override
  String get qsTodayHint => 'Как NFC-метка: открывает то, что запланировано на сегодня';

  @override
  String get qsPass => 'Абонемент в зал';

  @override
  String qsPassHint(String name) {
    return 'Открывает $name, чтобы приложить его на входе';
  }

  @override
  String get qsPassNone => 'Сначала добавьте абонемент в зал';

  @override
  String get qsRest => 'День отдыха';

  @override
  String get qsAdd => 'Добавить';

  @override
  String get qsAdded => 'Добавлено';

  @override
  String get qsManual =>
      'Опустите панель быстрых настроек, нажмите на карандаш и перетащите плитку GymMane к своим.';

  @override
  String get qsPassUse => 'Открывать из быстрых настроек';

  @override
  String get qsPassUseHint => 'Плитка в быстрых настройках открывает этот абонемент';

  @override
  String get measureAbdomen => 'Живот';

  @override
  String get bfNeckBelow => 'Шея (под кадыком)';

  @override
  String get bfAbdomen => 'Живот (на уровне пупка)';

  @override
  String get bfWaistNarrow => 'Талия (самое узкое место)';

  @override
  String get bfHipWide => 'Бёдра (самое широкое место)';

  @override
  String get measureBp => 'Давление';

  @override
  String get measureLeft => 'Левая';

  @override
  String get measureRight => 'Правая';

  @override
  String get measureLeftShort => 'Л';

  @override
  String get measureRightShort => 'П';

  @override
  String get measureOneValue => 'Одно значение';

  @override
  String get measureNoteHint => 'Заметка (необязательно)';

  @override
  String get bpHigh => 'Систолическое';

  @override
  String get bpLow => 'Диастолическое';

  @override
  String get bpPulse => 'Пульс';

  @override
  String get bpPulseAdd => '+ Пульс';

  @override
  String get autoHold => 'Связывать подходы на время';

  @override
  String get autoHoldHint => 'После отдыха следующий подход на время начнётся сам';

  @override
  String get recoveryTitle => 'Восстановление';

  @override
  String get recoverySettingHint => 'Сауна, холод и дыхание отдельно от силовых';

  @override
  String get recoveryKindSauna => 'Сауна';

  @override
  String get recoveryKindCold => 'Холодная ванна';

  @override
  String get recoveryKindContrast => 'Контраст';

  @override
  String get recoveryKindBreath => 'Дыхание';

  @override
  String get recoveryDescSauna => 'Время, жар и заходы';

  @override
  String get recoveryDescCold => 'Ледяная ванна или холодный душ';

  @override
  String get recoveryDescContrast => 'Жар и холод, заход за заходом';

  @override
  String get recoveryDescBreath => 'С подсказками, чтобы всё замедлить';

  @override
  String get recoveryThisWeek => 'На этой неделе';

  @override
  String get recoveryHeat => 'Жар';

  @override
  String get recoveryCold => 'Холод';

  @override
  String get recoveryLog => 'Записать';

  @override
  String get recoveryRecent => 'Последние';

  @override
  String get recoveryEmpty =>
      'Пока ничего. Запиши сауну, холодную ванну или пару минут дыхания: это хранится отдельно от тренировок.';

  @override
  String get recoveryMinutes => 'Минуты';

  @override
  String get recoveryTemp => 'Температура';

  @override
  String get recoveryRounds => 'Заходы';

  @override
  String get recoveryAdd => 'Добавить';

  @override
  String get recoveryNoteHint => 'Как ощущения? (необязательно)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'Засечь время';

  @override
  String get recoveryTimerStop => 'Стоп';

  @override
  String get recoveryDeleteTitle => 'Удалить эту запись?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n заходов',
      few: '$n захода',
      one: '$n заход',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min мин на этой неделе';
  }

  @override
  String get breathIn => 'Вдох';

  @override
  String get breathHold => 'Задержка';

  @override
  String get breathOut => 'Выдох';

  @override
  String get breathRest => 'Пауза';

  @override
  String get breathBox => 'Квадрат';

  @override
  String get breathRelax => 'Расслабление';

  @override
  String get breathEven => 'Ровное';

  @override
  String get breathStart => 'Начать';

  @override
  String get breathAgain => 'Ещё раз';

  @override
  String get breathDone => 'Готово';

  @override
  String get mealAiNoData => 'ИИ ответил текстом, без данных';

  @override
  String get mealAiNoDataHint =>
      'Вставь весь запрос ещё раз. Некоторые ассистенты отказывают, если не видят фото или блюдо непонятно: опиши его одним предложением.';

  @override
  String get mealAiCutOff => 'Ответ оборвался';

  @override
  String get mealAiCutOffHint => 'Попроси прислать остаток или ответить с меньшим числом продуктов.';

  @override
  String get recoveryGoal => 'Цель';

  @override
  String get recoveryRest => 'Отдых';

  @override
  String get recoveryStart => 'Запустить таймер';

  @override
  String get recoveryJustLog => 'Записать без таймера';

  @override
  String get recoveryWhen => 'Когда';

  @override
  String get recoveryWhenHelp => 'Когда был сеанс?';

  @override
  String get recoveryErrFuture => 'Это время ещё не наступило';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Заход $n из $total';
  }

  @override
  String get recoveryPause => 'Пауза';

  @override
  String get recoveryResume => 'Продолжить';

  @override
  String get recoveryNext => 'Дальше';

  @override
  String get recoveryFinish => 'Завершить';

  @override
  String get recoveryOvertime => 'Сверх';

  @override
  String get recoveryFeel => 'Как ощущения?';

  @override
  String get recoveryFeelLow => 'Хуже';

  @override
  String get recoveryFeelHigh => 'Лучше';

  @override
  String get recoveryGoalHeat => 'Цель по жару (минут в неделю)';

  @override
  String get recoveryGoalCold => 'Цель по холоду (минут в неделю)';

  @override
  String recoveryOfGoal(int min) {
    return 'из $min мин на этой неделе';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Самый долгий холод: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Самая долгая задержка: $time';
  }

  @override
  String get recoveryReadyAll => 'Ready for anything';

  @override
  String get recoveryReadyMost => 'Ready for almost anything';

  @override
  String get recoveryReadyEasy => 'Take it easy today';

  @override
  String recoveryGoalDone(int done, int goal) {
    return '$done of $goal min';
  }

  @override
  String get recoveryCalm => 'Slow down';

  @override
  String get recoveryMobility => 'Мобильность и растяжка';

  @override
  String get recoveryMobilityHint => 'Открыть растяжку в библиотеке';

  @override
  String get recoveryTipTitle => 'Перед началом';

  @override
  String get recoveryTipBody =>
      'Пей воду, выходи, если кружится голова, и никогда не делай сильный холод в одиночку. Если есть проблемы с сердцем или давлением, сначала спроси врача.';

  @override
  String get recoveryTipOk => 'Понятно';

  @override
  String get breathRetention => 'Задержка';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths глубоких вдохов, потом выдохни и держи, пока комфортно. $rounds заходов.';
  }

  @override
  String get breathRetentionSafe => 'Сидя или лёжа, никогда в воде или за рулём.';

  @override
  String get breathFast => 'Дыши глубоко';

  @override
  String get breathHoldOut => 'Выдохни и держи';

  @override
  String get breathRelease => 'Дыши';

  @override
  String get breathRecover => 'Вдохни и держи';

  @override
  String get bodyLoadSetting => 'Учитывать свой вес';

  @override
  String get bodyLoadSettingHint =>
      'Объём считает твой вес в этот день плюс дополнительный вес (минус помощь в упражнениях с поддержкой). Рекорды по-прежнему считают дополнительный вес.';

  @override
  String get lengthUnitsLabel => 'Замеры тела';

  @override
  String get workoutFullView => 'Полный вид';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Блок $n из $total';
  }

  @override
  String get routineAddAgain => 'Добавить ещё раз';

  @override
  String get routineAddAgainHint => 'Сделать ещё раз позже в этой тренировке, со своими подходами';

  @override
  String get routineAddedAgain => 'Добавлено ещё раз в конец';

  @override
  String get routineAddedAgainHint => 'Перетащи туда, где ты его делаешь';

  @override
  String get restGlowSetting => 'Свет в конце отдыха';

  @override
  String get restGlowHint =>
      'Края экрана светятся, когда отдых закончился, чтобы ты заметил это, даже если не слышишь сигнал';

  @override
  String bodyweightRatio(String x) {
    return 'Твой расчётный 1ПМ — $x× твоего веса';
  }

  @override
  String get healthAddReading => 'Добавить замер';

  @override
  String get healthFromYours => 'Из Health Connect и твоих замеров · последние 30 дней';

  @override
  String get reportKindSummary => 'Сводка';

  @override
  String get reportKindSummaryHint => 'Период с первого взгляда: итоги, рекорды и средние';

  @override
  String get reportKindTraining => 'Тренировки';

  @override
  String get reportKindTrainingHint => 'Для тренера: каждая тренировка с подходами, RPE и заметками';

  @override
  String get reportKindNutrition => 'Питание';

  @override
  String get reportKindNutritionHint => 'Для диетолога: цели, итоги по дням и каждый приём пищи';

  @override
  String get reportKindFull => 'Всё';

  @override
  String get reportKindFullHint => 'Тренировки, питание, тело и здоровье по дням';

  @override
  String get reportKindFullNoFoodHint => 'Тренировки, тело и здоровье по дням';

  @override
  String get reportKickerTraining => 'ПОДРОБНЫЙ ОТЧЁТ О ТРЕНИРОВКАХ';

  @override
  String get reportKickerNutrition => 'ОТЧЁТ О ПИТАНИИ';

  @override
  String get reportKickerFull => 'ПОЛНЫЙ ОТЧЁТ';

  @override
  String get reportWorkoutLog => 'Журнал тренировок';

  @override
  String get reportFoodLog => 'Журнал питания';

  @override
  String get reportDayByDay => 'По дням';

  @override
  String get reportGoalsLabel => 'Цель на день';

  @override
  String get reportGoalsRest => 'Цель в дни отдыха';

  @override
  String get reportKcalOnTarget => 'Дни в пределах 10 % от цели по калориям';

  @override
  String get reportProteinMet => 'Дни с выполненной целью по белку';

  @override
  String get reportDailyTotals => 'Итоги по дням';

  @override
  String get reportDateCol => 'ДАТА';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n замеров',
      few: '$n замера',
      one: '$n замер',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Здоровье · среднее за день';

  @override
  String get reportBodyHealth => 'Тело и здоровье';

  @override
  String get reportCopyMarkdown => 'Копировать как Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Подробные отчёты охватывают до $n дней, заканчивая последним выбранным днём.';
  }

  @override
  String get nutritionCopyDay => 'Копировать день';

  @override
  String get nutritionCopyFood => 'Только еда';

  @override
  String get nutritionCopyFoodHint => 'Приёмы пищи, продукты, калории и макро';

  @override
  String get nutritionCopyAll => 'Весь день';

  @override
  String get nutritionCopyAllHint => 'А также тренировка, вес и данные о здоровье';

  @override
  String get routineGroupHint =>
      'Группа — это папка для сортировки программ. Упражнения остаются в программе.';

  @override
  String get ramadanSuhoor => 'Сухур';

  @override
  String get ramadanIftar => 'Ифтар';

  @override
  String get ramadanMode => 'Режим Рамадана';

  @override
  String get ramadanModeHint =>
      'Пост от сухура до ифтара каждый день, учёт постов и дней, которые нужно восполнить. Завтрак и ужин становятся Сухуром и Ифтаром.';

  @override
  String get ramadanTimesHint => 'Укажи время для своего города и корректируй его раз в несколько дней.';

  @override
  String ramadanDay(int n) {
    return 'Рамадан · день $n';
  }

  @override
  String get ramadanUntilIftar => 'До ифтара';

  @override
  String get ramadanEatWindow => 'Можно есть';

  @override
  String ramadanIftarAt(String time) {
    return 'Ифтар в $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Сухур до $time';
  }

  @override
  String get ramadanSkippedToday => 'Сегодня не пощусь';

  @override
  String get ramadanSkippedHint => 'Этот день нужно будет восполнить';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n поста',
      many: '$n постов',
      few: '$n поста',
      one: '$n пост',
    );
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return 'К восполнению: $n';
  }

  @override
  String get ramadanSkip => 'Сегодня не пощусь';

  @override
  String get ramadanSkipUndo => 'Сегодня пощусь';

  @override
  String get ramadanRestart => 'Начать новый Рамадан';

  @override
  String get ramadanRestartBody => 'Счётчик постов и дней к восполнению обнулится.';

  @override
  String get trendFullView => 'Полный вид';

  @override
  String get trendTop => 'Самый тяжёлый подход';

  @override
  String get trendTopAssisted => 'Меньше всего помощи';

  @override
  String get trendReps => 'Больше всего повторений';

  @override
  String get trendVolume => 'Объём';

  @override
  String get trendTotalReps => 'Всего повторений';

  @override
  String get trendSlope => 'Тренд';

  @override
  String get trendFlat => 'Стабильно';

  @override
  String trendUpMonth(String v) {
    return 'Рост примерно на $v в месяц';
  }

  @override
  String trendDownMonth(String v) {
    return 'Спад примерно на $v в месяц';
  }

  @override
  String trendUpWeek(String v) {
    return 'Рост примерно на $v в неделю';
  }

  @override
  String trendDownWeek(String v) {
    return 'Спад примерно на $v в неделю';
  }

  @override
  String get trendFlatLine => 'Стабильно за этот период';

  @override
  String trendPerMonth(String v) {
    return '$v/мес';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/нед';
  }

  @override
  String get trendLineHint => 'Пунктир — это твой тренд. Проведи по графику, чтобы увидеть каждый день.';

  @override
  String get trendNeedMore => 'Запиши это ещё пару раз за период, чтобы увидеть тренд.';

  @override
  String get muscleGoalsHint =>
      'Сколько тяжёлых подходов ты хочешь на каждую мышцу. Выбери уровень для всех, затем настрой отдельные мышцы.';

  @override
  String get muscleGoalsAll => 'Все мышцы';

  @override
  String get muscleLevelKeep => 'Поддержание';

  @override
  String get muscleLevelLight => 'Лёгкий';

  @override
  String get muscleLevelStandard => 'Стандарт';

  @override
  String get muscleLevelHigh => 'Высокий';

  @override
  String get muscleLevelMax => 'Очень высокий';

  @override
  String get muscleGoalsWeek => 'В неделю';

  @override
  String get muscleGoalsMonth => 'В месяц';

  @override
  String get muscleGoalOff => 'Не тренирую';

  @override
  String get muscleGoalReset => 'Как у всех';

  @override
  String get muscleGoalsEdit => 'Цели';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done из $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n из $total мышц в цели';
  }

  @override
  String get addMusclesWidget => 'Добавить виджет подходов по мышцам';

  @override
  String get widgetHintMuscles => 'Твои подходы за неделю по каждой мышце, списком';

  @override
  String get bodyShareSetting => 'Доля веса тела';

  @override
  String get bodyShareHint =>
      'Какую часть веса ты двигаешь. Отжимания около 65 %, подтягивания и приседания 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Своё значение · нажми, чтобы вернуть $percent %';
  }

  @override
  String get recoveryAdjust => 'Настроить';

  @override
  String get recoverySpeedTitle => 'Твоё восстановление';

  @override
  String get recoverySpeedHint => 'Если карта говорит, что мышца готова, а она ещё болит, выбери Медленно.';

  @override
  String get recoverySpeedLabel => 'Как быстро ты восстанавливаешься';

  @override
  String get recoverySpeedFast => 'Быстро';

  @override
  String get recoverySpeedNormal => 'Нормально';

  @override
  String get recoverySpeedSlow => 'Медленно';

  @override
  String get recoveryHowItWorks =>
      'Учитывается каждый подход с повторениями, насколько он был тяжёлым для тебя (по сравнению с твоим лучшим результатом в упражнении) и записанное усилие: подход до отказа утомляет больше, чем с 3 повторениями в запасе, а долгая тренировка проходит дольше.';

  @override
  String get trendChange => 'Изменение за период';

  @override
  String get trendCount => 'Записи';

  @override
  String get trendLow => 'Минимум';

  @override
  String get dayTapHint => 'Нажми на упражнение или время, чтобы исправить.';

  @override
  String get forgotEndTitle => 'Забыл завершить?';

  @override
  String forgotEndBody(String time) {
    return 'Твой последний подход был в $time. Если ты закончил тогда, заверши тренировку в это время, чтобы длительность была верной.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Завершить в $time';
  }

  @override
  String get suppProgressTitle => 'Серия добавок';

  @override
  String get suppProgressAll => 'Все добавки';

  @override
  String get suppStreakNow => 'Серия';

  @override
  String get suppStreakBest => 'Лучшая серия';

  @override
  String get suppThisMonth => 'Этот месяц';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'Приняты все';

  @override
  String get suppLegendSome => 'Частично';

  @override
  String get suppLegendNone => 'Пропущено';

  @override
  String get suppEachOne => 'Каждая добавка · последние 30 дней';

  @override
  String get suppSince => 'Принимаешь с';

  @override
  String get suppTotalTakes => 'Всего приёмов';

  @override
  String get suppLast30 => 'Последние 30 дней';

  @override
  String get suppNotDueYet => 'Пока нет запланированных приёмов';

  @override
  String get scanRow => 'Сканировать штрихкод';

  @override
  String get scanRowHint => 'С помощью GymMane Scanner';

  @override
  String get scannerTitle => 'GymMane Scanner';

  @override
  String get scannerKicker => 'Приложение сообщества · не входит в GymMane';

  @override
  String get scannerBody => 'Отсканируй штрихкод, и приложение пришлёт продукт для проверки.';

  @override
  String get scannerBody2 => 'Оно ищет продукты в сети, поэтому вынесено в отдельное приложение.';

  @override
  String get scannerGet => 'Скачать GymMane Scanner';

  @override
  String get routeDistanceCaps => 'ДИСТАНЦИЯ';

  @override
  String get routeSplits => 'Отрезки';

  @override
  String get routePaceCaps => 'ТЕМП';

  @override
  String get routeLabel => 'Маршрут';

  @override
  String get routeMoving => 'Время в движении';

  @override
  String get routeClimb => 'Набор высоты';

  @override
  String get routeHeart => 'Средний пульс';

  @override
  String get routeSpeed => 'Средняя скорость';

  @override
  String get routeEnergy => 'Калории';

  @override
  String get routeBpm => 'уд/мин';

  @override
  String get routeLook => 'Стиль маршрута';

  @override
  String get routeLookNormal => 'Обычный';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'Цвет линии';

  @override
  String get importRoute => 'Импортировать маршрут';

  @override
  String get importRouteHint => 'GPX или FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'В этом файле нет маршрута';

  @override
  String get routeAlreadyHere => 'Эти маршруты уже добавлены';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Добавлено $n маршрута',
      many: 'Добавлено $n маршрутов',
      few: 'Добавлено $n маршрута',
      one: 'Добавлен $n маршрут',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'Добавить маршрут';

  @override
  String get routeAddHint => 'GPX или FIT с часов, из Strava или Komoot';

  @override
  String get useRuler => 'Использовать линейку';

  @override
  String get aiSetting => 'Функции с ИИ';

  @override
  String get importPasteHintNoAi => 'Вставь программу сюда: из GymMane, JSON или CSV.';

  @override
  String get momentAddNote => 'Добавить заметку';

  @override
  String get momentNoteTitle => 'Заметка к фото';

  @override
  String get momentNoteHint => 'Памп, освещение, время дня…';

  @override
  String get saveChangesPickBody =>
      'Выбери изменения, которые нужно сохранить. Они появятся при следующем запуске программы.';

  @override
  String get stretchStartNow => 'Начать сейчас';

  @override
  String get stretchStartHint => 'Тренировка только с этой растяжкой, чтобы записать её';

  @override
  String get stretchAddToSession => 'Добавить в тренировку';

  @override
  String get stretchAddHint => 'Добавится в открытую сейчас тренировку';

  @override
  String get hevyPasteRow => 'Вставить тренировку из Hevy';

  @override
  String get hevyPasteHint =>
      'В Hevy поделись тренировкой как текстом, скопируй его и вставь сюда. Упражнения сопоставятся с библиотекой по названию.';

  @override
  String get hevyPasteNothing => 'В этом тексте пока нет подходов.';

  @override
  String get hevyImport => 'Добавить в историю';

  @override
  String get routesBeta => 'Маршруты';

  @override
  String get routesBetaHint => 'Пробежки, заезды и походы из файлов GPX или FIT';

  @override
  String get routesEmpty =>
      'Импортируй пробежку, заезд или поход из Strava, Garmin, Komoot или с часов (GPX или FIT). Маршрут появится здесь с картой, отрезками и рекордами.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n маршрута',
      many: '$n маршрутов',
      few: '$n маршрута',
      one: '$n маршрут',
    );
    return '$_temp0 за этот месяц · $distance';
  }

  @override
  String get routeBestsCaps => 'РЕКОРДЫ';

  @override
  String get routeRecord => 'Рекорд';

  @override
  String get routeLongest => 'Самый длинный';

  @override
  String routeYourBest(String time) {
    return 'Твой лучший: $time';
  }

  @override
  String get widgetGlassIos => 'Glass widgets';

  @override
  String get widgetGlassIosHint => 'How to see them with the iPhone glass';

  @override
  String get widgetGlassIosBody => 'Your wallpaper shows through them';

  @override
  String get widgetGlassIosStep1 => 'Touch and hold the Home Screen, tap Edit and then Customize';

  @override
  String get widgetGlassIosStep2 => 'Choose Clear';

  @override
  String get widgetGlassIosNote =>
      'The iPhone turns it on, not the app, and app icons change too. It needs iOS 26.';

  @override
  String get widgetGlassSetting => 'Полупрозрачный фон';

  @override
  String get widgetGlassHint =>
      'Показывает обои за виджетами. На Samsung с One UI 7 и новее фон размывается.';

  @override
  String get widgetOpacity => 'Непрозрачность';

  @override
  String get saveToMyFoods => 'Сохранить в Мои продукты';

  @override
  String get savedToMyFoods => 'Сохранено в Мои продукты';

  @override
  String get feelTitle => 'Как прошла тренировка?';

  @override
  String get feelStars => 'Оценка';

  @override
  String get feelStrain => 'Усилие';

  @override
  String get strainLevel1 => 'Легко';

  @override
  String get strainLevel2 => 'Комфортно';

  @override
  String get strainLevel3 => 'Тяжело';

  @override
  String get strainLevel4 => 'Очень тяжело';

  @override
  String get strainLevel5 => 'На пределе';

  @override
  String get stickerAdd => 'Добавить ещё';

  @override
  String get inYourRoutines => 'В твоих программах';

  @override
  String get progEffortCap => 'Предел усилия';

  @override
  String nextTough(String cap) {
    return 'тот же вес: в прошлый раз было выше $cap';
  }

  @override
  String get colorPickTitle => 'Твой цвет';

  @override
  String get colorPickUse => 'Использовать этот цвет';

  @override
  String get tplCalisPush =>
      '5 уровней жимовой прогрессии со своим весом: от негативов до отжиманий на одной руке';

  @override
  String get tplCalisPull => 'Разминка и 5 уровней: от тяг и висов до строгих подтягиваний';

  @override
  String get tplCalisSquat => 'Разминка и 5 уровней: от глубоких приседаний до пистолетика без опоры';

  @override
  String get holdToFinish => 'Удерживай для завершения';

  @override
  String get arrangeAction => 'Упорядочить';

  @override
  String get arrangeTitle => 'Упорядочить программу';

  @override
  String get arrangeSpread => 'Чередовать мышцы';

  @override
  String get arrangeSpreadHint => 'Меняет порядок, чтобы одна и та же мышца не шла дважды подряд';

  @override
  String get arrangePair => 'Создать суперсеты';

  @override
  String get arrangePairHint => 'Связывает соседние упражнения без общих мышц';

  @override
  String get arrangeSpreadDone => 'Порядок изменён';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Создано $n суперсета',
      many: 'Создано $n суперсетов',
      few: 'Создано $n суперсета',
      one: 'Создан $n суперсет',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'Уже в хорошем порядке';

  @override
  String get wearHeartLive => 'Пульс во время тренировок';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n замера',
      many: '$n замеров',
      few: '$n замера',
      one: '$n замер',
      zero: 'Замеров пока нет',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'Нормальное';

  @override
  String get bpElevated => 'Повышенное';

  @override
  String get bpStage1 => 'Высокое · стадия 1';

  @override
  String get bpStage2 => 'Высокое · стадия 2';

  @override
  String get bpCrisis => 'Очень высокое';

  @override
  String get bpInNormal => 'Замеры в норме';

  @override
  String bpShare(int a, int b) {
    return '$a из $b';
  }

  @override
  String get bpAvgPulse => 'Средний пульс';

  @override
  String get bpGuide => 'Категории по рекомендациям AHA: норма — ниже 120/80.';

  @override
  String get bpEmpty => 'Записывай давление, и оно появится здесь: последний замер, динамика и все записи.';

  @override
  String get bpDeleteTitle => 'Удалить этот замер?';

  @override
  String get historyAsRoutine => 'Сохранить как программу';

  @override
  String get historyAllWarmup => 'Отметить все как разминку';

  @override
  String get historyUnmarkWarmup => 'Убрать разминку';

  @override
  String get openExerciseSettings => 'Настройки упражнения';

  @override
  String get suppOrderTitle => 'Порядок добавок';

  @override
  String get suppOrderHint => 'Перетащи в том порядке, в котором принимаешь.';

  @override
  String get suppOrderByTime => 'Сортировать по времени';

  @override
  String suppHistoryTitle(String date) {
    return 'Принимаешь каждый день с $date?';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отмечает $count дня по расписанию, чтобы статистика учитывала твою историю.',
      many: 'Отмечает $count дней по расписанию, чтобы статистика учитывала твою историю.',
      few: 'Отмечает $count дня по расписанию, чтобы статистика учитывала твою историю.',
      one: 'Отмечает $count день по расписанию, чтобы статистика учитывала твою историю.',
    );
    return '$_temp0 Позже можно снять отметку с любого дня.';
  }

  @override
  String get suppHistoryYes => 'Отметить';

  @override
  String get suppHistoryNo => 'Начать с нуля';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отмечено $count дня',
      many: 'Отмечено $count дней',
      few: 'Отмечено $count дня',
      one: 'Отмечен $count день',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'Сохранять приёмы пищи';

  @override
  String get hcFoodWriteHint =>
      'Каждый записанный продукт передаётся в Health Connect с калориями и нутриентами, чтобы другие приложения тоже его учитывали. Также отправляются данные за последние 30 дней.';

  @override
  String get monthlyAvgTitle => 'Среднее за месяц';

  @override
  String get yearlyAvgTitle => 'Среднее за год';

  @override
  String get weightDeleteTitle => 'Удалить это взвешивание?';

  @override
  String get filterPinHint => 'Удерживай фильтр, чтобы закрепить на панели';

  @override
  String get filterUnpinned => 'Откреплено от панели';

  @override
  String get voicePointStart =>
      'В начале он называет первый подход. Если отдыха нет, сразу называет следующий.';

  @override
  String get dayStartSetting => 'Начало дня';

  @override
  String get dayStartMidnight => 'Полночь';

  @override
  String get dayStartHint =>
      'Всё, что ты записываешь до этого времени (тренировки, еда, вода), относится ко вчерашнему дню. Удобно, если поздно ложишься.';

  @override
  String get voiceLangLabel => 'Язык голоса';

  @override
  String get voiceLangSame => 'Как в приложении';

  @override
  String get voiceLangHint => 'Может отличаться от языка приложения';

  @override
  String platesFrom(String gym) {
    return 'Блины в «$gym»';
  }

  @override
  String get platesStandard => 'Стандартные блины';

  @override
  String get platesSetYours => 'Задать свои';

  @override
  String get progScheme => 'Схема подходов';

  @override
  String get progSchemeStraight => 'Прямые';

  @override
  String get progSchemeTop => 'Топ-сет';

  @override
  String get progSchemePyramid => 'Пирамида';

  @override
  String get progSchemeTopHint =>
      'Один тяжёлый подход, затем более лёгкие. Тяжёлый определяет, когда повышать вес.';

  @override
  String get progSchemePyramidHint =>
      'Каждый подход легче и на 2 повтора больше. Первый определяет, когда повышать вес.';

  @override
  String get progSchemeDrop => 'Лёгкие подходы';

  @override
  String get progSchemeNext => 'В следующий раз';

  @override
  String get shareInstagramStory => 'Поделиться в историю Instagram';

  @override
  String get progWave => '5/3/1';

  @override
  String get progWaveHint =>
      '4 недели от тренировочного максимума: 5, 3, 5/3/1 и лёгкая. Выполни последний подход — максимум вырастет.';

  @override
  String get progWaveTm => 'Тренировочный максимум';

  @override
  String get progWaveStep => 'Прибавка за цикл';

  @override
  String get progWaveExtra => 'Лёгкие дополнительные подходы';

  @override
  String get progWaveFail => 'Не вышло? Снизить на';

  @override
  String progWaveWeek(int n) {
    return 'Неделя $n из 4';
  }

  @override
  String get progWaveNoTm =>
      'Задай тренировочный максимум, чтобы начать: около 90 % от лучшего результата на 1 повтор.';

  @override
  String nextWave(int n) {
    return 'неделя $n из 4 · последний подход, сколько сможешь';
  }

  @override
  String get nextWaveLight => 'лёгкая неделя: здесь цикл завершается';

  @override
  String repOfN(int n, int total) {
    return 'Повтор $n из $total';
  }

  @override
  String get repHold => 'Удерживать каждый повтор';

  @override
  String get repHoldHint => 'Для реабилитации и контроля';

  @override
  String get repHoldOn => 'Считает каждое удержание за тебя';

  @override
  String startRepHold(int reps, int s) {
    return 'Начать · $reps × $s с';
  }

  @override
  String get rampUsed => 'Твои автоматические разминки используют эти шаги';

  @override
  String get rampAdd => 'Добавить шаг';

  @override
  String rampStep(int n) {
    return 'Шаг разминки $n';
  }

  @override
  String get rampPct => 'От твоего рабочего веса';

  @override
  String get rampReps => 'Повторы';

  @override
  String get rampRemove => 'Убрать шаг';

  @override
  String get rampReset => 'Вернуть обычную разминку';

  @override
  String get detailTargetPectoralisMajor => 'Большая грудная мышца';

  @override
  String get detailTargetPectoralisMajorClavicular => 'Большая грудная мышца (ключичная часть)';

  @override
  String get detailTargetPectoralisMajorSternocostal => 'Большая грудная мышца (грудино-рёберная часть)';

  @override
  String get detailTargetPectoralisMajorAbdominal => 'Большая грудная мышца (брюшная часть)';

  @override
  String get detailTargetPectoralisMinor => 'Малая грудная мышца';

  @override
  String get detailTargetDeltoidAnterior => 'Передняя часть дельтовидной мышцы';

  @override
  String get detailTargetDeltoidLateral => 'Латеральная часть дельтовидной мышцы';

  @override
  String get detailTargetDeltoidPosterior => 'Задняя часть дельтовидной мышцы';

  @override
  String get detailTargetTrapeziusUpper => 'Верхняя часть трапециевидной мышцы';

  @override
  String get detailTargetTrapeziusMiddle => 'Средняя часть трапециевидной мышцы';

  @override
  String get detailTargetTrapeziusLower => 'Нижняя часть трапециевидной мышцы';

  @override
  String get detailTargetSerratusAnterior => 'Передняя зубчатая мышца';

  @override
  String get detailTargetRhomboids => 'Ромбовидные мышцы';

  @override
  String get detailTargetRhomboidMajor => 'Большая ромбовидная мышца';

  @override
  String get detailTargetRhomboidMinor => 'Малая ромбовидная мышца';

  @override
  String get detailTargetLevatorScapulae => 'Мышца, поднимающая лопатку';

  @override
  String get detailTargetLatissimusDorsi => 'Широчайшая мышца спины';

  @override
  String get detailTargetTeresMajor => 'Большая круглая мышца';

  @override
  String get detailTargetSupraspinatus => 'Надостная мышца';

  @override
  String get detailTargetInfraspinatus => 'Подостная мышца';

  @override
  String get detailTargetTeresMinor => 'Малая круглая мышца';

  @override
  String get detailTargetSubscapularis => 'Подлопаточная мышца';

  @override
  String get detailTargetBicepsBrachii => 'Двуглавая мышца плеча';

  @override
  String get detailTargetBicepsBrachiiLong => 'Двуглавая мышца плеча (длинная головка)';

  @override
  String get detailTargetBicepsBrachiiShort => 'Двуглавая мышца плеча (короткая головка)';

  @override
  String get detailTargetBrachialis => 'Плечевая мышца';

  @override
  String get detailTargetBrachioradialis => 'Плечелучевая мышца';

  @override
  String get detailTargetTricepsBrachii => 'Трёхглавая мышца плеча';

  @override
  String get detailTargetTricepsBrachiiLong => 'Трёхглавая мышца плеча (длинная головка)';

  @override
  String get detailTargetTricepsBrachiiLateral => 'Трёхглавая мышца плеча (латеральная головка)';

  @override
  String get detailTargetTricepsBrachiiMedial => 'Трёхглавая мышца плеча (медиальная головка)';

  @override
  String get detailTargetAnconeus => 'Локтевая мышца';

  @override
  String get detailTargetForearmPronators => 'Пронаторы предплечья';

  @override
  String get detailTargetPronatorTeres => 'Круглый пронатор';

  @override
  String get detailTargetPronatorQuadratus => 'Квадратный пронатор';

  @override
  String get detailTargetForearmSupinators => 'Супинаторы предплечья';

  @override
  String get detailTargetSupinator => 'Супинатор';

  @override
  String get detailTargetWristFlexors => 'Сгибатели запястья';

  @override
  String get detailTargetFlexorCarpiRadialis => 'Лучевой сгибатель запястья';

  @override
  String get detailTargetFlexorCarpiUlnaris => 'Локтевой сгибатель запястья';

  @override
  String get detailTargetPalmarisLongus => 'Длинная ладонная мышца';

  @override
  String get detailTargetWristExtensors => 'Разгибатели запястья';

  @override
  String get detailTargetExtensorCarpiRadialisLongus => 'Длинный лучевой разгибатель запястья';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis => 'Короткий лучевой разгибатель запястья';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'Локтевой разгибатель запястья';

  @override
  String get detailTargetExtrinsicFingerFlexors => 'Внешние сгибатели пальцев';

  @override
  String get detailTargetFlexorDigitorumSuperficialis => 'Поверхностный сгибатель пальцев';

  @override
  String get detailTargetFlexorDigitorumProfundus => 'Глубокий сгибатель пальцев';

  @override
  String get detailTargetFlexorPollicisLongus => 'Длинный сгибатель большого пальца кисти';

  @override
  String get detailTargetExtrinsicFingerExtensors => 'Внешние разгибатели пальцев';

  @override
  String get detailTargetExtensorDigitorum => 'Разгибатель пальцев';

  @override
  String get detailTargetExtensorIndicis => 'Разгибатель указательного пальца';

  @override
  String get detailTargetExtensorDigitiMinimi => 'Разгибатель мизинца';

  @override
  String get detailTargetExtensorPollicisLongus => 'Длинный разгибатель большого пальца кисти';

  @override
  String get detailTargetExtensorPollicisBrevis => 'Короткий разгибатель большого пальца кисти';

  @override
  String get detailTargetThenarMuscles => 'Мышцы возвышения большого пальца (тенар)';

  @override
  String get detailTargetHypothenarMuscles => 'Мышцы возвышения мизинца (гипотенар)';

  @override
  String get detailTargetHandInterossei => 'Межкостные мышцы кисти';

  @override
  String get detailTargetHandLumbricals => 'Червеобразные мышцы кисти';

  @override
  String get detailTargetAdductorPollicis => 'Мышца, приводящая большой палец кисти';

  @override
  String get detailTargetRectusAbdominis => 'Прямая мышца живота';

  @override
  String get detailTargetAbdominalObliques => 'Косые мышцы живота';

  @override
  String get detailTargetExternalOblique => 'Наружная косая мышца живота';

  @override
  String get detailTargetInternalOblique => 'Внутренняя косая мышца живота';

  @override
  String get detailTargetTransversusAbdominis => 'Поперечная мышца живота';

  @override
  String get detailTargetErectorSpinae => 'Мышца, выпрямляющая позвоночник';

  @override
  String get detailTargetIliocostalis => 'Подвздошно-рёберная мышца (тракт мышцы, выпрямляющей позвоночник)';

  @override
  String get detailTargetLongissimus => 'Длиннейшая мышца (тракт мышцы, выпрямляющей позвоночник)';

  @override
  String get detailTargetSpinalis => 'Остистая мышца (тракт мышцы, выпрямляющей позвоночник)';

  @override
  String get detailTargetLumbarMultifidus => 'Многораздельная мышца поясницы';

  @override
  String get detailTargetSemispinalisThoracis => 'Полуостистая мышца груди';

  @override
  String get detailTargetQuadratusLumborum => 'Квадратная мышца поясницы';

  @override
  String get detailTargetQuadriceps => 'Четырёхглавая мышца бедра';

  @override
  String get detailTargetVasti => 'Широкие мышцы бедра';

  @override
  String get detailTargetRectusFemoris => 'Прямая мышца бедра';

  @override
  String get detailTargetVastusLateralis => 'Латеральная широкая мышца бедра';

  @override
  String get detailTargetVastusMedialis => 'Медиальная широкая мышца бедра';

  @override
  String get detailTargetVastusIntermedius => 'Промежуточная широкая мышца бедра';

  @override
  String get detailTargetHipExtendingHamstrings => 'Мышцы задней поверхности бедра (разгибатели бедра)';

  @override
  String get detailTargetKneeFlexingHamstrings => 'Мышцы задней поверхности бедра (сгибатели голени)';

  @override
  String get detailTargetBicepsFemorisLong => 'Двуглавая мышца бедра (длинная головка)';

  @override
  String get detailTargetBicepsFemorisShort => 'Двуглавая мышца бедра (короткая головка)';

  @override
  String get detailTargetSemitendinosus => 'Полусухожильная мышца';

  @override
  String get detailTargetSemimembranosus => 'Полуперепончатая мышца';

  @override
  String get detailTargetGluteusMaximus => 'Большая ягодичная мышца';

  @override
  String get detailTargetGluteusMedius => 'Средняя ягодичная мышца';

  @override
  String get detailTargetGluteusMinimus => 'Малая ягодичная мышца';

  @override
  String get detailTargetGlutealAbductors => 'Ягодичные отводящие мышцы';

  @override
  String get detailTargetTricepsSurae => 'Трёхглавая мышца голени';

  @override
  String get detailTargetGastrocnemiusMedial => 'Икроножная мышца (медиальная головка)';

  @override
  String get detailTargetGastrocnemiusLateral => 'Икроножная мышца (латеральная головка)';

  @override
  String get detailTargetSoleus => 'Камбаловидная мышца';

  @override
  String get detailRegionChest => 'Грудь';

  @override
  String get detailRegionShoulders => 'Плечи и верх спины';

  @override
  String get detailRegionArms => 'Руки и кисти';

  @override
  String get detailRegionTrunk => 'Туловище и позвоночник';

  @override
  String get detailRegionLegs => 'Ягодицы и ноги';

  @override
  String get detailTargets => 'Детальные цели по мышцам';

  @override
  String get detailSets => 'Детальные подходы по мышцам';

  @override
  String get detailEmptySelection => 'Цели не выбраны';

  @override
  String get detailSearchTargets => 'Поиск целей';

  @override
  String get detailClear => 'Сбросить выбор';

  @override
  String get detailReset => 'По умолчанию из каталога';

  @override
  String get detailCreate => 'Добавить свою метку';

  @override
  String get detailLabelName => 'Название метки';

  @override
  String get detailDuplicateLabel => 'Такая метка уже есть';

  @override
  String get detailUnavailable => 'Недоступная цель';

  @override
  String get detailExplain =>
      'Каждый подход входит в сводку один раз. Строки целей могут делить подходы, поэтому не складывай их числа. Групповые теги не идут в зачёт отдельных мышц.';

  @override
  String get detailAnatomy => 'Мышцы и области';

  @override
  String get detailGroups => 'Групповые теги';

  @override
  String get detailCustom => 'Свои метки';

  @override
  String get detailNoSets => 'Нет подходящих рабочих подходов за этот период';

  @override
  String get detailNoAssigned => 'Измени теги упражнений, чтобы классифицировать эти подходы.';

  @override
  String get detailShowZero => 'Показать цели без отмеченных подходов';

  @override
  String get detailZero => 'Нет отмеченных подходов за этот период';

  @override
  String get detailTargetNeckFlexors => 'Сгибатели шеи';

  @override
  String get detailTargetNeckExtensors => 'Разгибатели шеи';

  @override
  String get detailTargetNeckLateralFlexors => 'Боковые сгибатели шеи';

  @override
  String get detailTargetSternocleidomastoid => 'Грудино-ключично-сосцевидная мышца';

  @override
  String get detailTargetScaleneAnterior => 'Передняя лестничная мышца';

  @override
  String get detailTargetScaleneMiddle => 'Средняя лестничная мышца';

  @override
  String get detailTargetScalenePosterior => 'Задняя лестничная мышца';

  @override
  String get detailTargetLongusColli => 'Длинная мышца шеи';

  @override
  String get detailTargetLongusCapitis => 'Длинная мышца головы';

  @override
  String get detailTargetSpleniusCapitis => 'Ременная мышца головы';

  @override
  String get detailTargetSpleniusCervicis => 'Ременная мышца шеи';

  @override
  String get detailTargetSemispinalisCapitis => 'Полуостистая мышца головы';

  @override
  String get detailTargetSemispinalisCervicis => 'Полуостистая мышца шеи';

  @override
  String get detailTargetCervicalMultifidus => 'Многораздельная мышца шеи';

  @override
  String get detailTargetHipAdductors => 'Приводящие мышцы бедра';

  @override
  String get detailTargetAdductorMagnus => 'Большая приводящая мышца';

  @override
  String get detailTargetAdductorMagnusAdductor => 'Большая приводящая мышца (приводящая часть)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar =>
      'Большая приводящая мышца (седалищно-мыщелковая часть)';

  @override
  String get detailTargetAdductorLongus => 'Длинная приводящая мышца';

  @override
  String get detailTargetAdductorBrevis => 'Короткая приводящая мышца';

  @override
  String get detailTargetGracilis => 'Тонкая мышца';

  @override
  String get detailTargetPectineus => 'Гребенчатая мышца';

  @override
  String get detailTargetHipFlexors => 'Сгибатели бедра';

  @override
  String get detailTargetIliopsoas => 'Подвздошно-поясничная мышца';

  @override
  String get detailTargetIliacus => 'Подвздошная мышца';

  @override
  String get detailTargetPsoasMajor => 'Большая поясничная мышца';

  @override
  String get detailTargetSartorius => 'Портняжная мышца';

  @override
  String get detailTargetTensorFasciaeLatae => 'Напрягатель широкой фасции бедра';

  @override
  String get detailTargetDeepHipRotators => 'Глубокие ротаторы бедра';

  @override
  String get detailTargetPiriformis => 'Грушевидная мышца';

  @override
  String get detailTargetObturatorInternus => 'Внутренняя запирательная мышца';

  @override
  String get detailTargetObturatorExternus => 'Наружная запирательная мышца';

  @override
  String get detailTargetGemellusSuperior => 'Верхняя близнецовая мышца';

  @override
  String get detailTargetGemellusInferior => 'Нижняя близнецовая мышца';

  @override
  String get detailTargetQuadratusFemoris => 'Квадратная мышца бедра';

  @override
  String get detailTargetAnkleDorsiflexors => 'Тыльные сгибатели стопы';

  @override
  String get detailTargetLateralFibularis => 'Латеральные малоберцовые мышцы';

  @override
  String get detailTargetTibialisAnterior => 'Передняя большеберцовая мышца';

  @override
  String get detailTargetTibialisPosterior => 'Задняя большеберцовая мышца';

  @override
  String get detailTargetFibularisLongus => 'Длинная малоберцовая мышца';

  @override
  String get detailTargetFibularisBrevis => 'Короткая малоберцовая мышца';

  @override
  String get detailTargetFibularisTertius => 'Третья малоберцовая мышца';

  @override
  String get detailTargetExtrinsicToeFlexors => 'Внешние сгибатели пальцев стопы';

  @override
  String get detailTargetExtrinsicToeExtensors => 'Внешние разгибатели пальцев стопы';

  @override
  String get detailTargetFlexorHallucisLongus => 'Длинный сгибатель большого пальца стопы';

  @override
  String get detailTargetFlexorDigitorumLongus => 'Длинный сгибатель пальцев стопы';

  @override
  String get detailTargetExtensorHallucisLongus => 'Длинный разгибатель большого пальца стопы';

  @override
  String get detailTargetExtensorDigitorumLongus => 'Длинный разгибатель пальцев стопы';

  @override
  String get detailTargetIntrinsicFootMuscles => 'Собственные мышцы стопы';

  @override
  String get detailTargetAbductorHallucis => 'Мышца, отводящая большой палец стопы';

  @override
  String get detailTargetFlexorHallucisBrevis => 'Короткий сгибатель большого пальца стопы';

  @override
  String get detailTargetAdductorHallucis => 'Мышца, приводящая большой палец стопы';

  @override
  String get detailTargetAbductorDigitiMinimiFoot => 'Мышца, отводящая мизинец стопы';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot => 'Короткий сгибатель мизинца стопы';

  @override
  String get detailTargetFlexorDigitorumBrevis => 'Короткий сгибатель пальцев стопы';

  @override
  String get detailTargetQuadratusPlantae => 'Квадратная мышца подошвы';

  @override
  String get detailTargetFootLumbricals => 'Червеобразные мышцы стопы';

  @override
  String get detailTargetPlantarInterossei => 'Подошвенные межкостные мышцы';

  @override
  String get detailTargetDorsalFootInterossei => 'Тыльные межкостные мышцы стопы';

  @override
  String get detailTargetExtensorDigitorumBrevis => 'Короткий разгибатель пальцев стопы';

  @override
  String get detailTargetExtensorHallucisBrevis => 'Короткий разгибатель большого пальца стопы';

  @override
  String get detailRegionNeck => 'Шея';

  @override
  String get detailRegionHip => 'Таз и бедро';

  @override
  String get detailRegionFoot => 'Голень и стопа';

  @override
  String get detailNoMatches => 'Подходящих целей нет';

  @override
  String get detailSelected => 'Выбранные цели';

  @override
  String get detailTargetGastrocnemius => 'Икроножная мышца';

  @override
  String get detailManageLabel => 'Управление своей меткой';

  @override
  String get detailDeleteLabel => 'Удалить свою метку?';

  @override
  String detailDeleteLabelBody(String name) {
    return 'Это уберёт метку «$name» из всех упражнений, где она используется, и обновит прошлую детальную статистику. Твои тренировки останутся в истории.';
  }

  @override
  String detailCustomName(String name) {
    return '$name (своя метка)';
  }

  @override
  String detailDuplicateName(String name, String index) {
    return '$name ($index)';
  }

  @override
  String get detailLabelHint => 'Хват, мобильность…';

  @override
  String detailCreateNamed(String name) {
    return 'Добавить «$name»';
  }

  @override
  String detailUnclassifiedSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подхода пока без деталей.',
      many: '$count подходов пока без деталей.',
      few: '$count подхода пока без деталей.',
      one: '$count подход пока без деталей.',
    );
    return '$_temp0';
  }

  @override
  String get periodTracking => 'Отслеживание менструального цикла';

  @override
  String get periodTrackingHint => 'Запись цикла необязательна; без включения функция не будет мешать.';

  @override
  String get periodSettingsOpenCalendar => 'Open period calendar';

  @override
  String get periodSlowDownHint => 'Если нужно, выберите более лёгкую тренировку.';

  @override
  String get periodLogTitle => 'Записи о менструациях';

  @override
  String get periodEstimateDisclaimer =>
      'Это только календарные расчёты, а не средство контрацепции или медицинская рекомендация.';

  @override
  String get periodCalendarIntro =>
      'Выберите день, чтобы записать менструацию и необязательные ежедневные сведения.';

  @override
  String get periodLegendLogged => 'Записанная менструация';

  @override
  String get periodLegendProjected => 'Ожидаемая менструация';

  @override
  String get periodLegendFertile => 'Предполагаемое фертильное окно';

  @override
  String get periodLegendDetails => 'Сведения за день записаны';

  @override
  String get periodShowPeriodForecast => 'Показывать ожидаемую менструацию';

  @override
  String get periodShowFertilityForecast => 'Показывать предполагаемое фертильное окно';

  @override
  String get periodForecastNeedsHistory =>
      'Личного прогноза пока нет. Запишите как минимум два начала цикла и две завершённые менструации.';

  @override
  String get periodNextExpected => 'Ожидаемая следующая менструация';

  @override
  String get periodEstimatedPhase => 'Предполагаемая фаза в этот день';

  @override
  String get periodLearnPhases => 'О фазах цикла';

  @override
  String get periodPhasesTitle => 'Фазы цикла';

  @override
  String get periodPhasesIntro =>
      'Это только общая справка. Сроки фаз различаются у разных людей и в разных циклах.';

  @override
  String get periodPhaseMenstrual => 'Менструальная фаза';

  @override
  String get periodPhaseFollicular => 'Фолликулярная фаза';

  @override
  String get periodPhaseOvulatory => 'Фаза овуляции';

  @override
  String get periodPhaseLuteal => 'Лютеиновая фаза';

  @override
  String get periodPhaseMenstrualInfo =>
      'Во время менструального кровотечения слизистая оболочка матки отторгается.';

  @override
  String get periodPhaseFollicularInfo =>
      'Фолликулы развиваются, и слизистая оболочка матки может снова утолщаться.';

  @override
  String get periodPhaseOvulatoryInfo =>
      'Овуляция может произойти примерно в эту фазу; календарный прогноз не может её подтвердить.';

  @override
  String get periodPhaseLutealInfo =>
      'Эта фаза следует за овуляцией; её длительность и симптомы могут различаться.';

  @override
  String get periodPhaseCaveat =>
      'Это образовательная информация, а не диагноз или способ определить фертильность. При вопросах о здоровье обратитесь к медицинскому специалисту.';

  @override
  String get periodSelectedDay => 'Выбранный день';

  @override
  String get periodEndOnSelectedDay => 'Отметить окончание менструации в этот день';

  @override
  String get periodStartOnSelectedDay => 'Отметить начало менструации в этот день';

  @override
  String get periodAlreadyRecorded => 'Этот день уже входит в записанный период менструации.';

  @override
  String get periodDailyDetailsTitle => 'Ежедневные сведения';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => 'Из Health Connect';

  @override
  String get periodFlow => 'Выделения';

  @override
  String get periodFlowIntensity => 'Интенсивность выделений';

  @override
  String get periodFlowSpotting => 'Мажущие выделения';

  @override
  String get periodFlowLight => 'Слабые';

  @override
  String get periodFlowMedium => 'Умеренные';

  @override
  String get periodFlowHeavy => 'Обильные';

  @override
  String get periodClots => 'Замечены сгустки';

  @override
  String get periodClotsNone => 'Нет';

  @override
  String get periodClotsSmall => 'Маленькие';

  @override
  String get periodClotsMedium => 'Средние';

  @override
  String get periodClotsLarge => 'Большие';

  @override
  String get periodPainLevel => 'Боль или спазмы (0–10)';

  @override
  String get periodNone => 'нет';

  @override
  String get periodSymptoms => 'Симптомы';

  @override
  String get periodCervicalMucus => 'Цервикальная слизь';

  @override
  String get periodMucusDry => 'Сухая';

  @override
  String get periodMucusSticky => 'Липкая';

  @override
  String get periodMucusCreamy => 'Кремообразная';

  @override
  String get periodMucusWatery => 'Водянистая';

  @override
  String get periodMucusEggWhite => 'Как яичный белок';

  @override
  String get periodProduct => 'Средство менструальной гигиены';

  @override
  String get periodProductPad => 'Прокладка';

  @override
  String get periodProductTampon => 'Тампон';

  @override
  String get periodProductCup => 'Менструальная чаша';

  @override
  String get periodProductDisc => 'Менструальный диск';

  @override
  String get periodProductOther => 'Другое';

  @override
  String get periodProductProfile => 'Product profile';

  @override
  String get periodProductNoProfileSelected => 'No profile selected';

  @override
  String get periodProductProfileHistoryHint =>
      'Reuse a device profile; each event keeps a snapshot so later edits do not change history.';

  @override
  String get periodProductAddProfile => 'Add profile';

  @override
  String get periodProductEditProfile => 'Edit profile';

  @override
  String get periodProductRemoveProfile => 'Remove profile';

  @override
  String get periodProductRemoveProfileConfirmation =>
      'This removes the reusable profile only. Saved event snapshots stay in your history.';

  @override
  String get periodProductProfileName => 'Profile name';

  @override
  String get periodProductCapacityMl => 'Capacity';

  @override
  String get periodProductAbsorbency => 'Absorbency';

  @override
  String get periodProductAbsorbencyLight => 'Light';

  @override
  String get periodProductAbsorbencyRegular => 'Regular';

  @override
  String get periodProductAbsorbencySuper => 'Super';

  @override
  String get periodProductAbsorbencySuperPlus => 'Super plus';

  @override
  String get periodProductStop => 'Stop using product';

  @override
  String get periodProductStopped => 'Use stopped';

  @override
  String get periodProductReadingTitle => 'Log a product reading';

  @override
  String get periodProductReadingHint =>
      'This is an observation, not a safety guarantee. Skip the reading if you are unsure.';

  @override
  String get periodProductCheckReadingTitle => 'Record a check reading';

  @override
  String get periodProductCheckReadingHint =>
      'Record what you observed. A check does not restart the current interval.';

  @override
  String get periodProductChangeReadingTitle => 'Reading before replacement';

  @override
  String get periodProductChangeReadingHint =>
      'If known, record the used product before replacing or emptying it. This change starts a fresh interval.';

  @override
  String get periodProductReadingVolume => 'Observed volume';

  @override
  String periodProductCapacityHint(int capacity) {
    return 'Profile capacity: $capacity mL';
  }

  @override
  String get periodProductFullness => 'Approximate saturation';

  @override
  String get periodProductSaveWithoutReading => 'Save without reading';

  @override
  String periodProductEventVolume(int ml) {
    return 'Observed $ml mL';
  }

  @override
  String periodProductEventFullness(int percent) {
    return 'Approx. $percent% full';
  }

  @override
  String get periodProductRequiredValue => 'Enter a valid value.';

  @override
  String get periodInsightsTitle => 'Workouts on period dates';

  @override
  String get periodInsightsIntro =>
      'Compare average workout volume, working sets, and duration on logged period dates with other workout days.';

  @override
  String get periodInsightsOnPeriodDates => 'Logged period dates';

  @override
  String get periodInsightsOtherDates => 'Other workout dates';

  @override
  String periodInsightsSessionDays(int sessions, int days) {
    return '$sessions sessions across $days workout days';
  }

  @override
  String get periodInsightsVolume => 'Average workout volume';

  @override
  String get periodInsightsSetCount => 'Average working sets';

  @override
  String get periodInsightsDuration => 'Average duration';

  @override
  String periodInsightsValue(String value, int count) {
    return '$value · $count observations';
  }

  @override
  String periodInsightsDailyDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unique days',
      one: '1 unique day',
      zero: 'no days',
    );
    return 'Wellbeing logged: $_temp0';
  }

  @override
  String periodInsightsRatedSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rated sessions',
      one: '1 rated session',
      zero: 'no rated sessions',
    );
    return 'Workout ratings: $_temp0';
  }

  @override
  String get periodInsightsDailySection => 'Daily wellbeing';

  @override
  String get periodInsightsWorkoutSection => 'Workout sessions';

  @override
  String get periodInsightsWorkoutEnergy => 'Session energy';

  @override
  String get periodInsightsWorkoutSleep => 'Session sleep';

  @override
  String get periodInsightsWorkoutStrain => 'Workout strain';

  @override
  String get periodInsightsWorkoutFeel => 'Session feel';

  @override
  String get periodInsightsByPhase => 'By estimated phase';

  @override
  String get periodInsightsByCycleDay => 'By cycle day';

  @override
  String get periodInsightsNoData =>
      'Log period dates and workouts to compare training on period dates with other workout days.';

  @override
  String get periodInsightsNoMetric => 'There are no comparable workouts for this measure yet.';

  @override
  String get periodInsightsNoPhase =>
      'No phase can be estimated for these records yet. Log a period start to begin a cycle comparison.';

  @override
  String get periodInsightsNoCycleDays =>
      'No cycle days can be estimated for these records yet. Log a period start to begin a cycle-day comparison.';

  @override
  String periodInsightsDailyMetricCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unique logged days',
      one: '1 unique logged day',
    );
    return 'Based on $_temp0';
  }

  @override
  String periodInsightsWorkoutMetricCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rated workout sessions',
      one: '1 rated workout session',
    );
    return 'Based on $_temp0';
  }

  @override
  String get periodInsightsLowSample =>
      'Early signal only: fewer than three observations. Treat this as a prompt for reflection, not a conclusion.';

  @override
  String periodInsightsUnassignedPhase(int count) {
    return '$count observation(s) have no estimated phase because no earlier period start is logged.';
  }

  @override
  String periodInsightsUnassignedCycleDay(int count) {
    return '$count observation(s) have no estimated cycle day because no earlier period start is logged.';
  }

  @override
  String get periodInsightsEstimatedNote =>
      'Cycle phases and cycle days are estimates based on recorded period starts and typical cycle assumptions.';

  @override
  String get periodInsightsAssociationNote =>
      'These are patterns in your records, not evidence that your period caused a change in training.';

  @override
  String periodInsightsCount(int count) {
    return 'n = $count';
  }

  @override
  String periodInsightsPhasePoint(String phase, String mean, int count) {
    return '$phase: average $mean out of 5 from $count observations';
  }

  @override
  String periodInsightsPhasePointEmpty(String phase) {
    return '$phase: no recorded observations';
  }

  @override
  String get periodInsightsPhaseScale => 'Average rating on a 1–5 scale · n is the number of observations';

  @override
  String get periodInsightsCycleDayScale =>
      'Average rating on a 1–5 scale · observation counts are shown below each bar';

  @override
  String periodInsightsCycleDayPoint(int day, String mean, int count) {
    return 'Cycle day $day: average $mean from $count observations';
  }

  @override
  String periodInsightsCycleDayLabel(int day) {
    return 'Day $day';
  }

  @override
  String get periodLegendWellbeing => 'Daily wellbeing';

  @override
  String get periodLegendProduct => 'Product events';

  @override
  String get periodProductTimerTitle => 'Product check estimate';

  @override
  String get periodProductTimerNone =>
      'Log a product change to start an interval. A check alone will not restart the timer.';

  @override
  String get periodProductTimerStopped => 'Use is stopped. There is no active estimate or reminder.';

  @override
  String get periodProductTimerInsufficient =>
      'There is not enough compatible reading history for an estimate. Log more observations or choose a personal fallback interval.';

  @override
  String periodProductTimerModeled(int count) {
    return 'Estimate modeled from $count measured intervals.';
  }

  @override
  String get periodProductTimerFallback =>
      'Using your personal fallback interval; this is not based on measured fullness.';

  @override
  String get periodProductTimerOverdue => 'The estimated check time has passed. This is not a safety alert.';

  @override
  String periodProductDueAt(String time) {
    return 'Estimated check time: $time';
  }

  @override
  String periodProductCountdown(int hours, int minutes) {
    return '$hours h $minutes min remaining';
  }

  @override
  String get periodProductEstimateCaveat =>
      'Estimates are uncertain and are not guarantees of product safety. Follow product instructions and your own needs.';

  @override
  String get periodProductReminderSettings => 'Product check reminders';

  @override
  String get periodProductReminderHint => 'Optional notifications based on your estimate.';

  @override
  String get periodProductReminderLead => 'Reminder lead time';

  @override
  String periodProductLeadMinutes(int minutes) {
    return '$minutes minutes before';
  }

  @override
  String periodProductReminderTarget(int percent) {
    return 'Personal check target: $percent%';
  }

  @override
  String get periodProductReminderFallback => 'Personal interval fallback';

  @override
  String get periodProductFallbackHint =>
      'Used only when there is not enough compatible measured history. Choose an interval that fits your product instructions and needs.';

  @override
  String get periodProductNoFallback => 'Off';

  @override
  String periodProductFallbackHours(int hours) {
    return '$hours h after change';
  }

  @override
  String get periodProductReminderTitle => 'Product check reminder';

  @override
  String get periodProductReminderBody =>
      'Your personal estimate suggests checking your product now. This is not a safety guarantee.';

  @override
  String get periodProductOverdueTitle => 'Estimated product check time passed';

  @override
  String get periodProductOverdueBody =>
      'The estimated time has passed. Check or change your product if you need to.';

  @override
  String get periodCheckProduct => 'Проверить средство';

  @override
  String get periodChangeProduct => 'Заменить / опорожнить';

  @override
  String get periodProductChecked => 'Проверено';

  @override
  String get periodProductChanged => 'Заменено или опорожнено';

  @override
  String get periodPrivateNotes => 'Заметки';

  @override
  String get periodHealthConnectHint =>
      'Если включено, поддерживаемые данные о выделениях и цервикальной слизи можно синхронизировать с Health Connect. Заметки и другие сведения остаются в Jesselicious.';

  @override
  String get periodOptional => 'Необязательно';

  @override
  String get periodNotRecorded => 'Не записано';

  @override
  String get periodDaySaved => 'Ежедневные сведения сохранены.';

  @override
  String get periodCycleDetails => 'Сведения о цикле';

  @override
  String get periodCycleNotes => 'Заметки о цикле';

  @override
  String get periodCycleLength => 'Длительность цикла';

  @override
  String periodDays(int days) {
    return '$days дн.';
  }

  @override
  String get periodCycleRecord => 'Запись о менструации';

  @override
  String get periodStarted => 'Начало';

  @override
  String get periodEnded => 'Окончание';

  @override
  String get periodEditCycle => 'Изменить сведения о цикле';

  @override
  String get periodSymptomCramps => 'Спазмы';

  @override
  String get periodSymptomBloating => 'Вздутие';

  @override
  String get periodSymptomHeadache => 'Головная боль';

  @override
  String get periodSymptomFatigue => 'Усталость';

  @override
  String get periodSymptomLowMood => 'Пониженное настроение';

  @override
  String get periodSymptomNausea => 'Тошнота';

  @override
  String get periodSymptomBackPain => 'Боль в спине';

  @override
  String get periodSymptomBreastTenderness => 'Чувствительность груди';

  @override
  String get periodSymptomDiarrhea => 'Диарея';

  @override
  String get periodSymptomCravings => 'Тяга к еде';

  @override
  String get periodSymptomInsomnia => 'Проблемы со сном';

  @override
  String get periodSymptomDizziness => 'Головокружение';

  @override
  String get healthLinkReadPeriods => 'Читать данные о менструации';

  @override
  String get healthLinkReadPeriodsHint => 'Импортировать менструации из других приложений здоровья.';

  @override
  String get healthLinkWritePeriods => 'Передавать данные о менструации в Health Connect';

  @override
  String get healthLinkWritePeriodsHint => 'Отправлять записи Jesselicious о менструации в Health Connect.';

  @override
  String get periodHealthPermissionDenied => 'Разрешение Health Connect не предоставлено.';

  @override
  String get periodHealthReadOnly =>
      'Import dates only. GymMane will not write period data to Health Connect.';

  @override
  String get periodRecentEntries => 'Recent periods';

  @override
  String get periodNoEntries => 'No period dates logged yet.';

  @override
  String get periodEntryOngoing => 'No end date recorded';

  @override
  String periodEntryRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get periodDeleteEntryBody => 'Remove this period date range? You can add it again later.';

  @override
  String get healthPeriodSources => 'Записи Jesselicious · Health Connect';

  @override
  String get periodMarkOngoing => 'Отметить как текущую менструацию';

  @override
  String get periodAverageCycle => 'Средняя длина цикла';

  @override
  String get periodOptionalDetails => 'Необязательные подробности';

  @override
  String get periodOngoing => 'Продолжается';

  @override
  String get periodAddEntry => 'Добавить запись';

  @override
  String get periodAlreadyStarted => 'Начало менструации в этот день уже записано.';

  @override
  String get healthPickHintIos =>
      'Pick what to bring from Apple Health. It\'s only read, and it never leaves your phone.';

  @override
  String get hrStrapSearching => 'Looking for monitors nearby…';

  @override
  String get hrStrapNone => 'No monitor found. Put it on and try again.';

  @override
  String get setMoveHint => 'Hold its number to move it';

  @override
  String seeAllCount(int n) {
    return 'See all $n';
  }

  @override
  String get measureChart => 'Chart';

  @override
  String get measureChartsOver => 'Change over';

  @override
  String get dotsFromWorkouts => 'From your workouts';

  @override
  String get dotsUseLifts => 'Use these lifts';

  @override
  String get weekOlder => 'Previous week';

  @override
  String get weekNewer => 'Next week';

  @override
  String get ingredientNew => 'Create ingredient';

  @override
  String get ingredientNewHint => 'Type its name and numbers';

  @override
  String get ingredientSave => 'Save to my foods too';

  @override
  String get ingredientSaveHint => 'So you can use it again';

  @override
  String get ingredientEdit => 'Edit ingredient';

  @override
  String get addMonthWidget => 'Add month widget';

  @override
  String get widgetHintMonth => 'The days you trained this month';

  @override
  String get addTodayMiniWidget => 'Today, small (1×1)';

  @override
  String get widgetHintTodayMini => 'Only the tick, in a single square.';

  @override
  String get warmupRest => 'Warm-up rest';

  @override
  String get warmupRestHint => 'After each warm-up set';

  @override
  String setKindEdit(int count, String sets, String kind) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sets $sets: $kind',
      one: 'set $sets: $kind',
    );
    return '$_temp0';
  }

  @override
  String get placesGear => 'My places and their equipment';

  @override
  String get placesGearHint => 'What your gym has, or what you have at home';

  @override
  String get hideSwap => 'Don\'t suggest this exercise again';

  @override
  String get hideSwapHint => 'Get it back in Exercises › Archived';

  @override
  String get equipBike => 'Stationary bike';

  @override
  String get wattsTitle => 'Average watts';

  @override
  String get wattsHint => 'The number your bike shows when you finish';

  @override
  String get wattsClear => 'Remove';

  @override
  String wattsValue(int n) {
    return '$n W';
  }

  @override
  String placeFixTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercises in your routines can\'t be done here',
      one: '$n exercise in your routines can\'t be done here',
    );
    return '$_temp0';
  }

  @override
  String get placeFixSee => 'See and swap';

  @override
  String get placeFixSheet => 'Not possible here';

  @override
  String get placeFixHint => 'Swap only the ones you want. Nothing changes on its own.';

  @override
  String placeFixNeeds(String gear) {
    return 'Needs: $gear';
  }

  @override
  String get placeFixSwap => 'Swap';

  @override
  String get placeFixOther => 'Pick another';

  @override
  String get placeFixNone => 'Nothing similar with this equipment';

  @override
  String placeFixDone(String routine) {
    return 'Swapped in $routine';
  }

  @override
  String get placeFixClear => 'All set: every routine works here';

  @override
  String placeFixInstead(String name) {
    return 'Instead of $name';
  }

  @override
  String get planMuscles => 'Muscles in your week';

  @override
  String get planMusclesHint => 'What you train if you do your whole weekly plan';

  @override
  String get planMusclesHintRotation => 'What you train in a normal week of your rotation';

  @override
  String planMusclesMissing(String names) {
    return 'Short on $names';
  }

  @override
  String planMusclesAnd(String first, String last) {
    return '$first and $last';
  }

  @override
  String planMusclesMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'and $n more muscles',
      one: 'and $n more muscle',
    );
    return '$_temp0';
  }

  @override
  String get planMusclesGood => 'Your week covers every muscle';

  @override
  String get planMusclesShort => 'Falling short';

  @override
  String get planMusclesFine => 'Going well';

  @override
  String get planMusclesNobody => 'No routine in your plan trains it';

  @override
  String get planMusclesGoals => 'Change my goals';

  @override
  String get routeWatch => 'Bring the route from your watch';

  @override
  String get routeWatchHint => 'Android asks you first';

  @override
  String get routeFromFile => 'Or add it from a file';

  @override
  String get routeWatchNone => 'The route was not added';

  @override
  String watchUnnamed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Your watch sent $n workouts without saying what they were',
      one: 'Your watch sent a workout without saying what it was',
    );
    return '$_temp0';
  }

  @override
  String get watchUnnamedRope => 'It was jump rope';

  @override
  String get watchUnnamedSkip => 'Something else, leave it out';

  @override
  String get watchUnnamedHint => 'I will remember it for next time';

  @override
  String get watchUnnamedRow => 'Unnamed workouts are jump rope';

  @override
  String get watchUnnamedRowHint => 'When your watch only says \"other workout\"';

  @override
  String get addStepsWidget => 'Add steps widget';

  @override
  String get widgetHintSteps => 'Footprints that light up as you walk. Make it bigger to see your week';

  @override
  String get stepsWidgetOff => 'Tap to turn on';

  @override
  String get widgetSessionDone => 'Done for today';

  @override
  String get widgetSessionRest => 'Time to recover';

  @override
  String get addSessionWidget => 'Today\'s workout';

  @override
  String get widgetHintSession => 'What\'s on today and a button to start';

  @override
  String get nutritionCalendarTitle => 'Your calendar';

  @override
  String get nutritionCalendarHint => 'Tap a day to see what you ate.';

  @override
  String get goalsInGrams => 'Grams';

  @override
  String get goalsInPercent => 'Percent';

  @override
  String get goalsPercentHint =>
      'Split your calories: raise one and the other two drop to match. The grams follow.';

  @override
  String get pinByHand => 'Add it by hand';

  @override
  String get pinIos => 'Touch and hold the Home Screen, tap Edit and look for GymMane in the widgets';

  @override
  String get notifSoundTones => 'Tones';

  @override
  String get notifSoundHintIos =>
      'Pick a sound for each kind of reminder: a GymMane tone or your own audio. Long audio plays its first 29 seconds.';

  @override
  String get nfcIosStep1 => 'Create an automation';

  @override
  String get nfcIosStep1Body =>
      'In Shortcuts, open Automation, add a new one and choose NFC. Scan your sticker and give it a name.';

  @override
  String get nfcIosStep2 => 'Let it run by itself';

  @override
  String get nfcIosStep2Body => 'Choose “Run Immediately” so it does not ask every time.';

  @override
  String get nfcIosStep3 => 'Add the GymMane action';

  @override
  String get nfcIosStep3Body => 'Look for GymMane and choose “Today\'s workout” or “Gym pass”.';

  @override
  String get nfcIosOpen => 'Open Shortcuts';

  @override
  String get nfcIosTip =>
      'Any NFC sticker works and you do not need to write it. You need an iPhone XS, XR or later.';

  @override
  String get periodForecastTitle => 'Future period estimates';

  @override
  String get periodForecastSwitch => 'Show estimated periods';

  @override
  String get periodForecastHint =>
      'Based on your logged dates. With limited history, GymMane assumes a 28-day cycle and a 5-day period. Estimates aren\'t medical or contraceptive guidance.';

  @override
  String get periodForecastNoHistory => 'Log a period start to see an estimated future window.';

  @override
  String periodForecastNextWindow(String start, String end) {
    return 'Next estimated period: $start – $end';
  }

  @override
  String get periodTodayLogged => 'Period logged today';

  @override
  String get periodTodayEstimated => 'Estimated period window';

  @override
  String get periodForecastCaveat => 'An estimate, not medical or contraceptive guidance.';

  @override
  String get periodAdviceTitle => 'Home training note';

  @override
  String get periodAdviceSwitch => 'Show period-day training advice';

  @override
  String get periodAdviceHint =>
      'A gentle reminder to listen to your body and take it easier if you need to.';

  @override
  String get periodTodayAdvice =>
      'You\'re on your period. Listen to your body and take it easier if you need to.';

  @override
  String get periodTodayEstimatedAdvice =>
      'Your period may be starting. Listen to your body and take it easier if you need to.';
}
