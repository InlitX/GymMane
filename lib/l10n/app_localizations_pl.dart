// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get languageName => 'Polski';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% vs poprzedni miesiąc';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Poziom $level · $streak';
  }

  @override
  String get save => 'ZAPISZ';

  @override
  String get cancel => 'Anuluj';

  @override
  String get cancelCaps => 'ANULUJ';

  @override
  String get deleteCaps => 'USUŃ';

  @override
  String get done => 'GOTOWE';

  @override
  String get set => 'Ustaw';

  @override
  String get home => 'START';

  @override
  String get progress => 'POSTĘP';

  @override
  String get exercises => 'ĆWICZENIA';

  @override
  String get settings => 'USTAWIENIA';

  @override
  String get today => 'DZISIAJ';

  @override
  String get thisWeek => 'TEN TYDZIEŃ';

  @override
  String get recommended => 'POLECANE';

  @override
  String get goal => 'CEL';

  @override
  String get volume => 'OBJĘTOŚĆ';

  @override
  String get setsToday => 'SERIE DZISIAJ';

  @override
  String get prs => 'REKORDY';

  @override
  String get todaysFocus => 'DZISIEJSZY CEL';

  @override
  String get todaysRoutine => 'DZISIEJSZY PLAN';

  @override
  String get startWorkout => 'ROZPOCZNIJ TRENING';

  @override
  String get routines => 'PLANY';

  @override
  String get tools => 'NARZĘDZIA';

  @override
  String get firstSessionHint => 'Wybierz mięśnie i zapisz pierwszy trening';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ćwiczeń', one: '$n ćwiczenie');
    return '$_temp0';
  }

  @override
  String get pushDay => 'DZIEŃ PUSH';

  @override
  String get pullDay => 'DZIEŃ PULL';

  @override
  String get legDay => 'NOGI';

  @override
  String get pushFocus => 'Klatka · Barki · Triceps';

  @override
  String get pullFocus => 'Plecy · Biceps · Kaptury';

  @override
  String get legFocus => 'Czworogłowe · Dwugłowe uda · Pośladki';

  @override
  String get train => 'TRENUJ';

  @override
  String get step1 => 'KROK 1 Z 2';

  @override
  String get step2 => 'KROK 2 Z 2';

  @override
  String get chooseFocus => 'WYBIERZ CEL';

  @override
  String get buildSession => 'UŁÓŻ TRENING';

  @override
  String get tapMuscles => 'Dotknij mięśni, które chcesz trenować, z przodu i z tyłu.';

  @override
  String get continueBtn => 'DALEJ';

  @override
  String get nothingForFocus => 'Brak ćwiczeń dla tego celu';

  @override
  String get goBackPick => 'Wróć i wybierz mięsień, dla którego masz ćwiczenia w bibliotece.';

  @override
  String pickedHint(int n) {
    return 'Ułożyliśmy trening. Dotknij, aby dodać lub usunąć dowolne z $n ćwiczeń.';
  }

  @override
  String get pickAnExercise => 'WYBIERZ ĆWICZENIE';

  @override
  String get searchAllExercises => 'Szukaj ćwiczenia…';

  @override
  String get noExercisesMatch => 'Brak pasujących ćwiczeń';

  @override
  String get createItInstead => 'Utwórz własne ćwiczenie';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ĆWICZEŃ', one: '$n ĆWICZENIE');
    return 'START · $_temp0';
  }

  @override
  String get inProgress => 'W TOKU';

  @override
  String get paused => 'WSTRZYMANO';

  @override
  String get last => 'OSTATNIO';

  @override
  String get rest => 'ODPOCZYNEK';

  @override
  String get skip => 'POMIŃ';

  @override
  String get addSet => '+ DODAJ SERIĘ';

  @override
  String get finishSession => 'ZAKOŃCZ TRENING';

  @override
  String get setDone => 'SERIA UKOŃCZONA';

  @override
  String get nextExercise => 'NASTĘPNE ĆWICZENIE';

  @override
  String get dropExerciseAction => 'Usuń ćwiczenie';

  @override
  String get restOff => 'Wył.';

  @override
  String get miniRest => 'Przerwa w rest-pause i cluster';

  @override
  String get miniRestHint => 'Przed seriami rest-pause lub cluster';

  @override
  String get gymPass => 'Karnet na siłownię';

  @override
  String get gymPassEmpty => 'Trzymaj tu kod swojej siłowni i wchodź bez karty';

  @override
  String get gymPassAdd => 'Dodaj karnet';

  @override
  String get gymPassScan => 'Zrób zdjęcie kodu';

  @override
  String get gymPassScanHint => 'Aparatem telefonu';

  @override
  String get gymPassPhoto => 'Ze zdjęcia lub zrzutu ekranu';

  @override
  String get gymPassPhotoHint => 'Na przykład zrzut ekranu z aplikacji twojej siłowni';

  @override
  String get gymPassType => 'Wpisz numer';

  @override
  String get gymPassTypeHint => 'Dla kodów kreskowych: numer wydrukowany pod spodem';

  @override
  String get gymPassNotFound => 'Na tym obrazie nie ma kodu QR. Spróbuj ostrzejszego albo wpisz numer.';

  @override
  String get gymPassName => 'Nazwa siłowni';

  @override
  String get gymPassDefaultName => 'Moja siłownia';

  @override
  String get gymPassCode => 'Kod';

  @override
  String get gymPassFormat => 'Rodzaj kodu';

  @override
  String get gymPassInvalid => 'Ten numer nie pasuje do tego rodzaju kodu';

  @override
  String get gymPassShowHint => 'Przyłóż go do czytnika. Jasność rośnie sama.';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => 'Karnet usunięty';

  @override
  String get gymPassEdit => 'Edytuj karnet';

  @override
  String get gymPassShow => 'Pokaż przy wejściu';

  @override
  String get gymPassPrivate => 'Zostaje tylko w twoim telefonie. Nic nie jest wysyłane.';

  @override
  String get gymPassColor => 'Kolor';

  @override
  String get gymPassRescan => 'Odczytaj kod ponownie';

  @override
  String get gymPassReading => 'Odczytywanie kodu…';

  @override
  String get gymPassSettingHint => 'Karta siłowni w profilu';

  @override
  String get gymPassMember => 'Członek';

  @override
  String get widgetHintActivity => 'Twoja mapa dni treningowych';

  @override
  String get widgetHintStats => 'Seria, objętość i sesje z tego tygodnia';

  @override
  String get widgetHintBody => 'Mięśnie, które trenowałeś';

  @override
  String get widgetHintToday => 'W skrócie: trenowałeś dziś?';

  @override
  String get widgetHintWeek => 'Plan tygodnia dzień po dniu';

  @override
  String get supportHintBug => 'Napisz mi na GitHubie, co się zepsuło';

  @override
  String get supportHintFeature => 'Zaproponuj pomysł na aplikację';

  @override
  String get supportHintStar => 'Pomaga, by więcej osób ją znalazło';

  @override
  String get supportHintCoffee => 'Wspiera rozwój. Za darmo i bez reklam';

  @override
  String get bodyweightNoteHint => 'Dodaj notatkę: jak się czujesz, co testujesz… (opcjonalnie)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Używaj $unit w tym ćwiczeniu';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'POWTÓRZENIA';

  @override
  String weightCol(String unit) {
    return 'CIĘŻAR ($unit)';
  }

  @override
  String get repsTitle => 'POWTÓRZENIA';

  @override
  String weightTitle(String unit) {
    return 'CIĘŻAR ($unit)';
  }

  @override
  String get sessionComplete => 'TRENING ZAPISANY';

  @override
  String get finishHeadlinePr => 'Nowy rekord życiowy';

  @override
  String get finishHeadlineGoal => 'Cel tygodniowy osiągnięty';

  @override
  String get finishHeadlineStreak => 'Seria utrzymana';

  @override
  String get finishHeadlineDefault => 'Kolejny trening za tobą';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs ćwiczeniach',
      one: 'jednym ćwiczeniu',
    );
    return 'Podniosłeś więcej niż kiedykolwiek w $_temp0. Wynik został zapisany.';
  }

  @override
  String get finishBodyGoal => 'Udało ci się wykonać zaplanowaną liczbę treningów w tym tygodniu.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak dni z rzędu. Najtrudniejsze jest nie przestawać.';
  }

  @override
  String get finishBodyDefault => 'Zapisane i policzone. To regularność napędza postęp.';

  @override
  String get vsLastTime => 'VS POPRZEDNIO';

  @override
  String get firstTime => 'Pierwszy zapis';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nowe rekordy',
      one: '$n nowy rekord',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'CZAS';

  @override
  String get setsCaps => 'SERIE';

  @override
  String exerciseXofY(int i, int n) {
    return 'ĆWICZENIE $i Z $n';
  }

  @override
  String get decrease => 'Zmniejsz';

  @override
  String get increase => 'Zwiększ';

  @override
  String markSet(int n) {
    return 'Oznacz serię $n jako ukończoną';
  }

  @override
  String get pauseWorkout => 'Wstrzymaj trening';

  @override
  String get resumeWorkout => 'Wznów trening';

  @override
  String get discardTitle => 'Odrzucić trening?';

  @override
  String get discardBody => 'Serie z tego treningu zostaną utracone.';

  @override
  String get keepTraining => 'Trenuj dalej';

  @override
  String get discard => 'Odrzuć';

  @override
  String get notifRestChannel => 'Minutnik odpoczynku';

  @override
  String get notifRestChannelWhy => 'Powiadamia, gdy przerwa między seriami się skończy';

  @override
  String get notifAlertChannel => 'Minutnik odpoczynku (alert)';

  @override
  String get notifAlertChannelWhy => 'Wyświetla baner od razu po zakończeniu przerwy';

  @override
  String get restOverTitle => 'Koniec odpoczynku';

  @override
  String get restOverBody => 'Wracamy, następna seria czeka.';

  @override
  String get allTimeSessions => 'TRENINGI';

  @override
  String get allTimeTime => 'CZAS';

  @override
  String get allTimeSets => 'SERIE';

  @override
  String get consistency => 'REGULARNOŚĆ';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zapisanych treningów',
      one: '$n zapisany trening',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return 'Seria $n dni';
  }

  @override
  String get bodyweight => 'MASA CIAŁA';

  @override
  String get logBodyweight => 'ZAPISZ MASĘ';

  @override
  String get trackWeight => 'Śledź swoją masę w czasie';

  @override
  String get muscleMap => 'MAPA MIĘŚNI';

  @override
  String get bodyMap => 'Mapa ciała';

  @override
  String get days7 => '7 D';

  @override
  String get days30 => '30 D';

  @override
  String get days90 => '90 D';

  @override
  String get days365 => '1 R';

  @override
  String get daysAll => 'Wszystko';

  @override
  String get weeklyAvgTitle => 'Średnia tygodniowa';

  @override
  String weekOfDate(String date) {
    return 'Tydzień od $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change w tym okresie';
  }

  @override
  String get heatLow => 'Nietrenowane';

  @override
  String get heatHigh => 'Maksymalna objętość';

  @override
  String get muscleMapEmpty => 'Zapisz trening, a twoje ciało zacznie się tutaj podświetlać.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => 'Dotknij mięśnia, aby zobaczyć, ile pracował.';

  @override
  String muscleMapBehind(String names) {
    return 'W tyle: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% celu';
  }

  @override
  String get muscleSplit => 'PODZIAŁ MIĘŚNI';

  @override
  String get personalRecords => 'REKORDY OSOBISTE';

  @override
  String get strength1rm => 'SIŁA · SZAC. 1RM';

  @override
  String get strengthEmpty => 'Zapisz ćwiczenie dwa razy, a pojawi się tutaj jego krzywa siły.';

  @override
  String oneRmEst(String w) {
    return 'Szac. 1RM: $w';
  }

  @override
  String get restDayShort => 'Dzień odpoczynku';

  @override
  String get restDay => 'Dzień odpoczynku, nic nie zapisano.';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteEntry => 'Usunąć ten wpis?';

  @override
  String deleteEntryBody(String name) {
    return '„$name” zostanie usunięte z tego dnia oraz z rekordów i wykresów.';
  }

  @override
  String get bodyweightHistory => 'HISTORIA';

  @override
  String get exercisesCaps => 'ĆWICZENIA';

  @override
  String get timeCaps => 'CZAS';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ćwiczeń w bibliotece',
      one: '$n ćwiczenie w bibliotece',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Szukaj ćwiczeń';

  @override
  String get muscleFilter => 'MIĘSIEŃ';

  @override
  String get levelFilter => 'POZIOM';

  @override
  String get kindLabel => 'RODZAJ';

  @override
  String get kindStrength => 'Siła';

  @override
  String get kindCalisthenics => 'Kalistenika';

  @override
  String get kindCardio => 'Cardio';

  @override
  String get kindStretch => 'Rozciąganie';

  @override
  String get newExercise => 'NOWE ĆWICZENIE';

  @override
  String get exerciseName => 'Nazwa ćwiczenia';

  @override
  String get equipmentLabel => 'SPRZĘT';

  @override
  String get addExercise => 'DODAJ ĆWICZENIE';

  @override
  String get advanced => 'ZAAWANSOWANE';

  @override
  String get demoMedia => 'DEMO';

  @override
  String get addMedia => 'Dodaj multimedia';

  @override
  String get mediaHint => 'Obraz, GIF lub wideo';

  @override
  String get changeMedia => 'Zmień';

  @override
  String get videoSelected => 'Wybrano wideo';

  @override
  String get favouritesOnly => 'Ulubione';

  @override
  String get noFavouritesYet => 'Brak ulubionych';

  @override
  String get noFavouritesHint => 'Dotknij gwiazdki przy ćwiczeniu, aby zachować je tutaj.';

  @override
  String get clearFilters => 'Wyczyść filtry';

  @override
  String get quickAddAmount => 'Ile zjadłeś';

  @override
  String get homeCardsTitle => 'Karty na ekranie głównym';

  @override
  String get homeCardsHint => 'To, co włączysz, pojawi się na ekranie głównym';

  @override
  String get homeCardFocus => 'Dziś';

  @override
  String get homeCardSteps => 'Kroki';

  @override
  String get homeCardWeek => 'Ten tydzień';

  @override
  String get homeCardRoutines => 'Plany';

  @override
  String get homeCardRecommended => 'Polecane';

  @override
  String get textSizeSetting => 'Rozmiar tekstu';

  @override
  String get textSizeSmall => 'Mały';

  @override
  String get textSizeNormal => 'Normalny';

  @override
  String get textSizeLarge => 'Duży';

  @override
  String get textSizeHint => 'Ponad rozmiar tekstu w telefonie';

  @override
  String get calmMotionSetting => 'Mniej animacji';

  @override
  String get calmMotionHint => 'Ekrany pojawiają się bez wsuwania';

  @override
  String get dishArchive => 'Archiwizuj';

  @override
  String get dishUnarchive => 'Przywróć';

  @override
  String get dishArchivedToast => 'Danie zarchiwizowane';

  @override
  String get filterShowLabel => 'Pokaż';

  @override
  String get noExercisesFound => 'Nie znaleziono ćwiczeń';

  @override
  String get noExercisesHint => 'Spróbuj innego wyszukiwania lub wyczyść filtry.';

  @override
  String get personalRecord => 'REKORD OSOBISTY';

  @override
  String get history => 'HISTORIA';

  @override
  String get noHistory => 'Nie zapisano jeszcze treningów. Wykonuj to ćwiczenie, aby zbudować historię.';

  @override
  String get notes => 'NOTATKI';

  @override
  String get notePlaceholder => 'Wskazówki, ustawienie, odczucia…';

  @override
  String notHere(String gear, String place) {
    return 'Brak $gear w $place';
  }

  @override
  String get notHereWhy => 'Zamień na coś, czego możesz dziś faktycznie użyć.';

  @override
  String get altHere => 'CO MOŻESZ TU ZROBIĆ';

  @override
  String get places => 'MOJE MIEJSCA';

  @override
  String get placesHint =>
      'Podaj sprzęt dostępny w każdym miejscu, a biblioteka pokaże tylko to, co możesz tam wykonać.';

  @override
  String get placeAll => 'Wszędzie';

  @override
  String get placeNew => 'Nowe miejsce';

  @override
  String get placeNamePlaceholder => 'Dom, siłownia, park…';

  @override
  String get placeGearLabel => 'DOSTĘPNY SPRZĘT';

  @override
  String placeExercises(int n) {
    return '$n ćwiczeń tutaj';
  }

  @override
  String get placeEmptyTitle => 'Trenuj, gdziekolwiek jesteś';

  @override
  String get placeEmptyBody =>
      'Miejsce to lista sprzętu, który masz w danej lokalizacji. Wybierz jedno na początek i edytuj później.';

  @override
  String get placeDeleteTitle => 'Usuń miejsce';

  @override
  String get placeDeleteBody => 'Usunięte zostanie tylko miejsce. Ćwiczenia i treningi zostaną.';

  @override
  String get placeGym => 'Siłownia';

  @override
  String get placeHome => 'Dom';

  @override
  String get placeOutdoors => 'Na zewnątrz';

  @override
  String get placeFilterLabel => 'MIEJSCE';

  @override
  String get noGearOnly => 'Bez sprzętu';

  @override
  String placeActive(String name) {
    return 'Trening w $name';
  }

  @override
  String get journal => 'DZIENNIK';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notatek',
      one: '1 notatka',
      zero: 'Brak notatek',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Notatka';

  @override
  String get noteKindPlan => 'Plan';

  @override
  String get noteKindDone => 'Sukces';

  @override
  String get noteKindPain => 'Dolegliwość';

  @override
  String get noteFilterAll => 'Wszystkie';

  @override
  String get newNote => 'Nowa notatka';

  @override
  String get editNote => 'Edytuj notatkę';

  @override
  String get addNote => 'DODAJ NOTATKĘ';

  @override
  String get noteEmptyTitle => 'Jeszcze nic nie zapisano';

  @override
  String get noteEmptyBody =>
      'Wskazówki, plany na następny raz, odczucia po treningu. Opcjonalnie ze zdjęciami lub filmem.';

  @override
  String get noteNoneForExercise => 'Brak notatek do tego ćwiczenia.';

  @override
  String get noteKindLabel => 'TYP';

  @override
  String get noteTextLabel => 'NOTATKA';

  @override
  String get noteDateLabel => 'DATA';

  @override
  String get noteExerciseLabel => 'ĆWICZENIE';

  @override
  String get noteMediaLabel => 'ZDJĘCIA I WIDEO';

  @override
  String get noteGeneral => 'Brak ćwiczenia';

  @override
  String get noteAttach => 'Dołącz';

  @override
  String get noteRemoveMedia => 'Usuń załącznik';

  @override
  String get deleteNoteTitle => 'Usuń notatkę';

  @override
  String get deleteNoteBody => 'Notatka i wszystkie załączniki zostaną trwale usunięte.';

  @override
  String get noteToday => 'Dzisiaj';

  @override
  String get noteYesterday => 'Wczoraj';

  @override
  String get noteAllNotes => 'Wszystkie notatki';

  @override
  String get noteCalendar => 'Kalendarz';

  @override
  String get noteNoneOnDay => 'Nic nie zapisano tego dnia';

  @override
  String get noteAddOnDay => 'Dodaj notatkę na ten dzień';

  @override
  String get notePrevMonth => 'Poprzedni miesiąc';

  @override
  String get noteNextMonth => 'Następny miesiąc';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notatek w tym miesiącu',
      one: '1 notatka w tym miesiącu',
      zero: 'Brak notatek w tym miesiącu',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'POMIARY';

  @override
  String get measuresHint => 'Od szyi po łydkę: obserwuj zmiany ciała, nie tylko ciężar na sztandze.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pomiarów',
      one: '1 pomiar',
      zero: 'Brak pomiarów',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Jeszcze nie zmierzono';

  @override
  String get measureHistory => 'HISTORIA';

  @override
  String get measureNeck => 'Szyja';

  @override
  String get measureShoulders => 'Barki';

  @override
  String get measureChest => 'Klatka';

  @override
  String get measureArm => 'Ramię';

  @override
  String get measureForearm => 'Przedramię';

  @override
  String get measureWaist => 'Talia';

  @override
  String get measureHips => 'Biodra';

  @override
  String get measureThigh => 'Udo';

  @override
  String get measureCalf => 'Łydka';

  @override
  String get measureBodyfat => 'Tkanka tłuszczowa';

  @override
  String get timeline => 'OŚ CZASU';

  @override
  String get hidePhotos => 'Ukryj zdjęcia';

  @override
  String get showPhotos => 'Pokaż zdjęcia';

  @override
  String get timelineHint => 'Ta sama poza, to samo miejsce, to samo światło. Za rok nie uwierzysz.';

  @override
  String get timelineEmptyTitle => 'Pierwsze zdjęcie rozpoczyna śledzenie';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zdjęć',
      one: '1 zdjęcie',
      zero: 'Brak zdjęć',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Przód';

  @override
  String get poseSide => 'Bok';

  @override
  String get poseBack => 'Tył';

  @override
  String get photoEvery => 'PRZYPOMNIJ';

  @override
  String photoEveryDays(int n) {
    return 'Co $n dni';
  }

  @override
  String get photoEveryOff => 'Nigdy';

  @override
  String get timelineEvery => 'GRUPUJ CO';

  @override
  String get custom => 'Niestandardowo';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Następne zdjęcie za $n dni',
      one: 'Następne zdjęcie jutro',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Czas na zdjęcie: zrób je dziś';

  @override
  String get addTodayPhotos => 'DODAJ DZISIEJSZE ZDJĘCIA';

  @override
  String posePhoto(String pose) {
    return 'Zdjęcie: $pose';
  }

  @override
  String get compare => 'PORÓWNAJ';

  @override
  String get compareNeedTwo => 'Zrób tę samą pozę w dwa różne dni, aby porównać je tutaj.';

  @override
  String dayNumber(int n) {
    return 'Dzień $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dni różnicy',
      one: '1 dzień różnicy',
      zero: 'Ten sam dzień',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Usuń ten dzień';

  @override
  String get deleteDayBody => 'Zdjęcia z tego dnia zostaną również trwale usunięte.';

  @override
  String get timelinePhotos => 'Zdjęcia';

  @override
  String get timelineBody => 'Mapa mięśni';

  @override
  String get timelineBodyEmpty => 'Zapisz trening, a mapa mięśni zacznie się tutaj wypełniać, bez zdjęć.';

  @override
  String get timelineBodyHint => 'Tworzone z twoich serii, nic nie jest wysyłane.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów',
      one: '1 trening',
      zero: 'Brak treningów',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Zdjęcia postępów';

  @override
  String get notifPhotoChannelWhy => 'Przypomnienie, gdy nadejdzie czas na kolejne zdjęcie postępów.';

  @override
  String get notifPhotoTitle => 'Czas na zdjęcie postępów';

  @override
  String notifPhotoBody(int n) {
    return '$n dni od poprzedniego. Ta sama poza, to samo światło.';
  }

  @override
  String get share => 'UDOSTĘPNIJ';

  @override
  String get sharePick => 'Co chcesz pokazać?';

  @override
  String get shareStreak => 'Seria i regularność';

  @override
  String get shareBody => 'Trenowane mięśnie';

  @override
  String get shareCompare => 'Przed / po';

  @override
  String get shareHint =>
      'Karta powstaje na telefonie. Nic go nie opuszcza, dopóki nie wybierzesz, gdzie ją wysłać.';

  @override
  String get shareFailed => 'Nie udało się utworzyć karty';

  @override
  String get shareWeekOf => 'OSTATNIE 7 DNI';

  @override
  String get shareStreakLabel => 'DNI Z RZĘDU';

  @override
  String get shareSessionsLabel => 'TRENINGI';

  @override
  String get shareVolumeLabel => 'OBJĘTOŚĆ';

  @override
  String get restForExercise => 'ODPOCZYNEK DLA TEGO ĆWICZENIA';

  @override
  String get restUsingDefault => 'Używa domyślnego czasu';

  @override
  String get restCustom => 'Tylko dla tego';

  @override
  String get setType => 'TYP SERII';

  @override
  String get setTypeNormal => 'Robocza';

  @override
  String get setTypeWarmup => 'Rozgrzewka';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeFailure => 'Do upadku';

  @override
  String get addWarmup => 'ROZGRZEWKA';

  @override
  String platesPerSide(String plates) {
    return 'Na stronę: $plates';
  }

  @override
  String get howTo => 'JAK WYKONAĆ';

  @override
  String get similar => 'PODOBNE';

  @override
  String get primaryLabel => 'GŁÓWNY';

  @override
  String get secondaryLabel => 'DRUGORZĘDNY';

  @override
  String get none => 'Brak';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n serii', one: '$n seria');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return 'objętość $v';
  }

  @override
  String get weeklyPlan => 'PLAN TYGODNIOWY';

  @override
  String get yourRoutines => 'TWOJE PLANY';

  @override
  String get noRoutines => 'Brak planów. Utwórz jeden i dodaj ćwiczenia.';

  @override
  String get newRoutine => 'NOWY PLAN';

  @override
  String get routineName => 'Nazwa planu';

  @override
  String get schedule => 'HARMONOGRAM';

  @override
  String get addFromList => 'Dodaj ćwiczenia z poniższej listy.';

  @override
  String get addExercises => 'Dodaj ćwiczenia';

  @override
  String get deleteRoutine => 'Usunąć ten plan?';

  @override
  String exercisesWithCount(int n) {
    return 'ĆWICZENIA · $n';
  }

  @override
  String setDay(String day) {
    return 'USTAW $day';
  }

  @override
  String get newRoutineName => 'Nowy plan';

  @override
  String get dragToReorder =>
      'Przeciągnij uchwyt z kropkami, aby zmienić kolejność, w tej kolejności trenujesz.';

  @override
  String reorderHandle(String name) {
    return 'Zmień kolejność: $name';
  }

  @override
  String get removeFromRoutine => 'Usuń z planu';

  @override
  String get dropExercise => 'Usunąć to ćwiczenie?';

  @override
  String dropExerciseBody(String name) {
    return '„$name” zostanie usunięte z treningu. Zapisane dane nie zostaną utracone.';
  }

  @override
  String get drop => 'Usuń';

  @override
  String get resetData => 'Usuń wszystkie moje dane';

  @override
  String get resetTitle => 'Usunąć wszystko?';

  @override
  String get resetBody =>
      'Treningi, rekordy, plany, notatki i profil. Tego nie można cofnąć: najpierw wyeksportuj kopię zapasową, jeśli możesz ich potrzebować.';

  @override
  String get resetConfirm => 'Usuń wszystko';

  @override
  String get resetDone => 'Wszystkie dane usunięte';

  @override
  String get support => 'POMOC';

  @override
  String get reportBug => 'Zgłoś błąd';

  @override
  String get requestFeature => 'Zaproponuj funkcję';

  @override
  String get starOnGithub => 'Dodaj gwiazdkę na GitHubie';

  @override
  String get buyCoffee => 'Postaw mi kawę';

  @override
  String get cantOpenLink => 'Nie udało się otworzyć linku';

  @override
  String get theme => 'Motyw';

  @override
  String get darkTheme => 'Ciemny';

  @override
  String get lightTheme => 'Jasny';

  @override
  String get amoledTheme => 'Czerń AMOLED';

  @override
  String get editDuration => 'Czas treningu';

  @override
  String get sessionName => 'Nazwa treningu';

  @override
  String get nameWorkout => 'Nazwij';

  @override
  String get sessionNameHint => 'np. Nogi, Push, Całe ciało';

  @override
  String get secondaryPickHint => 'Stuknij inne mięśnie, które pracują w tym ćwiczeniu.';

  @override
  String get languageLabel => 'Język';

  @override
  String get unitsLabel => 'Jednostki';

  @override
  String get restTimer => 'Minutnik odpoczynku';

  @override
  String get alarmBlockedTitle => 'Powiadomienia są wyłączone';

  @override
  String get alarmBlockedBody => 'Alarm odpoczynku nie zabrzmi przy zablokowanym ekranie';

  @override
  String get alarmBlockedAction => 'WŁĄCZ';

  @override
  String get alarmSound => 'Dźwięk alarmu';

  @override
  String get alarmDefaultName => 'Domyślny';

  @override
  String get alarmSoundHint => 'Użyj własnego dźwięku, maksymalnie 15 sekund';

  @override
  String get alarmChoose => 'Wybierz dźwięk…';

  @override
  String get alarmPreview => 'Odtwórz bieżący dźwięk';

  @override
  String get alarmReset => 'Przywróć domyślny dźwięk';

  @override
  String get alarmTooLong => 'Ten dźwięk trwa dłużej niż 15 sekund';

  @override
  String get alarmInvalid => 'Nie udało się odczytać pliku audio';

  @override
  String alarmChanged(String name) {
    return 'Ustawiono dźwięk alarmu na „$name”';
  }

  @override
  String get alarmChangedDefault => 'Przywrócono domyślny dźwięk';

  @override
  String get addActivityWidget => 'Dodaj widżet aktywności';

  @override
  String get addStatsWidget => 'Dodaj widżet statystyk';

  @override
  String get pinUnsupported => 'Dodaj go z menu widżetów programu uruchamiającego';

  @override
  String get background => 'Tło';

  @override
  String get bgNone => 'Brak';

  @override
  String get bgDots => 'Kropki';

  @override
  String get bgGrid => 'Siatka';

  @override
  String get exportCsv => 'Eksportuj treningi (CSV)';

  @override
  String get exportBackup => 'Eksportuj kopię zapasową (ZIP)';

  @override
  String get importBackup => 'Importuj kopię zapasową';

  @override
  String get importHint =>
      'Wybierz kopię .zip (lub starszy .json) wyeksportowaną z GymMane. Zastąpi ona bieżące dane, w tym multimedia.';

  @override
  String get import => 'Importuj';

  @override
  String get chooseFile => 'Wybierz plik';

  @override
  String get importFromApp => 'Importuj z innej aplikacji';

  @override
  String get importUnknownFormat => 'Plik musi zawierać kolumny: data, ćwiczenie, powtórzenia i ciężar';

  @override
  String get importZipNoWeights => 'Ten plik ZIP nie zawiera pliku z wagą';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pomiarów masy zaimportowano',
      one: '$n pomiar masy zaimportowany',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Nie udało się odczytać pliku';

  @override
  String get importUnitTitle => 'Jakiej jednostki używa ten plik?';

  @override
  String get importUnitBody => 'Ten eksport nie podaje jednostki wagi.';

  @override
  String get importNothing => 'Brak nowych danych do importu';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów zaimportowano',
      one: '$n trening zaimportowany',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'O GymMane';

  @override
  String get yourProfile => 'TWÓJ PROFIL';

  @override
  String get autofills => 'Automatycznie uzupełnia kalkulatory';

  @override
  String get onbUnitsWhy =>
      'Do ciężarów, wymiarów i dystansów. Możesz to zmienić w każdej chwili w Ustawieniach.';

  @override
  String get nameLabel => 'IMIĘ';

  @override
  String get sexLabel => 'PŁEĆ';

  @override
  String get macroProtein => 'BIAŁKO';

  @override
  String get macroCarbs => 'WĘGLOWODANY';

  @override
  String get macroFat => 'TŁUSZCZ';

  @override
  String get male => 'Mężczyzna';

  @override
  String get female => 'Kobieta';

  @override
  String get ageLabel => 'WIEK';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'WZROST';

  @override
  String get weightLabel => 'WAGA';

  @override
  String get weeklyGoal => 'CEL TYGODNIOWY';

  @override
  String get activityLabel => 'AKTYWNOŚĆ';

  @override
  String get addPhoto => 'Dodaj zdjęcie';

  @override
  String get removePhoto => 'Usuń zdjęcie';

  @override
  String get takePhoto => 'Zrób zdjęcie';

  @override
  String get chooseGallery => 'Wybierz z galerii';

  @override
  String get backupImported => 'Kopia zapasowa zaimportowana';

  @override
  String get backupFailed => 'Nie udało się odczytać kopii zapasowej';

  @override
  String get nothingToExport => 'Nie ma jeszcze czego eksportować: najpierw zapisz trening';

  @override
  String calculatorsCount(int n) {
    return '$n kalkulatorów do treningu';
  }

  @override
  String get result => 'WYNIK';

  @override
  String get weightLifted => 'PODNIESIONY CIĘŻAR';

  @override
  String get repsPerformed => 'WYKONANE POWTÓRZENIA';

  @override
  String get neck => 'SZYJA';

  @override
  String get waist => 'TALIA';

  @override
  String get hip => 'BIODRA (kobiety)';

  @override
  String get targetWeight => 'WAGA DOCELOWA';

  @override
  String get workingWeight => 'CIĘŻAR ROBOCZY';

  @override
  String get activityLevel => 'POZIOM AKTYWNOŚCI';

  @override
  String get barWeight => 'WAGA GRYFU';

  @override
  String get perSide => 'NA STRONĘ';

  @override
  String get justTheBar => 'Tylko gryf.';

  @override
  String perSideCount(int n) {
    return '× $n na stronę';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => 'Kalorie';

  @override
  String get toolNameBf => 'Tkanka tłuszczowa';

  @override
  String get toolNamePlate => 'Talerze';

  @override
  String get toolNameWarmup => 'Rozgrzewka';

  @override
  String get toolTitleRm => 'Kalkulator 1RM';

  @override
  String get toolTitleBmi => 'Kalkulator BMI';

  @override
  String get toolTitleCal => 'Kalorie i makro';

  @override
  String get toolTitleBf => '% tkanki tłuszczowej';

  @override
  String get toolTitlePlate => 'Kalkulator talerzy';

  @override
  String get toolTitleWarmup => 'Serie rozgrzewkowe';

  @override
  String get toolHintRm => 'Szacowane maksimum na 1 powtórzenie (wzór Epleya)';

  @override
  String get toolHintCal => 'Szacowane dzienne zapotrzebowanie na utrzymanie';

  @override
  String get toolHintBf => 'Szacunek metodą US Navy';

  @override
  String get toolHintPlate => 'Łączny ciężar sztangi';

  @override
  String get toolHintWarmup => 'Docelowy ciężar roboczy';

  @override
  String get toolDescRm => 'Szacowane maksimum na jedno powtórzenie';

  @override
  String get toolDescBmi => 'Wskaźnik masy ciała';

  @override
  String get toolDescCal => 'Kalorie i makroskładniki';

  @override
  String get toolDescBf => 'Procent tkanki tłuszczowej';

  @override
  String get toolDescPlate => 'Kalkulator talerzy';

  @override
  String get toolDescWarmup => 'Serie narastające rozgrzewki';

  @override
  String get bmiUnderweight => 'Niedowaga';

  @override
  String get bmiNormal => 'Prawidłowa masa';

  @override
  String get bmiOverweight => 'Nadwaga';

  @override
  String get bmiObese => 'Otyłość';

  @override
  String get actSedentary => 'Siedzący';

  @override
  String get actLight => 'Lekki';

  @override
  String get actActive => 'Aktywny';

  @override
  String get actModerate => 'Umiarkowany';

  @override
  String get actSedentaryHint => 'Desk job and little or no training';

  @override
  String get actLightHint => 'You train 1 or 2 days a week';

  @override
  String get actModerateHint => 'You train 3 to 5 days a week';

  @override
  String get actActiveHint => 'You train 6 or 7 days a week or have a physical job';

  @override
  String activityFromWorkouts(String level) {
    return 'Your workouts say: $level';
  }

  @override
  String get activityUse => 'Use';

  @override
  String get muscleChest => 'Klatka piersiowa';

  @override
  String get muscleBack => 'Plecy';

  @override
  String get muscleLowerBack => 'Dolny odcinek pleców';

  @override
  String get muscleShoulders => 'Barki';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleForearm => 'Przedramię';

  @override
  String get muscleTrapezius => 'Kaptury';

  @override
  String get muscleAbdomen => 'Brzuch';

  @override
  String get muscleObliques => 'Mięśnie skośne';

  @override
  String get muscleQuads => 'Czworogłowe';

  @override
  String get muscleHamstrings => 'Dwugłowe uda';

  @override
  String get muscleGlutes => 'Pośladki';

  @override
  String get muscleCalves => 'Łydki';

  @override
  String get mgChest => 'Klatka';

  @override
  String get mgBack => 'Plecy';

  @override
  String get mgLegs => 'Nogi';

  @override
  String get mgShoulders => 'Barki';

  @override
  String get mgArms => 'Ramiona';

  @override
  String get mgCore => 'Core';

  @override
  String get equipBarbell => 'Sztanga';

  @override
  String get equipDumbbell => 'Hantla';

  @override
  String get equipCable => 'Wyciąg';

  @override
  String get equipMachine => 'Maszyna';

  @override
  String get equipBodyweight => 'Masa ciała';

  @override
  String get equipWeighted => 'Z obciążeniem';

  @override
  String get equipBand => 'Guma';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Kółka';

  @override
  String get equipOther => 'Inne';

  @override
  String get diffBeginner => 'Początkujący';

  @override
  String get diffAdvanced => 'Zaawansowany';

  @override
  String get diffIntermediate => 'Średniozaawansowany';

  @override
  String get about => 'O APLIKACJI';

  @override
  String version(String v) {
    return 'Wersja $v';
  }

  @override
  String get freeForever => 'Darmowe na zawsze';

  @override
  String get freeForeverWhy => 'Bez subskrypcji, bez reklam, bez płatnych blokad.';

  @override
  String get fullyOffline => '100% offline';

  @override
  String get fullyOfflineWhy => 'Bez konta, bez serwera. Twoje treningi nigdy nie opuszczają telefonu.';

  @override
  String get yoursToTake => 'Twoje dane należą do ciebie';

  @override
  String get yoursToTakeWhy => 'Eksportuj do CSV kiedy chcesz i usuń wszystko jednym ruchem.';

  @override
  String get whatsInside => 'ZAWARTOŚĆ';

  @override
  String exercisesInside(int n) {
    return '$n ćwiczeń';
  }

  @override
  String get exercisesInsideWhy => 'Każde z animacją i instrukcją krok po kroku.';

  @override
  String get calculatorsInside => '12 kalkulatorów';

  @override
  String get calculatorsInsideWhy =>
      '1RM, talerze, BMI, kalorie, tkanka tłuszczowa, FFMI, rozgrzewka, ciężar według RPE i punktacje siły DOTS i Wilks, wszystko na podstawie opublikowanych wzorów.';

  @override
  String get mathInside => 'Przejrzyste obliczenia';

  @override
  String get mathInsideWhy =>
      'Objętość, rekordy i serie są liczone z twoich danych. Nic nie jest tylko ozdobą.';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy => '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => 'SERIA';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'dni', one: 'dzień');
    return '$_temp0';
  }

  @override
  String get reset => 'RESETUJ';

  @override
  String get welcomeKicker => 'WITAJ W';

  @override
  String get welcomeBlurb => 'Wszystko zostaje na telefonie. Bez konta, bez internetu, bez opłat.';

  @override
  String get welcomeStart => 'ZACZNIJ';

  @override
  String onbStep(int i, int n) {
    return 'KROK $i Z $n';
  }

  @override
  String get onbNameTitle => 'Jak mamy się do ciebie zwracać?';

  @override
  String get onbNameHint => 'Twoje imię';

  @override
  String get onbPhotoAdd => 'Dodaj zdjęcie';

  @override
  String get onbPhotoChange => 'Zmień zdjęcie';

  @override
  String get onbPhotoTitle => 'Dodaj twarz do profilu';

  @override
  String get onbPhotoWhy => 'Opcjonalnie. Zostaje w telefonie i możesz je zmienić w profilu w każdej chwili.';

  @override
  String get onbPhotoLater => 'PÓŹNIEJ';

  @override
  String get onbNameWhy => 'Używane tylko do powitania. Nigdy nie opuszcza telefonu.';

  @override
  String get onbBodyTitle => 'Kilka danych';

  @override
  String get onbBodyWhy => 'Służą do kalkulatorów. Możesz je zmienić w Ustawieniach w dowolnym momencie.';

  @override
  String get onbGoalTitle => 'Jak często trenujesz?';

  @override
  String get onbGoalWhy => 'Ustala cel tygodniowy. Bądź realistą, nie przesadzaj z ambicją.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów tygodniowo',
      one: '$n trening tygodniowo',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Kilogramy czy funty?';

  @override
  String get next => 'DALEJ';

  @override
  String get back => 'WSTECZ';

  @override
  String get skip2 => 'Pomiń';

  @override
  String get madeWithLoveBy => 'STWORZONE Z MIŁOŚCIĄ PRZEZ';

  @override
  String get sourceCode => 'KOD ŹRÓDŁOWY';

  @override
  String get suggested => 'SUGEROWANE';

  @override
  String get results => 'WYNIKI';

  @override
  String get noMatches => 'Żadne ćwiczenie nie pasuje do wyszukiwania.';

  @override
  String get tapToEdit => 'Dotknij ołówka, aby poprawić wpis, lub kosza, aby go usunąć.';

  @override
  String get editEntry => 'Edytuj';

  @override
  String get editEntryHint => 'Popraw powtórzenia lub ciężar dowolnej serii.';

  @override
  String get removeSet => 'Usuń serię';

  @override
  String get continueWorkout => 'KONTYNUUJ';

  @override
  String get continueWorkoutBody =>
      'Trening zostanie wznowiony z już zaznaczonymi seriami. Po ponownym zakończeniu zostanie zapisany z pierwotną datą.';

  @override
  String get addBodyWidget => 'Dodaj widżet mapy mięśni';

  @override
  String get repsOnly => 'Tylko powtórzenia';

  @override
  String get repsOnlyHint => 'Zapisuj to ćwiczenie bez ciężaru.';

  @override
  String get eachSide => 'Każda strona';

  @override
  String get eachSideHint => 'Czas leci raz na każdą stronę, a przerwa zaczyna się po obu.';

  @override
  String get useDefaultArt => 'Przywróć domyślną ilustrację';

  @override
  String daysShort(int n) {
    return '$n d';
  }

  @override
  String get focusCard => 'Dzisiejszy cel';

  @override
  String get autoAdvance => 'Automatycznie przechodź dalej';

  @override
  String get keepScreenOn => 'Nie wygaszaj ekranu podczas treningu';

  @override
  String get hrStrapSetting => 'Heart rate monitor';

  @override
  String get hrStrapHint => 'A strap or watch that broadcasts your heart rate over Bluetooth';

  @override
  String get hrStrapConnect => 'Connect';

  @override
  String get hrStrapForgetTitle => 'Forget this monitor?';

  @override
  String get hrStrapForgetBody => 'GymMane will stop reading its heart rate during workouts.';

  @override
  String get hrStrapForget => 'Forget';

  @override
  String get lockWorkout => 'Zablokuj ekran';

  @override
  String get unlockWorkout => 'Odblokuj';

  @override
  String get holdToUnlock => 'Przytrzymaj, aby odblokować';

  @override
  String get liveChannel => 'Trwający trening';

  @override
  String get liveChannelWhy => 'Pokazuje bieżące ćwiczenie, serię i czas przerwy podczas treningu';

  @override
  String liveSet(int n, int total) {
    return 'Seria $n z $total';
  }

  @override
  String get liveResting => 'Przerwa';

  @override
  String get liveAllDone => 'Wszystkie serie zrobione';

  @override
  String get autoAdvanceHint => 'Przechodzi dalej po ostatniej serii';

  @override
  String get placePlates => 'Talerze i gryf';

  @override
  String get platesAll => 'Wszystko dostępne';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rozmiarów', one: '$n rozmiar');
    return '$_temp0';
  }

  @override
  String get platePairs => 'PARY';

  @override
  String plateAchievable(String w) {
    return 'Najbliższy możliwy ciężar: $w';
  }

  @override
  String get autoWarmup => 'Zacznij od serii rozgrzewkowych';

  @override
  String get autoWarmupHint => 'Dodaje serie narastające po otwarciu treningu.';

  @override
  String get trainReminder => 'Przypomnienie o treningu';

  @override
  String get trainReminderHint => 'Przypomnienie o tej porze tylko w dni, na które zaplanowano plan.';

  @override
  String get reminderExactTime => 'Dokładna godzina';

  @override
  String get toastSoundSetting => 'Dźwięk powiadomień';

  @override
  String get toastSoundHint => 'Cichy dźwięk przy każdym powiadomieniu';

  @override
  String get notifTrainChannel => 'Przypomnienie o treningu';

  @override
  String get notifTrainChannelWhy => 'Przypomnienie o treningu w zaplanowane dni.';

  @override
  String get notifTrainTitle => 'Czas na trening';

  @override
  String get notifTrainBody => 'Twój plan czeka.';

  @override
  String get planIntro => 'Ułóż mi plan treningowy używając tylko ćwiczeń z tej listy.';

  @override
  String get planFormat => 'Odpowiedz wyłącznie w JSON, w tym formacie:';

  @override
  String get planNothing => 'Żadne ćwiczenie z tego pliku nie pasuje do twojej biblioteki';

  @override
  String get planFailed => 'Ten plik nie jest planem, który GymMane potrafi odczytać';

  @override
  String get routineGroup => 'Grupa';

  @override
  String get newGroup => 'Nowa grupa';

  @override
  String get noGroup => 'Brak grupy';

  @override
  String get groupNameHint => 'Push / Pull / Nogi, 5×5…';

  @override
  String get filters => 'Filtry';

  @override
  String get setsPlannedHint =>
      'Wybierz liczbę serii dla każdego ćwiczenia. Trening otworzy się z gotowym planem.';

  @override
  String get nextTime => 'NASTĘPNYM RAZEM';

  @override
  String get nextHold => 'utrzymuj ten sam ciężar, aż wykonasz wszystkie powtórzenia';

  @override
  String get bgPhoto => 'Twoje zdjęcie';

  @override
  String get bgPhotoPick => 'Wybierz zdjęcie';

  @override
  String get bgPhotoChange => 'Zmień zdjęcie';

  @override
  String get bgPhotoRemove => 'Usuń zdjęcie';

  @override
  String get bgDim => 'PRZYCIEMNIENIE';

  @override
  String get dimSoft => 'Lekkie';

  @override
  String get dimMedium => 'Średnie';

  @override
  String get dimStrong => 'Mocne';

  @override
  String get bgPhotoHint =>
      'Pojawia się za całym interfejsem, przyciemnione, aby aplikacja pozostała czytelna.';

  @override
  String get reminderSmart => 'Inteligentne';

  @override
  String get reminderFixed => 'Stała godzina';

  @override
  String get reminderSmartHint =>
      'Używa dni i godzin, w których faktycznie trenujesz, i milczy, jeśli tego dnia trening już był.';

  @override
  String get reminderSmartEmpty => 'Zapisz jeszcze kilka treningów, aby aplikacja poznała twoje nawyki.';

  @override
  String habitFocus(String day) {
    return 'co zwykle trenujesz w $day';
  }

  @override
  String get duplicateRoutine => 'Duplikuj plan';

  @override
  String copySuffix(String name) {
    return '$name (kopia)';
  }

  @override
  String get saveAsRoutine => 'ZAPISZ JAKO PLAN';

  @override
  String get savedAsRoutine => 'Zapisano jako plan';

  @override
  String get templates => 'Gotowe plany';

  @override
  String get templatesHint => 'Klasyczne plany zbudowane z twojej biblioteki. Potem możesz wszystko zmienić.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plany dodane',
      one: '$n plan dodany',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Trzy treningi całego ciała w tygodniu. Idealne na początek.';

  @override
  String get tplPpl => 'Push, pull i nogi. Trzy lub sześć dni w tygodniu.';

  @override
  String get tplArnold => 'Klatka i plecy, barki i ręce, nogi. Klasyczny split na sześć dni.';

  @override
  String get tplUpperlower => 'Góra i dół ciała, cztery dni w tygodniu.';

  @override
  String get tplStronglifts => 'Dwa naprzemienne treningi po pięć serii po pięć powtórzeń.';

  @override
  String get tplStartingstrength => 'Przysiad na każdym treningu, z dwoma naprzemiennymi zestawami.';

  @override
  String get tplHome => 'Tylko drążek do podciągania i podłoga.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n dni', one: '$n dzień');
    return '$_temp0';
  }

  @override
  String get logRpe => 'Zapisuj wysiłek (RPE)';

  @override
  String get rpeHint => '10 = brak możliwości kolejnego powtórzenia; 8 = około dwa powtórzenia w zapasie.';

  @override
  String get superset => 'Superseria';

  @override
  String get supersetLink => 'Połącz z następnym';

  @override
  String get supersetUnlink => 'Odłącz od następnego';

  @override
  String get supersetHint =>
      'Bez odpoczynku między połączonymi ćwiczeniami, przechodzisz od razu do następnego.';

  @override
  String get jumpSet => 'Seria skokowa';

  @override
  String get jumpSetHint => 'Odpoczywaj też po każdym połączonym ćwiczeniu, a potem przejdź do następnego.';

  @override
  String get jumpSetLink => 'Zrób z tego serię skokową';

  @override
  String get aiRoutine => 'Plan z AI';

  @override
  String get aiIntro =>
      'GymMane nigdy nie łączy się bezpośrednio z AI. Eksportujesz listę ćwiczeń, wklejasz ją do używanego asystenta, a potem importujesz jego odpowiedź. Nic samo nie opuszcza telefonu.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nazw nie było w bibliotece',
      one: '1 nazwy nie było w bibliotece',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv => 'Każdy inny CSV z datą, ćwiczeniem, powtórzeniami i ciężarem';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'Potrzebujesz innej aplikacji? Poproś o jej dodanie';

  @override
  String get awardFirstStepName => 'Pierwszy krok';

  @override
  String get awardFirstStepLine => 'Witaj w GymMane. Ten dostajesz w prezencie.';

  @override
  String get awardFirstWorkoutName => 'Pierwszy trening';

  @override
  String get awardFirstWorkoutLine => 'Pierwszy zapisany. To najtrudniejszy.';

  @override
  String get awardFirstRoutineName => 'Pierwszy plan';

  @override
  String get awardFirstRoutineLine => 'Masz teraz plan, do którego możesz wracać.';

  @override
  String get awardFirstRecordName => 'Pierwszy rekord';

  @override
  String get awardFirstRecordLine => 'Pobiłeś swój najlepszy wynik w ćwiczeniu.';

  @override
  String get awardStreak3Name => 'Trzy z rzędu';

  @override
  String get awardStreak3Line => 'Trzy dni z rzędu. Tak to się zaczyna.';

  @override
  String get awardTonne1Name => 'Jedna tona';

  @override
  String get awardTonne1Line => 'Łącznie tysiąc kilogramów podniesionych w seriach.';

  @override
  String get awardSets100Name => 'Sto serii';

  @override
  String get awardSets100Line => 'Sto ukończonych serii, jedna po drugiej.';

  @override
  String get awardHours10Name => 'Dziesięć godzin';

  @override
  String get awardHours10Line => 'Dziesięć godzin treningu na liczniku.';

  @override
  String get awardWorkouts50Name => 'Pięćdziesiąt treningów';

  @override
  String get awardWorkouts50Line => 'Pięćdziesiąt treningów za tobą.';

  @override
  String get awardHours50Name => 'Pięćdziesiąt godzin';

  @override
  String get awardHours50Line => 'Pięćdziesiąt godzin spędzonych na treningu.';

  @override
  String get awardsTitle => 'Medale';

  @override
  String get yearTitle => 'Twój rok';

  @override
  String get yearBestMonth => 'Najlepszy miesiąc';

  @override
  String get yearMonths => 'miesięcy';

  @override
  String get awardSpinHint => 'Przeciągnij medal, aby go obrócić';

  @override
  String get awardUnlocked => 'Odblokowano nowe osiągnięcie';

  @override
  String get awardNice => 'Brawo!';

  @override
  String get awardSaveImage => 'Zapisz obraz';

  @override
  String get awardSaved => 'Zapisano w galerii';

  @override
  String get awardStreak7Name => 'Siedem dni';

  @override
  String get awardStreak7Line => 'Cały tydzień bez opuszczenia dnia.';

  @override
  String get awardStreak30Name => 'Trzydzieści dni';

  @override
  String get awardStreak30Line => 'Miesiąc z rzędu. Teraz to już nawyk.';

  @override
  String get awardWorkouts100Name => 'Sto treningów';

  @override
  String get awardWorkouts100Line => 'Sto treningów zapisanych od początku do końca.';

  @override
  String get awardTonnes100Name => 'Sto ton';

  @override
  String get awardTonnes100Line => 'Wszystko, co podniosłeś, daje 100 000 kg.';

  @override
  String get awardSets1000Name => 'Tysiąc serii';

  @override
  String get awardSets1000Line => 'Seria po serii, aż do tysiąca.';

  @override
  String get profile => 'Profil';

  @override
  String get editProfile => 'Edytuj profil';

  @override
  String get pickBadge => 'Odznaka';

  @override
  String get statWorkouts => 'Treningi';

  @override
  String get statTrained => 'Trening';

  @override
  String get statSets => 'Serie';

  @override
  String get statLifted => 'Podniesiono';

  @override
  String get statStreak => 'Seria';

  @override
  String get statDays => 'dni';

  @override
  String get unitHours => 'g';

  @override
  String get unitDays => 'dni';

  @override
  String get snapshots => 'Zdjęcia';

  @override
  String get snapNow => 'Zrób teraz';

  @override
  String get addCover => 'Dodaj okładkę';

  @override
  String get addTodayWidget => 'Czy dzisiejszy trening wykonany';

  @override
  String get photosCard => 'Twoje zdjęcia';

  @override
  String get handleLabel => 'Nazwa użytkownika';

  @override
  String get setupTitle => 'Uzupełnij te dane, a reszta strony wypełni się automatycznie';

  @override
  String get setupHint => 'Każda liczba pochodzi z twoich zapisów. Nic nie jest nigdzie wysyłane.';

  @override
  String get setupWorkout => 'Zapisz pierwszy trening';

  @override
  String get setupWeight => 'Zapisz masę ciała';

  @override
  String get setupMeasures => 'Zrób pomiary ciała';

  @override
  String get setupPhoto => 'Zrób pierwsze zdjęcie postępów';

  @override
  String get progressTitle => 'Postęp';

  @override
  String get tileVolume30 => 'Objętość · 30 d';

  @override
  String get tileAddWeight => 'Dodaj swoje';

  @override
  String get heatToneTitle => 'Kolor mapy cieplnej';

  @override
  String get heatToneHint => 'Zmienia tylko kolor siatki i ciała.';

  @override
  String get thisWeekTitle => 'Ten tydzień';

  @override
  String get momentsEmptyTitle => 'Jeszcze nic tu nie ma';

  @override
  String get deletePhotoTitle => 'Usunąć to zdjęcie?';

  @override
  String get deletePhotoBody => 'Zostanie trwale usunięte.';

  @override
  String get awardsEarned => 'Zdobyte';

  @override
  String get awardsLocked => 'Zablokowane';

  @override
  String get awardStreak100Name => 'Sto dni';

  @override
  String get awardWorkouts10Name => 'Dziesięć treningów';

  @override
  String get awardWorkouts10Line => 'Pierwsze dziesięć robi różnicę.';

  @override
  String get awardWorkouts365Name => 'Trzysta sześćdziesiąt pięć';

  @override
  String get awardWorkouts365Line => 'Trening na każdy dzień roku, zapisywany jeden po drugim.';

  @override
  String get awardFood1Name => 'First bite';

  @override
  String get awardFood1Line => 'Your first meal logged.';

  @override
  String get awardFood7Name => 'A week on the plate';

  @override
  String get awardFood7Line => 'Food logged on seven different days.';

  @override
  String get awardWater30Name => 'Well watered';

  @override
  String get awardWater30Line => 'Water logged on thirty different days.';

  @override
  String get awardFood30Name => 'Kitchen habit';

  @override
  String get awardFood30Line => 'Food logged on thirty different days.';

  @override
  String get awardFood100Name => 'Fuel keeper';

  @override
  String get awardFood100Line => 'A hundred days of meals logged.';

  @override
  String get awardKm5Name => 'First 5K';

  @override
  String get awardKm5Line => 'Five kilometres of cardio in total.';

  @override
  String get awardKm21Name => 'Half marathon';

  @override
  String get awardKm21Line => 'Twenty-one kilometres covered in total.';

  @override
  String get awardKm42Name => 'Marathon';

  @override
  String get awardKm42Line => 'A full marathon of distance, piece by piece.';

  @override
  String get awardKm100Name => 'The hundred';

  @override
  String get awardKm100Line => 'A hundred kilometres behind you.';

  @override
  String get awardKm250Name => 'Long road';

  @override
  String get awardKm250Line => 'Two hundred and fifty kilometres covered.';

  @override
  String get awardStreak365Name => 'A whole year';

  @override
  String get awardStreak365Line => 'A streak of 365 days. Few ever get here.';

  @override
  String get awardWorkouts500Name => 'Five hundred';

  @override
  String get awardWorkouts500Line => 'Five hundred workouts logged.';

  @override
  String get awardWorkouts1000Name => 'The thousand';

  @override
  String get awardWorkouts1000Line => 'A thousand workouts. A life of training.';

  @override
  String get awardTonnes1000Name => 'A thousand tonnes';

  @override
  String get awardTonnes1000Line => 'A million kilos lifted across your sets.';

  @override
  String get awardHours500Name => 'Five hundred hours';

  @override
  String get awardHours500Line => 'Five hundred hours of training on the clock.';

  @override
  String get awardRecords100Name => 'Record hunter';

  @override
  String get awardRecords100Line => 'A hundred personal records broken.';

  @override
  String get awardHeavyDayName => 'Heavy day';

  @override
  String get awardHeavyDayLine => 'Ten tonnes moved in a single workout.';

  @override
  String get awardEarlyBirdName => 'Early bird';

  @override
  String get awardEarlyBirdLine => 'Twenty-five workouts started before 7 am.';

  @override
  String get awardExercises75Name => 'Explorer';

  @override
  String get awardExercises75Line => 'Seventy-five different exercises trained.';

  @override
  String get awardSets10000Name => 'Ten thousand';

  @override
  String get awardSets10000Line => 'Ten thousand sets finished, one at a time.';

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
  String get awardTonnes10Name => 'Dziesięć ton';

  @override
  String get awardTonnes10Line => 'Dziesięć tysięcy kilogramów przeszło przez twoje ręce.';

  @override
  String get awardHours100Name => 'Sto godzin';

  @override
  String get awardHours100Line => 'Sto godzin pod sztangą, z włączonym zegarem.';

  @override
  String awardWonOn(String date) {
    return 'Zdobyto $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Złota',
      'blue': 'Niebieska',
      'green': 'Zielona',
      'other': 'Odznaka',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Od $date';
  }

  @override
  String levelShort(int n) {
    return 'Poziom $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów do poziomu $next',
      one: '1 trening do poziomu $next',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n cm';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'Żar',
      'green': 'Zielony',
      'blue': 'Niebieski',
      'mono': 'Szary',
      'other': 'Kolor',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n serii';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n z $goal w tym tygodniu';
  }

  @override
  String momentCount(int n) {
    return '$n zdjęć';
  }

  @override
  String photosSelected(int n) {
    return 'Zaznaczono: $n';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'Usunąć zdjęcia ($n)?';
  }

  @override
  String get momentsEmptyHint =>
      'Zrób zdjęcie siłowni, tablicy, załadowanej sztangi. Czegokolwiek, co chcesz zapamiętać. Zostaje na telefonie i tylko ty je widzisz.';

  @override
  String get awardStreak100Line => 'Sto dni z rzędu. To już nie motywacja, to nawyk.';

  @override
  String get coverLabel => 'OKŁADKA';

  @override
  String get removeCover => 'Usuń okładkę';

  @override
  String get startTitle => 'Rozpocznij trening';

  @override
  String get logTitle => 'Zapisz trening';

  @override
  String get logHint => 'Bez minutnika, po prostu wpisz, co zrobiłeś.';

  @override
  String get orStartFrom => 'Lub zacznij od';

  @override
  String get pickExercisesOption => 'Wybierz ćwiczenia';

  @override
  String get chooseFocusOption => 'Wybierz cel';

  @override
  String get plannedRoutine => 'ZAPLANOWANE';

  @override
  String get logWorkoutAction => 'ZAPISZ TRENING';

  @override
  String get logging => 'ZAPISYWANIE';

  @override
  String get placesLabel => 'Moje miejsca';

  @override
  String get undo => 'Cofnij';

  @override
  String get deleteSet => 'Usuń serię';

  @override
  String get setDeleted => 'Seria usunięta';

  @override
  String get removeWarmup => 'Usuń rozgrzewkę';

  @override
  String get addWeightAction => 'Dodaj ciężar';

  @override
  String get workoutOverview => 'Ten trening';

  @override
  String get allExercisesShort => 'Wszystkie';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total serii';
  }

  @override
  String get nowLabel => 'Teraz';

  @override
  String get deleteWorkout => 'Usuń trening';

  @override
  String get deleteWorkoutBody => 'Ten trening i wszystkie jego serie zostaną usunięte z historii.';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeAutoHint => 'Jak w telefonie';

  @override
  String get demoSizeTitle => 'Demo ćwiczenia podczas treningu';

  @override
  String get demoLarge => 'Duże';

  @override
  String get demoSmall => 'Małe';

  @override
  String get demoOff => 'Ukryte';

  @override
  String get demoLoopTitle => 'Animacja demo';

  @override
  String get demoLoopAlways => 'W pętli';

  @override
  String get demoLoopShort => '10 sekund';

  @override
  String get demoLoopHint =>
      'Porusza się przez około 10 sekund i zatrzymuje w pozycji wyjściowej. Stuknij demo, aby obejrzeć je ponownie.';

  @override
  String get alarmStyleTitle => 'Po końcu przerwy';

  @override
  String get alarmStyleLoud => 'Zawsze dzwoń';

  @override
  String get alarmStyleQuiet => 'Szanuj tryb cichy';

  @override
  String get alarmStyleVibrate => 'Tylko wibracje';

  @override
  String get alarmStyleHint =>
      '„Zawsze dzwoń” używa głośności alarmu, nawet w trybie cichym. „Szanuj tryb cichy” używa głośności powiadomień i tylko wibruje, gdy telefon jest wyciszony.';

  @override
  String get suggestedPicks => 'Polecane dla ciebie';

  @override
  String get moreOptions => 'Więcej opcji';

  @override
  String get suggestInWorkouts => 'Proponuj w szybkich treningach';

  @override
  String get suggestInWorkoutsHint => 'Wyłączone nie trafia do propozycji. Nadal możesz dodać je ręcznie.';

  @override
  String get onbPlaceTitle => 'Gdzie trenujesz?';

  @override
  String get onbPlaceWhy =>
      'Zaznacz wszystkie miejsca, w których trenujesz. Zaproponujemy tylko to, co możesz zrobić w każdym z nich.';

  @override
  String get onbPlaceGear => 'Co tam masz?';

  @override
  String distanceCol(String unit) {
    return 'DYSTANS ($unit)';
  }

  @override
  String get timeCol => 'CZAS';

  @override
  String get timePerSideCol => 'CZAS / STRONA';

  @override
  String get timeMinutesTitle => 'Czas (minuty)';

  @override
  String get timeSecondsTitle => 'Czas (sekundy)';

  @override
  String distanceTitle(String unit) {
    return 'Dystans ($unit)';
  }

  @override
  String get holdLabel => 'Utrzymaj';

  @override
  String get stopLabel => 'Stop';

  @override
  String startHold(String time) {
    return 'Start · $time';
  }

  @override
  String get exerciseTypeLabel => 'Zapisuj';

  @override
  String get typeReps => 'Powtórzenia i ciężar';

  @override
  String get typeTime => 'Czas';

  @override
  String get typeCardio => 'Dystans i czas';

  @override
  String get exerciseTypeHint =>
      'Cardio, jak bieganie czy pływanie, zapisuje dystans i czas. Pozycje statyczne, jak deska, zapisują czas.';

  @override
  String get howToLabel => 'Jak wykonać (opcjonalnie)';

  @override
  String get howToHint => 'Jeden krok w linii';

  @override
  String get editExercise => 'Edytuj ćwiczenie';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get noStepsYet => 'Brak kroków. Zapisz własne, żeby pamiętać, jak to robisz.';

  @override
  String get addSteps => 'Zapisz kroki';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo => 'Zwykła seria. Liczy się do objętości i rekordów.';

  @override
  String get setTypeWarmupInfo => 'Lekkie serie na rozgrzewkę. Nie liczą się do objętości ani rekordów.';

  @override
  String get setTypeDropInfo => 'Zaraz po serii zmniejsz ciężar i kontynuuj bez odpoczynku.';

  @override
  String get setTypeFailureInfo =>
      'Ćwicz, aż nie dasz rady zrobić kolejnego czystego powtórzenia. Zapisz te, które faktycznie zrobiłeś.';

  @override
  String get setTypeRestPauseInfo =>
      'Odpocznij 10–20 sekund po serii, a potem wyciśnij jeszcze kilka powtórzeń.';

  @override
  String get planFormatNotes =>
      'Używaj nazw ćwiczeń dokładnie tak, jak na liście. \"sets\", \"reps\", \"weight\" (w podanej jednostce), \"rest\" w sekundach i \"days\" są opcjonalne. \"superset\": true łączy ćwiczenie z następnym. Dla kilku tygodni zgrupuj rutyny w \"weeks\", jak w drugim przykładzie.';

  @override
  String get planSets => 'Zaplanuj serie';

  @override
  String get planSetsHint =>
      'Wybierz typ, powtórzenia i ciężar każdej serii. Zostaw ciężar na Auto, by zacząć od ostatniego treningu.';

  @override
  String get planHintReps => 'Wybierz typ i powtórzenia każdej serii. Auto zaczyna od ostatniej sesji.';

  @override
  String get planHintTime => 'Wybierz typ i czas każdej serii. Auto zaczyna od ostatniej sesji.';

  @override
  String get planHintTimeWeight =>
      'Wybierz typ, czas i ciężar każdej serii. Auto zaczyna od ostatniej sesji.';

  @override
  String get planHintCardio => 'Wybierz dystans i czas każdej serii. Auto zaczyna od ostatniej sesji.';

  @override
  String get timeOnly => 'Tylko czas';

  @override
  String get autoValue => 'Auto';

  @override
  String get clearPlan => 'Wyczyść plan';

  @override
  String get shareRoutine => 'Udostępnij rutynę';

  @override
  String get shareWeek => 'Udostępnij mój tydzień';

  @override
  String get shareWeekHint => 'Wszystkie twoje rutyny i dzień każdej z nich.';

  @override
  String shareMessage(String name) {
    return '$name: otwórz plik w GymMane, aby go dodać.';
  }

  @override
  String get importRoutines => 'Importuj rutyny';

  @override
  String get importPasteHint => 'Wklej tu rutynę: udostępnioną z GymMane, odpowiedź AI, JSON lub CSV.';

  @override
  String get pasteAction => 'Wklej';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutyn',
      few: '$n rutyny',
      one: '1 rutyna',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Użyj też jej planu tygodnia';

  @override
  String get useTheirScheduleHint => 'Dni, które zawiera, zastąpią to, co masz zaplanowane na te dni.';

  @override
  String get addToMyRoutines => 'Dodaj do moich rutyn';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dodano $n rutyn',
      few: 'Dodano $n rutyny',
      one: 'Dodano 1 rutynę',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Nic tu nie da się zaimportować';

  @override
  String get aiStepCopy => 'Skopiuj prośbę. Zawiera listę twoich ćwiczeń i format, który czyta GymMane.';

  @override
  String get aiStepAsk =>
      'Wklej ją do dowolnej AI i powiedz, czego chcesz: dni w tygodniu, cel, ile tygodni.';

  @override
  String get aiStepPaste => 'Wklej odpowiedź poniżej i zaimportuj. Plik niepotrzebny.';

  @override
  String get copyForAi => 'Kopiuj dla AI';

  @override
  String get copiedDone => 'Skopiowano';

  @override
  String get aiPasteHint => 'Wklej tu odpowiedź AI';

  @override
  String get importAction => 'Importuj';

  @override
  String get showFormat => 'Zobacz format';

  @override
  String get shareAsFile => 'Udostępnij jako plik';

  @override
  String get recoveryTab => 'Regeneracja';

  @override
  String recoveryOverall(int pct) {
    return 'Ciało zregenerowane w $pct%';
  }

  @override
  String get recoveryAllFresh => 'Wszystko zregenerowane. Dobry dzień na każdy trening.';

  @override
  String recoveryStill(String muscles) {
    return 'Jeszcze się regeneruje: $muscles';
  }

  @override
  String get recoveryTired => 'Zmęczony';

  @override
  String get recoveryFresh => 'Wypoczęty';

  @override
  String get recoveryHint =>
      'Dotknij mięśnia, by zobaczyć, jak jest zregenerowany. Niedawne serie ważą więcej, a cięższe (wg RPE) jeszcze więcej.';

  @override
  String recoveryPct(int pct) {
    return 'Zregenerowany w $pct%';
  }

  @override
  String readyInHours(int h) {
    return 'gotowy za ~$h h';
  }

  @override
  String get tplAbcd => 'Cztery dni: klatka i triceps, plecy i biceps, nogi, barki i brzuch.';

  @override
  String get tplAbcde => 'Pięć dni, jedna partia dziennie: klatka, plecy, nogi, barki, ramiona.';

  @override
  String get elapsedCaps => 'UPŁYNĘŁO';

  @override
  String get tapToChange => 'Dotknij, by zmienić';

  @override
  String get swipeToSkipHint => 'Przesuń minutnik w bok, by pominąć przerwę.';

  @override
  String get screenLocked => 'Ekran zablokowany';

  @override
  String get lockedHint => 'Przytrzymaj odcisk palca u góry, aby odblokować';

  @override
  String get liveDoneSet => 'Seria zrobiona';

  @override
  String get liveSkipRest => 'Pomiń przerwę';

  @override
  String get livePause => 'Pauza';

  @override
  String get liveResume => 'Wznów';

  @override
  String get liveNext => 'Dalej';

  @override
  String liveUpNext(String name) {
    return 'Następne: $name';
  }

  @override
  String get stickerOpen => 'Udostępnij na zdjęciu';

  @override
  String get stickerNoPhoto => 'Bez zdjęcia';

  @override
  String get stickerWorkout => 'Trening';

  @override
  String get stickerStreak => 'Seria';

  @override
  String get stickerDate => 'Data';

  @override
  String get stickerHint => 'Przeciągnij, by przesunąć, uszczypnij, by zmienić rozmiar lub obrócić';

  @override
  String get stickerSaved => 'Zapisano w galerii';

  @override
  String get stickerAnimated => 'Animated';

  @override
  String get stickerMakingVideo => 'Making the video…';

  @override
  String get stickerVideoSaved => 'Video saved to your gallery';

  @override
  String get stickerMotionDraw => 'Trace';

  @override
  String get stickerMotionComet => 'Comet';

  @override
  String get stickerWeek => 'Ten tydzień';

  @override
  String get getReady => 'Przygotuj się';

  @override
  String sideOfTwo(String n) {
    return 'Strona $n z 2';
  }

  @override
  String get switchSides => 'Zmień stronę';

  @override
  String get stickerGallery => 'Galeria';

  @override
  String get stickerCamera => 'Aparat';

  @override
  String get shareIntroTitle => 'Udostępnij tę rutynę';

  @override
  String get shareIntroBody =>
      'Wyślij ją partnerowi, znajomemu lub rodzinie. Dostaną mały plik, który otwiera się w GymMane i dodaje rutynę jednym dotknięciem, z seriami i ciężarami.';

  @override
  String get removedFromRoutine => 'Usunięto z rutyny';

  @override
  String get radarTitle => 'Ostatnie 30 dni';

  @override
  String get radarHint => 'Zobacz, które partie potrzebują więcej pracy';

  @override
  String get radarEmpty => 'Potrenuj kilka dni, by zobaczyć swoją równowagę';

  @override
  String get radarBalanced => 'Na razie dobra równowaga';

  @override
  String radarFocus(String list) {
    return 'Potrzeba więcej: $list';
  }

  @override
  String get countdownReady => 'Przygotuj się';

  @override
  String get countdownSkip => 'Dotknij, aby zacząć od razu';

  @override
  String get countdownSetting => 'Odliczanie przed startem';

  @override
  String get effortSetting => 'Zapisuj wysiłek';

  @override
  String get effortHint =>
      'RPE: 10 to brak sił na kolejne powtórzenie, 8 to jeszcze dwa w zapasie. RIR liczy powtórzenia, które zostały. Jeśli seria go ma, szacowany 1RM korzysta z tabeli RPE.';

  @override
  String get rirHint => '0 to brak sił na kolejne powtórzenie, 2 to jeszcze dwa w zapasie.';

  @override
  String get addWeekWidget => 'Dodaj widżet tygodnia';

  @override
  String get gamificationSetting => 'Medale i poziomy';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n powt.', one: '$n powt.');
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Najlepsza seria';

  @override
  String get weekStartSetting => 'Tydzień zaczyna się w';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'Wstrzymaj i wyjdź';

  @override
  String get saveToRoutine => 'ZAPISZ ZMIANY W PLANIE';

  @override
  String get routineUpdated => 'Plan zaktualizowany';

  @override
  String saveChangesTitle(String name) {
    return 'Zapisać zmiany w $name?';
  }

  @override
  String get saveChangesBody => 'Gdy następnym razem go zaczniesz, plan będzie miał te zmiany.';

  @override
  String get routineOrderChanged => 'Nowa kolejność ćwiczeń';

  @override
  String get mineOnly => 'Utworzone przez ciebie';

  @override
  String createNamed(String name) {
    return 'Nie ma? Utwórz „$name”';
  }

  @override
  String get orStartWith => 'Albo zacznij od';

  @override
  String get warmupFocus => 'Rozgrzewka';

  @override
  String get warmupFocusHint => 'Mobilność i aktywacja, ze sprzętem lub bez';

  @override
  String get cardioFocus => 'Cardio';

  @override
  String get cardioFocusHint => 'Bieg, rower, wioślarz lub skakanka, na dystans i czas';

  @override
  String get homeRecommended => 'Polecane na ekranie głównym';

  @override
  String get homeRoutines => 'Rutyny na ekranie głównym';

  @override
  String get homeRoutinesHint => 'Ostatnio robione najpierw';

  @override
  String get homeWeekStats => 'Ten tydzień na ekranie głównym';

  @override
  String get homeWeekStatsHint => 'Objętość, serie i rekordy z tego tygodnia';

  @override
  String get stepsSetting => 'Kroki z Health Connect';

  @override
  String get stepsSettingHint => 'Dzisiejsze kroki na Start';

  @override
  String get stepsToday => 'Kroki dziś';

  @override
  String stepsOfGoal(String goal) {
    return 'z $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return 'Dziś kroków: $count';
  }

  @override
  String get stepsGoal => 'Dzienny cel kroków';

  @override
  String get stepsNoAccess => 'Brak dostępu do kroków';

  @override
  String get stepsGrant => 'Dotknij, aby zezwolić w Health Connect';

  @override
  String get stepsInfoRead =>
      'Odczytuje tylko liczbę kroków. Nie czyta nic innego i nigdy nie zapisuje w Health Connect.';

  @override
  String get stepsInfoLocal => 'Twoje kroki zostają w telefonie. GymMane nigdy nie łączy się z internetem.';

  @override
  String get stepsInfoOff => 'Możesz to wyłączyć w każdej chwili w Ustawieniach lub w Health Connect.';

  @override
  String get stepsManage => 'Zarządzaj uprawnieniem';

  @override
  String get routineDoneToday => 'Na dziś gotowe · dobra robota';

  @override
  String get trainAgain => 'Trenuj jeszcze raz';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dni temu',
      many: '$n dni temu',
      few: '$n dni temu',
      one: 'Zrobione wczoraj',
      zero: 'Zrobione dziś',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Zarchiwizowane';

  @override
  String get archiveExercise => 'Archiwizuj ćwiczenie';

  @override
  String get restoreExercise => 'Przywróć';

  @override
  String get archivedToast => 'Ćwiczenie zarchiwizowane';

  @override
  String get archivedToastHint => 'Znajdziesz je w Ćwiczenia › Zarchiwizowane';

  @override
  String get archivedBanner =>
      'Zarchiwizowane. Nie pojawia się na listach ani w propozycjach; historia zostaje.';

  @override
  String get videoMarksHint => 'Zatrzymaj na kroku i dotknij pinezki, aby następnym razem tam przeskoczyć.';

  @override
  String get videoMarkHere => 'Oznacz tu ten krok';

  @override
  String get sectionGeneral => 'Ogólne';

  @override
  String get sectionTraining => 'Trening';

  @override
  String get sectionAlerts => 'Przypomnienia i alarm';

  @override
  String get sectionHome => 'Ekran główny';

  @override
  String get sectionWidgets => 'Widżety';

  @override
  String get sectionData => 'Dane i kopia zapasowa';

  @override
  String get multiPlanSetting => 'Kilka planów dziennie';

  @override
  String get multiPlanHint => 'Dotknij każdego planu na ten dzień. Idą w kolejności dodania.';

  @override
  String routineOfDay(int n, int total) {
    return '$n z $total dziś';
  }

  @override
  String get nextToday => 'Następna dzisiaj';

  @override
  String get planAboutMe => 'O mnie:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age lat, $height wzrostu, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Chcę trenować $n dni w tygodniu.';
  }

  @override
  String get planNoHistory =>
      'Nie mam jeszcze zapisanych treningów: traktuj mnie jak początkującego i ostrożnie dobieraj objętość i ciężary.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów w ostatnich 30 dniach.',
      one: '1 trening w ostatnich 30 dniach.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Najlepsze ostatnie serie';

  @override
  String get planAskFirst =>
      'Jeśli nie znasz mojego celu (siła, mięśnie, redukcja lub ogólna forma) albo długości sesji, najpierw zapytaj mnie krótko. Potem odpowiedz wyłącznie w JSON.';

  @override
  String get backToTop => 'Na górę';

  @override
  String get deleteExerciseTitle => 'Usunąć to ćwiczenie?';

  @override
  String deleteExerciseBody(String name) {
    return '„$name” zniknie z biblioteki i planów. Wcześniejsze serie zostaną.';
  }

  @override
  String get exportForStravaHint =>
      'Prześlij w przeglądarce na strava.com/upload/select (aplikacja Strava nie importuje plików). Pojawi się jako trening siłowy z twoimi seriami.';

  @override
  String get manualStartTime => 'Godzina rozpoczęcia';

  @override
  String get manualDuration => 'Czas trwania';

  @override
  String get manualDurationUnset => 'Dodaj czas trwania';

  @override
  String get stravaRow => 'Eksport do Stravy';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Wybierz trening do Stravy. Dostaniesz plik .fit: prześlij go w przeglądarce na strava.com/upload/select, a pojawi się jako trening siłowy z seriami.';

  @override
  String get stravaEmpty => 'Brak treningów do eksportu.';

  @override
  String get tapToPause => 'Dotknij, aby wstrzymać';

  @override
  String get holdPausedHint => 'Wstrzymane · dotknij, aby wznowić';

  @override
  String get finishHoldNow => 'Zakończ serię teraz';

  @override
  String get barWeightExercise => 'Waga sztangi lub sanek';

  @override
  String get barWeightHint => 'Używana przez kalkulator talerzy';

  @override
  String get barWeightCustom => 'Własna · dotknij, aby przywrócić';

  @override
  String get groupRename => 'Zmień nazwę grupy';

  @override
  String get groupUngroup => 'Usuń grupę, zachowaj rutyny';

  @override
  String get groupDeleteAll => 'Usuń grupę i rutyny';

  @override
  String groupDeleteTitle(String name) {
    return 'Usunąć „$name”?';
  }

  @override
  String groupDeleteBody(String count) {
    return 'Zostaną usunięte: $count. Historia treningów zostaje.';
  }

  @override
  String get tplRr =>
      'Klasyk z r/bodyweightfitness: całe ciało trzy dni w tygodniu. Przejdź o krok wyżej, gdy zrobi się łatwo.';

  @override
  String get levelUpKicker => 'NASTĘPNY KROK';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps w $name dwa treningi z rzędu. Gotowy na następny krok?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Zamień w $routine';
  }

  @override
  String get levelUpSee => 'Zobacz, jak to zrobić';

  @override
  String get levelUpLater => 'Nie teraz';

  @override
  String get levelUpStay => 'Zostaję przy tym';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name jest teraz w $routine';
  }

  @override
  String get levelUpStayed => 'Koniec podpowiedzi o progresji dla tego ćwiczenia';

  @override
  String get levelHintsSetting => 'Podpowiadaj następny krok';

  @override
  String get heatmapLabelsSetting => 'Dni i miesiące na mapie aktywności';

  @override
  String get rmPercent => 'PROCENT';

  @override
  String rmAtPercent(String pct) {
    return '$pct twojego maksimum';
  }

  @override
  String get copyWorkout => 'Kopiuj jako tekst';

  @override
  String get goalSet => 'Ustaw cel';

  @override
  String get goalTargetReps => 'DOCELOWE POWTÓRZENIA';

  @override
  String goalToGo(String value) {
    return 'Brakuje $value';
  }

  @override
  String get goalReached => 'Cel osiągnięty';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zostało $n dni',
      few: 'Zostały $n dni',
      one: 'Został 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Termin minął';

  @override
  String get goalDeadline => 'TERMIN';

  @override
  String get goalNoDeadline => 'Bez terminu';

  @override
  String get goalRemove => 'Usuń cel';

  @override
  String get exerciseNameMissing => 'Nadaj nazwę';

  @override
  String get aliasesLabel => 'Inne nazwy (opcjonalnie)';

  @override
  String get aliasesHint => 'Inne nazwy, oddzielone przecinkami';

  @override
  String alsoCalled(String names) {
    return 'Też: $names';
  }

  @override
  String get addToRoutine => 'Dodaj do planu';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'W $n planach',
      one: 'W 1 planie',
      zero: 'Jeszcze w żadnym planie',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Już jest w planie';

  @override
  String get restInRoutine => 'Przerwa w tym planie';

  @override
  String get restInRoutineHint => 'Taka sama jak w ćwiczeniu';

  @override
  String get restInRoutineReset => 'Tylko tutaj · dotknij, by cofnąć';

  @override
  String get swapExercise => 'Zamień ćwiczenie';

  @override
  String get swapShort => 'Zamień';

  @override
  String swapHint(String name) {
    return 'Zamiast $name, tylko dziś. Na koniec możesz zostawić je w planie.';
  }

  @override
  String get swapKeepsDone => 'Zrobione serie zostają; nowe ćwiczenie dokończy resztę.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Ta sama partia · $muscle';
  }

  @override
  String get swapDoneBefore => 'Już robione';

  @override
  String get multiPlanSettingHint => 'Więcej niż jeden plan w tym samym dniu tygodnia';

  @override
  String get levelHintsHint => 'Proponuje trudniejszą wersję';

  @override
  String get focusCardHint => 'Dzisiejszy plan na górze ekranu głównego';

  @override
  String get gamificationHint => 'Medale, poziom i świętowanie';

  @override
  String get exerciseSettings => 'Ustawienia tego ćwiczenia';

  @override
  String get exerciseSettingsHint => 'Przerwa, progresja, rozgrzewka i więcej';

  @override
  String get appIcon => 'Ikona aplikacji';

  @override
  String get appIconHint => 'Jak GymMane wygląda na ekranie głównym';

  @override
  String get appIconColors => 'Kolory';

  @override
  String get appIconDesigns => 'Wzory';

  @override
  String get appIconNote => 'Ekran główny może potrzebować kilku sekund, by pokazać zmianę.';

  @override
  String get appIconDefault => 'Oryginalna';

  @override
  String get appIconLight => 'Jasna';

  @override
  String get appIconSand => 'Piasek';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconSage => 'Szałwia';

  @override
  String get appIconNight => 'Noc';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medal';

  @override
  String get appIconGlass => 'Szkło';

  @override
  String get appIconStopwatch => 'Stoper';

  @override
  String get appIconMarble => 'Marmur';

  @override
  String get nfcRow => 'Naklejka NFC';

  @override
  String get nfcRowHint => 'Przyłóż telefon i zobacz dzisiejszy trening';

  @override
  String get nfcTitle => 'Naklejka NFC';

  @override
  String get nfcSubtitle => 'Jedna naklejka na cały tydzień';

  @override
  String get nfcPoint1 => 'Dzisiejszy trening gotowy';

  @override
  String get nfcPoint1Body =>
      'Przyłóż telefon, a otworzy się dzisiejszy plan z ćwiczeniami. Zaczynasz, kiedy chcesz.';

  @override
  String get nfcPoint2 => 'W dni odpoczynku powie ci o tym';

  @override
  String get nfcPoint2Body => 'Jeśli dziś jest dzień odpoczynku, zobaczysz to i możesz trenować mimo to.';

  @override
  String get nfcPoint3 => 'Zapisujesz raz';

  @override
  String get nfcPoint3Body =>
      'Zmieniaj plan, kiedy chcesz: naklejka zawsze otwiera to, co jest zaplanowane na dany dzień.';

  @override
  String get nfcUse => 'Używaj naklejki';

  @override
  String get nfcUseHint => 'Gdy jest wyłączone, przyłożenie naklejki nic nie robi';

  @override
  String get nfcWrite => 'Zapisz naklejkę';

  @override
  String get nfcOn => 'Włączona';

  @override
  String get nfcOff => 'Wyłączona';

  @override
  String get todayRestBody => 'Odpoczynek to część planu. Mięśnie rosną, gdy się regenerujesz.';

  @override
  String get todayNotNow => 'Nie teraz';

  @override
  String get nfcWaitTitle => 'Przyłóż naklejkę do telefonu';

  @override
  String get nfcWaitBody => 'Przyłóż ją do tyłu telefonu, blisko aparatu, aż zawibruje.';

  @override
  String get nfcTip =>
      'Pasuje każda naklejka NTAG213, 215 lub 216. Są najpopularniejsze i kosztują bardzo mało.';

  @override
  String get nfcDoneTitle => 'Naklejka gotowa';

  @override
  String get nfcDoneBody => 'Przyklej ją tam, gdzie zobaczysz ją po przyjściu: torba, bidon albo szafka.';

  @override
  String get nfcOffTitle => 'NFC jest wyłączone';

  @override
  String get nfcOffBody => 'Włącz NFC w ustawieniach telefonu, aby zapisać naklejkę.';

  @override
  String get nfcOpenSettings => 'Otwórz ustawienia';

  @override
  String get nfcFailTitle => 'Nie udało się zapisać';

  @override
  String get nfcErrLocked => 'Ta naklejka jest zablokowana i nie da się jej zapisać.';

  @override
  String get nfcErrSmall => 'To się nie mieści na tej naklejce. Użyj NTAG213 lub większej.';

  @override
  String get nfcErrLost =>
      'Naklejka poruszyła się przed końcem. Przytrzymaj ją nieruchomo i spróbuj ponownie.';

  @override
  String get nfcErrUnsupported => 'Ta naklejka nie jest obsługiwana. Użyj NTAG213, 215 lub 216.';

  @override
  String get nfcRetry => 'Spróbuj ponownie';

  @override
  String get raceTitle => 'Na tle ostatniej sesji';

  @override
  String raceSince(String date) {
    return 'W porównaniu z $date';
  }

  @override
  String get raceAhead => 'Jesteś do przodu';

  @override
  String get raceBehind => 'Jeszcze gonisz';

  @override
  String get raceEven => 'Łeb w łeb';

  @override
  String get raceToday => 'Dziś';

  @override
  String get raceThen => 'Wtedy';

  @override
  String get raceHint =>
      'Porównywane są tylko te same serie: jeśli zrobiłeś 2, z twoimi pierwszymi 2 z tamtego dnia.';

  @override
  String get placeActiveNow => 'Jesteś tutaj';

  @override
  String get placeTapToUse => 'dotknij, by trenować tutaj';

  @override
  String get intervalDays => 'dni';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target dni';
  }

  @override
  String get toolNameRpe => 'Ciężar wg RPE';

  @override
  String get toolTitleRpe => 'Ciężar wg RPE';

  @override
  String get toolDescRpe => 'Jaki ciężar na wybrany wysiłek';

  @override
  String get toolNameDots => 'Poziom siły';

  @override
  String get toolTitleDots => 'Poziom siły (DOTS)';

  @override
  String get toolDescDots => 'Twoja siła względem masy ciała';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Na $reps powt. przy RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Seria, którą właśnie zrobiłeś';

  @override
  String get rpeGoal => 'Co chcesz zrobić';

  @override
  String rpeOneRmLine(String value) {
    return 'Szacowane 1RM: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 to brak siły na kolejne powtórzenie; 8 – zostały dwa.';

  @override
  String get dotsBestLifts => 'Twoje rekordy';

  @override
  String get dotsSquat => 'PRZYSIAD';

  @override
  String get dotsBench => 'WYCISKANIE NA ŁAWCE';

  @override
  String get dotsDeadlift => 'MARTWY CIĄG';

  @override
  String dotsTotalLine(String value) {
    return 'Suma: $value';
  }

  @override
  String get dotsExplain =>
      'Porównuje twoją siłę z każdym, niezależnie od wagi. Użyj najlepszego pojedynczego powtórzenia albo szacowanego 1RM.';

  @override
  String get dotsLevel0 => 'Początkujący';

  @override
  String get dotsLevel1 => 'Średnio zaawansowany';

  @override
  String get dotsLevel2 => 'Zaawansowany';

  @override
  String get dotsLevel3 => 'Bardzo zaawansowany';

  @override
  String get dotsLevel4 => 'Elita';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Punkty Wilksa';

  @override
  String get toolDescWilks => 'Klasyczna punktacja trójboju';

  @override
  String get wilksExplain =>
      'Klasyczny wzór trójboju siłowego. W 2020 zastąpił go DOTS, ale wiele zawodów i rankingów nadal go używa.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Wskaźnik beztłuszczowej masy ciała';

  @override
  String get toolDescFfmi => 'Ile mięśni na twój wzrost';

  @override
  String get ffmiBodyFat => 'TKANKA TŁUSZCZOWA';

  @override
  String ffmiLeanLine(String value) {
    return 'Beztłuszczowa masa ciała: $value';
  }

  @override
  String get ffmiExplain =>
      'Jak BMI, ale bez tłuszczu: liczy tylko beztłuszczową masę ciała. Skorygowany o wzrost, żeby uczciwie porównać wysokich i niskich.';

  @override
  String get ffmiLevel0 => 'Poniżej średniej';

  @override
  String get ffmiLevel1 => 'Średnio';

  @override
  String get ffmiLevel2 => 'Powyżej średniej';

  @override
  String get ffmiLevel3 => 'Doskonale';

  @override
  String get ffmiLevel4 => 'Wyjątkowo';

  @override
  String get rpeEffortLabel => 'Wysiłek (RPE)';

  @override
  String get restRowHint => 'Między seriami, chyba że ćwiczenie ma własną';

  @override
  String get effortRowHint => 'Zapisuj RPE lub RIR przy każdej serii';

  @override
  String get countdownHint => '3, 2, 1 przed pierwszą serią';

  @override
  String get keepScreenOnHint => 'Ekran nie gaśnie podczas treningu';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'Rysunek ćwiczenia podczas treningu';

  @override
  String get demoLoopRowHint => 'Czy animacja się powtarza, czy zatrzymuje';

  @override
  String get trainReminderRowHint => 'Przypomnienie w dni treningowe';

  @override
  String get alarmSoundRowHint => 'Co gra po końcu przerwy';

  @override
  String get alarmStyleRowHint => 'Czy dzwoni w trybie cichym';

  @override
  String get recommendedRowHint => 'Ćwiczenia proponowane na ekranie głównym';

  @override
  String get weightStepSetting => 'Krok ciężaru';

  @override
  String get weightStepHint => 'Ile dodają przyciski − i +';

  @override
  String get prBestWorkout => 'Najlepszy trening';

  @override
  String get mergeExercise => 'Scal';

  @override
  String mergeExerciseInto(String name) {
    return 'Scal $name z…';
  }

  @override
  String get mergeExerciseTitle => 'Scalić ćwiczenia?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Cała historia „$from” przejdzie do „$to”. „$from” zostaje w twojej bibliotece. Tego nie można cofnąć.';
  }

  @override
  String get mergedToast => 'Historia scalona';

  @override
  String get nutrition => 'Odżywianie';

  @override
  String get nutritionHomeEmpty => 'Woda, białko i kalorie';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g białka';
  }

  @override
  String get nutritionToday => 'Dziś';

  @override
  String get nutritionYesterday => 'Wczoraj';

  @override
  String get nutritionGoals => 'Cele dnia';

  @override
  String get kcalLabel => 'KALORIE';

  @override
  String get kcalOver => 'ponad';

  @override
  String get waterLabel => 'WODA';

  @override
  String get waterDone => 'Cel osiągnięty';

  @override
  String get waterCustom => 'Inna ilość';

  @override
  String get glassSize => 'Wielkość szklanki';

  @override
  String get supplementsLabel => 'SUPLEMENTY';

  @override
  String get supplementsEmpty => 'Dotknij, aby dodać, albo + dla własnego.';

  @override
  String get addSupplement => 'Nowy suplement';

  @override
  String get supplementNameHint => 'Kreatyna, witamina D…';

  @override
  String removeSupplementTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get removeSupplementBody => 'Dni, w które go odhaczyłeś, znikną razem z nim.';

  @override
  String get suppCreatine => 'Kreatyna';

  @override
  String get suppVitaminD => 'Witamina D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => 'Magnez';

  @override
  String get suppMultivitamin => 'Multiwitamina';

  @override
  String get suppCaffeine => 'Kofeina';

  @override
  String get myFoods => 'Moje produkty';

  @override
  String get newFood => 'Nowy produkt';

  @override
  String get editFood => 'Edytuj produkt';

  @override
  String get foodNameHint => 'Odżywka białkowa, płatki owsiane, chleb…';

  @override
  String get servingLabel => 'PORCJA';

  @override
  String get servingHint => '1 miarka · 30 g';

  @override
  String get perServing => 'NA PORCJĘ';

  @override
  String get servingsLabel => 'Porcje';

  @override
  String get foodPhotoHint => 'Na jednolitym tle zamienia się w naklejkę.';

  @override
  String get cutoutWorking => 'Wycinanie…';

  @override
  String get cutoutTry => 'Wytnij';

  @override
  String get cutoutKeep => 'Całe zdjęcie';

  @override
  String deleteFoodTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get deleteFoodBody => 'Zniknie z twoich produktów. To, co już zapisałeś, zostaje.';

  @override
  String get mealBreakfast => 'Śniadanie';

  @override
  String get mealLunch => 'Obiad';

  @override
  String get mealDinner => 'Kolacja';

  @override
  String get mealSnacks => 'Przekąski';

  @override
  String get nothingLogged => 'Jeszcze nic nie zapisano.';

  @override
  String addToMeal(String meal) {
    return 'Dodaj: $meal';
  }

  @override
  String get quickAdd => 'Szybkie dodanie';

  @override
  String get quickAddHint => 'Same liczby, bez zapisywania produktu.';

  @override
  String get quickAddName => 'Co to było? (opcjonalnie)';

  @override
  String get logFood => 'Dodaj';

  @override
  String loggedToast(String meal) {
    return 'Dodano: $meal';
  }

  @override
  String get entryRemoved => 'Usunięto';

  @override
  String get goalsFromProfile => 'Oblicz z mojego profilu';

  @override
  String get goalsFromProfileHint => 'Kalorie z twojego profilu, 1,8 g białka i 35 ml wody na kg masy ciała.';

  @override
  String get kcalEaten => 'Zjedzone';

  @override
  String get kcalRemaining => 'Zostało';

  @override
  String waterTapHint(String amount) {
    return 'Dotknij szklanki: + $amount';
  }

  @override
  String get shakeEmpty => 'Dotknij, aby wybrać swój shake';

  @override
  String shakeTapHint(String name) {
    return 'Dotknij: + $name';
  }

  @override
  String get shakePick => 'Twój shake';

  @override
  String get shakePickHint => 'Dotknij szklanki i zapisze się za jednym razem.';

  @override
  String get proteinLetter => 'B';

  @override
  String get carbsLetter => 'W';

  @override
  String get fatLetter => 'T';

  @override
  String get addBurnedLabel => 'Dodaj spalone kalorie';

  @override
  String get addBurnedHint => 'Spalone kalorie liczone są z czasu treningu i masy ciała.';

  @override
  String get amountLabel => 'Ilość';

  @override
  String amountIn(String unit) {
    return 'Ilość ($unit)';
  }

  @override
  String get bodyweightLabel => 'Waga';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skopiowano $count produktów',
      few: 'Skopiowano $count produkty',
      one: 'Skopiowano 1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'To, co już zapisałeś, zostaje bez zmian.';

  @override
  String get fiberLabel => 'Błonnik';

  @override
  String get sugarLabel => 'Cukier';

  @override
  String get sodiumLabel => 'Sód';

  @override
  String get foodDatabase => 'Baza produktów';

  @override
  String get kcalBurned => 'Spalone';

  @override
  String get mealOptions => 'Opcje posiłku';

  @override
  String get moreNutrients => 'Błonnik, cukier i sód';

  @override
  String ofGoal(int goal, String unit) {
    return 'z $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'na 100 $unit';
  }

  @override
  String get perServingShort => 'na porcję';

  @override
  String get foodCategory => 'KATEGORIA';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sztuk',
      few: '$count sztuki',
      one: '1 sztuka',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plastrów',
      few: '$count plastry',
      one: '1 plaster',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miarek',
      few: '$count miarki',
      one: '1 miarka',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count łyżek',
      few: '$count łyżki',
      one: '1 łyżka',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count łyżeczek',
      few: '$count łyżeczki',
      one: '1 łyżeczka',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kubków',
      few: '$count kubki',
      one: '1 kubek',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szklanek',
      few: '$count szklanki',
      one: '1 szklanka',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Ostatnie';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produktów',
      few: '$count produkty',
      one: '1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Zmień nazwę';

  @override
  String get repeatFrom => 'Powtórz z';

  @override
  String get repeatNone => 'W inne dni nic jeszcze nie zapisano w tym posiłku.';

  @override
  String get restDayGoals => 'Inne cele w dni odpoczynku';

  @override
  String get trainingDays => 'Dni treningowe';

  @override
  String get restDays => 'Dni odpoczynku';

  @override
  String get trainingDay => 'Dzień treningowy';

  @override
  String get saveAsMeal => 'Zapisz jako posiłek';

  @override
  String get savedMealNameHint => 'np. Zwykłe śniadanie';

  @override
  String get savedMealToast => 'Posiłek zapisany';

  @override
  String get savedMeals => 'Zapisane posiłki';

  @override
  String get searchFoodsHint => 'Szukaj produktów';

  @override
  String get searchFoodsEmpty => 'Szukaj wśród ponad 500 produktów ze zdjęciem albo dodaj własne.';

  @override
  String searchFoodsNone(String query) {
    return 'Nic dla „$query”. Dodaj to jako własny produkt.';
  }

  @override
  String get servingWeight => 'GRAMY';

  @override
  String get weekAverage => 'Ten tydzień';

  @override
  String get weekAvgEnergy => 'Średnio dziennie';

  @override
  String get weekAvgProtein => 'Białko dziennie';

  @override
  String get weekEnergyOnTarget => 'Kalorie w celu';

  @override
  String get weekProteinOnTarget => 'Białko w celu';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g białka dziennie';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met z $days dni w celu';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni zapisanych',
      few: '$count dni zapisane',
      one: '1 dzień zapisany',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Jeszcze nic nie zapisano';

  @override
  String get weekOnTargetHint => 'W celu: kalorie w granicach 10 % celu i co najmniej 90 % białka.';

  @override
  String get weightGoalLabel => 'Waga docelowa';

  @override
  String weightGoalTitle(String unit) {
    return 'Waga docelowa ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Cel $weight';
  }

  @override
  String get weightGoalNone => 'Przytrzymaj, aby ustawić cel';

  @override
  String get weightGoalReached => 'Cel osiągnięty';

  @override
  String weightToLose(String weight) {
    return '$weight do zrzucenia';
  }

  @override
  String weightToGain(String weight) {
    return '$weight do przybrania';
  }

  @override
  String get aminoHis => 'histydyna';

  @override
  String get aminoIle => 'izoleucyna';

  @override
  String get aminoLeu => 'leucyna';

  @override
  String get aminoLys => 'lizyna';

  @override
  String get aminoSaa => 'metionina';

  @override
  String get aminoAaa => 'fenyloalanina';

  @override
  String get aminoThr => 'treonina';

  @override
  String get aminoTrp => 'tryptofan';

  @override
  String get aminoVal => 'walina';

  @override
  String get animalProtein => 'Białko zwierzęce';

  @override
  String get proteinQuality => 'Jakość białka';

  @override
  String get qualityComplete => 'Pełne';

  @override
  String get qualityAlmost => 'Prawie pełne';

  @override
  String get qualityIncomplete => 'Niepełne';

  @override
  String get qualityNoData => 'Brak danych';

  @override
  String get qualityNoDataHint => 'Zapisuj produkty z bazy, aby zobaczyć swoje aminokwasy.';

  @override
  String get qualityAllCovered => 'Pokrywasz wszystkie dziewięć aminokwasów egzogennych.';

  @override
  String qualityLimiting(String amino) {
    return 'Brakuje ci: $amino. Połącz z produktami, które jej dużo mają.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Liczone na $pct % twojego białka: własne produkty nie mają danych o aminokwasach.';
  }

  @override
  String get fatTypes => 'Rodzaje tłuszczów';

  @override
  String get fatSaturated => 'Nasycone';

  @override
  String get fatMono => 'Jednonienas.';

  @override
  String get fatPoly => 'Wielonienas.';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Nasycone $grams g z maks. $limit g (10 % kalorii)';
  }

  @override
  String get sugarSodium => 'Cukier i sód';

  @override
  String get shakeCard => 'Shake białkowy';

  @override
  String get mealOther => 'Posiłek';

  @override
  String get mealAdd => 'Dodaj posiłek';

  @override
  String get mealAddHint => 'np. Przed treningiem';

  @override
  String get mealsOfDay => 'Posiłki dnia';

  @override
  String get mealsHint => 'Twórz ile chcesz. Usunięcie posiłku przenosi jego zawartość do tego wyżej.';

  @override
  String get trackersTitle => 'Dostosuj';

  @override
  String get trackersHint => 'Zostaw tylko to, co chcesz śledzić.';

  @override
  String get trackersDaily => 'Podsumowanie dnia';

  @override
  String get trackersDetail => 'Szczegóły';

  @override
  String get trackersCards => 'Karty';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Nowa partia';

  @override
  String get prepNew => 'Nowa partia';

  @override
  String get prepEdit => 'Edytuj partię';

  @override
  String get prepHint => 'Zapisz cały garnek raz i jedz go po kawałku.';

  @override
  String get prepEmpty =>
      'Gotowałeś na kilka dni? Zapisz raz, a potem podawaj tylko, ile zjadłeś z tego, co zostało.';

  @override
  String get prepNameHint => 'np. Kurczak z ryżem';

  @override
  String get prepDefaultName => 'Partia';

  @override
  String get prepIngredients => 'Składniki';

  @override
  String get prepAddIngredient => 'Dodaj składnik';

  @override
  String get prepCookedWeight => 'WAGA PO UGOTOWANIU';

  @override
  String prepCookedHint(String grams) {
    return 'Zważ garnek po ugotowaniu, żeby liczby były dokładne. Puste = łączna waga surowa ($grams g).';
  }

  @override
  String get prepNeedWeight => 'Podaj wagę po ugotowaniu: niektóre składniki nie mają gramów.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Zostało $left z $total';
  }

  @override
  String get prepOfWhatsLeft => '% tego, co zostało';

  @override
  String get prepAll => 'Wszystko';

  @override
  String prepLogAmount(String grams) {
    return 'Zapisz $grams';
  }

  @override
  String get prepWeighLeft => 'Zważ resztę';

  @override
  String get prepFinished => 'Ta partia się skończyła.';

  @override
  String get approxValues => 'Przybliżone';

  @override
  String get editValues => 'Edytuj wartości';

  @override
  String get editValuesHint =>
      'Zmienia tylko ten wpis. Aby poprawić produkt na przyszłość, edytuj go w Moich produktach.';

  @override
  String get editLibraryHint => 'Zapisze się jako twój produkt, z tym samym zdjęciem';

  @override
  String per100Line(String energy, String unit) {
    return '$energy na 100 $unit';
  }

  @override
  String get rawLabel => 'Surowe';

  @override
  String get cookedLabel => 'Ugotowane';

  @override
  String get rawHint => 'Waga przed gotowaniem';

  @override
  String cookedHint(String factor) {
    return 'Waga po ugotowaniu (×$factor wagi surowej)';
  }

  @override
  String get servingsUnit => 'porcje';

  @override
  String logAmount(String energy) {
    return 'Zapisz · $energy';
  }

  @override
  String get catFruit => 'Owoce';

  @override
  String get catVeg => 'Warzywa';

  @override
  String get catMeat => 'Mięso';

  @override
  String get catFish => 'Ryby';

  @override
  String get catEgg => 'Jajka';

  @override
  String get catDairy => 'Nabiał';

  @override
  String get catGrain => 'Zboża';

  @override
  String get catBakery => 'Pieczywo';

  @override
  String get catLegume => 'Strączki';

  @override
  String get catNut => 'Orzechy';

  @override
  String get catOil => 'Oleje';

  @override
  String get catPantry => 'Spiżarnia';

  @override
  String get catDrink => 'Napoje';

  @override
  String get catSauce => 'Sosy';

  @override
  String get catSpice => 'Przyprawy';

  @override
  String get searchFoodsPrompt => 'Co zjadłeś?';

  @override
  String get shelfEmpty =>
      'Wyszukaj produkt albo zrób zdjęcie swojego: tu pojawią się te, które zapisujesz najczęściej.';

  @override
  String get repeatEntry => 'Powtórz';

  @override
  String get notifSuppChannel => 'Suplementy';

  @override
  String get notifSuppChannelWhy => 'Codzienne przypomnienie o suplementach';

  @override
  String get energySplit => 'Skąd pochodzą kalorie';

  @override
  String get typicalServing => 'Typowa porcja';

  @override
  String cookedYieldLine(String factor) {
    return 'Waży $factor× tyle co na surowo';
  }

  @override
  String get readyDishes => 'Dania';

  @override
  String weightLastLine(String weight) {
    return 'Ostatnie ważenie $weight';
  }

  @override
  String get proteinAnimalShort => 'Zwierzęce';

  @override
  String get proteinPlantShort => 'Roślinne';

  @override
  String kcalFromMacros(String value) {
    return 'Te makra dają około $value';
  }

  @override
  String get useValue => 'Użyj';

  @override
  String get suppRowHint => 'Dotknij, by odhaczyć · przytrzymaj, by zobaczyć szczegóły';

  @override
  String get suppPhoto => 'Zdjęcie';

  @override
  String get suppDose => 'Dawka';

  @override
  String get suppDoseHint => '5 g, 2 kapsułki…';

  @override
  String get suppRemind => 'Przypomnij mi';

  @override
  String mealPlanDefault(int n) {
    return 'Plan $n';
  }

  @override
  String get mealPlansTitle => 'Plany posiłków';

  @override
  String get mealPlanNew => 'Nowy plan';

  @override
  String fromPlan(String name) {
    return 'Z $name';
  }

  @override
  String get logPlan => 'Zapisz';

  @override
  String get planFromDay => 'Kopiuj ten dzień';

  @override
  String get planNewHint =>
      'Planuj dni jak swoje plany treningowe, a potem zapisz cały posiłek jednym dotknięciem.';

  @override
  String get planLogDay => 'Zapisz puste posiłki';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zapisano $n produktu',
      many: 'Zapisano $n produktów',
      few: 'Zapisano $n produkty',
      one: 'Zapisano 1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Brak planu';

  @override
  String get planWeekHint => 'Dotknij dnia, aby przypisać mu plan.';

  @override
  String get planDuplicate => 'Duplikuj';

  @override
  String planDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get planDeleteBody => 'Twoje rutyny zostają. Usuwany jest tylko ten zapisany tydzień.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Odżywianie';

  @override
  String get nutritionBetaHint => 'Posiłki, woda i suplementy';

  @override
  String get nutritionAboutTitle => 'O odżywianiu';

  @override
  String get nutritionAboutSub => 'Czym jest i czym nigdy nie będzie.';

  @override
  String get nutritionAboutWhatTitle => 'Część twojego treningu';

  @override
  String get nutritionAboutWhat =>
      'Prosty sposób na zapisywanie posiłków, wody, białka i suplementów tuż obok treningów. GymMane to przede wszystkim aplikacja na siłownię: odżywianie jest po to, żebyś miał wszystko w jednym miejscu, a nie żeby zastąpić aplikację dietetyczną.';

  @override
  String get nutritionAboutScanTitle => 'Bez skanera, nigdy';

  @override
  String get nutritionAboutScan =>
      'Zeskanowanie kodu kreskowego i automatyczne uzupełnienie wszystkiego byłoby wygodne. Ale wymaga to internetu i ogromnej internetowej bazy produktów, a to, co jesz, trafia na cudze serwery. Te dane pokazują, kiedy jesz, co jesz i jak dbasz o swoje ciało, i mogą zostać użyte do reklam albo trafić do dużych firm. Dlatego nie ma skanera i nie będzie.';

  @override
  String get nutritionAboutLocalTitle => 'Wszystko w twoim telefonie';

  @override
  String get nutritionAboutLocal =>
      'Aplikacja zawiera ponad 500 produktów ze zdjęciami. Możesz dodawać własne, zmieniać ich zdjęcia i edytować wartości. Wszystko zostaje w twoim telefonie, jak cała reszta GymMane.';

  @override
  String get nutritionAboutBetaTitle => 'Wciąż w becie';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Jeśli czegoś ci brakuje, zaproponuj to na GitHubie. Tylko nie skaner ani większa baza produktów: poza twoją prywatnością aplikacja byłaby dużo cięższa. Nie potrzebujesz odżywiania? Wyłącz je w Ustawieniach, a twoje dane zostaną.';

  @override
  String get nutritionAboutSuggest => 'Zaproponuj pomysł';

  @override
  String get betaAboutTitle => 'About the beta';

  @override
  String get betaAboutWhyTitle => 'Why they are in beta';

  @override
  String get betaAboutWhy =>
      'Routes and Recovery already work, but they are young. Some screens and details may still change while they get polished.';

  @override
  String get betaAboutDataTitle => 'Your data is safe';

  @override
  String get betaAboutData =>
      'What you log here is saved like the rest and goes into your backup. Turning a beta off only hides it: your data stays.';

  @override
  String get betaAboutNextTitle => 'What comes next';

  @override
  String get betaAboutNext =>
      'They get better with each version, partly thanks to what you tell me. When they feel finished they leave beta, just like Nutrition did.';

  @override
  String get betaAboutIdeas =>
      'Found something odd or miss a feature? Tell me on GitHub and it goes on the list.';

  @override
  String get nutritionAboutOk => 'Rozumiem';

  @override
  String get planShare => 'Udostępnij';

  @override
  String get planImport => 'Importuj plan';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zaimportowano $n planu',
      many: 'Zaimportowano $n planów',
      few: 'Zaimportowano $n plany',
      one: 'Zaimportowano 1 plan',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Ten plik nie zawiera planów posiłków.';

  @override
  String get planMoveUp => 'Przesuń w górę';

  @override
  String get planMoveDown => 'Przesuń w dół';

  @override
  String get cutoutEdit => 'Popraw wycięcie';

  @override
  String get cutoutEditHint =>
      'Przeciągnij, aby wymazać lub przywrócić. Dotknij obszaru, aby usunąć go lub przywrócić w całości. Rozsuń palce, aby powiększyć.';

  @override
  String get cutoutErase => 'Wymaż';

  @override
  String get cutoutRestore => 'Przywróć';

  @override
  String get cutoutReset => 'Wróć do automatycznego';

  @override
  String get cutoutByHand => 'Wytnij ręcznie';

  @override
  String notifSuppTitleFor(String names) {
    return 'Pora przyjąć: $names';
  }

  @override
  String get notifSuppTap => 'Odhacz to w GymMane, gdy już przyjmiesz.';

  @override
  String get suppNoneToday => 'Dziś nic do przyjęcia.';

  @override
  String get suppOtherDays => 'Inne dni';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Co $n dnia',
      many: 'Co $n dni',
      few: 'Co $n dni',
      one: 'Codziennie',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Codziennie';

  @override
  String suppFromDate(String date) {
    return 'od $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'do $date';
  }

  @override
  String get suppSomeDays => 'Wybrane dni';

  @override
  String get suppEveryShort => 'Co X dni';

  @override
  String get suppWhen => 'Kiedy';

  @override
  String get suppEveryLead => 'Co';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'dnia',
      many: 'dni',
      few: 'dni',
      one: 'dzień',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Początek';

  @override
  String get suppEnds => 'Koniec';

  @override
  String get suppTomorrow => 'Jutro';

  @override
  String get suppPickDate => 'Wybierz datę';

  @override
  String get suppNever => 'Nigdy';

  @override
  String get suppOneWeek => 'Za 1 tydzień';

  @override
  String get suppOneMonth => 'Za 1 miesiąc';

  @override
  String get planPickHint => 'Wybierz plan na ten dzień albo utwórz nowy.';

  @override
  String planSetForDay(String day) {
    return 'Plan ustawiony na $day';
  }

  @override
  String get planSaved => 'Plan zapisany';

  @override
  String get planDiscardTitle => 'Odrzucić zmiany?';

  @override
  String get planDiscardBody => 'To, co zmieniłeś, nie zostanie zapisane.';

  @override
  String get planDiscard => 'Odrzuć';

  @override
  String get planEdit => 'Edytuj plan';

  @override
  String get planNameHint => 'Lato, podróż…';

  @override
  String get planDaysQuestion => 'W które dni?';

  @override
  String get planDaysHint => 'W te dni pojawia się w Odżywianiu, więc zapiszesz go jednym dotknięciem.';

  @override
  String get planDaysNone => 'Wybierz co najmniej jeden dzień, inaczej nigdzie się nie pojawi.';

  @override
  String get planNothingToLog => 'Te posiłki są już zapisane';

  @override
  String get planSave => 'Zapisz plan';

  @override
  String get planToday => 'Plan na dziś';

  @override
  String get planLogRest => 'Zapisz resztę';

  @override
  String get dishNew => 'Utwórz moje danie';

  @override
  String get dishNewHint => 'Wybierz składniki i ilości, zapisz je i dodawaj jednym dotknięciem.';

  @override
  String get dishEdit => 'Edytuj danie';

  @override
  String get dishNameHint => 'Np. Soczewica mamy';

  @override
  String get dishIngredients => 'Składniki';

  @override
  String get dishEmptyHint => 'Dodaj, co w nim jest, w ilości, jaką zwykle jesz.';

  @override
  String get dishSave => 'Zapisz danie';

  @override
  String get dishNeedsName => 'Nadaj mu nazwę';

  @override
  String get dishNeedsItems => 'Dodaj co najmniej jeden składnik';

  @override
  String get suppHistory => 'Ostatnie 14 dni';

  @override
  String suppTakenOf(int n, int total) {
    return 'Przyjęto $n z $total';
  }

  @override
  String get suppNoReminder => 'Bez przypomnienia';

  @override
  String get suppMarkTaken => 'Oznacz jako przyjęte';

  @override
  String get suppUnmark => 'Odznacz';

  @override
  String get suppEdit => 'Edytuj';

  @override
  String get mealMoveTo => 'Przenieś do';

  @override
  String get mealClear => 'Wyczyść posiłek';

  @override
  String get mealCleared => 'Posiłek wyczyszczony';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeniesiono $count produktu',
      many: 'Przeniesiono $count produktów',
      few: 'Przeniesiono $count produkty',
      one: 'Przeniesiono 1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Powtórz cały dzień';

  @override
  String createFoodNamed(String name) {
    return 'Utwórz „$name”';
  }

  @override
  String get entryDay => 'Dzień';

  @override
  String get movedToDay => 'Przeniesiono';

  @override
  String get favFoodsHint => 'Dotknij ☆ przy produkcie';

  @override
  String get favFoodsEmpty => 'Dotknij gwiazdki przy produkcie, by mieć go tutaj pod ręką.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posiłku',
      many: '$count posiłków',
      few: '$count posiłki',
      one: '1 posiłek',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'Zapisz posiłek z jego menu ••• albo złóż własne danie.';

  @override
  String get sugarLimitLabel => 'Limit cukru';

  @override
  String get sodiumLimitLabel => 'Limit sodu';

  @override
  String get waterOptions => 'Opcje wody';

  @override
  String get waterNone => 'Nie zapisano jeszcze wody.';

  @override
  String get waterDailyGoal => 'Woda dziennie';

  @override
  String get trackersScreen => 'Ekran';

  @override
  String get vesselMotion => 'Ruchoma woda i shaker';

  @override
  String get vesselMotionHint =>
      'Wyłącz, jeśli ekran działa wolno: szklanki dalej się napełniają, tylko przestają się ruszać.';

  @override
  String get planFixedWeek => 'Stały tydzień';

  @override
  String get planRotation => 'Rotacja';

  @override
  String get rotationTitle => 'ROTACJA';

  @override
  String get rotationHint => 'Następny jest ten po ostatnim treningu, bez względu na dzień.';

  @override
  String get rotationEmpty => 'Dodaj rutyny w kolejności, w jakiej je zrobisz: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done z $total zrobione w tej rundzie';
  }

  @override
  String get rotationNext => 'Następny';

  @override
  String get rotationAdd => 'Dodaj rutyny';

  @override
  String get rotationPickHint => 'Trafiają w kolejności, w jakiej je dotkniesz.';

  @override
  String get rotationSkip => 'Przejdź do następnej';

  @override
  String get rotationRestart => 'Nowa runda';

  @override
  String get rotationMakeNext => 'Ustaw jako następną';

  @override
  String get rotationRemove => 'Usuń z rotacji';

  @override
  String rotationPlace(int n, int total) {
    return '$n z $total w rotacji';
  }

  @override
  String get moveToDay => 'Przenieś na inny dzień';

  @override
  String get moveToDayHint => 'Tylko tym razem; plan tygodniowy się nie zmienia.';

  @override
  String get movedToast => 'Trening przeniesiony';

  @override
  String get backToPlan => 'Wróć do planu tygodnia';

  @override
  String get tomorrow => 'Jutro';

  @override
  String get untrainedTab => 'Pominięte';

  @override
  String get untrainedRecent => 'Niedawno';

  @override
  String get untrainedLong => 'Dawno';

  @override
  String untrainedWaiting(String list) {
    return 'Najdłużej czekają: $list';
  }

  @override
  String get untrainedAllRecent => 'Każdy mięsień pracował w tym tygodniu. Super.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia temu',
      many: '$n dni temu',
      few: '$n dni temu',
      one: 'Trenowany wczoraj',
      zero: 'Trenowany dziś',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Jeszcze nietrenowany';

  @override
  String get layoutSetting => 'Widok treningu';

  @override
  String get layoutCards => 'Karty';

  @override
  String get layoutList => 'Lista';

  @override
  String get layoutHint =>
      'Karty pokazują jedno ćwiczenie naraz. Lista pokazuje cały trening na jednym ekranie, seria po serii.';

  @override
  String get layoutRowHint => 'Jedno ćwiczenie naraz lub wszystko jako lista';

  @override
  String get previousCol => 'POPRZ.';

  @override
  String get usePrevious => 'Użyj wartości z ostatniego razu';

  @override
  String get skipShort => 'Pomiń';

  @override
  String get moveUp => 'Przesuń w górę';

  @override
  String get moveDown => 'Przesuń w dół';

  @override
  String get widgetNutritionOff => 'Włącz Odżywianie w Ustawienia › Beta, aby używać tego widżetu.';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Wybierz swój shake';

  @override
  String get heatRangeSetting => 'Kalendarz aktywności';

  @override
  String get heatRangeWeeks => '12 tygodni';

  @override
  String get heatRangeYear => '12 miesięcy';

  @override
  String get heatRangeHint =>
      '12 miesięcy pokazuje cały rok. Przesuń w bok, aby cofnąć się aż do pierwszego treningu.';

  @override
  String get pdfPlan => 'Plan jako PDF';

  @override
  String get pdfPlanHint => 'Przejrzysty arkusz z tygodniem i każdą rutyną, gotowy do druku lub wysłania.';

  @override
  String get pdfExport => 'Eksportuj do PDF';

  @override
  String get pdfFooter => 'Darmowa, open source i offline';

  @override
  String get shakeTag => 'To shake';

  @override
  String get shakeTagHint => 'Pojawia się w Twój shake';

  @override
  String get shakeNone => 'Oznacz swoje shake\'i, a tylko one pojawią się tutaj.';

  @override
  String get shakeMarkLabel => 'OZNACZ JAKO SHAKE';

  @override
  String get shakeNew => 'Nowy shake';

  @override
  String get shakeUntag => 'To nie shake';

  @override
  String get pdfKicker => 'PLAN TRENINGOWY';

  @override
  String get pdfStatDays => 'DNI / TYDZ.';

  @override
  String get pdfStatMinutes => 'MIN / TRENING';

  @override
  String pdfMinutes(int n) {
    return '≈ $n min';
  }

  @override
  String get workoutNotesTitle => 'Notatki do ćwiczenia';

  @override
  String get workoutNoteEvery => 'Za każdym razem';

  @override
  String get workoutNoteNext => 'Następnym razem';

  @override
  String get workoutNoteEveryHint =>
      'Widać ją przy każdym podejściu do ćwiczenia. Dobra na ustawienia siedziska lub wyciągu.';

  @override
  String get workoutNoteNextHint => 'Pojawi się tylko następnym razem, potem zniknie.';

  @override
  String workoutNoteFromLast(String date) {
    return 'Z ostatniego razu · $date';
  }

  @override
  String get workoutNoteHint => 'Siedzisko na otworze 2, wyciąg na 19…';

  @override
  String get notePinWorkout => 'Pokazuj podczas treningu';

  @override
  String get assistedSetting => 'Maszyna z asystą';

  @override
  String get assistedSettingHint =>
      'Ciężar ci pomaga, więc mniej znaczy lepiej: rekordy i sugestie idą w dół.';

  @override
  String get assistedRecordHint => 'Najmniej pomocy';

  @override
  String get trainAgainLabel => 'Jeszcze bez treningu? Przypomnij ponownie';

  @override
  String get trainAgainOff => 'Nie';

  @override
  String trainAgainAfter(int n) {
    return '+$n godz.';
  }

  @override
  String get trainAgainHint => 'Tylko raz i tylko wtedy, gdy tego dnia nie zapisałeś treningu.';

  @override
  String get notifTrainAgainBody => 'Wciąż zdążysz dziś potrenować.';

  @override
  String nextDeload(int n) {
    return 'lżej: $n treningi z rzędu bez wszystkich powtórzeń';
  }

  @override
  String get historyTitle => 'Historia';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n TRENINGU',
      many: '$n TRENINGÓW',
      few: '$n TRENINGI',
      one: '1 TRENING',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Brak treningów w tym miesiącu';

  @override
  String get historyEmptyHint => 'Przesuń w bok lub użyj strzałek, aby zobaczyć inne miesiące.';

  @override
  String historyMore(int n) {
    return '+$n więcej';
  }

  @override
  String get stopwatch => 'Stoper';

  @override
  String get proteinSource => 'Źródło białka';

  @override
  String get proteinMixedShort => 'Mieszane';

  @override
  String get kcalActive => 'aktywne';

  @override
  String get kcalEstimated => 'szacunkowo';

  @override
  String get kcalYours => 'twoja wartość';

  @override
  String kcalTotalRest(String value) {
    return '$value łącznie, z tym, co spalasz w spoczynku';
  }

  @override
  String get inclineLabel => 'Nachylenie';

  @override
  String get kcalUseOwn => 'Użyj mojej wartości';

  @override
  String get kcalBackToEstimate => 'Wróć do szacunku';

  @override
  String get kcalNeedsData => 'Dodaj dystans i czas, aby oszacować kalorie';

  @override
  String get kcalHowEstimated =>
      'Oszacowane na podstawie dystansu, czasu, nachylenia i twojej wagi (wzór ACSM).';

  @override
  String get kcalOwnTitle => 'Aktywne kalorie';

  @override
  String get planMine => 'Mój plan';

  @override
  String get planNew => 'Nowy plan';

  @override
  String get planSaveWeek => 'Zapisz ten tydzień';

  @override
  String get planSaveWeekHint => 'Zachowaj obecny tydzień jako plan, do którego wrócisz';

  @override
  String get planEmptyWeek => 'Zacznij pusty tydzień';

  @override
  String get planEmptyWeekHint => 'Obecny tydzień zostaje zapisany jako plan';

  @override
  String get planName => 'Nazwa planu';

  @override
  String get planRename => 'Zmień nazwę';

  @override
  String get planDelete => 'Usuń plan';

  @override
  String get plansHint => 'Zmiany w tygodniu zapisują się w wybranym planie';

  @override
  String get progression => 'Progresja';

  @override
  String get progManual => 'Ręcznie';

  @override
  String get progManualHint => 'Bez podpowiedzi: sam wybierasz każdy ciężar.';

  @override
  String get progLinear => 'Liniowa';

  @override
  String get progLinearHint => 'Zrób wszystkie powtórzenia, a ciężar wzrośnie.';

  @override
  String get progDouble => 'Podwójna progresja';

  @override
  String get progDoubleHint => 'Więcej powtórzeń do górnej granicy zakresu, potem większy ciężar.';

  @override
  String get progVolume => 'Powtórzenia, serie i ciężar';

  @override
  String get progVolumeHint =>
      'Powtórzenia do górnej granicy, potem jedna seria więcej, potem większy ciężar.';

  @override
  String get progAmrap => 'Ostatnia seria na maksa';

  @override
  String get progAmrapHint =>
      'Ostatnia seria: tyle powtórzeń, ile dasz radę. Podwój cel, a skok będzie podwójny.';

  @override
  String get progStep => 'Skok ciężaru';

  @override
  String get progRange => 'Zakres powtórzeń';

  @override
  String get progSets => 'Serie';

  @override
  String get progDeload => 'Lżej po';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n porażkach', one: '1 porażce');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Zmniejsz o';

  @override
  String get progApply => 'Wypełnij następny trening';

  @override
  String get progApplyHint => 'Wyłączone: tylko jako podpowiedź.';

  @override
  String get nextMoreReps => 'ten sam ciężar, jedno powtórzenie więcej';

  @override
  String get nextAddSet => 'jedna seria więcej';

  @override
  String get nextAmrap => 'ostatnia seria: ile dasz radę';

  @override
  String fillDay(String amount) {
    return 'Uzupełnij dzień · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return 'Zostanie ci $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Zostanie ci $kcal i $grams g białka';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal ponad cel';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit dziennie';
  }

  @override
  String get byZone => 'Według partii';

  @override
  String get importAlreadyHave => 'Masz już te plany. Możesz dodać je ponownie jako kopię.';

  @override
  String get importAsCopy => 'Dodaj jako kopię';

  @override
  String get routineExerciseNote => 'Notatka planu';

  @override
  String get importRoutineNotes => 'Dodaj brakujące notatki planu';

  @override
  String get routineNotesAdded => 'Dodano notatki planu';

  @override
  String get importOwned => 'Już masz';

  @override
  String get setDuplicated => 'Seria zduplikowana';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Seria podzielona na małe bloki z 15–30 sekundami przerwy. Zapisz łączną liczbę powtórzeń.';

  @override
  String timesBodyweight(String value) {
    return '$value× twojej masy ciała';
  }

  @override
  String get archiveRoutine => 'Archiwizuj plan';

  @override
  String get routineArchived => 'Plan zarchiwizowany';

  @override
  String get archivedRoutines => 'Zarchiwizowane';

  @override
  String get autoBackup => 'Automatyczna kopia';

  @override
  String get autoBackupHint =>
      'Zapisuje ZIP ze wszystkimi danymi w wybranym folderze. Zsynchronizuj ten folder z Nextcloud, Syncthing lub inną aplikacją, aby mieć kopię poza telefonem.';

  @override
  String get autoBackupFolder => 'Wybierz folder';

  @override
  String get autoBackupNoFolder => 'Brak folderu';

  @override
  String get autoBackupOff => 'Wyłączona';

  @override
  String get autoBackupWorkout => 'Po każdym treningu';

  @override
  String get autoBackupDaily => 'Raz dziennie';

  @override
  String get autoBackupWeekly => 'Raz w tygodniu';

  @override
  String get autoBackupOnLeave => 'Po wyjściu z aplikacji';

  @override
  String get autoBackupKeep => 'Kopie do zachowania';

  @override
  String get autoBackupNow => 'Zrób kopię teraz';

  @override
  String autoBackupLast(String when) {
    return 'Ostatnia kopia $when';
  }

  @override
  String get autoBackupNever => 'Brak kopii';

  @override
  String get autoBackupLost => 'Nie udało się zapisać ostatniej kopii. Wybierz folder ponownie.';

  @override
  String get autoBackupSaved => 'Kopia zapisana';

  @override
  String get prepPortions => 'Porcje';

  @override
  String get rotationAddRest => 'Dodaj dzień odpoczynku';

  @override
  String get rotationRestHint => 'Mija sam następnego dnia';

  @override
  String get rotationRestToday => 'Dziś';

  @override
  String get rotationSkipRest => 'Pomiń ten odpoczynek';

  @override
  String rotationRestUpNext(String name) {
    return 'Potem: $name';
  }

  @override
  String get trainAnyway => 'Trenuj mimo to';

  @override
  String get healthTitle => 'Zdrowie';

  @override
  String get healthSetting => 'Dane zdrowotne';

  @override
  String get healthSettingHint => 'Dane z Health Connect w Postępach';

  @override
  String get healthPickTitle => 'Dane zdrowotne';

  @override
  String get healthPickHint =>
      'Wybierz, co pobrać z Health Connect. Android pyta raz o każdą pozycję. Dane są tylko odczytywane i nigdy nie opuszczają telefonu.';

  @override
  String get healthGroupHeart => 'Serce';

  @override
  String get healthGroupVitals => 'Parametry życiowe';

  @override
  String get healthGroupActivity => 'Aktywność';

  @override
  String get healthRestingHr => 'Tętno spoczynkowe';

  @override
  String get healthHeartRate => 'Średnie tętno';

  @override
  String get healthHrv => 'Zmienność rytmu serca';

  @override
  String get healthSpo2 => 'Natlenienie krwi';

  @override
  String get healthRespiration => 'Częstość oddechów';

  @override
  String get healthBloodPressure => 'Ciśnienie krwi';

  @override
  String get healthTemperature => 'Temperatura ciała';

  @override
  String get healthSleep => 'Sen';

  @override
  String get healthDistance => 'Dystans';

  @override
  String get healthFloors => 'Pokonane piętra';

  @override
  String get healthElevation => 'Przewyższenie';

  @override
  String get healthActiveKcal => 'Aktywne kalorie';

  @override
  String get healthNoData => 'Brak danych';

  @override
  String get healthReadFailed => 'Nie udało się odczytać';

  @override
  String get healthAllow => 'Dotknij, aby zezwolić';

  @override
  String get healthLast7 => 'Ostatnie 7 dni';

  @override
  String get healthAvg30 => 'Średnia 30 dni';

  @override
  String get healthLow => 'Najniższe';

  @override
  String get healthHigh => 'Najwyższe';

  @override
  String get healthFrom => 'Z Health Connect · ostatnie 30 dni';

  @override
  String get healthBpm => 'uderz./min';

  @override
  String get healthBreaths => 'oddech./min';

  @override
  String get weekTab => 'Tydzień';

  @override
  String get muscleSetsList => 'Serie na mięsień';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint => 'Opcjonalne. Zostaw puste to, czego nie ma na etykiecie.';

  @override
  String get sessionPhotos => 'Zdjęcia z treningu';

  @override
  String get sessionPhotosAdd => 'Dodaj zdjęcia';

  @override
  String get sessionPhotosHint => 'Trafiają też do Twoich zdjęć.';

  @override
  String get ladderTitle => 'Progresja';

  @override
  String get ladderHint =>
      'Ułóż kroki od najłatwiejszego do najtrudniejszego. Gdy zrobisz 3 serie po 8 dwa treningi z rzędu (5 w wolnych), GymMane zaproponuje następny.';

  @override
  String get ladderBuiltIn =>
      'Bazuje na progresji aplikacji. Dodaj, usuń lub przestaw kroki, a stanie się progresją tej rutyny.';

  @override
  String get ladderNone => 'Jeszcze brak. Dotknij, aby utworzyć.';

  @override
  String ladderStep(int n, int total) {
    return 'Krok $n z $total';
  }

  @override
  String get ladderAdd => 'Dodaj krok';

  @override
  String get ladderInRoutine => 'W rutynie';

  @override
  String get ladderClear => 'Użyj tej z aplikacji';

  @override
  String get ladderPick => 'Wybierz krok';

  @override
  String get periodWeek => 'w tym tygodniu';

  @override
  String get periodMonth => 'w tym miesiącu';

  @override
  String get periodYear => 'w tym roku';

  @override
  String get periodAll => 'od początku';

  @override
  String get settingsSearch => 'Szukaj w ustawieniach';

  @override
  String get settingsNoResults => 'Brak ustawienia o tej nazwie';

  @override
  String get settingsGroupApp => 'Twoja aplikacja';

  @override
  String get settingsGroupHome => 'Start i dodatki';

  @override
  String get settingsGroupData => 'Dane i pomoc';

  @override
  String get healthAllowAll => 'Włącz wszystko';

  @override
  String get healthSeeAll => 'Zobacz wszystko';

  @override
  String get healthPinTitle => 'Na karcie';

  @override
  String get healthPinHint => 'Wybierz do 3 na kartę Postępów.';

  @override
  String get blurSetting => 'Efekty rozmycia';

  @override
  String get blurSettingHint => 'Wyłącz, jeśli telefon zwalnia';

  @override
  String get lowEndTitle => 'Twój telefon ma mało pamięci';

  @override
  String get lowEndBody =>
      'Bez rozmycia wszystko działa płynniej. Możesz je przywrócić w Ustawienia → Ogólne.';

  @override
  String get lowEndOff => 'Wyłącz rozmycie';

  @override
  String get lowEndKeep => 'Zostaw';

  @override
  String get momentsThisMonth => 'W tym miesiącu';

  @override
  String get momentsDays => 'Dni ze zdjęciem';

  @override
  String get awardsPick => 'Wybierz do profilu';

  @override
  String get awardsPickHint => 'Dotknij tych, które chcesz w profilu';

  @override
  String get gymPassPicture => 'Zapisz zdjęcie kodu';

  @override
  String get gymPassPictureHint =>
      'Dla kodów, których aplikacja nie odczyta: pokazuje zdjęcie przy pełnej jasności';

  @override
  String get gymPassPictureFormat => 'Zdjęcie';

  @override
  String get gymPassUsePicture => 'Zapisz zdjęcie';

  @override
  String get gymPassChangePicture => 'Zmień zdjęcie';

  @override
  String get cropTitle => 'Przytnij kod';

  @override
  String get cropHint => 'Przeciągnij rogi, aby został tylko kod';

  @override
  String get rotatePhoto => 'Obróć';

  @override
  String get cardioNoSets => 'Cardio nie wlicza się do tygodniowych serii na mięsień';

  @override
  String get countsAsWater => 'Liczy się jako woda';

  @override
  String get countsAsWaterHint => 'Dla shake\'ów na wodzie: zapisanie doliczy się też do wody';

  @override
  String get waterPerServing => 'Woda na porcję';

  @override
  String get estOneRm => 'szacowany 1RM';

  @override
  String get newInWorkout => 'Nowe w tym treningu';

  @override
  String newInWorkoutHint(String routine) {
    return 'Dodaj je do $routine z seriami, które właśnie zrobiłeś. Reszta planu się nie zmienia.';
  }

  @override
  String get addedToRoutine => 'Dodano';

  @override
  String get addShort => 'Dodaj';

  @override
  String get allTimeLifted => 'PODNIESIONE';

  @override
  String get pctBodyweight => '% masy ciała';

  @override
  String get ofBodyweight => 'twojej masy ciała';

  @override
  String get recoveryStateMid => 'Regeneruje się';

  @override
  String get recoveryStateReady => 'Gotowy';

  @override
  String recoveringIn(String time) {
    return 'Regeneracja za $time';
  }

  @override
  String readyIn(String time) {
    return 'Gotowy za $time';
  }

  @override
  String get recoveryReadyNow => 'Gotowy do kolejnego treningu';

  @override
  String get restAfterThisSet => 'Przerwa po tej serii';

  @override
  String restUsual(String time) {
    return 'Zwykle: $time';
  }

  @override
  String get restJustToday => 'Tylko dla tej serii, dziś';

  @override
  String get restUseUsual => 'Wróć do zwykłej przerwy';

  @override
  String get restChange => 'Zmień';

  @override
  String get noRestTimer => 'Bez minutnika';

  @override
  String get sessionMuscles => 'Mięśnie w tym treningu';

  @override
  String get sessionMusclesHint =>
      'Blade jeszcze przed tobą, jaskrawe zrobione. Serie na mięsień, pomocnicze liczą się w połowie.';

  @override
  String get miniBodySetting => 'Mała mapa mięśni przy planach';

  @override
  String get miniBodySettingHint => 'Mięśnie każdej rutyny';

  @override
  String get balanceTitle => 'Równowaga siły';

  @override
  String get balanceWhy => 'Jak to działa';

  @override
  String get balanceGood => 'Twoje podstawowe ćwiczenia są w równowadze';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift odstaje: brakuje ok. $gap';
  }

  @override
  String get balanceHint =>
      'Porównuje twoje szacowane 1RM z ostatnich 4 miesięcy z klasycznymi proporcjami: przysiad 100%, martwy ciąg 120%, wyciskanie leżąc 75%, wiosłowanie 52%, wyciskanie nad głowę 45%. Ćwiczenie dużo poniżej reszty to zwykle słaby punkt.';

  @override
  String get balanceEven => 'W równowadze';

  @override
  String get balanceBehindShort => 'Z tyłu';

  @override
  String get balanceAheadShort => 'Z przodu';

  @override
  String get holdProgress => 'Progresja czasem';

  @override
  String get holdProgressHint => 'Dodaje sekundy, gdy wytrzymasz każdą serię';

  @override
  String holdProgressOn(int s) {
    return '+$s s za każdym razem, gdy wytrzymasz każdą serię';
  }

  @override
  String get paceTitle => 'Tempo tygodniowe';

  @override
  String get paceOn => 'Dobre tempo';

  @override
  String get paceTooFast => 'Szybciej niż twój zakres';

  @override
  String get paceTooSlow => 'Wolniej niż twój zakres';

  @override
  String get paceWrongWay => 'W przeciwną stronę';

  @override
  String get paceDrifting => 'Waha się bardziej, niż pozwala utrzymanie';

  @override
  String get paceSetAim => 'Dotknij, aby wybrać cel';

  @override
  String get paceBasis => 'Trend twoich ważeń z ostatnich 3 tygodni, żeby słona kolacja cię nie zmyliła.';

  @override
  String get paceAimTitle => 'Jaki masz cel?';

  @override
  String get paceAimHint => 'Karta powie, czy tempo pasuje';

  @override
  String get paceLose => 'Schudnąć';

  @override
  String get paceHold => 'Utrzymać';

  @override
  String get paceGain => 'Przytyć';

  @override
  String get paceAuto => 'Automatycznie';

  @override
  String get paceLoseRange => '0,5–1% masy ciała tygodniowo';

  @override
  String get paceHoldRange => 'W granicach 0,25% tygodniowo';

  @override
  String get paceGainRange => '0,25–0,5% masy ciała tygodniowo';

  @override
  String get paceAutoHint => 'Z twojej docelowej wagi';

  @override
  String get weekShort => 'tydz.';

  @override
  String get weightStack => 'Stos ciężarów';

  @override
  String get weightStackHint =>
      'Ciężary, które ta maszyna ma naprawdę. + i −, progresja i rozładowania trafiają tylko w nie.';

  @override
  String get weightStackOff => 'Wyłączony: zwykłe skoki';

  @override
  String get stackFrom => 'Od';

  @override
  String get stackTo => 'Do';

  @override
  String get stackEvery => 'Co';

  @override
  String get stackFill => 'Wypełnij stos';

  @override
  String get stackTapToFix => 'Dotknij ciężaru, aby poprawić nietypowy lub go usunąć.';

  @override
  String get stackAddWeight => 'Dodaj ciężar';

  @override
  String get stackEditWeight => 'Ciężar na bolcu';

  @override
  String get stackClear => 'Usuń stos';

  @override
  String stackCount(int n) {
    return '$n ciężarów';
  }

  @override
  String get healthLinksTitle => 'Z twoimi treningami';

  @override
  String get healthLinkHeart => 'Tętno z zegarka';

  @override
  String get healthLinkHeartHint => 'Średnie i maksymalne tętno każdego treningu, z dowolnego zegarka';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Ważenia z innych aplikacji';

  @override
  String get healthLinkWeightHint =>
      'Ważenia z twojej wagi z ostatnich 30 dni. Nigdy nie nadpisuje tego, co wpisałeś.';

  @override
  String get healthLinkDenied => 'Health Connect nie dało uprawnień';

  @override
  String get healthOpenSettings => 'Otwórz';

  @override
  String hrMaxShort(int bpm) {
    return 'maks. $bpm';
  }

  @override
  String get setNote => 'Notatka do tej serii';

  @override
  String get setNoteHint => 'Chwyt, ból, wskazówka, która zadziałała…';

  @override
  String setNoteLast(String note) {
    return 'Ostatnio: $note';
  }

  @override
  String get lastTimeNotes => 'Ostatnio';

  @override
  String setNoteLine(int n, String note) {
    return 'Seria $n · $note';
  }

  @override
  String get newMeasure => 'Nowy pomiar';

  @override
  String get newMeasureHint => 'Co chcesz śledzić: nadgarstek, tętno spoczynkowe, wodę w ciele…';

  @override
  String get measureKindLength => 'Długość';

  @override
  String get measureKindLengthHint => 'W cm lub calach, jak pozostałe';

  @override
  String get measureKindOther => 'Inny';

  @override
  String get measureKindOtherHint => 'Z własną jednostką';

  @override
  String get measureUnit => 'Jednostka';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => 'Nadgarstek, tętno spoczynkowe…';

  @override
  String get measureRename => 'Zmień nazwę';

  @override
  String measureDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get measureDeleteBody => 'Wszystkie zapisane wartości też znikną.';

  @override
  String get measureDelete => 'Usuń ten pomiar';

  @override
  String get measureEvery => 'Przypominaj o mierzeniu';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Za $n dni',
      one: 'Jutro',
      zero: 'Dziś',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Czas się zmierzyć';

  @override
  String get notifMeasureChannel => 'Pomiary ciała';

  @override
  String get notifMeasureChannelWhy => 'Przypomnienie, gdy czas znów się zmierzyć.';

  @override
  String get notifMeasureTitle => 'Czas się zmierzyć';

  @override
  String notifMeasureBody(int n) {
    return '$n dni od ostatniego razu. To samo miejsce, ta sama pora dnia.';
  }

  @override
  String get healthLinkWrite => 'Zapisuj treningi';

  @override
  String get healthLinkWriteHint =>
      'Każdy ukończony trening trafia do Health Connect z godziną i rodzajem, żeby inne aplikacje też go liczyły. Wysyła też ostatnie 30 dni.';

  @override
  String get healthWorkoutTitle => 'Trening';

  @override
  String get circuits => 'Obwody na czas';

  @override
  String get circuitsHint => 'Praca i przerwa na zegarze, runda po rundzie';

  @override
  String get newCircuit => 'Nowy obwód';

  @override
  String get editCircuit => 'Edytuj obwód';

  @override
  String get circuitDefaultName => 'Obwód';

  @override
  String get circuitNameHint => 'Nazwa, np. Finisher brzucha';

  @override
  String get circuitRounds => 'Rundy';

  @override
  String get circuitRoundRest => 'Przerwa między rundami';

  @override
  String get circuitWork => 'Praca';

  @override
  String get circuitRest => 'Przerwa';

  @override
  String get circuitAdd => 'Dodaj ćwiczenie';

  @override
  String get circuitEmpty =>
      'Dodaj ćwiczenia w kolejności wykonywania. Jedno może być dwa razy, np. deska boczna na każdą stronę.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps ćwiczeń',
      few: '$steps ćwiczenia',
      one: '1 ćwiczenie',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds rund',
      few: '$rounds rundy',
      one: '1 runda',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Start';

  @override
  String get circuitGetReady => 'Przygotuj się';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Runda $n z $total';
  }

  @override
  String circuitNext(String name) {
    return 'Następne: $name';
  }

  @override
  String get circuitFinishLine => 'Ostatnie i koniec';

  @override
  String get circuitDone => 'Obwód zrobiony';

  @override
  String circuitDoneBody(String time) {
    return '$time · zapisano w historii';
  }

  @override
  String get circuitStopTitle => 'Zatrzymać obwód?';

  @override
  String get circuitStopBody => 'To, co już zrobiłeś, zapisze się w historii.';

  @override
  String get circuitStop => 'Zatrzymaj';

  @override
  String get circuitKeepGoing => 'Dalej';

  @override
  String circuitDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get circuitDeleteBody => 'Treningi zrobione z nim zostają w historii.';

  @override
  String get circuitPickExercise => 'Wybierz ćwiczenie';

  @override
  String get circuitNoSteps => 'Dodaj co najmniej jedno ćwiczenie';

  @override
  String get circuitPrevious => 'Poprzednie';

  @override
  String get circuitUpNext => 'Teraz';

  @override
  String get foodGroupNew => 'Nowa kategoria';

  @override
  String get foodGroupHint => 'Dania gotowe, mrożonki…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n produktu',
      many: '$n produktów',
      few: '$n produkty',
      one: '1 produkt',
      zero: 'Brak produktów',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get foodGroupDeleteBody => 'Twoje produkty zostaną, tylko bez tej kategorii.';

  @override
  String onbHello(String name) {
    return 'Cześć, $name';
  }

  @override
  String get onbPlaceHero => 'ćwiczeń do zrobienia';

  @override
  String get settingsRests => 'Przerwy';

  @override
  String get settingsDuring => 'Podczas treningu';

  @override
  String get settingsLook => 'Wygląd';

  @override
  String get importCardTitle => 'Przenieś tu swoje treningi';

  @override
  String get importCardBody => 'Z Hevy, Strong, FitNotes i innych';

  @override
  String get checkInTitle => 'Jak się czułeś?';

  @override
  String get checkInSleep => 'Sen';

  @override
  String get checkInEnergy => 'Energia';

  @override
  String get checkInSkip => 'Opcjonalne';

  @override
  String get checkInLevel1 => 'Fatalnie';

  @override
  String get checkInLevel2 => 'Słabo';

  @override
  String get checkInLevel3 => 'W porządku';

  @override
  String get checkInLevel4 => 'Dobrze';

  @override
  String get checkInLevel5 => 'Świetnie';

  @override
  String get checkInSetting => 'Sen i energia';

  @override
  String get checkInSettingHint => 'Pytaj po każdym treningu';

  @override
  String get readinessTitle => 'Sen i energia';

  @override
  String get readinessWaiting => 'Oceniaj dalej treningi';

  @override
  String get readinessWaitingHint =>
      'Po kilku dobrych i złych dniach zobaczysz, jak zmieniają twoje ciężary.';

  @override
  String readinessSleepLess(int n) {
    return 'W dni z krótkim snem podnosisz o $n% mniej';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Ciekawe: w dni z krótkim snem podnosisz o $n% więcej';
  }

  @override
  String get readinessSleepNone => 'Sen prawie nie zmienia twoich ciężarów';

  @override
  String readinessEnergyLess(int n) {
    return 'W dni z małą energią podnosisz o $n% mniej';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'W dni z małą energią i tak podnosisz o $n% więcej';
  }

  @override
  String get readinessEnergyNone => 'Energia prawie nie zmienia twoich ciężarów';

  @override
  String get readinessHint => 'Porównuje każde szacowane 1RM z twoim najlepszym z poprzednich 90 dni.';

  @override
  String get readinessLast30 => 'Średnia z ostatnich 30 dni';

  @override
  String get kindSport => 'Sport';

  @override
  String get clearWorkouts => 'Usuń tylko treningi';

  @override
  String get clearWorkoutsNone => 'Nie ma treningów do usunięcia';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Usunąć $n treningu?',
      many: 'Usunąć $n treningów?',
      few: 'Usunąć $n treningi?',
      one: 'Usunąć 1 trening?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Znikną historia, rekordy i medale. Zostaną plany, ćwiczenia, zdjęcia, pomiary, odżywianie i ustawienia. Najpierw wyeksportuj kopię, jeśli możesz chcieć je odzyskać.';

  @override
  String get clearWorkoutsConfirm => 'Usuń treningi';

  @override
  String get clearWorkoutsDone => 'Treningi usunięte';

  @override
  String get reportTitle => 'Raport';

  @override
  String get reportHint => 'Wybierz daty i udostępnij jako PDF lub CSV';

  @override
  String get reportCustom => 'Inne';

  @override
  String get reportPickRange => 'Wybierz daty';

  @override
  String get reportEmpty => 'Nic nie zapisano między tymi datami.';

  @override
  String get reportKicker => 'RAPORT TRENINGOWY';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia',
      many: '$n dni',
      few: '$n dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'TRENINGI';

  @override
  String get reportPerWeek => 'NA TYDZIEŃ';

  @override
  String get reportHours => 'GODZINY';

  @override
  String get reportVsPrev => 'Procenty porównują z tą samą liczbą dni tuż przed.';

  @override
  String get reportRecords => 'Nowe rekordy';

  @override
  String get reportLifts => 'Ćwiczenia';

  @override
  String get reportSessionsCol => 'DNI';

  @override
  String get reportBestCol => 'NAJLEPSZE 1RM';

  @override
  String get reportChangeCol => 'ZMIANA';

  @override
  String get reportBestHint =>
      'Najlepsze 1RM jest szacowane z twoich serii. Zmiana porównuje pierwszy i ostatni dzień ćwiczenia w tym raporcie.';

  @override
  String get reportMuscles => 'Serie na mięsień';

  @override
  String get reportBody => 'Ciało i regeneracja';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Odżywianie · średnia z $n dnia',
      many: 'Odżywianie · średnia z $n dni',
      few: 'Odżywianie · średnia z $n dni',
      one: 'Odżywianie · średnia z 1 dnia',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nowego rekordu',
      many: '$n nowych rekordów',
      few: '$n nowe rekordy',
      one: '1 nowy rekord',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ćwiczenia',
      many: '$n ćwiczeń',
      few: '$n ćwiczenia',
      one: '1 ćwiczenie',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal i $protein g białka dziennie · zapisane dni: $days';
  }

  @override
  String get reportShareCsv => 'Eksportuj CSV';

  @override
  String get reportChooseCsv => 'Wybierz, które pliki CSV udostępnić.';

  @override
  String get reportWeighIns => 'Ważenia';

  @override
  String get reportSessionDetails => 'Szczegóły sesji';

  @override
  String get reportShareCsvBoth => 'Eksportuj CSV (treningi i odżywianie)';

  @override
  String fastMinutes(int n) {
    return '$n min';
  }

  @override
  String fastHours(int n) {
    return '$n godz.';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h godz. $m min';
  }

  @override
  String get fastTracker => 'Post przerywany';

  @override
  String fastTitle(int fast, int eat) {
    return 'Post $fast:$eat';
  }

  @override
  String get fastOptions => 'Opcje postu';

  @override
  String get fastWindowOpen => 'Okno jedzenia otwarte';

  @override
  String get fastLeft => 'Zostało';

  @override
  String get fastDoneLabel => 'Cel osiągnięty';

  @override
  String get fastIdle => 'Zacznij po ostatnim posiłku';

  @override
  String fastLast(String time) {
    return 'Ostatni post: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n z rzędu';
  }

  @override
  String fastReached(String time) {
    return '$time ponad cel';
  }

  @override
  String fastEndsAt(String time) {
    return 'Kończy się o $time';
  }

  @override
  String fastSince(String time) {
    return 'Od $time';
  }

  @override
  String get fastStartedAt => 'Kiedy zacząłeś post?';

  @override
  String get fastStart => 'Zacznij post';

  @override
  String fastFromMeal(String time) {
    return 'Od $time';
  }

  @override
  String get fastEnd => 'Zakończ post';

  @override
  String get fastCancel => 'Anuluj ten post';

  @override
  String get fastPlan => 'Plan postu';

  @override
  String get fastPlanHint => 'Godziny postu : godziny jedzenia';

  @override
  String get fastThisWeek => 'Ostatnie 7 dni';

  @override
  String get fastCount => 'Posty';

  @override
  String get fastReachedCount => 'Udane';

  @override
  String get fastAverage => 'Średnio';

  @override
  String get fastHistory => 'Ostatnie posty';

  @override
  String get notifFastLiveChannel => 'Post w toku';

  @override
  String get notifFastLiveChannelWhy => 'Spokojne odliczanie podczas postu.';

  @override
  String get notifRecoveryChannel => 'Recovery timer';

  @override
  String get notifRecoveryChannelWhy => 'Tells you when a sauna or cold plunge phase is over';

  @override
  String get notifRecoveryLiveChannel => 'Recovery in progress';

  @override
  String get notifRecoveryLiveChannelWhy => 'Shows the running sauna or cold plunge timer.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'Goal at $time';
  }

  @override
  String get notifRecoveryGoal => 'Goal reached';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done over · $next now';
  }

  @override
  String get notifFastChannel => 'Post';

  @override
  String get notifFastChannelWhy => 'Daje znać, gdy post się skończy.';

  @override
  String get notifFastLiveTitle => 'Post';

  @override
  String notifFastLiveBody(String time) {
    return 'Okno jedzenia otwiera się o $time';
  }

  @override
  String get notifFastDoneTitle => 'Post zakończony';

  @override
  String notifFastDoneBody(int n) {
    return '$n godz. Okno jedzenia jest otwarte.';
  }

  @override
  String get newExerciseHint => 'Wymagana jest tylko nazwa. Reszta pomaga, ale możesz dodać ją później.';

  @override
  String get supportThanksTitle => 'Dzięki, że tu jesteś 🤍';

  @override
  String get supportThanksBody =>
      'GymMane jest darmowy i zawsze będzie, bez reklam i bez haczyków.\n\nJeśli pomaga ci trenować, postawienie mi kawy poprawi mi dzień ☕\nA jeśli nie możesz, nic nie szkodzi: gwiazdka na GitHubie też ⭐';

  @override
  String get perfSetting => 'Wydajność';

  @override
  String get perfSheetHint => 'Ile z twojego telefonu używa GymMane. Każdą część możesz zmienić poniżej.';

  @override
  String get perfLite => 'Oszczędny';

  @override
  String get perfLiteHint => 'Bez rozmycia i ze spokojniejszym ruchem. Dla telefonów, które sobie nie radzą.';

  @override
  String get perfBalanced => 'Zrównoważony';

  @override
  String get perfBalancedHint => 'Rozmycie i animacje bez drenowania baterii.';

  @override
  String get perfMax => 'Maksymalny';

  @override
  String perfMaxHint(int hz) {
    return 'Dokładniejsze rozmycie i ekran $hz Hz. Dla topowych telefonów.';
  }

  @override
  String get perfMaxHintNoHz => 'Wszędzie dokładniejsze rozmycie. Dla topowych telefonów.';

  @override
  String get perfCustom => 'Własny';

  @override
  String get perfTweak => 'Dostrajanie';

  @override
  String get perfFine => 'Dokładne rozmycie';

  @override
  String get perfFineHint => 'Miększe krawędzie i ostrzejsze tło za panelami';

  @override
  String perfHz(int hz) {
    return 'Ekran $hz Hz';
  }

  @override
  String get perfHzHint => 'Wszystko przewija się płynniej, kosztem odrobiny baterii';

  @override
  String get lowEndLiteBody =>
      'Tryb oszczędny (bez rozmycia, spokojniejszy ruch) będzie na nim płynniejszy. Zmienisz to w Ustawienia → Ogólne → Wydajność.';

  @override
  String get lowEndLiteOn => 'Włącz tryb oszczędny';

  @override
  String get dayOffHint => 'Seria i przypomnienie zostawią ten dzień w spokoju';

  @override
  String get dayOffTrained => 'Trenowałem, tylko nie zapisałem';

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
  String get dayOffSick => 'Choroba';

  @override
  String get dayOffTravel => 'Podróż';

  @override
  String get dayOffInjury => 'Kontuzja';

  @override
  String get dayOffRest => 'Odpoczynek';

  @override
  String get altsTitle => 'Zamienniki';

  @override
  String get altsHint => 'Gdy maszyna jest zajęta';

  @override
  String altsPickHint(int count) {
    return 'Wybierz do $count. Gdy maszyna jest zajęta, zamienisz jednym dotknięciem.';
  }

  @override
  String get placeDumbbells => 'Hantle';

  @override
  String get dumbbellsHint =>
      'Waga jednego hantla. Progresja i przyciski + i − trafią tutaj tylko w te wartości.';

  @override
  String get dumbbellOther => 'Inna waga';

  @override
  String get tuneTitle => 'Dzisiejsza objętość';

  @override
  String get tuneHint => 'Powiedz mi, jak czuł się każdy mięsień, a dopasuję serie na następny raz.';

  @override
  String get tuneLess => 'Za mało';

  @override
  String get tuneRight => 'W sam raz';

  @override
  String get tuneMore => 'Za dużo';

  @override
  String tuneNext(String sets, String name) {
    return 'Następnym razem: $sets z $name';
  }

  @override
  String get tuneSame => 'Następnym razem bez zmian';

  @override
  String get tuneSetting => 'Dopasuj serie do mięśni';

  @override
  String get tuneSettingHint => 'Po treningu oceń każdy mięsień, a serie się dopasują';

  @override
  String insightLoad(int pct) {
    return '$pct % więcej serii niż w zwykłym tygodniu. Uważaj na regenerację.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: nietrenowane od $days dni.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Pchasz więcej, niż ciągniesz: $a serii wobec $b w cztery tygodnie.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Ciągniesz więcej, niż pchasz: $a serii wobec $b w cztery tygodnie.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: o $pct % silniej niż w zeszłym miesiącu.';
  }

  @override
  String recapPull(String month) {
    return 'Ciągnij dalej, aby zobaczyć swój $month';
  }

  @override
  String get recapRelease => 'Puść';

  @override
  String recapHi(String name) {
    return 'Cześć, $name';
  }

  @override
  String recapReady(String month) {
    return 'Zobaczymy Twój $month?';
  }

  @override
  String get recapGo => 'Zaczynamy';

  @override
  String recapEmpty(String month) {
    return 'Brak treningów: $month. Pierwszy wszystko odblokuje.';
  }

  @override
  String get recapClose => 'Zamknij';

  @override
  String get recapShare => 'Udostępnij';

  @override
  String get recapWorkoutsKicker => 'W tym miesiącu masz';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'treningu',
      many: 'treningów',
      few: 'treningi',
      one: 'trening',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'W $n różnych dni',
      many: 'W $n różnych dni',
      few: 'W $n różne dni',
      one: 'Jednego dnia',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Czas pod sztangą';

  @override
  String recapLongest(String time, String date) {
    return 'Najdłuższa sesja: $time, $date';
  }

  @override
  String get recapVolumeKicker => 'Przerzuciłeś';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Jak podnieść $count samochodu',
      many: 'Jak podnieść $count samochodów',
      few: 'Jak podnieść $count samochody',
      one: 'Jak podnieść samochód',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Najwięcej: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Mięsień miesiąca';

  @override
  String get recapRecordsKicker => 'Nowe rekordy';

  @override
  String recapNoRecords(int n) {
    return 'Tym razem bez rekordów, ale serie na koncie: $n.';
  }

  @override
  String get recapHabitKicker => 'Twoja pora';

  @override
  String recapHabitStart(String time) {
    return 'Zwykle zaczynasz o $time';
  }

  @override
  String get recapShareKicker => 'Twój miesiąc, gotowy do udostępnienia';

  @override
  String get recapTickWorkouts => 'Treningi';

  @override
  String get recapTickTime => 'Czas';

  @override
  String get recapTickVolume => 'Obciążenie';

  @override
  String get recapTickRecords => 'Rekordy';

  @override
  String recapAvg(int n) {
    return 'Średnio $n min na trening';
  }

  @override
  String get recapLiftKicker => 'Ćwiczenie miesiąca';

  @override
  String get recapBest => 'Najlepszy';

  @override
  String get recapTimes => 'Dni';

  @override
  String get recapDaysLabel => 'Dni';

  @override
  String get recapAvgLabel => 'Średnio';

  @override
  String recapCalendarLine(int workouts, int days) {
    return 'Treningi: $workouts, dni: $days';
  }

  @override
  String get recapFavLabel => 'Twój dzień';

  @override
  String get recapWatermark => 'darmowy dziennik treningów';

  @override
  String get recapTickSteps => 'Kroki';

  @override
  String get recapTickFood => 'Jedzenie';

  @override
  String get recapCardioKicker => 'Cardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningach',
      one: 'jednym treningu',
    );
    return '$minutes min w $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningu cardio',
      many: '$n treningów cardio',
      few: '$n treningi cardio',
      one: 'Jeden trening cardio',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Twój ulubiony: $name';
  }

  @override
  String get recapStepsKicker => 'Przeszedłeś';

  @override
  String get recapStepsWord => 'kroków';

  @override
  String recapStepsAvg(String value) {
    return 'Średnio $value dziennie';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Najlepszy dzień: $value, $date';
  }

  @override
  String get recapFoodKicker => 'Na Twoim talerzu';

  @override
  String get recapLiftRest => 'Tuż za nim';

  @override
  String recapSameAs(String month) {
    return 'Tak samo jak w: $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return 'O $value więcej niż w: $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return 'O $value mniej niż w: $month';
  }

  @override
  String get recapTickMedals => 'Medale';

  @override
  String get recapTickSleep => 'Sen';

  @override
  String get recapMedalsKicker => 'Zdobyte medale';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'I jeszcze $n',
      one: 'I jeszcze jeden',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Spałeś';

  @override
  String get recapSleepAvg => 'średnio na noc';

  @override
  String recapSleepBest(String value, String date) {
    return 'Najlepsza noc: $value, $date';
  }

  @override
  String get recapCardSummary => 'Podsumowanie';

  @override
  String get recapCardCalendar => 'Kalendarz';

  @override
  String get recapCardLift => 'Ćwiczenie';

  @override
  String get recapPeakKicker => 'Twoja najcięższa sesja';

  @override
  String get recapTickPeak => 'Sesja';

  @override
  String get recapFreshKicker => 'Pierwszy raz w tym miesiącu';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'nowego ćwiczenia',
      many: 'nowych ćwiczeń',
      few: 'nowe ćwiczenia',
      one: 'nowe ćwiczenie',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Nowe';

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
    return 'Dni z rzędu: $n, Twoja najdłuższa seria';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningu',
      many: '$n treningów',
      few: '$n treningi',
      one: '1 trening',
    );
    return 'Rok temu: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'W tym miesiącu pominięty: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'białka dziennie · cel $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Na talerzu $n dni',
      one: 'Na talerzu 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Białko · g/dzień';

  @override
  String get recapFoodGoalDays => 'Cel osiągnięty';

  @override
  String get recapFoodWaterLabel => 'Woda/dzień';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n dni', one: '1 dzień');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Twoje jedzenie miesiąca';

  @override
  String get onbSpeedTitle => 'Niech działa płynnie';

  @override
  String get onbSpeedWhy =>
      'Twój telefon chyba się męczy. Wyłącz to, a wszystko będzie płynniejsze: spróbuj i zobacz podgląd.';

  @override
  String get onbSpeedMotion => 'Animacje';

  @override
  String get onbSpeedBlurHint => 'Matowe szkło za panelami i paskami';

  @override
  String get onbSpeedMotionHint => 'Ekrany i panele, które się wsuwają';

  @override
  String get onbSpeedLater => 'Zmienisz to w każdej chwili w Ustawienia › Ogólne › Wydajność.';

  @override
  String get notifSoundSetting => 'Dźwięki powiadomień';

  @override
  String get notifSoundRowHint => 'Jak brzmi każdy rodzaj przypomnienia';

  @override
  String get notifSoundHint =>
      'Wybierz dźwięk dla każdego rodzaju przypomnienia. Z telefonu otwiera dźwięki telefonu, a na większości telefonów możesz tam dodać własną piosenkę.';

  @override
  String get notifSoundTrain => 'Treningi';

  @override
  String get notifSoundFood => 'Jedzenie, suplementy i post';

  @override
  String get notifSoundOther => 'Zdjęcia i pomiary';

  @override
  String get notifSoundNormal => 'Zwykły';

  @override
  String get notifSoundPhone => 'Z telefonu';

  @override
  String get notifSoundSilent => 'Cichy';

  @override
  String get notifSoundPhoneHint => 'Dotknij, aby posłuchać. Zapisuje się od razu.';

  @override
  String get notifSoundMore => 'Inny plik…';

  @override
  String get notifSoundChange => 'Zmień';

  @override
  String get workoutNoteAdd => 'Przypięta notatka: siedzisko, chwyt, maszyna…';

  @override
  String get autoProgressSetting => 'Automatyczna progresja';

  @override
  String get autoProgressRowHint => 'Co proponuje na następny raz';

  @override
  String get autoProgressOff => 'Wyłączona';

  @override
  String get autoProgressWeight => 'Dodawaj ciężar';

  @override
  String get autoProgressReps => 'Dodawaj powtórzenia';

  @override
  String get autoProgressHint =>
      'Gdy zaczynasz trening, GymMane wpisuje następny krok dla każdego ćwiczenia. Z Dodawaj powtórzenia dodajesz jedno powtórzenie na serię aż do 12, potem rośnie ciężar i wracasz do 8. Każde ćwiczenie nadal możesz dostroić na jego stronie.';

  @override
  String get noteFolders => 'Foldery';

  @override
  String get noteFolderNew => 'Nowy folder';

  @override
  String get noteFolderEdit => 'Edytuj folder';

  @override
  String get noteFolderName => 'Nazwa folderu';

  @override
  String get noteFolderLabel => 'Folder';

  @override
  String get noteFolderNone => 'Bez folderu';

  @override
  String get noteFolderDelete => 'Usunąć folder?';

  @override
  String get noteFolderDeleteBody => 'Notatki zostaną: po prostu wyjdą z folderu.';

  @override
  String get foodArchivedToast => 'Produkt zarchiwizowany';

  @override
  String get planArchivedToast => 'Plan zarchiwizowany';

  @override
  String get suppArchivedToast => 'Suplement zarchiwizowany';

  @override
  String get voiceSetting => 'Głos treningowy';

  @override
  String get voiceSettingHint => 'Zapowiada następną serię i odlicza koniec przerwy głosem telefonu';

  @override
  String get voiceHello => 'Głos włączony';

  @override
  String voiceRest(String time) {
    return 'Przerwa $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Dalej: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps powtórzeń z $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps powtórzeń';
  }

  @override
  String get voiceGo => 'Do dzieła!';

  @override
  String get deloadSetting => 'Tydzień odciążenia';

  @override
  String get deloadOff => 'Nigdy';

  @override
  String deloadEvery(int weeks) {
    return 'Co $weeks tyg.';
  }

  @override
  String get deloadHint =>
      'Co kilka tygodni lżejszy tydzień na regenerację: połowa serii i 10 % mniej ciężaru. Ten tydzień nie liczy się do progresji.';

  @override
  String get deloadRowHint => 'Lekki tydzień co kilka tygodni';

  @override
  String get deloadNow => 'Tydzień odciążenia';

  @override
  String get deloadNowHint => 'Dziś połowa serii i 10 % mniej ciężaru';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Za $weeks tygodnia',
      many: 'Za $weeks tygodni',
      few: 'Za $weeks tygodnie',
      one: 'W przyszłym tygodniu',
      zero: 'W tym tygodniu',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Trenuj normalnie';

  @override
  String get voiceSheetTitle => 'Jak działa głos';

  @override
  String get voicePointRest => 'Gdy odhaczysz serię, mówi ci czas przerwy i co będzie dalej.';

  @override
  String get voicePointCount => 'Odlicza 3, 2, 1 na koniec przerwy i woła cię z powrotem.';

  @override
  String get voicePointPhone => 'Używa głosu twojego telefonu i gra na tle twojej muzyki.';

  @override
  String get voiceTry => 'Wypróbuj głos';

  @override
  String get voiceNoEngine => 'Twój telefon nie ma włączonego syntezatora mowy.';

  @override
  String get voiceNoLang => 'Brakuje głosu dla twojego języka. Pobierz go w ustawieniach głosu w telefonie.';

  @override
  String get voiceOpenSettings => 'Ustawienia głosu';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundy',
      many: '$count sekund',
      few: '$count sekundy',
      one: '1 sekunda',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'i';

  @override
  String get repRecordsTitle => 'Najlepszy ciężar według powtórzeń';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'kapsułki',
      many: 'kapsułek',
      few: 'kapsułki',
      one: 'kapsułka',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'tabletki',
      many: 'tabletek',
      few: 'tabletki',
      one: 'tabletka',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'miarki',
      many: 'miarek',
      few: 'miarki',
      one: 'miarka',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'kropli',
      many: 'kropli',
      few: 'krople',
      one: 'kropla',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'porcji',
      many: 'porcji',
      few: 'porcje',
      one: 'porcja',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'j.m.';

  @override
  String get suppLeft => 'Zostało';

  @override
  String get suppLeftHint => 'Opcjonalnie';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Starczy na $n dnia',
      many: 'Starczy na $n dni',
      few: 'Starczy na $n dni',
      one: 'Starczy na 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia',
      many: '$n dni',
      few: '$n dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Skończyło się';

  @override
  String get lightSession => 'Lekki trening';

  @override
  String get lightSessionHint =>
      'Zapisany w historii i statystykach, ale nie zmienia twoich kolejnych celów.';

  @override
  String get lightSessionNote => 'Nie liczy się do progresji';

  @override
  String get lightSessionOff => 'Wyłącz';

  @override
  String get eachSideRepsHint =>
      'Zapisuj powtórzenia lewej i prawej strony osobno. Progresja idzie za słabszą stroną.';

  @override
  String get repsLeftCol => 'POWT. L';

  @override
  String get repsRightCol => 'POWT. P';

  @override
  String get repsLeftTitle => 'POWTÓRZENIA LEWA';

  @override
  String get repsRightTitle => 'POWTÓRZENIA PRAWA';

  @override
  String sidesReps(int l, int r) {
    return 'L$l P$r';
  }

  @override
  String get progSchemeTitle => 'Progresja ciężaru';

  @override
  String get groupMoveUp => 'Przesuń grupę w górę';

  @override
  String get groupMoveDown => 'Przesuń grupę w dół';

  @override
  String get mealAiRow => 'Zapytaj AI';

  @override
  String get mealAiRowHint => 'Skopiuj prośbę, wklej odpowiedź';

  @override
  String get mealAiTitle => 'Posiłki z AI';

  @override
  String get mealAiSubtitle => 'Działa z każdym chatbotem. Aplikacja zostaje offline.';

  @override
  String get mealAiStepAsk => 'Zapytaj';

  @override
  String get mealAiStepPaste => 'Wklej';

  @override
  String get mealAiWholeDay => 'Cały dzień';

  @override
  String get mealAiTarget => 'Cel';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Zostało ci dziś $kcal i $protein g białka';
  }

  @override
  String get mealAiStyle => 'Twój gust';

  @override
  String get mealAiTagProtein => 'Wysokobiałkowe';

  @override
  String get mealAiTagVeggie => 'Wegetariańskie';

  @override
  String get mealAiTagVegan => 'Wegańskie';

  @override
  String get mealAiTagNoGluten => 'Bez glutenu';

  @override
  String get mealAiTagNoLactose => 'Bez laktozy';

  @override
  String get mealAiTagQuick => 'Szybkie';

  @override
  String get mealAiTagNoCook => 'Bez gotowania';

  @override
  String get mealAiTagCheap => 'Tanie';

  @override
  String get mealAiNotesHint => 'Mam w domu… Nie lubię… alergie…';

  @override
  String get mealAiOptions => 'Opcje';

  @override
  String get mealAiCopy => 'Kopiuj prośbę';

  @override
  String get mealAiCopied => 'Prośba skopiowana';

  @override
  String get mealAiCopiedHint => 'Wklej ją do swojej AI i wróć tu z odpowiedzią';

  @override
  String get mealAiShowText => 'Zobacz prośbę';

  @override
  String get mealAiHideText => 'Ukryj prośbę';

  @override
  String get mealAiPasteHint => 'Wklej tutaj odpowiedź AI';

  @override
  String get mealAiReview => 'Sprawdź odpowiedź';

  @override
  String get mealAiUnreadable => 'Nie znalazłem w tym tekście żadnego produktu';

  @override
  String get mealAiUnreadableHint =>
      'Poproś AI, by wysłała tylko JSON, w jednym bloku kodu, w formacie z prośby.';

  @override
  String get mealAiCopyFix => 'Kopiuj to zdanie';

  @override
  String mealAiOption(int n) {
    return 'Opcja $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Dodaj do: $meal';
  }

  @override
  String get mealAiAddDay => 'Dodaj do dzisiaj';

  @override
  String get mealAiAddPick => 'Dodaj';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dodano $n produktu',
      many: 'Dodano $n produktów',
      few: 'Dodano $n produkty',
      one: 'Dodano 1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Zapisz jako przepis';

  @override
  String get mealAiSavePlan => 'Zapisz jako plan';

  @override
  String get mealAiRecipeSaved => 'Przepis zapisany';

  @override
  String get mealAiPlanSaved => 'Plan zapisany';

  @override
  String get mealAiFlagEstimated => 'Oszacowane przez AI';

  @override
  String get mealAiFlagAdjusted => 'Kalorie poprawione według makr';

  @override
  String get mealAiFlagDoubtful => 'Nie zgadza się, sprawdź';

  @override
  String get mealAiFlagNoValues => 'Brak wartości odżywczych';

  @override
  String get mealAiFlagNoAmount => 'Nie podano ilości';

  @override
  String get mealAiTruncated => 'Odpowiedź wygląda na uciętą. Zachowałem pełne produkty.';

  @override
  String get mealAiAmount => 'Ilość';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Cel $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Włącz co najmniej jeden produkt';

  @override
  String get cholesterolLabel => 'Cholesterol';

  @override
  String get mealAiFlagMatched => 'Taki sam jak zapisany produkt';

  @override
  String get mealAiNotSame => 'To nie to samo';

  @override
  String get homeOrderRow => 'Kolejność sekcji';

  @override
  String get homeOrderHint => 'Przytrzymaj i przeciągnij, by zmienić kolejność na Start.';

  @override
  String get homeOrderFolders => 'Skróty';

  @override
  String get equipNew => 'Nowy';

  @override
  String get equipNewTitle => 'Nowy sprzęt';

  @override
  String get equipNewHint => 'np. Pas do dźwigania';

  @override
  String get homeOrderWeekdays => 'Znaczniki tygodnia';

  @override
  String get repsMaxTitle => 'Powtórzenia do';

  @override
  String get repsRangeHint => 'Przytrzymaj powtórzenia, aby ustawić zakres, np. 8-12.';

  @override
  String get repsRangeClear => 'Usuń zakres';

  @override
  String get noteLinksLabel => 'LINKI';

  @override
  String get noteLinkAdd => 'Dodaj link';

  @override
  String get noteLinkEdit => 'Edytuj link';

  @override
  String get noteLinkNameHint => 'Nazwa';

  @override
  String get noteLinkUrlHint => 'Adres strony';

  @override
  String get noteLinkInvalid => 'Ten adres nie wygląda poprawnie';

  @override
  String get changeRest => 'Przerwa między ćwiczeniami';

  @override
  String get changeRestHint => 'Po ostatniej serii, przed następnym ćwiczeniem';

  @override
  String get notifSuppTake => 'Przyjęte';

  @override
  String get sideRest => 'Przerwa między stronami';

  @override
  String get sideRestHint => 'Ćwiczenia na jedną stronę: pierwszy ✓ kończy jedną stronę';

  @override
  String get gfxCompat => 'Zgodna grafika';

  @override
  String get gfxCompatHint =>
      'Dla telefonów, na których litery wyglądają na zepsute. Rozmycie zostaje, kilka efektów się upraszcza';

  @override
  String get gfxRestartTitle => 'Uruchomić GymMane ponownie?';

  @override
  String get gfxRestartBody =>
      'Zamknie się i otworzy, aby zmienić sposób rysowania ekranu. Nic z tego, co zapisałeś, nie przepadnie.';

  @override
  String get gfxRestart => 'Uruchom ponownie';

  @override
  String get webSynced => 'Zaktualizowano zmianami z innego urządzenia';

  @override
  String get webSyncedPhone => 'Zmiany z telefonu już są';

  @override
  String get webWelcomeBlurb =>
      'Wszystko zostaje na twoim własnym serwerze. Bez konta, bez chmury, nic do zapłacenia.';

  @override
  String get webOwnServer => 'Twój serwer, twoje zasady';

  @override
  String get webOwnServerWhy => 'Bez kont i bez cudzej chmury. Twoje dane są tam, gdzie to uruchomisz.';

  @override
  String get webServerSaved => 'Zapisano na twoim serwerze';

  @override
  String get webServerOffline => 'Brak połączenia z twoim serwerem';

  @override
  String get webServerLocal => 'Zapisano w tej przeglądarce';

  @override
  String get webServerTitle => 'Twój serwer';

  @override
  String webPhoneLast(String date) {
    return 'Ostatnia kopia z telefonu: $date';
  }

  @override
  String get webPhoneNone => 'Jeszcze nie ma kopii z telefonu';

  @override
  String get webPhoneScan => 'Pobierz z telefonu';

  @override
  String get webPhoneExport => 'Wyślij do telefonu';

  @override
  String get webPhoneExportDone => 'Zostawiono we wspólnym folderze. Telefon pobierze to przy synchronizacji';

  @override
  String get webPhoneImported => 'Zmiany z telefonu już są';

  @override
  String get webPhoneNothing => 'Nic nowego z telefonu';

  @override
  String get webPhoneHow =>
      'Włącz w telefonie automatyczną kopię do folderu synchronizowanego przez Syncthing. Serwer i telefon same pobierają nawzajem swoje zmiany, a scalanie nigdy niczego nie usuwa.';

  @override
  String get webPhoneGuide => 'Jak to skonfigurować';

  @override
  String get webSignOut => 'Wyloguj';

  @override
  String get wearSyncTitle => 'Telefon';

  @override
  String get wearSyncNever => 'Jeszcze nie zsynchronizowano';

  @override
  String wearSyncLast(String when) {
    return 'Zsynchronizowano $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningu czeka na wysłanie do telefonu',
      many: '$n treningów czeka na wysłanie do telefonu',
      few: '$n treningi czekają na wysłanie do telefonu',
      one: '1 trening czeka na wysłanie do telefonu',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Synchronizuj teraz';

  @override
  String get wearSyncHow => 'Na telefonie włącz Ustawienia › Zegarek Wear OS i otwórz GymMane na obu.';

  @override
  String get routinesOrder => 'Zmień kolejność planów';

  @override
  String get routinesOrderHint => 'Przeciągnij, aby zmienić kolejność.';

  @override
  String get webPhoneOff => 'Synchronizacja z telefonem jest wyłączona na tym serwerze';

  @override
  String get toolGroupBody => 'Ciało';

  @override
  String get toolNameProtein => 'Białko';

  @override
  String get toolTitleProtein => 'Białko dziennie';

  @override
  String get toolDescProtein => 'Ile białka dziennie';

  @override
  String get toolHintProtein => 'Gramy dziennie, rozłożone na posiłki';

  @override
  String get proteinGoalLabel => 'Cel';

  @override
  String get proteinExplain =>
      'Opiera się na zakresie, co do którego zgadza się większość badań dla osób trenujących: więcej, gdy chudniesz, by zachować mięśnie. Przekroczenie go jest bezpieczne, po prostu niewiele daje.';

  @override
  String get toolNameWater => 'Woda';

  @override
  String get toolTitleWater => 'Woda dziennie';

  @override
  String get toolDescWater => 'Ile pić dziennie';

  @override
  String get toolHintWater => 'Litry dziennie, z jedzeniem';

  @override
  String get waterTrainingLabel => 'Trening dziennie';

  @override
  String get waterExplain =>
      'Około 35 ml na kilogram masy ciała, plus trochę za każdą minutę treningu. W upalne dni pij więcej.';

  @override
  String get autoBackupSync => 'Synchronizuj teraz';

  @override
  String get autoBackupMerged => 'Zmiany z innych urządzeń już są';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Wspólny folder';

  @override
  String get webPhoneFolderHow =>
      'Wybierany przy instalacji serwera. Aby go zmienić, ustaw GYMMANE_SYNC w pliku .env serwera i uruchom go ponownie.';

  @override
  String get webPhoneOffHow =>
      'Aby ją włączyć, usuń GYMMANE_SYNC=off z pliku .env serwera i uruchom go ponownie.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zsynchronizowano $n telefonu',
      many: 'Zsynchronizowano $n telefonów',
      few: 'Zsynchronizowano $n telefony',
      one: 'Zsynchronizowano 1 telefon',
      zero: 'Żaden telefon jeszcze się nie zsynchronizował',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Nie udało się odczytać folderu: $error';
  }

  @override
  String get duplicateExercise => 'Duplikuj';

  @override
  String exerciseCopyName(String name) {
    return '$name (kopia)';
  }

  @override
  String get foodAiRow => 'Fill in with an AI';

  @override
  String get foodAiRowHint => 'From a label, a screenshot or a link';

  @override
  String get foodAiTitle => 'Food with AI';

  @override
  String get foodAiHow =>
      'Copy the request and paste it into any chatbot together with a photo of the nutrition label, a screenshot of the product or a link to it. Then paste its answer here.';

  @override
  String get foodAiCheck => 'The form fills itself in. Check the values against the label before saving.';

  @override
  String get foodAiFill => 'Fill in the food';

  @override
  String get foodAiFilled => 'Food filled in';

  @override
  String get foodAiFilledHint => 'Check the values before saving';

  @override
  String get fastAdd => 'Add a past fast';

  @override
  String get fastAddTitle => 'Add a fast';

  @override
  String get fastEditTitle => 'Edit fast';

  @override
  String get fastStartRow => 'Start';

  @override
  String get fastEndRow => 'End';

  @override
  String get fastEndedAt => 'When did you end it?';

  @override
  String fastLasted(String time) {
    return 'Lasted $time';
  }

  @override
  String get fastErrFuture => 'The end can\'t be later than now';

  @override
  String get fastErrOrder => 'The end has to come after the start';

  @override
  String get fastErrShort => 'A fast lasts at least 10 minutes';

  @override
  String get fastErrOverlap => 'It overlaps another fast';

  @override
  String get fastSaved => 'Fast saved';

  @override
  String get fastAdjust => 'Adjust';

  @override
  String get keepCounting => 'Licz dalej';

  @override
  String get keepCountingHint => 'Pika przy twoim czasie i liczy dalej, aż zatrzymasz';

  @override
  String get holdOvertime => 'Dodatkowy czas';

  @override
  String get pairSetting => 'Para hantli';

  @override
  String get pairSettingHint => 'Zapisuj ciężar jednej. Objętość liczy obie.';

  @override
  String get helpCommon => 'Częste pytania';

  @override
  String get helpQuestions => 'Pytania';

  @override
  String get helpNoResults => 'Nic nie pasuje. Spróbuj innego słowa';

  @override
  String get helpLbQ => 'Czy mogę używać lb tylko w jednym ćwiczeniu?';

  @override
  String helpLbA(String option) {
    return 'Tak. W trakcie treningu otwórz menu ⋯ ćwiczenia i wybierz „$option”.';
  }

  @override
  String get helpSupersetQ => 'Jak zrobić superserię?';

  @override
  String get helpSupersetA => 'W edytorze planu dotknij łącznika między dwoma ćwiczeniami, aby je połączyć.';

  @override
  String get helpRangeQ => 'Jak ustawić zakres powtórzeń, np. 8-12?';

  @override
  String get helpRangeA => 'W edytorze planu przytrzymaj powtórzenia.';

  @override
  String get helpRestQ => 'Czy każde ćwiczenie może mieć własną przerwę?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Tak: otwórz ćwiczenie › $settings › $rest. Domyślna przerwa jest w Ustawieniach › $section.';
  }

  @override
  String get helpSidesQ => 'Jak zapisywać lewą i prawą stronę osobno?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Otwórz ćwiczenie › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Hantle: zapisuję jedną czy obie?';

  @override
  String helpPairA(String pair) {
    return 'Jedną. Włącz „$pair” w ustawieniach ćwiczenia, a objętość policzy obie.';
  }

  @override
  String get helpKeepQ => 'Czy seria na czas może trwać dłużej?';

  @override
  String helpKeepA(String keep) {
    return 'Tak: włącz „$keep” w ustawieniach ćwiczenia. Pika przy twoim czasie i liczy dalej, aż zatrzymasz.';
  }

  @override
  String get helpDayOffQ => 'Jak oznaczyć dzień odpoczynku, choroby lub podróży?';

  @override
  String get helpDayOffA =>
      'Na ekranie głównym przytrzymaj dzień w swoim tygodniu. Seria i przypomnienie go pominą.';

  @override
  String get helpImportQ => 'Czy mogę przenieść treningi z Hevy, Strong lub innej aplikacji?';

  @override
  String helpImportA(String section, String row) {
    return 'Tak: Ustawienia › $section › $row. Czyta też FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur i Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Jak przenieść dane na nowy telefon?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Wyeksportuj kopię w Ustawieniach › $section i otwórz ją na nowym telefonie przez „$import”.';
  }

  @override
  String get helpSlowQ => 'Aplikacja działa wolno na moim telefonie';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Ustawienia › $section › $perf › $lite. Wyłącza rozmycie, najcięższą część.';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or turn on Settings › $section › $row so only your weekly goal counts.';
  }

  @override
  String get helpPlatesQ => 'Ile talerzy założyć na sztangę?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Użyj „$tool” w Narzędziach. Talerze i sztangę twojej siłowni ustawisz w „$places”.';
  }

  @override
  String get helpRaceQ => 'Jak porównać się z ostatnim treningiem?';

  @override
  String helpRaceA(String race) {
    return 'W trakcie treningu dotknij pigułki u góry: „$race”.';
  }

  @override
  String get helpFastQ => 'Zapomniałem zakończyć post';

  @override
  String helpFastA(String adjust) {
    return 'Zakończ go i dotknij „$adjust” w powiadomieniu albo dotknij postu w arkuszu postu, aby zmienić godziny.';
  }

  @override
  String get helpGo => 'Pokaż';

  @override
  String get helpHomeOrderQ => 'Czy mogę zmienić kolejność ekranu głównego?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Tak: Ustawienia › $section › „$row”. Przytrzymaj i przeciągaj sekcje albo wyłącz te, których nie używasz.';
  }

  @override
  String get helpCustomQ => 'Czy mogę stworzyć własne ćwiczenie?';

  @override
  String helpCustomA(String button) {
    return 'Tak: w Ćwiczeniach dotknij „$button”. Wybierasz nazwę, mięśnie i sprzęt, a działa jak każde inne.';
  }

  @override
  String get helpWarmupQ => 'Czy aplikacja może dodać serie rozgrzewkowe?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Tak: otwórz ćwiczenie › $settings › „$warm”. Żeby policzyć je ręcznie, użyj „$tool” w Narzędziach.';
  }

  @override
  String get helpPassQ => 'Czy mogę trzymać kartę siłowni w aplikacji?';

  @override
  String helpPassA(String row, String section) {
    return 'Tak: „$row” w Ustawieniach › $section. Pokazuje kod kreskowy lub QR do zeskanowania przy wejściu.';
  }

  @override
  String get helpStepsQ => 'Dlaczego nie widzę swoich kroków?';

  @override
  String helpStepsA(String row, String section) {
    return 'Kroki pochodzą z Health Connect, który jest w Androidzie 14 i nowszych. Na starszych telefonach go nie ma. Jeśli go masz, włącz „$row” w Ustawieniach › $section.';
  }

  @override
  String get helpNfcQ => 'Czy mogę zacząć trening, przykładając telefon?';

  @override
  String helpNfcA(String row, String section) {
    return 'Tak, z naklejką NFC: „$row” w Ustawieniach › $section. Przyklej ją na siłowni, a dotknięcie otworzy dzisiejszy trening.';
  }

  @override
  String get helpCleanQ => 'Jak uprościć ekran Odżywiania?';

  @override
  String helpCleanA(String button) {
    return 'W Odżywianiu dotknij przycisku z suwakami u góry („$button”) i wyłącz to, czego nie śledzisz.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Pracują też $muscles';
  }

  @override
  String get wearSyncAllow => 'Zezwól na Bluetooth';

  @override
  String get wearSyncSearching => 'Szukam telefonu…';

  @override
  String get wearSyncNotFound => 'Nie znaleziono telefonu';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth jest wyłączony';

  @override
  String get watchRow => 'Zegarek Wear OS';

  @override
  String get watchTitle => 'Zegarek Wear OS';

  @override
  String get watchSubtitle => 'Plany na nadgarstku, treningi z powrotem w telefonie';

  @override
  String get watchPoint1 => 'Zainstaluj GymMane na zegarku';

  @override
  String get watchPoint1Body =>
      'To ta sama aplikacja co w telefonie. Dotknij, aby zobaczyć instrukcję instalacji.';

  @override
  String get watchPoint2 => 'Otwórz GymMane na obu';

  @override
  String get watchPoint2Body =>
      'Synchronizują się same przez Bluetooth, który już łączy telefon i zegarek. Bez internetu.';

  @override
  String get watchPoint3 => 'Trenuj z zegarkiem';

  @override
  String get watchPoint3Body => 'To, co robisz na zegarku, trafia do telefonu, gdy oba znów będą otwarte.';

  @override
  String get watchUse => 'Synchronizuj z zegarkiem';

  @override
  String get watchUseHint => 'Tylko jeśli masz zegarek. Poprosi o dostęp do Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Włącz Bluetooth';

  @override
  String get watchSyncNow => 'Synchronizuj teraz';

  @override
  String get watchSearching => 'Szukam zegarka…';

  @override
  String get watchSearchingHint => 'Otwórz GymMane na zegarku, jeśli jeszcze nie jest otwarte.';

  @override
  String get watchBluetoothOff => 'Bluetooth jest wyłączony.';

  @override
  String get watchNotFound => 'Nie znaleziono zegarka. Otwórz na nim GymMane i spróbuj ponownie.';

  @override
  String get watchNever => 'Jeszcze nie zsynchronizowano.';

  @override
  String watchLast(String when) {
    return 'Zsynchronizowano $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Zsynchronizowano z $name $when.';
  }

  @override
  String get watchTip =>
      'Beta: jeszcze nie sprawdzone na każdym zegarku. Jeśli nie działa, napisz na GitHubie.';

  @override
  String get mineralsTracker => 'Iron and potassium';

  @override
  String get ironLabel => 'Iron';

  @override
  String get potassiumLabel => 'Potassium';

  @override
  String mineralsCoverage(int known, int total) {
    return '$known of $total foods today have iron and potassium';
  }

  @override
  String get mineralsHint =>
      'Few foods in the list come with iron and potassium, so the total only counts the ones that do. Add them to your own foods or with the AI.';

  @override
  String get qsRow => 'Kafelki w szybkich ustawieniach';

  @override
  String get qsRowHint => 'Dzisiejszy trening albo karnet, z górnego panelu';

  @override
  String get qsTitle => 'Kafelki w szybkich ustawieniach';

  @override
  String get qsSubtitle => 'Rozwiń szybkie ustawienia i wejdź jednym dotknięciem, bez szukania aplikacji';

  @override
  String get qsToday => 'Dzisiejszy trening';

  @override
  String get qsTodayHint => 'Jak naklejka NFC: otwiera to, co masz dziś zaplanowane';

  @override
  String get qsPass => 'Karnet na siłownię';

  @override
  String qsPassHint(String name) {
    return 'Otwiera $name, żeby zeskanować go przy wejściu';
  }

  @override
  String get qsPassNone => 'Najpierw dodaj karnet na siłownię';

  @override
  String get qsRest => 'Dzień odpoczynku';

  @override
  String get qsAdd => 'Dodaj';

  @override
  String get qsAdded => 'Dodano';

  @override
  String get qsManual => 'Rozwiń szybkie ustawienia, dotknij ołówka i przeciągnij kafelek GymMane do swoich.';

  @override
  String get qsPassUse => 'Otwieraj z szybkich ustawień';

  @override
  String get qsPassUseHint => 'Kafelek w szybkich ustawieniach otwiera ten karnet';

  @override
  String get measureAbdomen => 'Brzuch';

  @override
  String get bfNeckBelow => 'Szyja (pod jabłkiem Adama)';

  @override
  String get bfAbdomen => 'Brzuch (na wysokości pępka)';

  @override
  String get bfWaistNarrow => 'Talia (najwęższe miejsce)';

  @override
  String get bfHipWide => 'Biodra (najszersze miejsce)';

  @override
  String get measureBp => 'Ciśnienie krwi';

  @override
  String get measureLeft => 'Lewa';

  @override
  String get measureRight => 'Prawa';

  @override
  String get measureLeftShort => 'L';

  @override
  String get measureRightShort => 'P';

  @override
  String get measureOneValue => 'Jedna wartość';

  @override
  String get measureNoteHint => 'Notatka (opcjonalnie)';

  @override
  String get bpHigh => 'Skurczowe';

  @override
  String get bpLow => 'Rozkurczowe';

  @override
  String get bpPulse => 'Tętno';

  @override
  String get bpPulseAdd => '+ Tętno';

  @override
  String get autoHold => 'Łącz serie na czas';

  @override
  String get autoHoldHint => 'Po przerwie następna seria na czas startuje sama';

  @override
  String get recoveryTitle => 'Regeneracja';

  @override
  String get recoverySettingHint => 'Sauna, zimno i oddech, osobno od treningu siłowego';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Zimna kąpiel';

  @override
  String get recoveryKindContrast => 'Kontrast';

  @override
  String get recoveryKindBreath => 'Oddech';

  @override
  String get recoveryDescSauna => 'Czas, temperatura i rundy';

  @override
  String get recoveryDescCold => 'Lodowa kąpiel lub zimny prysznic';

  @override
  String get recoveryDescContrast => 'Ciepło i zimno, runda po rundzie';

  @override
  String get recoveryDescBreath => 'Prowadzony, żeby wszystko zwolnić';

  @override
  String get recoveryThisWeek => 'W tym tygodniu';

  @override
  String get recoveryHeat => 'Ciepło';

  @override
  String get recoveryCold => 'Zimno';

  @override
  String get recoveryLog => 'Zapisz';

  @override
  String get recoveryRecent => 'Ostatnie';

  @override
  String get recoveryEmpty =>
      'Jeszcze nic. Zapisz saunę, zimną kąpiel albo kilka minut oddechu: zostaje osobno od twoich treningów.';

  @override
  String get recoveryMinutes => 'Minuty';

  @override
  String get recoveryTemp => 'Temperatura';

  @override
  String get recoveryRounds => 'Rundy';

  @override
  String get recoveryAdd => 'Dodaj';

  @override
  String get recoveryNoteHint => 'Jak było? (opcjonalnie)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'Mierz czas';

  @override
  String get recoveryTimerStop => 'Stop';

  @override
  String get recoveryDeleteTitle => 'Usunąć ten wpis?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rund',
      few: '$n rundy',
      one: '1 runda',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min min w tym tygodniu';
  }

  @override
  String get breathIn => 'Wdech';

  @override
  String get breathHold => 'Zatrzymaj';

  @override
  String get breathOut => 'Wydech';

  @override
  String get breathRest => 'Przerwa';

  @override
  String get breathBox => 'Kwadratowy';

  @override
  String get breathRelax => 'Relaks';

  @override
  String get breathEven => 'Równy';

  @override
  String get breathStart => 'Start';

  @override
  String get breathAgain => 'Jeszcze raz';

  @override
  String get breathDone => 'Gotowe';

  @override
  String get mealAiNoData => 'The AI answered in words, with no data';

  @override
  String get mealAiNoDataHint =>
      'Paste the whole request again. Some assistants refuse when they can’t see the photo or the meal isn’t clear: describe it in one sentence.';

  @override
  String get mealAiCutOff => 'The answer got cut off';

  @override
  String get mealAiCutOffHint => 'Ask it to send the rest, or to answer with fewer foods.';

  @override
  String get recoveryGoal => 'Cel';

  @override
  String get recoveryRest => 'Przerwa';

  @override
  String get recoveryStart => 'Włącz minutnik';

  @override
  String get recoveryJustLog => 'Zapisz bez minutnika';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Runda $n z $total';
  }

  @override
  String get recoveryPause => 'Pauza';

  @override
  String get recoveryResume => 'Wznów';

  @override
  String get recoveryNext => 'Dalej';

  @override
  String get recoveryFinish => 'Zakończ';

  @override
  String get recoveryOvertime => 'Dodatkowo';

  @override
  String get recoveryFeel => 'Jak było?';

  @override
  String get recoveryFeelLow => 'Gorzej';

  @override
  String get recoveryFeelHigh => 'Lepiej';

  @override
  String get recoveryGoalHeat => 'Cel ciepła (minuty w tygodniu)';

  @override
  String get recoveryGoalCold => 'Cel zimna (minuty w tygodniu)';

  @override
  String recoveryOfGoal(int min) {
    return 'z $min min w tym tygodniu';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Najdłuższe zimno: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Najdłuższe zatrzymanie: $time';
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
  String get recoveryMobility => 'Mobilność i rozciąganie';

  @override
  String get recoveryMobilityHint => 'Otwórz rozciąganie w bibliotece';

  @override
  String get recoveryTipTitle => 'Zanim zaczniesz';

  @override
  String get recoveryTipBody =>
      'Pij wodę, wyjdź, jeśli kręci ci się w głowie, i nigdy nie rób intensywnego zimna sam. Jeśli masz problemy z sercem lub ciśnieniem, najpierw zapytaj lekarza.';

  @override
  String get recoveryTipOk => 'Rozumiem';

  @override
  String get breathRetention => 'Retencja';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths głębokich oddechów, potem wydech i zatrzymaj tak długo, jak jest komfortowo. $rounds rund.';
  }

  @override
  String get breathRetentionSafe => 'Siedząc lub leżąc, nigdy w wodzie ani za kierownicą.';

  @override
  String get breathFast => 'Oddychaj głęboko';

  @override
  String get breathHoldOut => 'Wydech i zatrzymaj';

  @override
  String get breathRelease => 'Oddychaj';

  @override
  String get breathRecover => 'Wdech i zatrzymaj';

  @override
  String get bodyLoadSetting => 'Licz masę ciała';

  @override
  String get bodyLoadSettingHint =>
      'Objętość używa twojej wagi z tego dnia plus dodatkowego ciężaru (minus pomoc w ćwiczeniach wspomaganych). Rekordy dalej używają dodatkowego ciężaru.';

  @override
  String get lengthUnitsLabel => 'Wymiary ciała';

  @override
  String get workoutFullView => 'Pełny widok';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Blok $n z $total';
  }

  @override
  String get routineAddAgain => 'Dodaj ponownie';

  @override
  String get routineAddAgainHint => 'Zrób to jeszcze raz później w tym treningu, z własnymi seriami';

  @override
  String get routineAddedAgain => 'Dodano ponownie na końcu';

  @override
  String get routineAddedAgainHint => 'Przeciągnij tam, gdzie je robisz';

  @override
  String get restGlowSetting => 'Światło na koniec przerwy';

  @override
  String get restGlowHint =>
      'Krawędzie ekranu świecą, gdy przerwa się kończy, żebyś to zauważył nawet bez dźwięku';

  @override
  String bodyweightRatio(String x) {
    return 'Twoje szacowane 1RM to $x× twojej masy ciała';
  }

  @override
  String get healthAddReading => 'Dodaj pomiar';

  @override
  String get healthFromYours => 'Z Health Connect i twoich pomiarów · ostatnie 30 dni';

  @override
  String get reportKindSummary => 'Podsumowanie';

  @override
  String get reportKindSummaryHint => 'Okres w skrócie: sumy, rekordy i średnie';

  @override
  String get reportKindTraining => 'Trening';

  @override
  String get reportKindTrainingHint => 'Dla trenera: każdy trening z seriami, RPE i notatkami';

  @override
  String get reportKindNutrition => 'Odżywianie';

  @override
  String get reportKindNutritionHint => 'Dla dietetyka: cele, sumy dzienne i każdy posiłek';

  @override
  String get reportKindFull => 'Wszystko';

  @override
  String get reportKindFullHint => 'Trening, odżywianie, ciało i zdrowie, dzień po dniu';

  @override
  String get reportKindFullNoFoodHint => 'Trening, ciało i zdrowie, dzień po dniu';

  @override
  String get reportKickerTraining => 'SZCZEGÓŁOWY RAPORT TRENINGOWY';

  @override
  String get reportKickerNutrition => 'RAPORT ODŻYWIANIA';

  @override
  String get reportKickerFull => 'PEŁNY RAPORT';

  @override
  String get reportWorkoutLog => 'Dziennik treningów';

  @override
  String get reportFoodLog => 'Dziennik posiłków';

  @override
  String get reportDayByDay => 'Dzień po dniu';

  @override
  String get reportGoalsLabel => 'Cel dzienny';

  @override
  String get reportGoalsRest => 'Cel w dni odpoczynku';

  @override
  String get reportKcalOnTarget => 'Dni w granicach 10 % celu kalorii';

  @override
  String get reportProteinMet => 'Dni z osiągniętym celem białka';

  @override
  String get reportDailyTotals => 'Sumy dzienne';

  @override
  String get reportDateCol => 'DATA';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pomiarów',
      few: '$n pomiary',
      one: '1 pomiar',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Zdrowie · średnia dzienna';

  @override
  String get reportBodyHealth => 'Ciało i zdrowie';

  @override
  String get reportCopyMarkdown => 'Kopiuj jako Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Szczegółowe raporty obejmują do $n dni, kończąc na ostatnim wybranym dniu.';
  }

  @override
  String get nutritionCopyDay => 'Kopiuj dzień';

  @override
  String get nutritionCopyFood => 'Tylko jedzenie';

  @override
  String get nutritionCopyFoodHint => 'Posiłki, produkty, kalorie i makro';

  @override
  String get nutritionCopyAll => 'Cały dzień';

  @override
  String get nutritionCopyAllHint => 'Także trening, waga i dane zdrowotne';

  @override
  String get routineGroupHint => 'Grupa to folder do porządkowania planów. Ćwiczenia zostają w planie.';

  @override
  String get ramadanSuhoor => 'Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanMode => 'Ramadan mode';

  @override
  String get ramadanModeHint =>
      'Fast from suhoor to iftar every day, count your fasts and the days to make up. Breakfast and dinner become Suhoor and Iftar.';

  @override
  String get ramadanTimesHint => 'Use your city\'s times and adjust them every few days.';

  @override
  String ramadanDay(int n) {
    return 'Ramadan · day $n';
  }

  @override
  String get ramadanUntilIftar => 'Until iftar';

  @override
  String get ramadanEatWindow => 'You can eat';

  @override
  String ramadanIftarAt(String time) {
    return 'Iftar at $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Suhoor until $time';
  }

  @override
  String get ramadanSkippedToday => 'Not fasting today';

  @override
  String get ramadanSkippedHint => 'It counts as a day to make up';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n fasts', one: '1 fast');
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n to make up';
  }

  @override
  String get ramadanSkip => 'Not fasting today';

  @override
  String get ramadanSkipUndo => 'Fasting today';

  @override
  String get ramadanRestart => 'Start a new Ramadan';

  @override
  String get ramadanRestartBody => 'Your fasts and days to make up go back to zero.';

  @override
  String get trendFullView => 'Pełny widok';

  @override
  String get trendTop => 'Najcięższa seria';

  @override
  String get trendTopAssisted => 'Najmniejsza pomoc';

  @override
  String get trendReps => 'Najwięcej powtórzeń';

  @override
  String get trendVolume => 'Objętość';

  @override
  String get trendTotalReps => 'Powtórzenia łącznie';

  @override
  String get trendSlope => 'Trend';

  @override
  String get trendFlat => 'Stabilnie';

  @override
  String trendUpMonth(String v) {
    return 'Około $v więcej na miesiąc';
  }

  @override
  String trendDownMonth(String v) {
    return 'Około $v mniej na miesiąc';
  }

  @override
  String trendUpWeek(String v) {
    return 'Około $v więcej na tydzień';
  }

  @override
  String trendDownWeek(String v) {
    return 'Około $v mniej na tydzień';
  }

  @override
  String get trendFlatLine => 'Stabilnie w tym okresie';

  @override
  String trendPerMonth(String v) {
    return '$v/mies.';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/tydz.';
  }

  @override
  String get trendLineHint =>
      'Przerywana linia to twój trend. Przeciągnij po wykresie, żeby zobaczyć każdy dzień.';

  @override
  String get trendNeedMore => 'Zapisz to jeszcze kilka razy w tym okresie, żeby zobaczyć trend.';

  @override
  String get muscleGoalsHint =>
      'Ile ciężkich serii chcesz na każdy mięsień. Wybierz poziom dla wszystkich, potem dopasuj pojedyncze mięśnie.';

  @override
  String get muscleGoalsAll => 'Wszystkie mięśnie';

  @override
  String get muscleLevelKeep => 'Utrzymanie';

  @override
  String get muscleLevelLight => 'Lekki';

  @override
  String get muscleLevelStandard => 'Standard';

  @override
  String get muscleLevelHigh => 'Wysoki';

  @override
  String get muscleLevelMax => 'Bardzo wysoki';

  @override
  String get muscleGoalsWeek => 'Na tydzień';

  @override
  String get muscleGoalsMonth => 'Na miesiąc';

  @override
  String get muscleGoalOff => 'Nie trenuję';

  @override
  String get muscleGoalReset => 'Jak wszystkie';

  @override
  String get muscleGoalsEdit => 'Cele';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done z $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n z $total mięśni w celu';
  }

  @override
  String get addMusclesWidget => 'Dodaj widżet serii na mięsień';

  @override
  String get widgetHintMuscles => 'Twoje serie z tego tygodnia na każdy mięsień, jako lista';

  @override
  String get bodyShareSetting => 'Część masy ciała';

  @override
  String get bodyShareHint => 'Ile swojej wagi przenosisz. Pompki około 65 %, podciąganie i przysiady 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Twoja wartość · stuknij, by wrócić do $percent %';
  }

  @override
  String get recoveryAdjust => 'Dostosuj';

  @override
  String get recoverySpeedTitle => 'Twoja regeneracja';

  @override
  String get recoverySpeedHint => 'Jeśli mapa mówi, że mięsień jest gotowy, a nadal boli, wybierz Wolna.';

  @override
  String get recoverySpeedLabel => 'Jak szybko się regenerujesz';

  @override
  String get recoverySpeedFast => 'Szybka';

  @override
  String get recoverySpeedNormal => 'Normalna';

  @override
  String get recoverySpeedSlow => 'Wolna';

  @override
  String get recoveryHowItWorks =>
      'Liczy każdą serię z jej powtórzeniami, to, jak ciężka była dla ciebie (w porównaniu z twoim najlepszym wynikiem w tym ćwiczeniu), i zapisany wysiłek: seria do upadku męczy bardziej niż z 3 powtórzeniami w zapasie, a długi trening dłużej mija.';

  @override
  String get trendChange => 'Zmiana w okresie';

  @override
  String get trendCount => 'Wpisy';

  @override
  String get trendLow => 'Najniższy';

  @override
  String get dayTapHint => 'Stuknij ćwiczenie lub czas, żeby je poprawić.';

  @override
  String get forgotEndTitle => 'Zapomniałeś zakończyć?';

  @override
  String forgotEndBody(String time) {
    return 'Twoja ostatnia seria była o $time. Jeśli tam skończyłeś, zakończ trening o tej godzinie, żeby czas trwania się zgadzał.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Zakończ o $time';
  }

  @override
  String get suppProgressTitle => 'Supplement streak';

  @override
  String get suppProgressAll => 'All supplements';

  @override
  String get suppStreakNow => 'Streak';

  @override
  String get suppStreakBest => 'Best streak';

  @override
  String get suppThisMonth => 'This month';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'All taken';

  @override
  String get suppLegendSome => 'Some';

  @override
  String get suppLegendNone => 'Missed';

  @override
  String get suppEachOne => 'Each one, last 30 days';

  @override
  String get suppSince => 'Taking it since';

  @override
  String get suppTotalTakes => 'Times taken';

  @override
  String get suppLast30 => 'Last 30 days';

  @override
  String get suppNotDueYet => 'Nothing due yet';

  @override
  String get scanRow => 'Scan a barcode';

  @override
  String get scanRowHint => 'With GymMane Scanner';

  @override
  String get scannerTitle => 'GymMane Scanner';

  @override
  String get scannerKicker => 'Community app · not part of GymMane';

  @override
  String get scannerBody => 'Scan a barcode and it sends you the food, ready to check.';

  @override
  String get scannerBody2 => 'It looks products up online, so it lives in its own app.';

  @override
  String get scannerGet => 'Get GymMane Scanner';

  @override
  String get routeDistanceCaps => 'DISTANCE';

  @override
  String get routeSplits => 'Splits';

  @override
  String get routePaceCaps => 'PACE';

  @override
  String get routeLabel => 'Route';

  @override
  String get routeMoving => 'Moving time';

  @override
  String get routeClimb => 'Elevation gain';

  @override
  String get routeHeart => 'Avg heart rate';

  @override
  String get routeSpeed => 'Avg speed';

  @override
  String get routeEnergy => 'Calories';

  @override
  String get routeBpm => 'bpm';

  @override
  String get routeLook => 'Route style';

  @override
  String get routeLookNormal => 'Normal';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'Line color';

  @override
  String get importRoute => 'Import a route';

  @override
  String get importRouteHint => 'GPX or FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'No route in that file';

  @override
  String get routeAlreadyHere => 'Those routes were already here';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routes added',
      one: 'Route added',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'Add the route';

  @override
  String get routeAddHint => 'GPX or FIT from your watch, Strava or Komoot';

  @override
  String get useRuler => 'Use the ruler';

  @override
  String get aiSetting => 'Features with AI';

  @override
  String get importPasteHintNoAi => 'Paste a routine here: one shared from GymMane, JSON or CSV.';

  @override
  String get momentAddNote => 'Add a note';

  @override
  String get momentNoteTitle => 'Photo note';

  @override
  String get momentNoteHint => 'Pump, lighting, time of day…';

  @override
  String get saveChangesPickBody =>
      'Pick the changes to keep. Next time you start the routine, it will have them.';

  @override
  String get stretchStartNow => 'Start now';

  @override
  String get stretchStartHint => 'A session with just this stretch, to log it';

  @override
  String get stretchAddToSession => 'Add to the workout';

  @override
  String get stretchAddHint => 'It goes into the workout you have open';

  @override
  String get hevyPasteRow => 'Paste a workout from Hevy';

  @override
  String get hevyPasteHint =>
      'In Hevy, share the workout as text, copy it and paste it here. Exercises are matched to the library by name.';

  @override
  String get hevyPasteNothing => 'No sets in this text yet.';

  @override
  String get hevyImport => 'Add to history';

  @override
  String get routesBeta => 'Routes';

  @override
  String get routesBetaHint => 'Runs, rides and hikes from GPX or FIT files';

  @override
  String get routesEmpty =>
      'Import a run, ride or hike from Strava, Garmin, Komoot or your watch (GPX or FIT) and it shows up here with its map, splits and bests.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n routes', one: '1 route');
    return '$_temp0 this month · $distance';
  }

  @override
  String get routeBestsCaps => 'BESTS';

  @override
  String get routeRecord => 'Record';

  @override
  String get routeLongest => 'Longest';

  @override
  String routeYourBest(String time) {
    return 'Your best $time';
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
  String get widgetGlassSetting => 'See-through background';

  @override
  String get widgetGlassHint =>
      'Lets your wallpaper show behind the widgets. On Samsung with One UI 7 or later it shows blurred.';

  @override
  String get widgetOpacity => 'Opacity';

  @override
  String get saveToMyFoods => 'Save to My foods';

  @override
  String get savedToMyFoods => 'Saved to My foods';

  @override
  String get feelTitle => 'How did it go?';

  @override
  String get feelStars => 'Rating';

  @override
  String get feelStrain => 'Effort';

  @override
  String get strainLevel1 => 'Easy';

  @override
  String get strainLevel2 => 'Comfortable';

  @override
  String get strainLevel3 => 'Hard';

  @override
  String get strainLevel4 => 'Very hard';

  @override
  String get strainLevel5 => 'All out';

  @override
  String get stickerAdd => 'Add another';

  @override
  String get inYourRoutines => 'In your routines';

  @override
  String get progEffortCap => 'Max effort';

  @override
  String nextTough(String cap) {
    return 'same weight: last time went past $cap';
  }

  @override
  String get colorPickTitle => 'Your colour';

  @override
  String get colorPickUse => 'Use this colour';

  @override
  String get tplCalisPush => '5-level bodyweight push progression from negatives to one-arm push-ups';

  @override
  String get tplCalisPull => 'Warm-up plus 5 levels from rows and hangs to strict pull-ups';

  @override
  String get tplCalisSquat => 'Warm-up plus 5 levels from deep squats to unassisted pistol squats';

  @override
  String get holdToFinish => 'Hold to finish';

  @override
  String get arrangeAction => 'Arrange';

  @override
  String get arrangeTitle => 'Arrange this routine';

  @override
  String get arrangeSpread => 'Spread the muscles';

  @override
  String get arrangeSpreadHint => 'Reorders so the same muscle doesn\'t come twice in a row';

  @override
  String get arrangePair => 'Make supersets';

  @override
  String get arrangePairHint => 'Links back-to-back exercises that share no muscle';

  @override
  String get arrangeSpreadDone => 'Routine reordered';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n supersets made',
      one: '1 superset made',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'Already in good order';

  @override
  String get wearHeartLive => 'Heart rate during workouts';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n readings',
      one: '1 reading',
      zero: 'No readings yet',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'Normal';

  @override
  String get bpElevated => 'Elevated';

  @override
  String get bpStage1 => 'High · stage 1';

  @override
  String get bpStage2 => 'High · stage 2';

  @override
  String get bpCrisis => 'Very high';

  @override
  String get bpInNormal => 'Normal readings';

  @override
  String bpShare(int a, int b) {
    return '$a of $b';
  }

  @override
  String get bpAvgPulse => 'Average pulse';

  @override
  String get bpGuide => 'Categories follow the AHA guide: normal is under 120/80.';

  @override
  String get bpEmpty =>
      'Log your blood pressure and you\'ll see it here: the latest reading, how it changes and every entry.';

  @override
  String get bpDeleteTitle => 'Delete this reading?';

  @override
  String get historyAsRoutine => 'Save as a routine';

  @override
  String get historyAllWarmup => 'Mark all as warm-up';

  @override
  String get historyUnmarkWarmup => 'Undo warm-up';

  @override
  String get openExerciseSettings => 'Exercise settings';

  @override
  String get suppOrderTitle => 'Order supplements';

  @override
  String get suppOrderHint => 'Drag them into the order you take them.';

  @override
  String get suppOrderByTime => 'Sort by time';

  @override
  String suppHistoryTitle(String date) {
    return 'Taken every day since $date?';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ticks the $count days it was due, so your stats start with your history.',
      one: 'Ticks the 1 day it was due, so your stats start with your history.',
    );
    return '$_temp0 You can untick any day later.';
  }

  @override
  String get suppHistoryYes => 'Tick them';

  @override
  String get suppHistoryNo => 'Start empty';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ticked',
      one: '1 day ticked',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'Save your meals';

  @override
  String get hcFoodWriteHint =>
      'Each food you log goes to Health Connect with its calories and nutrients, so other apps count it too. Also sends the last 30 days.';

  @override
  String get monthlyAvgTitle => 'Monthly average';

  @override
  String get yearlyAvgTitle => 'Yearly average';

  @override
  String get weightDeleteTitle => 'Delete this weigh-in?';

  @override
  String get filterPinHint => 'Hold a filter to pin it to the bar';

  @override
  String get filterUnpinned => 'Unpinned from the bar';

  @override
  String get voicePointStart =>
      'When you start, it tells you the first set. If you don\'t rest, it tells you the next one right away.';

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
