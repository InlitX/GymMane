// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get languageName => 'Nederlands';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% t.o.v. vorige maand';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Niveau $level · $streak';
  }

  @override
  String get save => 'OPSLAAN';

  @override
  String get cancel => 'Annuleren';

  @override
  String get cancelCaps => 'ANNULEREN';

  @override
  String get deleteCaps => 'VERWIJDEREN';

  @override
  String get done => 'KLAAR';

  @override
  String get set => 'Instellen';

  @override
  String get home => 'START';

  @override
  String get progress => 'VOORTGANG';

  @override
  String get exercises => 'OEFENINGEN';

  @override
  String get settings => 'INSTELLINGEN';

  @override
  String get today => 'VANDAAG';

  @override
  String get thisWeek => 'DEZE WEEK';

  @override
  String get recommended => 'AANBEVOLEN';

  @override
  String get goal => 'DOEL';

  @override
  String get volume => 'VOLUME';

  @override
  String get setsToday => 'SETS VANDAAG';

  @override
  String get prs => 'RECORDS';

  @override
  String get todaysFocus => 'FOCUS VAN VANDAAG';

  @override
  String get todaysRoutine => 'ROUTINE VAN VANDAAG';

  @override
  String get startWorkout => 'TRAINING STARTEN';

  @override
  String get routines => 'ROUTINES';

  @override
  String get tools => 'TOOLS';

  @override
  String get firstSessionHint => 'Kies je spieren en log je eerste training';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n oefeningen',
      one: '$n oefening',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'PUSH-DAG';

  @override
  String get pullDay => 'PULL-DAG';

  @override
  String get legDay => 'BENEN';

  @override
  String get pushFocus => 'Borst · Schouders · Triceps';

  @override
  String get pullFocus => 'Rug · Biceps · Trapezius';

  @override
  String get legFocus => 'Quadriceps · Hamstrings · Bilspieren';

  @override
  String get train => 'TRAINEN';

  @override
  String get step1 => 'STAP 1 VAN 2';

  @override
  String get step2 => 'STAP 2 VAN 2';

  @override
  String get chooseFocus => 'KIES JE FOCUS';

  @override
  String get buildSession => 'STEL JE TRAINING SAMEN';

  @override
  String get tapMuscles =>
      'Tik op de spieren die je wilt trainen, voor en achter.';

  @override
  String get continueBtn => 'DOORGAAN';

  @override
  String get nothingForFocus => 'Geen oefening voor deze focus';

  @override
  String get goBackPick =>
      'Ga terug en kies een spier waarvoor oefeningen in je bibliotheek staan.';

  @override
  String pickedHint(int n) {
    return 'We hebben een training voor je samengesteld. Tik om een van de $n oefeningen toe te voegen of te verwijderen.';
  }

  @override
  String get pickAnExercise => 'KIES EEN OEFENING';

  @override
  String get searchAllExercises => 'Zoek een oefening…';

  @override
  String get noExercisesMatch => 'Geen overeenkomende oefeningen';

  @override
  String get createItInstead => 'Maak in plaats daarvan je eigen oefening';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n OEFENINGEN',
      one: '$n OEFENING',
    );
    return 'START · $_temp0';
  }

  @override
  String get inProgress => 'BEZIG';

  @override
  String get paused => 'GEPAUZEERD';

  @override
  String get last => 'LAATSTE';

  @override
  String get rest => 'RUST';

  @override
  String get skip => 'OVERSLAAN';

  @override
  String get addSet => '+ SET TOEVOEGEN';

  @override
  String get finishSession => 'TRAINING AFRONDEN';

  @override
  String get setDone => 'SET KLAAR';

  @override
  String get nextExercise => 'VOLGENDE OEFENING';

  @override
  String get dropExerciseAction => 'Oefening verwijderen';

  @override
  String get restOff => 'Uit';

  @override
  String get miniRest => 'Rust bij rest-pause en cluster';

  @override
  String get miniRestHint => 'Voor rest-pause- of clustersets';

  @override
  String get gymPass => 'Sportschoolpas';

  @override
  String get gymPassEmpty =>
      'Bewaar hier de code van je sportschool en kom binnen zonder pasje';

  @override
  String get gymPassAdd => 'Pas toevoegen';

  @override
  String get gymPassScan => 'Maak een foto van de code';

  @override
  String get gymPassScanHint => 'Met de camera van je telefoon';

  @override
  String get gymPassPhoto => 'Uit een foto of screenshot';

  @override
  String get gymPassPhotoHint =>
      'Bijvoorbeeld een screenshot uit de app van je sportschool';

  @override
  String get gymPassType => 'Typ het nummer';

  @override
  String get gymPassTypeHint => 'Voor streepjescodes: het nummer eronder';

  @override
  String get gymPassNotFound =>
      'Geen QR-code op die afbeelding. Probeer een scherpere of typ het nummer.';

  @override
  String get gymPassName => 'Naam van de sportschool';

  @override
  String get gymPassDefaultName => 'Mijn sportschool';

  @override
  String get gymPassCode => 'Code';

  @override
  String get gymPassFormat => 'Soort code';

  @override
  String get gymPassInvalid => 'Dat nummer past niet bij dit soort code';

  @override
  String get gymPassShowHint =>
      'Houd het bij de scanner. De helderheid gaat vanzelf omhoog.';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => 'Pas verwijderd';

  @override
  String get gymPassEdit => 'Pas bewerken';

  @override
  String get gymPassShow => 'Laten zien bij de ingang';

  @override
  String get gymPassPrivate =>
      'Blijft alleen op je telefoon. Er wordt niets geüpload.';

  @override
  String get gymPassColor => 'Kleur';

  @override
  String get gymPassRescan => 'Code opnieuw lezen';

  @override
  String get gymPassReading => 'Code lezen…';

  @override
  String get gymPassSettingHint => 'Je sportschoolpas in je profiel';

  @override
  String get gymPassMember => 'Lid';

  @override
  String get widgetHintActivity => 'Je kaart met trainingsdagen';

  @override
  String get widgetHintStats => 'Reeks, volume en sessies van deze week';

  @override
  String get widgetHintBody => 'De spieren die je hebt getraind';

  @override
  String get widgetHintToday => 'In één oogopslag: heb je vandaag getraind?';

  @override
  String get widgetHintWeek => 'Je weekplan, dag voor dag';

  @override
  String get supportHintBug => 'Vertel me op GitHub wat er misging';

  @override
  String get supportHintFeature => 'Stel een idee voor de app voor';

  @override
  String get supportHintStar => 'Helpt meer mensen hem te vinden';

  @override
  String get supportHintCoffee =>
      'Steunt de ontwikkeling. Gratis en zonder advertenties';

  @override
  String get bodyweightNoteHint =>
      'Voeg een notitie toe: hoe je je voelt, wat je probeert… (optioneel)';

  @override
  String exerciseUnitSwitch(String unit) {
    return '$unit gebruiken voor deze oefening';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'HERHALINGEN';

  @override
  String weightCol(String unit) {
    return 'GEWICHT ($unit)';
  }

  @override
  String get repsTitle => 'HERHALINGEN';

  @override
  String weightTitle(String unit) {
    return 'GEWICHT ($unit)';
  }

  @override
  String get sessionComplete => 'TRAINING OPGESLAGEN';

  @override
  String get finishHeadlinePr => 'Nieuw persoonlijk record';

  @override
  String get finishHeadlineGoal => 'Weekdoel behaald';

  @override
  String get finishHeadlineStreak => 'Reeks behouden';

  @override
  String get finishHeadlineDefault => 'Weer een training erbij';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs oefeningen',
      one: 'één oefening',
    );
    return 'Je tilde meer dan ooit bij $_temp0. Het staat nu in je records.';
  }

  @override
  String get finishBodyGoal =>
      'Je hebt deze week het geplande aantal trainingen gehaald.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak dagen op rij. Het moeilijkste is doorgaan.';
  }

  @override
  String get finishBodyDefault =>
      'Opgeslagen en meegeteld. Consistentie zorgt voor vooruitgang.';

  @override
  String get vsLastTime => 'VS. VORIGE KEER';

  @override
  String get firstTime => 'Eerste registratie';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nieuwe records',
      one: '$n nieuw record',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'DUUR';

  @override
  String get setsCaps => 'SETS';

  @override
  String exerciseXofY(int i, int n) {
    return 'OEFENING $i VAN $n';
  }

  @override
  String get decrease => 'Verlagen';

  @override
  String get increase => 'Verhogen';

  @override
  String markSet(int n) {
    return 'Set $n als voltooid markeren';
  }

  @override
  String get pauseWorkout => 'Training pauzeren';

  @override
  String get resumeWorkout => 'Training hervatten';

  @override
  String get discardTitle => 'Training weggooien?';

  @override
  String get discardBody => 'De sets van deze training gaan verloren.';

  @override
  String get keepTraining => 'Doorgaan met trainen';

  @override
  String get discard => 'Weggooien';

  @override
  String get notifRestChannel => 'Rusttimer';

  @override
  String get notifRestChannelWhy =>
      'Laat weten wanneer je rust tussen sets voorbij is';

  @override
  String get notifAlertChannel => 'Rusttimer (melding)';

  @override
  String get notifAlertChannelWhy =>
      'Toont meteen een banner wanneer je rust voorbij is';

  @override
  String get restOverTitle => 'Rust voorbij';

  @override
  String get restOverBody => 'Daar gaan we weer, de volgende set wacht.';

  @override
  String get allTimeSessions => 'TRAININGEN';

  @override
  String get allTimeTime => 'TIJD';

  @override
  String get allTimeSets => 'SETS';

  @override
  String get consistency => 'CONSISTENTIE';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen gelogd',
      one: '$n training gelogd',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return 'Reeks van $n dagen';
  }

  @override
  String get bodyweight => 'LICHAAMSGEWICHT';

  @override
  String get logBodyweight => 'GEWICHT LOGGEN';

  @override
  String get trackWeight => 'Volg je gewicht in de loop van de tijd';

  @override
  String get muscleMap => 'SPIERKAART';

  @override
  String get bodyMap => 'Lichaamskaart';

  @override
  String get days7 => '7 D';

  @override
  String get days30 => '30 D';

  @override
  String get days90 => '90 D';

  @override
  String get days365 => '1 J';

  @override
  String get daysAll => 'Alles';

  @override
  String get weeklyAvgTitle => 'Weekgemiddelde';

  @override
  String weekOfDate(String date) {
    return 'Week van $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change in deze periode';
  }

  @override
  String get heatLow => 'Niet getraind';

  @override
  String get heatHigh => 'Maximaal volume';

  @override
  String get muscleMapEmpty =>
      'Log een training en je lichaam begint hier op te lichten.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint =>
      'Tik op een spier om te zien hoeveel die heeft gewerkt.';

  @override
  String muscleMapBehind(String names) {
    return 'Achterstand: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% van doel';
  }

  @override
  String get muscleSplit => 'SPIERVERDELING';

  @override
  String get personalRecords => 'PERSOONLIJKE RECORDS';

  @override
  String get strength1rm => 'KRACHT · GESCH. 1RM';

  @override
  String get strengthEmpty =>
      'Log een oefening twee keer en de krachtcurve verschijnt hier.';

  @override
  String oneRmEst(String w) {
    return 'Gesch. 1RM: $w';
  }

  @override
  String get restDayShort => 'Rustdag';

  @override
  String get restDay => 'Rustdag, niets gelogd.';

  @override
  String get delete => 'Verwijderen';

  @override
  String get deleteEntry => 'Deze invoer verwijderen?';

  @override
  String deleteEntryBody(String name) {
    return '‘$name’ wordt van deze dag en uit je records en grafieken verwijderd.';
  }

  @override
  String get bodyweightHistory => 'GESCHIEDENIS';

  @override
  String get exercisesCaps => 'OEFENINGEN';

  @override
  String get timeCaps => 'TIJD';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n oefeningen in je bibliotheek',
      one: '$n oefening in je bibliotheek',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Oefeningen zoeken';

  @override
  String get muscleFilter => 'SPIER';

  @override
  String get levelFilter => 'NIVEAU';

  @override
  String get kindLabel => 'TYPE';

  @override
  String get kindStrength => 'Kracht';

  @override
  String get kindCalisthenics => 'Calisthenics';

  @override
  String get kindCardio => 'Cardio';

  @override
  String get kindStretch => 'Stretchen';

  @override
  String get newExercise => 'NIEUWE OEFENING';

  @override
  String get exerciseName => 'Naam van oefening';

  @override
  String get equipmentLabel => 'MATERIAAL';

  @override
  String get addExercise => 'OEFENING TOEVOEGEN';

  @override
  String get advanced => 'GEAVANCEERD';

  @override
  String get demoMedia => 'DEMO';

  @override
  String get addMedia => 'Media toevoegen';

  @override
  String get mediaHint => 'Afbeelding, GIF of video';

  @override
  String get changeMedia => 'Wijzigen';

  @override
  String get videoSelected => 'Video geselecteerd';

  @override
  String get favouritesOnly => 'Favorieten';

  @override
  String get noFavouritesYet => 'Nog geen favorieten';

  @override
  String get noFavouritesHint =>
      'Tik op de ster bij een oefening om die hier te bewaren.';

  @override
  String get clearFilters => 'Filters wissen';

  @override
  String get quickAddAmount => 'Hoeveel je had';

  @override
  String get homeCardsTitle => 'Kaarten op Start';

  @override
  String get homeCardsHint => 'Wat je aanzet, verschijnt op Start';

  @override
  String get homeCardFocus => 'Vandaag';

  @override
  String get homeCardSteps => 'Stappen';

  @override
  String get homeCardWeek => 'Deze week';

  @override
  String get homeCardRoutines => 'Routines';

  @override
  String get homeCardRecommended => 'Aanbevolen';

  @override
  String get textSizeSetting => 'Tekstgrootte';

  @override
  String get textSizeSmall => 'Klein';

  @override
  String get textSizeNormal => 'Normaal';

  @override
  String get textSizeLarge => 'Groot';

  @override
  String get textSizeHint => 'Bovenop de tekstgrootte van je telefoon';

  @override
  String get calmMotionSetting => 'Minder animaties';

  @override
  String get calmMotionHint => 'Schermen verschijnen zonder in te schuiven';

  @override
  String get dishArchive => 'Archiveren';

  @override
  String get dishUnarchive => 'Terugzetten';

  @override
  String get dishArchivedToast => 'Gerecht gearchiveerd';

  @override
  String get filterShowLabel => 'Tonen';

  @override
  String get noExercisesFound => 'Geen oefeningen gevonden';

  @override
  String get noExercisesHint =>
      'Probeer een andere zoekopdracht of wis je filters.';

  @override
  String get personalRecord => 'PERSOONLIJK RECORD';

  @override
  String get history => 'GESCHIEDENIS';

  @override
  String get noHistory =>
      'Nog geen trainingen gelogd. Train deze oefening om geschiedenis op te bouwen.';

  @override
  String get notes => 'NOTITIES';

  @override
  String get notePlaceholder => 'Tips, uitvoering, gevoel…';

  @override
  String notHere(String gear, String place) {
    return 'Geen $gear bij $place';
  }

  @override
  String get notHereWhy =>
      'Vervang het door iets dat je vandaag echt kunt gebruiken.';

  @override
  String get altHere => 'WAT JE HIER KUNT DOEN';

  @override
  String get places => 'MIJN PLEKKEN';

  @override
  String get placesHint =>
      'Geef aan welke uitrusting je op elke plek hebt en de bibliotheek toont alleen wat je daar echt kunt doen.';

  @override
  String get placeAll => 'Overal';

  @override
  String get placeNew => 'Nieuwe plek';

  @override
  String get placeNamePlaceholder => 'Thuis, sportschool, park…';

  @override
  String get placeGearLabel => 'BESCHIKBARE UITRUSTING';

  @override
  String placeExercises(int n) {
    return '$n oefeningen hier';
  }

  @override
  String get placeEmptyTitle => 'Train waar je ook bent';

  @override
  String get placeEmptyBody =>
      'Een plek is een lijst van de uitrusting die je daar hebt. Kies er een om te starten en pas hem later aan.';

  @override
  String get placeDeleteTitle => 'Plek verwijderen';

  @override
  String get placeDeleteBody =>
      'Alleen de plek wordt verwijderd. Je oefeningen en trainingen blijven behouden.';

  @override
  String get placeGym => 'Sportschool';

  @override
  String get placeHome => 'Thuis';

  @override
  String get placeOutdoors => 'Buiten';

  @override
  String get placeFilterLabel => 'PLEK';

  @override
  String get noGearOnly => 'Geen uitrusting';

  @override
  String placeActive(String name) {
    return 'Trainen bij $name';
  }

  @override
  String get journal => 'DAGBOEK';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notities',
      one: '1 notitie',
      zero: 'Geen notities',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Notitie';

  @override
  String get noteKindPlan => 'Plan';

  @override
  String get noteKindDone => 'Winst';

  @override
  String get noteKindPain => 'Kwaaltje';

  @override
  String get noteFilterAll => 'Alle';

  @override
  String get newNote => 'Nieuwe notitie';

  @override
  String get editNote => 'Notitie bewerken';

  @override
  String get addNote => 'NOTITIE TOEVOEGEN';

  @override
  String get noteEmptyTitle => 'Nog niets opgeschreven';

  @override
  String get noteEmptyBody =>
      'Tips, plannen voor de volgende keer, hoe een training voelde. Met foto\'s of video als je wilt.';

  @override
  String get noteNoneForExercise => 'Nog geen notities bij deze oefening.';

  @override
  String get noteKindLabel => 'TYPE';

  @override
  String get noteTextLabel => 'NOTITIE';

  @override
  String get noteDateLabel => 'DATUM';

  @override
  String get noteExerciseLabel => 'OEFENING';

  @override
  String get noteMediaLabel => 'FOTO\'S & VIDEO\'S';

  @override
  String get noteGeneral => 'Geen oefening';

  @override
  String get noteAttach => 'Bijvoegen';

  @override
  String get noteRemoveMedia => 'Bijlage verwijderen';

  @override
  String get deleteNoteTitle => 'Notitie verwijderen';

  @override
  String get deleteNoteBody =>
      'De notitie en alle bijlagen worden permanent verwijderd.';

  @override
  String get noteToday => 'Vandaag';

  @override
  String get noteYesterday => 'Gisteren';

  @override
  String get noteAllNotes => 'Alle notities';

  @override
  String get noteCalendar => 'Kalender';

  @override
  String get noteNoneOnDay => 'Niets geschreven op deze dag';

  @override
  String get noteAddOnDay => 'Notitie voor deze dag toevoegen';

  @override
  String get notePrevMonth => 'Vorige maand';

  @override
  String get noteNextMonth => 'Volgende maand';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notities deze maand',
      one: '1 notitie deze maand',
      zero: 'Geen notities deze maand',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'LICHAAMSMATEN';

  @override
  String get measuresHint =>
      'Van nek tot kuit: volg hoe je lichaam verandert, niet alleen het gewicht op de stang.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n metingen',
      one: '1 meting',
      zero: 'Geen metingen',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Nog niet gemeten';

  @override
  String get measureHistory => 'GESCHIEDENIS';

  @override
  String get measureNeck => 'Nek';

  @override
  String get measureShoulders => 'Schouders';

  @override
  String get measureChest => 'Borst';

  @override
  String get measureArm => 'Arm';

  @override
  String get measureForearm => 'Onderarm';

  @override
  String get measureWaist => 'Taille';

  @override
  String get measureHips => 'Heupen';

  @override
  String get measureThigh => 'Bovenbeen';

  @override
  String get measureCalf => 'Kuit';

  @override
  String get measureBodyfat => 'Lichaamsvet';

  @override
  String get timeline => 'TIJDLIJN';

  @override
  String get hidePhotos => 'Foto\'s verbergen';

  @override
  String get showPhotos => 'Foto\'s tonen';

  @override
  String get timelineHint =>
      'Zelfde pose, zelfde plek, zelfde licht. Over een jaar geloof je je ogen niet.';

  @override
  String get timelineEmptyTitle => 'Je eerste foto start de tijdlijn';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n foto\'s',
      one: '1 foto',
      zero: 'Geen foto\'s',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Voorkant';

  @override
  String get poseSide => 'Zijaanzicht';

  @override
  String get poseBack => 'Achterkant';

  @override
  String get photoEvery => 'HERINNER MIJ';

  @override
  String photoEveryDays(int n) {
    return 'Elke $n dagen';
  }

  @override
  String get photoEveryOff => 'Nooit';

  @override
  String get timelineEvery => 'GROEP PER';

  @override
  String get custom => 'Aangepast';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Volgende foto over $n dagen',
      one: 'Volgende foto morgen',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Foto gepland: maak hem vandaag';

  @override
  String get addTodayPhotos => 'FOTO\'S VAN VANDAAG TOEVOEGEN';

  @override
  String posePhoto(String pose) {
    return 'Foto van $pose';
  }

  @override
  String get compare => 'VERGELIJKEN';

  @override
  String get compareNeedTwo =>
      'Maak dezelfde pose op twee verschillende dagen en vergelijk ze hier.';

  @override
  String dayNumber(int n) {
    return 'Dag $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen verschil',
      one: '1 dag verschil',
      zero: 'Dezelfde dag',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Deze dag verwijderen';

  @override
  String get deleteDayBody =>
      'De foto\'s van deze dag worden ook permanent verwijderd.';

  @override
  String get timelinePhotos => 'Foto\'s';

  @override
  String get timelineBody => 'Spierkaart';

  @override
  String get timelineBodyEmpty =>
      'Log een training en je spierkaart vult zich hier, zonder foto\'s.';

  @override
  String get timelineBodyHint =>
      'Gebouwd uit je eigen sets, niets wordt geüpload.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen',
      one: '1 training',
      zero: 'Geen trainingen',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Voortgangsfoto\'s';

  @override
  String get notifPhotoChannelWhy =>
      'Een herinnering wanneer je volgende voortgangsfoto aan de beurt is.';

  @override
  String get notifPhotoTitle => 'Tijd voor je voortgangsfoto';

  @override
  String notifPhotoBody(int n) {
    return '$n dagen sinds de vorige. Zelfde pose, zelfde licht.';
  }

  @override
  String get share => 'DELEN';

  @override
  String get sharePick => 'Wat wil je laten zien?';

  @override
  String get shareStreak => 'Reeks en consistentie';

  @override
  String get shareBody => 'Getrainde spieren';

  @override
  String get shareCompare => 'Voor / na';

  @override
  String get shareHint =>
      'De kaart wordt op je telefoon gemaakt. Niets verlaat je telefoon totdat je kiest waarheen je hem stuurt.';

  @override
  String get shareFailed => 'Kon de kaart niet maken';

  @override
  String get shareWeekOf => 'LAATSTE 7 DAGEN';

  @override
  String get shareStreakLabel => 'DAGEN OP RIJ';

  @override
  String get shareSessionsLabel => 'TRAININGEN';

  @override
  String get shareVolumeLabel => 'VOLUME';

  @override
  String get restForExercise => 'RUST VOOR DEZE OEFENING';

  @override
  String get restUsingDefault => 'Standaardduur gebruiken';

  @override
  String get restCustom => 'Alleen voor deze';

  @override
  String get setType => 'SETTYPE';

  @override
  String get setTypeNormal => 'Werkset';

  @override
  String get setTypeWarmup => 'Warming-up';

  @override
  String get setTypeDrop => 'Dropset';

  @override
  String get setTypeFailure => 'Tot falen';

  @override
  String get addWarmup => 'WARMING-UP';

  @override
  String platesPerSide(String plates) {
    return 'Per kant: $plates';
  }

  @override
  String get howTo => 'HOE UITVOEREN';

  @override
  String get similar => 'VERGELIJKBAAR';

  @override
  String get primaryLabel => 'PRIMAIR';

  @override
  String get secondaryLabel => 'SECUNDAIR';

  @override
  String get none => 'Geen';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sets',
      one: '$n set',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v volume';
  }

  @override
  String get weeklyPlan => 'WEEKPLAN';

  @override
  String get yourRoutines => 'JE ROUTINES';

  @override
  String get noRoutines =>
      'Nog geen routines. Maak er een en voeg je oefeningen toe.';

  @override
  String get newRoutine => 'NIEUWE ROUTINE';

  @override
  String get routineName => 'Naam van routine';

  @override
  String get schedule => 'SCHEMA';

  @override
  String get addFromList => 'Voeg oefeningen toe uit de lijst hieronder.';

  @override
  String get addExercises => 'Oefeningen toevoegen';

  @override
  String get deleteRoutine => 'Deze routine verwijderen?';

  @override
  String exercisesWithCount(int n) {
    return 'OEFENINGEN · $n';
  }

  @override
  String setDay(String day) {
    return '$day INSTELLEN';
  }

  @override
  String get newRoutineName => 'Nieuwe routine';

  @override
  String get dragToReorder =>
      'Sleep aan het stippengreepje om te herschikken, zo train je ze.';

  @override
  String reorderHandle(String name) {
    return '$name herschikken';
  }

  @override
  String get removeFromRoutine => 'Uit routine verwijderen';

  @override
  String get dropExercise => 'Deze oefening verwijderen?';

  @override
  String dropExerciseBody(String name) {
    return '‘$name’ wordt uit deze training verwijderd. Reeds gelogde gegevens blijven behouden.';
  }

  @override
  String get drop => 'Verwijderen';

  @override
  String get resetData => 'Al mijn gegevens verwijderen';

  @override
  String get resetTitle => 'Alles verwijderen?';

  @override
  String get resetBody =>
      'Trainingen, records, routines, notities en profiel. Dit kan niet ongedaan worden gemaakt: exporteer eerst een back-up als je ze wilt bewaren.';

  @override
  String get resetConfirm => 'Alles verwijderen';

  @override
  String get resetDone => 'Alle gegevens zijn verwijderd';

  @override
  String get support => 'ONDERSTEUNING';

  @override
  String get reportBug => 'Bug melden';

  @override
  String get requestFeature => 'Functie voorstellen';

  @override
  String get starOnGithub => 'Ster geven op GitHub';

  @override
  String get buyCoffee => 'Trakteer me op koffie';

  @override
  String get cantOpenLink => 'Kon de link niet openen';

  @override
  String get theme => 'Thema';

  @override
  String get darkTheme => 'Donker';

  @override
  String get lightTheme => 'Licht';

  @override
  String get amoledTheme => 'AMOLED-zwart';

  @override
  String get editDuration => 'Duur van de training';

  @override
  String get sessionName => 'Naam van de training';

  @override
  String get nameWorkout => 'Geef een naam';

  @override
  String get sessionNameHint => 'bijv. Benen, Push, Full body';

  @override
  String get secondaryPickHint =>
      'Tik op de andere spieren die deze oefening traint.';

  @override
  String get languageLabel => 'Taal';

  @override
  String get unitsLabel => 'Eenheden';

  @override
  String get restTimer => 'Rusttimer';

  @override
  String get alarmBlockedTitle => 'Meldingen zijn uitgeschakeld';

  @override
  String get alarmBlockedBody =>
      'Het rustalarm gaat niet af als het scherm vergrendeld is';

  @override
  String get alarmBlockedAction => 'INSCHAKELEN';

  @override
  String get alarmSound => 'Alarmgeluid';

  @override
  String get alarmDefaultName => 'Standaard';

  @override
  String get alarmSoundHint => 'Gebruik je eigen geluid, maximaal 15 seconden';

  @override
  String get alarmChoose => 'Geluid kiezen…';

  @override
  String get alarmPreview => 'Huidig geluid afspelen';

  @override
  String get alarmReset => 'Standaardgeluid herstellen';

  @override
  String get alarmTooLong => 'Dit geluid is langer dan 15 seconden';

  @override
  String get alarmInvalid => 'Kon dit audiobestand niet lezen';

  @override
  String alarmChanged(String name) {
    return 'Alarmgeluid ingesteld op ‘$name’';
  }

  @override
  String get alarmChangedDefault => 'Standaardgeluid hersteld';

  @override
  String get addActivityWidget => 'Activiteitswidget toevoegen';

  @override
  String get addStatsWidget => 'Statistiekenwidget toevoegen';

  @override
  String get pinUnsupported =>
      'Voeg het toe via het widgetmenu van je launcher';

  @override
  String get background => 'Achtergrond';

  @override
  String get bgNone => 'Geen';

  @override
  String get bgDots => 'Punten';

  @override
  String get bgGrid => 'Raster';

  @override
  String get exportCsv => 'Trainingen exporteren (CSV)';

  @override
  String get exportBackup => 'Back-up exporteren (ZIP)';

  @override
  String get importBackup => 'Back-up importeren';

  @override
  String get importHint =>
      'Kies een .zip-back-up (of oudere .json) die uit GymMane is geëxporteerd. Dit vervangt je huidige gegevens, inclusief media.';

  @override
  String get import => 'Importeren';

  @override
  String get chooseFile => 'Bestand kiezen';

  @override
  String get importFromApp => 'Importeren uit een andere app';

  @override
  String get importUnknownFormat =>
      'Dit bestand heeft kolommen nodig voor datum, oefening, herhalingen en gewicht';

  @override
  String get importZipNoWeights => 'Deze zip bevat geen gewichtsbestand';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n wegingen geïmporteerd',
      one: '$n weging geïmporteerd',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Kon dit bestand niet lezen';

  @override
  String get importUnitTitle => 'Welke eenheid gebruikt dit bestand?';

  @override
  String get importUnitBody =>
      'Deze export vermeldt niet welke gewichtseenheid wordt gebruikt.';

  @override
  String get importNothing => 'Niets nieuws om te importeren';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen geïmporteerd',
      one: '$n training geïmporteerd',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'Over GymMane';

  @override
  String get yourProfile => 'JE PROFIEL';

  @override
  String get autofills => 'Vult de calculators automatisch in';

  @override
  String get onbUnitsWhy =>
      'Voor gewichten, maten en afstanden. Je kunt het altijd wijzigen in Instellingen.';

  @override
  String get nameLabel => 'NAAM';

  @override
  String get sexLabel => 'GESLACHT';

  @override
  String get macroProtein => 'EIWIT';

  @override
  String get macroCarbs => 'KOOLHYDRATEN';

  @override
  String get macroFat => 'VET';

  @override
  String get male => 'Man';

  @override
  String get female => 'Vrouw';

  @override
  String get ageLabel => 'LEEFTIJD';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'LENGTE';

  @override
  String get weightLabel => 'GEWICHT';

  @override
  String get weeklyGoal => 'WEEKDOEL';

  @override
  String get activityLabel => 'ACTIVITEIT';

  @override
  String get addPhoto => 'Foto toevoegen';

  @override
  String get removePhoto => 'Foto verwijderen';

  @override
  String get takePhoto => 'Foto maken';

  @override
  String get chooseGallery => 'Uit galerij kiezen';

  @override
  String get backupImported => 'Back-up geïmporteerd';

  @override
  String get backupFailed => 'Kon deze back-up niet lezen';

  @override
  String get nothingToExport =>
      'Nog niets om te exporteren: log eerst een training';

  @override
  String calculatorsCount(int n) {
    return '$n calculators voor je training';
  }

  @override
  String get result => 'RESULTAAT';

  @override
  String get weightLifted => 'GETILD GEWICHT';

  @override
  String get repsPerformed => 'UITGEVOERDE HERHALINGEN';

  @override
  String get neck => 'NEK';

  @override
  String get waist => 'TAILLE';

  @override
  String get hip => 'HEUP (vrouwen)';

  @override
  String get targetWeight => 'DOELGEWICHT';

  @override
  String get workingWeight => 'WERKGEWICHT';

  @override
  String get activityLevel => 'ACTIVITEITSNIVEAU';

  @override
  String get barWeight => 'STANGGEWICHT';

  @override
  String get perSide => 'PER KANT';

  @override
  String get justTheBar => 'Alleen de stang.';

  @override
  String perSideCount(int n) {
    return '× $n per kant';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => 'Calorieën';

  @override
  String get toolNameBf => 'Lichaamsvet';

  @override
  String get toolNamePlate => 'Schijven';

  @override
  String get toolNameWarmup => 'Warming-up';

  @override
  String get toolTitleRm => '1RM-calculator';

  @override
  String get toolTitleBmi => 'BMI-calculator';

  @override
  String get toolTitleCal => 'Calorieën & macro\'s';

  @override
  String get toolTitleBf => 'Lichaamsvet %';

  @override
  String get toolTitlePlate => 'Schijvencalculator';

  @override
  String get toolTitleWarmup => 'Opwarmsets';

  @override
  String get toolHintRm => 'Geschat maximum voor 1 herhaling (Epley-formule)';

  @override
  String get toolHintCal => 'Schatting van dagelijkse onderhoudsbehoefte';

  @override
  String get toolHintBf => 'Schatting volgens de US Navy-methode';

  @override
  String get toolHintPlate => 'Totaal gewicht van de stang';

  @override
  String get toolHintWarmup => 'Doelwerkgewicht';

  @override
  String get toolDescRm => 'Geschat maximum voor één herhaling';

  @override
  String get toolDescBmi => 'Body-mass-index';

  @override
  String get toolDescCal => 'Calorieën en macro\'s';

  @override
  String get toolDescBf => 'Lichaamsvetpercentage';

  @override
  String get toolDescPlate => 'Halter-schijvencalculator';

  @override
  String get toolDescWarmup => 'Opbouwsets voor warming-up';

  @override
  String get bmiUnderweight => 'Ondergewicht';

  @override
  String get bmiNormal => 'Normaal gewicht';

  @override
  String get bmiOverweight => 'Overgewicht';

  @override
  String get bmiObese => 'Obesitas';

  @override
  String get actSedentary => 'Zittend';

  @override
  String get actLight => 'Licht';

  @override
  String get actActive => 'Actief';

  @override
  String get actModerate => 'Matig';

  @override
  String get actSedentaryHint => 'Desk job and little or no training';

  @override
  String get actLightHint => 'You train 1 or 2 days a week';

  @override
  String get actModerateHint => 'You train 3 to 5 days a week';

  @override
  String get actActiveHint =>
      'You train 6 or 7 days a week or have a physical job';

  @override
  String activityFromWorkouts(String level) {
    return 'Your workouts say: $level';
  }

  @override
  String get activityUse => 'Use';

  @override
  String get muscleChest => 'Borst';

  @override
  String get muscleBack => 'Rug';

  @override
  String get muscleLowerBack => 'Onderrug';

  @override
  String get muscleShoulders => 'Schouders';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleForearm => 'Onderarm';

  @override
  String get muscleTrapezius => 'Trapezius';

  @override
  String get muscleAbdomen => 'Buik';

  @override
  String get muscleObliques => 'Schuine buikspieren';

  @override
  String get muscleQuads => 'Quadriceps';

  @override
  String get muscleHamstrings => 'Hamstrings';

  @override
  String get muscleGlutes => 'Bilspieren';

  @override
  String get muscleCalves => 'Kuiten';

  @override
  String get mgChest => 'Borst';

  @override
  String get mgBack => 'Rug';

  @override
  String get mgLegs => 'Benen';

  @override
  String get mgShoulders => 'Schouders';

  @override
  String get mgArms => 'Armen';

  @override
  String get mgCore => 'Core';

  @override
  String get equipBarbell => 'Halterstang';

  @override
  String get equipDumbbell => 'Dumbbell';

  @override
  String get equipCable => 'Kabel';

  @override
  String get equipMachine => 'Machine';

  @override
  String get equipBodyweight => 'Lichaamsgewicht';

  @override
  String get equipWeighted => 'Met gewicht';

  @override
  String get equipBand => 'Weerstandsband';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Ringen';

  @override
  String get equipOther => 'Overig';

  @override
  String get diffBeginner => 'Beginner';

  @override
  String get diffAdvanced => 'Gevorderd';

  @override
  String get diffIntermediate => 'Gemiddeld';

  @override
  String get about => 'OVER';

  @override
  String version(String v) {
    return 'Versie $v';
  }

  @override
  String get freeForever => 'Voor altijd gratis';

  @override
  String get freeForeverWhy =>
      'Geen abonnement, geen advertenties, niets achter een betaalmuur.';

  @override
  String get fullyOffline => '100% offline';

  @override
  String get fullyOfflineWhy =>
      'Geen account, geen server. Je trainingen verlaten deze telefoon nooit.';

  @override
  String get yoursToTake => 'Je gegevens zijn van jou';

  @override
  String get yoursToTakeWhy =>
      'Exporteer ze wanneer je wilt als CSV en verwijder alles in één keer.';

  @override
  String get whatsInside => 'INHOUD';

  @override
  String exercisesInside(int n) {
    return '$n oefeningen';
  }

  @override
  String get exercisesInsideWhy =>
      'Elk met animatie en stapsgewijze instructies.';

  @override
  String get calculatorsInside => '12 rekenhulpen';

  @override
  String get calculatorsInsideWhy =>
      '1RM, schijven, BMI, calorieën, lichaamsvet, FFMI, warming-up, gewicht via RPE en krachtscores (DOTS en Wilks), allemaal gebaseerd op gepubliceerde formules.';

  @override
  String get mathInside => 'Transparante berekeningen';

  @override
  String get mathInsideWhy =>
      'Volume, records en sets worden uit je eigen gegevens berekend. Niets is alleen voor de sier.';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy =>
      '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => 'REEKS';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'dagen',
      one: 'dag',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'RESETTEN';

  @override
  String get welcomeKicker => 'WELKOM BIJ';

  @override
  String get welcomeBlurb =>
      'Alles blijft op je telefoon. Geen account, geen internet, niets te betalen.';

  @override
  String get welcomeStart => 'BEGINNEN';

  @override
  String onbStep(int i, int n) {
    return 'STAP $i VAN $n';
  }

  @override
  String get onbNameTitle => 'Hoe moeten we je noemen?';

  @override
  String get onbNameHint => 'Je voornaam';

  @override
  String get onbPhotoAdd => 'Foto toevoegen';

  @override
  String get onbPhotoChange => 'Foto wijzigen';

  @override
  String get onbPhotoTitle => 'Geef je profiel een gezicht';

  @override
  String get onbPhotoWhy =>
      'Optioneel. Hij blijft op je telefoon en je kunt hem altijd wijzigen in je profiel.';

  @override
  String get onbPhotoLater => 'LATER';

  @override
  String get onbNameWhy =>
      'Alleen gebruikt om je te begroeten. Verlaat je telefoon nooit.';

  @override
  String get onbBodyTitle => 'Een paar gegevens';

  @override
  String get onbBodyWhy =>
      'Ze vullen de calculators in. Je kunt ze altijd wijzigen in Instellingen.';

  @override
  String get onbGoalTitle => 'Hoe vaak train je?';

  @override
  String get onbGoalWhy =>
      'Stelt je weekdoel in. Wees realistisch, niet te ambitieus.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen per week',
      one: '$n training per week',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Kilo\'s of ponden?';

  @override
  String get next => 'VOLGENDE';

  @override
  String get back => 'TERUG';

  @override
  String get skip2 => 'Overslaan';

  @override
  String get madeWithLoveBy => 'MET LIEFDE GEMAAKT DOOR';

  @override
  String get sourceCode => 'BRONCODE';

  @override
  String get suggested => 'AANBEVOLEN';

  @override
  String get results => 'RESULTATEN';

  @override
  String get noMatches => 'Geen oefening komt overeen met deze zoekopdracht.';

  @override
  String get tapToEdit =>
      'Tik op het potlood om een invoer te corrigeren of op de prullenbak om hem te verwijderen.';

  @override
  String get editEntry => 'Bewerken';

  @override
  String get editEntryHint => 'Corrigeer herhalingen of gewicht van elke set.';

  @override
  String get removeSet => 'Set verwijderen';

  @override
  String get continueWorkout => 'DOORGAAN';

  @override
  String get continueWorkoutBody =>
      'De training wordt hervat met de reeds afgevinkte sets. Als je hem opnieuw afrondt, wordt hij op de oorspronkelijke datum opgeslagen.';

  @override
  String get addBodyWidget => 'Spierkaartwidget toevoegen';

  @override
  String get repsOnly => 'Alleen herhalingen';

  @override
  String get repsOnlyHint => 'Log deze oefening zonder gewicht.';

  @override
  String get eachSide => 'Elke kant';

  @override
  String get eachSideHint =>
      'De timer loopt één keer per kant en de rust begint na beide.';

  @override
  String get useDefaultArt => 'Standaardillustratie gebruiken';

  @override
  String daysShort(int n) {
    return '$n d';
  }

  @override
  String get focusCard => 'Focus van vandaag';

  @override
  String get autoAdvance => 'Automatisch doorgaan';

  @override
  String get keepScreenOn => 'Scherm aan laten tijdens het trainen';

  @override
  String get hrStrapSetting => 'Heart rate monitor';

  @override
  String get hrStrapHint =>
      'A strap or watch that broadcasts your heart rate over Bluetooth';

  @override
  String get hrStrapConnect => 'Connect';

  @override
  String get hrStrapForgetTitle => 'Forget this monitor?';

  @override
  String get hrStrapForgetBody =>
      'GymMane will stop reading its heart rate during workouts.';

  @override
  String get hrStrapForget => 'Forget';

  @override
  String get lockWorkout => 'Scherm vergrendelen';

  @override
  String get unlockWorkout => 'Ontgrendelen';

  @override
  String get holdToUnlock => 'Houd ingedrukt om te ontgrendelen';

  @override
  String get liveChannel => 'Lopende training';

  @override
  String get liveChannelWhy =>
      'Toont de huidige oefening, set en rusttimer terwijl je traint';

  @override
  String liveSet(int n, int total) {
    return 'Set $n van $total';
  }

  @override
  String get liveResting => 'Rust';

  @override
  String get liveAllDone => 'Alle sets gedaan';

  @override
  String get autoAdvanceHint => 'Gaat door na de laatste set';

  @override
  String get placePlates => 'Schijven en stang';

  @override
  String get platesAll => 'Alles beschikbaar';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n maten',
      one: '$n maat',
    );
    return '$_temp0';
  }

  @override
  String get platePairs => 'PAREN';

  @override
  String plateAchievable(String w) {
    return 'Dichtst mogelijke belasting: $w';
  }

  @override
  String get autoWarmup => 'Beginnen met opwarmsets';

  @override
  String get autoWarmupHint =>
      'Voegt opbouwsets toe wanneer de training wordt geopend.';

  @override
  String get trainReminder => 'Trainingsherinnering';

  @override
  String get trainReminderHint =>
      'Een herinnering op dit tijdstip, alleen op dagen waarop je routine gepland staat.';

  @override
  String get reminderExactTime => 'Exacte tijd';

  @override
  String get toastSoundSetting => 'Meldingsgeluid';

  @override
  String get toastSoundHint => 'Een zacht geluid bij elke melding';

  @override
  String get notifTrainChannel => 'Trainingsherinnering';

  @override
  String get notifTrainChannelWhy =>
      'Een herinnering om te trainen op je geplande dagen.';

  @override
  String get notifTrainTitle => 'Tijd om te trainen';

  @override
  String get notifTrainBody => 'Je routine wacht op je.';

  @override
  String get planIntro =>
      'Maak voor mij een trainingsroutine met alleen oefeningen uit deze lijst.';

  @override
  String get planFormat => 'Antwoord alleen in JSON, in deze vorm:';

  @override
  String get planNothing =>
      'Geen oefening uit dit bestand komt overeen met je bibliotheek';

  @override
  String get planFailed => 'Dit bestand is geen routine die GymMane kan lezen';

  @override
  String get routineGroup => 'Groep';

  @override
  String get newGroup => 'Nieuwe groep';

  @override
  String get noGroup => 'Geen groep';

  @override
  String get groupNameHint => 'Push / Pull / Benen, 5×5…';

  @override
  String get filters => 'Filters';

  @override
  String get setsPlannedHint =>
      'Kies voor elke oefening het gewenste aantal sets. De training opent dan helemaal klaar.';

  @override
  String get nextTime => 'VOLGENDE KEER';

  @override
  String get nextHold =>
      'houd hetzelfde gewicht totdat je alle herhalingen haalt';

  @override
  String get bgPhoto => 'Jouw foto';

  @override
  String get bgPhotoPick => 'Foto kiezen';

  @override
  String get bgPhotoChange => 'Foto wijzigen';

  @override
  String get bgPhotoRemove => 'Foto verwijderen';

  @override
  String get bgDim => 'VERDUISTERING';

  @override
  String get dimSoft => 'Licht';

  @override
  String get dimMedium => 'Gemiddeld';

  @override
  String get dimStrong => 'Sterk';

  @override
  String get bgPhotoHint =>
      'De foto verschijnt achter de hele interface, verduisterd zodat de app leesbaar blijft.';

  @override
  String get reminderSmart => 'Slim';

  @override
  String get reminderFixed => 'Vaste tijd';

  @override
  String get reminderSmartHint =>
      'Gebruikt de dagen en tijden waarop je echt traint en blijft stil als je die dag al hebt getraind.';

  @override
  String get reminderSmartEmpty =>
      'Log nog een paar trainingen zodat het je gewoonten kan leren.';

  @override
  String habitFocus(String day) {
    return 'wat je gewoonlijk traint op $day';
  }

  @override
  String get duplicateRoutine => 'Routine dupliceren';

  @override
  String copySuffix(String name) {
    return '$name (kopie)';
  }

  @override
  String get saveAsRoutine => 'OPSLAAN ALS ROUTINE';

  @override
  String get savedAsRoutine => 'Opgeslagen als routine';

  @override
  String get templates => 'Kant-en-klare routines';

  @override
  String get templatesHint =>
      'Klassieke routines opgebouwd uit je eigen bibliotheek. Je kunt daarna alles aanpassen.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routines toegevoegd',
      one: '$n routine toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody =>
      'Drie full-bodytrainingen per week. Ideaal om te beginnen.';

  @override
  String get tplPpl => 'Push, pull en benen. Drie of zes dagen per week.';

  @override
  String get tplArnold =>
      'Borst en rug, schouders en armen, benen. De klassieke zesdaagse split.';

  @override
  String get tplUpperlower => 'Boven- en onderlichaam, vier dagen per week.';

  @override
  String get tplStronglifts =>
      'Twee afwisselende trainingen van vijf sets van vijf.';

  @override
  String get tplStartingstrength =>
      'Squat bij elke training, met twee afwisselende trainingen.';

  @override
  String get tplHome => 'Niets behalve een optrekstang en de vloer.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen',
      one: '$n dag',
    );
    return '$_temp0';
  }

  @override
  String get logRpe => 'Inspanning loggen (RPE)';

  @override
  String get rpeHint =>
      '10 = geen herhaling meer mogelijk; 8 = ongeveer twee herhalingen over.';

  @override
  String get superset => 'Superset';

  @override
  String get supersetLink => 'Koppelen aan de volgende';

  @override
  String get supersetUnlink => 'Loskoppelen van de volgende';

  @override
  String get supersetHint =>
      'Geen rust tussen gekoppelde oefeningen, je gaat meteen door naar de volgende.';

  @override
  String get jumpSet => 'Sprongset';

  @override
  String get jumpSetHint =>
      'Rust ook na elke gekoppelde oefening en ga dan door naar de volgende.';

  @override
  String get jumpSetLink => 'Maak er een sprongset van';

  @override
  String get aiRoutine => 'Routine met AI';

  @override
  String get aiIntro =>
      'GymMane communiceert nooit rechtstreeks met AI. Je exporteert je oefeningenlijst, plakt die in de assistent die je al gebruikt en importeert daarna het antwoord. Niets verlaat je telefoon vanzelf.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n namen stonden niet in je bibliotheek',
      one: '1 naam stond niet in je bibliotheek',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv =>
      'Elke andere CSV met datum, oefening, herhalingen en gewicht';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp =>
      'Heb je een andere app nodig? Vraag om ondersteuning';

  @override
  String get awardFirstStepName => 'Eerste stap';

  @override
  String get awardFirstStepLine => 'Welkom bij GymMane. Deze krijg je cadeau.';

  @override
  String get awardFirstWorkoutName => 'Eerste training';

  @override
  String get awardFirstWorkoutLine =>
      'De eerste is opgeslagen. Die is het moeilijkst.';

  @override
  String get awardFirstRoutineName => 'Eerste routine';

  @override
  String get awardFirstRoutineLine =>
      'Nu heb je een plan om naar terug te keren.';

  @override
  String get awardFirstRecordName => 'Eerste record';

  @override
  String get awardFirstRecordLine =>
      'Je hebt je beste resultaat bij een oefening verbeterd.';

  @override
  String get awardStreak3Name => 'Drie op rij';

  @override
  String get awardStreak3Line => 'Drie dagen op rij. Zo begint het.';

  @override
  String get awardTonne1Name => 'Eén ton';

  @override
  String get awardTonne1Line =>
      'In totaal duizend kilo getild over al je sets.';

  @override
  String get awardSets100Name => 'Honderd sets';

  @override
  String get awardSets100Line => 'Honderd sets voltooid, één voor één.';

  @override
  String get awardHours10Name => 'Tien uur';

  @override
  String get awardHours10Line => 'Tien trainingsuren op de teller.';

  @override
  String get awardWorkouts50Name => 'Vijftig trainingen';

  @override
  String get awardWorkouts50Line => 'Vijftig trainingen achter de rug.';

  @override
  String get awardHours50Name => 'Vijftig uur';

  @override
  String get awardHours50Line => 'Vijftig uur aan training besteed.';

  @override
  String get awardsTitle => 'Medailles';

  @override
  String get yearTitle => 'Jouw jaar';

  @override
  String get yearBestMonth => 'Beste maand';

  @override
  String get yearMonths => 'maanden';

  @override
  String get awardSpinHint => 'Veeg over de medaille om hem te draaien';

  @override
  String get awardUnlocked => 'Nieuwe prestatie ontgrendeld';

  @override
  String get awardNice => 'Lekker!';

  @override
  String get awardSaveImage => 'Afbeelding opslaan';

  @override
  String get awardSaved => 'Opgeslagen in je galerij';

  @override
  String get awardStreak7Name => 'Zeven dagen';

  @override
  String get awardStreak7Line => 'Een hele week zonder een dag over te slaan.';

  @override
  String get awardStreak30Name => 'Dertig dagen';

  @override
  String get awardStreak30Line => 'Een maand op rij. Nu is het een gewoonte.';

  @override
  String get awardWorkouts100Name => 'Honderd trainingen';

  @override
  String get awardWorkouts100Line =>
      'Honderd trainingen van begin tot eind gelogd.';

  @override
  String get awardTonnes100Name => 'Honderd ton';

  @override
  String get awardTonnes100Line =>
      'Alles wat je hebt getild komt uit op 100.000 kg.';

  @override
  String get awardSets1000Name => 'Duizend sets';

  @override
  String get awardSets1000Line => 'Eén set tegelijk, tot duizend.';

  @override
  String get profile => 'Profiel';

  @override
  String get editProfile => 'Profiel bewerken';

  @override
  String get pickBadge => 'Badge';

  @override
  String get statWorkouts => 'Trainingen';

  @override
  String get statTrained => 'Getraind';

  @override
  String get statSets => 'Sets';

  @override
  String get statLifted => 'Getild';

  @override
  String get statStreak => 'Reeks';

  @override
  String get statDays => 'dagen';

  @override
  String get unitHours => 'u';

  @override
  String get unitDays => 'dagen';

  @override
  String get snapshots => 'Foto\'s';

  @override
  String get snapNow => 'Nu maken';

  @override
  String get addCover => 'Omslag toevoegen';

  @override
  String get addTodayWidget => 'Training van vandaag gedaan of niet';

  @override
  String get photosCard => 'Jouw foto\'s';

  @override
  String get handleLabel => 'Gebruikersnaam';

  @override
  String get setupTitle =>
      'Vul deze gegevens in en de rest van de pagina wordt automatisch ingevuld';

  @override
  String get setupHint =>
      'Elk cijfer hier komt uit wat je logt. Niets wordt ergens naartoe gestuurd.';

  @override
  String get setupWorkout => 'Log je eerste training';

  @override
  String get setupWeight => 'Log je lichaamsgewicht';

  @override
  String get setupMeasures => 'Meet je lichaamsmaten';

  @override
  String get setupPhoto => 'Maak je eerste voortgangsfoto';

  @override
  String get progressTitle => 'Voortgang';

  @override
  String get tileVolume30 => 'Volume · 30 d';

  @override
  String get tileAddWeight => 'Jouw waarde toevoegen';

  @override
  String get heatToneTitle => 'Heatmapkleur';

  @override
  String get heatToneHint =>
      'Wijzigt alleen de kleur van het raster en het lichaam.';

  @override
  String get thisWeekTitle => 'Deze week';

  @override
  String get momentsEmptyTitle => 'Hier is nog niets';

  @override
  String get deletePhotoTitle => 'Deze foto verwijderen?';

  @override
  String get deletePhotoBody => 'Deze wordt permanent verwijderd.';

  @override
  String get awardsEarned => 'Behaald';

  @override
  String get awardsLocked => 'Vergrendeld';

  @override
  String get awardStreak100Name => 'Honderd dagen';

  @override
  String get awardWorkouts10Name => 'Tien trainingen';

  @override
  String get awardWorkouts10Line => 'De eerste tien maken het verschil.';

  @override
  String get awardWorkouts365Name => 'Driehonderdvijfenzestig';

  @override
  String get awardWorkouts365Line =>
      'Een training voor elke dag van een jaar, één voor één gelogd.';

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
  String get awardWorkouts1000Line =>
      'A thousand workouts. A life of training.';

  @override
  String get awardTonnes1000Name => 'A thousand tonnes';

  @override
  String get awardTonnes1000Line => 'A million kilos lifted across your sets.';

  @override
  String get awardHours500Name => 'Five hundred hours';

  @override
  String get awardHours500Line =>
      'Five hundred hours of training on the clock.';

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
  String get awardExercises75Line =>
      'Seventy-five different exercises trained.';

  @override
  String get awardSets10000Name => 'Ten thousand';

  @override
  String get awardSets10000Line => 'Ten thousand sets finished, one at a time.';

  @override
  String get awardWinterName => 'Winter edition';

  @override
  String get awardWinterLine =>
      'Five workouts between 20 December and 6 January. Only while winter lasts.';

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
  String get awardTonnes10Name => 'Tien ton';

  @override
  String get awardTonnes10Line => 'Tienduizend kilo ging door je handen.';

  @override
  String get awardHours100Name => 'Honderd uur';

  @override
  String get awardHours100Line =>
      'Honderd uur onder de stang, met de klok mee.';

  @override
  String awardWonOn(String date) {
    return 'Behaald op $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Goud',
      'blue': 'Blauw',
      'green': 'Groen',
      'other': 'Badge',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Sinds $date';
  }

  @override
  String levelShort(int n) {
    return 'Niveau $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nog $n trainingen tot niveau $next',
      one: 'Nog 1 training tot niveau $next',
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
      'ember': 'Gloed',
      'green': 'Groen',
      'blue': 'Blauw',
      'mono': 'Grijs',
      'other': 'Kleur',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n sets';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n van $goal deze week';
  }

  @override
  String momentCount(int n) {
    return '$n foto\'s';
  }

  @override
  String photosSelected(int n) {
    return '$n geselecteerd';
  }

  @override
  String deletePhotosTitle(int n) {
    return '$n foto\'s verwijderen?';
  }

  @override
  String get momentsEmptyHint =>
      'Maak een foto van de sportschool, het bord, een geladen stang. Alles wat je wilt onthouden. Het blijft op je telefoon en alleen jij ziet het.';

  @override
  String get awardStreak100Line =>
      'Honderd dagen op rij. Dit is geen motivatie meer, dit is een gewoonte.';

  @override
  String get coverLabel => 'OMSLAG';

  @override
  String get removeCover => 'Omslag verwijderen';

  @override
  String get startTitle => 'Training starten';

  @override
  String get logTitle => 'Training loggen';

  @override
  String get logHint => 'Zonder timer, vul gewoon in wat je hebt gedaan.';

  @override
  String get orStartFrom => 'Of beginnen met';

  @override
  String get pickExercisesOption => 'Oefeningen kiezen';

  @override
  String get chooseFocusOption => 'Focus kiezen';

  @override
  String get plannedRoutine => 'GEPLAND';

  @override
  String get logWorkoutAction => 'TRAINING LOGGEN';

  @override
  String get logging => 'LOGGEN';

  @override
  String get placesLabel => 'Mijn plekken';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get deleteSet => 'Set verwijderen';

  @override
  String get setDeleted => 'Set verwijderd';

  @override
  String get removeWarmup => 'Warming-up weghalen';

  @override
  String get addWeightAction => 'Gewicht toevoegen';

  @override
  String get workoutOverview => 'Deze training';

  @override
  String get allExercisesShort => 'Alle';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total sets';
  }

  @override
  String get nowLabel => 'Nu';

  @override
  String get deleteWorkout => 'Training verwijderen';

  @override
  String get deleteWorkoutBody =>
      'Deze training en al haar sets worden uit je geschiedenis verwijderd.';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeAutoHint => 'Volgt je telefoon';

  @override
  String get demoSizeTitle => 'Oefeningsdemo tijdens het trainen';

  @override
  String get demoLarge => 'Groot';

  @override
  String get demoSmall => 'Klein';

  @override
  String get demoOff => 'Verborgen';

  @override
  String get demoLoopTitle => 'Demo-animatie';

  @override
  String get demoLoopAlways => 'Herhalen';

  @override
  String get demoLoopShort => '10 seconden';

  @override
  String get demoLoopHint =>
      'Speelt ongeveer 10 seconden en stopt in de beginhouding. Tik op de demo om hem opnieuw te zien.';

  @override
  String get alarmStyleTitle => 'Als de rust voorbij is';

  @override
  String get alarmStyleLoud => 'Altijd afgaan';

  @override
  String get alarmStyleQuiet => 'Stille modus volgen';

  @override
  String get alarmStyleVibrate => 'Alleen trillen';

  @override
  String get alarmStyleHint =>
      'Altijd afgaan gebruikt het alarmvolume, ook op stil. Stille modus volgen gebruikt het meldingsvolume en trilt alleen als je telefoon op stil staat.';

  @override
  String get suggestedPicks => 'Voorgesteld voor jou';

  @override
  String get moreOptions => 'Meer opties';

  @override
  String get suggestInWorkouts => 'Voorstellen in snelle trainingen';

  @override
  String get suggestInWorkoutsHint =>
      'Uit houdt hem uit de voorstellen. Met de hand toevoegen kan nog steeds.';

  @override
  String get onbPlaceTitle => 'Waar train je?';

  @override
  String get onbPlaceWhy =>
      'Kies alle plekken waar je traint. We stellen alleen voor wat je op elke plek kunt doen.';

  @override
  String get onbPlaceGear => 'Wat heb je daar?';

  @override
  String distanceCol(String unit) {
    return 'AFSTAND ($unit)';
  }

  @override
  String get timeCol => 'TIJD';

  @override
  String get timePerSideCol => 'TIJD / KANT';

  @override
  String get timeMinutesTitle => 'Tijd (minuten)';

  @override
  String get timeSecondsTitle => 'Tijd (seconden)';

  @override
  String distanceTitle(String unit) {
    return 'Afstand ($unit)';
  }

  @override
  String get holdLabel => 'Vasthouden';

  @override
  String get stopLabel => 'Stop';

  @override
  String startHold(String time) {
    return 'Start · $time';
  }

  @override
  String get exerciseTypeLabel => 'Vastleggen op';

  @override
  String get typeReps => 'Herhalingen en gewicht';

  @override
  String get typeTime => 'Tijd';

  @override
  String get typeCardio => 'Afstand en tijd';

  @override
  String get exerciseTypeHint =>
      'Cardio zoals hardlopen of zwemmen legt afstand en tijd vast. Houdingen zoals de plank leggen tijd vast.';

  @override
  String get howToLabel => 'Hoe (optioneel)';

  @override
  String get howToHint => 'Eén stap per regel';

  @override
  String get editExercise => 'Oefening bewerken';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get noStepsYet =>
      'Nog geen stappen. Schrijf je eigen stappen op zodat je onthoudt hoe je het doet.';

  @override
  String get addSteps => 'Stappen schrijven';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo =>
      'Een gewone set. Telt mee voor je volume en records.';

  @override
  String get setTypeWarmupInfo =>
      'Lichte sets om op te warmen. Tellen niet mee voor volume of records.';

  @override
  String get setTypeDropInfo =>
      'Direct na een set het gewicht verlagen en zonder rust doorgaan.';

  @override
  String get setTypeFailureInfo =>
      'Ga door tot er geen nette herhaling meer lukt. Noteer de herhalingen die je echt deed.';

  @override
  String get setTypeRestPauseInfo =>
      'Rust 10 tot 20 seconden na de set en pers er daarna nog een paar herhalingen uit.';

  @override
  String get planFormatNotes =>
      'Gebruik de oefeningnamen precies zoals ze in de lijst staan. \"sets\", \"reps\", \"weight\" (in de opgegeven eenheid), \"rest\" in seconden en \"days\" zijn optioneel. \"superset\": true koppelt een oefening aan de volgende. Voor meerdere weken groepeer je de routines in \"weeks\", zoals in het tweede voorbeeld.';

  @override
  String get planSets => 'Sets plannen';

  @override
  String get planSetsHint =>
      'Kies het type, de herhalingen en het gewicht van elke set. Laat het gewicht op Auto om vanaf je laatste training te beginnen.';

  @override
  String get planHintReps =>
      'Kies het type en de herhalingen van elke set. Auto begint bij je laatste sessie.';

  @override
  String get planHintTime =>
      'Kies het type en de tijd van elke set. Auto begint bij je laatste sessie.';

  @override
  String get planHintTimeWeight =>
      'Kies het type, de tijd en het gewicht van elke set. Auto begint bij je laatste sessie.';

  @override
  String get planHintCardio =>
      'Kies de afstand en de tijd van elke set. Auto begint bij je laatste sessie.';

  @override
  String get timeOnly => 'Alleen tijd';

  @override
  String get autoValue => 'Auto';

  @override
  String get clearPlan => 'Plan wissen';

  @override
  String get shareRoutine => 'Routine delen';

  @override
  String get shareWeek => 'Mijn week delen';

  @override
  String get shareWeekHint =>
      'Al je routines en de dag waarop elke routine valt.';

  @override
  String shareMessage(String name) {
    return '$name: open het bestand met GymMane om het toe te voegen.';
  }

  @override
  String get importRoutines => 'Routines importeren';

  @override
  String get importPasteHint =>
      'Plak hier een routine: gedeeld vanuit GymMane, een AI-antwoord, JSON of CSV.';

  @override
  String get pasteAction => 'Plakken';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routines',
      one: '1 routine',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Ook het weekschema gebruiken';

  @override
  String get useTheirScheduleHint =>
      'De dagen die meekomen vervangen wat je op die dagen gepland had.';

  @override
  String get addToMyRoutines => 'Toevoegen aan mijn routines';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routines toegevoegd',
      one: '1 routine toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Niets hier dat GymMane kan importeren';

  @override
  String get aiStepCopy =>
      'Kopieer het verzoek. Het bevat je oefeningenlijst en het formaat dat GymMane leest.';

  @override
  String get aiStepAsk =>
      'Plak het in een AI en zeg wat je wilt: dagen per week, doel, hoeveel weken.';

  @override
  String get aiStepPaste =>
      'Plak het antwoord hieronder en importeer het. Geen bestand nodig.';

  @override
  String get copyForAi => 'Kopiëren voor de AI';

  @override
  String get copiedDone => 'Gekopieerd';

  @override
  String get aiPasteHint => 'Plak hier het antwoord van de AI';

  @override
  String get importAction => 'Importeren';

  @override
  String get showFormat => 'Bekijk het formaat';

  @override
  String get shareAsFile => 'Delen als bestand';

  @override
  String get recoveryTab => 'Herstel';

  @override
  String recoveryOverall(int pct) {
    return 'Lichaam $pct% hersteld';
  }

  @override
  String get recoveryAllFresh =>
      'Alles is hersteld. Goede dag om alles te trainen.';

  @override
  String recoveryStill(String muscles) {
    return 'Nog aan het herstellen: $muscles';
  }

  @override
  String get recoveryTired => 'Vermoeid';

  @override
  String get recoveryFresh => 'Fris';

  @override
  String get recoveryHint =>
      'Tik op een spier om te zien hoe hersteld hij is. Recente sets tellen zwaarder, en zwaardere (op RPE) nog meer.';

  @override
  String recoveryPct(int pct) {
    return '$pct% hersteld';
  }

  @override
  String readyInHours(int h) {
    return 'klaar over ~$h u';
  }

  @override
  String get tplAbcd =>
      'Vier dagen: borst en triceps, rug en biceps, benen, schouders en buik.';

  @override
  String get tplAbcde =>
      'Vijf dagen, één spiergroep per dag: borst, rug, benen, schouders, armen.';

  @override
  String get elapsedCaps => 'VERSTREKEN';

  @override
  String get tapToChange => 'Tik om te wijzigen';

  @override
  String get swipeToSkipHint => 'Veeg de timer opzij om de rust over te slaan.';

  @override
  String get screenLocked => 'Scherm vergrendeld';

  @override
  String get lockedHint =>
      'Houd de vingerafdruk bovenaan ingedrukt om te ontgrendelen';

  @override
  String get liveDoneSet => 'Set klaar';

  @override
  String get liveSkipRest => 'Rust overslaan';

  @override
  String get livePause => 'Pauze';

  @override
  String get liveResume => 'Hervatten';

  @override
  String get liveNext => 'Volgende';

  @override
  String liveUpNext(String name) {
    return 'Hierna: $name';
  }

  @override
  String get stickerOpen => 'Delen op een foto';

  @override
  String get stickerNoPhoto => 'Geen foto';

  @override
  String get stickerWorkout => 'Training';

  @override
  String get stickerStreak => 'Reeks';

  @override
  String get stickerDate => 'Datum';

  @override
  String get stickerHint =>
      'Sleep om te verplaatsen, knijp om te schalen of te draaien';

  @override
  String get stickerSaved => 'Opgeslagen in je galerij';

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
  String get stickerWeek => 'Deze week';

  @override
  String get getReady => 'Maak je klaar';

  @override
  String sideOfTwo(String n) {
    return 'Kant $n van 2';
  }

  @override
  String get switchSides => 'Wissel van kant';

  @override
  String get stickerGallery => 'Galerij';

  @override
  String get stickerCamera => 'Camera';

  @override
  String get shareIntroTitle => 'Deel deze routine';

  @override
  String get shareIntroBody =>
      'Stuur hem naar je partner, een vriend of je familie. Ze krijgen een klein bestand dat in GymMane opent en hem met één tik toevoegt, met sets en gewichten.';

  @override
  String get removedFromRoutine => 'Uit de routine gehaald';

  @override
  String get radarTitle => 'Laatste 30 dagen';

  @override
  String get radarHint => 'Zie welke zones meer werk nodig hebben';

  @override
  String get radarEmpty => 'Train een paar dagen om je balans te zien';

  @override
  String get radarBalanced => 'Tot nu toe mooi in balans';

  @override
  String radarFocus(String list) {
    return 'Meer nodig: $list';
  }

  @override
  String get countdownReady => 'Maak je klaar';

  @override
  String get countdownSkip => 'Tik om meteen te beginnen';

  @override
  String get countdownSetting => 'Aftellen voor de start';

  @override
  String get effortSetting => 'Inspanning noteren';

  @override
  String get effortHint =>
      'RPE: 10 is er geen meer kunnen doen, 8 is er nog twee over hebben. RIR telt de herhalingen die je nog had. Heeft een set er een, dan gebruikt de geschatte 1RM de RPE-tabel.';

  @override
  String get rirHint =>
      '0 is er geen meer kunnen doen, 2 is er nog twee over hebben.';

  @override
  String get addWeekWidget => 'Weekwidget toevoegen';

  @override
  String get gamificationSetting => 'Medailles en niveaus';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n herh.',
      one: '$n herh.',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Beste set';

  @override
  String get weekStartSetting => 'Week begint op';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'Pauzeren en verlaten';

  @override
  String get saveToRoutine => 'WIJZIGINGEN OPSLAAN IN ROUTINE';

  @override
  String get routineUpdated => 'Routine bijgewerkt';

  @override
  String saveChangesTitle(String name) {
    return 'Wijzigingen opslaan in $name?';
  }

  @override
  String get saveChangesBody =>
      'De volgende keer dat je hem start, heeft de routine deze wijzigingen.';

  @override
  String get routineOrderChanged => 'Nieuwe volgorde van oefeningen';

  @override
  String get mineOnly => 'Door jou gemaakt';

  @override
  String createNamed(String name) {
    return 'Staat er niet bij? Maak „$name”';
  }

  @override
  String get orStartWith => 'Of begin met';

  @override
  String get warmupFocus => 'Warming-up';

  @override
  String get warmupFocusHint =>
      'Mobiliteit en activatie, met of zonder materiaal';

  @override
  String get cardioFocus => 'Cardio';

  @override
  String get cardioFocusHint =>
      'Hardlopen, fietsen, roeien of touwtjespringen, op afstand en tijd';

  @override
  String get homeRecommended => 'Aanbevolen op start';

  @override
  String get homeRoutines => 'Routines op het startscherm';

  @override
  String get homeRoutinesHint => 'Laatst gedaan eerst';

  @override
  String get homeWeekStats => 'Deze week op het startscherm';

  @override
  String get homeWeekStatsHint => 'Volume, sets en PR’s van de week';

  @override
  String get stepsSetting => 'Stappen uit Health Connect';

  @override
  String get stepsSettingHint => 'Stappen van vandaag op Start';

  @override
  String get stepsToday => 'Stappen vandaag';

  @override
  String stepsOfGoal(String goal) {
    return 'van $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '$count stappen vandaag';
  }

  @override
  String get stepsGoal => 'Dagelijks stappendoel';

  @override
  String get stepsNoAccess => 'Geen toegang tot je stappen';

  @override
  String get stepsGrant => 'Tik om het toe te staan in Health Connect';

  @override
  String get stepsInfoRead =>
      'Leest alleen je aantal stappen. Leest niets anders en schrijft nooit naar Health Connect.';

  @override
  String get stepsInfoLocal =>
      'Je stappen blijven op je telefoon. GymMane maakt nooit verbinding met internet.';

  @override
  String get stepsInfoOff =>
      'Altijd uit te zetten, in Instellingen of in Health Connect.';

  @override
  String get stepsManage => 'Toestemming beheren';

  @override
  String get routineDoneToday => 'Klaar voor vandaag · goed gedaan';

  @override
  String get trainAgain => 'Nog een keer trainen';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen geleden',
      one: 'Gisteren gedaan',
      zero: 'Vandaag gedaan',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Gearchiveerd';

  @override
  String get archiveExercise => 'Oefening archiveren';

  @override
  String get restoreExercise => 'Herstellen';

  @override
  String get archivedToast => 'Oefening gearchiveerd';

  @override
  String get archivedToastHint => 'Je vindt hem bij Oefeningen › Gearchiveerd';

  @override
  String get archivedBanner =>
      'Gearchiveerd. Hij staat niet meer in lijsten en suggesties; je geschiedenis blijft bewaard.';

  @override
  String get videoMarksHint =>
      'Pauzeer bij een stap en tik op de punaise om er de volgende keer naartoe te springen.';

  @override
  String get videoMarkHere => 'Deze stap hier markeren';

  @override
  String get sectionGeneral => 'Algemeen';

  @override
  String get sectionTraining => 'Training';

  @override
  String get sectionAlerts => 'Herinneringen en alarm';

  @override
  String get sectionHome => 'Start';

  @override
  String get sectionWidgets => 'Widgets';

  @override
  String get sectionData => 'Gegevens en back-up';

  @override
  String get multiPlanSetting => 'Meerdere routines per dag';

  @override
  String get multiPlanHint =>
      'Tik elke routine voor deze dag aan. Ze volgen de volgorde waarin je ze toevoegt.';

  @override
  String routineOfDay(int n, int total) {
    return '$n van $total vandaag';
  }

  @override
  String get nextToday => 'Hierna vandaag';

  @override
  String get planAboutMe => 'Over mij:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age jaar, $height lang, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Ik wil $n dagen per week trainen.';
  }

  @override
  String get planNoHistory =>
      'Nog geen trainingen gelogd: behandel me als beginner en houd volume en gewichten voorzichtig.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen in de laatste 30 dagen.',
      one: '1 training in de laatste 30 dagen.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Beste recente sets';

  @override
  String get planAskFirst =>
      'Als je mijn doel (kracht, spiermassa, vetverlies of algemene fitheid) of de duur van een sessie niet weet, vraag het me eerst in één kort bericht. Antwoord daarna alleen met JSON.';

  @override
  String get backToTop => 'Naar boven';

  @override
  String get deleteExerciseTitle => 'Deze oefening verwijderen?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" wordt uit je bibliotheek en routines gehaald. Je eerdere sets blijven bewaard.';
  }

  @override
  String get exportForStravaHint =>
      'Upload het in een browser op strava.com/upload/select (de Strava-app kan geen bestanden importeren). Het verschijnt als krachttraining met je sets.';

  @override
  String get manualStartTime => 'Starttijd';

  @override
  String get manualDuration => 'Duur';

  @override
  String get manualDurationUnset => 'Duur invullen';

  @override
  String get stravaRow => 'Exporteren naar Strava';

  @override
  String get stravaBeta => 'BÈTA';

  @override
  String get stravaIntro =>
      'Kies een training voor Strava. Je krijgt een .fit-bestand: upload het in een browser op strava.com/upload/select en het verschijnt als krachttraining met je sets.';

  @override
  String get stravaEmpty => 'Nog geen trainingen om te exporteren.';

  @override
  String get tapToPause => 'Tik om te pauzeren';

  @override
  String get holdPausedHint => 'Gepauzeerd · tik om verder te gaan';

  @override
  String get finishHoldNow => 'Set nu afronden';

  @override
  String get barWeightExercise => 'Gewicht van stang of slede';

  @override
  String get barWeightHint => 'Gebruikt door de schijvencalculator';

  @override
  String get barWeightCustom => 'Eigen · tik om te wissen';

  @override
  String get groupRename => 'Groep hernoemen';

  @override
  String get groupUngroup => 'Groep opheffen, routines houden';

  @override
  String get groupDeleteAll => 'Groep en routines verwijderen';

  @override
  String groupDeleteTitle(String name) {
    return '“$name” verwijderen?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count worden verwijderd. Je trainingsgeschiedenis blijft bewaard.';
  }

  @override
  String get tplRr =>
      'De klassieker van r/bodyweightfitness: drie dagen per week het hele lichaam. Ga een stap verder als het makkelijk wordt.';

  @override
  String get levelUpKicker => 'VOLGENDE STAP';

  @override
  String levelUpBody(int reps, String name) {
    return 'Twee trainingen op rij 3×$reps bij $name. Klaar voor de volgende stap?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Vervangen in $routine';
  }

  @override
  String get levelUpSee => 'Bekijk hoe het moet';

  @override
  String get levelUpLater => 'Nu niet';

  @override
  String get levelUpStay => 'Deze houden';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name staat nu in $routine';
  }

  @override
  String get levelUpStayed => 'Geen stap-tips meer voor deze';

  @override
  String get levelHintsSetting => 'Volgende stap voorstellen';

  @override
  String get heatmapLabelsSetting => 'Dagen en maanden op de activiteitenkaart';

  @override
  String get rmPercent => 'PERCENTAGE';

  @override
  String rmAtPercent(String pct) {
    return '$pct van je max';
  }

  @override
  String get copyWorkout => 'Kopiëren als tekst';

  @override
  String get goalSet => 'Doel instellen';

  @override
  String get goalTargetReps => 'DOEL-HERHALINGEN';

  @override
  String goalToGo(String value) {
    return 'Nog $value';
  }

  @override
  String get goalReached => 'Doel bereikt';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nog $n dagen',
      one: 'Nog 1 dag',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Datum verstreken';

  @override
  String get goalDeadline => 'DEADLINE';

  @override
  String get goalNoDeadline => 'Geen deadline';

  @override
  String get goalRemove => 'Doel verwijderen';

  @override
  String get exerciseNameMissing => 'Geef het een naam';

  @override
  String get aliasesLabel => 'Ook wel (optioneel)';

  @override
  String get aliasesHint => 'Andere namen, gescheiden door komma’s';

  @override
  String alsoCalled(String names) {
    return 'Ook: $names';
  }

  @override
  String get addToRoutine => 'Toevoegen aan routine';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In $n routines',
      one: 'In 1 routine',
      zero: 'Nog in geen enkele routine',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Zit er al in';

  @override
  String get restInRoutine => 'Rust in deze routine';

  @override
  String get restInRoutineHint => 'Zelfde als bij de oefening';

  @override
  String get restInRoutineReset => 'Alleen hier · tik om terug te zetten';

  @override
  String get swapExercise => 'Oefening wisselen';

  @override
  String get swapShort => 'Wisselen';

  @override
  String swapHint(String name) {
    return 'In plaats van $name, alleen vandaag. Aan het eind kun je hem in de routine houden.';
  }

  @override
  String get swapKeepsDone =>
      'Gedane sets blijven staan; de nieuwe gaat verder met de rest.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Zelfde spier · $muscle';
  }

  @override
  String get swapDoneBefore => 'Eerder gedaan';

  @override
  String get multiPlanSettingHint => 'Meer dan één routine op dezelfde weekdag';

  @override
  String get levelHintsHint => 'Stelt de zwaardere versie voor';

  @override
  String get focusCardHint => 'De routine van vandaag, bovenaan op Start';

  @override
  String get gamificationHint => 'Medailles, level en feestje';

  @override
  String get exerciseSettings => 'Instellingen van deze oefening';

  @override
  String get exerciseSettingsHint => 'Rust, progressie, warming-up en meer';

  @override
  String get appIcon => 'App-pictogram';

  @override
  String get appIconHint => 'Hoe GymMane eruitziet op je startscherm';

  @override
  String get appIconColors => 'Kleuren';

  @override
  String get appIconDesigns => 'Ontwerpen';

  @override
  String get appIconNote =>
      'Het kan een paar seconden duren voordat je startscherm de wijziging toont.';

  @override
  String get appIconDefault => 'Origineel';

  @override
  String get appIconLight => 'Licht';

  @override
  String get appIconSand => 'Zand';

  @override
  String get appIconGraphite => 'Grafiet';

  @override
  String get appIconSage => 'Salie';

  @override
  String get appIconNight => 'Nacht';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medaille';

  @override
  String get appIconGlass => 'Glas';

  @override
  String get appIconStopwatch => 'Stopwatch';

  @override
  String get appIconMarble => 'Marmer';

  @override
  String get nfcRow => 'NFC-sticker';

  @override
  String get nfcRowHint =>
      'Houd je telefoon ertegen en zie de training van vandaag';

  @override
  String get nfcTitle => 'NFC-sticker';

  @override
  String get nfcSubtitle => 'Eén sticker voor de hele week';

  @override
  String get nfcPoint1 => 'De training van vandaag, klaar';

  @override
  String get nfcPoint1Body =>
      'Houd je telefoon ertegen en de routine van vandaag opent met de oefeningen. Je start hem als je er klaar voor bent.';

  @override
  String get nfcPoint2 => 'Op rustdagen zegt hij het';

  @override
  String get nfcPoint2Body =>
      'Is het vandaag een rustdag, dan zie je dat, en je kunt toch trainen als je wilt.';

  @override
  String get nfcPoint3 => 'Eén keer beschrijven';

  @override
  String get nfcPoint3Body =>
      'Pas je plan aan wanneer je wilt: de sticker opent altijd wat er die dag gepland staat.';

  @override
  String get nfcUse => 'Sticker gebruiken';

  @override
  String get nfcUseHint => 'Staat het uit, dan doet de sticker niets';

  @override
  String get nfcWrite => 'Sticker beschrijven';

  @override
  String get nfcOn => 'Aan';

  @override
  String get nfcOff => 'Uit';

  @override
  String get todayRestBody =>
      'Rust hoort bij het plan. Je spieren groeien terwijl je herstelt.';

  @override
  String get todayNotNow => 'Niet nu';

  @override
  String get nfcWaitTitle => 'Houd de sticker tegen je telefoon';

  @override
  String get nfcWaitBody =>
      'Houd hem tegen de achterkant van je telefoon, bij de camera, tot hij trilt.';

  @override
  String get nfcTip =>
      'Elke NTAG213-, 215- of 216-sticker werkt. Ze komen het meest voor en kosten heel weinig.';

  @override
  String get nfcDoneTitle => 'Sticker klaar';

  @override
  String get nfcDoneBody =>
      'Plak hem waar je hem ziet als je aankomt: je sporttas, fles of kluisje.';

  @override
  String get nfcOffTitle => 'NFC staat uit';

  @override
  String get nfcOffBody =>
      'Zet NFC aan in de instellingen van je telefoon om de sticker te beschrijven.';

  @override
  String get nfcOpenSettings => 'Instellingen openen';

  @override
  String get nfcFailTitle => 'Beschrijven mislukt';

  @override
  String get nfcErrLocked =>
      'Deze sticker is vergrendeld en kan niet worden beschreven.';

  @override
  String get nfcErrSmall =>
      'Het past niet op deze sticker. Gebruik een NTAG213 of groter.';

  @override
  String get nfcErrLost =>
      'De sticker bewoog voordat het klaar was. Houd hem stil en probeer het opnieuw.';

  @override
  String get nfcErrUnsupported =>
      'Deze sticker wordt niet ondersteund. Gebruik een NTAG213, 215 of 216.';

  @override
  String get nfcRetry => 'Opnieuw proberen';

  @override
  String get raceTitle => 'Tegen je vorige sessie';

  @override
  String raceSince(String date) {
    return 'Vergeleken met $date';
  }

  @override
  String get raceAhead => 'Je ligt voor';

  @override
  String get raceBehind => 'Nog aan het inhalen';

  @override
  String get raceEven => 'Gelijk op';

  @override
  String get raceToday => 'Vandaag';

  @override
  String get raceThen => 'Toen';

  @override
  String get raceHint =>
      'Alleen dezelfde sets worden vergeleken: heb je er 2 gedaan, dan met je eerste 2 van die dag.';

  @override
  String get placeActiveNow => 'Je bent hier';

  @override
  String get placeTapToUse => 'tik om hier te trainen';

  @override
  String get intervalDays => 'dagen';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target dagen';
  }

  @override
  String get toolNameRpe => 'Gewicht op RPE';

  @override
  String get toolTitleRpe => 'Gewicht op RPE';

  @override
  String get toolDescRpe => 'Welk gewicht voor de inspanning die je wilt';

  @override
  String get toolNameDots => 'Krachtniveau';

  @override
  String get toolTitleDots => 'Krachtniveau (DOTS)';

  @override
  String get toolDescDots => 'Je kracht voor je lichaamsgewicht';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Voor $reps herhalingen op RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Een set die je net deed';

  @override
  String get rpeGoal => 'Wat je wilt doen';

  @override
  String rpeOneRmLine(String value) {
    return 'Geschatte 1RM: $value';
  }

  @override
  String get rpeExplain =>
      'RPE 10 betekent dat er geen meer in zat; 8 dat je er nog twee had.';

  @override
  String get dotsBestLifts => 'Je beste lifts';

  @override
  String get dotsSquat => 'SQUAT';

  @override
  String get dotsBench => 'BANKDRUKKEN';

  @override
  String get dotsDeadlift => 'DEADLIFT';

  @override
  String dotsTotalLine(String value) {
    return 'Totaal: $value';
  }

  @override
  String get dotsExplain =>
      'Vergelijkt je kracht met die van iedereen, wat ze ook wegen. Gebruik je beste enkele herhaling of je geschatte 1RM.';

  @override
  String get dotsLevel0 => 'Beginner';

  @override
  String get dotsLevel1 => 'Gemiddeld';

  @override
  String get dotsLevel2 => 'Gevorderd';

  @override
  String get dotsLevel3 => 'Zeer gevorderd';

  @override
  String get dotsLevel4 => 'Elite';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks-score';

  @override
  String get toolDescWilks => 'De klassieke powerliftingscore';

  @override
  String get wilksExplain =>
      'De klassieke powerliftingformule. DOTS verving hem in 2020, maar veel wedstrijden en ranglijsten gebruiken hem nog.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Vetvrije-massa-index';

  @override
  String get toolDescFfmi => 'Hoeveel spier voor je lengte';

  @override
  String get ffmiBodyFat => 'LICHAAMSVET';

  @override
  String ffmiLeanLine(String value) {
    return 'Vetvrije massa: $value';
  }

  @override
  String get ffmiExplain =>
      'Zoals BMI, maar zonder vet: alleen je vetvrije massa telt. Aangepast aan je lengte, zodat lange en korte mensen eerlijk te vergelijken zijn.';

  @override
  String get ffmiLevel0 => 'Onder gemiddeld';

  @override
  String get ffmiLevel1 => 'Gemiddeld';

  @override
  String get ffmiLevel2 => 'Boven gemiddeld';

  @override
  String get ffmiLevel3 => 'Uitstekend';

  @override
  String get ffmiLevel4 => 'Uitzonderlijk';

  @override
  String get rpeEffortLabel => 'Inspanning (RPE)';

  @override
  String get restRowHint =>
      'Tussen sets, tenzij de oefening een eigen rust heeft';

  @override
  String get effortRowHint => 'Noteer RPE of RIR bij elke set';

  @override
  String get countdownHint => '3, 2, 1 voor de eerste set';

  @override
  String get keepScreenOnHint => 'Het scherm blijft aan tijdens het trainen';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing =>
      'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint =>
      'De tekening van de oefening tijdens de training';

  @override
  String get demoLoopRowHint => 'Of de animatie herhaalt of stopt';

  @override
  String get trainReminderRowHint => 'Een herinnering op trainingsdagen';

  @override
  String get alarmSoundRowHint => 'Wat er klinkt als de rust voorbij is';

  @override
  String get alarmStyleRowHint => 'Of hij afgaat in stille modus';

  @override
  String get recommendedRowHint => 'Oefeningen die we op Start voorstellen';

  @override
  String get weightStepSetting => 'Gewichtsstap';

  @override
  String get weightStepHint => 'Wat de knoppen − en + toevoegen';

  @override
  String get prBestWorkout => 'Beste training';

  @override
  String get mergeExercise => 'Samenvoegen';

  @override
  String mergeExerciseInto(String name) {
    return '$name samenvoegen met…';
  }

  @override
  String get mergeExerciseTitle => 'Oefeningen samenvoegen?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'De hele geschiedenis van ‘$from’ gaat naar ‘$to’. ‘$from’ blijft in je bibliotheek. Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get mergedToast => 'Geschiedenis samengevoegd';

  @override
  String get nutrition => 'Voeding';

  @override
  String get nutritionHomeEmpty => 'Water, eiwit en calorieën';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g eiwit';
  }

  @override
  String get nutritionToday => 'Vandaag';

  @override
  String get nutritionYesterday => 'Gisteren';

  @override
  String get nutritionGoals => 'Dagdoelen';

  @override
  String get kcalLabel => 'CALORIEËN';

  @override
  String get kcalOver => 'te veel';

  @override
  String get waterLabel => 'WATER';

  @override
  String get waterDone => 'Doel gehaald';

  @override
  String get waterCustom => 'Andere hoeveelheid';

  @override
  String get glassSize => 'Glasgrootte';

  @override
  String get supplementsLabel => 'SUPPLEMENTEN';

  @override
  String get supplementsEmpty =>
      'Tik er een aan om toe te voegen, of + voor je eigen.';

  @override
  String get addSupplement => 'Nieuw supplement';

  @override
  String get supplementNameHint => 'Creatine, vitamine D…';

  @override
  String removeSupplementTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get removeSupplementBody =>
      'De dagen waarop je het afvinkte gaan mee.';

  @override
  String get suppCreatine => 'Creatine';

  @override
  String get suppVitaminD => 'Vitamine D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => 'Magnesium';

  @override
  String get suppMultivitamin => 'Multivitamine';

  @override
  String get suppCaffeine => 'Cafeïne';

  @override
  String get myFoods => 'Mijn voedingsmiddelen';

  @override
  String get newFood => 'Nieuw voedingsmiddel';

  @override
  String get editFood => 'Voedingsmiddel bewerken';

  @override
  String get foodNameHint => 'Whey, havermout, brood…';

  @override
  String get servingLabel => 'PORTIE';

  @override
  String get servingHint => '1 schepje · 30 g';

  @override
  String get perServing => 'PER PORTIE';

  @override
  String get servingsLabel => 'Porties';

  @override
  String get foodPhotoHint => 'Op een effen achtergrond wordt het een sticker.';

  @override
  String get cutoutWorking => 'Uitknippen…';

  @override
  String get cutoutTry => 'Uitknippen';

  @override
  String get cutoutKeep => 'Hele foto';

  @override
  String deleteFoodTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get deleteFoodBody =>
      'Het verdwijnt uit je voedingsmiddelen. Wat je al noteerde blijft.';

  @override
  String get mealBreakfast => 'Ontbijt';

  @override
  String get mealLunch => 'Lunch';

  @override
  String get mealDinner => 'Avondeten';

  @override
  String get mealSnacks => 'Tussendoortjes';

  @override
  String get nothingLogged => 'Nog niets genoteerd.';

  @override
  String addToMeal(String meal) {
    return 'Toevoegen aan $meal';
  }

  @override
  String get quickAdd => 'Snel toevoegen';

  @override
  String get quickAddHint =>
      'Alleen de cijfers, zonder een voedingsmiddel op te slaan.';

  @override
  String get quickAddName => 'Wat was het? (optioneel)';

  @override
  String get logFood => 'Toevoegen';

  @override
  String loggedToast(String meal) {
    return 'Toegevoegd aan $meal';
  }

  @override
  String get entryRemoved => 'Verwijderd';

  @override
  String get goalsFromProfile => 'Berekenen vanuit mijn profiel';

  @override
  String get goalsFromProfileHint =>
      'Calorieën uit je profiel, 1,8 g eiwit en 35 ml water per kg lichaamsgewicht.';

  @override
  String get kcalEaten => 'Gegeten';

  @override
  String get kcalRemaining => 'Over';

  @override
  String waterTapHint(String amount) {
    return 'Tik op het glas: + $amount';
  }

  @override
  String get shakeEmpty => 'Tik om je shake te kiezen';

  @override
  String shakeTapHint(String name) {
    return 'Tik: + $name';
  }

  @override
  String get shakePick => 'Jouw shake';

  @override
  String get shakePickHint =>
      'Tik op het glas en hij wordt in één keer genoteerd.';

  @override
  String get proteinLetter => 'E';

  @override
  String get carbsLetter => 'K';

  @override
  String get fatLetter => 'V';

  @override
  String get addBurnedLabel => 'Verbrande calorieën optellen';

  @override
  String get addBurnedHint =>
      'Verbrande calorieën worden geschat uit je trainingsduur en lichaamsgewicht.';

  @override
  String get amountLabel => 'Hoeveelheid';

  @override
  String amountIn(String unit) {
    return 'Hoeveelheid ($unit)';
  }

  @override
  String get bodyweightLabel => 'Gewicht';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voedingsmiddelen gekopieerd',
      one: '1 voedingsmiddel gekopieerd',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Wat je al noteerde blijft zoals het is.';

  @override
  String get fiberLabel => 'Vezels';

  @override
  String get sugarLabel => 'Suiker';

  @override
  String get sodiumLabel => 'Natrium';

  @override
  String get foodDatabase => 'Voedingsdatabase';

  @override
  String get kcalBurned => 'Verbrand';

  @override
  String get mealOptions => 'Maaltijdopties';

  @override
  String get moreNutrients => 'Vezels, suiker en natrium';

  @override
  String ofGoal(int goal, String unit) {
    return 'van $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'per 100 $unit';
  }

  @override
  String get perServingShort => 'per portie';

  @override
  String get foodCategory => 'CATEGORIE';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stuks',
      one: '1 stuk',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plakken',
      one: '1 plak',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schepjes',
      one: '1 schepje',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eetlepels',
      one: '1 eetlepel',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count theelepels',
      one: '1 theelepel',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count koppen',
      one: '1 kop',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count glazen',
      one: '1 glas',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Recent';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voedingsmiddelen',
      one: '1 voedingsmiddel',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Hernoemen';

  @override
  String get repeatFrom => 'Herhalen van';

  @override
  String get repeatNone =>
      'Op andere dagen staat voor deze maaltijd nog niets.';

  @override
  String get restDayGoals => 'Andere doelen op rustdagen';

  @override
  String get trainingDays => 'Trainingsdagen';

  @override
  String get restDays => 'Rustdagen';

  @override
  String get trainingDay => 'Trainingsdag';

  @override
  String get saveAsMeal => 'Opslaan als maaltijd';

  @override
  String get savedMealNameHint => 'bv. Vast ontbijt';

  @override
  String get savedMealToast => 'Maaltijd opgeslagen';

  @override
  String get savedMeals => 'Opgeslagen maaltijden';

  @override
  String get searchFoodsHint => 'Voedingsmiddelen zoeken';

  @override
  String get searchFoodsEmpty =>
      'Zoek tussen meer dan 500 voedingsmiddelen met foto, of maak je eigen.';

  @override
  String searchFoodsNone(String query) {
    return 'Niets gevonden voor ‘$query’. Maak het aan als eigen voedingsmiddel.';
  }

  @override
  String get servingWeight => 'GRAM';

  @override
  String get weekAverage => 'Deze week';

  @override
  String get weekAvgEnergy => 'Gemiddeld per dag';

  @override
  String get weekAvgProtein => 'Eiwit per dag';

  @override
  String get weekEnergyOnTarget => 'Calorieën op doel';

  @override
  String get weekProteinOnTarget => 'Eiwit op doel';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g eiwit per dag';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met van $days dagen op doel';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen genoteerd',
      one: '1 dag genoteerd',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Nog niets genoteerd';

  @override
  String get weekOnTargetHint =>
      'Op doel: calorieën binnen 10 % van het doel en minstens 90 % van het eiwit.';

  @override
  String get weightGoalLabel => 'Streefgewicht';

  @override
  String weightGoalTitle(String unit) {
    return 'Streefgewicht ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Doel $weight';
  }

  @override
  String get weightGoalNone => 'Houd vast om een doel te zetten';

  @override
  String get weightGoalReached => 'Doel gehaald';

  @override
  String weightToLose(String weight) {
    return 'Nog $weight eraf';
  }

  @override
  String weightToGain(String weight) {
    return 'Nog $weight erbij';
  }

  @override
  String get aminoHis => 'histidine';

  @override
  String get aminoIle => 'isoleucine';

  @override
  String get aminoLeu => 'leucine';

  @override
  String get aminoLys => 'lysine';

  @override
  String get aminoSaa => 'methionine';

  @override
  String get aminoAaa => 'fenylalanine';

  @override
  String get aminoThr => 'threonine';

  @override
  String get aminoTrp => 'tryptofaan';

  @override
  String get aminoVal => 'valine';

  @override
  String get animalProtein => 'Dierlijk eiwit';

  @override
  String get proteinQuality => 'Eiwitkwaliteit';

  @override
  String get qualityComplete => 'Volledig';

  @override
  String get qualityAlmost => 'Bijna volledig';

  @override
  String get qualityIncomplete => 'Onvolledig';

  @override
  String get qualityNoData => 'Nog geen gegevens';

  @override
  String get qualityNoDataHint =>
      'Noteer voedingsmiddelen uit de database om je aminozuren te zien.';

  @override
  String get qualityAllCovered =>
      'Alle negen essentiële aminozuren zijn gedekt.';

  @override
  String qualityLimiting(String amino) {
    return 'Te weinig $amino. Combineer met voedingsmiddelen die er rijk aan zijn.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Berekend op $pct % van je eiwit: eigen voedingsmiddelen hebben geen aminozuurgegevens.';
  }

  @override
  String get fatTypes => 'Soorten vet';

  @override
  String get fatSaturated => 'Verzadigd';

  @override
  String get fatMono => 'Enkelv.';

  @override
  String get fatPoly => 'Meerv.';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Verzadigd $grams g van max. $limit g (10 % van de calorieën)';
  }

  @override
  String get sugarSodium => 'Suiker en natrium';

  @override
  String get shakeCard => 'Eiwitshake';

  @override
  String get mealOther => 'Maaltijd';

  @override
  String get mealAdd => 'Maaltijd toevoegen';

  @override
  String get mealAddHint => 'bv. Pre-workout';

  @override
  String get mealsOfDay => 'Maaltijden van de dag';

  @override
  String get mealsHint =>
      'Maak er zoveel als je wilt. Verwijder je er een, dan gaat de inhoud naar die erboven.';

  @override
  String get trackersTitle => 'Aanpassen';

  @override
  String get trackersHint => 'Laat alleen zien wat je wilt bijhouden.';

  @override
  String get trackersDaily => 'Dagoverzicht';

  @override
  String get trackersDetail => 'In detail';

  @override
  String get trackersCards => 'Kaarten';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Nieuwe batch';

  @override
  String get prepNew => 'Nieuwe batch';

  @override
  String get prepEdit => 'Batch bewerken';

  @override
  String get prepHint =>
      'Noteer de hele pan één keer en eet hem beetje bij beetje op.';

  @override
  String get prepEmpty =>
      'Voor meerdere dagen gekookt? Noteer het één keer en zeg dan alleen hoeveel van de rest je at.';

  @override
  String get prepNameHint => 'bv. Kip met rijst';

  @override
  String get prepDefaultName => 'Batch';

  @override
  String get prepIngredients => 'Ingrediënten';

  @override
  String get prepAddIngredient => 'Ingrediënt toevoegen';

  @override
  String get prepCookedWeight => 'GEWICHT GEKOOKT';

  @override
  String prepCookedHint(String grams) {
    return 'Weeg de pan gekookt voor exacte cijfers. Leeg = totaal rauw gewicht ($grams g).';
  }

  @override
  String get prepNeedWeight =>
      'Vul het gekookte gewicht in: sommige ingrediënten hebben geen grammen.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Nog $left van $total';
  }

  @override
  String get prepOfWhatsLeft => '% van de rest';

  @override
  String get prepAll => 'Alles';

  @override
  String prepLogAmount(String grams) {
    return '$grams noteren';
  }

  @override
  String get prepWeighLeft => 'Rest wegen';

  @override
  String get prepFinished => 'Deze batch is op.';

  @override
  String get approxValues => 'Ongeveer';

  @override
  String get editValues => 'Waarden bewerken';

  @override
  String get editValuesHint =>
      'Verandert alleen deze notitie. Om het voedingsmiddel voortaan te corrigeren, bewerk je het bij Mijn voedingsmiddelen.';

  @override
  String get editLibraryHint =>
      'Wordt opgeslagen als eigen voedingsmiddel, met dezelfde foto';

  @override
  String per100Line(String energy, String unit) {
    return '$energy per 100 $unit';
  }

  @override
  String get rawLabel => 'Rauw';

  @override
  String get cookedLabel => 'Gekookt';

  @override
  String get rawHint => 'Gewicht voor het koken';

  @override
  String cookedHint(String factor) {
    return 'Gewicht gekookt (×$factor het rauwe gewicht)';
  }

  @override
  String get servingsUnit => 'porties';

  @override
  String logAmount(String energy) {
    return 'Noteren · $energy';
  }

  @override
  String get catFruit => 'Fruit';

  @override
  String get catVeg => 'Groente';

  @override
  String get catMeat => 'Vlees';

  @override
  String get catFish => 'Vis';

  @override
  String get catEgg => 'Eieren';

  @override
  String get catDairy => 'Zuivel';

  @override
  String get catGrain => 'Granen';

  @override
  String get catBakery => 'Brood';

  @override
  String get catLegume => 'Peulvruchten';

  @override
  String get catNut => 'Noten';

  @override
  String get catOil => 'Oliën';

  @override
  String get catPantry => 'Voorraad';

  @override
  String get catDrink => 'Dranken';

  @override
  String get catSauce => 'Sauzen';

  @override
  String get catSpice => 'Kruiden';

  @override
  String get searchFoodsPrompt => 'Wat heb je gegeten?';

  @override
  String get shelfEmpty =>
      'Zoek een voedingsmiddel of maak een foto van het jouwe: wat je het vaakst noteert verschijnt hier.';

  @override
  String get repeatEntry => 'Nog eens';

  @override
  String get notifSuppChannel => 'Supplementen';

  @override
  String get notifSuppChannelWhy =>
      'Dagelijkse herinnering voor je supplementen';

  @override
  String get energySplit => 'Waar de calorieën vandaan komen';

  @override
  String get typicalServing => 'Gangbare portie';

  @override
  String cookedYieldLine(String factor) {
    return 'Weegt $factor× het rauwe gewicht';
  }

  @override
  String get readyDishes => 'Gerechten';

  @override
  String weightLastLine(String weight) {
    return 'Laatste weging $weight';
  }

  @override
  String get proteinAnimalShort => 'Dierlijk';

  @override
  String get proteinPlantShort => 'Plantaardig';

  @override
  String kcalFromMacros(String value) {
    return 'Deze macro\'s komen uit op ongeveer $value';
  }

  @override
  String get useValue => 'Gebruiken';

  @override
  String get suppRowHint => 'Tik om af te vinken · houd vast voor details';

  @override
  String get suppPhoto => 'Foto';

  @override
  String get suppDose => 'Dosis';

  @override
  String get suppDoseHint => '5 g, 2 capsules…';

  @override
  String get suppRemind => 'Herinner me';

  @override
  String mealPlanDefault(int n) {
    return 'Plan $n';
  }

  @override
  String get mealPlansTitle => 'Maaltijdplannen';

  @override
  String get mealPlanNew => 'Nieuw plan';

  @override
  String fromPlan(String name) {
    return 'Uit $name';
  }

  @override
  String get logPlan => 'Vastleggen';

  @override
  String get planFromDay => 'Deze dag kopiëren';

  @override
  String get planNewHint =>
      'Plan je dagen zoals je routines en leg daarna een hele maaltijd vast met één tik.';

  @override
  String get planLogDay => 'Lege maaltijden vastleggen';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n voedingsmiddelen vastgelegd',
      one: '1 voedingsmiddel vastgelegd',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Geen plan';

  @override
  String get planWeekHint => 'Tik op een dag om er een plan aan te geven.';

  @override
  String get planDuplicate => 'Dupliceren';

  @override
  String planDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get planDeleteBody =>
      'Je routines blijven. Alleen deze opgeslagen week wordt verwijderd.';

  @override
  String get sectionBeta => 'Bèta';

  @override
  String get nutritionBeta => 'Voeding';

  @override
  String get nutritionBetaHint => 'Maaltijden, water en supplementen';

  @override
  String get nutritionAboutTitle => 'Over voeding';

  @override
  String get nutritionAboutSub => 'Wat het is, en wat het nooit wordt.';

  @override
  String get nutritionAboutWhatTitle => 'Onderdeel van je training';

  @override
  String get nutritionAboutWhat =>
      'Een eenvoudige manier om maaltijden, water, eiwit en supplementen bij te houden, direct naast je workouts. GymMane is in de eerste plaats een gym-app: voeding is er zodat je alles op één plek hebt, niet om een echte dieet-app te vervangen.';

  @override
  String get nutritionAboutScanTitle => 'Geen scanner, nooit';

  @override
  String get nutritionAboutScan =>
      'Een barcode scannen en alles vanzelf ingevuld krijgen zou handig zijn. Maar daarvoor zijn internet en een enorme online voedingsdatabase nodig, en wat je eet komt op de servers van iemand anders terecht. Die gegevens laten zien wanneer je eet, wat je eet en hoe je voor je lichaam zorgt, en ze kunnen voor reclame worden gebruikt of bij grote bedrijven belanden. Daarom is er geen scanner, en die komt er ook niet.';

  @override
  String get nutritionAboutLocalTitle => 'Alles op je telefoon';

  @override
  String get nutritionAboutLocal =>
      'De app bevat meer dan 500 voedingsmiddelen met foto. Je kunt je eigen toevoegen, hun foto’s veranderen en hun waarden aanpassen. Alles blijft op je telefoon, net als de rest van GymMane.';

  @override
  String get nutritionAboutBetaTitle => 'Nog in bèta';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Mis je iets? Stel het voor op GitHub. Alleen geen scanner of grotere voedingsdatabase: naast je privacy zou de app er veel zwaarder van worden. Heb je voeding niet nodig? Zet het uit in Instellingen, je gegevens blijven bewaard.';

  @override
  String get nutritionAboutSuggest => 'Idee voorstellen';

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
  String get nutritionAboutOk => 'Begrepen';

  @override
  String get planShare => 'Delen';

  @override
  String get planImport => 'Plan importeren';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plannen geïmporteerd',
      one: '1 plan geïmporteerd',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Dit bestand bevat geen maaltijdplannen.';

  @override
  String get planMoveUp => 'Omhoog';

  @override
  String get planMoveDown => 'Omlaag';

  @override
  String get cutoutEdit => 'Uitsnede bijwerken';

  @override
  String get cutoutEditHint =>
      'Sleep om te wissen of terug te zetten. Tik op een gebied om het helemaal weg te halen of terug te zetten. Knijp om te zoomen.';

  @override
  String get cutoutErase => 'Wissen';

  @override
  String get cutoutRestore => 'Terugzetten';

  @override
  String get cutoutReset => 'Terug naar automatisch';

  @override
  String get cutoutByHand => 'Met de hand uitsnijden';

  @override
  String notifSuppTitleFor(String names) {
    return 'Tijd om in te nemen: $names';
  }

  @override
  String get notifSuppTap =>
      'Vink het af in GymMane zodra je het hebt ingenomen.';

  @override
  String get suppNoneToday => 'Vandaag niets in te nemen.';

  @override
  String get suppOtherDays => 'Andere dagen';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Elke $n dagen',
      one: 'Elke dag',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Elke dag';

  @override
  String suppFromDate(String date) {
    return 'vanaf $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'tot $date';
  }

  @override
  String get suppSomeDays => 'Sommige dagen';

  @override
  String get suppEveryShort => 'Elke X dagen';

  @override
  String get suppWhen => 'Wanneer';

  @override
  String get suppEveryLead => 'Elke';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'dagen',
      one: 'dag',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Begint';

  @override
  String get suppEnds => 'Eindigt';

  @override
  String get suppTomorrow => 'Morgen';

  @override
  String get suppPickDate => 'Kies een datum';

  @override
  String get suppNever => 'Nooit';

  @override
  String get suppOneWeek => 'Over 1 week';

  @override
  String get suppOneMonth => 'Over 1 maand';

  @override
  String get planPickHint =>
      'Kies het plan voor deze dag of maak een nieuw plan.';

  @override
  String planSetForDay(String day) {
    return 'Plan ingesteld voor $day';
  }

  @override
  String get planSaved => 'Plan opgeslagen';

  @override
  String get planDiscardTitle => 'Wijzigingen weggooien?';

  @override
  String get planDiscardBody => 'Wat je hebt veranderd wordt niet opgeslagen.';

  @override
  String get planDiscard => 'Weggooien';

  @override
  String get planEdit => 'Plan bewerken';

  @override
  String get planNameHint => 'Zomer, reis…';

  @override
  String get planDaysQuestion => 'Welke dagen?';

  @override
  String get planDaysHint =>
      'Op die dagen verschijnt het bij Voeding, zodat je het met één tik vastlegt.';

  @override
  String get planDaysNone =>
      'Kies minstens één dag, anders verschijnt het nergens.';

  @override
  String get planNothingToLog => 'Die maaltijden zijn al vastgelegd';

  @override
  String get planSave => 'Plan opslaan';

  @override
  String get planToday => 'Plan van vandaag';

  @override
  String get planLogRest => 'De rest vastleggen';

  @override
  String get dishNew => 'Mijn gerecht maken';

  @override
  String get dishNewHint =>
      'Kies ingrediënten en hoeveelheden, sla het op en leg het met één tik vast.';

  @override
  String get dishEdit => 'Gerecht bewerken';

  @override
  String get dishNameHint => 'Bijv. Linzen van mama';

  @override
  String get dishIngredients => 'Ingrediënten';

  @override
  String get dishEmptyHint =>
      'Voeg toe wat erin gaat, met de hoeveelheid die je meestal eet.';

  @override
  String get dishSave => 'Gerecht opslaan';

  @override
  String get dishNeedsName => 'Geef het een naam';

  @override
  String get dishNeedsItems => 'Voeg minstens één ingrediënt toe';

  @override
  String get suppHistory => 'Laatste 14 dagen';

  @override
  String suppTakenOf(int n, int total) {
    return '$n van $total ingenomen';
  }

  @override
  String get suppNoReminder => 'Geen herinnering';

  @override
  String get suppMarkTaken => 'Markeren als ingenomen';

  @override
  String get suppUnmark => 'Markering weghalen';

  @override
  String get suppEdit => 'Bewerken';

  @override
  String get mealMoveTo => 'Verplaatsen naar';

  @override
  String get mealClear => 'Maaltijd leegmaken';

  @override
  String get mealCleared => 'Maaltijd leeggemaakt';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voedingsmiddelen verplaatst',
      one: '1 voedingsmiddel verplaatst',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Hele dag herhalen';

  @override
  String createFoodNamed(String name) {
    return '‘$name’ maken';
  }

  @override
  String get entryDay => 'Dag';

  @override
  String get movedToDay => 'Verplaatst';

  @override
  String get favFoodsHint => 'Tik op ☆ bij een voedingsmiddel';

  @override
  String get favFoodsEmpty =>
      'Tik op de ster bij een voedingsmiddel om het hier te bewaren, één tik verderop.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maaltijden',
      one: '1 maaltijd',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty =>
      'Sla een maaltijd op via het •••-menu, of stel je eigen gerecht samen.';

  @override
  String get sugarLimitLabel => 'Suikerlimiet';

  @override
  String get sodiumLimitLabel => 'Natriumlimiet';

  @override
  String get waterOptions => 'Wateropties';

  @override
  String get waterNone => 'Nog geen water vastgelegd.';

  @override
  String get waterDailyGoal => 'Water per dag';

  @override
  String get trackersScreen => 'Scherm';

  @override
  String get vesselMotion => 'Bewegend water en shake';

  @override
  String get vesselMotionHint =>
      'Zet het uit als het scherm traag aanvoelt: de glazen vullen zich nog steeds, ze bewegen alleen niet meer.';

  @override
  String get planFixedWeek => 'Vaste week';

  @override
  String get planRotation => 'Rotatie';

  @override
  String get rotationTitle => 'ROTATIE';

  @override
  String get rotationHint =>
      'Je volgende is wat na je laatste training komt, welke dag het ook is.';

  @override
  String get rotationEmpty =>
      'Voeg je routines toe in de volgorde waarin je ze doet: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done van $total gedaan deze ronde';
  }

  @override
  String get rotationNext => 'Volgende';

  @override
  String get rotationAdd => 'Routines toevoegen';

  @override
  String get rotationPickHint =>
      'Ze komen in de volgorde waarin je ze aantikt.';

  @override
  String get rotationSkip => 'Naar de volgende';

  @override
  String get rotationRestart => 'Nieuwe ronde';

  @override
  String get rotationMakeNext => 'Maak dit de volgende';

  @override
  String get rotationRemove => 'Uit de rotatie halen';

  @override
  String rotationPlace(int n, int total) {
    return '$n van $total in de rotatie';
  }

  @override
  String get moveToDay => 'Naar een andere dag';

  @override
  String get moveToDayHint => 'Alleen deze keer; je weekplan blijft hetzelfde.';

  @override
  String get movedToast => 'Training verplaatst';

  @override
  String get backToPlan => 'Terug naar het weekplan';

  @override
  String get tomorrow => 'Morgen';

  @override
  String get untrainedTab => 'Ongetraind';

  @override
  String get untrainedRecent => 'Recent';

  @override
  String get untrainedLong => 'Lang geleden';

  @override
  String untrainedWaiting(String list) {
    return 'Het langst niet getraind: $list';
  }

  @override
  String get untrainedAllRecent => 'Elke spier heeft deze week gewerkt. Mooi.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen geleden',
      one: 'Gisteren getraind',
      zero: 'Vandaag getraind',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Nog niet getraind';

  @override
  String get layoutSetting => 'Trainingsweergave';

  @override
  String get layoutCards => 'Kaarten';

  @override
  String get layoutList => 'Lijst';

  @override
  String get layoutHint =>
      'Kaarten tonen één oefening tegelijk. De lijst toont de hele training op één scherm, set na set.';

  @override
  String get layoutRowHint => 'Eén oefening tegelijk of alles als lijst';

  @override
  String get previousCol => 'VORIGE';

  @override
  String get usePrevious => 'Waarden van vorige keer gebruiken';

  @override
  String get skipShort => 'Overslaan';

  @override
  String get moveUp => 'Omhoog';

  @override
  String get moveDown => 'Omlaag';

  @override
  String get widgetNutritionOff =>
      'Zet Voeding aan in Instellingen › Bèta om deze widget te gebruiken.';

  @override
  String get widgetNutritionOffHome =>
      'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Kies je shake';

  @override
  String get heatRangeSetting => 'Activiteitskalender';

  @override
  String get heatRangeWeeks => '12 weken';

  @override
  String get heatRangeYear => '12 maanden';

  @override
  String get heatRangeHint =>
      '12 maanden toont het hele jaar. Veeg opzij om terug te gaan, tot aan je eerste training.';

  @override
  String get pdfPlan => 'Plan als pdf';

  @override
  String get pdfPlanHint =>
      'Een strak overzicht van je week en elke routine, klaar om te printen of te sturen.';

  @override
  String get pdfExport => 'Exporteren als pdf';

  @override
  String get pdfFooter => 'Gratis, open source en offline';

  @override
  String get shakeTag => 'Het is een shake';

  @override
  String get shakeTagHint => 'Verschijnt bij Jouw shake';

  @override
  String get shakeNone => 'Markeer je shakes en alleen die verschijnen hier.';

  @override
  String get shakeMarkLabel => 'MARKEREN ALS SHAKE';

  @override
  String get shakeNew => 'Nieuwe shake';

  @override
  String get shakeUntag => 'Geen shake';

  @override
  String get pdfKicker => 'TRAININGSSCHEMA';

  @override
  String get pdfStatDays => 'DAGEN / WEEK';

  @override
  String get pdfStatMinutes => 'MIN / TRAINING';

  @override
  String pdfMinutes(int n) {
    return '≈ $n min';
  }

  @override
  String get workoutNotesTitle => 'Oefeningnotities';

  @override
  String get workoutNoteEvery => 'Elke keer';

  @override
  String get workoutNoteNext => 'Volgende keer';

  @override
  String get workoutNoteEveryHint =>
      'Verschijnt elke keer. Handig voor de stand van stoel of kabel.';

  @override
  String get workoutNoteNextHint =>
      'Verschijnt alleen de volgende keer en verdwijnt dan.';

  @override
  String workoutNoteFromLast(String date) {
    return 'Van vorige keer · $date';
  }

  @override
  String get workoutNoteHint => 'Stoel op gat 2, kabel op 19…';

  @override
  String get notePinWorkout => 'Tonen tijdens training';

  @override
  String get assistedSetting => 'Machine met ondersteuning';

  @override
  String get assistedSettingHint =>
      'Het gewicht helpt je, dus minder is beter: records en suggesties gaan omlaag.';

  @override
  String get assistedRecordHint => 'Minste hulp';

  @override
  String get trainAgainLabel => 'Nog niet getraind? Nog eens herinneren';

  @override
  String get trainAgainOff => 'Nee';

  @override
  String trainAgainAfter(int n) {
    return '+$n u';
  }

  @override
  String get trainAgainHint =>
      'Eén keer, en alleen als je die dag nog geen training hebt gelogd.';

  @override
  String get notifTrainAgainBody => 'Je kunt vandaag nog trainen.';

  @override
  String nextDeload(int n) {
    return 'lichter: $n trainingen op rij zonder alle herhalingen';
  }

  @override
  String get historyTitle => 'Geschiedenis';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n TRAININGEN',
      one: '1 TRAINING',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Geen trainingen deze maand';

  @override
  String get historyEmptyHint =>
      'Veeg opzij of gebruik de pijlen voor andere maanden.';

  @override
  String historyMore(int n) {
    return '+$n meer';
  }

  @override
  String get stopwatch => 'Stopwatch';

  @override
  String get proteinSource => 'Eiwitbron';

  @override
  String get proteinMixedShort => 'Gemengd';

  @override
  String get kcalActive => 'actief';

  @override
  String get kcalEstimated => 'geschat';

  @override
  String get kcalYours => 'jouw waarde';

  @override
  String kcalTotalRest(String value) {
    return '$value in totaal, inclusief wat je in rust verbrandt';
  }

  @override
  String get inclineLabel => 'Helling';

  @override
  String get kcalUseOwn => 'Mijn waarde gebruiken';

  @override
  String get kcalBackToEstimate => 'Terug naar de schatting';

  @override
  String get kcalNeedsData =>
      'Voeg afstand en tijd toe om de calorieën te schatten';

  @override
  String get kcalHowEstimated =>
      'Geschat op basis van afstand, tijd, helling en je gewicht (ACSM-formule).';

  @override
  String get kcalOwnTitle => 'Actieve calorieën';

  @override
  String get planMine => 'Mijn plan';

  @override
  String get planNew => 'Nieuw plan';

  @override
  String get planSaveWeek => 'Deze week opslaan';

  @override
  String get planSaveWeekHint =>
      'Bewaar de huidige week als plan om naar terug te gaan';

  @override
  String get planEmptyWeek => 'Begin een lege week';

  @override
  String get planEmptyWeekHint => 'Je huidige week blijft bewaard als plan';

  @override
  String get planName => 'Naam van het plan';

  @override
  String get planRename => 'Hernoemen';

  @override
  String get planDelete => 'Plan verwijderen';

  @override
  String get plansHint =>
      'Wijzigingen in de week worden in het gekozen plan opgeslagen';

  @override
  String get progression => 'Progressie';

  @override
  String get progManual => 'Handmatig';

  @override
  String get progManualHint => 'Geen suggesties: jij kiest elk gewicht.';

  @override
  String get progLinear => 'Lineair';

  @override
  String get progLinearHint =>
      'Haal alle herhalingen en het gewicht gaat omhoog.';

  @override
  String get progDouble => 'Dubbele progressie';

  @override
  String get progDoubleHint =>
      'Meer herhalingen tot de bovenkant van het bereik, dan meer gewicht.';

  @override
  String get progVolume => 'Herhalingen, sets en gewicht';

  @override
  String get progVolumeHint =>
      'Herhalingen tot de top, dan een set extra, dan meer gewicht.';

  @override
  String get progAmrap => 'Laatste set voluit';

  @override
  String get progAmrapHint =>
      'Laatste set: zoveel herhalingen als je kunt. Verdubbel het doel en het gaat dubbel omhoog.';

  @override
  String get progStep => 'Gewichtsstap';

  @override
  String get progRange => 'Herhalingsbereik';

  @override
  String get progSets => 'Sets';

  @override
  String get progDeload => 'Lichter na';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n missers',
      one: '1 misser',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Verlagen met';

  @override
  String get progApply => 'Volgende training invullen';

  @override
  String get progApplyHint => 'Uit: verschijnt alleen als suggestie.';

  @override
  String get nextMoreReps => 'zelfde gewicht, één herhaling meer';

  @override
  String get nextAddSet => 'één set extra';

  @override
  String get nextAmrap => 'laatste set: zoveel als je kunt';

  @override
  String fillDay(String amount) {
    return 'Vul je dag aan · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return 'Je houdt $kcal over';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Je houdt $kcal en $grams g eiwit over';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal boven je doel';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit per dag';
  }

  @override
  String get byZone => 'Per zone';

  @override
  String get importAlreadyHave =>
      'Je hebt deze routines al. Je kunt ze opnieuw als kopie toevoegen.';

  @override
  String get importAsCopy => 'Als kopie toevoegen';

  @override
  String get routineExerciseNote => 'Routinenotitie';

  @override
  String get importRoutineNotes => 'Ontbrekende routinenotities toevoegen';

  @override
  String get routineNotesAdded => 'Routinenotities toegevoegd';

  @override
  String get importOwned => 'Heb je al';

  @override
  String get setDuplicated => 'Set gedupliceerd';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Eén set opgedeeld in kleine blokken met 15–30 seconden ertussen. Noteer het totaal aantal herhalingen.';

  @override
  String timesBodyweight(String value) {
    return '$value× je lichaamsgewicht';
  }

  @override
  String get archiveRoutine => 'Routine archiveren';

  @override
  String get routineArchived => 'Routine gearchiveerd';

  @override
  String get archivedRoutines => 'Gearchiveerd';

  @override
  String get autoBackup => 'Automatische back-up';

  @override
  String get autoBackupHint =>
      'Slaat een ZIP met al je gegevens op in een map naar keuze. Synchroniseer die map met Nextcloud, Syncthing of een andere app om een kopie buiten je telefoon te hebben.';

  @override
  String get autoBackupFolder => 'Map kiezen';

  @override
  String get autoBackupNoFolder => 'Nog geen map';

  @override
  String get autoBackupOff => 'Uit';

  @override
  String get autoBackupWorkout => 'Na elke training';

  @override
  String get autoBackupDaily => 'Eén keer per dag';

  @override
  String get autoBackupWeekly => 'Eén keer per week';

  @override
  String get autoBackupOnLeave => 'Als je de app verlaat';

  @override
  String get autoBackupKeep => 'Kopieën bewaren';

  @override
  String get autoBackupNow => 'Nu back-up maken';

  @override
  String autoBackupLast(String when) {
    return 'Laatste back-up $when';
  }

  @override
  String get autoBackupNever => 'Nog geen back-up';

  @override
  String get autoBackupLost =>
      'De laatste back-up is mislukt. Kies de map opnieuw.';

  @override
  String get autoBackupSaved => 'Back-up opgeslagen';

  @override
  String get prepPortions => 'Porties';

  @override
  String get rotationAddRest => 'Rustdag toevoegen';

  @override
  String get rotationRestHint => 'Gaat de volgende dag vanzelf verder';

  @override
  String get rotationRestToday => 'Vandaag';

  @override
  String get rotationSkipRest => 'Deze rustdag overslaan';

  @override
  String rotationRestUpNext(String name) {
    return 'Daarna: $name';
  }

  @override
  String get trainAnyway => 'Toch trainen';

  @override
  String get healthTitle => 'Gezondheid';

  @override
  String get healthSetting => 'Gezondheidsgegevens';

  @override
  String get healthSettingHint => 'Health Connect-gegevens in Voortgang';

  @override
  String get healthPickTitle => 'Gezondheidsgegevens';

  @override
  String get healthPickHint =>
      'Kies wat je uit Health Connect haalt. Android vraagt het één keer per waarde. Het wordt alleen gelezen en verlaat nooit je telefoon.';

  @override
  String get healthGroupHeart => 'Hart';

  @override
  String get healthGroupVitals => 'Vitale waarden';

  @override
  String get healthGroupActivity => 'Activiteit';

  @override
  String get healthRestingHr => 'Rusthartslag';

  @override
  String get healthHeartRate => 'Gemiddelde hartslag';

  @override
  String get healthHrv => 'Hartslagvariabiliteit';

  @override
  String get healthSpo2 => 'Bloedzuurstof';

  @override
  String get healthRespiration => 'Ademhalingsfrequentie';

  @override
  String get healthBloodPressure => 'Bloeddruk';

  @override
  String get healthTemperature => 'Lichaamstemperatuur';

  @override
  String get healthSleep => 'Slaap';

  @override
  String get healthDistance => 'Afstand';

  @override
  String get healthFloors => 'Beklommen verdiepingen';

  @override
  String get healthElevation => 'Hoogtemeters';

  @override
  String get healthActiveKcal => 'Actieve calorieën';

  @override
  String get healthNoData => 'Nog geen gegevens';

  @override
  String get healthReadFailed => 'Kon niet worden gelezen';

  @override
  String get healthAllow => 'Tik om toe te staan';

  @override
  String get healthLast7 => 'Laatste 7 dagen';

  @override
  String get healthAvg30 => 'Gem. 30 dagen';

  @override
  String get healthLow => 'Laagste';

  @override
  String get healthHigh => 'Hoogste';

  @override
  String get healthFrom => 'Uit Health Connect · laatste 30 dagen';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => 'ad/min';

  @override
  String get weekTab => 'Week';

  @override
  String get muscleSetsList => 'Sets per spier';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint =>
      'Optioneel. Laat leeg wat niet op het etiket staat.';

  @override
  String get sessionPhotos => 'Trainingsfoto\'s';

  @override
  String get sessionPhotosAdd => 'Foto\'s toevoegen';

  @override
  String get sessionPhotosHint => 'Ze staan ook in Jouw foto\'s.';

  @override
  String get ladderTitle => 'Progressie';

  @override
  String get ladderHint =>
      'Zet de stappen van makkelijk naar moeilijk. Doe je twee sessies op rij 3 sets van 8 (5 bij langzame), dan stelt GymMane de volgende voor.';

  @override
  String get ladderBuiltIn =>
      'Begint bij de progressie van de app. Voeg stappen toe, haal ze weg of verschuif ze en hij wordt van deze routine.';

  @override
  String get ladderNone => 'Nog geen. Tik om er een te maken.';

  @override
  String ladderStep(int n, int total) {
    return 'Stap $n van $total';
  }

  @override
  String get ladderAdd => 'Stap toevoegen';

  @override
  String get ladderInRoutine => 'In de routine';

  @override
  String get ladderClear => 'Die van de app gebruiken';

  @override
  String get ladderPick => 'Kies een stap';

  @override
  String get periodWeek => 'deze week';

  @override
  String get periodMonth => 'deze maand';

  @override
  String get periodYear => 'dit jaar';

  @override
  String get periodAll => 'altijd';

  @override
  String get settingsSearch => 'Instellingen zoeken';

  @override
  String get settingsNoResults => 'Geen instelling met die naam';

  @override
  String get settingsGroupApp => 'Jouw app';

  @override
  String get settingsGroupHome => 'Start en extra\'s';

  @override
  String get settingsGroupData => 'Gegevens en hulp';

  @override
  String get healthAllowAll => 'Alles aanzetten';

  @override
  String get healthSeeAll => 'Alles bekijken';

  @override
  String get healthPinTitle => 'Op de kaart';

  @override
  String get healthPinHint => 'Kies er tot 3 voor de Voortgang-kaart.';

  @override
  String get blurSetting => 'Vervagingseffecten';

  @override
  String get blurSettingHint => 'Uit als je telefoon traag is';

  @override
  String get lowEndTitle => 'Je telefoon heeft weinig geheugen';

  @override
  String get lowEndBody =>
      'Zonder vervaging loopt alles soepeler. Je kunt het terugzetten in Instellingen → Algemeen.';

  @override
  String get lowEndOff => 'Vervaging uitzetten';

  @override
  String get lowEndKeep => 'Houden';

  @override
  String get momentsThisMonth => 'Deze maand';

  @override
  String get momentsDays => 'Dagen met een foto';

  @override
  String get awardsPick => 'Kiezen voor je profiel';

  @override
  String get awardsPickHint => 'Tik op de medailles die je op je profiel wilt';

  @override
  String get gymPassPicture => 'Een foto van de code bewaren';

  @override
  String get gymPassPictureHint =>
      'Voor codes die de app niet kan lezen: toont je foto op volle helderheid';

  @override
  String get gymPassPictureFormat => 'Foto';

  @override
  String get gymPassUsePicture => 'Foto bewaren';

  @override
  String get gymPassChangePicture => 'Foto wijzigen';

  @override
  String get cropTitle => 'Snijd de code bij';

  @override
  String get cropHint => 'Sleep de hoeken tot alleen de code overblijft';

  @override
  String get rotatePhoto => 'Draaien';

  @override
  String get cardioNoSets =>
      'Cardio telt niet mee voor je sets per spier per week';

  @override
  String get countsAsWater => 'Telt als water';

  @override
  String get countsAsWaterHint =>
      'Voor shakes met water: vastleggen telt ook mee voor je water';

  @override
  String get waterPerServing => 'Water per portie';

  @override
  String get estOneRm => 'geschatte 1RM';

  @override
  String get newInWorkout => 'Nieuw in deze training';

  @override
  String newInWorkoutHint(String routine) {
    return 'Voeg het toe aan $routine met de sets die je net deed. De rest van de routine blijft hetzelfde.';
  }

  @override
  String get addedToRoutine => 'Toegevoegd';

  @override
  String get addShort => 'Toevoegen';

  @override
  String get allTimeLifted => 'GETILD';

  @override
  String get pctBodyweight => '% lichaamsgewicht';

  @override
  String get ofBodyweight => 'van je lichaamsgewicht';

  @override
  String get recoveryStateMid => 'Herstelt';

  @override
  String get recoveryStateReady => 'Klaar';

  @override
  String recoveringIn(String time) {
    return 'Herstelt over $time';
  }

  @override
  String readyIn(String time) {
    return 'Klaar over $time';
  }

  @override
  String get recoveryReadyNow => 'Klaar om weer te trainen';

  @override
  String get restAfterThisSet => 'Rust na deze set';

  @override
  String restUsual(String time) {
    return 'Normaal: $time';
  }

  @override
  String get restJustToday => 'Alleen voor deze set, vandaag';

  @override
  String get restUseUsual => 'Terug naar je normale rust';

  @override
  String get restChange => 'Wijzigen';

  @override
  String get noRestTimer => 'Geen timer';

  @override
  String get sessionMuscles => 'Spieren in deze training';

  @override
  String get sessionMusclesHint =>
      'Vaag moet nog, fel is klaar. Sets per spier, secundaire spieren tellen half.';

  @override
  String get miniBodySetting => 'Kleine spierkaart bij routines';

  @override
  String get miniBodySettingHint => 'Spieren per routine';

  @override
  String get balanceTitle => 'Krachtbalans';

  @override
  String get balanceWhy => 'Hoe het werkt';

  @override
  String get balanceGood => 'Je basisoefeningen zijn in balans';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift loopt achter: nog zo’n $gap';
  }

  @override
  String get balanceHint =>
      'Vergelijkt je geschatte 1RM’s van de laatste 4 maanden met klassieke verhoudingen: squat 100%, deadlift 120%, bankdrukken 75%, roeien 52%, overhead press 45%. Een oefening ver onder de rest is meestal een zwak punt.';

  @override
  String get balanceEven => 'In balans';

  @override
  String get balanceBehindShort => 'Achter';

  @override
  String get balanceAheadShort => 'Voor';

  @override
  String get holdProgress => 'Progressie op tijd';

  @override
  String get holdProgressHint => 'Telt seconden op als je elke set volhoudt';

  @override
  String holdProgressOn(int s) {
    return '+$s s elke keer dat je elke set volhoudt';
  }

  @override
  String get paceTitle => 'Weektempo';

  @override
  String get paceOn => 'Op schema';

  @override
  String get paceTooFast => 'Sneller dan je bereik';

  @override
  String get paceTooSlow => 'Langzamer dan je bereik';

  @override
  String get paceWrongWay => 'De verkeerde kant op';

  @override
  String get paceDrifting => 'Meer schommeling dan behouden toelaat';

  @override
  String get paceSetAim => 'Tik om je doel te kiezen';

  @override
  String get paceBasis =>
      'Trend van je wegingen van de laatste 3 weken, zodat een zout diner je niet foppt.';

  @override
  String get paceAimTitle => 'Wat is je doel?';

  @override
  String get paceAimHint => 'De kaart zegt of je weektempo past';

  @override
  String get paceLose => 'Afvallen';

  @override
  String get paceHold => 'Behouden';

  @override
  String get paceGain => 'Aankomen';

  @override
  String get paceAuto => 'Automatisch';

  @override
  String get paceLoseRange => '0,5 tot 1% van je gewicht per week';

  @override
  String get paceHoldRange => 'Binnen 0,25% per week';

  @override
  String get paceGainRange => '0,25 tot 0,5% van je gewicht per week';

  @override
  String get paceAutoHint => 'Uit je streefgewicht';

  @override
  String get weekShort => 'wk';

  @override
  String get weightStack => 'Gewichtsblok';

  @override
  String get weightStackHint =>
      'De gewichten die deze machine echt heeft. + en −, progressie en deloads komen alleen daarop.';

  @override
  String get weightStackOff => 'Uit: normale gewichtsstappen';

  @override
  String get stackFrom => 'Van';

  @override
  String get stackTo => 'Tot';

  @override
  String get stackEvery => 'Elke';

  @override
  String get stackFill => 'Blok vullen';

  @override
  String get stackTapToFix =>
      'Tik op een gewicht om een vreemd gewicht te corrigeren of te verwijderen.';

  @override
  String get stackAddWeight => 'Gewicht toevoegen';

  @override
  String get stackEditWeight => 'Gewicht op de pin';

  @override
  String get stackClear => 'Blok verwijderen';

  @override
  String stackCount(int n) {
    return '$n gewichten';
  }

  @override
  String get healthLinksTitle => 'Met je trainingen';

  @override
  String get healthLinkHeart => 'Hartslag van je horloge';

  @override
  String get healthLinkHeartHint =>
      'Gemiddelde en maximale hartslag van elke training, van welk horloge ook';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Wegingen uit andere apps';

  @override
  String get healthLinkWeightHint =>
      'De wegingen van je weegschaal van de laatste 30 dagen. Overschrijft nooit een die je zelf invulde.';

  @override
  String get healthLinkDenied => 'Health Connect gaf geen toestemming';

  @override
  String get healthOpenSettings => 'Openen';

  @override
  String hrMaxShort(int bpm) {
    return 'max $bpm';
  }

  @override
  String get setNote => 'Notitie bij deze set';

  @override
  String get setNoteHint => 'Grip, een pijntje, een tip die werkte…';

  @override
  String setNoteLast(String note) {
    return 'Vorige keer: $note';
  }

  @override
  String get lastTimeNotes => 'Vorige keer';

  @override
  String setNoteLine(int n, String note) {
    return 'Set $n · $note';
  }

  @override
  String get newMeasure => 'Nieuwe maat';

  @override
  String get newMeasureHint =>
      'Wat je wilt volgen: pols, rusthartslag, lichaamsvocht…';

  @override
  String get measureKindLength => 'Lengte';

  @override
  String get measureKindLengthHint => 'In cm of inch, zoals de rest';

  @override
  String get measureKindOther => 'Anders';

  @override
  String get measureKindOtherHint => 'Met je eigen eenheid';

  @override
  String get measureUnit => 'Eenheid';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => 'Pols, rusthartslag…';

  @override
  String get measureRename => 'Hernoemen';

  @override
  String measureDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get measureDeleteBody =>
      'Alle waarden die je ervoor noteerde gaan ook weg.';

  @override
  String get measureDelete => 'Deze maat verwijderen';

  @override
  String get measureEvery => 'Herinner me om te meten';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Over $n dagen',
      one: 'Morgen',
      zero: 'Vandaag',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Tijd om te meten';

  @override
  String get notifMeasureChannel => 'Lichaamsmaten';

  @override
  String get notifMeasureChannelWhy =>
      'Een seintje als het tijd is om opnieuw te meten.';

  @override
  String get notifMeasureTitle => 'Tijd om te meten';

  @override
  String notifMeasureBody(int n) {
    return '$n dagen sinds de vorige keer. Zelfde plek, zelfde tijdstip.';
  }

  @override
  String get healthLinkWrite => 'Je trainingen opslaan';

  @override
  String get healthLinkWriteHint =>
      'Elke afgeronde training gaat met tijd en soort naar Health Connect, zodat andere apps hem ook tellen. Stuurt ook de laatste 30 dagen.';

  @override
  String get healthWorkoutTitle => 'Training';

  @override
  String get circuits => 'Circuits op tijd';

  @override
  String get circuitsHint => 'Werk en rust op de klok, ronde na ronde';

  @override
  String get newCircuit => 'Nieuw circuit';

  @override
  String get editCircuit => 'Circuit bewerken';

  @override
  String get circuitDefaultName => 'Circuit';

  @override
  String get circuitNameHint => 'Naam, zoals Core-finisher';

  @override
  String get circuitRounds => 'Rondes';

  @override
  String get circuitRoundRest => 'Rust tussen rondes';

  @override
  String get circuitWork => 'Werk';

  @override
  String get circuitRest => 'Rust';

  @override
  String get circuitAdd => 'Oefening toevoegen';

  @override
  String get circuitEmpty =>
      'Voeg de oefeningen toe in de volgorde waarin je ze doet. Eén mag twee keer, zoals de zijplank per kant.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps oefeningen',
      one: '1 oefening',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds rondes',
      one: '1 ronde',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Start';

  @override
  String get circuitGetReady => 'Maak je klaar';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Ronde $n van $total';
  }

  @override
  String circuitNext(String name) {
    return 'Hierna: $name';
  }

  @override
  String get circuitFinishLine => 'De laatste en klaar';

  @override
  String get circuitDone => 'Circuit klaar';

  @override
  String circuitDoneBody(String time) {
    return '$time · opgeslagen in je geschiedenis';
  }

  @override
  String get circuitStopTitle => 'Circuit stoppen?';

  @override
  String get circuitStopBody =>
      'Wat je tot nu toe deed, wordt opgeslagen in je geschiedenis.';

  @override
  String get circuitStop => 'Stoppen';

  @override
  String get circuitKeepGoing => 'Doorgaan';

  @override
  String circuitDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get circuitDeleteBody =>
      'Trainingen die je er al mee deed, blijven in je geschiedenis.';

  @override
  String get circuitPickExercise => 'Kies een oefening';

  @override
  String get circuitNoSteps => 'Voeg minstens één oefening toe';

  @override
  String get circuitPrevious => 'Vorige';

  @override
  String get circuitUpNext => 'Nu komt';

  @override
  String get foodGroupNew => 'Nieuwe categorie';

  @override
  String get foodGroupHint => 'Kant-en-klaarmaaltijden, diepvries…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n voedingsmiddelen',
      one: '1 voedingsmiddel',
      zero: 'Nog geen voedingsmiddelen',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get foodGroupDeleteBody =>
      'Je voedingsmiddelen blijven, alleen zonder deze categorie.';

  @override
  String onbHello(String name) {
    return 'Hoi, $name';
  }

  @override
  String get onbPlaceHero => 'oefeningen die je kunt doen';

  @override
  String get settingsRests => 'Rust';

  @override
  String get settingsDuring => 'Tijdens het trainen';

  @override
  String get settingsLook => 'Weergave';

  @override
  String get importCardTitle => 'Haal je workouts hierheen';

  @override
  String get importCardBody => 'Uit Hevy, Strong, FitNotes en meer';

  @override
  String get checkInTitle => 'Hoe was je erbij?';

  @override
  String get checkInSleep => 'Slaap';

  @override
  String get checkInEnergy => 'Energie';

  @override
  String get checkInSkip => 'Optioneel';

  @override
  String get checkInLevel1 => 'Slecht';

  @override
  String get checkInLevel2 => 'Matig';

  @override
  String get checkInLevel3 => 'Oké';

  @override
  String get checkInLevel4 => 'Goed';

  @override
  String get checkInLevel5 => 'Top';

  @override
  String get checkInSetting => 'Slaap en energie';

  @override
  String get checkInSettingHint => 'Vragen na elke training';

  @override
  String get readinessTitle => 'Slaap en energie';

  @override
  String get readinessWaiting => 'Blijf je trainingen beoordelen';

  @override
  String get readinessWaitingHint =>
      'Na een paar goede en slechte dagen zie je hoe ze je gewichten veranderen.';

  @override
  String readinessSleepLess(int n) {
    return 'Op dagen met weinig slaap til je $n% minder';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Grappig: op dagen met weinig slaap til je $n% meer';
  }

  @override
  String get readinessSleepNone => 'Slaap verandert je gewichten nauwelijks';

  @override
  String readinessEnergyLess(int n) {
    return 'Op dagen met weinig energie til je $n% minder';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'Op dagen met weinig energie til je toch $n% meer';
  }

  @override
  String get readinessEnergyNone =>
      'Je energie verandert je gewichten nauwelijks';

  @override
  String get readinessHint =>
      'Vergelijkt elke geschatte 1RM met je beste van de 90 dagen ervoor.';

  @override
  String get readinessLast30 => 'Gemiddelde van de laatste 30 dagen';

  @override
  String get kindSport => 'Sport';

  @override
  String get clearWorkouts => 'Alleen trainingen wissen';

  @override
  String get clearWorkoutsNone => 'Er zijn geen trainingen om te wissen';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen wissen?',
      one: '1 training wissen?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Je geschiedenis, records en medailles verdwijnen. Routines, oefeningen, foto’s, maten, voeding en instellingen blijven. Maak eerst een back-up als je ze terug wilt kunnen halen.';

  @override
  String get clearWorkoutsConfirm => 'Trainingen wissen';

  @override
  String get clearWorkoutsDone => 'Trainingen gewist';

  @override
  String get reportTitle => 'Rapport';

  @override
  String get reportHint => 'Kies de data en deel het als PDF of CSV';

  @override
  String get reportCustom => 'Anders';

  @override
  String get reportPickRange => 'Data kiezen';

  @override
  String get reportEmpty => 'Niets gelogd tussen deze data.';

  @override
  String get reportKicker => 'TRAININGSRAPPORT';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'TRAININGEN';

  @override
  String get reportPerWeek => 'PER WEEK';

  @override
  String get reportHours => 'UREN';

  @override
  String get reportVsPrev =>
      'De percentages vergelijken met hetzelfde aantal dagen ervoor.';

  @override
  String get reportRecords => 'Nieuwe records';

  @override
  String get reportLifts => 'Oefeningen';

  @override
  String get reportSessionsCol => 'DAGEN';

  @override
  String get reportBestCol => 'BESTE 1RM';

  @override
  String get reportChangeCol => 'VERSCHIL';

  @override
  String get reportBestHint =>
      'De beste 1RM wordt geschat uit je sets. Het verschil vergelijkt de eerste en laatste dag van de oefening in dit rapport.';

  @override
  String get reportMuscles => 'Sets per spier';

  @override
  String get reportBody => 'Lichaam en herstel';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Voeding · gemiddelde van $n dagen',
      one: 'Voeding · gemiddelde van 1 dag',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nieuwe records',
      one: '1 nieuw record',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n oefeningen',
      one: '1 oefening',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal en $protein g eiwit per dag · $days dagen gelogd';
  }

  @override
  String get reportShareCsv => 'CSV exporteren';

  @override
  String get reportChooseCsv => 'Kies welke CSV-bestanden je deelt.';

  @override
  String get reportWeighIns => 'Wegingen';

  @override
  String get reportSessionDetails => 'Details van de sessies';

  @override
  String get reportShareCsvBoth => 'CSV exporteren (trainingen en voeding)';

  @override
  String fastMinutes(int n) {
    return '$n min';
  }

  @override
  String fastHours(int n) {
    return '$n u';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h u $m min';
  }

  @override
  String get fastTracker => 'Periodiek vasten';

  @override
  String fastTitle(int fast, int eat) {
    return 'Vasten $fast:$eat';
  }

  @override
  String get fastOptions => 'Vastenopties';

  @override
  String get fastWindowOpen => 'Eetvenster open';

  @override
  String get fastLeft => 'Nog';

  @override
  String get fastDoneLabel => 'Doel bereikt';

  @override
  String get fastIdle => 'Start het na je laatste maaltijd';

  @override
  String fastLast(String time) {
    return 'Laatste vasten: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n op rij';
  }

  @override
  String fastReached(String time) {
    return '$time voorbij je doel';
  }

  @override
  String fastEndsAt(String time) {
    return 'Eindigt om $time';
  }

  @override
  String fastSince(String time) {
    return 'Sinds $time';
  }

  @override
  String get fastStartedAt => 'Wanneer ben je begonnen met vasten?';

  @override
  String get fastStart => 'Vasten starten';

  @override
  String fastFromMeal(String time) {
    return 'Vanaf $time';
  }

  @override
  String get fastEnd => 'Vasten beëindigen';

  @override
  String get fastCancel => 'Dit vasten annuleren';

  @override
  String get fastPlan => 'Vastenplan';

  @override
  String get fastPlanHint => 'Uren vasten : uren eten';

  @override
  String get fastThisWeek => 'Laatste 7 dagen';

  @override
  String get fastCount => 'Vastenperiodes';

  @override
  String get fastReachedCount => 'Gehaald';

  @override
  String get fastAverage => 'Gemiddeld';

  @override
  String get fastHistory => 'Recente vastenperiodes';

  @override
  String get notifFastLiveChannel => 'Vasten bezig';

  @override
  String get notifFastLiveChannelWhy =>
      'Een rustige aftelling terwijl je vast.';

  @override
  String get notifRecoveryChannel => 'Recovery timer';

  @override
  String get notifRecoveryChannelWhy =>
      'Tells you when a sauna or cold plunge phase is over';

  @override
  String get notifRecoveryLiveChannel => 'Recovery in progress';

  @override
  String get notifRecoveryLiveChannelWhy =>
      'Shows the running sauna or cold plunge timer.';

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
  String get notifFastChannel => 'Vasten';

  @override
  String get notifFastChannelWhy => 'Laat je weten wanneer je vasten klaar is.';

  @override
  String get notifFastLiveTitle => 'Vasten';

  @override
  String notifFastLiveBody(String time) {
    return 'Je eetvenster gaat open om $time';
  }

  @override
  String get notifFastDoneTitle => 'Vasten klaar';

  @override
  String notifFastDoneBody(int n) {
    return '$n uur. Je eetvenster is open.';
  }

  @override
  String get newExerciseHint =>
      'Alleen de naam is verplicht. De rest helpt, maar je kunt het later toevoegen.';

  @override
  String get supportThanksTitle => 'Fijn dat je er bent 🤍';

  @override
  String get supportThanksBody =>
      'GymMane is gratis en blijft dat, zonder advertenties en zonder addertjes.\n\nHelpt het je bij het trainen? Een kopje koffie maakt mijn dag goed ☕\nEn lukt dat niet, geen probleem: een ster op GitHub ook ⭐';

  @override
  String get perfSetting => 'Prestaties';

  @override
  String get perfSheetHint =>
      'Hoeveel van je telefoon GymMane gebruikt. Je kunt elk onderdeel hieronder aanpassen.';

  @override
  String get perfLite => 'Zuinig';

  @override
  String get perfLiteHint =>
      'Geen vervaging en rustigere bewegingen. Voor telefoons die het zwaar hebben.';

  @override
  String get perfBalanced => 'Gebalanceerd';

  @override
  String get perfBalancedHint =>
      'Vervaging en animaties zonder je batterij leeg te trekken.';

  @override
  String get perfMax => 'Maximaal';

  @override
  String perfMaxHint(int hz) {
    return 'Fijnere vervaging en het scherm op $hz Hz. Voor topklasse-telefoons.';
  }

  @override
  String get perfMaxHintNoHz =>
      'Overal fijnere vervaging. Voor topklasse-telefoons.';

  @override
  String get perfCustom => 'Aangepast';

  @override
  String get perfTweak => 'Fijnafstelling';

  @override
  String get perfFine => 'Fijne vervaging';

  @override
  String get perfFineHint =>
      'Zachtere randen en een scherpere achtergrond achter panelen';

  @override
  String perfHz(int hz) {
    return 'Scherm op $hz Hz';
  }

  @override
  String get perfHzHint => 'Alles scrolt soepeler, voor iets meer batterij';

  @override
  String get lowEndLiteBody =>
      'De zuinige modus (geen vervaging, rustigere bewegingen) loopt er soepeler op. Je kunt het wijzigen in Instellingen → Algemeen → Prestaties.';

  @override
  String get lowEndLiteOn => 'Zuinig aanzetten';

  @override
  String get dayOffHint => 'Je reeks en de herinnering laten deze dag met rust';

  @override
  String get dayOffTrained => 'Ik heb getraind, alleen niet vastgelegd';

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
  String get trainedWhatHint =>
      'The day already counts. Log the workout too, if you like.';

  @override
  String get trainedJustMark => 'Just keep the day marked';

  @override
  String get templateHave => 'Already in your routines';

  @override
  String get dayOffSick => 'Ziekte';

  @override
  String get dayOffTravel => 'Reis';

  @override
  String get dayOffInjury => 'Blessure';

  @override
  String get dayOffRest => 'Rust';

  @override
  String get altsTitle => 'Alternatieven';

  @override
  String get altsHint => 'Voor als het toestel bezet is';

  @override
  String altsPickHint(int count) {
    return 'Kies er maximaal $count. Is het toestel bezet, dan wissel je met één tik.';
  }

  @override
  String get placeDumbbells => 'Dumbbells';

  @override
  String get dumbbellsHint =>
      'Het gewicht van één dumbbell. Progressie en de knoppen + en − komen hier alleen op deze waarden uit.';

  @override
  String get dumbbellOther => 'Ander gewicht';

  @override
  String get tuneTitle => 'Volume van vandaag';

  @override
  String get tuneHint =>
      'Vertel me hoe elke spier voelde en ik pas de sets aan voor de volgende keer.';

  @override
  String get tuneLess => 'Te weinig';

  @override
  String get tuneRight => 'Goed';

  @override
  String get tuneMore => 'Te veel';

  @override
  String tuneNext(String sets, String name) {
    return 'Volgende keer: $sets van $name';
  }

  @override
  String get tuneSame => 'Blijft volgende keer gelijk';

  @override
  String get tuneSetting => 'Sets per spier afstemmen';

  @override
  String get tuneSettingHint =>
      'Beoordeel na een routine elke spier en de sets passen zich aan';

  @override
  String insightLoad(int pct) {
    return '$pct % meer sets dan in je gewone week. Let op je herstel.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days dagen niet getraind.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Je duwt meer dan je trekt: $a sets tegen $b in vier weken.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Je trekt meer dan je duwt: $a sets tegen $b in vier weken.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: $pct % sterker dan vorige maand.';
  }

  @override
  String recapPull(String month) {
    return 'Blijf trekken om je $month te zien';
  }

  @override
  String get recapRelease => 'Loslaten';

  @override
  String recapHi(String name) {
    return 'Hoi, $name';
  }

  @override
  String recapReady(String month) {
    return 'Zullen we kijken wat je in $month deed?';
  }

  @override
  String get recapGo => 'Kom op';

  @override
  String recapEmpty(String month) {
    return 'Nog geen trainingen in $month. Je eerste opent dit.';
  }

  @override
  String get recapClose => 'Sluiten';

  @override
  String get recapShare => 'Delen';

  @override
  String get recapWorkoutsKicker => 'Deze maand deed je';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'trainingen',
      one: 'training',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Op $n verschillende dagen',
      one: 'Op één dag',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Tijd onder de stang';

  @override
  String recapLongest(String time, String date) {
    return 'Langste sessie: $time, op $date';
  }

  @override
  String get recapVolumeKicker => 'Je verplaatste';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Alsof je $count auto\'s tilt',
      one: 'Alsof je een auto tilt',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Het meest: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Spier van de maand';

  @override
  String get recapRecordsKicker => 'Nieuwe records';

  @override
  String recapNoRecords(int n) {
    return 'Deze keer geen records, maar wel $n sets erbij.';
  }

  @override
  String get recapHabitKicker => 'Jouw moment';

  @override
  String recapHabitStart(String time) {
    return 'Je begint meestal om $time';
  }

  @override
  String get recapShareKicker => 'Jouw maand, klaar om te delen';

  @override
  String get recapTickWorkouts => 'Trainingen';

  @override
  String get recapTickTime => 'Tijd';

  @override
  String get recapTickVolume => 'Gewicht';

  @override
  String get recapTickRecords => 'Records';

  @override
  String recapAvg(int n) {
    return 'Gemiddeld $n min per training';
  }

  @override
  String get recapLiftKicker => 'Oefening van de maand';

  @override
  String get recapBest => 'Beste';

  @override
  String get recapTimes => 'Dagen';

  @override
  String get recapDaysLabel => 'Dagen';

  @override
  String get recapAvgLabel => 'Gemiddeld';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$workouts trainingen op $days dagen';
  }

  @override
  String get recapFavLabel => 'Jouw dag';

  @override
  String get recapWatermark => 'gratis gymlogboek';

  @override
  String get recapTickSteps => 'Stappen';

  @override
  String get recapTickFood => 'Eten';

  @override
  String get recapCardioKicker => 'Cardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen',
      one: 'één training',
    );
    return '$minutes min in $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n cardiotrainingen',
      one: 'Eén cardiotraining',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Je favoriet: $name';
  }

  @override
  String get recapStepsKicker => 'Je liep';

  @override
  String get recapStepsWord => 'stappen';

  @override
  String recapStepsAvg(String value) {
    return 'Gemiddeld $value per dag';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Beste dag: $value, $date';
  }

  @override
  String get recapFoodKicker => 'Op je bord';

  @override
  String get recapLiftRest => 'Vlak daarachter';

  @override
  String recapSameAs(String month) {
    return 'Net als in $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$value meer dan in $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$value minder dan in $month';
  }

  @override
  String get recapTickMedals => 'Medailles';

  @override
  String get recapTickSleep => 'Slaap';

  @override
  String get recapMedalsKicker => 'Medailles die je won';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En nog $n',
      one: 'En nog één',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Je sliep';

  @override
  String get recapSleepAvg => 'per nacht gemiddeld';

  @override
  String recapSleepBest(String value, String date) {
    return 'Beste nacht: $value, $date';
  }

  @override
  String get recapCardSummary => 'Overzicht';

  @override
  String get recapCardCalendar => 'Kalender';

  @override
  String get recapCardLift => 'Oefening';

  @override
  String get recapPeakKicker => 'Je zwaarste sessie';

  @override
  String get recapTickPeak => 'Sessie';

  @override
  String get recapFreshKicker => 'Voor het eerst deze maand';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'nieuwe oefeningen',
      one: 'nieuwe oefening',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Nieuw';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n workouts',
      one: '1 workout',
    );
    return 'Best month: $month, with $_temp0';
  }

  @override
  String recapStreak(int n) {
    return '$n dagen op rij, je langste reeks';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen',
      one: '1 training',
    );
    return 'Een jaar geleden: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Vergeten deze maand: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'eiwit per dag · doel $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen op je bord',
      one: '1 dag op je bord',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Eiwit · g/dag';

  @override
  String get recapFoodGoalDays => 'Doel gehaald';

  @override
  String get recapFoodWaterLabel => 'Water/dag';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Je eten van de maand';

  @override
  String get onbSpeedTitle => 'Laat het soepel lopen';

  @override
  String get onbSpeedWhy =>
      'Je telefoon lijkt hard te werken. Zet dit uit en alles loopt soepeler: probeer het en kijk naar het voorbeeld.';

  @override
  String get onbSpeedMotion => 'Animaties';

  @override
  String get onbSpeedBlurHint => 'Matglas achter panelen en balken';

  @override
  String get onbSpeedMotionHint => 'Schermen en panelen die inschuiven';

  @override
  String get onbSpeedLater =>
      'Je kunt het altijd wijzigen in Instellingen › Algemeen › Prestaties.';

  @override
  String get notifSoundSetting => 'Meldingsgeluiden';

  @override
  String get notifSoundRowHint => 'Hoe elke soort herinnering klinkt';

  @override
  String get notifSoundHint =>
      'Kies een geluid voor elke soort herinnering. Van telefoon opent de geluiden van je telefoon, en op de meeste telefoons kun je daar je eigen nummer toevoegen.';

  @override
  String get notifSoundTrain => 'Trainingen';

  @override
  String get notifSoundFood => 'Eten, supplementen en vasten';

  @override
  String get notifSoundOther => 'Foto\'s en maten';

  @override
  String get notifSoundNormal => 'Normaal';

  @override
  String get notifSoundPhone => 'Van telefoon';

  @override
  String get notifSoundSilent => 'Stil';

  @override
  String get notifSoundPhoneHint =>
      'Tik op een geluid om het te horen. Het wordt meteen opgeslagen.';

  @override
  String get notifSoundMore => 'Ander bestand…';

  @override
  String get notifSoundChange => 'Wijzigen';

  @override
  String get workoutNoteAdd => 'Vastgezette notitie: stoel, grip, toestel…';

  @override
  String get autoProgressSetting => 'Automatische progressie';

  @override
  String get autoProgressRowHint => 'Wat het voorstelt voor de volgende keer';

  @override
  String get autoProgressOff => 'Uit';

  @override
  String get autoProgressWeight => 'Gewicht erbij';

  @override
  String get autoProgressReps => 'Herhalingen erbij';

  @override
  String get autoProgressHint =>
      'Als je een training start, vult GymMane voor elke oefening de volgende stap in. Met Herhalingen erbij komt er per set één herhaling bij tot 12, dan gaat het gewicht omhoog en begin je weer bij 8. Je kunt elke oefening nog steeds op haar eigen pagina afstemmen.';

  @override
  String get noteFolders => 'Mappen';

  @override
  String get noteFolderNew => 'Nieuwe map';

  @override
  String get noteFolderEdit => 'Map bewerken';

  @override
  String get noteFolderName => 'Naam van de map';

  @override
  String get noteFolderLabel => 'Map';

  @override
  String get noteFolderNone => 'Geen map';

  @override
  String get noteFolderDelete => 'Map verwijderen?';

  @override
  String get noteFolderDeleteBody =>
      'De notities blijven bewaard: ze verlaten alleen de map.';

  @override
  String get foodArchivedToast => 'Voedingsmiddel gearchiveerd';

  @override
  String get planArchivedToast => 'Plan gearchiveerd';

  @override
  String get suppArchivedToast => 'Supplement gearchiveerd';

  @override
  String get voiceSetting => 'Trainingsstem';

  @override
  String get voiceSettingHint =>
      'Noemt je volgende set en telt het einde van de rust af, met de stem van je telefoon';

  @override
  String get voiceHello => 'Stem aan';

  @override
  String voiceRest(String time) {
    return 'Rust $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Volgende: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps herhalingen met $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps herhalingen';
  }

  @override
  String get voiceGo => 'Kom op!';

  @override
  String get deloadSetting => 'Deloadweek';

  @override
  String get deloadOff => 'Nooit';

  @override
  String deloadEvery(int weeks) {
    return 'Elke $weeks weken';
  }

  @override
  String get deloadHint =>
      'Om de paar weken een makkelijkere om te herstellen: de helft van de sets en 10 % minder gewicht. Die week telt niet mee voor de progressie.';

  @override
  String get deloadRowHint => 'Om de paar weken een lichte week';

  @override
  String get deloadNow => 'Deloadweek';

  @override
  String get deloadNowHint =>
      'Vandaag de helft van de sets en 10 % minder gewicht';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Over $weeks weken',
      one: 'Volgende week',
      zero: 'Deze week',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Gewoon trainen';

  @override
  String get voiceSheetTitle => 'Zo werkt de stem';

  @override
  String get voicePointRest =>
      'Als je een set afvinkt, vertelt ze je de rusttijd en wat er daarna komt.';

  @override
  String get voicePointCount =>
      'Ze telt 3, 2, 1 aan het einde van de rust en roept je terug.';

  @override
  String get voicePointPhone =>
      'Ze gebruikt de stem van je telefoon en speelt over je muziek heen.';

  @override
  String get voiceTry => 'Stem proberen';

  @override
  String get voiceNoEngine => 'Op je telefoon staat geen spraakengine aan.';

  @override
  String get voiceNoLang =>
      'De stem voor je taal ontbreekt. Download hem in de spraakinstellingen van je telefoon.';

  @override
  String get voiceOpenSettings => 'Spraakinstellingen';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '1 minuut',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconden',
      one: '1 seconde',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'en';

  @override
  String get repRecordsTitle => 'Beste gewicht per herhalingen';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'capsules',
      one: 'capsule',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'tabletten',
      one: 'tablet',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'schepjes',
      one: 'schepje',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'druppels',
      one: 'druppel',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'porties',
      one: 'portie',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IE';

  @override
  String get suppLeft => 'Voorraad';

  @override
  String get suppLeftHint => 'Optioneel';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Genoeg voor $n dagen',
      one: 'Genoeg voor 1 dag',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Op';

  @override
  String get lightSession => 'Lichte sessie';

  @override
  String get lightSessionHint =>
      'Opgeslagen in je geschiedenis en statistieken, maar het verandert je volgende doelen niet.';

  @override
  String get lightSessionNote => 'Telt niet mee voor de progressie';

  @override
  String get lightSessionOff => 'Uitzetten';

  @override
  String get eachSideRepsHint =>
      'Leg de herhalingen links en rechts apart vast. De progressie volgt de zwakkere kant.';

  @override
  String get repsLeftCol => 'HERH. L';

  @override
  String get repsRightCol => 'HERH. R';

  @override
  String get repsLeftTitle => 'HERHALINGEN LINKS';

  @override
  String get repsRightTitle => 'HERHALINGEN RECHTS';

  @override
  String sidesReps(int l, int r) {
    return 'L$l R$r';
  }

  @override
  String get progSchemeTitle => 'Gewichtsprogressie';

  @override
  String get groupMoveUp => 'Groep omhoog';

  @override
  String get groupMoveDown => 'Groep omlaag';

  @override
  String get mealAiRow => 'Vraag het een AI';

  @override
  String get mealAiRowHint => 'Kopieer een verzoek, plak het antwoord';

  @override
  String get mealAiTitle => 'Maaltijden met AI';

  @override
  String get mealAiSubtitle => 'Werkt met elke chatbot. De app blijft offline.';

  @override
  String get mealAiStepAsk => 'Vragen';

  @override
  String get mealAiStepPaste => 'Plakken';

  @override
  String get mealAiWholeDay => 'Hele dag';

  @override
  String get mealAiTarget => 'Doel';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Je hebt vandaag nog $kcal en $protein g eiwit over';
  }

  @override
  String get mealAiStyle => 'Jouw smaak';

  @override
  String get mealAiTagProtein => 'Eiwitrijk';

  @override
  String get mealAiTagVeggie => 'Vegetarisch';

  @override
  String get mealAiTagVegan => 'Veganistisch';

  @override
  String get mealAiTagNoGluten => 'Glutenvrij';

  @override
  String get mealAiTagNoLactose => 'Lactosevrij';

  @override
  String get mealAiTagQuick => 'Snel';

  @override
  String get mealAiTagNoCook => 'Zonder koken';

  @override
  String get mealAiTagCheap => 'Goedkoop';

  @override
  String get mealAiNotesHint => 'Ik heb thuis… Ik lust geen… allergieën…';

  @override
  String get mealAiOptions => 'Opties';

  @override
  String get mealAiCopy => 'Verzoek kopiëren';

  @override
  String get mealAiCopied => 'Verzoek gekopieerd';

  @override
  String get mealAiCopiedHint =>
      'Plak het in je AI en kom hier terug met het antwoord';

  @override
  String get mealAiShowText => 'Verzoek bekijken';

  @override
  String get mealAiHideText => 'Verzoek verbergen';

  @override
  String get mealAiPasteHint => 'Plak hier het antwoord van de AI';

  @override
  String get mealAiReview => 'Antwoord nakijken';

  @override
  String get mealAiUnreadable =>
      'Ik heb in die tekst geen voedingsmiddel gevonden';

  @override
  String get mealAiUnreadableHint =>
      'Vraag de AI om alleen de JSON te sturen, in één codeblok, in het formaat van het verzoek.';

  @override
  String get mealAiCopyFix => 'Die zin kopiëren';

  @override
  String mealAiOption(int n) {
    return 'Optie $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Toevoegen aan $meal';
  }

  @override
  String get mealAiAddDay => 'Toevoegen aan vandaag';

  @override
  String get mealAiAddPick => 'Toevoegen';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n voedingsmiddelen toegevoegd',
      one: '1 voedingsmiddel toegevoegd',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Opslaan als recept';

  @override
  String get mealAiSavePlan => 'Opslaan als plan';

  @override
  String get mealAiRecipeSaved => 'Recept opgeslagen';

  @override
  String get mealAiPlanSaved => 'Plan opgeslagen';

  @override
  String get mealAiFlagEstimated => 'Geschat door de AI';

  @override
  String get mealAiFlagAdjusted => 'Calorieën aangepast aan de macro\'s';

  @override
  String get mealAiFlagDoubtful => 'Klopt niet, controleer het';

  @override
  String get mealAiFlagNoValues => 'Geen voedingswaarden';

  @override
  String get mealAiFlagNoAmount => 'Geen hoeveelheid opgegeven';

  @override
  String get mealAiTruncated =>
      'Het antwoord lijkt afgekapt. Ik heb de volledige voedingsmiddelen gehouden.';

  @override
  String get mealAiAmount => 'Hoeveelheid';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Doel $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Zet minstens één voedingsmiddel aan';

  @override
  String get cholesterolLabel => 'Cholesterol';

  @override
  String get mealAiFlagMatched => 'Hetzelfde als een opgeslagen voedingsmiddel';

  @override
  String get mealAiNotSame => 'Niet hetzelfde';

  @override
  String get homeOrderRow => 'Volgorde van de onderdelen';

  @override
  String get homeOrderHint =>
      'Houd vast en sleep om de volgorde van Start te wijzigen.';

  @override
  String get homeOrderFolders => 'Snelkoppelingen';

  @override
  String get equipNew => 'Nieuw';

  @override
  String get equipNewTitle => 'Nieuwe uitrusting';

  @override
  String get equipNewHint => 'bijv. Powerlift-riem';

  @override
  String get homeOrderWeekdays => 'Weekvinkjes';

  @override
  String get repsMaxTitle => 'Herhalingen tot';

  @override
  String get repsRangeHint =>
      'Houd de herhalingen ingedrukt om een bereik als 8-12 in te stellen.';

  @override
  String get repsRangeClear => 'Bereik weghalen';

  @override
  String get noteLinksLabel => 'LINKS';

  @override
  String get noteLinkAdd => 'Link toevoegen';

  @override
  String get noteLinkEdit => 'Link bewerken';

  @override
  String get noteLinkNameHint => 'Naam';

  @override
  String get noteLinkUrlHint => 'Webadres';

  @override
  String get noteLinkInvalid => 'Dat adres lijkt niet te kloppen';

  @override
  String get changeRest => 'Rust tussen oefeningen';

  @override
  String get changeRestHint => 'Na de laatste set, voor de volgende oefening';

  @override
  String get notifSuppTake => 'Ingenomen';

  @override
  String get sideRest => 'Rust tussen kanten';

  @override
  String get sideRestHint =>
      'Oefeningen per kant: het eerste ✓ sluit één kant af';

  @override
  String get gfxCompat => 'Compatibele graphics';

  @override
  String get gfxCompatHint =>
      'Voor telefoons waarop letters kapot lijken. De vervaging blijft, een paar effecten worden eenvoudiger';

  @override
  String get gfxRestartTitle => 'GymMane herstarten?';

  @override
  String get gfxRestartBody =>
      'De app sluit en opent opnieuw om te veranderen hoe hij het scherm tekent. Niets wat je hebt opgeslagen gaat verloren.';

  @override
  String get gfxRestart => 'Herstarten';

  @override
  String get webSynced => 'Bijgewerkt met wijzigingen van een ander apparaat';

  @override
  String get webSyncedPhone => 'De wijzigingen van je telefoon zijn binnen';

  @override
  String get webWelcomeBlurb =>
      'Alles blijft op je eigen server. Geen account, geen cloud, niets te betalen.';

  @override
  String get webOwnServer => 'Jouw server, jouw regels';

  @override
  String get webOwnServerWhy =>
      'Geen accounts en geen cloud van derden. Je gegevens staan waar jij het draait.';

  @override
  String get webServerSaved => 'Opgeslagen op je server';

  @override
  String get webServerOffline => 'Je server is niet bereikbaar';

  @override
  String get webServerLocal => 'Opgeslagen in deze browser';

  @override
  String get webServerTitle => 'Jouw server';

  @override
  String webPhoneLast(String date) {
    return 'Laatste kopie van je telefoon: $date';
  }

  @override
  String get webPhoneNone => 'Nog geen kopie van je telefoon';

  @override
  String get webPhoneScan => 'Van telefoon halen';

  @override
  String get webPhoneExport => 'Naar telefoon sturen';

  @override
  String get webPhoneExportDone =>
      'In de gedeelde map gezet. Je telefoon haalt het op bij het synchroniseren';

  @override
  String get webPhoneImported => 'De wijzigingen van je telefoon zijn binnen';

  @override
  String get webPhoneNothing => 'Niets nieuws van je telefoon';

  @override
  String get webPhoneHow =>
      'Zet op je telefoon automatische back-ups aan in een map die je met Syncthing synchroniseert. De server en de telefoon halen vanzelf elkaars wijzigingen op, en samenvoegen verwijdert nooit iets.';

  @override
  String get webPhoneGuide => 'Zo stel je het in';

  @override
  String get webSignOut => 'Afmelden';

  @override
  String get wearSyncTitle => 'Telefoon';

  @override
  String get wearSyncNever => 'Nog niet gesynchroniseerd';

  @override
  String wearSyncLast(String when) {
    return 'Gesynchroniseerd op $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n trainingen wachten om naar de telefoon te gaan',
      one: '1 training wacht om naar de telefoon te gaan',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Nu synchroniseren';

  @override
  String get wearSyncHow =>
      'Zet op je telefoon Instellingen › Wear OS-horloge aan en open GymMane op allebei.';

  @override
  String get routinesOrder => 'Routines ordenen';

  @override
  String get routinesOrderHint => 'Sleep om de volgorde te veranderen.';

  @override
  String get webPhoneOff =>
      'Synchronisatie met de telefoon staat uit op deze server';

  @override
  String get toolGroupBody => 'Lichaam';

  @override
  String get toolNameProtein => 'Eiwit';

  @override
  String get toolTitleProtein => 'Eiwit per dag';

  @override
  String get toolDescProtein => 'Hoeveel eiwit per dag';

  @override
  String get toolHintProtein => 'Gram per dag, verdeeld over je maaltijden';

  @override
  String get proteinGoalLabel => 'Doel';

  @override
  String get proteinExplain =>
      'Gebaseerd op het bereik waar de meeste onderzoeken het over eens zijn voor mensen die trainen: meer als je afvalt, om je spieren te behouden. Erboven zitten is veilig, het voegt alleen weinig toe.';

  @override
  String get toolNameWater => 'Water';

  @override
  String get toolTitleWater => 'Water per dag';

  @override
  String get toolDescWater => 'Hoeveel je per dag drinkt';

  @override
  String get toolHintWater => 'Liter per dag, eten meegerekend';

  @override
  String get waterTrainingLabel => 'Training per dag';

  @override
  String get waterExplain =>
      'Ongeveer 35 ml per kilo lichaamsgewicht, plus wat extra voor elke minuut training. Drink meer op warme dagen.';

  @override
  String get autoBackupSync => 'Nu synchroniseren';

  @override
  String get autoBackupMerged =>
      'De wijzigingen van je andere apparaten zijn binnen';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint =>
      'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Gedeelde map';

  @override
  String get webPhoneFolderHow =>
      'Wordt gekozen bij het installeren van de server. Om hem te wijzigen, zet je GYMMANE_SYNC in het .env-bestand van de server en herstart je hem.';

  @override
  String get webPhoneOffHow =>
      'Om het aan te zetten, haal je GYMMANE_SYNC=off uit het .env-bestand van de server en herstart je hem.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n telefoons gesynchroniseerd',
      one: '1 telefoon gesynchroniseerd',
      zero: 'Nog geen telefoon gesynchroniseerd',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Kon de map niet lezen: $error';
  }

  @override
  String get duplicateExercise => 'Dupliceren';

  @override
  String exerciseCopyName(String name) {
    return '$name (kopie)';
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
  String get foodAiCheck =>
      'The form fills itself in. Check the values against the label before saving.';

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
  String get keepCounting => 'Door blijven tellen';

  @override
  String get keepCountingHint => 'Piept op je tijd en loopt door tot je stopt';

  @override
  String get holdOvertime => 'Extra tijd';

  @override
  String get pairSetting => 'Paar dumbbells';

  @override
  String get pairSettingHint =>
      'Noteer het gewicht van één. Het volume telt ze allebei.';

  @override
  String get helpCommon => 'Veelgestelde vragen';

  @override
  String get helpQuestions => 'Vragen';

  @override
  String get helpNoResults => 'Niets gevonden. Probeer een ander woord';

  @override
  String get helpLbQ => 'Kan ik lb gebruiken voor één oefening?';

  @override
  String helpLbA(String option) {
    return 'Ja. Open tijdens de training het ⋯-menu van de oefening en kies ‘$option’.';
  }

  @override
  String get helpSupersetQ => 'Hoe maak ik een superset?';

  @override
  String get helpSupersetA =>
      'Tik in de routine-editor op de schakel tussen twee oefeningen om ze te koppelen.';

  @override
  String get helpRangeQ => 'Hoe stel ik een herhalingsbereik in, zoals 8-12?';

  @override
  String get helpRangeA =>
      'Houd in de routine-editor de herhalingen ingedrukt.';

  @override
  String get helpRestQ => 'Kan elke oefening een eigen rust hebben?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Ja: open de oefening › $settings › $rest. Je standaardrust staat in Instellingen › $section.';
  }

  @override
  String get helpSidesQ => 'Hoe noteer ik links en rechts apart?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Open de oefening › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Dumbbells: noteer ik er één of beide?';

  @override
  String helpPairA(String pair) {
    return 'Eén. Zet ‘$pair’ aan in de instellingen van de oefening en het volume telt ze allebei.';
  }

  @override
  String get helpKeepQ => 'Kan een set op tijd langer doorlopen?';

  @override
  String helpKeepA(String keep) {
    return 'Ja: zet ‘$keep’ aan in de instellingen van de oefening. Hij piept op je tijd en telt door tot je stopt.';
  }

  @override
  String get helpDayOffQ => 'Hoe markeer ik een rust-, ziek- of reisdag?';

  @override
  String get helpDayOffA =>
      'Houd op Home de dag in je week ingedrukt. Je reeks en de herinnering laten hem met rust.';

  @override
  String get helpImportQ =>
      'Kan ik mijn trainingen uit Hevy, Strong of een andere app halen?';

  @override
  String helpImportA(String section, String row) {
    return 'Ja: Instellingen › $section › $row. Hij leest ook FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur en Lyfta.';
  }

  @override
  String get helpPhoneQ =>
      'Hoe zet ik mijn gegevens over naar een nieuwe telefoon?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Exporteer een kopie in Instellingen › $section en open die op de nieuwe telefoon met ‘$import’.';
  }

  @override
  String get helpSlowQ => 'De app is traag op mijn telefoon';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Instellingen › $section › $perf › $lite. Dat zet de vervaging uit, het zwaarste deel.';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or turn on Settings › $section › $row so only your weekly goal counts.';
  }

  @override
  String get helpPlatesQ => 'Hoeveel schijven gaan er op de stang?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Gebruik ‘$tool’ in Hulpmiddelen. De schijven en stang van je gym stel je in bij ‘$places’.';
  }

  @override
  String get helpRaceQ => 'Hoe vergelijk ik me met mijn vorige training?';

  @override
  String helpRaceA(String race) {
    return 'Tik tijdens de training op het pilletje bovenaan: ‘$race’.';
  }

  @override
  String get helpFastQ => 'Ik ben vergeten mijn vasten te stoppen';

  @override
  String helpFastA(String adjust) {
    return 'Stop het en tik op ‘$adjust’ in de melding, of tik op het vasten in het vastenblad om de tijden te wijzigen.';
  }

  @override
  String get helpGo => 'Laat zien';

  @override
  String get helpHomeOrderQ => 'Kan ik de volgorde van Home veranderen?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Ja: Instellingen › $section › ‘$row’. Houd vast en sleep de onderdelen, of zet uit wat je niet gebruikt.';
  }

  @override
  String get helpCustomQ => 'Kan ik mijn eigen oefening maken?';

  @override
  String helpCustomA(String button) {
    return 'Ja: tik in Oefeningen op ‘$button’. Je kiest naam, spieren en materiaal, en hij werkt als elke andere.';
  }

  @override
  String get helpWarmupQ => 'Kan de app opwarmsets voor me toevoegen?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Ja: open de oefening › $settings › ‘$warm’. Om ze zelf uit te rekenen, gebruik ‘$tool’ in Hulpmiddelen.';
  }

  @override
  String get helpPassQ => 'Kan ik mijn gympas in de app bewaren?';

  @override
  String helpPassA(String row, String section) {
    return 'Ja: ‘$row’ in Instellingen › $section. Hij toont de streepjescode of QR-code om bij de ingang te scannen.';
  }

  @override
  String get helpStepsQ => 'Waarom zie ik mijn stappen niet?';

  @override
  String helpStepsA(String row, String section) {
    return 'Stappen komen uit Health Connect, dat bij Android 14 en nieuwer zit. Op oudere telefoons is het er niet. Heb je het wel, zet dan ‘$row’ aan in Instellingen › $section.';
  }

  @override
  String get helpNfcQ =>
      'Kan ik mijn training starten door mijn telefoon ergens tegen te houden?';

  @override
  String helpNfcA(String row, String section) {
    return 'Ja, met een NFC-sticker: ‘$row’ in Instellingen › $section. Plak hem in de gym en tikken opent de training van vandaag.';
  }

  @override
  String get helpCleanQ => 'Hoe maak ik het scherm Voeding rustiger?';

  @override
  String helpCleanA(String button) {
    return 'Tik in Voeding bovenaan op de knop met schuifjes (‘$button’) en zet uit wat je niet bijhoudt.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Traint ook $muscles';
  }

  @override
  String get wearSyncAllow => 'Bluetooth toestaan';

  @override
  String get wearSyncSearching => 'Telefoon zoeken…';

  @override
  String get wearSyncNotFound => 'Telefoon niet gevonden';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth staat uit';

  @override
  String get watchRow => 'Wear OS-horloge';

  @override
  String get watchTitle => 'Wear OS-horloge';

  @override
  String get watchSubtitle =>
      'Je routines om je pols, je trainingen terug op je telefoon';

  @override
  String get watchPoint1 => 'Installeer GymMane op het horloge';

  @override
  String get watchPoint1Body =>
      'Het is dezelfde app als op de telefoon. Tik voor de installatiegids.';

  @override
  String get watchPoint2 => 'Open GymMane op allebei';

  @override
  String get watchPoint2Body =>
      'Ze synchroniseren vanzelf via de Bluetooth die telefoon en horloge al verbindt. Zonder internet.';

  @override
  String get watchPoint3 => 'Train met het horloge';

  @override
  String get watchPoint3Body =>
      'Wat je op het horloge doet, komt op de telefoon zodra ze allebei weer open zijn.';

  @override
  String get watchUse => 'Synchroniseren met het horloge';

  @override
  String get watchUseHint =>
      'Alleen als je een horloge hebt. Vraagt om Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Bluetooth aanzetten';

  @override
  String get watchSyncNow => 'Nu synchroniseren';

  @override
  String get watchSearching => 'Horloge zoeken…';

  @override
  String get watchSearchingHint =>
      'Open GymMane op het horloge als dat nog niet zo is.';

  @override
  String get watchBluetoothOff => 'Bluetooth staat uit.';

  @override
  String get watchNotFound =>
      'Horloge niet gevonden. Open GymMane erop en probeer het opnieuw.';

  @override
  String get watchNever => 'Nog niet gesynchroniseerd.';

  @override
  String watchLast(String when) {
    return 'Gesynchroniseerd op $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Gesynchroniseerd met $name op $when.';
  }

  @override
  String get watchTip =>
      'Bèta: nog niet op elk horloge getest. Werkt het niet, laat het ons weten op GitHub.';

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
  String get qsRow => 'Tegels in Snelle instellingen';

  @override
  String get qsRowHint =>
      'De training van vandaag of je sportschoolpas, vanuit het paneel bovenaan';

  @override
  String get qsTitle => 'Tegels in Snelle instellingen';

  @override
  String get qsSubtitle =>
      'Trek Snelle instellingen omlaag en ga er met één tik heen, zonder de app te zoeken';

  @override
  String get qsToday => 'Training van vandaag';

  @override
  String get qsTodayHint =>
      'Net als de NFC-sticker: opent wat er vandaag op het plan staat';

  @override
  String get qsPass => 'Sportschoolpas';

  @override
  String qsPassHint(String name) {
    return 'Opent $name zodat je hem bij de ingang kunt scannen';
  }

  @override
  String get qsPassNone => 'Voeg eerst je sportschoolpas toe';

  @override
  String get qsRest => 'Rustdag';

  @override
  String get qsAdd => 'Toevoegen';

  @override
  String get qsAdded => 'Toegevoegd';

  @override
  String get qsManual =>
      'Trek Snelle instellingen omlaag, tik op het potlood en sleep de GymMane-tegel naar de jouwe.';

  @override
  String get qsPassUse => 'Openen vanuit Snelle instellingen';

  @override
  String get qsPassUseHint => 'De tegel in Snelle instellingen opent deze pas';

  @override
  String get measureAbdomen => 'Buik';

  @override
  String get bfNeckBelow => 'Nek (onder de adamsappel)';

  @override
  String get bfAbdomen => 'Buik (ter hoogte van de navel)';

  @override
  String get bfWaistNarrow => 'Taille (smalste punt)';

  @override
  String get bfHipWide => 'Heup (breedste punt)';

  @override
  String get measureBp => 'Bloeddruk';

  @override
  String get measureLeft => 'Links';

  @override
  String get measureRight => 'Rechts';

  @override
  String get measureLeftShort => 'L';

  @override
  String get measureRightShort => 'R';

  @override
  String get measureOneValue => 'Eén waarde';

  @override
  String get measureNoteHint => 'Notitie (optioneel)';

  @override
  String get bpHigh => 'Systolisch';

  @override
  String get bpLow => 'Diastolisch';

  @override
  String get bpPulse => 'Hartslag';

  @override
  String get bpPulseAdd => '+ Hartslag';

  @override
  String get autoHold => 'Tijdsets koppelen';

  @override
  String get autoHoldHint => 'Na de rust start de volgende tijdset vanzelf';

  @override
  String get recoveryTitle => 'Herstel';

  @override
  String get recoverySettingHint =>
      'Sauna, kou en ademhaling, los van je krachttraining';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'IJsbad';

  @override
  String get recoveryKindContrast => 'Contrast';

  @override
  String get recoveryKindBreath => 'Ademhaling';

  @override
  String get recoveryDescSauna => 'Tijd, hitte en rondes';

  @override
  String get recoveryDescCold => 'IJsbad of koude douche';

  @override
  String get recoveryDescContrast => 'Warm en koud, ronde na ronde';

  @override
  String get recoveryDescBreath => 'Begeleid, om alles te vertragen';

  @override
  String get recoveryThisWeek => 'Deze week';

  @override
  String get recoveryHeat => 'Warmte';

  @override
  String get recoveryCold => 'Kou';

  @override
  String get recoveryLog => 'Vastleggen';

  @override
  String get recoveryRecent => 'Laatste';

  @override
  String get recoveryEmpty =>
      'Nog niets. Leg een sauna, ijsbad of een paar minuten ademhaling vast: het blijft los van je trainingen.';

  @override
  String get recoveryMinutes => 'Minuten';

  @override
  String get recoveryTemp => 'Temperatuur';

  @override
  String get recoveryRounds => 'Rondes';

  @override
  String get recoveryAdd => 'Toevoegen';

  @override
  String get recoveryNoteHint => 'Hoe voelde het? (optioneel)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'Tijd meten';

  @override
  String get recoveryTimerStop => 'Stop';

  @override
  String get recoveryDeleteTitle => 'Deze invoer verwijderen?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rondes',
      one: '1 ronde',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min min deze week';
  }

  @override
  String get breathIn => 'Adem in';

  @override
  String get breathHold => 'Vasthouden';

  @override
  String get breathOut => 'Adem uit';

  @override
  String get breathRest => 'Rust';

  @override
  String get breathBox => 'Box';

  @override
  String get breathRelax => 'Ontspannen';

  @override
  String get breathEven => 'Gelijkmatig';

  @override
  String get breathStart => 'Start';

  @override
  String get breathAgain => 'Nog eens';

  @override
  String get breathDone => 'Klaar';

  @override
  String get mealAiNoData => 'The AI answered in words, with no data';

  @override
  String get mealAiNoDataHint =>
      'Paste the whole request again. Some assistants refuse when they can’t see the photo or the meal isn’t clear: describe it in one sentence.';

  @override
  String get mealAiCutOff => 'The answer got cut off';

  @override
  String get mealAiCutOffHint =>
      'Ask it to send the rest, or to answer with fewer foods.';

  @override
  String get recoveryGoal => 'Doel';

  @override
  String get recoveryRest => 'Rust';

  @override
  String get recoveryStart => 'Timer starten';

  @override
  String get recoveryJustLog => 'Vastleggen zonder timer';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Ronde $n van $total';
  }

  @override
  String get recoveryPause => 'Pauze';

  @override
  String get recoveryResume => 'Hervatten';

  @override
  String get recoveryNext => 'Volgende';

  @override
  String get recoveryFinish => 'Afronden';

  @override
  String get recoveryOvertime => 'Extra';

  @override
  String get recoveryFeel => 'Hoe voelde het?';

  @override
  String get recoveryFeelLow => 'Slechter';

  @override
  String get recoveryFeelHigh => 'Beter';

  @override
  String get recoveryGoalHeat => 'Warmtedoel (minuten per week)';

  @override
  String get recoveryGoalCold => 'Kouddoel (minuten per week)';

  @override
  String recoveryOfGoal(int min) {
    return 'van $min min deze week';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Langste kou: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Langst vastgehouden: $time';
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
  String get recoveryMobility => 'Mobiliteit en stretchen';

  @override
  String get recoveryMobilityHint => 'Open de stretches in de bibliotheek';

  @override
  String get recoveryTipTitle => 'Voor je begint';

  @override
  String get recoveryTipBody =>
      'Drink water, ga eruit als je duizelig wordt en doe nooit alleen intense kou. Heb je een hart- of bloeddrukprobleem, vraag het dan eerst aan je arts.';

  @override
  String get recoveryTipOk => 'Begrepen';

  @override
  String get breathRetention => 'Retentie';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths diepe ademhalingen, adem dan uit en houd vast zolang het prettig is. $rounds rondes.';
  }

  @override
  String get breathRetentionSafe =>
      'Zit of lig, nooit in het water of tijdens het rijden.';

  @override
  String get breathFast => 'Adem diep';

  @override
  String get breathHoldOut => 'Adem uit en houd vast';

  @override
  String get breathRelease => 'Adem';

  @override
  String get breathRecover => 'Adem in en houd vast';

  @override
  String get bodyLoadSetting => 'Je lichaamsgewicht meetellen';

  @override
  String get bodyLoadSettingHint =>
      'Het volume gebruikt je gewicht van die dag plus het extra gewicht (min de hulp bij geassisteerde oefeningen). Records gebruiken nog steeds het extra gewicht.';

  @override
  String get lengthUnitsLabel => 'Lichaamsmaten';

  @override
  String get workoutFullView => 'Volledige weergave';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Blok $n van $total';
  }

  @override
  String get routineAddAgain => 'Nog eens toevoegen';

  @override
  String get routineAddAgainHint =>
      'Doe het later in deze training nog eens, met eigen sets';

  @override
  String get routineAddedAgain => 'Aan het eind nog eens toegevoegd';

  @override
  String get routineAddedAgainHint => 'Sleep het naar waar je het doet';

  @override
  String get restGlowSetting => 'Licht aan het eind van de rust';

  @override
  String get restGlowHint =>
      'De randen van het scherm lichten op als de rust voorbij is, zodat je het merkt ook als je de piep niet hoort';

  @override
  String bodyweightRatio(String x) {
    return 'Je geschatte 1RM is $x× je lichaamsgewicht';
  }

  @override
  String get healthAddReading => 'Meting toevoegen';

  @override
  String get healthFromYours =>
      'Uit Health Connect en je eigen metingen · laatste 30 dagen';

  @override
  String get reportKindSummary => 'Samenvatting';

  @override
  String get reportKindSummaryHint =>
      'De periode in één oogopslag: totalen, records en gemiddelden';

  @override
  String get reportKindTraining => 'Training';

  @override
  String get reportKindTrainingHint =>
      'Voor je coach: elke training met sets, RPE en notities';

  @override
  String get reportKindNutrition => 'Voeding';

  @override
  String get reportKindNutritionHint =>
      'Voor je diëtist: doelen, dagtotalen en elke maaltijd';

  @override
  String get reportKindFull => 'Alles';

  @override
  String get reportKindFullHint =>
      'Training, voeding, lichaam en gezondheid, dag voor dag';

  @override
  String get reportKindFullNoFoodHint =>
      'Training, lichaam en gezondheid, dag voor dag';

  @override
  String get reportKickerTraining => 'GEDETAILLEERD TRAININGSRAPPORT';

  @override
  String get reportKickerNutrition => 'VOEDINGSRAPPORT';

  @override
  String get reportKickerFull => 'VOLLEDIG RAPPORT';

  @override
  String get reportWorkoutLog => 'Trainingslog';

  @override
  String get reportFoodLog => 'Voedingslog';

  @override
  String get reportDayByDay => 'Dag voor dag';

  @override
  String get reportGoalsLabel => 'Dagdoel';

  @override
  String get reportGoalsRest => 'Doel op rustdagen';

  @override
  String get reportKcalOnTarget => 'Dagen binnen 10 % van het caloriedoel';

  @override
  String get reportProteinMet => 'Dagen met het eiwitdoel gehaald';

  @override
  String get reportDailyTotals => 'Dagtotalen';

  @override
  String get reportDateCol => 'DATUM';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n metingen',
      one: '1 meting',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Gezondheid · daggemiddelde';

  @override
  String get reportBodyHealth => 'Lichaam en gezondheid';

  @override
  String get reportCopyMarkdown => 'Kopiëren als Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Gedetailleerde rapporten beslaan tot $n dagen, tot de laatste gekozen dag.';
  }

  @override
  String get nutritionCopyDay => 'De dag kopiëren';

  @override
  String get nutritionCopyFood => 'Alleen eten';

  @override
  String get nutritionCopyFoodHint =>
      'Maaltijden, voedingsmiddelen, calorieën en macro\'s';

  @override
  String get nutritionCopyAll => 'De hele dag';

  @override
  String get nutritionCopyAllHint =>
      'Ook je training, gewicht en gezondheidsgegevens';

  @override
  String get routineGroupHint =>
      'Een groep is een map om je routines te ordenen. De oefeningen blijven in de routine.';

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
  String get ramadanTimesHint =>
      'Use your city\'s times and adjust them every few days.';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fasts',
      one: '1 fast',
    );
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
  String get ramadanRestartBody =>
      'Your fasts and days to make up go back to zero.';

  @override
  String get trendFullView => 'Volledige weergave';

  @override
  String get trendTop => 'Zwaarste set';

  @override
  String get trendTopAssisted => 'Minste hulp';

  @override
  String get trendReps => 'Meeste herhalingen';

  @override
  String get trendVolume => 'Volume';

  @override
  String get trendTotalReps => 'Totaal herhalingen';

  @override
  String get trendSlope => 'Trend';

  @override
  String get trendFlat => 'Stabiel';

  @override
  String trendUpMonth(String v) {
    return 'Ongeveer $v meer per maand';
  }

  @override
  String trendDownMonth(String v) {
    return 'Ongeveer $v minder per maand';
  }

  @override
  String trendUpWeek(String v) {
    return 'Ongeveer $v meer per week';
  }

  @override
  String trendDownWeek(String v) {
    return 'Ongeveer $v minder per week';
  }

  @override
  String get trendFlatLine => 'Stabiel in deze periode';

  @override
  String trendPerMonth(String v) {
    return '$v/mnd';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/wk';
  }

  @override
  String get trendLineHint =>
      'De stippellijn is je trend. Sleep over de grafiek om elke dag te zien.';

  @override
  String get trendNeedMore =>
      'Leg het in deze periode nog een paar keer vast om een trend te zien.';

  @override
  String get muscleGoalsHint =>
      'Hoeveel zware sets je per spier wilt. Kies een niveau voor allemaal en stem daarna elke spier af.';

  @override
  String get muscleGoalsAll => 'Alle spieren';

  @override
  String get muscleLevelKeep => 'Onderhoud';

  @override
  String get muscleLevelLight => 'Licht';

  @override
  String get muscleLevelStandard => 'Standaard';

  @override
  String get muscleLevelHigh => 'Hoog';

  @override
  String get muscleLevelMax => 'Zeer hoog';

  @override
  String get muscleGoalsWeek => 'Per week';

  @override
  String get muscleGoalsMonth => 'Per maand';

  @override
  String get muscleGoalOff => 'Train ik niet';

  @override
  String get muscleGoalReset => 'Zoals alle';

  @override
  String get muscleGoalsEdit => 'Doelen';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done van $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n van $total spieren op doel';
  }

  @override
  String get addMusclesWidget => 'Widget sets per spier toevoegen';

  @override
  String get widgetHintMuscles => 'Je sets van deze week per spier, als lijst';

  @override
  String get bodyShareSetting => 'Deel van het lichaamsgewicht';

  @override
  String get bodyShareHint =>
      'Hoeveel van je gewicht je beweegt. Push-ups ongeveer 65 %, pull-ups en squats 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Eigen waarde · tik om terug te gaan naar $percent %';
  }

  @override
  String get recoveryAdjust => 'Aanpassen';

  @override
  String get recoverySpeedTitle => 'Je herstel';

  @override
  String get recoverySpeedHint =>
      'Zegt de kaart dat een spier klaar is en voelt hij nog stijf, kies dan Langzaam.';

  @override
  String get recoverySpeedLabel => 'Hoe snel je herstelt';

  @override
  String get recoverySpeedFast => 'Snel';

  @override
  String get recoverySpeedNormal => 'Normaal';

  @override
  String get recoverySpeedSlow => 'Langzaam';

  @override
  String get recoveryHowItWorks =>
      'Het telt elke set met zijn herhalingen, hoe zwaar hij voor jou was (vergeleken met je beste op die oefening) en de inspanning die je vastlegt: een set tot falen vermoeit meer dan een met 3 herhalingen over, en een lange sessie heeft meer tijd nodig om weg te ebben.';

  @override
  String get trendChange => 'Verandering in de periode';

  @override
  String get trendCount => 'Invoeren';

  @override
  String get trendLow => 'Laagste';

  @override
  String get dayTapHint =>
      'Tik op een oefening of de tijd om ze te corrigeren.';

  @override
  String get forgotEndTitle => 'Vergeten te stoppen?';

  @override
  String forgotEndBody(String time) {
    return 'Je laatste set was om $time. Als je daar stopte, sluit de training dan op dat tijdstip af zodat de duur klopt.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Afsluiten om $time';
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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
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
  String get scannerBody =>
      'Scan a barcode and it sends you the food, ready to check.';

  @override
  String get scannerBody2 =>
      'It looks products up online, so it lives in its own app.';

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
  String get importPasteHintNoAi =>
      'Paste a routine here: one shared from GymMane, JSON or CSV.';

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
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routes',
      one: '1 route',
    );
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
  String get widgetGlassIosStep1 =>
      'Touch and hold the Home Screen, tap Edit and then Customize';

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
  String get tplCalisPush =>
      '5-level bodyweight push progression from negatives to one-arm push-ups';

  @override
  String get tplCalisPull =>
      'Warm-up plus 5 levels from rows and hangs to strict pull-ups';

  @override
  String get tplCalisSquat =>
      'Warm-up plus 5 levels from deep squats to unassisted pistol squats';

  @override
  String get holdToFinish => 'Hold to finish';

  @override
  String get arrangeAction => 'Arrange';

  @override
  String get arrangeTitle => 'Arrange this routine';

  @override
  String get arrangeSpread => 'Spread the muscles';

  @override
  String get arrangeSpreadHint =>
      'Reorders so the same muscle doesn\'t come twice in a row';

  @override
  String get arrangePair => 'Make supersets';

  @override
  String get arrangePairHint =>
      'Links back-to-back exercises that share no muscle';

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
  String get bpGuide =>
      'Categories follow the AHA guide: normal is under 120/80.';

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
      other:
          'Ticks the $count days it was due, so your stats start with your history.',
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
  String get progSchemeTopHint =>
      'One heavy set, then lighter ones. The heavy one decides when to go up.';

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
  String get progWaveNoTm =>
      'Set your training max to start: about 90 % of your best single.';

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
  String get detailTargetPectoralisMajorClavicular =>
      'Pectoralis major (clavicular part)';

  @override
  String get detailTargetPectoralisMajorSternocostal =>
      'Pectoralis major (sternocostal part)';

  @override
  String get detailTargetPectoralisMajorAbdominal =>
      'Pectoralis major (abdominal part)';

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
  String get detailTargetTricepsBrachiiLateral =>
      'Triceps brachii (lateral head)';

  @override
  String get detailTargetTricepsBrachiiMedial =>
      'Triceps brachii (medial head)';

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
  String get detailTargetExtensorCarpiRadialisLongus =>
      'Extensor carpi radialis longus';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis =>
      'Extensor carpi radialis brevis';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'Extensor carpi ulnaris';

  @override
  String get detailTargetExtrinsicFingerFlexors => 'Extrinsic finger flexors';

  @override
  String get detailTargetFlexorDigitorumSuperficialis =>
      'Flexor digitorum superficialis';

  @override
  String get detailTargetFlexorDigitorumProfundus =>
      'Flexor digitorum profundus';

  @override
  String get detailTargetFlexorPollicisLongus => 'Flexor pollicis longus';

  @override
  String get detailTargetExtrinsicFingerExtensors =>
      'Extrinsic finger extensors';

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
  String get detailTargetAdductorMagnusAdductor =>
      'Adductor magnus (adductor part)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar =>
      'Adductor magnus (ischiocondylar part)';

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
  String get detailTargetAbductorDigitiMinimiFoot =>
      'Abductor digiti minimi (foot)';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot =>
      'Flexor digiti minimi brevis (foot)';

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
  String get periodTracking => 'Menstruatiecyclus bijhouden';

  @override
  String get periodTrackingHint =>
      'Cyclusregistratie is optioneel; zonder activering blijft de functie op de achtergrond.';

  @override
  String get periodSlowDownHint =>
      'Kies gerust voor een lichtere training als dat beter voelt.';

  @override
  String get periodLogTitle => 'Menstruatieregistraties';

  @override
  String get periodEstimateDisclaimer =>
      'Dit zijn alleen kalenderinschattingen, geen anticonceptie of medisch advies.';

  @override
  String get periodCalendarIntro =>
      'Kies een dag om je menstruatie en optionele dagdetails vast te leggen.';

  @override
  String get periodLegendLogged => 'Geregistreerde menstruatie';

  @override
  String get periodLegendProjected => 'Verwachte menstruatie';

  @override
  String get periodLegendFertile => 'Geschat vruchtbaar venster';

  @override
  String get periodLegendDetails => 'Dagdetails geregistreerd';

  @override
  String get periodShowPeriodForecast => 'Verwachte menstruatie tonen';

  @override
  String get periodShowFertilityForecast => 'Geschat vruchtbaar venster tonen';

  @override
  String get periodForecastNeedsHistory =>
      'Nog geen persoonlijke schatting. Registreer minstens twee cyclusstarts en twee voltooide menstruaties.';

  @override
  String get periodNextExpected => 'Verwachte volgende menstruatie';

  @override
  String get periodEstimatedPhase => 'Geschatte fase voor deze dag';

  @override
  String get periodLearnPhases => 'Meer over de fasen';

  @override
  String get periodPhasesTitle => 'Cyclusfasen';

  @override
  String get periodPhasesIntro =>
      'Alleen een algemene richtlijn. De timing verschilt per persoon en cyclus.';

  @override
  String get periodPhaseMenstrual => 'Menstruatiefase';

  @override
  String get periodPhaseFollicular => 'Folliculaire fase';

  @override
  String get periodPhaseOvulatory => 'Ovulatiefase';

  @override
  String get periodPhaseLuteal => 'Luteale fase';

  @override
  String get periodPhaseMenstrualInfo =>
      'Tijdens de menstruatiebloeding wordt het baarmoederslijmvlies afgestoten.';

  @override
  String get periodPhaseFollicularInfo =>
      'Follikels ontwikkelen zich en het baarmoederslijmvlies kan opnieuw aangroeien.';

  @override
  String get periodPhaseOvulatoryInfo =>
      'Rond deze fase kan de ovulatie plaatsvinden; een kalenderinschatting kan dit niet bevestigen.';

  @override
  String get periodPhaseLutealInfo =>
      'Deze fase volgt op de ovulatie; duur en symptomen kunnen variëren.';

  @override
  String get periodPhaseCaveat =>
      'Deze beschrijvingen zijn informatief, geen diagnose of manier om vruchtbaarheid vast te stellen. Bespreek gezondheidsvragen met een zorgverlener.';

  @override
  String get periodSelectedDay => 'Geselecteerde dag';

  @override
  String get periodEndOnSelectedDay =>
      'Markeer dat de menstruatie op deze dag eindigde';

  @override
  String get periodStartOnSelectedDay =>
      'Markeer dat de menstruatie op deze dag begon';

  @override
  String get periodAlreadyRecorded =>
      'Deze dag valt al binnen een geregistreerde menstruatie.';

  @override
  String get periodDailyDetailsTitle => 'Dagdetails';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => 'Van Health Connect';

  @override
  String get periodFlow => 'Bloedverlies';

  @override
  String get periodFlowIntensity => 'Hoeveelheid bloedverlies';

  @override
  String get periodFlowSpotting => 'Licht bloedverlies';

  @override
  String get periodFlowLight => 'Licht';

  @override
  String get periodFlowMedium => 'Gemiddeld';

  @override
  String get periodFlowHeavy => 'Hevig';

  @override
  String get periodClots => 'Bloedstolsels gezien';

  @override
  String get periodClotsNone => 'Geen';

  @override
  String get periodClotsSmall => 'Klein';

  @override
  String get periodClotsMedium => 'Gemiddeld';

  @override
  String get periodClotsLarge => 'Groot';

  @override
  String get periodPainLevel => 'Pijn of krampen (0–10)';

  @override
  String get periodNone => 'geen';

  @override
  String get periodSymptoms => 'Symptomen';

  @override
  String get periodCervicalMucus => 'Cervixslijm';

  @override
  String get periodMucusDry => 'Droog';

  @override
  String get periodMucusSticky => 'Plakkerig';

  @override
  String get periodMucusCreamy => 'Romig';

  @override
  String get periodMucusWatery => 'Waterig';

  @override
  String get periodMucusEggWhite => 'Als eiwit';

  @override
  String get periodProduct => 'Menstruatieproduct';

  @override
  String get periodProductPad => 'Maandverband';

  @override
  String get periodProductTampon => 'Tampon';

  @override
  String get periodProductCup => 'Menstruatiecup';

  @override
  String get periodProductDisc => 'Menstruatiedisc';

  @override
  String get periodProductOther => 'Anders';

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
  String get periodInsightsTitle => 'Cycle & training patterns';

  @override
  String get periodInsightsIntro =>
      'Explore your daily wellbeing and workout check-ins across estimated cycle phases and days.';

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
      'Add day-level energy or sleep in the period calendar, or rate a workout, to build your cycle charts.';

  @override
  String get periodInsightsNoMetric =>
      'There are no observations for this measure yet. Choose another measure or add a rating.';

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
      'These are patterns in your records, not evidence that your cycle caused a change in wellbeing or training.';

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
  String get periodCheckProduct => 'Product controleren';

  @override
  String get periodChangeProduct => 'Vervangen / legen';

  @override
  String get periodProductChecked => 'Gecontroleerd';

  @override
  String get periodProductChanged => 'Vervangen of geleegd';

  @override
  String get periodPrivateNotes => 'Notities';

  @override
  String get periodHealthConnectHint =>
      'Als dit is ingeschakeld, kunnen ondersteunde gegevens over bloedverlies en cervixslijm met Health Connect worden gesynchroniseerd. Notities en overige details blijven in Jesselicious.';

  @override
  String get periodOptional => 'Optioneel';

  @override
  String get periodNotRecorded => 'Niet geregistreerd';

  @override
  String get periodDaySaved => 'Dagdetails opgeslagen.';

  @override
  String get periodCycleDetails => 'Cyclusdetails';

  @override
  String get periodCycleNotes => 'Cyclusnotities';

  @override
  String get periodCycleLength => 'Cyclusduur';

  @override
  String periodDays(int days) {
    return '$days dagen';
  }

  @override
  String get periodCycleRecord => 'Menstruatieregistratie';

  @override
  String get periodStarted => 'Begonnen';

  @override
  String get periodEnded => 'Geëindigd';

  @override
  String get periodEditCycle => 'Cyclusdetails bewerken';

  @override
  String get periodSymptomCramps => 'Krampen';

  @override
  String get periodSymptomBloating => 'Opgeblazen gevoel';

  @override
  String get periodSymptomHeadache => 'Hoofdpijn';

  @override
  String get periodSymptomFatigue => 'Vermoeidheid';

  @override
  String get periodSymptomLowMood => 'Somber humeur';

  @override
  String get periodSymptomNausea => 'Misselijkheid';

  @override
  String get periodSymptomBackPain => 'Rugpijn';

  @override
  String get periodSymptomBreastTenderness => 'Gevoelige borsten';

  @override
  String get periodSymptomDiarrhea => 'Diarree';

  @override
  String get periodSymptomCravings => 'Eetbuien';

  @override
  String get periodSymptomInsomnia => 'Slaapproblemen';

  @override
  String get periodSymptomDizziness => 'Duizeligheid';

  @override
  String get healthLinkReadPeriods => 'Menstruatiegegevens lezen';

  @override
  String get healthLinkReadPeriodsHint =>
      'Importeer menstruaties die door andere gezondheidsapps zijn geregistreerd.';

  @override
  String get healthLinkWritePeriods => 'Menstruaties delen met Health Connect';

  @override
  String get healthLinkWritePeriodsHint =>
      'Verstuur menstruatiegegevens van Jesselicious naar Health Connect.';

  @override
  String get periodHealthPermissionDenied =>
      'De toestemming voor Health Connect is niet verleend.';

  @override
  String get healthPeriodSources => 'Jesselicious-log · Health Connect';

  @override
  String get periodMarkOngoing => 'Markeren als huidige menstruatie';

  @override
  String get periodAverageCycle => 'Gemiddelde cyclusduur';

  @override
  String get periodOptionalDetails => 'Optionele details';

  @override
  String get periodOngoing => 'Lopend';

  @override
  String get periodAddEntry => 'Registratie toevoegen';

  @override
  String get periodAlreadyStarted =>
      'Er is al een menstruatiestart voor deze dag geregistreerd.';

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
  String get placeFixHint =>
      'Swap only the ones you want. Nothing changes on its own.';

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
  String get planMusclesHint =>
      'What you train if you do your whole weekly plan';

  @override
  String get planMusclesHintRotation =>
      'What you train in a normal week of your rotation';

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
  String get watchUnnamedRowHint =>
      'When your watch only says \"other workout\"';

  @override
  String get addStepsWidget => 'Add steps widget';

  @override
  String get widgetHintSteps =>
      'Footprints that light up as you walk. Make it bigger to see your week';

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
  String get pinIos =>
      'Touch and hold the Home Screen, tap Edit and look for GymMane in the widgets';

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
  String get nfcIosStep2Body =>
      'Choose “Run Immediately” so it does not ask every time.';

  @override
  String get nfcIosStep3 => 'Add the GymMane action';

  @override
  String get nfcIosStep3Body =>
      'Look for GymMane and choose “Today\'s workout” or “Gym pass”.';

  @override
  String get nfcIosOpen => 'Open Shortcuts';

  @override
  String get nfcIosTip =>
      'Any NFC sticker works and you do not need to write it. You need an iPhone XS, XR or later.';
}
