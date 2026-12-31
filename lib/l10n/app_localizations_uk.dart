// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get languageName => 'Українська';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% до минулого місяця';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Рівень $level · $streak';
  }

  @override
  String get save => 'ЗБЕРЕГТИ';

  @override
  String get cancel => 'Скасувати';

  @override
  String get cancelCaps => 'СКАСУВАТИ';

  @override
  String get deleteCaps => 'ВИДАЛИТИ';

  @override
  String get done => 'ГОТОВО';

  @override
  String get set => 'Задати';

  @override
  String get home => 'ГОЛОВНА';

  @override
  String get progress => 'ПРОГРЕС';

  @override
  String get exercises => 'ВПРАВИ';

  @override
  String get settings => 'НАЛАШТУВАННЯ';

  @override
  String get today => 'СЬОГОДНІ';

  @override
  String get thisWeek => 'ЦЬОГО ТИЖНЯ';

  @override
  String get recommended => 'РЕКОМЕНДОВАНО';

  @override
  String get goal => 'ЦІЛЬ';

  @override
  String get volume => 'ОБСЯГ';

  @override
  String get setsToday => 'ПІДХОДИ СЬОГОДНІ';

  @override
  String get prs => 'РЕКОРДИ';

  @override
  String get todaysFocus => 'ФОКУС НА СЬОГОДНІ';

  @override
  String get todaysRoutine => 'ПЛАН НА СЬОГОДНІ';

  @override
  String get startWorkout => 'ПОЧАТИ ТРЕНУВАННЯ';

  @override
  String get routines => 'ПРОГРАМИ';

  @override
  String get tools => 'ІНСТРУМЕНТИ';

  @override
  String get firstSessionHint => 'Обери м’язи та запиши перше тренування';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n вправ', one: '$n вправа');
    return '$_temp0';
  }

  @override
  String get pushDay => 'ДЕНЬ PUSH';

  @override
  String get pullDay => 'ДЕНЬ PULL';

  @override
  String get legDay => 'НОГИ';

  @override
  String get pushFocus => 'Груди · Плечі · Трицепс';

  @override
  String get pullFocus => 'Спина · Біцепс · Трапеції';

  @override
  String get legFocus => 'Квадрицепс · Задня поверхня стегна · Сідниці';

  @override
  String get train => 'ТРЕНУВАТИСЯ';

  @override
  String get step1 => 'КРОК 1 З 2';

  @override
  String get step2 => 'КРОК 2 З 2';

  @override
  String get chooseFocus => 'ОБЕРИ ФОКУС';

  @override
  String get buildSession => 'СКЛАДИ ТРЕНУВАННЯ';

  @override
  String get tapMuscles => 'Торкнися м’язів, які хочеш тренувати, спереду та ззаду.';

  @override
  String get continueBtn => 'ПРОДОВЖИТИ';

  @override
  String get nothingForFocus => 'Для цього фокусу вправ немає';

  @override
  String get goBackPick => 'Повернися й обери м’яз, для якого є вправи в бібліотеці.';

  @override
  String pickedHint(int n) {
    return 'Ми підібрали тренування, торкнися, щоб додати або прибрати будь-яку з $n вправ.';
  }

  @override
  String get pickAnExercise => 'ОБРАТИ ВПРАВУ';

  @override
  String get searchAllExercises => 'Пошук вправи…';

  @override
  String get noExercisesMatch => 'Немає відповідних вправ';

  @override
  String get createItInstead => 'Створити власну вправу';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ВПРАВ', one: '$n ВПРАВА');
    return 'ПОЧАТИ · $_temp0';
  }

  @override
  String get inProgress => 'ТРИВАЄ';

  @override
  String get paused => 'ПАУЗА';

  @override
  String get last => 'ОСТАННЄ';

  @override
  String get rest => 'ВІДПОЧИНОК';

  @override
  String get skip => 'ПРОПУСТИТИ';

  @override
  String get addSet => '+ ДОДАТИ ПІДХІД';

  @override
  String get finishSession => 'ЗАВЕРШИТИ ТРЕНУВАННЯ';

  @override
  String get setDone => 'ПІДХІД ВИКОНАНО';

  @override
  String get nextExercise => 'НАСТУПНА ВПРАВА';

  @override
  String get dropExerciseAction => 'Прибрати вправу';

  @override
  String get restOff => 'Вимк.';

  @override
  String get miniRest => 'Відпочинок у рест-паузі та кластері';

  @override
  String get miniRestHint => 'Перед підходами rest-pause або cluster';

  @override
  String get gymPass => 'Абонемент у зал';

  @override
  String get gymPassEmpty => 'Зберігайте тут код свого залу й проходьте без картки';

  @override
  String get gymPassAdd => 'Додати абонемент';

  @override
  String get gymPassScan => 'Сфотографувати код';

  @override
  String get gymPassScanHint => 'Камерою телефона';

  @override
  String get gymPassPhoto => 'З фото або знімка екрана';

  @override
  String get gymPassPhotoHint => 'Наприклад, знімок екрана з застосунку вашого залу';

  @override
  String get gymPassType => 'Ввести номер';

  @override
  String get gymPassTypeHint => 'Для штрихкодів: номер, надрукований під ним';

  @override
  String get gymPassNotFound => 'На цьому зображенні немає QR-коду. Спробуйте чіткіше або введіть номер.';

  @override
  String get gymPassName => 'Назва залу';

  @override
  String get gymPassDefaultName => 'Мій зал';

  @override
  String get gymPassCode => 'Код';

  @override
  String get gymPassFormat => 'Тип коду';

  @override
  String get gymPassInvalid => 'Цей номер не підходить для цього типу коду';

  @override
  String get gymPassShowHint => 'Піднесіть до зчитувача. Яскравість підніметься сама.';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => 'Абонемент видалено';

  @override
  String get gymPassEdit => 'Змінити абонемент';

  @override
  String get gymPassShow => 'Показати на вході';

  @override
  String get gymPassPrivate => 'Зберігається лише на вашому телефоні. Нічого не завантажується.';

  @override
  String get gymPassColor => 'Колір';

  @override
  String get gymPassRescan => 'Зчитати код знову';

  @override
  String get gymPassReading => 'Зчитуємо код…';

  @override
  String get gymPassSettingHint => 'Картка залу в профілі';

  @override
  String get gymPassMember => 'Учасник';

  @override
  String get widgetHintActivity => 'Ваша карта днів тренувань';

  @override
  String get widgetHintStats => 'Серія, обсяг і тренування за тиждень';

  @override
  String get widgetHintBody => 'М\'язи, які ви пропрацювали';

  @override
  String get widgetHintToday => 'Коротко: чи тренувалися ви сьогодні?';

  @override
  String get widgetHintWeek => 'План тижня по днях';

  @override
  String get supportHintBug => 'Розкажіть на GitHub, що зламалося';

  @override
  String get supportHintFeature => 'Запропонуйте ідею для застосунку';

  @override
  String get supportHintStar => 'Допомагає іншим його знайти';

  @override
  String get supportHintCoffee => 'Підтримка розробки. Безкоштовно й без реклами';

  @override
  String get bodyweightNoteHint => 'Додайте нотатку: самопочуття, що пробуєте… (необов\'язково)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Використовувати $unit у цій вправі';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'ПОВТОРЕННЯ';

  @override
  String weightCol(String unit) {
    return 'ВАГА ($unit)';
  }

  @override
  String get repsTitle => 'ПОВТОРЕННЯ';

  @override
  String weightTitle(String unit) {
    return 'ВАГА ($unit)';
  }

  @override
  String get sessionComplete => 'ТРЕНУВАННЯ ЗАПИСАНО';

  @override
  String get finishHeadlinePr => 'Новий особистий рекорд';

  @override
  String get finishHeadlineGoal => 'Тижневу ціль досягнуто';

  @override
  String get finishHeadlineStreak => 'Серію збережено';

  @override
  String get finishHeadlineDefault => 'Ще одне тренування позаду';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs вправах',
      one: 'одній вправі',
    );
    return 'Ти підняв більше, ніж будь-коли, у $_temp0. Результат збережено.';
  }

  @override
  String get finishBodyGoal => 'Ти виконав заплановану кількість тренувань цього тижня.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak днів поспіль. Найважче, не зупинятися.';
  }

  @override
  String get finishBodyDefault => 'Записано й враховано. Прогрес дає регулярність.';

  @override
  String get vsLastTime => 'ПОРІВНЯНО З МИНУЛИМ РАЗОМ';

  @override
  String get firstTime => 'Перший запис';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n нових рекордів',
      one: '$n новий рекорд',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'ТРИВАЛІСТЬ';

  @override
  String get setsCaps => 'ПІДХОДИ';

  @override
  String exerciseXofY(int i, int n) {
    return 'ВПРАВА $i З $n';
  }

  @override
  String get decrease => 'Зменшити';

  @override
  String get increase => 'Збільшити';

  @override
  String markSet(int n) {
    return 'Позначити підхід $n як виконаний';
  }

  @override
  String get pauseWorkout => 'Призупинити тренування';

  @override
  String get resumeWorkout => 'Продовжити тренування';

  @override
  String get discardTitle => 'Відкинути тренування?';

  @override
  String get discardBody => 'Підходи з цього тренування буде втрачено.';

  @override
  String get keepTraining => 'Продовжити тренування';

  @override
  String get discard => 'Відкинути';

  @override
  String get notifRestChannel => 'Таймер відпочинку';

  @override
  String get notifRestChannelWhy => 'Сповіщає, коли відпочинок між підходами завершився';

  @override
  String get notifAlertChannel => 'Таймер відпочинку (сповіщення)';

  @override
  String get notifAlertChannelWhy => 'Показує банер одразу після завершення відпочинку';

  @override
  String get restOverTitle => 'Відпочинок завершено';

  @override
  String get restOverBody => 'Час продовжувати, наступний підхід чекає.';

  @override
  String get allTimeSessions => 'ТРЕНУВАННЯ';

  @override
  String get allTimeTime => 'ЧАС';

  @override
  String get allTimeSets => 'ПІДХОДИ';

  @override
  String get consistency => 'РЕГУЛЯРНІСТЬ';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренувань записано',
      one: '$n тренування записано',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return 'Серія $n днів';
  }

  @override
  String get bodyweight => 'ВАГА ТІЛА';

  @override
  String get logBodyweight => 'ЗАПИСАТИ ВАГУ';

  @override
  String get trackWeight => 'Відстежуй вагу з часом';

  @override
  String get muscleMap => 'КАРТА М’ЯЗІВ';

  @override
  String get bodyMap => 'Карта тіла';

  @override
  String get days7 => '7 Д';

  @override
  String get days30 => '30 Д';

  @override
  String get days90 => '90 Д';

  @override
  String get days365 => '1 Р';

  @override
  String get daysAll => 'Усе';

  @override
  String get weeklyAvgTitle => 'Середнє за тиждень';

  @override
  String weekOfDate(String date) {
    return 'Тиждень з $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change за цей період';
  }

  @override
  String get heatLow => 'Не тренувалося';

  @override
  String get heatHigh => 'Максимальний обсяг';

  @override
  String get muscleMapEmpty => 'Запиши тренування, і тіло почне підсвічуватися тут.';

  @override
  String get muscleSeeExercises => 'Вправи';

  @override
  String get muscleMapHint => 'Торкнися м’яза, щоб побачити, як він працював.';

  @override
  String muscleMapBehind(String names) {
    return 'Відстають: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% від цілі';
  }

  @override
  String get muscleSplit => 'РОЗПОДІЛ ЗА М’ЯЗАМИ';

  @override
  String get personalRecords => 'ОСОБИСТІ РЕКОРДИ';

  @override
  String get strength1rm => 'СИЛА · ОЦІН. 1ПМ';

  @override
  String get strengthEmpty => 'Запиши вправу двічі, і тут з’явиться крива сили.';

  @override
  String oneRmEst(String w) {
    return 'Оцін. 1ПМ: $w';
  }

  @override
  String get restDayShort => 'День відпочинку';

  @override
  String get restDay => 'День відпочинку, нічого не записано.';

  @override
  String get delete => 'Видалити';

  @override
  String get deleteEntry => 'Видалити цей запис?';

  @override
  String deleteEntryBody(String name) {
    return '«$name» буде видалено з цього дня, рекордів і графіків.';
  }

  @override
  String get bodyweightHistory => 'ІСТОРІЯ';

  @override
  String get exercisesCaps => 'ВПРАВИ';

  @override
  String get timeCaps => 'ЧАС';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n вправ у бібліотеці',
      one: '$n вправа в бібліотеці',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Пошук вправ';

  @override
  String get muscleFilter => 'М’ЯЗ';

  @override
  String get levelFilter => 'РІВЕНЬ';

  @override
  String get kindLabel => 'ТИП';

  @override
  String get kindStrength => 'Силові';

  @override
  String get kindCalisthenics => 'Калістеніка';

  @override
  String get kindCardio => 'Кардіо';

  @override
  String get kindStretch => 'Розтяжка';

  @override
  String get newExercise => 'НОВА ВПРАВА';

  @override
  String get exerciseName => 'Назва вправи';

  @override
  String get equipmentLabel => 'ОБЛАДНАННЯ';

  @override
  String get addExercise => 'ДОДАТИ ВПРАВУ';

  @override
  String get advanced => 'ПРОСУНУТИЙ';

  @override
  String get demoMedia => 'ДЕМО';

  @override
  String get addMedia => 'Додати медіа';

  @override
  String get mediaHint => 'Зображення, GIF або відео';

  @override
  String get changeMedia => 'Змінити';

  @override
  String get videoSelected => 'Відео вибрано';

  @override
  String get favouritesOnly => 'Обране';

  @override
  String get noFavouritesYet => 'Обраного ще немає';

  @override
  String get noFavouritesHint => 'Торкнися зірочки біля вправи, щоб зберегти її тут.';

  @override
  String get clearFilters => 'Очистити фільтри';

  @override
  String get quickAddAmount => 'Скільки ти з\'їв';

  @override
  String get homeCardsTitle => 'Картки на головній';

  @override
  String get homeCardsHint => 'Що увімкнеш, з’явиться на головній';

  @override
  String get homeCardFocus => 'Сьогодні';

  @override
  String get homeCardSteps => 'Кроки';

  @override
  String get homeCardWeek => 'Цей тиждень';

  @override
  String get homeCardRoutines => 'Програми';

  @override
  String get homeCardRecommended => 'Рекомендації';

  @override
  String get textSizeSetting => 'Розмір тексту';

  @override
  String get textSizeSmall => 'Малий';

  @override
  String get textSizeNormal => 'Звичайний';

  @override
  String get textSizeLarge => 'Великий';

  @override
  String get textSizeHint => 'Поверх розміру тексту телефона';

  @override
  String get calmMotionSetting => 'Менше анімацій';

  @override
  String get calmMotionHint => 'Екрани з’являються без ковзання';

  @override
  String get dishArchive => 'Архівувати';

  @override
  String get dishUnarchive => 'Відновити';

  @override
  String get dishArchivedToast => 'Страву заархівовано';

  @override
  String get filterShowLabel => 'Показати';

  @override
  String get noExercisesFound => 'Вправ не знайдено';

  @override
  String get noExercisesHint => 'Спробуй інший пошук або очисти фільтри.';

  @override
  String get personalRecord => 'ОСОБИСТИЙ РЕКОРД';

  @override
  String get history => 'ІСТОРІЯ';

  @override
  String get noHistory => 'Тренувань ще не записано. Виконуй цю вправу, щоб з’явилася історія.';

  @override
  String get notes => 'НОТАТКИ';

  @override
  String get notePlaceholder => 'Підказки, техніка, відчуття…';

  @override
  String notHere(String gear, String place) {
    return 'Немає $gear у $place';
  }

  @override
  String get notHereWhy => 'Заміни на те, що реально можеш використати сьогодні.';

  @override
  String get altHere => 'ЩО МОЖНА РОБИТИ ТУТ';

  @override
  String get places => 'МОЇ МІСЦЯ';

  @override
  String get placesHint =>
      'Вкажи обладнання в кожному місці, і бібліотека покаже лише те, що там можна виконати.';

  @override
  String get placeAll => 'Будь-де';

  @override
  String get placeNew => 'Нове місце';

  @override
  String get placeNamePlaceholder => 'Дім, зал, парк…';

  @override
  String get placeGearLabel => 'ДОСТУПНЕ ОБЛАДНАННЯ';

  @override
  String placeExercises(int n) {
    return '$n вправ тут';
  }

  @override
  String get placeEmptyTitle => 'Тренуйся де завгодно';

  @override
  String get placeEmptyBody =>
      'Місце, це список обладнання, яке там є. Обери одне для початку й відредагуй пізніше.';

  @override
  String get placeDeleteTitle => 'Видалити місце';

  @override
  String get placeDeleteBody => 'Видалиться лише місце, вправи й тренування залишаться.';

  @override
  String get placeGym => 'Спортзал';

  @override
  String get placeHome => 'Дім';

  @override
  String get placeOutdoors => 'Надворі';

  @override
  String get placeFilterLabel => 'МІСЦЕ';

  @override
  String get noGearOnly => 'Без обладнання';

  @override
  String placeActive(String name) {
    return 'Тренування в $name';
  }

  @override
  String get journal => 'ЩОДЕННИК';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n нотаток',
      one: '1 нотатка',
      zero: 'Немає нотаток',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Нотатка';

  @override
  String get noteKindPlan => 'План';

  @override
  String get noteKindDone => 'Успіх';

  @override
  String get noteKindPain => 'Дискомфорт';

  @override
  String get noteFilterAll => 'Усі';

  @override
  String get newNote => 'Нова нотатка';

  @override
  String get editNote => 'Редагувати нотатку';

  @override
  String get addNote => 'ДОДАТИ НОТАТКУ';

  @override
  String get noteEmptyTitle => 'Поки нічого не записано';

  @override
  String get noteEmptyBody =>
      'Підказки, плани на наступний раз, відчуття від тренування, за бажанням із фото чи відео.';

  @override
  String get noteNoneForExercise => 'Нотаток до цієї вправи ще немає.';

  @override
  String get noteKindLabel => 'ТИП';

  @override
  String get noteTextLabel => 'НОТАТКА';

  @override
  String get noteDateLabel => 'ДАТА';

  @override
  String get noteExerciseLabel => 'ВПРАВА';

  @override
  String get noteMediaLabel => 'ФОТО ТА ВІДЕО';

  @override
  String get noteGeneral => 'Без вправи';

  @override
  String get noteAttach => 'Прикріпити';

  @override
  String get noteRemoveMedia => 'Видалити вкладення';

  @override
  String get deleteNoteTitle => 'Видалити нотатку';

  @override
  String get deleteNoteBody => 'Нотатку й усі вкладення буде видалено назавжди.';

  @override
  String get noteToday => 'Сьогодні';

  @override
  String get noteYesterday => 'Вчора';

  @override
  String get noteAllNotes => 'Усі нотатки';

  @override
  String get noteCalendar => 'Календар';

  @override
  String get noteNoneOnDay => 'Цього дня нічого не записано';

  @override
  String get noteAddOnDay => 'Додати нотатку на цей день';

  @override
  String get notePrevMonth => 'Попередній місяць';

  @override
  String get noteNextMonth => 'Наступний місяць';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n нотаток цього місяця',
      one: '1 нотатка цього місяця',
      zero: 'Немає нотаток цього місяця',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'ВИМІРИ';

  @override
  String get measuresHint => 'Від шиї до литки, стеж за змінами тіла, а не лише за штангою.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n вимірів',
      one: '1 вимір',
      zero: 'Немає вимірів',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Ще не виміряно';

  @override
  String get measureHistory => 'ІСТОРІЯ';

  @override
  String get measureNeck => 'Шия';

  @override
  String get measureShoulders => 'Плечі';

  @override
  String get measureChest => 'Груди';

  @override
  String get measureArm => 'Рука';

  @override
  String get measureForearm => 'Передпліччя';

  @override
  String get measureWaist => 'Талія';

  @override
  String get measureHips => 'Стегна';

  @override
  String get measureThigh => 'Стегно';

  @override
  String get measureCalf => 'Литка';

  @override
  String get measureBodyfat => 'Жирова маса';

  @override
  String get timeline => 'ХРОНОЛОГІЯ';

  @override
  String get hidePhotos => 'Приховати фото';

  @override
  String get showPhotos => 'Показати фото';

  @override
  String get timelineHint => 'Та сама поза, те саме місце, те саме світло. За рік не повіриш.';

  @override
  String get timelineEmptyTitle => 'Перше фото запускає відстеження';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n фото',
      one: '1 фото',
      zero: 'Немає фото',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Спереду';

  @override
  String get poseSide => 'Збоку';

  @override
  String get poseBack => 'Ззаду';

  @override
  String get photoEvery => 'НАГАДАТИ';

  @override
  String photoEveryDays(int n) {
    return 'Кожні $n днів';
  }

  @override
  String get photoEveryOff => 'Ніколи';

  @override
  String get timelineEvery => 'ГРУПУВАТИ КОЖНІ';

  @override
  String get custom => 'Власне';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Наступне фото через $n днів',
      one: 'Наступне фото завтра',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Час для фото, зроби сьогодні';

  @override
  String get addTodayPhotos => 'ДОДАТИ СЬОГОДНІШНІ ФОТО';

  @override
  String posePhoto(String pose) {
    return 'Фото: $pose';
  }

  @override
  String get compare => 'ПОРІВНЯТИ';

  @override
  String get compareNeedTwo => 'Зніми ту саму позу у два різні дні, щоб порівняти їх тут.';

  @override
  String dayNumber(int n) {
    return 'День $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Різниця $n днів',
      one: 'Різниця 1 день',
      zero: 'Того ж дня',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Видалити цей день';

  @override
  String get deleteDayBody => 'Фото цього дня також буде видалено назавжди.';

  @override
  String get timelinePhotos => 'Фото';

  @override
  String get timelineBody => 'Карта м’язів';

  @override
  String get timelineBodyEmpty => 'Запиши тренування, і карта м’язів почне заповнюватися тут, без фото.';

  @override
  String get timelineBodyHint => 'Створено з твоїх підходів, нічого не завантажується.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренувань',
      one: '1 тренування',
      zero: 'Немає тренувань',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Фото прогресу';

  @override
  String get notifPhotoChannelWhy => 'Нагадування, коли час зробити наступне фото прогресу.';

  @override
  String get notifPhotoTitle => 'Час зробити фото прогресу';

  @override
  String notifPhotoBody(int n) {
    return '$n днів від попереднього фото. Та сама поза, те саме світло.';
  }

  @override
  String get share => 'ПОДІЛИТИСЯ';

  @override
  String get sharePick => 'Що хочеш показати?';

  @override
  String get shareStreak => 'Серія та регулярність';

  @override
  String get shareBody => 'Опрацьовані м’язи';

  @override
  String get shareCompare => 'До / після';

  @override
  String get shareHint =>
      'Картка створюється на телефоні. Нічого не залишає його, доки ти не вибереш, куди надіслати.';

  @override
  String get shareFailed => 'Не вдалося створити картку';

  @override
  String get shareWeekOf => 'ОСТАННІ 7 ДНІВ';

  @override
  String get shareStreakLabel => 'ДНІВ ПОСПІЛЬ';

  @override
  String get shareSessionsLabel => 'ТРЕНУВАННЯ';

  @override
  String get shareVolumeLabel => 'ОБСЯГ';

  @override
  String get restForExercise => 'ВІДПОЧИНОК ДЛЯ ЦІЄЇ ВПРАВИ';

  @override
  String get restUsingDefault => 'Використовується стандартний час';

  @override
  String get restCustom => 'Лише для цього';

  @override
  String get setType => 'ТИП ПІДХОДУ';

  @override
  String get setTypeNormal => 'Робочий';

  @override
  String get setTypeWarmup => 'Розминка';

  @override
  String get setTypeDrop => 'Дроп-сет';

  @override
  String get setTypeFailure => 'До відмови';

  @override
  String get addWarmup => 'РОЗМИНКА';

  @override
  String platesPerSide(String plates) {
    return 'На сторону: $plates';
  }

  @override
  String get howTo => 'ЯК ВИКОНУВАТИ';

  @override
  String get similar => 'СХОЖІ';

  @override
  String get primaryLabel => 'ОСНОВНИЙ';

  @override
  String get secondaryLabel => 'ДРУГОРЯДНИЙ';

  @override
  String get none => 'Немає';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n підходів', one: '$n підхід');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return 'обсяг $v';
  }

  @override
  String get weeklyPlan => 'ТИЖНЕВИЙ ПЛАН';

  @override
  String get yourRoutines => 'ТВОЇ ПРОГРАМИ';

  @override
  String get noRoutines => 'Програм ще немає. Створи одну й додай вправи.';

  @override
  String get newRoutine => 'НОВА ПРОГРАМА';

  @override
  String get routineName => 'Назва програми';

  @override
  String get schedule => 'РОЗКЛАД';

  @override
  String get addFromList => 'Додай вправи зі списку нижче.';

  @override
  String get addExercises => 'Додати вправи';

  @override
  String get deleteRoutine => 'Видалити цю програму?';

  @override
  String exercisesWithCount(int n) {
    return 'ВПРАВИ · $n';
  }

  @override
  String setDay(String day) {
    return 'ВСТАНОВИТИ $day';
  }

  @override
  String get newRoutineName => 'Нова програма';

  @override
  String get dragToReorder => 'Потягніть за ручку з крапками, щоб змінити порядок, у ньому ви тренуєтеся.';

  @override
  String reorderHandle(String name) {
    return 'Змінити порядок: $name';
  }

  @override
  String get removeFromRoutine => 'Видалити з програми';

  @override
  String get dropExercise => 'Прибрати цю вправу?';

  @override
  String dropExerciseBody(String name) {
    return '«$name» буде вилучено з тренування. Уже записані дані не втратяться.';
  }

  @override
  String get drop => 'Прибрати';

  @override
  String get resetData => 'Видалити всі мої дані';

  @override
  String get resetTitle => 'Видалити все?';

  @override
  String get resetBody =>
      'Тренування, рекорди, програми, нотатки та профіль. Це незворотно, спочатку експортуй резервну копію, якщо дані можуть знадобитися.';

  @override
  String get resetConfirm => 'Видалити все';

  @override
  String get resetDone => 'Усі дані видалено';

  @override
  String get support => 'ПІДТРИМКА';

  @override
  String get reportBug => 'Повідомити про помилку';

  @override
  String get requestFeature => 'Запропонувати функцію';

  @override
  String get starOnGithub => 'Поставити зірку на GitHub';

  @override
  String get buyCoffee => 'Пригостити мене кавою';

  @override
  String get cantOpenLink => 'Не вдалося відкрити посилання';

  @override
  String get theme => 'Тема';

  @override
  String get darkTheme => 'Темна';

  @override
  String get lightTheme => 'Світла';

  @override
  String get amoledTheme => 'Чорна AMOLED';

  @override
  String get editDuration => 'Тривалість тренування';

  @override
  String get sessionName => 'Назва тренування';

  @override
  String get nameWorkout => 'Назвати';

  @override
  String get sessionNameHint => 'напр. Ноги, Жими, Усе тіло';

  @override
  String get secondaryPickHint => 'Познач інші мʼязи, які працюють у цій вправі.';

  @override
  String get languageLabel => 'Мова';

  @override
  String get unitsLabel => 'Одиниці';

  @override
  String get restTimer => 'Таймер відпочинку';

  @override
  String get alarmBlockedTitle => 'Сповіщення вимкнено';

  @override
  String get alarmBlockedBody => 'Сигнал відпочинку не спрацює, коли екран заблоковано';

  @override
  String get alarmBlockedAction => 'УВІМКНУТИ';

  @override
  String get alarmSound => 'Звук сигналу';

  @override
  String get alarmDefaultName => 'За замовчуванням';

  @override
  String get alarmSoundHint => 'Використовуй власний звук, до 15 секунд';

  @override
  String get alarmChoose => 'Вибрати звук…';

  @override
  String get alarmPreview => 'Відтворити поточний звук';

  @override
  String get alarmReset => 'Відновити стандартний звук';

  @override
  String get alarmTooLong => 'Цей звук довший за 15 секунд';

  @override
  String get alarmInvalid => 'Не вдалося прочитати аудіофайл';

  @override
  String alarmChanged(String name) {
    return 'Звук сигналу встановлено на «$name»';
  }

  @override
  String get alarmChangedDefault => 'Відновлено стандартний звук';

  @override
  String get addActivityWidget => 'Додати віджет активності';

  @override
  String get addStatsWidget => 'Додати віджет статистики';

  @override
  String get pinUnsupported => 'Додай через меню віджетів лаунчера';

  @override
  String get background => 'Фон';

  @override
  String get bgNone => 'Немає';

  @override
  String get bgDots => 'Крапки';

  @override
  String get bgGrid => 'Сітка';

  @override
  String get exportCsv => 'Експорт тренувань (CSV)';

  @override
  String get exportBackup => 'Експорт резервної копії (ZIP)';

  @override
  String get importBackup => 'Імпорт резервної копії';

  @override
  String get importHint =>
      'Обери резервну копію .zip (або старий .json), експортовану з GymMane. Поточні дані, включно з медіа, буде замінено.';

  @override
  String get import => 'Імпортувати';

  @override
  String get chooseFile => 'Вибрати файл';

  @override
  String get importFromApp => 'Імпортувати з іншого застосунку';

  @override
  String get importUnknownFormat => 'У файлі мають бути стовпці дати, вправи, повторень і ваги';

  @override
  String get importZipNoWeights => 'У ZIP немає файлу з вагою';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n вимірів ваги імпортовано',
      one: '$n вимір ваги імпортовано',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Не вдалося прочитати файл';

  @override
  String get importUnitTitle => 'Які одиниці використовує цей файл?';

  @override
  String get importUnitBody => 'У цьому експорті не вказано одиницю ваги.';

  @override
  String get importNothing => 'Немає нових даних для імпорту';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренувань імпортовано',
      one: '$n тренування імпортовано',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'Про GymMane';

  @override
  String get yourProfile => 'ТВІЙ ПРОФІЛЬ';

  @override
  String get autofills => 'Автоматично заповнює калькулятори';

  @override
  String get onbUnitsWhy => 'Для ваги, замірів і відстаней. Це можна змінити будь-коли в Налаштуваннях.';

  @override
  String get nameLabel => 'ІМ’Я';

  @override
  String get sexLabel => 'СТАТЬ';

  @override
  String get macroProtein => 'БІЛОК';

  @override
  String get macroCarbs => 'ВУГЛЕВОДИ';

  @override
  String get macroFat => 'ЖИРИ';

  @override
  String get male => 'Чоловіча';

  @override
  String get female => 'Жіноча';

  @override
  String get ageLabel => 'ВІК';

  @override
  String get birthDate => 'Дата народження';

  @override
  String get heightLabel => 'ЗРІСТ';

  @override
  String get weightLabel => 'ВАГА';

  @override
  String get weeklyGoal => 'ТИЖНЕВА ЦІЛЬ';

  @override
  String get activityLabel => 'АКТИВНІСТЬ';

  @override
  String get addPhoto => 'Додати фото';

  @override
  String get removePhoto => 'Видалити фото';

  @override
  String get takePhoto => 'Зробити фото';

  @override
  String get chooseGallery => 'Вибрати з галереї';

  @override
  String get backupImported => 'Резервну копію імпортовано';

  @override
  String get backupFailed => 'Не вдалося прочитати резервну копію';

  @override
  String get nothingToExport => 'Поки немає чого експортувати, спочатку запиши тренування';

  @override
  String calculatorsCount(int n) {
    return '$n калькуляторів для тренувань';
  }

  @override
  String get result => 'РЕЗУЛЬТАТ';

  @override
  String get weightLifted => 'ПІДНЯТА ВАГА';

  @override
  String get repsPerformed => 'ВИКОНАНІ ПОВТОРЕННЯ';

  @override
  String get neck => 'ШИЯ';

  @override
  String get waist => 'ТАЛІЯ';

  @override
  String get hip => 'СТЕГНА (для жінок)';

  @override
  String get targetWeight => 'ЦІЛЬОВА ВАГА';

  @override
  String get workingWeight => 'РОБОЧА ВАГА';

  @override
  String get activityLevel => 'РІВЕНЬ АКТИВНОСТІ';

  @override
  String get barWeight => 'ВАГА ГРИФА';

  @override
  String get perSide => 'НА СТОРОНУ';

  @override
  String get justTheBar => 'Лише гриф.';

  @override
  String perSideCount(int n) {
    return '× $n на сторону';
  }

  @override
  String get toolNameRm => '1ПМ';

  @override
  String get toolNameBmi => 'ІМТ';

  @override
  String get toolNameCal => 'Калорії';

  @override
  String get toolNameBf => 'Жирова маса';

  @override
  String get toolNamePlate => 'Диски';

  @override
  String get toolNameWarmup => 'Розминка';

  @override
  String get toolTitleRm => 'Калькулятор 1ПМ';

  @override
  String get toolTitleBmi => 'Калькулятор ІМТ';

  @override
  String get toolTitleCal => 'Калорії та макроси';

  @override
  String get toolTitleBf => '% жиру';

  @override
  String get toolTitlePlate => 'Калькулятор дисків';

  @override
  String get toolTitleWarmup => 'Розминкові підходи';

  @override
  String get toolHintRm => 'Оцінений максимум на 1 повторення (формула Еплі)';

  @override
  String get toolHintCal => 'Оцінка добової норми для підтримання ваги';

  @override
  String get toolHintBf => 'Оцінка за методом ВМС США';

  @override
  String get toolHintPlate => 'Загальна вага штанги';

  @override
  String get toolHintWarmup => 'Цільова робоча вага';

  @override
  String get toolDescRm => 'Оцінений максимум на одне повторення';

  @override
  String get toolDescBmi => 'Індекс маси тіла';

  @override
  String get toolDescCal => 'Калорії та макронутрієнти';

  @override
  String get toolDescBf => 'Відсоток жиру в тілі';

  @override
  String get toolDescPlate => 'Калькулятор дисків';

  @override
  String get toolDescWarmup => 'Розминкові підходи з нарощуванням ваги';

  @override
  String get bmiUnderweight => 'Недостатня вага';

  @override
  String get bmiNormal => 'Нормальна вага';

  @override
  String get bmiOverweight => 'Надмірна вага';

  @override
  String get bmiObese => 'Ожиріння';

  @override
  String get actSedentary => 'Малорухливий';

  @override
  String get actLight => 'Легка';

  @override
  String get actActive => 'Активний';

  @override
  String get actModerate => 'Помірний';

  @override
  String get actSedentaryHint => 'Переважно сидяча робота й мало або зовсім немає тренувань';

  @override
  String get actLightHint => 'Ти тренуєшся 1–2 дні на тиждень';

  @override
  String get actModerateHint => 'Ти тренуєшся 3–5 днів на тиждень';

  @override
  String get actActiveHint => 'Ти тренуєшся 6–7 днів на тиждень або маєш фізично активну роботу';

  @override
  String activityFromWorkouts(String level) {
    return 'За даними тренувань: $level';
  }

  @override
  String get activityUse => 'Використати';

  @override
  String get muscleChest => 'Груди';

  @override
  String get muscleBack => 'Спина';

  @override
  String get muscleLowerBack => 'Поперек';

  @override
  String get muscleShoulders => 'Плечі';

  @override
  String get muscleBiceps => 'Біцепс';

  @override
  String get muscleTriceps => 'Трицепс';

  @override
  String get muscleForearm => 'Передпліччя';

  @override
  String get muscleTrapezius => 'Трапеції';

  @override
  String get muscleAbdomen => 'Прес';

  @override
  String get muscleObliques => 'Косі м’язи';

  @override
  String get muscleQuads => 'Квадрицепс';

  @override
  String get muscleHamstrings => 'Задня поверхня стегна';

  @override
  String get muscleGlutes => 'Сідниці';

  @override
  String get muscleCalves => 'Литки';

  @override
  String get mgChest => 'Груди';

  @override
  String get mgBack => 'Спина';

  @override
  String get mgLegs => 'Ноги';

  @override
  String get mgShoulders => 'Плечі';

  @override
  String get mgArms => 'Руки';

  @override
  String get mgCore => 'Кор';

  @override
  String get equipBarbell => 'Штанга';

  @override
  String get equipDumbbell => 'Гантеля';

  @override
  String get equipCable => 'Трос';

  @override
  String get equipMachine => 'Тренажер';

  @override
  String get equipBodyweight => 'Вага тіла';

  @override
  String get equipWeighted => 'З обтяженням';

  @override
  String get equipBand => 'Еспандер';

  @override
  String get equipKettlebell => 'Гиря';

  @override
  String get equipRings => 'Кільця';

  @override
  String get equipOther => 'Інше';

  @override
  String get diffBeginner => 'Початківець';

  @override
  String get diffAdvanced => 'Просунутий';

  @override
  String get diffIntermediate => 'Середній';

  @override
  String get about => 'ПРО ЗАСТОСУНОК';

  @override
  String version(String v) {
    return 'Версія $v';
  }

  @override
  String get freeForever => 'Безкоштовно назавжди';

  @override
  String get freeForeverWhy => 'Без підписки, без реклами, без платних обмежень.';

  @override
  String get fullyOffline => '100% офлайн';

  @override
  String get fullyOfflineWhy => 'Без облікового запису й серверів. Тренування ніколи не залишають телефон.';

  @override
  String get yoursToTake => 'Твої дані належать тобі';

  @override
  String get yoursToTakeWhy => 'Експортуй у CSV будь-коли й видаляй усе однією дією.';

  @override
  String get whatsInside => 'ЩО ВСЕРЕДИНІ';

  @override
  String exercisesInside(int n) {
    return '$n вправ';
  }

  @override
  String get exercisesInsideWhy => 'Кожна має анімацію та покрокові інструкції.';

  @override
  String get calculatorsInside => '12 калькуляторів';

  @override
  String get calculatorsInsideWhy =>
      '1ПМ, диски, ІМТ, калорії, жир, FFMI, розминка, вага за RPE і бали сили DOTS та Wilks, усе базується на опублікованих формулах.';

  @override
  String get mathInside => 'Прозорі розрахунки';

  @override
  String get mathInsideWhy =>
      'Обсяг, рекорди й підходи розраховуються з твоїх даних. Нічого просто для краси.';

  @override
  String get aboutToolsTitle => 'Калькулятори з поясненням формул';

  @override
  String get aboutToolsWhy =>
      '1ПМ, диски для штанги, калорії, відсоток жиру в організмі, білок, вода та інше — для кожного показника наведено формулу розрахунку.';

  @override
  String get aboutContact => 'Контакти й підтримка';

  @override
  String get writeToMe => 'Написати мені';

  @override
  String get streakCaps => 'СЕРІЯ';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'днів', one: 'день');
    return '$_temp0';
  }

  @override
  String get reset => 'СКИНУТИ';

  @override
  String get welcomeKicker => 'ЛАСКАВО ПРОСИМО ДО';

  @override
  String get welcomeBlurb => 'Усе залишається на телефоні. Без облікового запису, без інтернету, без оплати.';

  @override
  String get welcomeStart => 'ПОЧАТИ';

  @override
  String onbStep(int i, int n) {
    return 'КРОК $i З $n';
  }

  @override
  String get onbNameTitle => 'Як до тебе звертатися?';

  @override
  String get onbNameHint => 'Твоє ім’я';

  @override
  String get onbPhotoAdd => 'Додати фото';

  @override
  String get onbPhotoChange => 'Змінити фото';

  @override
  String get onbPhotoTitle => 'Додай обличчя до профілю';

  @override
  String get onbPhotoWhy =>
      'Необов’язково. Фото лишається на телефоні, його можна змінити в профілі будь-коли.';

  @override
  String get onbPhotoLater => 'ПІЗНІШЕ';

  @override
  String get onbNameWhy => 'Використовується лише для привітання. Ніколи не залишає телефон.';

  @override
  String get onbBodyTitle => 'Кілька даних';

  @override
  String get onbBodyWhy =>
      'Вони використовуються в калькуляторах. Їх можна змінити в Налаштуваннях будь-коли.';

  @override
  String get onbGoalTitle => 'Як часто ти тренуєшся?';

  @override
  String get onbGoalWhy => 'Встановлює тижневу ціль. Будь реалістичним, не надто амбітним.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренувань на тиждень',
      one: '$n тренування на тиждень',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Кілограми чи фунти?';

  @override
  String get next => 'ДАЛІ';

  @override
  String get back => 'НАЗАД';

  @override
  String get skip2 => 'Пропустити';

  @override
  String get madeWithLoveBy => 'ЗРОБЛЕНО З ЛЮБОВ’Ю';

  @override
  String get sourceCode => 'ВИХІДНИЙ КОД';

  @override
  String get suggested => 'РЕКОМЕНДОВАНО';

  @override
  String get results => 'РЕЗУЛЬТАТИ';

  @override
  String get noMatches => 'Жодна вправа не відповідає пошуку.';

  @override
  String get tapToEdit => 'Торкнися олівця, щоб виправити запис, або кошика, щоб видалити.';

  @override
  String get editEntry => 'Редагувати';

  @override
  String get editEntryHint => 'Виправ повторення або вагу будь-якого підходу.';

  @override
  String get removeSet => 'Видалити підхід';

  @override
  String get continueWorkout => 'ПРОДОВЖИТИ';

  @override
  String get continueWorkoutBody =>
      'Тренування продовжиться з уже позначеними підходами. Після повторного завершення воно збережеться з початковою датою.';

  @override
  String get addBodyWidget => 'Додати віджет карти м’язів';

  @override
  String get repsOnly => 'Лише повторення';

  @override
  String get repsOnlyHint => 'Записувати цю вправу без ваги.';

  @override
  String get eachSide => 'Кожна сторона';

  @override
  String get eachSideHint => 'Таймер іде на кожну сторону, відпочинок починається після обох.';

  @override
  String get useDefaultArt => 'Повернути стандартну ілюстрацію';

  @override
  String daysShort(int n) {
    return '$n д';
  }

  @override
  String get focusCard => 'Фокус на сьогодні';

  @override
  String get autoAdvance => 'Автоматично переходити далі';

  @override
  String get keepScreenOn => 'Не вимикати екран під час тренування';

  @override
  String get hrStrapSetting => 'Пульсометр';

  @override
  String get hrStrapHint => 'Нагрудний ремінь або годинник, що передає дані про пульс через Bluetooth';

  @override
  String get hrStrapConnect => 'Під’єднати';

  @override
  String get hrStrapForgetTitle => 'Від’єднати цей пульсометр?';

  @override
  String get hrStrapForgetBody => 'GymMane більше не зчитуватиме його показники пульсу під час тренувань.';

  @override
  String get hrStrapForget => 'Від’єднати';

  @override
  String get lockWorkout => 'Заблокувати екран';

  @override
  String get unlockWorkout => 'Розблокувати';

  @override
  String get holdToUnlock => 'Утримуйте, щоб розблокувати';

  @override
  String get liveChannel => 'Тренування триває';

  @override
  String get liveChannelWhy => 'Показує поточну вправу, підхід і таймер відпочинку під час тренування';

  @override
  String liveSet(int n, int total) {
    return 'Підхід $n з $total';
  }

  @override
  String get liveResting => 'Відпочинок';

  @override
  String get liveAllDone => 'Усі підходи виконано';

  @override
  String get autoAdvanceHint => 'Переходить далі після останнього підходу';

  @override
  String get placePlates => 'Диски та гриф';

  @override
  String get platesAll => 'Усе доступно';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n розмірів', one: '$n розмір');
    return '$_temp0';
  }

  @override
  String get platePairs => 'ПАРИ';

  @override
  String plateAchievable(String w) {
    return 'Найближча доступна вага: $w';
  }

  @override
  String get autoWarmup => 'Починати з розминкових підходів';

  @override
  String get autoWarmupHint => 'Додає розминкові підходи при відкритті тренування.';

  @override
  String get trainReminder => 'Нагадування про тренування';

  @override
  String get trainReminderHint => 'Нагадування в цей час лише в дні, коли заплановано програму.';

  @override
  String get reminderExactTime => 'Точний час';

  @override
  String get toastSoundSetting => 'Звук сповіщень';

  @override
  String get toastSoundHint => 'Мʼякий звук при кожному сповіщенні';

  @override
  String get notifTrainChannel => 'Нагадування про тренування';

  @override
  String get notifTrainChannelWhy => 'Нагадування тренуватися у заплановані дні.';

  @override
  String get notifTrainTitle => 'Час тренуватися';

  @override
  String get notifTrainBody => 'Твоя програма чекає.';

  @override
  String get planIntro => 'Склади мені програму тренувань, використовуючи лише вправи з цього списку.';

  @override
  String get planFormat => 'Відповідай лише у JSON, у такому форматі:';

  @override
  String get planNothing => 'Жодна вправа з файлу не відповідає бібліотеці';

  @override
  String get planFailed => 'Цей файл не є програмою, яку GymMane може прочитати';

  @override
  String get routineGroup => 'Група';

  @override
  String get newGroup => 'Нова група';

  @override
  String get noGroup => 'Без групи';

  @override
  String get groupNameHint => 'Push / Pull / Ноги, 5×5…';

  @override
  String get filters => 'Фільтри';

  @override
  String get setsPlannedHint =>
      'Обери кількість підходів для кожної вправи. Тренування відкриється вже підготовленим.';

  @override
  String get nextTime => 'НАСТУПНОГО РАЗУ';

  @override
  String get nextHold => 'залишай ту саму вагу, доки не виконаєш усі повторення';

  @override
  String get bgPhoto => 'Твоє фото';

  @override
  String get bgPhotoPick => 'Вибрати фото';

  @override
  String get bgPhotoChange => 'Змінити фото';

  @override
  String get bgPhotoRemove => 'Видалити фото';

  @override
  String get bgDim => 'ЗАТЕМНЕННЯ';

  @override
  String get dimSoft => 'Легке';

  @override
  String get dimMedium => 'Середнє';

  @override
  String get dimStrong => 'Сильне';

  @override
  String get bgPhotoHint => 'Фото відображається за всім інтерфейсом і затемнюється для читабельності.';

  @override
  String get reminderSmart => 'Розумне';

  @override
  String get reminderFixed => 'Фіксований час';

  @override
  String get reminderSmartHint =>
      'Використовує дні й час, коли ти реально тренуєшся, і мовчить, якщо цього дня тренування вже було.';

  @override
  String get reminderSmartEmpty => 'Запиши ще кілька тренувань, щоб застосунок вивчив звички.';

  @override
  String habitFocus(String day) {
    return 'що ти зазвичай тренуєш у $day';
  }

  @override
  String get duplicateRoutine => 'Дублювати програму';

  @override
  String copySuffix(String name) {
    return '$name (копія)';
  }

  @override
  String get saveAsRoutine => 'ЗБЕРЕГТИ ЯК ПРОГРАМУ';

  @override
  String get savedAsRoutine => 'Збережено як програму';

  @override
  String get templates => 'Готові програми';

  @override
  String get templatesHint => 'Класичні програми, складені з твоєї бібліотеки. Потім можна змінити все.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n програм додано',
      one: '$n програму додано',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Три тренування на все тіло на тиждень. Чудово для початку.';

  @override
  String get tplPpl => 'Push, pull і ноги. Три або шість днів на тиждень.';

  @override
  String get tplArnold => 'Груди й спина, плечі й руки, ноги. Класичний шестиденний спліт.';

  @override
  String get tplUpperlower => 'Верх і низ тіла, чотири дні на тиждень.';

  @override
  String get tplStronglifts => 'Два тренування, що чергуються, по п’ять підходів по п’ять.';

  @override
  String get tplStartingstrength => 'Присідання на кожному тренуванні, два тренування чергуються.';

  @override
  String get tplHome => 'Нічого, крім турніка й підлоги.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n днів', one: '$n день');
    return '$_temp0';
  }

  @override
  String get logRpe => 'Записувати зусилля (RPE)';

  @override
  String get rpeHint => '10 = більше жодного повторення; 8 = приблизно два повторення в запасі.';

  @override
  String get superset => 'Суперсет';

  @override
  String get supersetLink => 'Поєднати з наступною';

  @override
  String get supersetUnlink => 'Від’єднати від наступної';

  @override
  String get supersetHint => 'Без відпочинку між поєднаними вправами, одразу переходиш до наступної.';

  @override
  String get jumpSet => 'Стрибковий сет';

  @override
  String get jumpSetHint => 'Відпочивай і після кожної пов\'язаної вправи, потім переходь до наступної.';

  @override
  String get jumpSetLink => 'Зробити стрибковим сетом';

  @override
  String get aiRoutine => 'Програма з ШІ';

  @override
  String get aiIntro =>
      'GymMane ніколи напряму не зв’язується зі ШІ. Ти експортуєш список вправ, вставляєш його в асистент, яким уже користуєшся, а потім імпортуєш відповідь. Нічого саме не залишає телефон.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n назв не було в бібліотеці',
      one: '1 назви не було в бібліотеці',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv => 'Будь-який інший CSV з датою, вправою, повтореннями та вагою';

  @override
  String get importAppsHint =>
      'Імпортовані тренування додаються до наявних. Жодні дані не замінюються, а тренування, які ти вже імпортував, пропускаються.';

  @override
  String get importAskApp => 'Потрібен інший застосунок? Попроси додати його';

  @override
  String get awardFirstStepName => 'Перший крок';

  @override
  String get awardFirstStepLine => 'Ласкаво просимо до GymMane. Ця нагорода, подарунок.';

  @override
  String get awardFirstWorkoutName => 'Перше тренування';

  @override
  String get awardFirstWorkoutLine => 'Перше записано. Воно найважче.';

  @override
  String get awardFirstRoutineName => 'Перша програма';

  @override
  String get awardFirstRoutineLine => 'Тепер у тебе є план, до якого можна повертатися.';

  @override
  String get awardFirstRecordName => 'Перший рекорд';

  @override
  String get awardFirstRecordLine => 'Ти покращив свій найкращий результат у вправі.';

  @override
  String get awardStreak3Name => 'Три поспіль';

  @override
  String get awardStreak3Line => 'Три дні поспіль. Так усе починається.';

  @override
  String get awardTonne1Name => 'Одна тонна';

  @override
  String get awardTonne1Line => 'Загалом тисячу кілограмів піднято за підходи.';

  @override
  String get awardSets100Name => 'Сто підходів';

  @override
  String get awardSets100Line => 'Сто виконаних підходів, один за одним.';

  @override
  String get awardHours10Name => 'Десять годин';

  @override
  String get awardHours10Line => 'Десять годин тренувань на рахунку.';

  @override
  String get awardWorkouts50Name => 'П’ятдесят тренувань';

  @override
  String get awardWorkouts50Line => 'П’ятдесят тренувань позаду.';

  @override
  String get awardHours50Name => 'П’ятдесят годин';

  @override
  String get awardHours50Line => 'П’ятдесят годин тренувань.';

  @override
  String get awardsTitle => 'Медалі';

  @override
  String get yearTitle => 'Твій рік';

  @override
  String get yearBestMonth => 'Найкращий місяць';

  @override
  String get yearMonths => 'місяців';

  @override
  String get awardSpinHint => 'Проведи по медалі, щоб повернути її';

  @override
  String get awardUnlocked => 'Відкрито нове досягнення';

  @override
  String get awardNice => 'Круто!';

  @override
  String get awardSaveImage => 'Зберегти зображення';

  @override
  String get awardSaved => 'Збережено в галереї';

  @override
  String get awardStreak7Name => 'Сім днів';

  @override
  String get awardStreak7Line => 'Цілий тиждень без пропусків.';

  @override
  String get awardStreak30Name => 'Тридцять днів';

  @override
  String get awardStreak30Line => 'Місяць поспіль. Тепер це звичка.';

  @override
  String get awardWorkouts100Name => 'Сто тренувань';

  @override
  String get awardWorkouts100Line => 'Сто тренувань записано від початку до кінця.';

  @override
  String get awardTonnes100Name => 'Сто тонн';

  @override
  String get awardTonnes100Line => 'Усе, що ти підняв, сягнуло 100 000 кг.';

  @override
  String get awardSets1000Name => 'Тисяча підходів';

  @override
  String get awardSets1000Line => 'Підхід за підходом, аж до тисячі.';

  @override
  String get profile => 'Профіль';

  @override
  String get editProfile => 'Редагувати профіль';

  @override
  String get pickBadge => 'Значок';

  @override
  String get statWorkouts => 'Тренування';

  @override
  String get statTrained => 'Тренування';

  @override
  String get statSets => 'Підходи';

  @override
  String get statLifted => 'Піднято';

  @override
  String get statStreak => 'Серія';

  @override
  String get statDays => 'днів';

  @override
  String get unitHours => 'год';

  @override
  String get unitDays => 'дні';

  @override
  String get snapshots => 'Фото';

  @override
  String get snapNow => 'Зробити зараз';

  @override
  String get addCover => 'Додати обкладинку';

  @override
  String get addTodayWidget => 'Сьогоднішнє тренування виконано чи ні';

  @override
  String get photosCard => 'Твої фото';

  @override
  String get handleLabel => 'Ім’я користувача';

  @override
  String get setupTitle => 'Заповни ці дані, і решта сторінки заповниться автоматично';

  @override
  String get setupHint => 'Усі цифри тут беруться з твоїх записів. Нічого нікуди не надсилається.';

  @override
  String get setupWorkout => 'Запиши перше тренування';

  @override
  String get setupWeight => 'Запиши вагу тіла';

  @override
  String get setupMeasures => 'Зніми мірки тіла';

  @override
  String get setupPhoto => 'Зроби перше фото прогресу';

  @override
  String get progressTitle => 'Прогрес';

  @override
  String get tileVolume30 => 'Обсяг · 30 д';

  @override
  String get tileAddWeight => 'Додати своє';

  @override
  String get heatToneTitle => 'Колір теплової карти';

  @override
  String get heatToneHint => 'Змінює лише колір сітки й тіла.';

  @override
  String get thisWeekTitle => 'Цей тиждень';

  @override
  String get momentsEmptyTitle => 'Тут поки нічого немає';

  @override
  String get deletePhotoTitle => 'Видалити це фото?';

  @override
  String get deletePhotoBody => 'Його буде видалено назавжди.';

  @override
  String get awardsEarned => 'Здобуто';

  @override
  String get awardsLocked => 'Заблоковано';

  @override
  String get awardStreak100Name => 'Сто днів';

  @override
  String get awardWorkouts10Name => 'Десять тренувань';

  @override
  String get awardWorkouts10Line => 'Перші десять, ті, що змінюють усе.';

  @override
  String get awardWorkouts365Name => 'Триста шістдесят п’ять';

  @override
  String get awardWorkouts365Line => 'По тренуванню на кожен день року, записаному одне за одним.';

  @override
  String get awardFood1Name => 'Перший шматочок';

  @override
  String get awardFood1Line => 'Ти записав свій перший прийом їжі.';

  @override
  String get awardFood7Name => 'Тиждень на тарілці';

  @override
  String get awardFood7Line => 'Ти записував прийоми їжі протягом 7 різних днів.';

  @override
  String get awardWater30Name => 'Водний баланс';

  @override
  String get awardWater30Line => 'Ти записував споживання води протягом 30 різних днів.';

  @override
  String get awardFood30Name => 'Звичка харчування';

  @override
  String get awardFood30Line => 'Ти записував прийоми їжі протягом 30 різних днів.';

  @override
  String get awardFood100Name => 'Майстер живлення';

  @override
  String get awardFood100Line => 'Ти записував прийоми їжі протягом 100 днів.';

  @override
  String get awardKm5Name => 'Перші 5 км';

  @override
  String get awardKm5Line => 'Загалом подолано 5 кілометрів кардіотренувань.';

  @override
  String get awardKm21Name => 'Півмарафон';

  @override
  String get awardKm21Line => 'Загалом подолано 21 кілометр.';

  @override
  String get awardKm42Name => 'Марафон';

  @override
  String get awardKm42Line => 'Крок за кроком подолано повну марафонську дистанцію.';

  @override
  String get awardKm100Name => 'Сотня кілометрів';

  @override
  String get awardKm100Line => 'Подолано 100 кілометрів.';

  @override
  String get awardKm250Name => 'Довгий шлях';

  @override
  String get awardKm250Line => 'Подолано 250 кілометрів.';

  @override
  String get awardStreak365Name => 'Цілий рік';

  @override
  String get awardStreak365Line => 'Серія тривалістю 365 днів. До такого результату доходять одиниці.';

  @override
  String get awardWorkouts500Name => 'П’ятсот';

  @override
  String get awardWorkouts500Line => 'Записано 500 тренувань.';

  @override
  String get awardWorkouts1000Name => 'Тисяча тренувань';

  @override
  String get awardWorkouts1000Line => 'Тисяча тренувань. Спорт став частиною життя.';

  @override
  String get awardTonnes1000Name => 'Тисяча тонн';

  @override
  String get awardTonnes1000Line => 'За всі підходи сумарно піднято мільйон кілограмів.';

  @override
  String get awardHours500Name => '500 годин';

  @override
  String get awardHours500Line => 'Накопичено 500 годин тренувань.';

  @override
  String get awardRecords100Name => 'Мисливець за рекордами';

  @override
  String get awardRecords100Line => 'Встановлено 100 особистих рекордів.';

  @override
  String get awardHeavyDayName => 'Важкий день';

  @override
  String get awardHeavyDayLine => 'За одне тренування переміщено вагу загалом 10 тонн.';

  @override
  String get awardEarlyBirdName => 'Рання пташка';

  @override
  String get awardEarlyBirdLine => '25 тренувань розпочато до 7:00.';

  @override
  String get awardExercises75Name => 'Дослідник';

  @override
  String get awardExercises75Line => 'Виконано 75 різних вправ.';

  @override
  String get awardSets10000Name => 'Десять тисяч';

  @override
  String get awardSets10000Line => 'Виконано 10 000 підходів — один за одним.';

  @override
  String get awardWinterName => 'Winter edition';

  @override
  String get awardWinterLine => 'Five workouts between 20 December and 6 January. Only while winter lasts.';

  @override
  String get festiveSetting => 'Christmas';

  @override
  String get festiveSettingHint => 'Snow, a hat and lights until 6 January';

  @override
  String get festiveEve => 'Christmas Eve';

  @override
  String get festiveChristmas => 'Christmas Day';

  @override
  String get festiveNewYearsEve => 'New Year\'s Eve';

  @override
  String get festiveNewYear => 'New Year\'s Day';

  @override
  String get festiveKings => 'Epiphany';

  @override
  String yearCardTitle(String year) {
    return 'Your $year';
  }

  @override
  String get awardTonnes10Name => 'Десять тонн';

  @override
  String get awardTonnes10Line => 'Десять тисяч кілограмів пройшли через твої руки.';

  @override
  String get awardHours100Name => 'Сто годин';

  @override
  String get awardHours100Line => 'Сто годин під штангою, з увімкненим таймером.';

  @override
  String awardWonOn(String date) {
    return 'Здобуто $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Золотий',
      'blue': 'Синій',
      'green': 'Зелений',
      'other': 'Значок',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'З $date';
  }

  @override
  String levelShort(int n) {
    return 'Рівень $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренувань до рівня $next',
      one: '1 тренування до рівня $next',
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
      'ember': 'Жар',
      'green': 'Зелений',
      'blue': 'Синій',
      'mono': 'Сірий',
      'other': 'Колір',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n підходів';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n з $goal цього тижня';
  }

  @override
  String momentCount(int n) {
    return '$n фото';
  }

  @override
  String photosSelected(int n) {
    return 'Вибрано: $n';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'Видалити фото ($n)?';
  }

  @override
  String get momentsEmptyHint =>
      'Сфотографуй зал, дошку, зібрану штангу, усе, що хочеш запам’ятати. Фото залишаються на телефоні й видимі лише тобі.';

  @override
  String get awardStreak100Line => 'Сто днів поспіль. Це вже не мотивація, а звичка.';

  @override
  String get coverLabel => 'ОБКЛАДИНКА';

  @override
  String get removeCover => 'Видалити обкладинку';

  @override
  String get startTitle => 'Почати тренування';

  @override
  String get logTitle => 'Записати тренування';

  @override
  String get logHint => 'Без таймера, просто вкажи, що зробив.';

  @override
  String get orStartFrom => 'Або почати з';

  @override
  String get pickExercisesOption => 'Вибрати вправи';

  @override
  String get chooseFocusOption => 'Вибрати фокус';

  @override
  String get plannedRoutine => 'ЗАПЛАНОВАНО';

  @override
  String get logWorkoutAction => 'ЗАПИСАТИ ТРЕНУВАННЯ';

  @override
  String get logging => 'ЗАПИС';

  @override
  String get placesLabel => 'Мої місця';

  @override
  String get undo => 'Скасувати';

  @override
  String get deleteSet => 'Видалити підхід';

  @override
  String get setDeleted => 'Підхід видалено';

  @override
  String get removeWarmup => 'Прибрати розминку';

  @override
  String get addWeightAction => 'Додати вагу';

  @override
  String get workoutOverview => 'Це тренування';

  @override
  String get allExercisesShort => 'Усі';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total підходів';
  }

  @override
  String get nowLabel => 'Зараз';

  @override
  String get deleteWorkout => 'Видалити тренування';

  @override
  String get deleteWorkoutBody => 'Це тренування і всі його підходи буде видалено з історії.';

  @override
  String get themeAuto => 'Авто';

  @override
  String get themeAutoHint => 'Як у телефоні';

  @override
  String get demoSizeTitle => 'Демо вправи під час тренування';

  @override
  String get demoLarge => 'Велике';

  @override
  String get demoSmall => 'Мале';

  @override
  String get demoOff => 'Приховане';

  @override
  String get demoLoopTitle => 'Анімація демо';

  @override
  String get demoLoopAlways => 'По колу';

  @override
  String get demoLoopShort => '10 секунд';

  @override
  String get demoLoopHint =>
      'Рухається близько 10 секунд і зупиняється у вихідній позі. Торкніться демо, щоб переглянути знову.';

  @override
  String get alarmStyleTitle => 'Коли закінчиться відпочинок';

  @override
  String get alarmStyleLoud => 'Завжди дзвонити';

  @override
  String get alarmStyleQuiet => 'Враховувати беззвучний режим';

  @override
  String get alarmStyleVibrate => 'Лише вібрація';

  @override
  String get alarmStyleHint =>
      '«Завжди дзвонити» використовує гучність будильника навіть у беззвучному режимі. «Враховувати беззвучний режим» використовує гучність сповіщень і лише вібрує, коли звук вимкнено.';

  @override
  String get suggestedPicks => 'Рекомендовано для вас';

  @override
  String get moreOptions => 'Більше варіантів';

  @override
  String get suggestInWorkouts => 'Пропонувати у швидких тренуваннях';

  @override
  String get suggestInWorkoutsHint => 'Вимкнене не потрапить у пропозиції. Додати вручну все одно можна.';

  @override
  String get onbPlaceTitle => 'Де ви тренуєтеся?';

  @override
  String get onbPlaceWhy =>
      'Познач усі місця, де тренуєшся. Пропонуватимемо лише те, що можна зробити в кожному.';

  @override
  String get onbPlaceGear => 'Що у вас там є?';

  @override
  String distanceCol(String unit) {
    return 'ДИСТАНЦІЯ ($unit)';
  }

  @override
  String get timeCol => 'ЧАС';

  @override
  String get timePerSideCol => 'ЧАС / СТОРОНА';

  @override
  String get timeMinutesTitle => 'Час (хвилини)';

  @override
  String get timeSecondsTitle => 'Час (секунди)';

  @override
  String distanceTitle(String unit) {
    return 'Дистанція ($unit)';
  }

  @override
  String get holdLabel => 'Утримання';

  @override
  String get stopLabel => 'Стоп';

  @override
  String startHold(String time) {
    return 'Старт · $time';
  }

  @override
  String get exerciseTypeLabel => 'Записувати за';

  @override
  String get typeReps => 'Повтори й вага';

  @override
  String get typeTime => 'Час';

  @override
  String get typeCardio => 'Дистанція й час';

  @override
  String get exerciseTypeHint =>
      'Кардіо, як біг чи плавання, записує дистанцію й час. Статичні вправи, як планка, записують час.';

  @override
  String get howToLabel => 'Як виконувати (необов\'язково)';

  @override
  String get howToHint => 'Один крок на рядок';

  @override
  String get editExercise => 'Редагувати вправу';

  @override
  String get saveChanges => 'Зберегти зміни';

  @override
  String get noStepsYet => 'Кроків ще немає. Запишіть свої, щоб пам\'ятати, як ви це робите.';

  @override
  String get addSteps => 'Записати кроки';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo => 'Звичайний підхід. Враховується в обсязі та рекордах.';

  @override
  String get setTypeWarmupInfo => 'Легкі підходи для розминки. Не враховуються в обсязі та рекордах.';

  @override
  String get setTypeDropInfo => 'Одразу після підходу зменште вагу й продовжуйте без відпочинку.';

  @override
  String get setTypeFailureInfo =>
      'Продовжуйте, доки не зможете зробити ще одне чисте повторення. Записуйте, скільки зробили насправді.';

  @override
  String get setTypeRestPauseInfo => 'Відпочиньте 10–20 секунд після підходу й вичавіть ще кілька повторень.';

  @override
  String get planFormatNotes =>
      'Використовуйте назви вправ точно як у списку. \"sets\", \"reps\", \"weight\" (у вказаній одиниці), \"rest\" у секундах і \"days\", необов\'язкові. \"superset\": true поєднує вправу з наступною. Для кількох тижнів згрупуйте програми всередині \"weeks\", як у другому прикладі.';

  @override
  String get planSets => 'Спланувати підходи';

  @override
  String get planSetsHint =>
      'Виберіть тип, повтори й вагу кожного підходу. Залиште вагу на Авто, щоб почати з останнього тренування.';

  @override
  String get planHintReps =>
      'Обери тип і кількість повторень кожного підходу. «Авто» бере дані минулого тренування.';

  @override
  String get planHintTime => 'Обери тип і час кожного підходу. «Авто» бере дані минулого тренування.';

  @override
  String get planHintTimeWeight =>
      'Обери тип, час і вагу кожного підходу. «Авто» бере дані минулого тренування.';

  @override
  String get planHintCardio => 'Обери дистанцію і час кожного підходу. «Авто» бере дані минулого тренування.';

  @override
  String get timeOnly => 'Лише час';

  @override
  String get autoValue => 'Авто';

  @override
  String get clearPlan => 'Очистити план';

  @override
  String get shareRoutine => 'Поділитися програмою';

  @override
  String get shareWeek => 'Поділитися моїм тижнем';

  @override
  String get shareWeekHint => 'Усі ваші програми й день кожної.';

  @override
  String shareMessage(String name) {
    return '$name, відкрийте файл у GymMane, щоб додати.';
  }

  @override
  String get importRoutines => 'Імпортувати програми';

  @override
  String get importPasteHint => 'Вставте програму сюди: поширену з GymMane, відповідь ШІ, JSON або CSV.';

  @override
  String get pasteAction => 'Вставити';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n програм',
      few: '$n програми',
      one: '1 програма',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Також використати її тижневий розклад';

  @override
  String get useTheirScheduleHint => 'Дні з неї замінять те, що ви запланували на ці дні.';

  @override
  String get addToMyRoutines => 'Додати до моїх програм';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Додано $n програм',
      few: 'Додано $n програми',
      one: 'Додано 1 програму',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Тут немає нічого, що GymMane може імпортувати';

  @override
  String get aiStepCopy => 'Скопіюйте запит. У ньому ваш список вправ і формат, який читає GymMane.';

  @override
  String get aiStepAsk =>
      'Вставте його в будь-який ШІ й скажіть, чого хочете: днів на тиждень, мета, скільки тижнів.';

  @override
  String get aiStepPaste => 'Вставте відповідь нижче й імпортуйте. Файл не потрібен.';

  @override
  String get copyForAi => 'Копіювати для ШІ';

  @override
  String get copiedDone => 'Скопійовано';

  @override
  String get aiPasteHint => 'Вставте сюди відповідь ШІ';

  @override
  String get importAction => 'Імпортувати';

  @override
  String get showFormat => 'Переглянути формат';

  @override
  String get shareAsFile => 'Поділитися файлом';

  @override
  String get recoveryTab => 'Відновлення';

  @override
  String recoveryOverall(int pct) {
    return 'Тіло відновлене на $pct%';
  }

  @override
  String get recoveryAllFresh => 'Усе відновлено. Гарний день, щоб тренувати будь-що.';

  @override
  String recoveryStill(String muscles) {
    return 'Ще відновлюється: $muscles';
  }

  @override
  String get recoveryTired => 'Втома';

  @override
  String get recoveryFresh => 'Свіжий';

  @override
  String get recoveryHint =>
      'Торкніться м\'яза, щоб побачити, наскільки він відновився. Нещодавні підходи важать більше, а важчі (за RPE), ще більше.';

  @override
  String recoveryPct(int pct) {
    return 'Відновлено на $pct%';
  }

  @override
  String readyInHours(int h) {
    return 'готово за ~$h год';
  }

  @override
  String get tplAbcd => 'Чотири дні: груди й трицепс, спина й біцепс, ноги, плечі й прес.';

  @override
  String get tplAbcde => 'П\'ять днів, одна група на день: груди, спина, ноги, плечі, руки.';

  @override
  String get elapsedCaps => 'МИНУЛО';

  @override
  String get tapToChange => 'Торкніться, щоб змінити';

  @override
  String get swipeToSkipHint => 'Змахніть таймер убік, щоб пропустити відпочинок.';

  @override
  String get screenLocked => 'Екран заблоковано';

  @override
  String get lockedHint => 'Утримуйте відбиток угорі, щоб розблокувати';

  @override
  String get liveDoneSet => 'Підхід виконано';

  @override
  String get liveSkipRest => 'Пропустити відпочинок';

  @override
  String get livePause => 'Пауза';

  @override
  String get liveResume => 'Продовжити';

  @override
  String get liveNext => 'Далі';

  @override
  String liveUpNext(String name) {
    return 'Далі: $name';
  }

  @override
  String get stickerOpen => 'Поділитися на фото';

  @override
  String get stickerNoPhoto => 'Без фото';

  @override
  String get stickerWorkout => 'Тренування';

  @override
  String get stickerStreak => 'Серія';

  @override
  String get stickerDate => 'Дата';

  @override
  String get stickerHint => 'Перетягніть, щоб перемістити, зведіть пальці, щоб змінити розмір або повернути';

  @override
  String get stickerSaved => 'Збережено в галерею';

  @override
  String get stickerAnimated => 'Анімований';

  @override
  String get stickerMakingVideo => 'Створення відео…';

  @override
  String get stickerVideoSaved => 'Відео збережено в галереї';

  @override
  String get stickerMotionDraw => 'Обведення';

  @override
  String get stickerMotionComet => 'Комета';

  @override
  String get stickerWeek => 'Цей тиждень';

  @override
  String get getReady => 'Приготуйтеся';

  @override
  String sideOfTwo(String n) {
    return 'Сторона $n з 2';
  }

  @override
  String get switchSides => 'Змініть сторону';

  @override
  String get stickerGallery => 'Галерея';

  @override
  String get stickerCamera => 'Камера';

  @override
  String get shareIntroTitle => 'Поділіться цією програмою';

  @override
  String get shareIntroBody =>
      'Надішліть її партнеру, другу чи родині. Вони отримають невеликий файл, який відкривається в GymMane і додає програму одним дотиком, разом із підходами та вагами.';

  @override
  String get removedFromRoutine => 'Прибрано з програми';

  @override
  String get radarTitle => 'Останні 30 днів';

  @override
  String get radarHint => 'Подивіться, яким зонам потрібно більше роботи';

  @override
  String get radarEmpty => 'Потренуйтеся кілька днів, щоб побачити баланс';

  @override
  String get radarBalanced => 'Поки що все збалансовано';

  @override
  String radarFocus(String list) {
    return 'Потрібно більше: $list';
  }

  @override
  String get countdownReady => 'Приготуйтеся';

  @override
  String get countdownSkip => 'Торкніться, щоб почати одразу';

  @override
  String get countdownSetting => 'Зворотний відлік перед стартом';

  @override
  String get effortSetting => 'Відмічати зусилля';

  @override
  String get effortHint =>
      'RPE: 10, більше жодного повторення, 8, залишалося два. RIR, скільки повторень залишалося в запасі. Якщо підхід має оцінку, 1ПМ рахується за таблицею RPE.';

  @override
  String get rirHint => '0, більше жодного повторення, 2, залишалося два.';

  @override
  String get addWeekWidget => 'Додати віджет тижня';

  @override
  String get gamificationSetting => 'Медалі та рівні';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n повтору',
      many: '$n повторів',
      few: '$n повтори',
      one: '$n повтор',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Найкращий підхід';

  @override
  String get weekStartSetting => 'Тиждень починається з';

  @override
  String get streakByGoalSetting => 'Серія за тижневою ціллю';

  @override
  String get stepOutOfWorkout => 'Пауза й вихід';

  @override
  String get saveToRoutine => 'ЗБЕРЕГТИ ЗМІНИ В ПРОГРАМІ';

  @override
  String get routineUpdated => 'Програму оновлено';

  @override
  String saveChangesTitle(String name) {
    return 'Зберегти зміни в $name?';
  }

  @override
  String get saveChangesBody => 'Наступного разу, коли ти її почнеш, у програмі будуть ці зміни.';

  @override
  String get routineOrderChanged => 'Новий порядок вправ';

  @override
  String get mineOnly => 'Створені вами';

  @override
  String createNamed(String name) {
    return 'Немає? Створити «$name»';
  }

  @override
  String get orStartWith => 'Або почніть з';

  @override
  String get warmupFocus => 'Розминка';

  @override
  String get warmupFocusHint => 'Рухливість і активація, з інвентарем чи без';

  @override
  String get cardioFocus => 'Кардіо';

  @override
  String get cardioFocusHint => 'Біг, велосипед, веслування чи скакалка, за дистанцією і часом';

  @override
  String get homeRecommended => 'Рекомендації на головній';

  @override
  String get homeRoutines => 'Програми на головній';

  @override
  String get homeRoutinesHint => 'Спершу останні';

  @override
  String get homeWeekStats => 'Цей тиждень на головній';

  @override
  String get homeWeekStatsHint => 'Обʼєм, підходи й рекорди за тиждень';

  @override
  String get stepsSetting => 'Кроки з Health Connect';

  @override
  String get stepsSettingHint => 'Кроки за сьогодні на Головній';

  @override
  String get stepsToday => 'Кроки сьогодні';

  @override
  String stepsOfGoal(String goal) {
    return 'з $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return 'Сьогодні кроків: $count';
  }

  @override
  String get stepsGoal => 'Денна ціль кроків';

  @override
  String get stepsNoAccess => 'Немає доступу до кроків';

  @override
  String get stepsGrant => 'Торкнись, щоб дозволити в Health Connect';

  @override
  String get stepsInfoRead =>
      'Читає лише кількість кроків. Більше нічого не читає і нічого не пише в Health Connect.';

  @override
  String get stepsInfoLocal => 'Кроки залишаються на телефоні. GymMane ніколи не підключається до інтернету.';

  @override
  String get stepsInfoOff => 'Можна вимкнути будь-коли в Налаштуваннях або в Health Connect.';

  @override
  String get stepsManage => 'Керувати дозволом';

  @override
  String get routineDoneToday => 'На сьогодні все · чудова робота';

  @override
  String get trainAgain => 'Тренуватися ще';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня тому',
      many: '$n днів тому',
      few: '$n дні тому',
      one: '$n день тому',
      zero: 'Зроблено сьогодні',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Архів';

  @override
  String get archiveExercise => 'Архівувати вправу';

  @override
  String get restoreExercise => 'Відновити';

  @override
  String get archivedToast => 'Вправу заархівовано';

  @override
  String get archivedToastHint => 'Вона в розділі Вправи › Архів';

  @override
  String get archivedBanner => 'В архіві. Не з’являється у списках і підказках; історія зберігається.';

  @override
  String get videoMarksHint =>
      'Поставте паузу на кроці й торкніться шпильки, щоб наступного разу перейти туди.';

  @override
  String get videoMarkHere => 'Позначити цей крок тут';

  @override
  String get sectionGeneral => 'Загальні';

  @override
  String get sectionTraining => 'Тренування';

  @override
  String get sectionAlerts => 'Нагадування і сигнал';

  @override
  String get sectionHome => 'Головна';

  @override
  String get sectionWidgets => 'Віджети';

  @override
  String get sectionData => 'Дані й резервна копія';

  @override
  String get multiPlanSetting => 'Кілька програм на день';

  @override
  String get multiPlanHint => 'Позначте кожну програму на цей день. Вони йдуть у порядку додавання.';

  @override
  String routineOfDay(int n, int total) {
    return '$n з $total сьогодні';
  }

  @override
  String get nextToday => 'Далі сьогодні';

  @override
  String get planAboutMe => 'Про мене:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age років, зріст $height, вага $weight.';
  }

  @override
  String planDays(int n) {
    return 'Хочу тренуватися $n днів на тиждень.';
  }

  @override
  String get planNoHistory => 'Тренувань ще немає: вважай мене новачком і будь обережним з обсягом і вагами.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренування за останні 30 днів.',
      many: '$n тренувань за останні 30 днів.',
      few: '$n тренування за останні 30 днів.',
      one: '$n тренування за останні 30 днів.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Найкращі нещодавні підходи';

  @override
  String get planAskFirst =>
      'Якщо ти не знаєш моєї мети (сила, м’язи, схуднення чи загальна форма) або тривалості тренування, спершу спитай мене одним коротким повідомленням. Потім відповідай лише JSON.';

  @override
  String get backToTop => 'Угору';

  @override
  String get deleteExerciseTitle => 'Видалити цю вправу?';

  @override
  String deleteExerciseBody(String name) {
    return '«$name» буде видалено з бібліотеки та програм. Попередні підходи збережуться.';
  }

  @override
  String get exportForStravaHint =>
      'Завантажте в браузері на strava.com/upload/select (застосунок Strava не імпортує файли). З’явиться як силове тренування з вашими підходами.';

  @override
  String get manualStartTime => 'Час початку';

  @override
  String get manualDuration => 'Тривалість';

  @override
  String get manualDurationUnset => 'Додати тривалість';

  @override
  String get stravaRow => 'Експорт у Strava';

  @override
  String get stravaBeta => 'БЕТА';

  @override
  String get stravaIntro =>
      'Оберіть тренування для Strava. Ви отримаєте файл .fit: завантажте його в браузері на strava.com/upload/select, і воно з’явиться як силове тренування з підходами.';

  @override
  String get stravaEmpty => 'Поки немає тренувань для експорту.';

  @override
  String get tapToPause => 'Торкніться для паузи';

  @override
  String get holdPausedHint => 'Пауза · торкніться, щоб продовжити';

  @override
  String get finishHoldNow => 'Завершити підхід зараз';

  @override
  String get barWeightExercise => 'Вага грифа чи платформи';

  @override
  String get barWeightHint => 'Використовує калькулятор млинців';

  @override
  String get barWeightCustom => 'Власна · торкніться, щоб скинути';

  @override
  String get groupRename => 'Перейменувати групу';

  @override
  String get groupUngroup => 'Прибрати групу, залишити програми';

  @override
  String get groupDeleteAll => 'Видалити групу й програми';

  @override
  String groupDeleteTitle(String name) {
    return 'Видалити «$name»?';
  }

  @override
  String groupDeleteBody(String count) {
    return 'Буде видалено: $count. Історія тренувань збережеться.';
  }

  @override
  String get tplRr =>
      'Класика r/bodyweightfitness: усе тіло три дні на тиждень. Переходь на наступний щабель, коли стане легко.';

  @override
  String get levelUpKicker => 'НАСТУПНИЙ КРОК';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps у «$name» два тренування поспіль. Готовий до наступного кроку?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Замінити в «$routine»';
  }

  @override
  String get levelUpSee => 'Як виконувати';

  @override
  String get levelUpLater => 'Не зараз';

  @override
  String get levelUpStay => 'Залишити цю';

  @override
  String levelUpSwapped(String name, String routine) {
    return '«$name» тепер у «$routine»';
  }

  @override
  String get levelUpStayed => 'Більше не пропонувати ускладнення для цієї';

  @override
  String get levelHintsSetting => 'Пропонувати наступний крок';

  @override
  String get heatmapLabelsSetting => 'Дні й місяці на карті активності';

  @override
  String get rmPercent => 'ВІДСОТОК';

  @override
  String rmAtPercent(String pct) {
    return '$pct від твого максимуму';
  }

  @override
  String get copyWorkout => 'Скопіювати текстом';

  @override
  String get goalSet => 'Поставити ціль';

  @override
  String get goalTargetReps => 'ЦІЛЬОВІ ПОВТОРИ';

  @override
  String goalToGo(String value) {
    return 'Залишилось $value';
  }

  @override
  String get goalReached => 'Ціль досягнуто';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Залишилось $n днів',
      few: 'Залишилось $n дні',
      one: 'Залишився $n день',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Термін минув';

  @override
  String get goalDeadline => 'ТЕРМІН';

  @override
  String get goalNoDeadline => 'Без терміну';

  @override
  String get goalRemove => 'Прибрати ціль';

  @override
  String get exerciseNameMissing => 'Дайте назву';

  @override
  String get aliasesLabel => 'Інші назви (необов\'язково)';

  @override
  String get aliasesHint => 'Інші назви через кому';

  @override
  String alsoCalled(String names) {
    return 'Також: $names';
  }

  @override
  String get addToRoutine => 'Додати до програми';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'У $n програмах',
      one: 'У 1 програмі',
      zero: 'Поки в жодній програмі',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Уже є';

  @override
  String get restInRoutine => 'Відпочинок у цій програмі';

  @override
  String get restInRoutineHint => 'Як у вправи';

  @override
  String get restInRoutineReset => 'Лише тут · торкніться, щоб скинути';

  @override
  String get swapExercise => 'Замінити вправу';

  @override
  String get swapShort => 'Замінити';

  @override
  String swapHint(String name) {
    return 'Замість «$name», лише сьогодні. Наприкінці можна залишити її в програмі.';
  }

  @override
  String get swapKeepsDone => 'Виконані підходи залишаться; нова продовжить решту.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Той самий м’яз · $muscle';
  }

  @override
  String get swapDoneBefore => 'Уже робили';

  @override
  String get multiPlanSettingHint => 'Більше однієї програми в один день тижня';

  @override
  String get levelHintsHint => 'Пропонує складніший варіант';

  @override
  String get focusCardHint => 'Програма на сьогодні, вгорі головного екрана';

  @override
  String get gamificationHint => 'Медалі, рівень і святкування';

  @override
  String get exerciseSettings => 'Налаштування вправи';

  @override
  String get exerciseSettingsHint => 'Відпочинок, прогресія, розминка та інше';

  @override
  String get appIcon => 'Значок застосунку';

  @override
  String get appIconHint => 'Як GymMane виглядає на головному екрані';

  @override
  String get appIconColors => 'Кольори';

  @override
  String get appIconDesigns => 'Дизайни';

  @override
  String get appIconNote => 'Головному екрану може знадобитися кілька секунд, щоб показати зміну.';

  @override
  String get appIconDefault => 'Оригінал';

  @override
  String get appIconLight => 'Світлий';

  @override
  String get appIconSand => 'Пісок';

  @override
  String get appIconGraphite => 'Графіт';

  @override
  String get appIconSage => 'Шавлія';

  @override
  String get appIconNight => 'Ніч';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Медаль';

  @override
  String get appIconGlass => 'Скло';

  @override
  String get appIconStopwatch => 'Секундомір';

  @override
  String get appIconMarble => 'Мармур';

  @override
  String get nfcRow => 'NFC-мітка';

  @override
  String get nfcRowHint => 'Піднесіть телефон і побачите тренування на сьогодні';

  @override
  String get nfcTitle => 'NFC-мітка';

  @override
  String get nfcSubtitle => 'Одна мітка на весь тиждень';

  @override
  String get nfcPoint1 => 'Сьогоднішнє тренування готове';

  @override
  String get nfcPoint1Body =>
      'Піднесіть телефон, і відкриється програма на сьогодні з вправами. Починаєте, коли будете готові.';

  @override
  String get nfcPoint2 => 'У день відпочинку вона підкаже';

  @override
  String get nfcPoint2Body =>
      'Якщо сьогодні день відпочинку, ви це побачите, і все одно зможете потренуватися.';

  @override
  String get nfcPoint3 => 'Записується один раз';

  @override
  String get nfcPoint3Body =>
      'Змінюйте план коли завгодно: мітка завжди відкриває те, що заплановано на цей день.';

  @override
  String get nfcUse => 'Використовувати мітку';

  @override
  String get nfcUseHint => 'Якщо вимкнено, мітка нічого не робить';

  @override
  String get nfcWrite => 'Записати мітку';

  @override
  String get nfcOn => 'Увімк.';

  @override
  String get nfcOff => 'Вимк.';

  @override
  String get todayRestBody => 'Відпочинок теж частина плану. М’язи ростуть, поки ви відновлюєтеся.';

  @override
  String get todayNotNow => 'Не зараз';

  @override
  String get nfcWaitTitle => 'Піднесіть мітку до телефона';

  @override
  String get nfcWaitBody => 'Прикладіть її до задньої сторони телефона, біля камери, доки він не завібрує.';

  @override
  String get nfcTip =>
      'Підійде будь-яка мітка NTAG213, 215 або 216. Вони найпоширеніші й коштують дуже мало.';

  @override
  String get nfcDoneTitle => 'Мітка готова';

  @override
  String get nfcDoneBody => 'Приклейте її там, де побачите, коли прийдете: на сумку, пляшку чи шафку.';

  @override
  String get nfcOffTitle => 'NFC вимкнено';

  @override
  String get nfcOffBody => 'Увімкніть NFC у налаштуваннях телефона, щоб записати мітку.';

  @override
  String get nfcOpenSettings => 'Відкрити налаштування';

  @override
  String get nfcFailTitle => 'Не вдалося записати';

  @override
  String get nfcErrLocked => 'Ця мітка заблокована, на неї не можна записати.';

  @override
  String get nfcErrSmall => 'Не вміщується на цю мітку. Використайте NTAG213 або більшу.';

  @override
  String get nfcErrLost => 'Мітка зсунулася завчасно. Тримайте її нерухомо й спробуйте ще раз.';

  @override
  String get nfcErrUnsupported => 'Ця мітка не підтримується. Використайте NTAG213, 215 або 216.';

  @override
  String get nfcRetry => 'Спробувати ще раз';

  @override
  String get raceTitle => 'Проти минулого тренування';

  @override
  String raceSince(String date) {
    return 'Порівняно з $date';
  }

  @override
  String get raceAhead => 'Ви попереду';

  @override
  String get raceBehind => 'Ще наздоганяєте';

  @override
  String get raceEven => 'Нарівні';

  @override
  String get raceToday => 'Сьогодні';

  @override
  String get raceThen => 'Тоді';

  @override
  String get raceHint =>
      'Порівнюються лише однакові підходи: якщо ви зробили 2, то з вашими першими 2 того дня.';

  @override
  String get placeActiveNow => 'Ви тут';

  @override
  String get placeTapToUse => 'торкніться, щоб тренуватися тут';

  @override
  String get intervalDays => 'днів';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target дн.';
  }

  @override
  String get toolNameRpe => 'Вага за RPE';

  @override
  String get toolTitleRpe => 'Вага за RPE';

  @override
  String get toolDescRpe => 'Яку вагу взяти під потрібне зусилля';

  @override
  String get toolNameDots => 'Рівень сили';

  @override
  String get toolTitleDots => 'Рівень сили (DOTS)';

  @override
  String get toolDescDots => 'Ваша сила відносно ваги';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'На $reps повт. при RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Підхід, який ви щойно зробили';

  @override
  String get rpeGoal => 'Що хочете зробити';

  @override
  String rpeOneRmLine(String value) {
    return 'Розрахунковий 1ПМ: $value';
  }

  @override
  String get rpeExplain => 'RPE 10, більше жодного повтору; 8, залишалося два.';

  @override
  String get dotsBestLifts => 'Ваші найкращі результати';

  @override
  String get dotsSquat => 'ПРИСІД';

  @override
  String get dotsBench => 'ЖИМ ЛЕЖАЧИ';

  @override
  String get dotsDeadlift => 'СТАНОВА ТЯГА';

  @override
  String dotsTotalLine(String value) {
    return 'Сума: $value';
  }

  @override
  String get dotsExplain =>
      'Порівнює вашу силу з силою будь-кого, незалежно від ваги. Використайте найкращий разовий результат або розрахунковий 1ПМ.';

  @override
  String get dotsLevel0 => 'Новачок';

  @override
  String get dotsLevel1 => 'Середній';

  @override
  String get dotsLevel2 => 'Просунутий';

  @override
  String get dotsLevel3 => 'Дуже просунутий';

  @override
  String get dotsLevel4 => 'Еліта';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Бали Wilks';

  @override
  String get toolDescWilks => 'Класична оцінка в пауерліфтингу';

  @override
  String get wilksExplain =>
      'Класична формула пауерліфтингу. У 2020 її замінила DOTS, але багато змагань і рейтингів досі її використовують.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Індекс знежиреної маси';

  @override
  String get toolDescFfmi => 'Скільки м’язів для твого зросту';

  @override
  String get ffmiBodyFat => 'ЖИРОВА МАСА';

  @override
  String ffmiLeanLine(String value) {
    return 'Знежирена маса: $value';
  }

  @override
  String get ffmiExplain =>
      'Як ІМТ, але без жиру: враховує лише знежирену масу. З поправкою на зріст, щоб чесно порівнювати високих і невисоких.';

  @override
  String get ffmiLevel0 => 'Нижче середнього';

  @override
  String get ffmiLevel1 => 'Середній';

  @override
  String get ffmiLevel2 => 'Вище середнього';

  @override
  String get ffmiLevel3 => 'Відмінний';

  @override
  String get ffmiLevel4 => 'Винятковий';

  @override
  String get rpeEffortLabel => 'Зусилля (RPE)';

  @override
  String get restRowHint => 'Між підходами, якщо у вправи немає свого';

  @override
  String get effortRowHint => 'Позначайте RPE або RIR у кожному підході';

  @override
  String get countdownHint => '3, 2, 1 перед першим підходом';

  @override
  String get keepScreenOnHint => 'Екран не гасне під час тренування';

  @override
  String get librePodsHrmSetting => 'Керувати вимірюванням пульсу на AirPods через LibrePods';

  @override
  String get librePodsHrmHint =>
      'Вмикає вимірювання пульсу на AirPods Pro 3 одночасно з тренуванням, показує показники в реальному часі й вимикає вимірювання після його завершення';

  @override
  String get librePodsHrmMissing => 'LibrePods не встановлено, тому ця функція поки не працює';

  @override
  String get demoSizeRowHint => 'Малюнок вправи під час тренування';

  @override
  String get demoLoopRowHint => 'Повторюється анімація чи зупиняється';

  @override
  String get trainReminderRowHint => 'Нагадування в дні тренувань';

  @override
  String get alarmSoundRowHint => 'Що звучить наприкінці відпочинку';

  @override
  String get alarmStyleRowHint => 'Чи дзвонить у беззвучному режимі';

  @override
  String get recommendedRowHint => 'Вправи, які ми пропонуємо на головній';

  @override
  String get weightStepSetting => 'Крок ваги';

  @override
  String get weightStepHint => 'Скільки додають кнопки − і +';

  @override
  String get prBestWorkout => 'Найкраще тренування';

  @override
  String get mergeExercise => 'Об’єднати';

  @override
  String mergeExerciseInto(String name) {
    return 'Об’єднати $name з…';
  }

  @override
  String get mergeExerciseTitle => 'Об’єднати вправи?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Уся історія «$from» перейде до «$to». «$from» залишиться в бібліотеці. Цю дію не можна скасувати.';
  }

  @override
  String get mergedToast => 'Історію об’єднано';

  @override
  String get nutrition => 'Харчування';

  @override
  String get nutritionHomeEmpty => 'Вода, білок і калорії';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein г білка';
  }

  @override
  String get nutritionToday => 'Сьогодні';

  @override
  String get nutritionYesterday => 'Учора';

  @override
  String get nutritionGoals => 'Цілі на день';

  @override
  String get kcalLabel => 'КАЛОРІЇ';

  @override
  String get kcalOver => 'понад';

  @override
  String get waterLabel => 'ВОДА';

  @override
  String get waterDone => 'Ціль досягнуто';

  @override
  String get waterCustom => 'Інша кількість';

  @override
  String get glassSize => 'Розмір склянки';

  @override
  String get supplementsLabel => 'ДОБАВКИ';

  @override
  String get supplementsEmpty => 'Торкнись, щоб додати, або + для своєї.';

  @override
  String get addSupplement => 'Нова добавка';

  @override
  String get supplementNameHint => 'Креатин, вітамін D…';

  @override
  String removeSupplementTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get removeSupplementBody => 'Дні, коли ти її відмічав, зникнуть разом з нею.';

  @override
  String get suppCreatine => 'Креатин';

  @override
  String get suppVitaminD => 'Вітамін D';

  @override
  String get suppOmega3 => 'Омега-3';

  @override
  String get suppMagnesium => 'Магній';

  @override
  String get suppMultivitamin => 'Мультивітаміни';

  @override
  String get suppCaffeine => 'Кофеїн';

  @override
  String get myFoods => 'Мої продукти';

  @override
  String get newFood => 'Новий продукт';

  @override
  String get editFood => 'Змінити продукт';

  @override
  String get foodNameHint => 'Протеїн, вівсянка, хліб…';

  @override
  String get servingLabel => 'ПОРЦІЯ';

  @override
  String get servingHint => '1 мірна ложка · 30 г';

  @override
  String get perServing => 'НА ПОРЦІЮ';

  @override
  String get servingsLabel => 'Порції';

  @override
  String get foodPhotoHint => 'На однотонному тлі перетворюється на стікер.';

  @override
  String get cutoutWorking => 'Вирізаємо…';

  @override
  String get cutoutTry => 'Вирізати';

  @override
  String get cutoutKeep => 'Усе фото';

  @override
  String deleteFoodTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get deleteFoodBody => 'Зникне з твоїх продуктів. Уже записане лишиться.';

  @override
  String get mealBreakfast => 'Сніданок';

  @override
  String get mealLunch => 'Обід';

  @override
  String get mealDinner => 'Вечеря';

  @override
  String get mealSnacks => 'Перекуси';

  @override
  String get nothingLogged => 'Поки нічого не записано.';

  @override
  String addToMeal(String meal) {
    return 'Додати: $meal';
  }

  @override
  String get quickAdd => 'Швидко додати';

  @override
  String get quickAddHint => 'Лише цифри, без збереження продукту.';

  @override
  String get quickAddName => 'Що це було? (необов’язково)';

  @override
  String get logFood => 'Додати';

  @override
  String loggedToast(String meal) {
    return 'Додано: $meal';
  }

  @override
  String get entryRemoved => 'Видалено';

  @override
  String get goalsFromProfile => 'Розрахувати з профілю';

  @override
  String get goalsFromProfileHint => 'Калорії з профілю, 1,8 г білка і 35 мл води на кг ваги.';

  @override
  String get kcalEaten => 'З’їдено';

  @override
  String get kcalRemaining => 'Лишилося';

  @override
  String waterTapHint(String amount) {
    return 'Торкнись склянки: + $amount';
  }

  @override
  String get shakeEmpty => 'Торкнись, щоб обрати коктейль';

  @override
  String shakeTapHint(String name) {
    return 'Торкнись: + $name';
  }

  @override
  String get shakePick => 'Твій коктейль';

  @override
  String get shakePickHint => 'Торкнись склянки, і він запишеться одразу.';

  @override
  String get proteinLetter => 'Б';

  @override
  String get carbsLetter => 'В';

  @override
  String get fatLetter => 'Ж';

  @override
  String get addBurnedLabel => 'Враховувати спалені калорії';

  @override
  String get addBurnedHint => 'Спалені калорії рахуються за тривалістю тренувань і твоєю вагою.';

  @override
  String get amountLabel => 'Кількість';

  @override
  String amountIn(String unit) {
    return 'Кількість ($unit)';
  }

  @override
  String get bodyweightLabel => 'Вага';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скопійовано $count продуктів',
      few: 'Скопійовано $count продукти',
      one: 'Скопійовано 1 продукт',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Уже записане лишиться як є.';

  @override
  String get fiberLabel => 'Клітковина';

  @override
  String get sugarLabel => 'Цукор';

  @override
  String get sodiumLabel => 'Натрій';

  @override
  String get foodDatabase => 'База продуктів';

  @override
  String get kcalBurned => 'Спалено';

  @override
  String get mealOptions => 'Параметри прийому їжі';

  @override
  String get moreNutrients => 'Клітковина, цукор і натрій';

  @override
  String ofGoal(int goal, String unit) {
    return 'з $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'на 100 $unit';
  }

  @override
  String get perServingShort => 'на порцію';

  @override
  String get foodCategory => 'КАТЕГОРІЯ';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count штук',
      few: '$count штуки',
      one: '1 штука',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скибок',
      few: '$count скибки',
      one: '1 скибка',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count мірних ложок',
      few: '$count мірні ложки',
      one: '1 мірна ложка',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ст. л.', one: '1 ст. л.');
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ч. л.', one: '1 ч. л.');
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count чашок',
      few: '$count чашки',
      one: '1 чашка',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count склянок',
      few: '$count склянки',
      one: '1 склянка',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Недавні';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продуктів',
      few: '$count продукти',
      one: '1 продукт',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Перейменувати';

  @override
  String get repeatFrom => 'Повторити з';

  @override
  String get repeatNone => 'В інші дні для цього прийому їжі ще нічого немає.';

  @override
  String get restDayGoals => 'Інші цілі в дні відпочинку';

  @override
  String get trainingDays => 'Дні тренувань';

  @override
  String get restDays => 'Дні відпочинку';

  @override
  String get trainingDay => 'День тренування';

  @override
  String get saveAsMeal => 'Зберегти як прийом їжі';

  @override
  String get savedMealNameHint => 'напр. Звичний сніданок';

  @override
  String get savedMealToast => 'Збережено';

  @override
  String get savedMeals => 'Збережені прийоми їжі';

  @override
  String get searchFoodsHint => 'Пошук продуктів';

  @override
  String get searchFoodsEmpty => 'Шукай серед понад 500 продуктів із фото або додай свої.';

  @override
  String searchFoodsNone(String query) {
    return 'За запитом «$query» нічого. Створи його як свій продукт.';
  }

  @override
  String get servingWeight => 'ГРАМИ';

  @override
  String get weekAverage => 'Цей тиждень';

  @override
  String get weekAvgEnergy => 'У середньому за день';

  @override
  String get weekAvgProtein => 'Білок за день';

  @override
  String get weekEnergyOnTarget => 'Калорії в цілі';

  @override
  String get weekProteinOnTarget => 'Білок у цілі';

  @override
  String weekProteinAvg(int grams) {
    return '$grams г білка на день';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met з $days днів у цілі';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count днів записано',
      few: '$count дні записано',
      one: '1 день записано',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Поки нічого не записано';

  @override
  String get weekOnTargetHint => 'У цілі: калорії в межах 10 % від цілі та не менше 90 % білка.';

  @override
  String get weightGoalLabel => 'Цільова вага';

  @override
  String weightGoalTitle(String unit) {
    return 'Цільова вага ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Ціль $weight';
  }

  @override
  String get weightGoalNone => 'Утримуй, щоб задати ціль';

  @override
  String get weightGoalReached => 'Ціль досягнуто';

  @override
  String weightToLose(String weight) {
    return 'Скинути ще $weight';
  }

  @override
  String weightToGain(String weight) {
    return 'Набрати ще $weight';
  }

  @override
  String get aminoHis => 'гістидин';

  @override
  String get aminoIle => 'ізолейцин';

  @override
  String get aminoLeu => 'лейцин';

  @override
  String get aminoLys => 'лізин';

  @override
  String get aminoSaa => 'метіонін';

  @override
  String get aminoAaa => 'фенілаланін';

  @override
  String get aminoThr => 'треонін';

  @override
  String get aminoTrp => 'триптофан';

  @override
  String get aminoVal => 'валін';

  @override
  String get animalProtein => 'Тваринний білок';

  @override
  String get proteinQuality => 'Якість білка';

  @override
  String get qualityComplete => 'Повноцінний';

  @override
  String get qualityAlmost => 'Майже повноцінний';

  @override
  String get qualityIncomplete => 'Неповноцінний';

  @override
  String get qualityNoData => 'Даних поки немає';

  @override
  String get qualityNoDataHint => 'Записуй продукти з бази, щоб бачити свої амінокислоти.';

  @override
  String get qualityAllCovered => 'Усі дев’ять незамінних амінокислот покрито.';

  @override
  String qualityLimiting(String amino) {
    return 'Бракує: $amino. Поєднуй із продуктами, де її багато.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Пораховано за $pct % білка: у своїх продуктах немає даних про амінокислоти.';
  }

  @override
  String get fatTypes => 'Види жирів';

  @override
  String get fatSaturated => 'Насичені';

  @override
  String get fatMono => 'Мононенас.';

  @override
  String get fatPoly => 'Поліненас.';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Насичені $grams г з макс. $limit г (10 % калорій)';
  }

  @override
  String get sugarSodium => 'Цукор і натрій';

  @override
  String get shakeCard => 'Протеїновий коктейль';

  @override
  String get mealOther => 'Прийом їжі';

  @override
  String get mealAdd => 'Додати прийом їжі';

  @override
  String get mealAddHint => 'напр. Перед тренуванням';

  @override
  String get mealsOfDay => 'Прийоми їжі за день';

  @override
  String get mealsHint => 'Створюй скільки хочеш. Якщо видалиш, записи перейдуть до того, що вище.';

  @override
  String get trackersTitle => 'Налаштувати';

  @override
  String get trackersHint => 'Лиши тільки те, що хочеш відстежувати.';

  @override
  String get trackersDaily => 'Підсумок дня';

  @override
  String get trackersDetail => 'Детально';

  @override
  String get trackersCards => 'Картки';

  @override
  String get prepTitle => 'Заготовки';

  @override
  String get prepNewShort => 'Нова заготовка';

  @override
  String get prepNew => 'Нова заготовка';

  @override
  String get prepEdit => 'Змінити заготовку';

  @override
  String get prepHint => 'Запиши всю каструлю один раз і їж потроху.';

  @override
  String get prepEmpty =>
      'Наготував на кілька днів? Запиши один раз, а потім просто вкажи, скільки з’їв із залишку.';

  @override
  String get prepNameHint => 'напр. Курка з рисом';

  @override
  String get prepDefaultName => 'Заготовка';

  @override
  String get prepIngredients => 'Інгредієнти';

  @override
  String get prepAddIngredient => 'Додати інгредієнт';

  @override
  String get prepCookedWeight => 'ВАГА ГОТОВОГО';

  @override
  String prepCookedHint(String grams) {
    return 'Зваж каструлю після готування для точних цифр. Порожньо = загальна сира вага ($grams г).';
  }

  @override
  String get prepNeedWeight => 'Вкажи вагу готового: у деяких інгредієнтів немає грамів.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Лишилося $left з $total';
  }

  @override
  String get prepOfWhatsLeft => '% від залишку';

  @override
  String get prepAll => 'Усе';

  @override
  String prepLogAmount(String grams) {
    return 'Записати $grams';
  }

  @override
  String get prepWeighLeft => 'Зважити залишок';

  @override
  String get prepFinished => 'Ця заготовка закінчилась.';

  @override
  String get approxValues => 'Приблизно';

  @override
  String get editValues => 'Змінити значення';

  @override
  String get editValuesHint =>
      'Змінює лише цей запис. Щоб виправити продукт на майбутнє, зміни його в «Мої продукти».';

  @override
  String get editLibraryHint => 'Збережеться як твій продукт, з тим самим фото';

  @override
  String per100Line(String energy, String unit) {
    return '$energy на 100 $unit';
  }

  @override
  String get rawLabel => 'Сирий';

  @override
  String get cookedLabel => 'Готовий';

  @override
  String get rawHint => 'Вага до готування';

  @override
  String cookedHint(String factor) {
    return 'Вага після готування (×$factor від сирої)';
  }

  @override
  String get servingsUnit => 'порцій';

  @override
  String logAmount(String energy) {
    return 'Записати · $energy';
  }

  @override
  String get catFruit => 'Фрукти';

  @override
  String get catVeg => 'Овочі';

  @override
  String get catMeat => 'М’ясо';

  @override
  String get catFish => 'Риба';

  @override
  String get catEgg => 'Яйця';

  @override
  String get catDairy => 'Молочне';

  @override
  String get catGrain => 'Крупи';

  @override
  String get catBakery => 'Хліб';

  @override
  String get catLegume => 'Бобові';

  @override
  String get catNut => 'Горіхи';

  @override
  String get catOil => 'Олії';

  @override
  String get catPantry => 'Комора';

  @override
  String get catDrink => 'Напої';

  @override
  String get catSauce => 'Соуси';

  @override
  String get catSpice => 'Спеції';

  @override
  String get searchFoodsPrompt => 'Що ти з’їв?';

  @override
  String get shelfEmpty =>
      'Знайди продукт або сфотографуй свій: тут з’являться ті, що ти записуєш найчастіше.';

  @override
  String get repeatEntry => 'Повторити';

  @override
  String get notifSuppChannel => 'Добавки';

  @override
  String get notifSuppChannelWhy => 'Щоденне нагадування про добавки';

  @override
  String get energySplit => 'Звідки калорії';

  @override
  String get typicalServing => 'Звичайна порція';

  @override
  String cookedYieldLine(String factor) {
    return 'Важить у $factor раза більше сирого';
  }

  @override
  String get readyDishes => 'Страви';

  @override
  String weightLastLine(String weight) {
    return 'Останнє зважування $weight';
  }

  @override
  String get proteinAnimalShort => 'Тваринний';

  @override
  String get proteinPlantShort => 'Рослинний';

  @override
  String kcalFromMacros(String value) {
    return 'Ці макроси дають приблизно $value';
  }

  @override
  String get useValue => 'Застосувати';

  @override
  String get suppRowHint => 'Торкнися, щоб відмітити · утримуй, щоб побачити деталі';

  @override
  String get suppPhoto => 'Фото';

  @override
  String get suppDose => 'Доза';

  @override
  String get suppDoseHint => '5 г, 2 капсули…';

  @override
  String get suppRemind => 'Нагадати';

  @override
  String mealPlanDefault(int n) {
    return 'План $n';
  }

  @override
  String get mealPlansTitle => 'Плани харчування';

  @override
  String get mealPlanNew => 'Новий план';

  @override
  String fromPlan(String name) {
    return 'З $name';
  }

  @override
  String get logPlan => 'Записати';

  @override
  String get planFromDay => 'Скопіювати цей день';

  @override
  String get planNewHint =>
      'Плануй дні так само, як програми, а потім записуй цілий прийом їжі одним дотиком.';

  @override
  String get planLogDay => 'Записати порожні прийоми їжі';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Записано $n продукту',
      many: 'Записано $n продуктів',
      few: 'Записано $n продукти',
      one: 'Записано $n продукт',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Без плану';

  @override
  String get planWeekHint => 'Торкнися дня, щоб призначити йому план.';

  @override
  String get planDuplicate => 'Дублювати';

  @override
  String planDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get planDeleteBody => 'Ваші програми залишаться. Видаляється лише цей збережений тиждень.';

  @override
  String get sectionBeta => 'Бета';

  @override
  String get nutritionBeta => 'Харчування';

  @override
  String get nutritionBetaHint => 'Їжа, вода й добавки';

  @override
  String get nutritionAboutTitle => 'Про харчування';

  @override
  String get nutritionAboutSub => 'Що це таке і чим воно ніколи не стане.';

  @override
  String get nutritionAboutWhatTitle => 'Частина твоїх тренувань';

  @override
  String get nutritionAboutWhat =>
      'Простий спосіб записувати їжу, воду, білок і добавки поруч із тренуваннями. GymMane, передусім застосунок для залу: харчування тут, щоб усе було в одному місці, а не щоб замінити застосунок для дієти.';

  @override
  String get nutritionAboutScanTitle => 'Без сканера, ніколи';

  @override
  String get nutritionAboutScan =>
      'Відсканувати штрихкод і отримати все заповненим було б зручно. Але для цього потрібні інтернет і величезна онлайн-база продуктів, а те, що ти їси, опиняється на чужих серверах. Ці дані показують, коли ти їси, що ти їси і як дбаєш про своє тіло, і їх можуть використати для реклами або передати великим компаніям. Тому сканера немає і не буде.';

  @override
  String get nutritionAboutLocalTitle => 'Усе на твоєму телефоні';

  @override
  String get nutritionAboutLocal =>
      'У застосунку вже є понад 500 продуктів із фото. Можна додавати свої, змінювати їм фото й редагувати значення. Усе залишається на твоєму телефоні, як і решта GymMane.';

  @override
  String get nutritionAboutBetaTitle => 'Поки що в беті';

  @override
  String get nutritionAboutIdeasTitle => 'Ідеї та рекомендації';

  @override
  String get nutritionAboutBeta =>
      'Якщо чогось бракує, запропонуй це на GitHub. Тільки не сканер і не більшу базу продуктів: окрім приватності, застосунок став би набагато важчим. Харчування не потрібне? Вимкни його в налаштуваннях, дані збережуться.';

  @override
  String get nutritionAboutSuggest => 'Запропонувати ідею';

  @override
  String get betaAboutTitle => 'Про бета-версію';

  @override
  String get betaAboutWhyTitle => 'Чому це бета-версія';

  @override
  String get betaAboutWhy =>
      'Маршрути та Відновлення вже працюють, але ці функції ще розвиваються. Поки триває їх удосконалення, деякі екрани й деталі можуть змінюватися.';

  @override
  String get betaAboutDataTitle => 'Твої дані в безпеці';

  @override
  String get betaAboutData =>
      'Усі дані, які ти тут записуєш, зберігаються разом з іншими й потрапляють до резервної копії. Вимкнення бетафункції лише приховує її — дані залишаються.';

  @override
  String get betaAboutNextTitle => 'Що далі';

  @override
  String get betaAboutNext =>
      'З кожною версією ці функції стають кращими, зокрема завдяки твоїм відгукам. Коли вони будуть готові, то вийдуть із бета-версії — так само, як це сталося з розділом «Харчування».';

  @override
  String get betaAboutIdeas =>
      'Помітив щось дивне або тобі бракує певної функції? Напиши про це на GitHub — і пропозицію додадуть до списку.';

  @override
  String get nutritionAboutOk => 'Зрозуміло';

  @override
  String get planShare => 'Поділитися';

  @override
  String get planImport => 'Імпортувати план';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Імпортовано $n плану',
      many: 'Імпортовано $n планів',
      few: 'Імпортовано $n плани',
      one: 'Імпортовано $n план',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'У цьому файлі немає планів харчування.';

  @override
  String get planMoveUp => 'Вгору';

  @override
  String get planMoveDown => 'Вниз';

  @override
  String get cutoutEdit => 'Підправити вирізання';

  @override
  String get cutoutEditHint =>
      'Проведи, щоб стерти або відновити. Торкнися ділянки, щоб прибрати чи повернути її повністю. Зведи пальці, щоб масштабувати.';

  @override
  String get cutoutErase => 'Стерти';

  @override
  String get cutoutRestore => 'Відновити';

  @override
  String get cutoutReset => 'Повернути автоматично';

  @override
  String get cutoutByHand => 'Вирізати вручну';

  @override
  String notifSuppTitleFor(String names) {
    return 'Час прийняти: $names';
  }

  @override
  String get notifSuppTap => 'Відміть у GymMane, коли приймеш.';

  @override
  String get suppNoneToday => 'Сьогодні нічого приймати не треба.';

  @override
  String get suppOtherDays => 'Інші дні';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Кожні $n дня',
      many: 'Кожні $n днів',
      few: 'Кожні $n дні',
      one: 'Щодня',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Щодня';

  @override
  String suppFromDate(String date) {
    return 'з $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'до $date';
  }

  @override
  String get suppSomeDays => 'Деякі дні';

  @override
  String get suppEveryShort => 'Кожні X днів';

  @override
  String get suppWhen => 'Коли';

  @override
  String get suppEveryLead => 'Кожні';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'дня',
      many: 'днів',
      few: 'дні',
      one: 'день',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Початок';

  @override
  String get suppEnds => 'Кінець';

  @override
  String get suppTomorrow => 'Завтра';

  @override
  String get suppPickDate => 'Обрати дату';

  @override
  String get suppNever => 'Ніколи';

  @override
  String get suppOneWeek => 'Через 1 тиждень';

  @override
  String get suppOneMonth => 'Через 1 місяць';

  @override
  String get planPickHint => 'Обери план на цей день або створи новий.';

  @override
  String planSetForDay(String day) {
    return 'План призначено на $day';
  }

  @override
  String get planSaved => 'План збережено';

  @override
  String get planDiscardTitle => 'Скасувати зміни?';

  @override
  String get planDiscardBody => 'Те, що ти змінив, не буде збережено.';

  @override
  String get planDiscard => 'Скасувати';

  @override
  String get planEdit => 'Редагувати план';

  @override
  String get planNameHint => 'Літо, подорож…';

  @override
  String get planDaysQuestion => 'У які дні?';

  @override
  String get planDaysHint => 'У ці дні він з\'являється в Харчуванні, щоб ти записав його одним дотиком.';

  @override
  String get planDaysNone => 'Обери хоча б один день, інакше він ніде не з\'явиться.';

  @override
  String get planNothingToLog => 'Ці прийоми їжі вже записані';

  @override
  String get planSave => 'Зберегти план';

  @override
  String get planToday => 'План на сьогодні';

  @override
  String get planLogRest => 'Записати решту';

  @override
  String get dishNew => 'Створити мою страву';

  @override
  String get dishNewHint => 'Обери інгредієнти й кількість, збережи й записуй одним дотиком.';

  @override
  String get dishEdit => 'Редагувати страву';

  @override
  String get dishNameHint => 'Напр. Мамина сочевиця';

  @override
  String get dishIngredients => 'Інгредієнти';

  @override
  String get dishEmptyHint => 'Додай, що в ній є, у тій кількості, яку зазвичай їси.';

  @override
  String get dishSave => 'Зберегти страву';

  @override
  String get dishNeedsName => 'Дай їй назву';

  @override
  String get dishNeedsItems => 'Додай хоча б один інгредієнт';

  @override
  String get suppHistory => 'Останні 14 днів';

  @override
  String suppTakenOf(int n, int total) {
    return 'Прийнято $n з $total';
  }

  @override
  String get suppNoReminder => 'Без нагадування';

  @override
  String get suppMarkTaken => 'Позначити як прийняте';

  @override
  String get suppUnmark => 'Зняти позначку';

  @override
  String get suppEdit => 'Редагувати';

  @override
  String get mealMoveTo => 'Перемістити до';

  @override
  String get mealClear => 'Очистити прийом їжі';

  @override
  String get mealCleared => 'Прийом їжі очищено';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переміщено $count продукту',
      many: 'Переміщено $count продуктів',
      few: 'Переміщено $count продукти',
      one: 'Переміщено $count продукт',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Повторити весь день';

  @override
  String createFoodNamed(String name) {
    return 'Створити «$name»';
  }

  @override
  String get entryDay => 'День';

  @override
  String get movedToDay => 'Переміщено';

  @override
  String get favFoodsHint => 'Торкнися ☆ біля продукту';

  @override
  String get favFoodsEmpty => 'Торкнися зірочки біля продукту, щоб тримати його тут під рукою.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count прийому їжі',
      many: '$count прийомів їжі',
      few: '$count прийоми їжі',
      one: '$count прийом їжі',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'Збережи прийом їжі з його меню ••• або склади власну страву.';

  @override
  String get sugarLimitLabel => 'Ліміт цукру';

  @override
  String get sodiumLimitLabel => 'Ліміт натрію';

  @override
  String get waterOptions => 'Налаштування води';

  @override
  String get waterNone => 'Воду ще не записано.';

  @override
  String get waterDailyGoal => 'Вода на день';

  @override
  String get trackersScreen => 'Екран';

  @override
  String get vesselMotion => 'Рухома вода й шейкер';

  @override
  String get vesselMotionHint =>
      'Вимкни, якщо екран здається повільним: склянки так само наповнюються, просто перестають рухатися.';

  @override
  String get planFixedWeek => 'Фікс. тиждень';

  @override
  String get planRotation => 'Ротація';

  @override
  String get rotationTitle => 'РОТАЦІЯ';

  @override
  String get rotationHint => 'Наступна, та, що йде після останнього тренування, у будь-який день.';

  @override
  String get rotationEmpty => 'Додай програми в тому порядку, в якому їх робитимеш: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done з $total зроблено в цьому колі';
  }

  @override
  String get rotationNext => 'Наступна';

  @override
  String get rotationAdd => 'Додати програми';

  @override
  String get rotationPickHint => 'Додаються в тому порядку, в якому натискаєш.';

  @override
  String get rotationSkip => 'Перейти до наступної';

  @override
  String get rotationRestart => 'Почати нове коло';

  @override
  String get rotationMakeNext => 'Зробити наступною';

  @override
  String get rotationRemove => 'Прибрати з ротації';

  @override
  String rotationPlace(int n, int total) {
    return '$n з $total у ротації';
  }

  @override
  String get moveToDay => 'Перенести на інший день';

  @override
  String get moveToDayHint => 'Лише цього разу; тижневий план не змінюється.';

  @override
  String get movedToast => 'Тренування перенесено';

  @override
  String get backToPlan => 'Повернути тижневий план';

  @override
  String get tomorrow => 'Завтра';

  @override
  String get untrainedTab => 'Без навантаження';

  @override
  String get untrainedRecent => 'Нещодавно';

  @override
  String get untrainedLong => 'Давно';

  @override
  String untrainedWaiting(String list) {
    return 'Найдовше чекають: $list';
  }

  @override
  String get untrainedAllRecent => 'Усі м’язи попрацювали цього тижня. Чудово.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня тому',
      many: '$n днів тому',
      few: '$n дні тому',
      one: '$n день тому',
      zero: 'Сьогодні',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Ще не тренувався';

  @override
  String get layoutSetting => 'Вигляд тренування';

  @override
  String get layoutCards => 'Картки';

  @override
  String get layoutList => 'Список';

  @override
  String get layoutHint =>
      'Картки показують по одній вправі. Список, усе тренування на одному екрані, підхід за підходом.';

  @override
  String get layoutRowHint => 'По одній вправі або все списком';

  @override
  String get previousCol => 'МИНУЛИЙ';

  @override
  String get usePrevious => 'Узяти минулі значення';

  @override
  String get skipShort => 'Пропустити';

  @override
  String get moveUp => 'Вище';

  @override
  String get moveDown => 'Нижче';

  @override
  String get widgetNutritionOff =>
      'Увімкни Харчування в Налаштування › Бета, щоб користуватися цим віджетом.';

  @override
  String get widgetNutritionOffHome =>
      'Щоб користуватися цим віджетом, увімкни розділ «Харчування» в меню Налаштування › Головний екран.';

  @override
  String get widgetPickShake => 'Обери свій коктейль';

  @override
  String get heatRangeSetting => 'Календар активності';

  @override
  String get heatRangeWeeks => '12 тижнів';

  @override
  String get heatRangeYear => '12 місяців';

  @override
  String get heatRangeHint =>
      '12 місяців показують увесь рік. Гортай убік, щоб повернутися назад, до першого тренування.';

  @override
  String get pdfPlan => 'План у PDF';

  @override
  String get pdfPlanHint => 'Охайний аркуш із тижнем і всіма програмами, можна роздрукувати чи надіслати.';

  @override
  String get pdfExport => 'Експорт у PDF';

  @override
  String get pdfFooter => 'Безкоштовно, з відкритим кодом і офлайн';

  @override
  String get shakeTag => 'Це коктейль';

  @override
  String get shakeTagHint => 'З\'являється в Твій коктейль';

  @override
  String get shakeNone => 'Познач свої коктейлі, і тут будуть лише вони.';

  @override
  String get shakeMarkLabel => 'ПОЗНАЧИТИ ЯК КОКТЕЙЛЬ';

  @override
  String get shakeNew => 'Новий коктейль';

  @override
  String get shakeUntag => 'Не коктейль';

  @override
  String get pdfKicker => 'ПЛАН ТРЕНУВАНЬ';

  @override
  String get pdfStatDays => 'ДНІВ / ТИЖД.';

  @override
  String get pdfStatMinutes => 'ХВ / ТРЕНУВАННЯ';

  @override
  String pdfMinutes(int n) {
    return '≈ $n хв';
  }

  @override
  String get workoutNotesTitle => 'Нотатки до вправи';

  @override
  String get workoutNoteEvery => 'Щоразу';

  @override
  String get workoutNoteNext => 'Наступного разу';

  @override
  String get workoutNoteEveryHint => 'Показується щоразу. Зручно для налаштувань сидіння чи блока.';

  @override
  String get workoutNoteNextHint => 'З’явиться лише наступного разу, потім зникне.';

  @override
  String workoutNoteFromLast(String date) {
    return 'З минулого разу · $date';
  }

  @override
  String get workoutNoteHint => 'Сидіння на 2, блок на 19…';

  @override
  String get notePinWorkout => 'Показувати на тренуванні';

  @override
  String get assistedSetting => 'Гравітрон';

  @override
  String get assistedSettingHint => 'Вага допомагає, тож менше, краще: рекорди й підказки йдуть униз.';

  @override
  String get assistedRecordHint => 'Найменше допомоги';

  @override
  String get trainAgainLabel => 'Ще не тренувався? Нагадати знову';

  @override
  String get trainAgainOff => 'Ні';

  @override
  String trainAgainAfter(int n) {
    return '+$n год';
  }

  @override
  String get trainAgainHint => 'Лише раз і лише якщо цього дня ти ще не записав тренування.';

  @override
  String get notifTrainAgainBody => 'Ще є час потренуватися сьогодні.';

  @override
  String nextDeload(int n) {
    return 'легше: $n тренування поспіль без усіх повторів';
  }

  @override
  String get historyTitle => 'Історія';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ТРЕНУВАННЯ',
      many: '$n ТРЕНУВАНЬ',
      few: '$n ТРЕНУВАННЯ',
      one: '$n ТРЕНУВАННЯ',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Цього місяця тренувань немає';

  @override
  String get historyEmptyHint => 'Гортай убік або тисни стрілки, щоб побачити інші місяці.';

  @override
  String historyMore(int n) {
    return 'ще $n';
  }

  @override
  String get stopwatch => 'Секундомір';

  @override
  String get proteinSource => 'Джерело білка';

  @override
  String get proteinMixedShort => 'Змішаний';

  @override
  String get kcalActive => 'активні';

  @override
  String get kcalEstimated => 'оцінка';

  @override
  String get kcalYours => 'ваше значення';

  @override
  String kcalTotalRest(String value) {
    return '$value загалом, з урахуванням витрат у спокої';
  }

  @override
  String get inclineLabel => 'Нахил';

  @override
  String get kcalUseOwn => 'Вказати своє';

  @override
  String get kcalBackToEstimate => 'Повернути оцінку';

  @override
  String get kcalNeedsData => 'Додайте дистанцію і час, щоб оцінити калорії';

  @override
  String get kcalHowEstimated => 'Оцінка за дистанцією, часом, нахилом і вашою вагою (формула ACSM).';

  @override
  String get kcalOwnTitle => 'Активні калорії';

  @override
  String get planMine => 'Мій план';

  @override
  String get planNew => 'Новий план';

  @override
  String get planSaveWeek => 'Зберегти цей тиждень';

  @override
  String get planSaveWeekHint => 'Збережіть поточний тиждень як план, до якого можна повернутися';

  @override
  String get planEmptyWeek => 'Почати порожній тиждень';

  @override
  String get planEmptyWeekHint => 'Поточний тиждень залишиться збереженим як план';

  @override
  String get planName => 'Назва плану';

  @override
  String get planRename => 'Перейменувати';

  @override
  String get planDelete => 'Видалити план';

  @override
  String get plansHint => 'Зміни тижня зберігаються в обраному плані';

  @override
  String get progression => 'Прогресія';

  @override
  String get progManual => 'Вручну';

  @override
  String get progManualHint => 'Без підказок: ви самі обираєте кожну вагу.';

  @override
  String get progLinear => 'Лінійна';

  @override
  String get progLinearHint => 'Виконали всі повторення, вага зростає.';

  @override
  String get progDouble => 'Подвійна прогресія';

  @override
  String get progDoubleHint => 'Більше повторень до верхньої межі, потім більша вага.';

  @override
  String get progVolume => 'Повтори, підходи й вага';

  @override
  String get progVolumeHint => 'Повтори до верху, потім ще підхід, потім більша вага.';

  @override
  String get progAmrap => 'Останній підхід до відмови';

  @override
  String get progAmrapHint => 'Останній підхід: скільки зможете. Подвоїте ціль, вага зросте вдвічі.';

  @override
  String get progStep => 'Крок ваги';

  @override
  String get progRange => 'Діапазон повторень';

  @override
  String get progSets => 'Підходи';

  @override
  String get progDeload => 'Легше після';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n невдач', one: '1 невдачі');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Знизити на';

  @override
  String get progApply => 'Заповнювати наступне тренування';

  @override
  String get progApplyHint => 'Вимкнено: лише підказка.';

  @override
  String get nextMoreReps => 'та сама вага, на повтор більше';

  @override
  String get nextAddSet => 'на підхід більше';

  @override
  String get nextAmrap => 'останній підхід: скільки зможете';

  @override
  String fillDay(String amount) {
    return 'Доповни день · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return 'Залишиться $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Залишиться $kcal і $grams г білка';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal понад ціль';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit на день';
  }

  @override
  String get byZone => 'За зонами';

  @override
  String get importAlreadyHave => 'Ці програми у вас уже є. Можна додати їх ще раз як копію.';

  @override
  String get importAsCopy => 'Додати копію';

  @override
  String get routineExerciseNote => 'Нотатка програми';

  @override
  String get importRoutineNotes => 'Додати відсутні нотатки програми';

  @override
  String get routineNotesAdded => 'Нотатки програми додано';

  @override
  String get importOwned => 'Уже є';

  @override
  String get setDuplicated => 'Підхід скопійовано';

  @override
  String get setTypeCluster => 'Кластер';

  @override
  String get setTypeClusterInfo =>
      'Підхід, розбитий на короткі блоки з паузою 15–30 секунд. Записуйте загальну кількість повторень.';

  @override
  String timesBodyweight(String value) {
    return '$value× вашої ваги';
  }

  @override
  String get archiveRoutine => 'Архівувати програму';

  @override
  String get routineArchived => 'Програму архівовано';

  @override
  String get archivedRoutines => 'Архів';

  @override
  String get autoBackup => 'Автокопія';

  @override
  String get autoBackupHint =>
      'Зберігає ZIP з усіма даними у вибрану папку. Синхронізуйте її з Nextcloud, Syncthing чи іншим застосунком, щоб копія була не лише на телефоні.';

  @override
  String get autoBackupFolder => 'Вибрати папку';

  @override
  String get autoBackupNoFolder => 'Папку не вибрано';

  @override
  String get autoBackupOff => 'Вимкнено';

  @override
  String get autoBackupWorkout => 'Після кожного тренування';

  @override
  String get autoBackupDaily => 'Раз на день';

  @override
  String get autoBackupWeekly => 'Раз на тиждень';

  @override
  String get autoBackupOnLeave => 'Коли виходите із застосунку';

  @override
  String get autoBackupKeep => 'Зберігати копій';

  @override
  String get autoBackupNow => 'Зробити копію зараз';

  @override
  String autoBackupLast(String when) {
    return 'Остання копія $when';
  }

  @override
  String get autoBackupNever => 'Копій ще немає';

  @override
  String get autoBackupLost => 'Не вдалося зберегти останню копію. Виберіть папку знову.';

  @override
  String get autoBackupSaved => 'Копію збережено';

  @override
  String get prepPortions => 'Порції';

  @override
  String get rotationAddRest => 'Додати день відпочинку';

  @override
  String get rotationRestHint => 'Сам зміниться наступного дня';

  @override
  String get rotationRestToday => 'Сьогодні';

  @override
  String get rotationSkipRest => 'Пропустити цей відпочинок';

  @override
  String rotationRestUpNext(String name) {
    return 'Далі: $name';
  }

  @override
  String get trainAnyway => 'Все одно тренуватися';

  @override
  String get healthTitle => 'Здоров\'я';

  @override
  String get healthSetting => 'Дані про здоров\'я';

  @override
  String get healthSettingHint => 'Дані Health Connect у Прогресі';

  @override
  String get healthPickTitle => 'Дані про здоров\'я';

  @override
  String get healthPickHint =>
      'Виберіть, що брати з Health Connect. Android запитає один раз для кожного. Дані лише читаються й ніколи не залишають телефон.';

  @override
  String get healthGroupHeart => 'Серце';

  @override
  String get healthGroupVitals => 'Показники';

  @override
  String get healthGroupActivity => 'Активність';

  @override
  String get healthRestingHr => 'Пульс у спокої';

  @override
  String get healthHeartRate => 'Середній пульс';

  @override
  String get healthHrv => 'Варіабельність пульсу';

  @override
  String get healthSpo2 => 'Кисень у крові';

  @override
  String get healthRespiration => 'Частота дихання';

  @override
  String get healthBloodPressure => 'Тиск';

  @override
  String get healthTemperature => 'Температура тіла';

  @override
  String get healthSleep => 'Сон';

  @override
  String get healthDistance => 'Дистанція';

  @override
  String get healthFloors => 'Пройдено поверхів';

  @override
  String get healthElevation => 'Набір висоти';

  @override
  String get healthActiveKcal => 'Активні калорії';

  @override
  String get healthNoData => 'Поки немає даних';

  @override
  String get healthReadFailed => 'Не вдалося прочитати';

  @override
  String get healthAllow => 'Торкніться, щоб дозволити';

  @override
  String get healthLast7 => 'Останні 7 днів';

  @override
  String get healthAvg30 => 'Середнє за 30 днів';

  @override
  String get healthLow => 'Мінімум';

  @override
  String get healthHigh => 'Максимум';

  @override
  String get healthFrom => 'З Health Connect · останні 30 днів';

  @override
  String get healthBpm => 'уд/хв';

  @override
  String get healthBreaths => 'вд/хв';

  @override
  String get weekTab => 'Тиждень';

  @override
  String get muscleSetsList => 'Підходи за м\'язами';

  @override
  String get fatTrans => 'Транс';

  @override
  String get fatTypesHint => 'Необов’язково. Залиш порожнім те, чого немає на етикетці.';

  @override
  String get sessionPhotos => 'Фото тренування';

  @override
  String get sessionPhotosAdd => 'Додати фото';

  @override
  String get sessionPhotosHint => 'Вони зберігаються й у «Твої фото».';

  @override
  String get ladderTitle => 'Прогресія';

  @override
  String get ladderHint =>
      'Розставте кроки від легкого до важкого. Коли зробите 3 підходи по 8 два тренування поспіль (5 у повільних), GymMane запропонує наступний.';

  @override
  String get ladderBuiltIn =>
      'Базується на прогресії застосунку. Додайте, приберіть або переставте кроки, і вона стане прогресією цього тренування.';

  @override
  String get ladderNone => 'Поки немає. Торкніться, щоб створити.';

  @override
  String ladderStep(int n, int total) {
    return 'Крок $n з $total';
  }

  @override
  String get ladderAdd => 'Додати крок';

  @override
  String get ladderInRoutine => 'У тренуванні';

  @override
  String get ladderClear => 'Взяти із застосунку';

  @override
  String get ladderPick => 'Виберіть крок';

  @override
  String get periodWeek => 'цього тижня';

  @override
  String get periodMonth => 'цього місяця';

  @override
  String get periodYear => 'цього року';

  @override
  String get periodAll => 'за весь час';

  @override
  String get settingsSearch => 'Пошук у налаштуваннях';

  @override
  String get settingsNoResults => 'Немає налаштування з такою назвою';

  @override
  String get settingsGroupApp => 'Ваш застосунок';

  @override
  String get settingsGroupHome => 'Головна й додатково';

  @override
  String get settingsGroupData => 'Дані й допомога';

  @override
  String get healthAllowAll => 'Увімкнути все';

  @override
  String get healthSeeAll => 'Переглянути все';

  @override
  String get healthPinTitle => 'На картці';

  @override
  String get healthPinHint => 'Виберіть до 3 для картки «Прогрес».';

  @override
  String get blurSetting => 'Ефекти розмиття';

  @override
  String get blurSettingHint => 'Вимкніть, якщо телефон гальмує';

  @override
  String get lowEndTitle => 'На телефоні мало пам\'яті';

  @override
  String get lowEndBody => 'Без розмиття все працює плавніше. Повернути можна в Налаштування → Загальні.';

  @override
  String get lowEndOff => 'Вимкнути розмиття';

  @override
  String get lowEndKeep => 'Залишити';

  @override
  String get momentsThisMonth => 'Цього місяця';

  @override
  String get momentsDays => 'Дні з фото';

  @override
  String get awardsPick => 'Вибрати для профілю';

  @override
  String get awardsPickHint => 'Торкніться тих, що хочете бачити в профілі';

  @override
  String get gymPassPicture => 'Зберегти фото коду';

  @override
  String get gymPassPictureHint => 'Для кодів, які застосунок не читає: показує фото на повній яскравості';

  @override
  String get gymPassPictureFormat => 'Фото';

  @override
  String get gymPassUsePicture => 'Зберегти фото';

  @override
  String get gymPassChangePicture => 'Змінити фото';

  @override
  String get cropTitle => 'Обріжте код';

  @override
  String get cropHint => 'Потягніть кути, щоб лишився тільки код';

  @override
  String get rotatePhoto => 'Повернути';

  @override
  String get cardioNoSets => 'Кардіо не входить у тижневі підходи на м’яз';

  @override
  String get countsAsWater => 'Зараховується як вода';

  @override
  String get countsAsWaterHint => 'Для коктейлів на воді: запис додається й до твоєї води';

  @override
  String get waterPerServing => 'Вода на порцію';

  @override
  String get estOneRm => 'розрахунковий 1ПМ';

  @override
  String get newInWorkout => 'Нове в цьому тренуванні';

  @override
  String newInWorkoutHint(String routine) {
    return 'Додай його до $routine з підходами, які щойно зробив. Решта програми не зміниться.';
  }

  @override
  String get addedToRoutine => 'Додано';

  @override
  String get addShort => 'Додати';

  @override
  String get allTimeLifted => 'ПІДНЯТО';

  @override
  String get pctBodyweight => '% від ваги тіла';

  @override
  String get ofBodyweight => 'від твоєї ваги';

  @override
  String get recoveryStateMid => 'Відновлюється';

  @override
  String get recoveryStateReady => 'Готовий';

  @override
  String recoveringIn(String time) {
    return 'Відновиться через $time';
  }

  @override
  String readyIn(String time) {
    return 'Готовий через $time';
  }

  @override
  String get recoveryReadyNow => 'Можна тренувати знову';

  @override
  String get restAfterThisSet => 'Відпочинок після цього підходу';

  @override
  String restUsual(String time) {
    return 'Зазвичай: $time';
  }

  @override
  String get restJustToday => 'Лише для цього підходу, сьогодні';

  @override
  String get restUseUsual => 'Повернути звичайний відпочинок';

  @override
  String get restChange => 'Змінити';

  @override
  String get noRestTimer => 'Без таймера';

  @override
  String get sessionMuscles => 'М’язи цього тренування';

  @override
  String get sessionMusclesHint =>
      'Бліде ще попереду, яскраве вже зроблено. Підходи на м’яз, допоміжні рахуються наполовину.';

  @override
  String get miniBodySetting => 'Мала карта м’язів у програмах';

  @override
  String get miniBodySettingHint => 'Мʼязи кожної програми';

  @override
  String get balanceTitle => 'Баланс сили';

  @override
  String get balanceWhy => 'Як це працює';

  @override
  String get balanceGood => 'Базові вправи в балансі';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift відстає: бракує близько $gap';
  }

  @override
  String get balanceHint =>
      'Порівнює твої розрахункові 1ПМ за останні 4 місяці з класичними пропорціями: присід 100%, станова 120%, жим лежачи 75%, тяга в нахилі 52%, жим стоячи 45%. Вправа значно нижче за інші зазвичай слабке місце.';

  @override
  String get balanceEven => 'У балансі';

  @override
  String get balanceBehindShort => 'Відстає';

  @override
  String get balanceAheadShort => 'Попереду';

  @override
  String get holdProgress => 'Прогрес за часом';

  @override
  String get holdProgressHint => 'Додає секунди, коли витримуєш усі підходи';

  @override
  String holdProgressOn(int s) {
    return '+$s с щоразу, коли витримуєш усі підходи';
  }

  @override
  String get paceTitle => 'Темп за тиждень';

  @override
  String get paceOn => 'У темпі';

  @override
  String get paceTooFast => 'Швидше за твій діапазон';

  @override
  String get paceTooSlow => 'Повільніше за твій діапазон';

  @override
  String get paceWrongWay => 'У протилежний бік';

  @override
  String get paceDrifting => 'Коливається більше, ніж дозволяє підтримка';

  @override
  String get paceSetAim => 'Торкнись, щоб вибрати ціль';

  @override
  String get paceBasis => 'Тренд зважувань за останні 3 тижні, щоб солона вечеря тебе не обдурила.';

  @override
  String get paceAimTitle => 'Яка твоя ціль?';

  @override
  String get paceAimHint => 'Картка скаже, чи підходить темп';

  @override
  String get paceLose => 'Схуднути';

  @override
  String get paceHold => 'Тримати';

  @override
  String get paceGain => 'Набрати';

  @override
  String get paceAuto => 'Автоматично';

  @override
  String get paceLoseRange => '0,5–1% ваги на тиждень';

  @override
  String get paceHoldRange => 'У межах 0,25% на тиждень';

  @override
  String get paceGainRange => '0,25–0,5% ваги на тиждень';

  @override
  String get paceAutoHint => 'За твоєю цільовою вагою';

  @override
  String get weekShort => 'тиж.';

  @override
  String get weightStack => 'Стек ваги';

  @override
  String get weightStackHint =>
      'Справжні ваги цього тренажера. Кнопки + і −, прогрес і розвантаження потрапляють лише на них.';

  @override
  String get weightStackOff => 'Вимкнено: звичайний крок ваги';

  @override
  String get stackFrom => 'Від';

  @override
  String get stackTo => 'До';

  @override
  String get stackEvery => 'Кожні';

  @override
  String get stackFill => 'Заповнити стек';

  @override
  String get stackTapToFix => 'Торкнись ваги, щоб виправити дивну або прибрати.';

  @override
  String get stackAddWeight => 'Додати вагу';

  @override
  String get stackEditWeight => 'Вага на штифті';

  @override
  String get stackClear => 'Прибрати стек';

  @override
  String stackCount(int n) {
    return 'Ваг: $n';
  }

  @override
  String get healthLinksTitle => 'З твоїми тренуваннями';

  @override
  String get healthLinkHeart => 'Пульс із годинника';

  @override
  String get healthLinkHeartHint =>
      'Середній і максимальний пульс кожного тренування, з будь-якого годинника';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Зважування з інших застосунків';

  @override
  String get healthLinkWeightHint =>
      'Зважування з ваг за останні 30 днів. Ніколи не замінює те, що ти ввів сам.';

  @override
  String get healthLinkDenied => 'Health Connect не дав дозволу';

  @override
  String get healthOpenSettings => 'Відкрити';

  @override
  String hrMaxShort(int bpm) {
    return 'макс. $bpm';
  }

  @override
  String get setNote => 'Нотатка до підходу';

  @override
  String get setNoteHint => 'Хват, дискомфорт, підказка, що спрацювала…';

  @override
  String setNoteLast(String note) {
    return 'Минулого разу: $note';
  }

  @override
  String get lastTimeNotes => 'Минулого разу';

  @override
  String setNoteLine(int n, String note) {
    return 'Підхід $n · $note';
  }

  @override
  String get newMeasure => 'Новий замір';

  @override
  String get newMeasureHint => 'Що хочеш відстежувати: зап’ястя, пульс у спокої, воду в тілі…';

  @override
  String get measureKindLength => 'Довжина';

  @override
  String get measureKindLengthHint => 'У см або дюймах, як інші';

  @override
  String get measureKindOther => 'Інше';

  @override
  String get measureKindOtherHint => 'Зі своєю одиницею';

  @override
  String get measureUnit => 'Одиниця';

  @override
  String get measureUnitHint => 'мм, уд/хв, кг…';

  @override
  String get measureNameHint => 'Зап’ястя, пульс у спокої…';

  @override
  String get measureRename => 'Перейменувати';

  @override
  String measureDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get measureDeleteBody => 'Усі записані значення теж зникнуть.';

  @override
  String get measureDelete => 'Видалити цей замір';

  @override
  String get measureEvery => 'Нагадувати про заміри';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Через $n дня',
      many: 'Через $n днів',
      few: 'Через $n дні',
      one: 'Завтра',
      zero: 'Сьогодні',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Час заміритися';

  @override
  String get notifMeasureChannel => 'Заміри тіла';

  @override
  String get notifMeasureChannelWhy => 'Нагадування, коли час знову заміритися.';

  @override
  String get notifMeasureTitle => 'Час заміритися';

  @override
  String notifMeasureBody(int n) {
    return 'Минуло днів: $n. Те саме місце, той самий час дня.';
  }

  @override
  String get healthLinkWrite => 'Зберігати тренування';

  @override
  String get healthLinkWriteHint =>
      'Кожне завершене тренування йде в Health Connect із часом і типом, щоб інші застосунки теж його враховували. Також надішле останні 30 днів.';

  @override
  String get healthWorkoutTitle => 'Тренування';

  @override
  String get circuits => 'Кругові на час';

  @override
  String get circuitsHint => 'Робота й відпочинок за таймером, коло за колом';

  @override
  String get newCircuit => 'Нове кругове';

  @override
  String get editCircuit => 'Змінити кругове';

  @override
  String get circuitDefaultName => 'Кругове';

  @override
  String get circuitNameHint => 'Назва, як Фінішер на прес';

  @override
  String get circuitRounds => 'Кола';

  @override
  String get circuitRoundRest => 'Відпочинок між колами';

  @override
  String get circuitWork => 'Робота';

  @override
  String get circuitRest => 'Відпочинок';

  @override
  String get circuitAdd => 'Додати вправу';

  @override
  String get circuitEmpty =>
      'Додай вправи в тому порядку, у якому їх робитимеш. Одна може бути двічі, як бічна планка на кожен бік.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps вправи',
      many: '$steps вправ',
      few: '$steps вправи',
      one: '1 вправа',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds кола',
      many: '$rounds кіл',
      few: '$rounds кола',
      one: '1 коло',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Почати';

  @override
  String get circuitGetReady => 'Приготуйся';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Коло $n з $total';
  }

  @override
  String circuitNext(String name) {
    return 'Далі: $name';
  }

  @override
  String get circuitFinishLine => 'Остання, і все';

  @override
  String get circuitDone => 'Кругове готове';

  @override
  String circuitDoneBody(String time) {
    return '$time · збережено в історії';
  }

  @override
  String get circuitStopTitle => 'Зупинити кругове?';

  @override
  String get circuitStopBody => 'Усе, що вже зроблено, збережеться в історії.';

  @override
  String get circuitStop => 'Зупинити';

  @override
  String get circuitKeepGoing => 'Продовжити';

  @override
  String circuitDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get circuitDeleteBody => 'Тренування, вже зроблені з ним, залишаться в історії.';

  @override
  String get circuitPickExercise => 'Обери вправу';

  @override
  String get circuitNoSteps => 'Додай хоча б одну вправу';

  @override
  String get circuitPrevious => 'Назад';

  @override
  String get circuitUpNext => 'Зараз буде';

  @override
  String get foodGroupNew => 'Нова категорія';

  @override
  String get foodGroupHint => 'Готові страви, заморожене…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n продукту',
      many: '$n продуктів',
      few: '$n продукти',
      one: '$n продукт',
      zero: 'Ще немає продуктів',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'Видалити $name?';
  }

  @override
  String get foodGroupDeleteBody => 'Твої продукти залишаться, просто без цієї категорії.';

  @override
  String onbHello(String name) {
    return 'Привіт, $name';
  }

  @override
  String get onbPlaceHero => 'вправ тобі доступно';

  @override
  String get settingsRests => 'Відпочинок';

  @override
  String get settingsDuring => 'Під час тренування';

  @override
  String get settingsLook => 'Вигляд';

  @override
  String get importCardTitle => 'Перенесіть сюди свої тренування';

  @override
  String get importCardBody => 'З Hevy, Strong, FitNotes та інших';

  @override
  String get checkInTitle => 'Як ти почувався?';

  @override
  String get checkInSleep => 'Сон';

  @override
  String get checkInEnergy => 'Енергія';

  @override
  String get checkInSkip => 'Необов’язково';

  @override
  String get checkInLevel1 => 'Жахливо';

  @override
  String get checkInLevel2 => 'Слабко';

  @override
  String get checkInLevel3 => 'Нормально';

  @override
  String get checkInLevel4 => 'Добре';

  @override
  String get checkInLevel5 => 'Чудово';

  @override
  String get checkInSetting => 'Сон і енергія';

  @override
  String get checkInSettingHint => 'Питати після кожного тренування';

  @override
  String get readinessTitle => 'Сон і енергія';

  @override
  String get readinessWaiting => 'Продовжуй оцінювати тренування';

  @override
  String get readinessWaitingHint =>
      'Після кількох добрих і поганих днів ти побачиш, як вони змінюють твої ваги.';

  @override
  String readinessSleepLess(int n) {
    return 'У дні з поганим сном ти піднімаєш на $n% менше';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Цікаво: у дні з поганим сном ти піднімаєш на $n% більше';
  }

  @override
  String get readinessSleepNone => 'Сон майже не впливає на твої ваги';

  @override
  String readinessEnergyLess(int n) {
    return 'У дні з низькою енергією ти піднімаєш на $n% менше';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'У дні з низькою енергією ти все одно піднімаєш на $n% більше';
  }

  @override
  String get readinessEnergyNone => 'Енергія майже не впливає на твої ваги';

  @override
  String get readinessHint => 'Порівнює кожен оцінений 1ПМ з твоїм найкращим за попередні 90 днів.';

  @override
  String get readinessLast30 => 'Середнє за останні 30 днів';

  @override
  String get kindSport => 'Спорт';

  @override
  String get clearWorkouts => 'Видалити лише тренування';

  @override
  String get clearWorkoutsNone => 'Немає тренувань для видалення';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Видалити $n тренування?',
      many: 'Видалити $n тренувань?',
      few: 'Видалити $n тренування?',
      one: 'Видалити $n тренування?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Зникнуть історія, рекорди й медалі. Залишаться програми, вправи, фото, заміри, харчування й налаштування. Спершу зроби резервну копію, якщо захочеш їх повернути.';

  @override
  String get clearWorkoutsConfirm => 'Видалити тренування';

  @override
  String get clearWorkoutsDone => 'Тренування видалено';

  @override
  String get reportTitle => 'Звіт';

  @override
  String get reportHint => 'Вибери дати й поділися PDF або CSV';

  @override
  String get reportCustom => 'Інше';

  @override
  String get reportPickRange => 'Вибрати дати';

  @override
  String get reportEmpty => 'Між цими датами нічого не записано.';

  @override
  String get reportKicker => 'ЗВІТ ПРО ТРЕНУВАННЯ';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n днів',
      few: '$n дні',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'ТРЕНУВАННЯ';

  @override
  String get reportPerWeek => 'НА ТИЖДЕНЬ';

  @override
  String get reportHours => 'ГОДИНИ';

  @override
  String get reportVsPrev => 'Відсотки порівнюються з такою ж кількістю днів одразу перед цим.';

  @override
  String get reportRecords => 'Нові рекорди';

  @override
  String get reportLifts => 'Вправи';

  @override
  String get reportSessionsCol => 'ДНІ';

  @override
  String get reportBestCol => 'НАЙКРАЩИЙ 1ПМ';

  @override
  String get reportChangeCol => 'ЗМІНА';

  @override
  String get reportBestHint =>
      'Найкращий 1ПМ оцінюється за твоїми підходами. Зміна порівнює перший і останній день вправи в цьому звіті.';

  @override
  String get reportMuscles => 'Підходи на м’яз';

  @override
  String get reportBody => 'Тіло й відновлення';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Харчування · середнє за $n дня',
      many: 'Харчування · середнє за $n днів',
      few: 'Харчування · середнє за $n дні',
      one: 'Харчування · середнє за $n день',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n нового рекорду',
      many: '$n нових рекордів',
      few: '$n нові рекорди',
      one: '$n новий рекорд',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n вправи',
      many: '$n вправ',
      few: '$n вправи',
      one: '$n вправа',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal і $protein г білка на день · записано днів: $days';
  }

  @override
  String get reportShareCsv => 'Експорт CSV';

  @override
  String get reportChooseCsv => 'Виберіть, якими CSV-файлами поділитися.';

  @override
  String get reportWeighIns => 'Зважування';

  @override
  String get reportSessionDetails => 'Подробиці тренувань';

  @override
  String get reportShareCsvBoth => 'Експорт CSV (тренування й харчування)';

  @override
  String fastMinutes(int n) {
    return '$n хв';
  }

  @override
  String fastHours(int n) {
    return '$n год';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h год $m хв';
  }

  @override
  String get fastTracker => 'Інтервальне голодування';

  @override
  String fastTitle(int fast, int eat) {
    return 'Голодування $fast:$eat';
  }

  @override
  String get fastOptions => 'Налаштування голодування';

  @override
  String get fastWindowOpen => 'Вікно харчування відкрите';

  @override
  String get fastLeft => 'Залишилося';

  @override
  String get fastDoneLabel => 'Ціль досягнуто';

  @override
  String get fastIdle => 'Запусти після останнього прийому їжі';

  @override
  String fastLast(String time) {
    return 'Останнє голодування: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n поспіль';
  }

  @override
  String fastReached(String time) {
    return '$time понад ціль';
  }

  @override
  String fastEndsAt(String time) {
    return 'Закінчується о $time';
  }

  @override
  String fastSince(String time) {
    return 'З $time';
  }

  @override
  String get fastStartedAt => 'Коли ти почав голодування?';

  @override
  String get fastStart => 'Почати голодування';

  @override
  String fastFromMeal(String time) {
    return 'З $time';
  }

  @override
  String get fastEnd => 'Завершити голодування';

  @override
  String get fastCancel => 'Скасувати це голодування';

  @override
  String get fastPlan => 'План голодування';

  @override
  String get fastPlanHint => 'Години голодування : години харчування';

  @override
  String get fastThisWeek => 'Останні 7 днів';

  @override
  String get fastCount => 'Голодування';

  @override
  String get fastReachedCount => 'Досягнуто';

  @override
  String get fastAverage => 'У середньому';

  @override
  String get fastHistory => 'Нещодавні голодування';

  @override
  String get notifFastLiveChannel => 'Голодування триває';

  @override
  String get notifFastLiveChannelWhy => 'Тихий зворотний відлік, поки ти голодуєш.';

  @override
  String get notifRecoveryChannel => 'Таймер відновлення';

  @override
  String get notifRecoveryChannelWhy => 'Повідомляє про завершення етапу сауни або занурення в холодну воду';

  @override
  String get notifRecoveryLiveChannel => 'Триває відновлення';

  @override
  String get notifRecoveryLiveChannelWhy => 'Показує таймер сауни або занурення в холодну воду.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'Час досягнення цілі — $time';
  }

  @override
  String get notifRecoveryGoal => 'Цілі досягнуто';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done завершено · зараз: $next';
  }

  @override
  String get notifFastChannel => 'Голодування';

  @override
  String get notifFastChannelWhy => 'Повідомляє, коли голодування завершено.';

  @override
  String get notifFastLiveTitle => 'Голодування';

  @override
  String notifFastLiveBody(String time) {
    return 'Вікно харчування відкриється о $time';
  }

  @override
  String get notifFastDoneTitle => 'Голодування завершено';

  @override
  String notifFastDoneBody(int n) {
    return '$n год. Вікно харчування відкрите.';
  }

  @override
  String get newExerciseHint => 'Потрібна лише назва. Решта допомагає, але її можна додати пізніше.';

  @override
  String get supportThanksTitle => 'Дякую, що ти тут 🤍';

  @override
  String get supportThanksBody =>
      'GymMane безкоштовний і завжди таким буде, без реклами й підступів.\n\nЯкщо він допомагає тобі тренуватися, пригости мене кавою, це підніме мені настрій ☕\nА якщо не можеш, нічого страшного: зірка на GitHub теж ⭐';

  @override
  String get perfSetting => 'Продуктивність';

  @override
  String get perfSheetHint =>
      'Скільки ресурсів телефона використовує GymMane. Кожну частину можна змінити нижче.';

  @override
  String get perfLite => 'Ощадний';

  @override
  String get perfLiteHint => 'Без розмиття і зі спокійнішими рухами. Для телефонів, яким важко.';

  @override
  String get perfBalanced => 'Збалансований';

  @override
  String get perfBalancedHint => 'Розмиття й анімації без розряджання батареї.';

  @override
  String get perfMax => 'Максимальний';

  @override
  String perfMaxHint(int hz) {
    return 'Тонше розмиття та екран $hz Гц. Для флагманів.';
  }

  @override
  String get perfMaxHintNoHz => 'Тонше розмиття всюди. Для флагманів.';

  @override
  String get perfCustom => 'Власний';

  @override
  String get perfTweak => 'Тонке налаштування';

  @override
  String get perfFine => 'Тонке розмиття';

  @override
  String get perfFineHint => 'М\'якші краї та чіткіше тло за панелями';

  @override
  String perfHz(int hz) {
    return 'Екран $hz Гц';
  }

  @override
  String get perfHzHint => 'Усе прокручується плавніше, за трохи більшої витрати батареї';

  @override
  String get lowEndLiteBody =>
      'В ощадному режимі (без розмиття, спокійніші рухи) на ньому буде плавніше. Змінити можна в Налаштування → Загальні → Продуктивність.';

  @override
  String get lowEndLiteOn => 'Увімкнути ощадний режим';

  @override
  String get dayOffHint => 'Серія й нагадування не чіпатимуть цей день';

  @override
  String get dayOffTrained => 'Я тренувався, просто не записав';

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
  String get dayOffSick => 'Хвороба';

  @override
  String get dayOffTravel => 'Подорож';

  @override
  String get dayOffInjury => 'Травма';

  @override
  String get dayOffRest => 'Відпочинок';

  @override
  String get altsTitle => 'Заміни';

  @override
  String get altsHint => 'На випадок, якщо тренажер зайнятий';

  @override
  String altsPickHint(int count) {
    return 'Обери до $count. Якщо тренажер зайнятий, заміниш одним дотиком.';
  }

  @override
  String get placeDumbbells => 'Гантелі';

  @override
  String get dumbbellsHint =>
      'Вага однієї гантелі. Прогресія та кнопки + і − тут потраплятимуть лише на ці значення.';

  @override
  String get dumbbellOther => 'Інша вага';

  @override
  String get tuneTitle => 'Сьогоднішній обсяг';

  @override
  String get tuneHint => 'Розкажи, як почувався кожен м\'яз, і я підлаштую підходи на наступний раз.';

  @override
  String get tuneLess => 'Замало';

  @override
  String get tuneRight => 'Якраз';

  @override
  String get tuneMore => 'Забагато';

  @override
  String tuneNext(String sets, String name) {
    return 'Наступного разу: $sets для $name';
  }

  @override
  String get tuneSame => 'Наступного разу без змін';

  @override
  String get tuneSetting => 'Підходи під кожен м\'яз';

  @override
  String get tuneSettingHint => 'Після тренування оціни кожен м\'яз, і підходи підлаштуються';

  @override
  String insightLoad(int pct) {
    return 'На $pct % більше підходів, ніж у твій звичайний тиждень. Стеж за відновленням.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: без навантаження $days дн.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Ти більше штовхаєш, ніж тягнеш: $a підходів проти $b за чотири тижні.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Ти більше тягнеш, ніж штовхаєш: $a підходів проти $b за чотири тижні.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: на $pct % сильніше, ніж минулого місяця.';
  }

  @override
  String recapPull(String month) {
    return 'Тягни далі, щоб побачити свій $month';
  }

  @override
  String get recapRelease => 'Відпусти';

  @override
  String recapHi(String name) {
    return 'Привіт, $name';
  }

  @override
  String recapReady(String month) {
    return 'Подивимось, що ти зробив за $month?';
  }

  @override
  String get recapGo => 'Поїхали';

  @override
  String recapEmpty(String month) {
    return 'За $month ще немає тренувань. Перше все відкриє.';
  }

  @override
  String get recapClose => 'Закрити';

  @override
  String get recapShare => 'Поділитися';

  @override
  String get recapWorkoutsKicker => 'Цього місяця в тебе';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'тренування',
      many: 'тренувань',
      few: 'тренування',
      one: 'тренування',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'За $n різних дня',
      many: 'За $n різних днів',
      few: 'За $n різні дні',
      one: 'За $n різний день',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Час під штангою';

  @override
  String recapLongest(String time, String date) {
    return 'Найдовше тренування: $time, $date';
  }

  @override
  String get recapVolumeKicker => 'Ти підняв';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Як підняти $count авто',
      one: 'Як підняти авто',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Найбільше: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'М\'яз місяця';

  @override
  String get recapRecordsKicker => 'Нові рекорди';

  @override
  String recapNoRecords(int n) {
    return 'Цього разу без рекордів, але підходів у скарбничці: $n.';
  }

  @override
  String get recapHabitKicker => 'Твій час';

  @override
  String recapHabitStart(String time) {
    return 'Зазвичай ти починаєш о $time';
  }

  @override
  String get recapShareKicker => 'Твій місяць, готовий до поширення';

  @override
  String get recapTickWorkouts => 'Тренування';

  @override
  String get recapTickTime => 'Час';

  @override
  String get recapTickVolume => 'Навантаження';

  @override
  String get recapTickRecords => 'Рекорди';

  @override
  String recapAvg(int n) {
    return 'У середньому $n хв на тренування';
  }

  @override
  String get recapLiftKicker => 'Вправа місяця';

  @override
  String get recapBest => 'Найкраще';

  @override
  String get recapTimes => 'Дні';

  @override
  String get recapDaysLabel => 'Дні';

  @override
  String get recapAvgLabel => 'Середнє';

  @override
  String recapCalendarLine(int workouts, int days) {
    return 'Тренувань: $workouts, днів: $days';
  }

  @override
  String get recapFavLabel => 'Твій день';

  @override
  String get recapWatermark => 'безкоштовний щоденник тренувань';

  @override
  String get recapTickSteps => 'Кроки';

  @override
  String get recapTickFood => 'Їжа';

  @override
  String get recapCardioKicker => 'Кардіо';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренування',
      many: '$n тренувань',
      few: '$n тренування',
      one: '$n тренування',
    );
    return '$minutes хв за $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n кардіотренування',
      many: '$n кардіотренувань',
      few: '$n кардіотренування',
      one: '$n кардіотренування',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Твій улюблений: $name';
  }

  @override
  String get recapStepsKicker => 'Ти пройшов';

  @override
  String get recapStepsWord => 'кроків';

  @override
  String recapStepsAvg(String value) {
    return 'У середньому $value на день';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Найкращий день: $value, $date';
  }

  @override
  String get recapFoodKicker => 'У твоїй тарілці';

  @override
  String get recapLiftRest => 'Слідом ідуть';

  @override
  String recapSameAs(String month) {
    return 'Так само, як за $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return 'На $value більше, ніж за $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return 'На $value менше, ніж за $month';
  }

  @override
  String get recapTickMedals => 'Медалі';

  @override
  String get recapTickSleep => 'Сон';

  @override
  String get recapMedalsKicker => 'Здобуті медалі';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'І ще $n', one: 'І ще одна');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Ти спав';

  @override
  String get recapSleepAvg => 'за ніч у середньому';

  @override
  String recapSleepBest(String value, String date) {
    return 'Найкраща ніч: $value, $date';
  }

  @override
  String get recapCardSummary => 'Підсумок';

  @override
  String get recapCardCalendar => 'Календар';

  @override
  String get recapCardLift => 'Вправа';

  @override
  String get recapPeakKicker => 'Твоє найважче тренування';

  @override
  String get recapTickPeak => 'Тренування';

  @override
  String get recapFreshKicker => 'Вперше цього місяця';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'нової вправи',
      many: 'нових вправ',
      few: 'нові вправи',
      one: 'нова вправа',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Нове';

  @override
  String get recapYearWorkoutsKicker => 'This year you trained';

  @override
  String get recapYearMuscleKicker => 'Muscle of the year';

  @override
  String get recapYearShareKicker => 'Your year, ready to share';

  @override
  String get recapYearLiftKicker => 'Exercise of the year';

  @override
  String get recapYearFreshKicker => 'First time this year';

  @override
  String get recapYearFoodStarKicker => 'Your food of the year';

  @override
  String recapBestMonth(String month, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    return 'Best month: $month, with $_temp0';
  }

  @override
  String recapStreak(int n) {
    return 'Днів поспіль: $n, твоя найдовша серія';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренування',
      many: '$n тренувань',
      few: '$n тренування',
      one: '$n тренування',
    );
    return 'Рік тому: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Цього місяця забуто: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'білка на день · ціль $goal г';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'У тарілці $n дня',
      many: 'У тарілці $n днів',
      few: 'У тарілці $n дні',
      one: 'У тарілці $n день',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Білок · г/день';

  @override
  String get recapFoodGoalDays => 'Ціль виконано';

  @override
  String get recapFoodWaterLabel => 'Вода/день';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n днів',
      few: '$n дні',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Твоя їжа місяця';

  @override
  String get onbSpeedTitle => 'Щоб усе працювало плавно';

  @override
  String get onbSpeedWhy =>
      'Схоже, твоєму телефону важко. Вимкни це, і все буде плавніше: спробуй і подивися на попередній перегляд.';

  @override
  String get onbSpeedMotion => 'Анімації';

  @override
  String get onbSpeedBlurHint => 'Матове скло за панелями й смугами';

  @override
  String get onbSpeedMotionHint => 'Екрани й панелі, що виїжджають';

  @override
  String get onbSpeedLater => 'Змінити можна будь-коли в Налаштування › Загальні › Продуктивність.';

  @override
  String get notifSoundSetting => 'Звуки сповіщень';

  @override
  String get notifSoundRowHint => 'Як звучить кожен тип нагадування';

  @override
  String get notifSoundHint =>
      'Обери звук для кожного типу нагадування. «З телефона» відкриває звуки телефона, і на більшості телефонів там можна додати власну пісню.';

  @override
  String get notifSoundTrain => 'Тренування';

  @override
  String get notifSoundFood => 'Їжа, добавки й голодування';

  @override
  String get notifSoundOther => 'Фото й заміри';

  @override
  String get notifSoundNormal => 'Звичайний';

  @override
  String get notifSoundPhone => 'З телефона';

  @override
  String get notifSoundSilent => 'Без звуку';

  @override
  String get notifSoundPhoneHint => 'Торкнися, щоб послухати. Зберігається одразу.';

  @override
  String get notifSoundMore => 'Інший файл…';

  @override
  String get notifSoundChange => 'Змінити';

  @override
  String get workoutNoteAdd => 'Закріплена нотатка: сидіння, хват, тренажер…';

  @override
  String get autoProgressSetting => 'Автопрогресія';

  @override
  String get autoProgressRowHint => 'Що вона пропонує на наступний раз';

  @override
  String get autoProgressOff => 'Вимкнено';

  @override
  String get autoProgressWeight => 'Додавати вагу';

  @override
  String get autoProgressReps => 'Додавати повторення';

  @override
  String get autoProgressHint =>
      'Коли ти починаєш тренування, GymMane заповнює наступний крок для кожної вправи. З «Додавати повторення» ти додаєш одне повторення на підхід до 12, потім вага зростає і ти знову починаєш з 8. Кожну вправу все одно можна налаштувати на її сторінці.';

  @override
  String get noteFolders => 'Папки';

  @override
  String get noteFolderNew => 'Нова папка';

  @override
  String get noteFolderEdit => 'Редагувати папку';

  @override
  String get noteFolderName => 'Назва папки';

  @override
  String get noteFolderLabel => 'Папка';

  @override
  String get noteFolderNone => 'Без папки';

  @override
  String get noteFolderDelete => 'Видалити папку?';

  @override
  String get noteFolderDeleteBody => 'Нотатки залишаться: вони просто вийдуть із папки.';

  @override
  String get foodArchivedToast => 'Продукт заархівовано';

  @override
  String get planArchivedToast => 'План заархівовано';

  @override
  String get suppArchivedToast => 'Добавку заархівовано';

  @override
  String get voiceSetting => 'Голос тренування';

  @override
  String get voiceSettingHint => 'Озвучує наступний підхід і відлічує кінець відпочинку голосом телефона';

  @override
  String get voiceHello => 'Голос увімкнено';

  @override
  String voiceRest(String time) {
    return 'Відпочинок $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Далі: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps повторень з $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps повторень';
  }

  @override
  String get voiceGo => 'Поїхали!';

  @override
  String get deloadSetting => 'Розвантажувальний тиждень';

  @override
  String get deloadOff => 'Ніколи';

  @override
  String deloadEvery(int weeks) {
    return 'Кожні $weeks тиж.';
  }

  @override
  String get deloadHint =>
      'Раз на кілька тижнів легший тиждень для відновлення: половина підходів і на 10 % менша вага. Цей тиждень не зараховується в прогресію.';

  @override
  String get deloadRowHint => 'Легкий тиждень раз на кілька тижнів';

  @override
  String get deloadNow => 'Розвантажувальний тиждень';

  @override
  String get deloadNowHint => 'Сьогодні половина підходів і на 10 % менша вага';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Через $weeks тижня',
      many: 'Через $weeks тижнів',
      few: 'Через $weeks тижні',
      one: 'Наступного тижня',
      zero: 'Цього тижня',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Тренуватися як звичайно';

  @override
  String get voiceSheetTitle => 'Як працює голос';

  @override
  String get voicePointRest => 'Коли ти відмічаєш підхід, він називає час відпочинку і що буде далі.';

  @override
  String get voicePointCount => 'Він відлічує 3, 2, 1 наприкінці відпочинку й кличе тебе назад.';

  @override
  String get voicePointPhone => 'Він використовує голос телефона і звучить поверх твоєї музики.';

  @override
  String get voiceTry => 'Спробувати голос';

  @override
  String get voiceNoEngine => 'На твоєму телефоні не ввімкнено синтезатор мовлення.';

  @override
  String get voiceNoLang => 'Немає голосу для твоєї мови. Завантаж його в налаштуваннях голосу телефона.';

  @override
  String get voiceOpenSettings => 'Налаштування голосу';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хвилини',
      many: '$count хвилин',
      few: '$count хвилини',
      one: '1 хвилина',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунди',
      many: '$count секунд',
      few: '$count секунди',
      one: '1 секунда',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'і';

  @override
  String get repRecordsTitle => 'Найкраща вага за повтореннями';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'капсули',
      many: 'капсул',
      few: 'капсули',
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
      other: 'мірної ложки',
      many: 'мірних ложок',
      few: 'мірні ложки',
      one: 'мірна ложка',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'краплі',
      many: 'крапель',
      few: 'краплі',
      one: 'крапля',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'порції',
      many: 'порцій',
      few: 'порції',
      one: 'порція',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'МО';

  @override
  String get suppLeft => 'Залишок';

  @override
  String get suppLeftHint => 'Необов\'язково';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Вистачить на $n дня',
      many: 'Вистачить на $n днів',
      few: 'Вистачить на $n дні',
      one: 'Вистачить на $n день',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n днів',
      few: '$n дні',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Закінчилося';

  @override
  String get lightSession => 'Легке тренування';

  @override
  String get lightSessionHint => 'Зберігається в історії та статистиці, але не змінює твої наступні цілі.';

  @override
  String get lightSessionNote => 'Не зараховується в прогресію';

  @override
  String get lightSessionOff => 'Вимкнути';

  @override
  String get eachSideRepsHint =>
      'Записуй повторення лівої та правої сторони окремо. Прогресія орієнтується на слабшу сторону.';

  @override
  String get repsLeftCol => 'ПОВТ. Л';

  @override
  String get repsRightCol => 'ПОВТ. П';

  @override
  String get repsLeftTitle => 'ПОВТОРЕННЯ ЛІВОРУЧ';

  @override
  String get repsRightTitle => 'ПОВТОРЕННЯ ПРАВОРУЧ';

  @override
  String sidesReps(int l, int r) {
    return 'Л$l П$r';
  }

  @override
  String get progSchemeTitle => 'Прогресія ваги';

  @override
  String get groupMoveUp => 'Перемістити групу вгору';

  @override
  String get groupMoveDown => 'Перемістити групу вниз';

  @override
  String get mealAiRow => 'Запитати ШІ';

  @override
  String get mealAiRowHint => 'Скопіюй запит, встав відповідь';

  @override
  String get mealAiTitle => 'Їжа з ШІ';

  @override
  String get mealAiSubtitle => 'Працює з будь-яким чат-ботом. Застосунок залишається офлайн.';

  @override
  String get mealAiStepAsk => 'Запитати';

  @override
  String get mealAiStepPaste => 'Вставити';

  @override
  String get mealAiWholeDay => 'Увесь день';

  @override
  String get mealAiTarget => 'Ціль';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Сьогодні в тебе залишилося $kcal і $protein г білка';
  }

  @override
  String get mealAiStyle => 'Твій смак';

  @override
  String get mealAiTagProtein => 'Багато білка';

  @override
  String get mealAiTagVeggie => 'Вегетаріанське';

  @override
  String get mealAiTagVegan => 'Веганське';

  @override
  String get mealAiTagNoGluten => 'Без глютену';

  @override
  String get mealAiTagNoLactose => 'Без лактози';

  @override
  String get mealAiTagQuick => 'Швидко';

  @override
  String get mealAiTagNoCook => 'Без готування';

  @override
  String get mealAiTagCheap => 'Бюджетно';

  @override
  String get mealAiNotesHint => 'Удома є… Не люблю… алергії…';

  @override
  String get mealAiOptions => 'Варіанти';

  @override
  String get mealAiCopy => 'Скопіювати запит';

  @override
  String get mealAiCopied => 'Запит скопійовано';

  @override
  String get mealAiCopiedHint => 'Встав його у свій ШІ й повернися сюди з відповіддю';

  @override
  String get mealAiShowText => 'Показати запит';

  @override
  String get mealAiHideText => 'Сховати запит';

  @override
  String get mealAiPasteHint => 'Встав сюди відповідь ШІ';

  @override
  String get mealAiReview => 'Перевірити відповідь';

  @override
  String get mealAiUnreadable => 'Я не знайшов у цьому тексті жодного продукту';

  @override
  String get mealAiUnreadableHint => 'Попроси ШІ надіслати лише JSON, одним блоком коду, у форматі запиту.';

  @override
  String get mealAiCopyFix => 'Скопіювати це речення';

  @override
  String mealAiOption(int n) {
    return 'Варіант $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Додати до: $meal';
  }

  @override
  String get mealAiAddDay => 'Додати на сьогодні';

  @override
  String get mealAiAddPick => 'Додати';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Додано $n продукту',
      many: 'Додано $n продуктів',
      few: 'Додано $n продукти',
      one: 'Додано $n продукт',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Зберегти як рецепт';

  @override
  String get mealAiSavePlan => 'Зберегти як план';

  @override
  String get mealAiRecipeSaved => 'Рецепт збережено';

  @override
  String get mealAiPlanSaved => 'План збережено';

  @override
  String get mealAiFlagEstimated => 'Оцінка ШІ';

  @override
  String get mealAiFlagAdjusted => 'Калорії виправлено за макросами';

  @override
  String get mealAiFlagDoubtful => 'Не сходиться, перевір';

  @override
  String get mealAiFlagNoValues => 'Немає поживної цінності';

  @override
  String get mealAiFlagNoAmount => 'Кількість не вказано';

  @override
  String get mealAiTruncated => 'Схоже, відповідь обрізано. Я залишив повні продукти.';

  @override
  String get mealAiAmount => 'Кількість';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Ціль $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Увімкни хоча б один продукт';

  @override
  String get cholesterolLabel => 'Холестерин';

  @override
  String get mealAiFlagMatched => 'Такий самий, як збережений продукт';

  @override
  String get mealAiNotSame => 'Не те саме';

  @override
  String get homeOrderRow => 'Порядок розділів';

  @override
  String get homeOrderHint => 'Утримуй і перетягуй, щоб змінити порядок на Головній.';

  @override
  String get homeOrderFolders => 'Ярлики';

  @override
  String get equipNew => 'Нове';

  @override
  String get equipNewTitle => 'Нове спорядження';

  @override
  String get equipNewHint => 'напр. Атлетичний пояс';

  @override
  String get homeOrderWeekdays => 'Позначки тижня';

  @override
  String get repsMaxTitle => 'Повторень до';

  @override
  String get repsRangeHint => 'Утримуй повторення, щоб задати діапазон, наприклад 8-12.';

  @override
  String get repsRangeClear => 'Прибрати діапазон';

  @override
  String get noteLinksLabel => 'ПОСИЛАННЯ';

  @override
  String get noteLinkAdd => 'Додати посилання';

  @override
  String get noteLinkEdit => 'Редагувати посилання';

  @override
  String get noteLinkNameHint => 'Назва';

  @override
  String get noteLinkUrlHint => 'Вебадреса';

  @override
  String get noteLinkInvalid => 'Ця адреса виглядає неправильною';

  @override
  String get changeRest => 'Відпочинок між вправами';

  @override
  String get changeRestHint => 'Після останнього підходу, перед наступною вправою';

  @override
  String get notifSuppTake => 'Прийнято';

  @override
  String get sideRest => 'Відпочинок між сторонами';

  @override
  String get sideRestHint => 'Вправи на кожну сторону: перша ✓ завершує одну сторону';

  @override
  String get gfxCompat => 'Сумісна графіка';

  @override
  String get gfxCompatHint =>
      'Для телефонів, де літери виглядають зламаними. Розмиття залишається, кілька ефектів спрощуються';

  @override
  String get gfxRestartTitle => 'Перезапустити GymMane?';

  @override
  String get gfxRestartBody =>
      'Застосунок закриється й відкриється знову, щоб змінити спосіб малювання екрана. Нічого збереженого не зникне.';

  @override
  String get gfxRestart => 'Перезапустити';

  @override
  String get webSynced => 'Оновлено змінами з іншого пристрою';

  @override
  String get webSyncedPhone => 'Зміни з телефона вже тут';

  @override
  String get webWelcomeBlurb =>
      'Усе залишається на твоєму власному сервері. Без акаунта, без хмари, без оплати.';

  @override
  String get webOwnServer => 'Твій сервер, твої правила';

  @override
  String get webOwnServerWhy => 'Без акаунтів і без чужої хмари. Твої дані живуть там, де ти це запускаєш.';

  @override
  String get webServerSaved => 'Збережено на твоєму сервері';

  @override
  String get webServerOffline => 'Немає зв\'язку з твоїм сервером';

  @override
  String get webServerLocal => 'Збережено в цьому браузері';

  @override
  String get webServerTitle => 'Твій сервер';

  @override
  String webPhoneLast(String date) {
    return 'Остання копія з телефона: $date';
  }

  @override
  String get webPhoneNone => 'Копій із телефона ще немає';

  @override
  String get webPhoneScan => 'Забрати з телефона';

  @override
  String get webPhoneExport => 'Надіслати на телефон';

  @override
  String get webPhoneExportDone => 'Залишено в спільній папці. Телефон забере це під час синхронізації';

  @override
  String get webPhoneImported => 'Зміни з телефона вже тут';

  @override
  String get webPhoneNothing => 'Нічого нового з телефона';

  @override
  String get webPhoneHow =>
      'Увімкни на телефоні автокопію в папку, яку синхронізуєш через Syncthing. Сервер і телефон самі забирають зміни одне одного, а об\'єднання ніколи нічого не видаляє.';

  @override
  String get webPhoneGuide => 'Як це налаштувати';

  @override
  String get webSignOut => 'Вийти';

  @override
  String get wearSyncTitle => 'Телефон';

  @override
  String get wearSyncNever => 'Ще не синхронізовано';

  @override
  String wearSyncLast(String when) {
    return 'Синхронізовано $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n тренування чекають відправки на телефон',
      many: '$n тренувань чекають відправки на телефон',
      few: '$n тренування чекають відправки на телефон',
      one: '$n тренування чекає відправки на телефон',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Синхронізувати';

  @override
  String get wearSyncHow => 'На телефоні увімкни Налаштування › Годинник Wear OS і відкрий GymMane на обох.';

  @override
  String get routinesOrder => 'Змінити порядок програм';

  @override
  String get routinesOrderHint => 'Перетягуй, щоб змінити порядок.';

  @override
  String get webPhoneOff => 'Синхронізацію з телефоном на цьому сервері вимкнено';

  @override
  String get toolGroupBody => 'Тіло';

  @override
  String get toolNameProtein => 'Білок';

  @override
  String get toolTitleProtein => 'Білок на день';

  @override
  String get toolDescProtein => 'Скільки білка на день';

  @override
  String get toolHintProtein => 'Грамів на день, розподілених на прийоми їжі';

  @override
  String get proteinGoalLabel => 'Ціль';

  @override
  String get proteinExplain =>
      'Ґрунтується на діапазоні, щодо якого погоджується більшість досліджень для тих, хто тренується: більше, коли худнеш, щоб зберегти м\'язи. Перевищувати його безпечно, просто користі мало.';

  @override
  String get toolNameWater => 'Вода';

  @override
  String get toolTitleWater => 'Вода на день';

  @override
  String get toolDescWater => 'Скільки пити на день';

  @override
  String get toolHintWater => 'Літрів на день, з їжею';

  @override
  String get waterTrainingLabel => 'Тренування на день';

  @override
  String get waterExplain =>
      'Близько 35 мл на кілограм ваги тіла, плюс трохи за кожну хвилину тренування. У спеку пий більше.';

  @override
  String get autoBackupSync => 'Синхронізувати зараз';

  @override
  String get autoBackupMerged => 'Зміни з інших пристроїв уже тут';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Спільна папка';

  @override
  String get webPhoneFolderHow =>
      'Обирається під час встановлення сервера. Щоб змінити, задай GYMMANE_SYNC у файлі .env сервера й перезапусти його.';

  @override
  String get webPhoneOffHow =>
      'Щоб увімкнути, прибери GYMMANE_SYNC=off з файлу .env сервера й перезапусти його.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Синхронізовано $n телефону',
      many: 'Синхронізовано $n телефонів',
      few: 'Синхронізовано $n телефони',
      one: 'Синхронізовано $n телефон',
      zero: 'Жоден телефон ще не синхронізувався',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Не вдалося прочитати папку: $error';
  }

  @override
  String get duplicateExercise => 'Дублювати';

  @override
  String exerciseCopyName(String name) {
    return '$name (копія)';
  }

  @override
  String get foodAiRow => 'Заповнити за допомогою ШІ';

  @override
  String get foodAiRowHint => 'За етикеткою, знімком екрана або посиланням';

  @override
  String get foodAiTitle => 'Продукти за допомогою ШІ';

  @override
  String get foodAiHow =>
      'Скопіюй запит і встав його в будь-який чатбот разом із фото етикетки з харчовою цінністю, знімком екрана з інформацією про продукт або посиланням на нього. Потім встав сюди відповідь чатбота.';

  @override
  String get foodAiCheck => 'Форма заповнюється автоматично. Перед збереженням звір значення з етикеткою.';

  @override
  String get foodAiFill => 'Заповнити дані про продукт';

  @override
  String get foodAiFilled => 'Дані про продукт заповнено';

  @override
  String get foodAiFilledHint => 'Перевір значення перед збереженням';

  @override
  String get fastAdd => 'Додати минулий період посту';

  @override
  String get fastAddTitle => 'Додати період посту';

  @override
  String get fastEditTitle => 'Редагувати період посту';

  @override
  String get fastStartRow => 'Початок';

  @override
  String get fastEndRow => 'Завершення';

  @override
  String get fastEndedAt => 'Коли ти завершив піст?';

  @override
  String fastLasted(String time) {
    return 'Тривалість: $time';
  }

  @override
  String get fastErrFuture => 'Час завершення не може бути пізнішим за поточний';

  @override
  String get fastErrOrder => 'Час завершення має бути пізнішим за час початку';

  @override
  String get fastErrShort => 'Тривалість посту має становити щонайменше 10 хвилин';

  @override
  String get fastErrOverlap => 'Цей період перетинається з іншим періодом посту';

  @override
  String get fastSaved => 'Період посту збережено';

  @override
  String get fastAdjust => 'Змінити';

  @override
  String get keepCounting => 'Рахувати далі';

  @override
  String get keepCountingHint => 'Сигналить на твоєму часі й іде далі, доки не зупиниш';

  @override
  String get holdOvertime => 'Понад час';

  @override
  String get pairSetting => 'Пара гантелей';

  @override
  String get pairSettingHint => 'Записуй вагу однієї. Обсяг рахує обидві.';

  @override
  String get helpCommon => 'Часті питання';

  @override
  String get helpQuestions => 'Питання';

  @override
  String get helpNoResults => 'Нічого не знайдено. Спробуй інше слово';

  @override
  String get helpLbQ => 'Чи можна використовувати фунти лише для однієї вправи?';

  @override
  String helpLbA(String option) {
    return 'Так. Під час тренування відкрий меню ⋯ вправи й вибери «$option».';
  }

  @override
  String get helpSupersetQ => 'Як зробити суперсет?';

  @override
  String get helpSupersetA => 'У редакторі програми натисни на зв’язок між двома вправами, щоб поєднати їх.';

  @override
  String get helpRangeQ => 'Як задати діапазон повторень, наприклад 8-12?';

  @override
  String get helpRangeA => 'У редакторі програми затисни повторення.';

  @override
  String get helpRestQ => 'Чи може кожна вправа мати свій відпочинок?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Так: відкрий вправу › $settings › $rest. Відпочинок за замовчуванням у Налаштуваннях › $section.';
  }

  @override
  String get helpSidesQ => 'Як записувати ліву й праву сторону окремо?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Відкрий вправу › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Гантелі: записувати одну чи обидві?';

  @override
  String helpPairA(String pair) {
    return 'Одну. Увімкни «$pair» у налаштуваннях вправи, і обсяг порахує обидві.';
  }

  @override
  String get helpKeepQ => 'Чи може підхід на час тривати довше?';

  @override
  String helpKeepA(String keep) {
    return 'Так: увімкни «$keep» у налаштуваннях вправи. Сигналить на твоєму часі й рахує далі, доки не зупиниш.';
  }

  @override
  String get helpDayOffQ => 'Як позначити день відпочинку, хвороби чи подорожі?';

  @override
  String get helpDayOffA =>
      'На головній затисни день у своєму тижні. Серія й нагадування його не чіпатимуть.';

  @override
  String get helpImportQ => 'Чи можна перенести тренування з Hevy, Strong або іншого застосунку?';

  @override
  String helpImportA(String section, String row) {
    return 'Так: Налаштування › $section › $row. Також читає FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur і Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Як перенести дані на новий телефон?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Експортуй копію в Налаштуваннях › $section і відкрий її на новому телефоні через «$import».';
  }

  @override
  String get helpSlowQ => 'Застосунок гальмує на моєму телефоні';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Налаштування › $section › $perf › $lite. Це вимикає розмиття, найважчу частину.';
  }

  @override
  String get helpStreakQ => 'Чому перервалася моя серія?';

  @override
  String helpStreakA(String section, String row) {
    return 'Якщо в тебе є тижневий план, запланований день без тренування перериває серію. Познач цей день як вихідний, натиснувши й утримуючи його на головному екрані, або ввімкни параметр у меню Налаштування › $section › $row, щоб серія залежала лише від виконання тижневої цілі.';
  }

  @override
  String get helpPlatesQ => 'Скільки млинців вішати на гриф?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Використай «$tool» в Інструментах. Млинці й гриф твого залу задаються в «$places».';
  }

  @override
  String get helpRaceQ => 'Як порівняти себе з минулим тренуванням?';

  @override
  String helpRaceA(String race) {
    return 'Під час тренування натисни на плашку зверху: «$race».';
  }

  @override
  String get helpFastQ => 'Я забув завершити голодування';

  @override
  String helpFastA(String adjust) {
    return 'Заверши його й натисни «$adjust» у сповіщенні або натисни на голодування у вікні голодування, щоб змінити час.';
  }

  @override
  String get helpGo => 'Показати';

  @override
  String get helpHomeOrderQ => 'Чи можна змінити порядок на головній?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Так: Налаштування › $section › «$row». Затисни й перетягуй розділи або вимкни ті, якими не користуєшся.';
  }

  @override
  String get helpCustomQ => 'Чи можна створити свою вправу?';

  @override
  String helpCustomA(String button) {
    return 'Так: у Вправах натисни «$button». Обираєш назву, м’язи й інвентар, і вона працює як будь-яка інша.';
  }

  @override
  String get helpWarmupQ => 'Чи може застосунок сам додати розминкові підходи?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Так: відкрий вправу › $settings › «$warm». Щоб порахувати вручну, використай «$tool» в Інструментах.';
  }

  @override
  String get helpPassQ => 'Чи можна зберігати картку залу в застосунку?';

  @override
  String helpPassA(String row, String section) {
    return 'Так: «$row» у Налаштуваннях › $section. Показує штрихкод або QR-код для входу.';
  }

  @override
  String get helpStepsQ => 'Чому я не бачу свої кроки?';

  @override
  String helpStepsA(String row, String section) {
    return 'Кроки беруться з Health Connect, який є в Android 14 і новіших. На старих телефонах його немає. Якщо він у тебе є, увімкни «$row» у Налаштуваннях › $section.';
  }

  @override
  String get helpNfcQ => 'Чи можна почати тренування дотиком телефона?';

  @override
  String helpNfcA(String row, String section) {
    return 'Так, з NFC-міткою: «$row» у Налаштуваннях › $section. Наклей її в залі, і дотик відкриє сьогоднішнє тренування.';
  }

  @override
  String get helpCleanQ => 'Як зробити екран Харчування чистішим?';

  @override
  String helpCleanA(String button) {
    return 'У Харчуванні натисни кнопку з повзунками зверху («$button») і вимкни те, що не відстежуєш.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Також працюють $muscles';
  }

  @override
  String get wearSyncAllow => 'Дозволити Bluetooth';

  @override
  String get wearSyncSearching => 'Шукаю телефон…';

  @override
  String get wearSyncNotFound => 'Телефон не знайдено';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth вимкнено';

  @override
  String get watchRow => 'Годинник Wear OS';

  @override
  String get watchTitle => 'Годинник Wear OS';

  @override
  String get watchSubtitle => 'Програми на зап’ясті, тренування назад на телефоні';

  @override
  String get watchPoint1 => 'Встанови GymMane на годинник';

  @override
  String get watchPoint1Body =>
      'Це той самий застосунок, що й на телефоні. Натисни, щоб відкрити інструкцію зі встановлення.';

  @override
  String get watchPoint2 => 'Відкрий GymMane на обох';

  @override
  String get watchPoint2Body =>
      'Вони синхронізуються самі через Bluetooth, який уже з’єднує телефон і годинник. Без інтернету.';

  @override
  String get watchPoint3 => 'Тренуйся з годинником';

  @override
  String get watchPoint3Body =>
      'Те, що робиш на годиннику, потрапляє на телефон, коли обидва знову будуть відкриті.';

  @override
  String get watchUse => 'Синхронізація з годинником';

  @override
  String get watchUseHint => 'Лише якщо маєш годинник. Попросить доступ до Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Увімкнути Bluetooth';

  @override
  String get watchSyncNow => 'Синхронізувати';

  @override
  String get watchSearching => 'Шукаю годинник…';

  @override
  String get watchSearchingHint => 'Відкрий GymMane на годиннику, якщо ще не відкрито.';

  @override
  String get watchBluetoothOff => 'Bluetooth вимкнено.';

  @override
  String get watchNotFound => 'Годинник не знайдено. Відкрий на ньому GymMane і спробуй ще раз.';

  @override
  String get watchNever => 'Ще не синхронізовано.';

  @override
  String watchLast(String when) {
    return 'Синхронізовано $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Синхронізовано з $name $when.';
  }

  @override
  String get watchTip => 'Бета: ще перевірено не на всіх годинниках. Якщо не працює, напиши на GitHub.';

  @override
  String get mineralsTracker => 'Залізо й калій';

  @override
  String get ironLabel => 'Залізо';

  @override
  String get potassiumLabel => 'Калій';

  @override
  String mineralsCoverage(int known, int total) {
    return 'Сьогодні для $known із $total записаних продуктів зазначено вміст заліза й калію';
  }

  @override
  String get mineralsHint =>
      'Лише для деяких продуктів у списку зазначено вміст заліза й калію, тому в підсумку враховуються тільки вони. Додай ці дані до власних продуктів або за допомогою ШІ.';

  @override
  String get qsRow => 'Плитки у швидких налаштуваннях';

  @override
  String get qsRowHint => 'Сьогоднішнє тренування або абонемент, з верхньої панелі';

  @override
  String get qsTitle => 'Плитки у швидких налаштуваннях';

  @override
  String get qsSubtitle =>
      'Опустіть швидкі налаштування й потрапляйте туди одним дотиком, не шукаючи застосунок';

  @override
  String get qsToday => 'Тренування на сьогодні';

  @override
  String get qsTodayHint => 'Як NFC-наліпка: відкриває те, що заплановано на сьогодні';

  @override
  String get qsPass => 'Абонемент у зал';

  @override
  String qsPassHint(String name) {
    return 'Відкриває $name, щоб прикласти його на вході';
  }

  @override
  String get qsPassNone => 'Спочатку додайте абонемент у зал';

  @override
  String get qsRest => 'День відпочинку';

  @override
  String get qsAdd => 'Додати';

  @override
  String get qsAdded => 'Додано';

  @override
  String get qsManual =>
      'Опустіть панель швидких налаштувань, торкніться олівця й перетягніть плитку GymMane до своїх.';

  @override
  String get qsPassUse => 'Відкривати зі швидких налаштувань';

  @override
  String get qsPassUseHint => 'Плитка у швидких налаштуваннях відкриває цей абонемент';

  @override
  String get measureAbdomen => 'Живіт';

  @override
  String get bfNeckBelow => 'Шия (під кадиком)';

  @override
  String get bfAbdomen => 'Живіт (на рівні пупка)';

  @override
  String get bfWaistNarrow => 'Талія (найвужче місце)';

  @override
  String get bfHipWide => 'Стегна (найширше місце)';

  @override
  String get measureBp => 'Тиск';

  @override
  String get measureLeft => 'Ліва';

  @override
  String get measureRight => 'Права';

  @override
  String get measureLeftShort => 'Л';

  @override
  String get measureRightShort => 'П';

  @override
  String get measureOneValue => 'Одне значення';

  @override
  String get measureNoteHint => 'Нотатка (необов’язково)';

  @override
  String get bpHigh => 'Систолічний';

  @override
  String get bpLow => 'Діастолічний';

  @override
  String get bpPulse => 'Пульс';

  @override
  String get bpPulseAdd => '+ Пульс';

  @override
  String get autoHold => 'Пов\'язувати підходи на час';

  @override
  String get autoHoldHint => 'Після відпочинку наступний підхід на час почнеться сам';

  @override
  String get recoveryTitle => 'Відновлення';

  @override
  String get recoverySettingHint => 'Сауна, холод і дихання окремо від силових';

  @override
  String get recoveryKindSauna => 'Сауна';

  @override
  String get recoveryKindCold => 'Холодна ванна';

  @override
  String get recoveryKindContrast => 'Контраст';

  @override
  String get recoveryKindBreath => 'Дихання';

  @override
  String get recoveryDescSauna => 'Час, жар і заходи';

  @override
  String get recoveryDescCold => 'Крижана ванна або холодний душ';

  @override
  String get recoveryDescContrast => 'Жар і холод, захід за заходом';

  @override
  String get recoveryDescBreath => 'З підказками, щоб усе сповільнити';

  @override
  String get recoveryThisWeek => 'Цього тижня';

  @override
  String get recoveryHeat => 'Жар';

  @override
  String get recoveryCold => 'Холод';

  @override
  String get recoveryLog => 'Записати';

  @override
  String get recoveryRecent => 'Останні';

  @override
  String get recoveryEmpty =>
      'Поки нічого. Запиши сауну, холодну ванну або кілька хвилин дихання: це зберігається окремо від тренувань.';

  @override
  String get recoveryMinutes => 'Хвилини';

  @override
  String get recoveryTemp => 'Температура';

  @override
  String get recoveryRounds => 'Заходи';

  @override
  String get recoveryAdd => 'Додати';

  @override
  String get recoveryNoteHint => 'Як відчуття? (необов\'язково)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'Засікти час';

  @override
  String get recoveryTimerStop => 'Стоп';

  @override
  String get recoveryDeleteTitle => 'Видалити цей запис?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n заходів',
      few: '$n заходи',
      one: '$n захід',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min хв цього тижня';
  }

  @override
  String get breathIn => 'Вдих';

  @override
  String get breathHold => 'Затримка';

  @override
  String get breathOut => 'Видих';

  @override
  String get breathRest => 'Пауза';

  @override
  String get breathBox => 'Квадрат';

  @override
  String get breathRelax => 'Розслаблення';

  @override
  String get breathEven => 'Рівне';

  @override
  String get breathStart => 'Почати';

  @override
  String get breathAgain => 'Ще раз';

  @override
  String get breathDone => 'Готово';

  @override
  String get mealAiNoData => 'ШІ надав текстову відповідь без даних';

  @override
  String get mealAiNoDataHint =>
      'Встав увесь запит ще раз. Деякі ШІ-асистенти не відповідають, якщо не бачать фото або не можуть розпізнати страву. У такому разі опиши її одним реченням.';

  @override
  String get mealAiCutOff => 'Відповідь обірвалася';

  @override
  String get mealAiCutOffHint => 'Попроси надіслати решту відповіді або скоротити список продуктів.';

  @override
  String get recoveryGoal => 'Ціль';

  @override
  String get recoveryRest => 'Відпочинок';

  @override
  String get recoveryStart => 'Запустити таймер';

  @override
  String get recoveryJustLog => 'Записати без таймера';

  @override
  String get recoveryWhen => 'Коли';

  @override
  String get recoveryWhenHelp => 'Коли відбулася сесія?';

  @override
  String get recoveryErrFuture => 'Цей час іще не настав';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Захід $n з $total';
  }

  @override
  String get recoveryPause => 'Пауза';

  @override
  String get recoveryResume => 'Продовжити';

  @override
  String get recoveryNext => 'Далі';

  @override
  String get recoveryFinish => 'Завершити';

  @override
  String get recoveryOvertime => 'Понад';

  @override
  String get recoveryFeel => 'Як відчуття?';

  @override
  String get recoveryFeelLow => 'Гірше';

  @override
  String get recoveryFeelHigh => 'Краще';

  @override
  String get recoveryGoalHeat => 'Ціль за жаром (хвилин на тиждень)';

  @override
  String get recoveryGoalCold => 'Ціль за холодом (хвилин на тиждень)';

  @override
  String recoveryOfGoal(int min) {
    return 'з $min хв цього тижня';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Найдовший холод: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Найдовша затримка: $time';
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
  String get recoveryMobility => 'Мобільність і розтяжка';

  @override
  String get recoveryMobilityHint => 'Відкрити розтяжку в бібліотеці';

  @override
  String get recoveryTipTitle => 'Перед початком';

  @override
  String get recoveryTipBody =>
      'Пий воду, виходь, якщо паморочиться голова, і ніколи не роби сильний холод наодинці. Якщо маєш проблеми з серцем чи тиском, спершу запитай лікаря.';

  @override
  String get recoveryTipOk => 'Зрозуміло';

  @override
  String get breathRetention => 'Затримка';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths глибоких вдихів, потім видихни й тримай, поки комфортно. $rounds заходів.';
  }

  @override
  String get breathRetentionSafe => 'Сидячи або лежачи, ніколи у воді чи за кермом.';

  @override
  String get breathFast => 'Дихай глибоко';

  @override
  String get breathHoldOut => 'Видихни й тримай';

  @override
  String get breathRelease => 'Дихай';

  @override
  String get breathRecover => 'Вдихни й тримай';

  @override
  String get bodyLoadSetting => 'Враховувати свою вагу';

  @override
  String get bodyLoadSettingHint =>
      'Обсяг рахує твою вагу цього дня плюс додаткову вагу (мінус допомогу у вправах з підтримкою). Рекорди й далі рахують додаткову вагу.';

  @override
  String get lengthUnitsLabel => 'Заміри тіла';

  @override
  String get workoutFullView => 'Повний вигляд';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Блок $n з $total';
  }

  @override
  String get routineAddAgain => 'Додати ще раз';

  @override
  String get routineAddAgainHint => 'Зробити ще раз пізніше в цьому тренуванні, зі своїми підходами';

  @override
  String get routineAddedAgain => 'Додано ще раз у кінець';

  @override
  String get routineAddedAgainHint => 'Перетягни туди, де ти його робиш';

  @override
  String get restGlowSetting => 'Світло наприкінці відпочинку';

  @override
  String get restGlowHint =>
      'Краї екрана світяться, коли відпочинок закінчився, щоб ти помітив це, навіть якщо не чуєш сигналу';

  @override
  String bodyweightRatio(String x) {
    return 'Твій розрахунковий 1ПМ — $x× твоєї ваги';
  }

  @override
  String get healthAddReading => 'Додати замір';

  @override
  String get healthFromYours => 'З Health Connect і твоїх замірів · останні 30 днів';

  @override
  String get reportKindSummary => 'Підсумок';

  @override
  String get reportKindSummaryHint => 'Період з першого погляду: підсумки, рекорди й середні';

  @override
  String get reportKindTraining => 'Тренування';

  @override
  String get reportKindTrainingHint => 'Для тренера: кожне тренування з підходами, RPE і нотатками';

  @override
  String get reportKindNutrition => 'Харчування';

  @override
  String get reportKindNutritionHint => 'Для дієтолога: цілі, підсумки за день і кожен прийом їжі';

  @override
  String get reportKindFull => 'Усе';

  @override
  String get reportKindFullHint => 'Тренування, харчування, тіло й здоров\'я по днях';

  @override
  String get reportKindFullNoFoodHint => 'Тренування, тіло й здоров\'я по днях';

  @override
  String get reportKickerTraining => 'ДОКЛАДНИЙ ЗВІТ ПРО ТРЕНУВАННЯ';

  @override
  String get reportKickerNutrition => 'ЗВІТ ПРО ХАРЧУВАННЯ';

  @override
  String get reportKickerFull => 'ПОВНИЙ ЗВІТ';

  @override
  String get reportWorkoutLog => 'Журнал тренувань';

  @override
  String get reportFoodLog => 'Журнал харчування';

  @override
  String get reportDayByDay => 'По днях';

  @override
  String get reportGoalsLabel => 'Ціль на день';

  @override
  String get reportGoalsRest => 'Ціль у дні відпочинку';

  @override
  String get reportKcalOnTarget => 'Дні в межах 10 % від цілі за калоріями';

  @override
  String get reportProteinMet => 'Дні з виконаною ціллю з білка';

  @override
  String get reportDailyTotals => 'Підсумки за день';

  @override
  String get reportDateCol => 'ДАТА';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n замірів',
      few: '$n заміри',
      one: '$n замір',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Здоров\'я · середнє за день';

  @override
  String get reportBodyHealth => 'Тіло й здоров\'я';

  @override
  String get reportCopyMarkdown => 'Копіювати як Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Докладні звіти охоплюють до $n днів, закінчуючи останнім обраним днем.';
  }

  @override
  String get nutritionCopyDay => 'Копіювати день';

  @override
  String get nutritionCopyFood => 'Лише їжа';

  @override
  String get nutritionCopyFoodHint => 'Прийоми їжі, продукти, калорії та макро';

  @override
  String get nutritionCopyAll => 'Увесь день';

  @override
  String get nutritionCopyAllHint => 'А також тренування, вага й дані про здоров\'я';

  @override
  String get routineGroupHint => 'Група — це папка для сортування програм. Вправи залишаються в програмі.';

  @override
  String get ramadanSuhoor => 'Сухур';

  @override
  String get ramadanIftar => 'Іфтар';

  @override
  String get ramadanMode => 'Режим Рамадану';

  @override
  String get ramadanModeHint =>
      'Дотримуйся посту щодня від сухуру до іфтару, відстежуй кількість постів і днів, які потрібно надолужити. Сніданок і вечеря перетворяться на сухур та іфтар.';

  @override
  String get ramadanTimesHint => 'Використовуй час для свого міста й перевіряй його кожні кілька днів.';

  @override
  String ramadanDay(int n) {
    return 'Рамадан · день $n';
  }

  @override
  String get ramadanUntilIftar => 'До іфтару';

  @override
  String get ramadanEatWindow => 'Час для прийому їжі';

  @override
  String ramadanIftarAt(String time) {
    return 'Іфтар о $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Сухур до $time';
  }

  @override
  String get ramadanSkippedToday => 'Сьогодні без посту';

  @override
  String get ramadanSkippedHint => 'Цей день потрібно буде надолужити';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n періоду посту',
      many: '$n періодів посту',
      few: '$n періоди посту',
      one: '$n період посту',
    );
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return 'Потрібно надолужити: $n';
  }

  @override
  String get ramadanSkip => 'Сьогодні не дотримуюся посту';

  @override
  String get ramadanSkipUndo => 'Сьогодні дотримуюся посту';

  @override
  String get ramadanRestart => 'Почати новий період Рамадану';

  @override
  String get ramadanRestartBody => 'Лічильники постів і днів, які потрібно надолужити, буде обнулено.';

  @override
  String get trendFullView => 'Повний вигляд';

  @override
  String get trendTop => 'Найважчий підхід';

  @override
  String get trendTopAssisted => 'Найменше допомоги';

  @override
  String get trendReps => 'Найбільше повторень';

  @override
  String get trendVolume => 'Обсяг';

  @override
  String get trendTotalReps => 'Усього повторень';

  @override
  String get trendSlope => 'Тренд';

  @override
  String get trendFlat => 'Стабільно';

  @override
  String trendUpMonth(String v) {
    return 'Зростання приблизно на $v на місяць';
  }

  @override
  String trendDownMonth(String v) {
    return 'Спад приблизно на $v на місяць';
  }

  @override
  String trendUpWeek(String v) {
    return 'Зростання приблизно на $v на тиждень';
  }

  @override
  String trendDownWeek(String v) {
    return 'Спад приблизно на $v на тиждень';
  }

  @override
  String get trendFlatLine => 'Стабільно за цей період';

  @override
  String trendPerMonth(String v) {
    return '$v/міс';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/тиж';
  }

  @override
  String get trendLineHint => 'Пунктир — це твій тренд. Проведи по графіку, щоб побачити кожен день.';

  @override
  String get trendNeedMore => 'Запиши це ще кілька разів за період, щоб побачити тренд.';

  @override
  String get muscleGoalsHint =>
      'Скільки важких підходів ти хочеш на кожен м\'яз. Обери рівень для всіх, потім налаштуй окремі м\'язи.';

  @override
  String get muscleGoalsAll => 'Усі м\'язи';

  @override
  String get muscleLevelKeep => 'Підтримка';

  @override
  String get muscleLevelLight => 'Легкий';

  @override
  String get muscleLevelStandard => 'Стандарт';

  @override
  String get muscleLevelHigh => 'Високий';

  @override
  String get muscleLevelMax => 'Дуже високий';

  @override
  String get muscleGoalsWeek => 'На тиждень';

  @override
  String get muscleGoalsMonth => 'На місяць';

  @override
  String get muscleGoalOff => 'Не треную';

  @override
  String get muscleGoalReset => 'Як у всіх';

  @override
  String get muscleGoalsEdit => 'Цілі';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done з $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n з $total м\'язів у цілі';
  }

  @override
  String get addMusclesWidget => 'Додати віджет підходів за м\'язами';

  @override
  String get widgetHintMuscles => 'Твої підходи за тиждень для кожного м\'яза, списком';

  @override
  String get bodyShareSetting => 'Частка ваги тіла';

  @override
  String get bodyShareHint =>
      'Яку частину ваги ти рухаєш. Віджимання близько 65 %, підтягування й присідання 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Своє значення · торкнись, щоб повернути $percent %';
  }

  @override
  String get recoveryAdjust => 'Налаштувати';

  @override
  String get recoverySpeedTitle => 'Твоє відновлення';

  @override
  String get recoverySpeedHint => 'Якщо карта каже, що м\'яз готовий, а він ще болить, обери Повільно.';

  @override
  String get recoverySpeedLabel => 'Як швидко ти відновлюєшся';

  @override
  String get recoverySpeedFast => 'Швидко';

  @override
  String get recoverySpeedNormal => 'Нормально';

  @override
  String get recoverySpeedSlow => 'Повільно';

  @override
  String get recoveryHowItWorks =>
      'Враховується кожен підхід із повтореннями, наскільки важким він був для тебе (порівняно з твоїм найкращим результатом у вправі) і записане зусилля: підхід до відмови втомлює більше, ніж із 3 повтореннями в запасі, а довге тренування минає довше.';

  @override
  String get trendChange => 'Зміна за період';

  @override
  String get trendCount => 'Записи';

  @override
  String get trendLow => 'Мінімум';

  @override
  String get dayTapHint => 'Торкнись вправи або часу, щоб виправити.';

  @override
  String get forgotEndTitle => 'Забув завершити?';

  @override
  String forgotEndBody(String time) {
    return 'Твій останній підхід був о $time. Якщо ти закінчив тоді, заверши тренування в цей час, щоб тривалість була правильною.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Завершити о $time';
  }

  @override
  String get suppProgressTitle => 'Серія регулярного приймання добавок';

  @override
  String get suppProgressAll => 'Усі добавки';

  @override
  String get suppStreakNow => 'Поточна серія';

  @override
  String get suppStreakBest => 'Найдовша серія';

  @override
  String get suppThisMonth => 'Цього місяця';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n днів',
      few: '$n дні',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'Усі прийоми';

  @override
  String get suppLegendSome => 'Частину прийнято';

  @override
  String get suppLegendNone => 'Пропущено';

  @override
  String get suppEachOne => 'Для кожної добавки окремо · останні 30 днів';

  @override
  String get suppSince => 'Приймаєш із';

  @override
  String get suppTotalTakes => 'Кількість прийомів';

  @override
  String get suppLast30 => 'Останні 30 днів';

  @override
  String get suppNotDueYet => 'Поки немає запланованих прийомів';

  @override
  String get scanRow => 'Сканувати штрихкод';

  @override
  String get scanRowHint => 'За допомогою GymMane Scanner';

  @override
  String get scannerTitle => 'GymMane Scanner';

  @override
  String get scannerKicker => 'Застосунок спільноти · не є частиною GymMane';

  @override
  String get scannerBody =>
      'Відскануй штрихкод — і дані про продукт надійдуть у застосунок, де їх можна буде перевірити.';

  @override
  String get scannerBody2 => 'Застосунок шукає продукти в інтернеті, тому працює окремо від GymMane.';

  @override
  String get scannerGet => 'Завантажити GymMane Scanner';

  @override
  String get routeDistanceCaps => 'ДИСТАНЦІЯ';

  @override
  String get routeSplits => 'Відрізки';

  @override
  String get routePaceCaps => 'ТЕМП';

  @override
  String get routeLabel => 'Маршрут';

  @override
  String get routeMoving => 'Час у русі';

  @override
  String get routeClimb => 'Набір висоти';

  @override
  String get routeHeart => 'Середній пульс';

  @override
  String get routeSpeed => 'Середня швидкість';

  @override
  String get routeEnergy => 'Калорії';

  @override
  String get routeBpm => 'уд/хв';

  @override
  String get routeLook => 'Стиль маршруту';

  @override
  String get routeLookNormal => 'Звичайний';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'Колір лінії';

  @override
  String get importRoute => 'Імпортувати маршрут';

  @override
  String get importRouteHint => 'GPX або FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'У цьому файлі маршруту не знайдено';

  @override
  String get routeAlreadyHere => 'Ці маршрути вже імпортовано';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Додано $n маршруту',
      many: 'Додано $n маршрутів',
      few: 'Додано $n маршрути',
      one: 'Додано $n маршрут',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'Додати маршрут';

  @override
  String get routeAddHint => 'Файл GPX або FIT із годинника, Strava чи Komoot';

  @override
  String get useRuler => 'Використати лінійку';

  @override
  String get aiSetting => 'Функції зі штучним інтелектом';

  @override
  String get importPasteHintNoAi =>
      'Встав сюди програму тренувань: поширену з GymMane або у форматі JSON чи CSV.';

  @override
  String get momentAddNote => 'Додати примітку';

  @override
  String get momentNoteTitle => 'Примітка до фото';

  @override
  String get momentNoteHint => 'Наповнення м’язів, освітлення, час доби…';

  @override
  String get saveChangesPickBody =>
      'Вибери зміни, які потрібно зберегти. Наступного разу вони вже будуть у програмі.';

  @override
  String get stretchStartNow => 'Почати зараз';

  @override
  String get stretchStartHint => 'Окреме тренування лише з цією вправою на розтягування, щоб записати її';

  @override
  String get stretchAddToSession => 'Додати до тренування';

  @override
  String get stretchAddHint => 'Вправу буде додано до відкритого тренування';

  @override
  String get hevyPasteRow => 'Вставити тренування з Hevy';

  @override
  String get hevyPasteHint =>
      'У Hevy поділися тренуванням у текстовому форматі, скопіюй текст і встав його сюди. Вправи буде зіставлено з бібліотекою за назвами.';

  @override
  String get hevyPasteNothing => 'У цьому тексті немає підходів.';

  @override
  String get hevyImport => 'Додати до історії';

  @override
  String get routesBeta => 'Маршрути';

  @override
  String get routesBetaHint => 'Біг, велопоїздки та походи з файлів GPX або FIT';

  @override
  String get routesEmpty =>
      'Імпортуй маршрут бігу, велопоїздки або походу зі Strava, Garmin, Komoot чи годинника (GPX або FIT). Тут з’являться його карта, результати на окремих відрізках і рекорди.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n маршруту',
      many: '$n маршрутів',
      few: '$n маршрути',
      one: '$n маршрут',
    );
    return '$_temp0 цього місяця · $distance';
  }

  @override
  String get routeBestsCaps => 'РЕКОРДИ';

  @override
  String get routeRecord => 'Рекорд';

  @override
  String get routeLongest => 'Найдовший';

  @override
  String routeYourBest(String time) {
    return 'Твій найкращий результат — $time';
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
  String get widgetGlassSetting => 'Напівпрозорий фон';

  @override
  String get widgetGlassHint =>
      'Дозволяє бачити шпалери крізь віджети. На пристроях Samsung з One UI 7 або новішою версією вони відображаються розмитими.';

  @override
  String get widgetOpacity => 'Непрозорість';

  @override
  String get saveToMyFoods => 'Зберегти в розділі «Мої продукти»';

  @override
  String get savedToMyFoods => 'Збережено в розділі «Мої продукти»';

  @override
  String get feelTitle => 'Як минуло тренування?';

  @override
  String get feelStars => 'Оцінка';

  @override
  String get feelStrain => 'Рівень зусиль';

  @override
  String get strainLevel1 => 'Легко';

  @override
  String get strainLevel2 => 'Комфортно';

  @override
  String get strainLevel3 => 'Важко';

  @override
  String get strainLevel4 => 'Дуже важко';

  @override
  String get strainLevel5 => 'На межі можливостей';

  @override
  String get stickerAdd => 'Додати ще';

  @override
  String get inYourRoutines => 'У твоїх програмах';

  @override
  String get progEffortCap => 'Максимальне зусилля';

  @override
  String nextTough(String cap) {
    return 'та сама вага: минулого разу перевищив $cap';
  }

  @override
  String get colorPickTitle => 'Твій колір';

  @override
  String get colorPickUse => 'Використати цей колір';

  @override
  String get tplCalisPush =>
      '5 рівнів прогресії віджимань із власною вагою: від негативних повторень до віджимань на одній руці';

  @override
  String get tplCalisPull =>
      'Розминка та 5 рівнів складності: від горизонтальних підтягувань і висів до строгих підтягувань';

  @override
  String get tplCalisSquat =>
      'Розминка та 5 рівнів складності: від глибоких присідань до присідань на одній нозі без підтримки';

  @override
  String get holdToFinish => 'Натисни й утримуй, щоб завершити';

  @override
  String get arrangeAction => 'Упорядкувати';

  @override
  String get arrangeTitle => 'Упорядкувати цю програму';

  @override
  String get arrangeSpread => 'Рівномірно розподілити групи м’язів';

  @override
  String get arrangeSpreadHint =>
      'Змінює порядок вправ, щоб не навантажувати ту саму групу м’язів двічі поспіль';

  @override
  String get arrangePair => 'Створити суперсети';

  @override
  String get arrangePairHint =>
      'Об’єднує в суперсети вправи без спільних груп м’язів, які виконуються одна за одною';

  @override
  String get arrangeSpreadDone => 'Порядок вправ у програмі змінено';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Створено $n суперсета',
      many: 'Створено $n суперсетів',
      few: 'Створено $n суперсети',
      one: 'Створено $n суперсет',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'Усе вже впорядковано';

  @override
  String get wearHeartLive => 'Пульс під час тренувань';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n вимірювання',
      many: '$n вимірювань',
      few: '$n вимірювання',
      one: '1 вимірювання',
      zero: 'Вимірювань поки немає',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'Нормальний';

  @override
  String get bpElevated => 'Підвищений';

  @override
  String get bpStage1 => 'Високий · стадія 1';

  @override
  String get bpStage2 => 'Високий · стадія 2';

  @override
  String get bpCrisis => 'Критично високий';

  @override
  String get bpInNormal => 'Показники в нормі';

  @override
  String bpShare(int a, int b) {
    return '$a із $b';
  }

  @override
  String get bpAvgPulse => 'Середній пульс';

  @override
  String get bpGuide =>
      'Категорії відповідають рекомендаціям AHA: нормальний артеріальний тиск — нижче 120/80 мм рт. ст.';

  @override
  String get bpEmpty =>
      'Записуй показники артеріального тиску — тут відображатимуться останній вимір, динаміка показників і всі попередні записи.';

  @override
  String get bpDeleteTitle => 'Видалити цей вимір?';

  @override
  String get historyAsRoutine => 'Зберегти як програму тренувань';

  @override
  String get historyAllWarmup => 'Позначити всі підходи як розминочні';

  @override
  String get historyUnmarkWarmup => 'Скасувати позначення як розминочного';

  @override
  String get openExerciseSettings => 'Налаштування вправи';

  @override
  String get suppOrderTitle => 'Порядок приймання добавок';

  @override
  String get suppOrderHint => 'Перетягни добавки, щоб розташувати їх у порядку приймання.';

  @override
  String get suppOrderByTime => 'Сортувати за часом';

  @override
  String suppHistoryTitle(String date) {
    return 'Приймав(-ла) добавку щодня з $date?';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Позначає $count дня, коли потрібно було прийняти добавку, щоб статистика враховувала попередню історію.',
      many:
          'Позначає $count днів, коли потрібно було прийняти добавку, щоб статистика враховувала попередню історію.',
      few:
          'Позначає $count дні, коли потрібно було прийняти добавку, щоб статистика враховувала попередню історію.',
      one:
          'Позначає $count день, коли потрібно було прийняти добавку, щоб статистика враховувала попередню історію.',
    );
    return '$_temp0 Пізніше можна зняти позначку з будь-якого дня.';
  }

  @override
  String get suppHistoryYes => 'Позначити ці дні';

  @override
  String get suppHistoryNo => 'Почати без попередніх записів';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Позначено $count дня',
      many: 'Позначено $count днів',
      few: 'Позначено $count дні',
      one: 'Позначено $count день',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'Зберігати дані про прийоми їжі';

  @override
  String get hcFoodWriteHint =>
      'Кожен записаний продукт передається в Health Connect разом із даними про калорійність і поживні речовини, щоб інші застосунки також могли їх враховувати. Також передаються дані за останні 30 днів.';

  @override
  String get monthlyAvgTitle => 'Середнє за місяць';

  @override
  String get yearlyAvgTitle => 'Середнє за рік';

  @override
  String get weightDeleteTitle => 'Видалити цей запис зважування?';

  @override
  String get filterPinHint => 'Натисни й утримуй фільтр, щоб закріпити його на панелі';

  @override
  String get filterUnpinned => 'Відкріплено від панелі';

  @override
  String get voicePointStart =>
      'Коли починаєш тренування, голосовий помічник озвучує перший підхід. Якщо не робиш перерви на відпочинок, він одразу озвучує наступний.';

  @override
  String get dayStartSetting => 'Day starts';

  @override
  String get dayStartMidnight => 'Midnight';

  @override
  String get dayStartHint =>
      'Anything you log before this time (workouts, meals, water) counts for the day before. Handy if you go to bed late.';

  @override
  String get voiceLangLabel => 'Voice language';

  @override
  String get voiceLangSame => 'Same as the app';

  @override
  String get voiceLangHint => 'It can differ from the app\'s';

  @override
  String platesFrom(String gym) {
    return 'Plates at $gym';
  }

  @override
  String get platesStandard => 'Standard plates';

  @override
  String get platesSetYours => 'Set yours';

  @override
  String get progScheme => 'Set scheme';

  @override
  String get progSchemeStraight => 'Straight';

  @override
  String get progSchemeTop => 'Top set';

  @override
  String get progSchemePyramid => 'Pyramid';

  @override
  String get progSchemeTopHint => 'One heavy set, then lighter ones. The heavy one decides when to go up.';

  @override
  String get progSchemePyramidHint =>
      'Each set lighter with 2 more reps. The first one decides when to go up.';

  @override
  String get progSchemeDrop => 'Lighter sets';

  @override
  String get progSchemeNext => 'Next time';

  @override
  String get shareInstagramStory => 'Share to your Instagram story';

  @override
  String get progWave => '5/3/1';

  @override
  String get progWaveHint =>
      '4 weeks: 5s, 3s, 5/3/1 and a light one, on a training max. Hit the last set and it goes up.';

  @override
  String get progWaveTm => 'Training max';

  @override
  String get progWaveStep => 'Up each cycle';

  @override
  String get progWaveExtra => 'Light extra sets';

  @override
  String get progWaveFail => 'Missed it? Lower by';

  @override
  String progWaveWeek(int n) {
    return 'Week $n of 4';
  }

  @override
  String get progWaveNoTm => 'Set your training max to start: about 90 % of your best single.';

  @override
  String nextWave(int n) {
    return 'week $n of 4 · last set, all you can';
  }

  @override
  String get nextWaveLight => 'light week: the cycle closes here';

  @override
  String repOfN(int n, int total) {
    return 'Rep $n of $total';
  }

  @override
  String get repHold => 'Hold each rep';

  @override
  String get repHoldHint => 'For rehab and control';

  @override
  String get repHoldOn => 'Counts every hold for you';

  @override
  String startRepHold(int reps, int s) {
    return 'Start · $reps × $s s';
  }

  @override
  String get rampUsed => 'Your automatic warm-ups use it';

  @override
  String get rampAdd => 'Add step';

  @override
  String rampStep(int n) {
    return 'Warm-up step $n';
  }

  @override
  String get rampPct => 'Of your working weight';

  @override
  String get rampReps => 'Reps';

  @override
  String get rampRemove => 'Remove step';

  @override
  String get rampReset => 'Back to the usual ramp';

  @override
  String get detailTargetPectoralisMajor => 'Pectoralis major';

  @override
  String get detailTargetPectoralisMajorClavicular => 'Pectoralis major (clavicular part)';

  @override
  String get detailTargetPectoralisMajorSternocostal => 'Pectoralis major (sternocostal part)';

  @override
  String get detailTargetPectoralisMajorAbdominal => 'Pectoralis major (abdominal part)';

  @override
  String get detailTargetPectoralisMinor => 'Pectoralis minor';

  @override
  String get detailTargetDeltoidAnterior => 'Anterior deltoid';

  @override
  String get detailTargetDeltoidLateral => 'Lateral deltoid';

  @override
  String get detailTargetDeltoidPosterior => 'Posterior deltoid';

  @override
  String get detailTargetTrapeziusUpper => 'Upper trapezius';

  @override
  String get detailTargetTrapeziusMiddle => 'Middle trapezius';

  @override
  String get detailTargetTrapeziusLower => 'Lower trapezius';

  @override
  String get detailTargetSerratusAnterior => 'Serratus anterior';

  @override
  String get detailTargetRhomboids => 'Rhomboids';

  @override
  String get detailTargetRhomboidMajor => 'Rhomboid major';

  @override
  String get detailTargetRhomboidMinor => 'Rhomboid minor';

  @override
  String get detailTargetLevatorScapulae => 'Levator scapulae';

  @override
  String get detailTargetLatissimusDorsi => 'Latissimus dorsi';

  @override
  String get detailTargetTeresMajor => 'Teres major';

  @override
  String get detailTargetSupraspinatus => 'Supraspinatus';

  @override
  String get detailTargetInfraspinatus => 'Infraspinatus';

  @override
  String get detailTargetTeresMinor => 'Teres minor';

  @override
  String get detailTargetSubscapularis => 'Subscapularis';

  @override
  String get detailTargetBicepsBrachii => 'Biceps brachii';

  @override
  String get detailTargetBicepsBrachiiLong => 'Biceps brachii (long head)';

  @override
  String get detailTargetBicepsBrachiiShort => 'Biceps brachii (short head)';

  @override
  String get detailTargetBrachialis => 'Brachialis';

  @override
  String get detailTargetBrachioradialis => 'Brachioradialis';

  @override
  String get detailTargetTricepsBrachii => 'Triceps brachii';

  @override
  String get detailTargetTricepsBrachiiLong => 'Triceps brachii (long head)';

  @override
  String get detailTargetTricepsBrachiiLateral => 'Triceps brachii (lateral head)';

  @override
  String get detailTargetTricepsBrachiiMedial => 'Triceps brachii (medial head)';

  @override
  String get detailTargetAnconeus => 'Anconeus';

  @override
  String get detailTargetForearmPronators => 'Forearm pronators';

  @override
  String get detailTargetPronatorTeres => 'Pronator teres';

  @override
  String get detailTargetPronatorQuadratus => 'Pronator quadratus';

  @override
  String get detailTargetForearmSupinators => 'Forearm supinators';

  @override
  String get detailTargetSupinator => 'Supinator';

  @override
  String get detailTargetWristFlexors => 'Wrist flexors';

  @override
  String get detailTargetFlexorCarpiRadialis => 'Flexor carpi radialis';

  @override
  String get detailTargetFlexorCarpiUlnaris => 'Flexor carpi ulnaris';

  @override
  String get detailTargetPalmarisLongus => 'Palmaris longus';

  @override
  String get detailTargetWristExtensors => 'Wrist extensors';

  @override
  String get detailTargetExtensorCarpiRadialisLongus => 'Extensor carpi radialis longus';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis => 'Extensor carpi radialis brevis';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'Extensor carpi ulnaris';

  @override
  String get detailTargetExtrinsicFingerFlexors => 'Extrinsic finger flexors';

  @override
  String get detailTargetFlexorDigitorumSuperficialis => 'Flexor digitorum superficialis';

  @override
  String get detailTargetFlexorDigitorumProfundus => 'Flexor digitorum profundus';

  @override
  String get detailTargetFlexorPollicisLongus => 'Flexor pollicis longus';

  @override
  String get detailTargetExtrinsicFingerExtensors => 'Extrinsic finger extensors';

  @override
  String get detailTargetExtensorDigitorum => 'Extensor digitorum';

  @override
  String get detailTargetExtensorIndicis => 'Extensor indicis';

  @override
  String get detailTargetExtensorDigitiMinimi => 'Extensor digiti minimi';

  @override
  String get detailTargetExtensorPollicisLongus => 'Extensor pollicis longus';

  @override
  String get detailTargetExtensorPollicisBrevis => 'Extensor pollicis brevis';

  @override
  String get detailTargetThenarMuscles => 'Thenar muscles';

  @override
  String get detailTargetHypothenarMuscles => 'Hypothenar muscles';

  @override
  String get detailTargetHandInterossei => 'Hand interossei';

  @override
  String get detailTargetHandLumbricals => 'Hand lumbricals';

  @override
  String get detailTargetAdductorPollicis => 'Adductor pollicis';

  @override
  String get detailTargetRectusAbdominis => 'Rectus abdominis';

  @override
  String get detailTargetAbdominalObliques => 'Abdominal obliques';

  @override
  String get detailTargetExternalOblique => 'External oblique';

  @override
  String get detailTargetInternalOblique => 'Internal oblique';

  @override
  String get detailTargetTransversusAbdominis => 'Transversus abdominis';

  @override
  String get detailTargetErectorSpinae => 'Erector spinae';

  @override
  String get detailTargetIliocostalis => 'Iliocostalis (erector spinae column)';

  @override
  String get detailTargetLongissimus => 'Longissimus (erector spinae column)';

  @override
  String get detailTargetSpinalis => 'Spinalis (erector spinae column)';

  @override
  String get detailTargetLumbarMultifidus => 'Lumbar multifidus';

  @override
  String get detailTargetSemispinalisThoracis => 'Semispinalis thoracis';

  @override
  String get detailTargetQuadratusLumborum => 'Quadratus lumborum';

  @override
  String get detailTargetQuadriceps => 'Quadriceps';

  @override
  String get detailTargetVasti => 'Vasti';

  @override
  String get detailTargetRectusFemoris => 'Rectus femoris';

  @override
  String get detailTargetVastusLateralis => 'Vastus lateralis';

  @override
  String get detailTargetVastusMedialis => 'Vastus medialis';

  @override
  String get detailTargetVastusIntermedius => 'Vastus intermedius';

  @override
  String get detailTargetHipExtendingHamstrings => 'Hip-extending hamstrings';

  @override
  String get detailTargetKneeFlexingHamstrings => 'Knee-flexing hamstrings';

  @override
  String get detailTargetBicepsFemorisLong => 'Biceps femoris (long head)';

  @override
  String get detailTargetBicepsFemorisShort => 'Biceps femoris (short head)';

  @override
  String get detailTargetSemitendinosus => 'Semitendinosus';

  @override
  String get detailTargetSemimembranosus => 'Semimembranosus';

  @override
  String get detailTargetGluteusMaximus => 'Gluteus maximus';

  @override
  String get detailTargetGluteusMedius => 'Gluteus medius';

  @override
  String get detailTargetGluteusMinimus => 'Gluteus minimus';

  @override
  String get detailTargetGlutealAbductors => 'Gluteal abductors';

  @override
  String get detailTargetTricepsSurae => 'Triceps surae';

  @override
  String get detailTargetGastrocnemiusMedial => 'Gastrocnemius (medial head)';

  @override
  String get detailTargetGastrocnemiusLateral => 'Gastrocnemius (lateral head)';

  @override
  String get detailTargetSoleus => 'Soleus';

  @override
  String get detailRegionChest => 'Chest';

  @override
  String get detailRegionShoulders => 'Shoulders and upper back';

  @override
  String get detailRegionArms => 'Arms and hands';

  @override
  String get detailRegionTrunk => 'Trunk and spine';

  @override
  String get detailRegionLegs => 'Glutes and legs';

  @override
  String get detailTargets => 'Muscles in detail';

  @override
  String get detailSets => 'Muscles in detail';

  @override
  String get detailEmptySelection => 'None yet';

  @override
  String get detailSearchTargets => 'Search muscles';

  @override
  String get detailClear => 'Clear all';

  @override
  String get detailReset => 'Restore default';

  @override
  String get detailCreate => 'Your own label';

  @override
  String get detailLabelName => 'New label';

  @override
  String get detailDuplicateLabel => 'That name is already in use';

  @override
  String get detailUnavailable => 'Removed label';

  @override
  String get detailExplain => 'A set counts for every muscle it works.';

  @override
  String get detailAnatomy => 'Muscles';

  @override
  String get detailGroups => 'Groups';

  @override
  String get detailCustom => 'Your labels';

  @override
  String get detailNoSets => 'No sets in this period yet';

  @override
  String get detailNoAssigned => 'Edit your exercises to sort these sets';

  @override
  String get detailShowZero => 'Show untrained ones';

  @override
  String get detailZero => 'No sets';

  @override
  String get detailTargetNeckFlexors => 'Neck flexors';

  @override
  String get detailTargetNeckExtensors => 'Neck extensors';

  @override
  String get detailTargetNeckLateralFlexors => 'Neck lateral flexors';

  @override
  String get detailTargetSternocleidomastoid => 'Sternocleidomastoid';

  @override
  String get detailTargetScaleneAnterior => 'Anterior scalene';

  @override
  String get detailTargetScaleneMiddle => 'Middle scalene';

  @override
  String get detailTargetScalenePosterior => 'Posterior scalene';

  @override
  String get detailTargetLongusColli => 'Longus colli';

  @override
  String get detailTargetLongusCapitis => 'Longus capitis';

  @override
  String get detailTargetSpleniusCapitis => 'Splenius capitis';

  @override
  String get detailTargetSpleniusCervicis => 'Splenius cervicis';

  @override
  String get detailTargetSemispinalisCapitis => 'Semispinalis capitis';

  @override
  String get detailTargetSemispinalisCervicis => 'Semispinalis cervicis';

  @override
  String get detailTargetCervicalMultifidus => 'Cervical multifidus';

  @override
  String get detailTargetHipAdductors => 'Hip adductors';

  @override
  String get detailTargetAdductorMagnus => 'Adductor magnus';

  @override
  String get detailTargetAdductorMagnusAdductor => 'Adductor magnus (adductor part)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar => 'Adductor magnus (ischiocondylar part)';

  @override
  String get detailTargetAdductorLongus => 'Adductor longus';

  @override
  String get detailTargetAdductorBrevis => 'Adductor brevis';

  @override
  String get detailTargetGracilis => 'Gracilis';

  @override
  String get detailTargetPectineus => 'Pectineus';

  @override
  String get detailTargetHipFlexors => 'Hip flexors';

  @override
  String get detailTargetIliopsoas => 'Iliopsoas';

  @override
  String get detailTargetIliacus => 'Iliacus';

  @override
  String get detailTargetPsoasMajor => 'Psoas major';

  @override
  String get detailTargetSartorius => 'Sartorius';

  @override
  String get detailTargetTensorFasciaeLatae => 'Tensor fasciae latae';

  @override
  String get detailTargetDeepHipRotators => 'Deep hip rotators';

  @override
  String get detailTargetPiriformis => 'Piriformis';

  @override
  String get detailTargetObturatorInternus => 'Obturator internus';

  @override
  String get detailTargetObturatorExternus => 'Obturator externus';

  @override
  String get detailTargetGemellusSuperior => 'Superior gemellus';

  @override
  String get detailTargetGemellusInferior => 'Inferior gemellus';

  @override
  String get detailTargetQuadratusFemoris => 'Quadratus femoris';

  @override
  String get detailTargetAnkleDorsiflexors => 'Ankle dorsiflexors';

  @override
  String get detailTargetLateralFibularis => 'Lateral fibularis muscles';

  @override
  String get detailTargetTibialisAnterior => 'Tibialis anterior';

  @override
  String get detailTargetTibialisPosterior => 'Tibialis posterior';

  @override
  String get detailTargetFibularisLongus => 'Fibularis longus';

  @override
  String get detailTargetFibularisBrevis => 'Fibularis brevis';

  @override
  String get detailTargetFibularisTertius => 'Fibularis tertius';

  @override
  String get detailTargetExtrinsicToeFlexors => 'Extrinsic toe flexors';

  @override
  String get detailTargetExtrinsicToeExtensors => 'Extrinsic toe extensors';

  @override
  String get detailTargetFlexorHallucisLongus => 'Flexor hallucis longus';

  @override
  String get detailTargetFlexorDigitorumLongus => 'Flexor digitorum longus';

  @override
  String get detailTargetExtensorHallucisLongus => 'Extensor hallucis longus';

  @override
  String get detailTargetExtensorDigitorumLongus => 'Extensor digitorum longus';

  @override
  String get detailTargetIntrinsicFootMuscles => 'Intrinsic foot muscles';

  @override
  String get detailTargetAbductorHallucis => 'Abductor hallucis';

  @override
  String get detailTargetFlexorHallucisBrevis => 'Flexor hallucis brevis';

  @override
  String get detailTargetAdductorHallucis => 'Adductor hallucis';

  @override
  String get detailTargetAbductorDigitiMinimiFoot => 'Abductor digiti minimi (foot)';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot => 'Flexor digiti minimi brevis (foot)';

  @override
  String get detailTargetFlexorDigitorumBrevis => 'Flexor digitorum brevis';

  @override
  String get detailTargetQuadratusPlantae => 'Quadratus plantae';

  @override
  String get detailTargetFootLumbricals => 'Foot lumbricals';

  @override
  String get detailTargetPlantarInterossei => 'Plantar interossei';

  @override
  String get detailTargetDorsalFootInterossei => 'Dorsal foot interossei';

  @override
  String get detailTargetExtensorDigitorumBrevis => 'Extensor digitorum brevis';

  @override
  String get detailTargetExtensorHallucisBrevis => 'Extensor hallucis brevis';

  @override
  String get detailRegionNeck => 'Neck';

  @override
  String get detailRegionHip => 'Hip';

  @override
  String get detailRegionFoot => 'Lower leg and foot';

  @override
  String get detailNoMatches => 'Nothing found';

  @override
  String get detailSelected => 'Selected';

  @override
  String get detailTargetGastrocnemius => 'Gastrocnemius';

  @override
  String get detailManageLabel => 'Rename or delete';

  @override
  String get detailDeleteLabel => 'Delete label?';

  @override
  String detailDeleteLabelBody(String name) {
    return '$name is removed from every exercise that uses it. Your workouts stay as they are.';
  }

  @override
  String detailCustomName(String name) {
    return '$name (yours)';
  }

  @override
  String detailDuplicateName(String name, String index) {
    return '$name ($index)';
  }

  @override
  String get detailLabelHint => 'Grip, mobility…';

  @override
  String detailCreateNamed(String name) {
    return 'Add “$name”';
  }

  @override
  String detailUnclassifiedSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets have no detail yet.',
      one: '1 set has no detail yet.',
    );
    return '$_temp0';
  }

  @override
  String get periodTracking => 'Period tracking';

  @override
  String get periodTrackingHint => 'Opt in to cycle logging; otherwise it stays out of your way.';

  @override
  String get periodSettingsOpenCalendar => 'Open period calendar';

  @override
  String get periodSlowDownHint => 'Consider an easier session if you need it.';

  @override
  String get periodLogTitle => 'Period log';

  @override
  String get periodEstimateDisclaimer =>
      'Calendar estimates only. They are not contraception or medical advice.';

  @override
  String get periodCalendarIntro => 'Choose a day to log your period and optional daily details.';

  @override
  String get periodLegendLogged => 'Logged period';

  @override
  String get periodLegendProjected => 'Projected period';

  @override
  String get periodLegendFertile => 'Estimated fertile window';

  @override
  String get periodLegendDetails => 'Day details logged';

  @override
  String get periodShowPeriodForecast => 'Show projected period';

  @override
  String get periodShowFertilityForecast => 'Show estimated fertile window';

  @override
  String get periodForecastNeedsHistory =>
      'No personal estimate yet. Log at least two cycle starts and two completed periods.';

  @override
  String get periodNextExpected => 'Estimated next period';

  @override
  String get periodEstimatedPhase => 'Estimated phase for this day';

  @override
  String get periodLearnPhases => 'Learn about phases';

  @override
  String get periodPhasesTitle => 'Cycle phases';

  @override
  String get periodPhasesIntro => 'A general guide only. Phase timing varies between people and cycles.';

  @override
  String get periodPhaseMenstrual => 'Menstrual phase';

  @override
  String get periodPhaseFollicular => 'Follicular phase';

  @override
  String get periodPhaseOvulatory => 'Ovulatory phase';

  @override
  String get periodPhaseLuteal => 'Luteal phase';

  @override
  String get periodPhaseMenstrualInfo => 'The uterine lining is shed during menstrual bleeding.';

  @override
  String get periodPhaseFollicularInfo => 'Follicles develop and the uterine lining may build again.';

  @override
  String get periodPhaseOvulatoryInfo =>
      'Ovulation may occur around this phase; a calendar estimate cannot confirm it.';

  @override
  String get periodPhaseLutealInfo => 'This phase follows ovulation; its length and symptoms can vary.';

  @override
  String get periodPhaseCaveat =>
      'These descriptions are educational, not a diagnosis or a way to determine fertility. Ask a qualified clinician about health concerns.';

  @override
  String get periodSelectedDay => 'Selected day';

  @override
  String get periodEndOnSelectedDay => 'Mark period ended on this day';

  @override
  String get periodStartOnSelectedDay => 'Mark period started on this day';

  @override
  String get periodAlreadyRecorded => 'This day is already within a recorded period.';

  @override
  String get periodDailyDetailsTitle => 'Daily details';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => 'From Health Connect';

  @override
  String get periodFlow => 'Flow';

  @override
  String get periodFlowIntensity => 'Flow intensity';

  @override
  String get periodFlowSpotting => 'Spotting';

  @override
  String get periodFlowLight => 'Light';

  @override
  String get periodFlowMedium => 'Medium';

  @override
  String get periodFlowHeavy => 'Heavy';

  @override
  String get periodClots => 'Clots noticed';

  @override
  String get periodClotsNone => 'None';

  @override
  String get periodClotsSmall => 'Small';

  @override
  String get periodClotsMedium => 'Medium';

  @override
  String get periodClotsLarge => 'Large';

  @override
  String get periodPainLevel => 'Pain or cramps (0–10)';

  @override
  String get periodNone => 'none';

  @override
  String get periodSymptoms => 'Symptoms';

  @override
  String get periodCervicalMucus => 'Cervical mucus';

  @override
  String get periodMucusDry => 'Dry';

  @override
  String get periodMucusSticky => 'Sticky';

  @override
  String get periodMucusCreamy => 'Creamy';

  @override
  String get periodMucusWatery => 'Watery';

  @override
  String get periodMucusEggWhite => 'Egg-white-like';

  @override
  String get periodProduct => 'Period product';

  @override
  String get periodProductPad => 'Pad';

  @override
  String get periodProductTampon => 'Tampon';

  @override
  String get periodProductCup => 'Cup';

  @override
  String get periodProductDisc => 'Disc';

  @override
  String get periodProductOther => 'Other';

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
  String get periodCheckProduct => 'Check product';

  @override
  String get periodChangeProduct => 'Changed / emptied';

  @override
  String get periodProductChecked => 'Checked';

  @override
  String get periodProductChanged => 'Changed or emptied';

  @override
  String get periodPrivateNotes => 'Notes';

  @override
  String get periodHealthConnectHint =>
      'If enabled, supported flow and cervical mucus records can sync to Health Connect.';

  @override
  String get periodOptional => 'Optional';

  @override
  String get periodNotRecorded => 'Not recorded';

  @override
  String get periodDaySaved => 'Daily details saved.';

  @override
  String get periodCycleDetails => 'Cycle details';

  @override
  String get periodCycleNotes => 'Cycle notes';

  @override
  String get periodCycleLength => 'Cycle length';

  @override
  String periodDays(int days) {
    return '$days days';
  }

  @override
  String get periodCycleRecord => 'Period record';

  @override
  String get periodStarted => 'Started';

  @override
  String get periodEnded => 'Ended';

  @override
  String get periodEditCycle => 'Edit cycle details';

  @override
  String get periodSymptomCramps => 'Cramps';

  @override
  String get periodSymptomBloating => 'Bloating';

  @override
  String get periodSymptomHeadache => 'Headache';

  @override
  String get periodSymptomFatigue => 'Fatigue';

  @override
  String get periodSymptomLowMood => 'Low mood';

  @override
  String get periodSymptomNausea => 'Nausea';

  @override
  String get periodSymptomBackPain => 'Back pain';

  @override
  String get periodSymptomBreastTenderness => 'Breast tenderness';

  @override
  String get periodSymptomDiarrhea => 'Diarrhea';

  @override
  String get periodSymptomCravings => 'Cravings';

  @override
  String get periodSymptomInsomnia => 'Sleep difficulty';

  @override
  String get periodSymptomDizziness => 'Dizziness';

  @override
  String get healthLinkReadPeriods => 'Read period records';

  @override
  String get healthLinkReadPeriodsHint => 'Import periods recorded by your other health apps.';

  @override
  String get healthLinkWritePeriods => 'Share periods with Health Connect';

  @override
  String get healthLinkWritePeriodsHint => 'Send completed periods you log here to Health Connect.';

  @override
  String get periodHealthPermissionDenied => 'Health Connect permission was not granted.';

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
  String get healthPeriodSources => 'Jesselicious log · Health Connect';

  @override
  String get periodMarkOngoing => 'Mark ongoing';

  @override
  String get periodAverageCycle => 'Average cycle';

  @override
  String get periodOptionalDetails => 'Optional details';

  @override
  String get periodOngoing => 'Ongoing';

  @override
  String get periodAddEntry => 'Add a new entry';

  @override
  String get periodAlreadyStarted => 'A period is already recorded as starting on this day.';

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
