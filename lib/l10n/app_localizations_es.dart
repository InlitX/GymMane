// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get languageName => 'Español';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% vs. mes pasado';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Nivel $level · $streak';
  }

  @override
  String get save => 'GUARDAR';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelCaps => 'CANCELAR';

  @override
  String get deleteCaps => 'BORRAR';

  @override
  String get done => 'LISTO';

  @override
  String get set => 'Fijar';

  @override
  String get home => 'INICIO';

  @override
  String get progress => 'PROGRESO';

  @override
  String get exercises => 'EJERCICIOS';

  @override
  String get settings => 'AJUSTES';

  @override
  String get today => 'HOY';

  @override
  String get thisWeek => 'ESTA SEMANA';

  @override
  String get recommended => 'RECOMENDADOS';

  @override
  String get goal => 'OBJETIVO';

  @override
  String get volume => 'VOLUMEN';

  @override
  String get setsToday => 'SERIES HOY';

  @override
  String get prs => 'RÉCORDS';

  @override
  String get todaysFocus => 'FOCO DE HOY';

  @override
  String get todaysRoutine => 'RUTINA DE HOY';

  @override
  String get startWorkout => 'EMPEZAR';

  @override
  String get routines => 'RUTINAS';

  @override
  String get tools => 'HERRAMIENTAS';

  @override
  String get firstSessionHint =>
      'Elige tus músculos y registra tu primera sesión';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ejercicios',
      one: '$n ejercicio',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'DÍA DE EMPUJE';

  @override
  String get pullDay => 'DÍA DE TIRÓN';

  @override
  String get legDay => 'DÍA DE PIERNA';

  @override
  String get pushFocus => 'Pecho · Hombros · Tríceps';

  @override
  String get pullFocus => 'Espalda · Bíceps · Trapecio';

  @override
  String get legFocus => 'Cuádriceps · Isquios · Glúteos';

  @override
  String get train => 'ENTRENAR';

  @override
  String get step1 => 'PASO 1 DE 2';

  @override
  String get step2 => 'PASO 2 DE 2';

  @override
  String get chooseFocus => 'ELIGE TU FOCO';

  @override
  String get buildSession => 'MONTA TU SESIÓN';

  @override
  String get tapMuscles =>
      'Toca los músculos que quieras entrenar, frente y espalda.';

  @override
  String get continueBtn => 'CONTINUAR';

  @override
  String get nothingForFocus => 'Aún no hay nada para este foco';

  @override
  String get goBackPick =>
      'Vuelve atrás y elige un músculo con ejercicios en tu biblioteca.';

  @override
  String pickedHint(int n) {
    return 'Te hemos montado una sesión. Toca para añadir o quitar cualquiera de los $n.';
  }

  @override
  String get pickAnExercise => 'ELIGE UN EJERCICIO';

  @override
  String get searchAllExercises => 'Busca cualquier ejercicio…';

  @override
  String get noExercisesMatch => 'Ningún ejercicio coincide';

  @override
  String get createItInstead => 'Créalo como ejercicio propio';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n EJERCICIOS',
      one: '$n EJERCICIO',
    );
    return 'EMPEZAR · $_temp0';
  }

  @override
  String get inProgress => 'EN CURSO';

  @override
  String get paused => 'EN PAUSA';

  @override
  String get last => 'ÚLTIMA';

  @override
  String get rest => 'DESCANSO';

  @override
  String get skip => 'SALTAR';

  @override
  String get addSet => '+ AÑADIR SERIE';

  @override
  String get finishSession => 'TERMINAR';

  @override
  String get setDone => 'SERIE HECHA';

  @override
  String get nextExercise => 'SIGUIENTE';

  @override
  String get dropExerciseAction => 'Quitar ejercicio';

  @override
  String get restOff => 'Apagado';

  @override
  String get miniRest => 'Descanso en rest-pause y cluster';

  @override
  String get miniRestHint => 'Antes de rest-pause o cluster';

  @override
  String get gymPass => 'Pase del gimnasio';

  @override
  String get gymPassEmpty =>
      'Guarda aquí el código de tu gimnasio y entra sin sacar la tarjeta';

  @override
  String get gymPassAdd => 'Añadir pase';

  @override
  String get gymPassScan => 'Hacer una foto al código';

  @override
  String get gymPassScanHint => 'Con la cámara del móvil';

  @override
  String get gymPassPhoto => 'Desde una foto o captura';

  @override
  String get gymPassPhotoHint =>
      'Por ejemplo, una captura de la app de tu gimnasio';

  @override
  String get gymPassType => 'Escribir el número';

  @override
  String get gymPassTypeHint =>
      'Para códigos de barras: el número impreso debajo';

  @override
  String get gymPassNotFound =>
      'No hay ningún QR en esa imagen. Prueba con otra más nítida o escribe el número.';

  @override
  String get gymPassName => 'Nombre del gimnasio';

  @override
  String get gymPassDefaultName => 'Mi gimnasio';

  @override
  String get gymPassCode => 'Código';

  @override
  String get gymPassFormat => 'Tipo de código';

  @override
  String get gymPassInvalid => 'Ese número no vale para este tipo de código';

  @override
  String get gymPassShowHint => 'Acércalo al lector. El brillo sube solo.';

  @override
  String get gymPassMoveHint => 'Arrástralo arriba o abajo si hace falta.';

  @override
  String get gymPassDeleted => 'Pase borrado';

  @override
  String get gymPassEdit => 'Editar pase';

  @override
  String get gymPassShow => 'Enseñar en la entrada';

  @override
  String get gymPassPrivate =>
      'Se queda solo en tu móvil. No se sube a ningún sitio.';

  @override
  String get gymPassColor => 'Color';

  @override
  String get gymPassRescan => 'Leer el código otra vez';

  @override
  String get gymPassReading => 'Leyendo el código…';

  @override
  String get gymPassSettingHint => 'Tu tarjeta del gimnasio en el perfil';

  @override
  String get gymPassMember => 'Socio';

  @override
  String get widgetHintActivity => 'Tu mapa de días entrenados';

  @override
  String get widgetHintStats => 'Racha, volumen y sesiones de la semana';

  @override
  String get widgetHintBody => 'Los músculos que has trabajado';

  @override
  String get widgetHintToday => 'De un vistazo: ¿has entrenado hoy?';

  @override
  String get widgetHintWeek => 'Tu plan de la semana, día a día';

  @override
  String get supportHintBug => 'Cuéntame qué ha fallado, en GitHub';

  @override
  String get supportHintFeature => 'Propón una idea para la app';

  @override
  String get supportHintStar => 'Ayuda a que más gente la encuentre';

  @override
  String get supportHintCoffee => 'Apoya el desarrollo. Gratis y sin anuncios';

  @override
  String get bodyweightNoteHint =>
      'Añade una nota: cómo te sientes, qué estás probando… (opcional)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Usar $unit en este ejercicio';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'REPS';

  @override
  String weightCol(String unit) {
    return 'PESO ($unit)';
  }

  @override
  String get repsTitle => 'REPS';

  @override
  String weightTitle(String unit) {
    return 'PESO ($unit)';
  }

  @override
  String get sessionComplete => 'ENTRENO REGISTRADO';

  @override
  String get finishHeadlinePr => 'Récord personal nuevo';

  @override
  String get finishHeadlineGoal => 'Objetivo semanal cumplido';

  @override
  String get finishHeadlineStreak => 'Racha viva';

  @override
  String get finishHeadlineDefault => 'Uno más en el saco';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs ejercicios',
      one: 'un ejercicio',
    );
    return 'Has levantado más que nunca en $_temp0. Ya está en tus récords.';
  }

  @override
  String get finishBodyGoal =>
      'Has hecho las sesiones que te propusiste esta semana.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak días seguidos. Lo difícil es no parar.';
  }

  @override
  String get finishBodyDefault =>
      'Registrado y contado. Lo que mueve los números es la constancia.';

  @override
  String get vsLastTime => 'VS. LA ÚLTIMA VEZ';

  @override
  String get firstTime => 'Primera vez registrado';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n récords nuevos',
      one: '$n récord nuevo',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'DURACIÓN';

  @override
  String get setsCaps => 'SERIES';

  @override
  String exerciseXofY(int i, int n) {
    return 'EJERCICIO $i DE $n';
  }

  @override
  String get decrease => 'Bajar';

  @override
  String get increase => 'Subir';

  @override
  String markSet(int n) {
    return 'Marcar la serie $n como hecha';
  }

  @override
  String get pauseWorkout => 'Pausar el entreno';

  @override
  String get resumeWorkout => 'Reanudar el entreno';

  @override
  String get discardTitle => '¿Descartar el entreno?';

  @override
  String get discardBody => 'Perderás las series de esta sesión.';

  @override
  String get keepTraining => 'Seguir entrenando';

  @override
  String get discard => 'Descartar';

  @override
  String get notifRestChannel => 'Temporizador de descanso';

  @override
  String get notifRestChannelWhy =>
      'Te avisa cuando termina el descanso entre series';

  @override
  String get notifAlertChannel => 'Temporizador de descanso (aviso)';

  @override
  String get notifAlertChannelWhy =>
      'Muestra un aviso en cuanto acaba el descanso';

  @override
  String get restOverTitle => 'Se acabó el descanso';

  @override
  String get restOverBody => 'A por ello, te espera la siguiente serie.';

  @override
  String get allTimeSessions => 'SESIONES';

  @override
  String get allTimeTime => 'TIEMPO';

  @override
  String get allTimeSets => 'SERIES';

  @override
  String get consistency => 'CONSTANCIA';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sesiones registradas',
      one: '$n sesión registrada',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return 'racha de $n $_temp0';
  }

  @override
  String get bodyweight => 'PESO CORPORAL';

  @override
  String get logBodyweight => 'ANOTAR PESO';

  @override
  String get trackWeight => 'Sigue tu peso en el tiempo';

  @override
  String get muscleMap => 'MAPA MUSCULAR';

  @override
  String get bodyMap => 'Mapa corporal';

  @override
  String get days7 => '7D';

  @override
  String get days30 => '30D';

  @override
  String get days90 => '90D';

  @override
  String get days365 => '1A';

  @override
  String get daysAll => 'Todo';

  @override
  String get weeklyAvgTitle => 'Media por semana';

  @override
  String weekOfDate(String date) {
    return 'Semana del $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change en este periodo';
  }

  @override
  String get heatLow => 'Sin tocar';

  @override
  String get heatHigh => 'Volumen pleno';

  @override
  String get muscleMapEmpty =>
      'Registra una sesión y tu cuerpo se irá encendiendo aquí.';

  @override
  String get muscleSeeExercises => 'Ejercicios';

  @override
  String get muscleMapHint => 'Toca un músculo para ver lo que le ha tocado.';

  @override
  String muscleMapBehind(String names) {
    return 'Te estás dejando: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% del objetivo';
  }

  @override
  String get muscleSplit => 'REPARTO MUSCULAR';

  @override
  String get personalRecords => 'RÉCORDS PERSONALES';

  @override
  String get strength1rm => 'FUERZA · 1RM EST.';

  @override
  String get strengthEmpty =>
      'Registra un ejercicio dos veces y aquí saldrá su curva de fuerza.';

  @override
  String oneRmEst(String w) {
    return '1RM est. $w';
  }

  @override
  String get restDayShort => 'Descanso';

  @override
  String get restDay => 'Día de descanso, nada registrado.';

  @override
  String get delete => 'Borrar';

  @override
  String get deleteEntry => '¿Borrar esta anotación?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" desaparecerá de este día, y de tus récords y gráficas.';
  }

  @override
  String get bodyweightHistory => 'HISTORIAL';

  @override
  String get exercisesCaps => 'EJERCICIOS';

  @override
  String get timeCaps => 'TIEMPO';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ejercicios en tu biblioteca',
      one: '$n ejercicio en tu biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Buscar ejercicios';

  @override
  String get muscleFilter => 'MÚSCULO';

  @override
  String get levelFilter => 'NIVEL';

  @override
  String get kindLabel => 'TIPO';

  @override
  String get kindStrength => 'Fuerza';

  @override
  String get kindCalisthenics => 'Calistenia';

  @override
  String get kindCardio => 'Cardio';

  @override
  String get kindStretch => 'Estiramientos';

  @override
  String get newExercise => 'NUEVO EJERCICIO';

  @override
  String get exerciseName => 'Nombre del ejercicio';

  @override
  String get equipmentLabel => 'MATERIAL';

  @override
  String get addExercise => 'AÑADIR EJERCICIO';

  @override
  String get advanced => 'AVANZADO';

  @override
  String get demoMedia => 'DEMOSTRACIÓN';

  @override
  String get addMedia => 'Añadir media';

  @override
  String get mediaHint => 'Imagen, GIF o vídeo';

  @override
  String get changeMedia => 'Cambiar';

  @override
  String get videoSelected => 'Vídeo seleccionado';

  @override
  String get favouritesOnly => 'Favoritos';

  @override
  String get noFavouritesYet => 'Aún no tienes favoritos';

  @override
  String get noFavouritesHint =>
      'Toca la estrella de un ejercicio para tenerlo aquí.';

  @override
  String get clearFilters => 'Quitar filtros';

  @override
  String get quickAddAmount => 'Cuánto has tomado';

  @override
  String get homeCardsTitle => 'Tarjetas de Inicio';

  @override
  String get homeCardsHint => 'Lo que enciendas sale en Inicio';

  @override
  String get homeCardFocus => 'Hoy';

  @override
  String get homeCardSteps => 'Pasos';

  @override
  String get homeCardWeek => 'Esta semana';

  @override
  String get homeCardRoutines => 'Rutinas';

  @override
  String get homeCardRecommended => 'Recomendados';

  @override
  String get textSizeSetting => 'Tamaño del texto';

  @override
  String get textSizeSmall => 'Pequeño';

  @override
  String get textSizeNormal => 'Normal';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get textSizeHint => 'Además del tamaño de letra del móvil';

  @override
  String get calmMotionSetting => 'Reducir animaciones';

  @override
  String get calmMotionHint => 'Las pantallas aparecen sin deslizarse';

  @override
  String get dishArchive => 'Archivar';

  @override
  String get dishUnarchive => 'Recuperar';

  @override
  String get dishArchivedToast => 'Plato archivado';

  @override
  String get filterShowLabel => 'Mostrar';

  @override
  String get noExercisesFound => 'Sin resultados';

  @override
  String get noExercisesHint => 'Prueba otra búsqueda o quita los filtros.';

  @override
  String get personalRecord => 'RÉCORD PERSONAL';

  @override
  String get history => 'HISTORIAL';

  @override
  String get noHistory =>
      'Aún no hay sesiones. Entrena este ejercicio para crear historial.';

  @override
  String get notes => 'NOTAS';

  @override
  String get notePlaceholder => 'Claves, montaje, cómo te fue…';

  @override
  String notHere(String gear, String place) {
    return 'En $place no tienes $gear';
  }

  @override
  String get notHereWhy => 'Cámbialo por algo que sí puedas cargar hoy.';

  @override
  String get altHere => 'LO QUE SÍ PUEDES HACER AQUÍ';

  @override
  String get places => 'MIS SITIOS';

  @override
  String get placesHint =>
      'Di qué hay en cada sitio y la biblioteca te enseña solo lo que puedes hacer ahí.';

  @override
  String get placeAll => 'En cualquier sitio';

  @override
  String get placeNew => 'Nuevo sitio';

  @override
  String get placeNamePlaceholder => 'Casa, gimnasio, el parque…';

  @override
  String get placeGearLabel => 'QUÉ HAY AHÍ';

  @override
  String placeExercises(int n) {
    return '$n ejercicios aquí';
  }

  @override
  String get placeEmptyTitle => 'Entrena donde estés';

  @override
  String get placeEmptyBody =>
      'Un sitio es la lista de lo que tienes ahí. Elige uno para empezar y lo retocas luego.';

  @override
  String get placeDeleteTitle => 'Borrar sitio';

  @override
  String get placeDeleteBody =>
      'Se va solo el sitio. Tus ejercicios y tus sesiones se quedan.';

  @override
  String get placeGym => 'Gimnasio';

  @override
  String get placeHome => 'Casa';

  @override
  String get placeOutdoors => 'Al aire libre';

  @override
  String get placeFilterLabel => 'SITIO';

  @override
  String get noGearOnly => 'Sin material';

  @override
  String placeActive(String name) {
    return 'Entrenando en $name';
  }

  @override
  String get journal => 'DIARIO';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notas',
      one: '1 nota',
      zero: 'Sin notas',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Nota';

  @override
  String get noteKindPlan => 'Plan';

  @override
  String get noteKindDone => 'Logro';

  @override
  String get noteKindPain => 'Molestia';

  @override
  String get noteFilterAll => 'Todas';

  @override
  String get newNote => 'Nueva nota';

  @override
  String get editNote => 'Editar nota';

  @override
  String get addNote => 'AÑADIR NOTA';

  @override
  String get noteEmptyTitle => 'Todavía no has escrito nada';

  @override
  String get noteEmptyBody =>
      'Claves, planes para la próxima, cómo te fue la sesión. Con fotos o vídeo si quieres.';

  @override
  String get noteNoneForExercise => 'Aún no hay notas en este ejercicio.';

  @override
  String get noteKindLabel => 'TIPO';

  @override
  String get noteTextLabel => 'NOTA';

  @override
  String get noteDateLabel => 'FECHA';

  @override
  String get noteExerciseLabel => 'EJERCICIO';

  @override
  String get noteMediaLabel => 'FOTOS Y VÍDEO';

  @override
  String get noteGeneral => 'Sin ejercicio';

  @override
  String get noteAttach => 'Adjuntar';

  @override
  String get noteRemoveMedia => 'Quitar adjunto';

  @override
  String get deleteNoteTitle => 'Borrar nota';

  @override
  String get deleteNoteBody =>
      'La nota y todo lo que lleve adjunto se van para siempre.';

  @override
  String get noteToday => 'Hoy';

  @override
  String get noteYesterday => 'Ayer';

  @override
  String get noteAllNotes => 'Todas las notas';

  @override
  String get noteCalendar => 'Calendario';

  @override
  String get noteNoneOnDay => 'Nada escrito este día';

  @override
  String get noteAddOnDay => 'Nota en este día';

  @override
  String get notePrevMonth => 'Mes anterior';

  @override
  String get noteNextMonth => 'Mes siguiente';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notas este mes',
      one: '1 nota este mes',
      zero: 'Ninguna nota este mes',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'MEDIDAS';

  @override
  String get measuresHint =>
      'Del cuello al gemelo: mira cómo cambia tu cuerpo, no solo la barra.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n medidas',
      one: '1 medida',
      zero: 'Sin anotar',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Sin anotar';

  @override
  String get measureHistory => 'HISTORIAL';

  @override
  String get measureNeck => 'Cuello';

  @override
  String get measureShoulders => 'Hombros';

  @override
  String get measureChest => 'Pecho';

  @override
  String get measureArm => 'Brazo';

  @override
  String get measureForearm => 'Antebrazo';

  @override
  String get measureWaist => 'Cintura';

  @override
  String get measureHips => 'Cadera';

  @override
  String get measureThigh => 'Muslo';

  @override
  String get measureCalf => 'Gemelo';

  @override
  String get measureBodyfat => 'Grasa corporal';

  @override
  String get timeline => 'EVOLUCIÓN';

  @override
  String get hidePhotos => 'Ocultar fotos';

  @override
  String get showPhotos => 'Mostrar fotos';

  @override
  String get timelineHint =>
      'Misma pose, mismo sitio, misma luz. Dentro de un año no te lo vas a creer.';

  @override
  String get timelineEmptyTitle => 'Tu primera foto pone el contador en marcha';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotos',
      one: '1 foto',
      zero: 'Sin fotos',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Frente';

  @override
  String get poseSide => 'Perfil';

  @override
  String get poseBack => 'Espalda';

  @override
  String get photoEvery => 'RECORDÁRMELO';

  @override
  String photoEveryDays(int n) {
    return 'Cada $n días';
  }

  @override
  String get photoEveryOff => 'Nunca';

  @override
  String get timelineEvery => 'AGRUPAR CADA';

  @override
  String get custom => 'Otro';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'La próxima foto en $n días',
      one: 'La próxima foto, mañana',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Toca foto: hazla hoy';

  @override
  String get addTodayPhotos => 'AÑADIR LAS DE HOY';

  @override
  String posePhoto(String pose) {
    return 'Foto de $pose';
  }

  @override
  String get compare => 'COMPARAR';

  @override
  String get compareNeedTwo =>
      'Con tu próxima foto verás aquí el antes y el después.';

  @override
  String dayNumber(int n) {
    return 'Día $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días de diferencia',
      one: '1 día de diferencia',
      zero: 'El mismo día',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Borrar este día';

  @override
  String get deleteDayBody => 'Sus fotos se van con él, para siempre.';

  @override
  String get timelinePhotos => 'Fotos';

  @override
  String get timelineBody => 'Muñeco';

  @override
  String get timelineBodyEmpty =>
      'Entrena y tu mapa muscular se va llenando aquí, sin subir ninguna foto.';

  @override
  String get timelineBodyHint =>
      'Sale de tus propias series, no hay nada que subir.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sesiones',
      one: '1 sesión',
      zero: 'Sin sesiones',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Fotos de progreso';

  @override
  String get notifPhotoChannelWhy =>
      'Un aviso cuando toca la siguiente foto de progreso.';

  @override
  String get notifPhotoTitle => 'Toca foto de progreso';

  @override
  String notifPhotoBody(int n) {
    return '$n días desde la última. Misma pose, misma luz.';
  }

  @override
  String get share => 'COMPARTIR';

  @override
  String get sharePick => '¿Qué quieres enseñar?';

  @override
  String get shareStreak => 'Racha y constancia';

  @override
  String get shareBody => 'Músculos trabajados';

  @override
  String get shareCompare => 'Antes y después';

  @override
  String get shareHint =>
      'La lámina se monta en tu móvil. No sale nada hasta que tú elijas dónde va.';

  @override
  String get shareFailed => 'No se ha podido montar la lámina';

  @override
  String get shareWeekOf => 'ÚLTIMOS 7 DÍAS';

  @override
  String get shareStreakLabel => 'DÍAS DE RACHA';

  @override
  String get shareSessionsLabel => 'SESIONES';

  @override
  String get shareVolumeLabel => 'VOLUMEN';

  @override
  String get restForExercise => 'DESCANSO DE ESTE EJERCICIO';

  @override
  String get restUsingDefault => 'El que tienes por defecto';

  @override
  String get restCustom => 'Solo para este';

  @override
  String get setType => 'TIPO DE SERIE';

  @override
  String get setTypeNormal => 'Efectiva';

  @override
  String get setTypeWarmup => 'Calentamiento';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeFailure => 'Al fallo';

  @override
  String get addWarmup => 'CALENTAR';

  @override
  String platesPerSide(String plates) {
    return 'Por lado: $plates';
  }

  @override
  String get howTo => 'CÓMO SE HACE';

  @override
  String get similar => 'SIMILARES';

  @override
  String get primaryLabel => 'PRINCIPAL';

  @override
  String get secondaryLabel => 'SECUNDARIOS';

  @override
  String get none => 'Ninguno';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n series',
      one: '$n serie',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v de volumen';
  }

  @override
  String get weeklyPlan => 'PLAN SEMANAL';

  @override
  String get yourRoutines => 'TUS RUTINAS';

  @override
  String get noRoutines =>
      'Aún no hay rutinas. Crea una y añade tus ejercicios.';

  @override
  String get newRoutine => 'NUEVA RUTINA';

  @override
  String get routineName => 'Nombre de la rutina';

  @override
  String get schedule => 'PROGRAMAR';

  @override
  String get addFromList => 'Añade ejercicios de la lista de abajo.';

  @override
  String get addExercises => 'Añadir ejercicios';

  @override
  String get deleteRoutine => '¿Borrar esta rutina?';

  @override
  String exercisesWithCount(int n) {
    return 'EJERCICIOS · $n';
  }

  @override
  String setDay(String day) {
    return 'PONER $day';
  }

  @override
  String get newRoutineName => 'Rutina nueva';

  @override
  String get dragToReorder =>
      'Arrastra el asa de puntos para reordenar: es el orden en que entrenas.';

  @override
  String reorderHandle(String name) {
    return 'Reordenar $name';
  }

  @override
  String get removeFromRoutine => 'Quitar de la rutina';

  @override
  String get dropExercise => '¿Quitar este ejercicio?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" sale de este entreno. No se pierde nada de lo anotado.';
  }

  @override
  String get drop => 'Quitar';

  @override
  String get resetData => 'Borrar todos mis datos';

  @override
  String get resetTitle => '¿Borrar todo?';

  @override
  String get resetBody =>
      'Sesiones, récords, rutinas, notas y perfil. No tiene vuelta atrás: exporta una copia antes si crees que la querrás.';

  @override
  String get resetConfirm => 'Borrar todo';

  @override
  String get resetDone => 'Todos los datos borrados';

  @override
  String get support => 'APOYO';

  @override
  String get reportBug => 'Informar de un fallo';

  @override
  String get requestFeature => 'Pedir una función';

  @override
  String get starOnGithub => 'Dar una estrella en GitHub';

  @override
  String get buyCoffee => 'Invítame a un café';

  @override
  String get cantOpenLink => 'No he podido abrir el enlace';

  @override
  String get theme => 'Tema';

  @override
  String get darkTheme => 'Oscuro';

  @override
  String get lightTheme => 'Claro';

  @override
  String get amoledTheme => 'Negro AMOLED';

  @override
  String get editDuration => 'Duración del entreno';

  @override
  String get sessionName => 'Nombre del entreno';

  @override
  String get nameWorkout => 'Ponle nombre';

  @override
  String get sessionNameHint => 'Ej.: Pierna, Empuje, Cuerpo entero';

  @override
  String get secondaryPickHint =>
      'Toca los otros músculos que trabaja este ejercicio.';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get unitsLabel => 'Unidades';

  @override
  String get restTimer => 'Descanso';

  @override
  String get alarmBlockedTitle => 'Las notificaciones están apagadas';

  @override
  String get alarmBlockedBody =>
      'La alarma de descanso no sonará con la pantalla bloqueada';

  @override
  String get alarmBlockedAction => 'ACTIVAR';

  @override
  String get alarmSound => 'Sonido de alarma';

  @override
  String get alarmDefaultName => 'Por defecto';

  @override
  String get alarmSoundHint => 'Pon el tuyo, hasta 15 segundos';

  @override
  String get alarmChoose => 'Elegir un sonido…';

  @override
  String get alarmPreview => 'Escuchar el actual';

  @override
  String get alarmReset => 'Volver al de por defecto';

  @override
  String get alarmTooLong => 'Ese sonido dura más de 15 segundos';

  @override
  String get alarmInvalid => 'No he podido leer ese audio';

  @override
  String alarmChanged(String name) {
    return 'Sonido cambiado a «$name»';
  }

  @override
  String get alarmChangedDefault => 'De vuelta al sonido de fábrica';

  @override
  String get addActivityWidget => 'Añadir widget de actividad';

  @override
  String get addStatsWidget => 'Añadir widget de estadísticas';

  @override
  String get pinUnsupported =>
      'Añádelo desde el menú de widgets de tu lanzador';

  @override
  String get background => 'Fondo';

  @override
  String get bgNone => 'Ninguno';

  @override
  String get bgDots => 'Puntos';

  @override
  String get bgGrid => 'Rejilla';

  @override
  String get exportCsv => 'Exportar entrenos (CSV)';

  @override
  String get exportBackup => 'Exportar copia (ZIP)';

  @override
  String get importBackup => 'Importar copia';

  @override
  String get importHint =>
      'Elige una copia .zip (o el .json antiguo) exportada de GymMane. Reemplazará tus datos actuales, media incluido.';

  @override
  String get import => 'Importar';

  @override
  String get chooseFile => 'Elegir archivo';

  @override
  String get importFromApp => 'Importar de otra app';

  @override
  String get importUnknownFormat =>
      'Ese archivo necesita columnas de fecha, ejercicio, repeticiones y peso';

  @override
  String get importZipNoWeights => 'Ese zip no trae ningún fichero de peso';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pesajes importados',
      one: '$n pesaje importado',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'No he podido leer ese archivo';

  @override
  String get importUnitTitle => '¿En qué unidad está ese archivo?';

  @override
  String get importUnitBody =>
      'Esta exportación no dice en qué unidad están los pesos.';

  @override
  String get importNothing => 'Nada nuevo que importar';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sesiones importadas',
      one: '$n sesión importada',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'Sobre GymMane';

  @override
  String get yourProfile => 'TU PERFIL';

  @override
  String get autofills => 'Rellena las calculadoras';

  @override
  String get onbUnitsWhy =>
      'Para pesos, medidas y distancias. Puedes cambiarlo cuando quieras en Ajustes.';

  @override
  String get nameLabel => 'NOMBRE';

  @override
  String get sexLabel => 'SEXO';

  @override
  String get macroProtein => 'PROTEÍNA';

  @override
  String get macroCarbs => 'CARBOS';

  @override
  String get macroFat => 'GRASA';

  @override
  String get male => 'Hombre';

  @override
  String get female => 'Mujer';

  @override
  String get ageLabel => 'EDAD';

  @override
  String get birthDate => 'Fecha de nacimiento';

  @override
  String get heightLabel => 'ALTURA';

  @override
  String get weightLabel => 'PESO';

  @override
  String get weeklyGoal => 'OBJETIVO SEMANAL';

  @override
  String get activityLabel => 'ACTIVIDAD';

  @override
  String get addPhoto => 'Añadir foto';

  @override
  String get removePhoto => 'Quitar foto';

  @override
  String get takePhoto => 'Hacer una foto';

  @override
  String get chooseGallery => 'Elegir de la galería';

  @override
  String get backupImported => 'Copia importada';

  @override
  String get backupFailed => 'No he podido leer esa copia';

  @override
  String get nothingToExport => 'Nada que exportar aún: registra una sesión';

  @override
  String calculatorsCount(int n) {
    return '$n calculadoras para tu entreno';
  }

  @override
  String get result => 'RESULTADO';

  @override
  String get weightLifted => 'PESO LEVANTADO';

  @override
  String get repsPerformed => 'REPS HECHAS';

  @override
  String get neck => 'CUELLO';

  @override
  String get waist => 'CINTURA';

  @override
  String get hip => 'CADERA (mujeres)';

  @override
  String get targetWeight => 'PESO OBJETIVO';

  @override
  String get workingWeight => 'PESO DE TRABAJO';

  @override
  String get activityLevel => 'NIVEL DE ACTIVIDAD';

  @override
  String get barWeight => 'PESO DE LA BARRA';

  @override
  String get perSide => 'POR LADO';

  @override
  String get justTheBar => 'Solo la barra.';

  @override
  String perSideCount(int n) {
    return '× $n por lado';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'IMC';

  @override
  String get toolNameCal => 'Calorías';

  @override
  String get toolNameBf => 'Grasa corporal';

  @override
  String get toolNamePlate => 'Discos';

  @override
  String get toolNameWarmup => 'Calentamiento';

  @override
  String get toolTitleRm => 'Calculadora de 1RM';

  @override
  String get toolTitleBmi => 'Calculadora de IMC';

  @override
  String get toolTitleCal => 'Calorías y macros';

  @override
  String get toolTitleBf => '% de grasa corporal';

  @override
  String get toolTitlePlate => 'Calculadora de discos';

  @override
  String get toolTitleWarmup => 'Series de calentamiento';

  @override
  String get toolHintRm => 'Máximo estimado a 1 repetición (fórmula de Epley)';

  @override
  String get toolHintCal => 'Mantenimiento diario estimado';

  @override
  String get toolHintBf => 'Estimación por el método US Navy';

  @override
  String get toolHintPlate => 'Peso total de la barra';

  @override
  String get toolHintWarmup => 'Peso de trabajo objetivo';

  @override
  String get toolDescRm => 'Máximo estimado a 1 repetición';

  @override
  String get toolDescBmi => 'Índice de masa corporal';

  @override
  String get toolDescCal => 'Calorías y macros';

  @override
  String get toolDescBf => 'Porcentaje de grasa corporal';

  @override
  String get toolDescPlate => 'Qué discos poner en la barra';

  @override
  String get toolDescWarmup => 'Series de aproximación';

  @override
  String get bmiUnderweight => 'Bajo peso';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOverweight => 'Sobrepeso';

  @override
  String get bmiObese => 'Obesidad';

  @override
  String get actSedentary => 'Sedentario';

  @override
  String get actLight => 'Ligero';

  @override
  String get actActive => 'Activo';

  @override
  String get actModerate => 'Moderado';

  @override
  String get actSedentaryHint => 'Trabajo sentado y poco o ningún entreno';

  @override
  String get actLightHint => 'Entrenas 1 o 2 días a la semana';

  @override
  String get actModerateHint => 'Entrenas de 3 a 5 días a la semana';

  @override
  String get actActiveHint =>
      'Entrenas 6 o 7 días a la semana o tienes un trabajo físico';

  @override
  String activityFromWorkouts(String level) {
    return 'Tus entrenos dicen: $level';
  }

  @override
  String get activityUse => 'Usar';

  @override
  String get muscleChest => 'Pecho';

  @override
  String get muscleBack => 'Espalda';

  @override
  String get muscleLowerBack => 'Lumbares';

  @override
  String get muscleShoulders => 'Hombros';

  @override
  String get muscleBiceps => 'Bíceps';

  @override
  String get muscleTriceps => 'Tríceps';

  @override
  String get muscleForearm => 'Antebrazo';

  @override
  String get muscleTrapezius => 'Trapecio';

  @override
  String get muscleAbdomen => 'Abdomen';

  @override
  String get muscleObliques => 'Oblicuos';

  @override
  String get muscleQuads => 'Cuádriceps';

  @override
  String get muscleHamstrings => 'Isquiotibiales';

  @override
  String get muscleGlutes => 'Glúteos';

  @override
  String get muscleCalves => 'Gemelos';

  @override
  String get mgChest => 'Pecho';

  @override
  String get mgBack => 'Espalda';

  @override
  String get mgLegs => 'Piernas';

  @override
  String get mgShoulders => 'Hombros';

  @override
  String get mgArms => 'Brazos';

  @override
  String get mgCore => 'Core';

  @override
  String get equipBarbell => 'Barra';

  @override
  String get equipDumbbell => 'Mancuerna';

  @override
  String get equipCable => 'Polea';

  @override
  String get equipMachine => 'Máquina';

  @override
  String get equipBodyweight => 'Peso corporal';

  @override
  String get equipWeighted => 'Con lastre';

  @override
  String get equipBand => 'Goma';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Anillas';

  @override
  String get equipOther => 'Otro';

  @override
  String get diffBeginner => 'Principiante';

  @override
  String get diffAdvanced => 'Avanzado';

  @override
  String get diffIntermediate => 'Intermedio';

  @override
  String get about => 'ACERCA DE';

  @override
  String version(String v) {
    return 'Versión $v';
  }

  @override
  String get freeForever => 'Gratis para siempre';

  @override
  String get freeForeverWhy =>
      'Sin suscripción, sin anuncios, nada escondido tras un muro de pago.';

  @override
  String get fullyOffline => 'Totalmente sin conexión';

  @override
  String get fullyOfflineWhy =>
      'Sin cuenta, sin servidores. Tu entreno no sale de este móvil.';

  @override
  String get yoursToTake => 'Tus datos son tuyos';

  @override
  String get yoursToTakeWhy =>
      'Expórtalos a CSV cuando quieras, y bórralos todos de un toque.';

  @override
  String get whatsInside => 'QUÉ LLEVA DENTRO';

  @override
  String exercisesInside(int n) {
    return '$n ejercicios';
  }

  @override
  String get exercisesInsideWhy =>
      'Cada uno con su animación y sus instrucciones paso a paso.';

  @override
  String get calculatorsInside => '12 calculadoras';

  @override
  String get calculatorsInsideWhy =>
      '1RM, discos, IMC, calorías, grasa, FFMI, calentamiento, peso por RPE y puntuaciones de fuerza DOTS y Wilks, todas con fórmulas publicadas.';

  @override
  String get mathInside => 'Cuentas honestas';

  @override
  String get mathInsideWhy =>
      'El volumen, los récords y la racha salen de tus series. Aquí no hay nada decorativo.';

  @override
  String get aboutToolsTitle => 'Calculadoras';

  @override
  String get aboutToolsWhy =>
      '1RM, discos, calorías y más, cada una con su fórmula.';

  @override
  String get aboutContact => 'Contacto y apoyo';

  @override
  String get writeToMe => 'Escríbeme';

  @override
  String get streakCaps => 'RACHA';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'REINICIAR';

  @override
  String get welcomeKicker => 'TE DAMOS LA BIENVENIDA A';

  @override
  String get welcomeBlurb =>
      'Todo se queda en tu móvil. Sin cuenta, sin internet, sin pagar nada.';

  @override
  String get welcomeStart => 'EMPEZAR';

  @override
  String onbStep(int i, int n) {
    return 'PASO $i DE $n';
  }

  @override
  String get onbNameTitle => '¿Cómo te llamamos?';

  @override
  String get onbNameHint => 'Tu nombre';

  @override
  String get onbPhotoAdd => 'Añadir foto';

  @override
  String get onbPhotoChange => 'Cambiar foto';

  @override
  String get onbPhotoTitle => 'Ponle cara a tu perfil';

  @override
  String get onbPhotoWhy =>
      'Opcional. Se queda en el móvil y la puedes cambiar cuando quieras desde tu perfil.';

  @override
  String get onbPhotoLater => 'MÁS TARDE';

  @override
  String get onbNameWhy => 'Solo para saludarte. No sale del móvil.';

  @override
  String get onbBodyTitle => 'Cuatro números';

  @override
  String get onbBodyWhy =>
      'Alimentan las calculadoras. Puedes cambiarlos cuando quieras en Ajustes.';

  @override
  String get onbGoalTitle => '¿Cuántas veces entrenas?';

  @override
  String get onbGoalWhy =>
      'Define tu anillo de objetivo semanal. Sé sincero, no ambicioso.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sesiones por semana',
      one: '$n sesión por semana',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => '¿Kilos o libras?';

  @override
  String get next => 'SIGUIENTE';

  @override
  String get back => 'ATRÁS';

  @override
  String get skip2 => 'Saltar';

  @override
  String get madeWithLoveBy => 'HECHO CON AMOR POR';

  @override
  String get sourceCode => 'CÓDIGO FUENTE';

  @override
  String get suggested => 'SUGERIDOS';

  @override
  String get results => 'RESULTADOS';

  @override
  String get noMatches => 'Ningún ejercicio coincide con la búsqueda.';

  @override
  String get tapToEdit =>
      'Toca el lápiz para corregir algo mal anotado, o la papelera para quitarlo.';

  @override
  String get editEntry => 'Editar';

  @override
  String get editEntryHint =>
      'Corrige las repeticiones o el peso de cualquier serie.';

  @override
  String get removeSet => 'Quitar serie';

  @override
  String get continueWorkout => 'CONTINUAR';

  @override
  String get continueWorkoutBody =>
      'El entreno vuelve a estar en curso, con sus series ya marcadas. Al terminarlo se guarda otra vez en su día.';

  @override
  String get addBodyWidget => 'Añadir widget de músculos';

  @override
  String get repsOnly => 'Solo repeticiones';

  @override
  String get repsOnlyHint => 'Anota este ejercicio sin peso.';

  @override
  String get eachSide => 'Cada lado';

  @override
  String get eachSideHint =>
      'El tiempo corre una vez por lado y el descanso empieza tras los dos.';

  @override
  String get useDefaultArt => 'Volver al dibujo original';

  @override
  String daysShort(int n) {
    return '${n}d';
  }

  @override
  String get focusCard => 'El foco de hoy';

  @override
  String get autoAdvance => 'Pasar al siguiente solo';

  @override
  String get keepScreenOn => 'Mantener la pantalla encendida al entrenar';

  @override
  String get hrStrapSetting => 'Pulsómetro';

  @override
  String get hrStrapHint =>
      'Una banda o un reloj que emita tu pulso por Bluetooth';

  @override
  String get hrStrapConnect => 'Conectar';

  @override
  String get hrStrapForgetTitle => '¿Olvidar este pulsómetro?';

  @override
  String get hrStrapForgetBody =>
      'GymMane dejará de leer su pulso en los entrenos.';

  @override
  String get hrStrapForget => 'Olvidar';

  @override
  String get lockWorkout => 'Bloquear la pantalla';

  @override
  String get unlockWorkout => 'Desbloquear';

  @override
  String get holdToUnlock => 'Mantén pulsado para desbloquear';

  @override
  String get liveChannel => 'Entreno en curso';

  @override
  String get liveChannelWhy =>
      'Muestra el ejercicio, la serie y el descanso mientras entrenas';

  @override
  String liveSet(int n, int total) {
    return 'Serie $n de $total';
  }

  @override
  String get liveResting => 'Descansando';

  @override
  String get liveAllDone => 'Series completadas';

  @override
  String get autoAdvanceHint => 'Pasa al siguiente al acabar';

  @override
  String get placePlates => 'Discos y barra';

  @override
  String get platesAll => 'Todo disponible';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n medidas',
      one: '$n medida',
    );
    return '$_temp0';
  }

  @override
  String get platePairs => 'PAREJAS';

  @override
  String plateAchievable(String w) {
    return 'Lo más cerca que puedes cargar: $w';
  }

  @override
  String get autoWarmup => 'Empezar con calentamiento';

  @override
  String get autoWarmupHint =>
      'Añade las series de calentamiento al abrir el entreno.';

  @override
  String get trainReminder => 'Aviso para entrenar';

  @override
  String get trainReminderHint =>
      'Un aviso a esta hora, solo los días que tengas rutina.';

  @override
  String get reminderExactTime => 'Hora exacta';

  @override
  String get toastSoundSetting => 'Sonido de los avisos';

  @override
  String get toastSoundHint => 'Un toque suave con cada aviso';

  @override
  String get notifTrainChannel => 'Aviso para entrenar';

  @override
  String get notifTrainChannelWhy =>
      'Un toque para entrenar los días que has planeado.';

  @override
  String get notifTrainTitle => 'Toca entrenar';

  @override
  String get notifTrainBody => 'Tu rutina te está esperando.';

  @override
  String get planIntro =>
      'Hazme una rutina de entrenamiento usando solo los ejercicios de esta lista.';

  @override
  String get planFormat => 'Responde solo con JSON, con esta forma:';

  @override
  String get planNothing =>
      'Ningún ejercicio de ese archivo está en tu biblioteca';

  @override
  String get planFailed => 'Ese archivo no es una rutina que se pueda leer';

  @override
  String get routineGroup => 'Grupo';

  @override
  String get newGroup => 'Grupo nuevo';

  @override
  String get noGroup => 'Sin grupo';

  @override
  String get groupNameHint => 'Empuje / Tirón / Pierna, 5×5…';

  @override
  String get filters => 'Filtros';

  @override
  String get setsPlannedHint =>
      'Elige cuántas series quieres de cada uno. El entreno se abre con ellas puestas.';

  @override
  String get nextTime => 'SIGUIENTE';

  @override
  String get nextHold => 'el mismo peso hasta cumplir todas las repes';

  @override
  String get bgPhoto => 'Tu foto';

  @override
  String get bgPhotoPick => 'Elegir una foto';

  @override
  String get bgPhotoChange => 'Cambiar la foto';

  @override
  String get bgPhotoRemove => 'Quitar la foto';

  @override
  String get bgDim => 'CUÁNTO OSCURECE';

  @override
  String get dimSoft => 'Suave';

  @override
  String get dimMedium => 'Media';

  @override
  String get dimStrong => 'Fuerte';

  @override
  String get bgPhotoHint =>
      'Va detrás de todo, oscurecida para que la app se siga leyendo.';

  @override
  String get reminderSmart => 'Inteligente';

  @override
  String get reminderFixed => 'Hora fija';

  @override
  String get reminderSmartHint =>
      'Usa los días y la hora a los que sueles entrenar, y calla si ese día ya entrenaste.';

  @override
  String get reminderSmartEmpty =>
      'Entrena unas cuantas veces más y aprenderá tus días.';

  @override
  String habitFocus(String day) {
    return 'lo que sueles hacer los $day';
  }

  @override
  String get duplicateRoutine => 'Duplicar la rutina';

  @override
  String copySuffix(String name) {
    return '$name (copia)';
  }

  @override
  String get saveAsRoutine => 'GUARDAR COMO RUTINA';

  @override
  String get savedAsRoutine => 'Guardada como rutina';

  @override
  String get templates => 'Planes hechos';

  @override
  String get templatesHint =>
      'Programas clásicos, montados con tu propia biblioteca. Luego puedes cambiar lo que quieras.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutinas añadidas',
      one: '$n rutina añadida',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody =>
      'Tres días de cuerpo entero a la semana. Por el que se empieza.';

  @override
  String get tplPpl => 'Empuje, tirón y pierna. Tres o seis días a la semana.';

  @override
  String get tplArnold =>
      'Pecho y espalda, hombros y brazos, pierna. El clásico de seis días.';

  @override
  String get tplUpperlower =>
      'Tren superior e inferior, cuatro días a la semana.';

  @override
  String get tplStronglifts =>
      'Dos entrenos, cinco series de cinco, alternando.';

  @override
  String get tplStartingstrength =>
      'Sentadilla todos los días, dos entrenos que se alternan.';

  @override
  String get tplHome => 'Nada más que una barra de la que colgarse y el suelo.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '$n día',
    );
    return '$_temp0';
  }

  @override
  String get logRpe => 'Anotar el esfuerzo (RPE)';

  @override
  String get rpeHint => '10 es no poder con una más; 8, que te sobraban dos.';

  @override
  String get superset => 'Superserie';

  @override
  String get supersetLink => 'Encadenar con el siguiente';

  @override
  String get supersetUnlink => 'Separar del siguiente';

  @override
  String get supersetHint =>
      'Sin descanso entre los ejercicios encadenados: pasas directo al siguiente.';

  @override
  String get jumpSet => 'Series alternas';

  @override
  String get jumpSetHint =>
      'Descansas también después de cada ejercicio encadenado y luego pasas al siguiente.';

  @override
  String get jumpSetLink => 'Convertir en series alternas';

  @override
  String get aiRoutine => 'Rutina con IA';

  @override
  String get aiIntro =>
      'GymMane no habla con ninguna IA. Tú sacas tu lista de ejercicios, la pegas en el asistente que ya uses y traes su respuesta de vuelta. Del móvil no sale nada solo.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nombres no estaban en tu biblioteca',
      one: '1 nombre no estaba en tu biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv =>
      'Cualquier otro CSV con fecha, ejercicio, repeticiones y peso';

  @override
  String get importAppsHint =>
      'Tus entrenos se suman a lo que ya tienes. No se reemplaza nada y los que ya importaste se saltan.';

  @override
  String get importAskApp => '¿Necesitas otra app? Pídemela';

  @override
  String get awardFirstStepName => 'Primer paso';

  @override
  String get awardFirstStepLine =>
      'Bienvenido a GymMane. Esta te la regala la casa.';

  @override
  String get awardFirstWorkoutName => 'Primer entreno';

  @override
  String get awardFirstWorkoutLine =>
      'El primero ya está guardado. Ese es el difícil.';

  @override
  String get awardFirstRoutineName => 'Primera rutina';

  @override
  String get awardFirstRoutineLine => 'Ya tienes un plan al que volver.';

  @override
  String get awardFirstRecordName => 'Primer récord';

  @override
  String get awardFirstRecordLine =>
      'Has superado tu mejor marca en un ejercicio.';

  @override
  String get awardStreak3Name => 'Tres seguidos';

  @override
  String get awardStreak3Line => 'Tres días seguidos. Así empieza todo.';

  @override
  String get awardTonne1Name => 'Una tonelada';

  @override
  String get awardTonne1Line => 'Mil kilos levantados entre todas tus series.';

  @override
  String get awardSets100Name => 'Cien series';

  @override
  String get awardSets100Line => 'Cien series completadas, una a una.';

  @override
  String get awardHours10Name => 'Diez horas';

  @override
  String get awardHours10Line =>
      'Diez horas de entreno con el cronómetro en marcha.';

  @override
  String get awardWorkouts50Name => 'Cincuenta entrenos';

  @override
  String get awardWorkouts50Line => 'Cincuenta sesiones a tus espaldas.';

  @override
  String get awardHours50Name => 'Cincuenta horas';

  @override
  String get awardHours50Line => 'Cincuenta horas dentro del gimnasio.';

  @override
  String get awardsTitle => 'Medallas';

  @override
  String get yearTitle => 'Tu año';

  @override
  String get yearBestMonth => 'Mejor mes';

  @override
  String get yearMonths => 'meses';

  @override
  String get awardSpinHint => 'Arrastra la medalla para girarla';

  @override
  String get awardUnlocked => 'Nuevo logro desbloqueado';

  @override
  String get awardNice => '¡Genial!';

  @override
  String get awardSaveImage => 'Guardar imagen';

  @override
  String get awardSaved => 'Guardada en tu galería';

  @override
  String get awardStreak7Name => 'Siete días';

  @override
  String get awardStreak7Line => 'Una semana entera sin fallar un día.';

  @override
  String get awardStreak30Name => 'Treinta días';

  @override
  String get awardStreak30Line => 'Un mes seguido. Esto ya es costumbre.';

  @override
  String get awardWorkouts100Name => 'Cien entrenos';

  @override
  String get awardWorkouts100Line =>
      'Cien sesiones registradas de principio a fin.';

  @override
  String get awardTonnes100Name => 'Cien toneladas';

  @override
  String get awardTonnes100Line => 'Todo lo que has levantado suma 100.000 kg.';

  @override
  String get awardSets1000Name => 'Mil series';

  @override
  String get awardSets1000Line => 'Serie a serie, hasta mil.';

  @override
  String get profile => 'Perfil';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get pickBadge => 'Insignia';

  @override
  String get statWorkouts => 'Entrenos';

  @override
  String get statTrained => 'Entrenado';

  @override
  String get statSets => 'Series';

  @override
  String get statLifted => 'Levantado';

  @override
  String get statStreak => 'Racha';

  @override
  String get statDays => 'días';

  @override
  String get unitHours => 'h';

  @override
  String get unitDays => 'días';

  @override
  String get snapshots => 'Fotos';

  @override
  String get snapNow => 'Hacer una';

  @override
  String get addCover => 'Pon una portada';

  @override
  String get addTodayWidget => 'Hoy: hecho o no';

  @override
  String get photosCard => 'Tus fotos';

  @override
  String get handleLabel => 'Nombre de usuario';

  @override
  String get setupTitle => 'Rellena esto y el resto de la página se llena sola';

  @override
  String get setupHint =>
      'Cada número de aquí sale de lo que registras. Nada se envía a ningún sitio.';

  @override
  String get setupWorkout => 'Registra tu primer entreno';

  @override
  String get setupWeight => 'Apunta tu peso';

  @override
  String get setupMeasures => 'Tómate las medidas';

  @override
  String get setupPhoto => 'Hazte la primera foto de progreso';

  @override
  String get progressTitle => 'Progreso';

  @override
  String get tileVolume30 => 'Volumen · 30d';

  @override
  String get tileAddWeight => 'Apúntalo';

  @override
  String get heatToneTitle => 'Color del mapa';

  @override
  String get heatToneHint =>
      'Solo cambia cómo se pintan la rejilla y el cuerpo.';

  @override
  String get thisWeekTitle => 'Esta semana';

  @override
  String get momentsEmptyTitle => 'Aquí no hay nada todavía';

  @override
  String get deletePhotoTitle => '¿Borrar esta foto?';

  @override
  String get deletePhotoBody => 'Se va para siempre.';

  @override
  String get awardsEarned => 'Conseguidas';

  @override
  String get awardsLocked => 'Por conseguir';

  @override
  String get awardStreak100Name => 'Cien días';

  @override
  String get awardWorkouts10Name => 'Diez entrenos';

  @override
  String get awardWorkouts10Line => 'Los diez primeros son los que deciden.';

  @override
  String get awardWorkouts365Name => 'Trescientos sesenta y cinco';

  @override
  String get awardWorkouts365Line =>
      'Un entreno por cada día del año, registrados uno a uno.';

  @override
  String get awardFood1Name => 'Primer bocado';

  @override
  String get awardFood1Line => 'Tu primera comida apuntada.';

  @override
  String get awardFood7Name => 'Una semana en el plato';

  @override
  String get awardFood7Line => 'Comida apuntada en siete días distintos.';

  @override
  String get awardWater30Name => 'Bien hidratado';

  @override
  String get awardWater30Line => 'Agua apuntada en treinta días distintos.';

  @override
  String get awardFood30Name => 'Costumbre en la cocina';

  @override
  String get awardFood30Line => 'Comida apuntada en treinta días distintos.';

  @override
  String get awardFood100Name => 'Guardián del combustible';

  @override
  String get awardFood100Line => 'Cien días de comidas apuntadas.';

  @override
  String get awardKm5Name => 'Primeros 5 km';

  @override
  String get awardKm5Line => 'Cinco kilómetros de cardio en total.';

  @override
  String get awardKm21Name => 'Media maratón';

  @override
  String get awardKm21Line => 'Veintiún kilómetros recorridos en total.';

  @override
  String get awardKm42Name => 'Maratón';

  @override
  String get awardKm42Line => 'Una maratón entera de distancia, a trozos.';

  @override
  String get awardKm100Name => 'Los cien';

  @override
  String get awardKm100Line => 'Cien kilómetros a tus espaldas.';

  @override
  String get awardKm250Name => 'Largo camino';

  @override
  String get awardKm250Line => 'Doscientos cincuenta kilómetros recorridos.';

  @override
  String get awardStreak365Name => 'Un año entero';

  @override
  String get awardStreak365Line =>
      'Una racha de 365 días. Muy pocos llegan aquí.';

  @override
  String get awardWorkouts500Name => 'Quinientos';

  @override
  String get awardWorkouts500Line => 'Quinientos entrenos registrados.';

  @override
  String get awardWorkouts1000Name => 'Los mil';

  @override
  String get awardWorkouts1000Line => 'Mil entrenos. Una vida entrenando.';

  @override
  String get awardTonnes1000Name => 'Mil toneladas';

  @override
  String get awardTonnes1000Line =>
      'Un millón de kilos levantados entre todas tus series.';

  @override
  String get awardHours500Name => 'Quinientas horas';

  @override
  String get awardHours500Line => 'Quinientas horas de entreno en el reloj.';

  @override
  String get awardRecords100Name => 'Cazarrécords';

  @override
  String get awardRecords100Line => 'Cien récords personales batidos.';

  @override
  String get awardHeavyDayName => 'Día pesado';

  @override
  String get awardHeavyDayLine => 'Diez toneladas movidas en un solo entreno.';

  @override
  String get awardEarlyBirdName => 'Madrugador';

  @override
  String get awardEarlyBirdLine =>
      'Veinticinco entrenos empezados antes de las 7.';

  @override
  String get awardExercises75Name => 'Explorador';

  @override
  String get awardExercises75Line =>
      'Setenta y cinco ejercicios distintos entrenados.';

  @override
  String get awardSets10000Name => 'Diez mil';

  @override
  String get awardSets10000Line => 'Diez mil series terminadas, una a una.';

  @override
  String get awardWinterName => 'Edición de invierno';

  @override
  String get awardWinterLine =>
      'Cinco entrenos entre el 20 de diciembre y el 6 de enero. Solo mientras dura el invierno.';

  @override
  String get festiveSetting => 'Navidad';

  @override
  String get festiveSettingHint => 'Nieve, gorro y luces hasta el 6 de enero';

  @override
  String get festiveEve => 'Nochebuena';

  @override
  String get festiveChristmas => 'Navidad';

  @override
  String get festiveNewYearsEve => 'Nochevieja';

  @override
  String get festiveNewYear => 'Año Nuevo';

  @override
  String get festiveKings => 'Reyes';

  @override
  String yearCardTitle(String year) {
    return 'Tu $year';
  }

  @override
  String get awardTonnes10Name => 'Diez toneladas';

  @override
  String get awardTonnes10Line => 'Diez mil kilos te han pasado por las manos.';

  @override
  String get awardHours100Name => 'Cien horas';

  @override
  String get awardHours100Line =>
      'Cien horas bajo la barra, cronómetro en mano.';

  @override
  String awardWonOn(String date) {
    return 'Conseguida el $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Dorada',
      'blue': 'Azul',
      'green': 'Verde',
      'other': 'Insignia',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Desde $date';
  }

  @override
  String levelShort(int n) {
    return 'Nivel $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos para el nivel $next',
      one: '1 entreno para el nivel $next',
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
      'ember': 'Brasa',
      'green': 'Verde',
      'blue': 'Azul',
      'mono': 'Gris',
      'other': 'Color',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n series';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n de $goal esta semana';
  }

  @override
  String momentCount(int n) {
    return '$n fotos';
  }

  @override
  String photosSelected(int n) {
    return '$n seleccionadas';
  }

  @override
  String deletePhotosTitle(int n) {
    return '¿Borrar $n fotos?';
  }

  @override
  String get momentsEmptyHint =>
      'Hazle una foto al gimnasio, a la pizarra, a cómo cargaste la barra… lo que quieras recordar. Se quedan en el móvil y solo las ves tú.';

  @override
  String get awardStreak100Line =>
      'Cien días seguidos. Eso ya no es motivación, eres tú.';

  @override
  String get coverLabel => 'PORTADA';

  @override
  String get removeCover => 'Quitar portada';

  @override
  String get startTitle => 'Empezar entreno';

  @override
  String get logTitle => 'Apuntar un entreno';

  @override
  String get logHint => 'Sin cronómetro: solo rellenas lo que hiciste.';

  @override
  String get orStartFrom => 'O empieza por';

  @override
  String get pickExercisesOption => 'Elegir ejercicios';

  @override
  String get chooseFocusOption => 'Elegir por músculos';

  @override
  String get plannedRoutine => 'PREVISTA';

  @override
  String get logWorkoutAction => 'APUNTAR UN ENTRENO';

  @override
  String get logging => 'APUNTANDO';

  @override
  String get placesLabel => 'Mis sitios';

  @override
  String get undo => 'Deshacer';

  @override
  String get deleteSet => 'Borrar serie';

  @override
  String get setDeleted => 'Serie borrada';

  @override
  String get removeWarmup => 'Quitar calentamiento';

  @override
  String get addWeightAction => 'Añadir peso';

  @override
  String get workoutOverview => 'Este entreno';

  @override
  String get allExercisesShort => 'Todos';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total series';
  }

  @override
  String get nowLabel => 'Ahora';

  @override
  String get deleteWorkout => 'Borrar entreno';

  @override
  String get deleteWorkoutBody =>
      'Se borrará este entreno con todas sus series del historial.';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeAutoHint => 'Sigue al móvil';

  @override
  String get demoSizeTitle => 'Demo del ejercicio al entrenar';

  @override
  String get demoLarge => 'Grande';

  @override
  String get demoSmall => 'Pequeña';

  @override
  String get demoOff => 'Oculta';

  @override
  String get demoLoopTitle => 'Animación de la demo';

  @override
  String get demoLoopAlways => 'En bucle';

  @override
  String get demoLoopShort => '10 segundos';

  @override
  String get demoLoopHint =>
      'Se mueve unos 10 segundos y se queda en la postura inicial. Toca la demo para volver a verla.';

  @override
  String get alarmStyleTitle => 'Al acabar el descanso';

  @override
  String get alarmStyleLoud => 'Sonar siempre';

  @override
  String get alarmStyleQuiet => 'Respetar silencio';

  @override
  String get alarmStyleVibrate => 'Solo vibrar';

  @override
  String get alarmStyleHint =>
      '«Sonar siempre» usa el volumen de alarma, incluso en silencio. «Respetar el modo silencio» usa el de notificaciones y, si el móvil está silenciado, solo vibra.';

  @override
  String get suggestedPicks => 'Sugeridos para ti';

  @override
  String get moreOptions => 'Más opciones';

  @override
  String get suggestInWorkouts => 'Sugerir en entrenos rápidos';

  @override
  String get suggestInWorkoutsHint =>
      'Si lo apagas, no saldrá en lo que te proponemos. Podrás seguir añadiéndolo a mano.';

  @override
  String get onbPlaceTitle => '¿Dónde entrenas?';

  @override
  String get onbPlaceWhy =>
      'Marca todos los sitios donde entrenas. Solo te propondremos lo que puedas hacer en cada uno.';

  @override
  String get onbPlaceGear => '¿Qué tienes ahí?';

  @override
  String distanceCol(String unit) {
    return 'DISTANCIA ($unit)';
  }

  @override
  String get timeCol => 'TIEMPO';

  @override
  String get timePerSideCol => 'TIEMPO / LADO';

  @override
  String get timeMinutesTitle => 'Tiempo (minutos)';

  @override
  String get timeSecondsTitle => 'Tiempo (segundos)';

  @override
  String distanceTitle(String unit) {
    return 'Distancia ($unit)';
  }

  @override
  String get holdLabel => 'Aguanta';

  @override
  String get stopLabel => 'Parar';

  @override
  String startHold(String time) {
    return 'Empezar · $time';
  }

  @override
  String get exerciseTypeLabel => 'Se apunta por';

  @override
  String get typeReps => 'Repes y peso';

  @override
  String get typeTime => 'Tiempo';

  @override
  String get typeCardio => 'Distancia y tiempo';

  @override
  String get exerciseTypeHint =>
      'El cardio, como correr o nadar, apunta distancia y tiempo. Los isométricos, como la plancha, solo tiempo.';

  @override
  String get howToLabel => 'Cómo se hace (opcional)';

  @override
  String get howToHint => 'Un paso por línea';

  @override
  String get editExercise => 'Editar ejercicio';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get noStepsYet =>
      'Aún no hay pasos. Escribe los tuyos para acordarte de cómo lo haces.';

  @override
  String get addSteps => 'Escribir los pasos';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo =>
      'Una serie normal. Cuenta para tu volumen y tus récords.';

  @override
  String get setTypeWarmupInfo =>
      'Series ligeras para entrar en calor. No cuentan para el volumen ni para los récords.';

  @override
  String get setTypeDropInfo =>
      'Justo al acabar una serie, bajas el peso y sigues sin descansar.';

  @override
  String get setTypeFailureInfo =>
      'Sigues hasta que no sale otra repetición limpia. Apunta las que hiciste de verdad.';

  @override
  String get setTypeRestPauseInfo =>
      'Descansas de 10 a 20 segundos tras la serie y sacas unas pocas repeticiones más.';

  @override
  String get planFormatNotes =>
      'Usa los nombres de los ejercicios tal cual aparecen en la lista. \"sets\", \"reps\" (un número o un rango como \"8-12\"), \"weight\" (en la unidad indicada), \"rest\" en segundos y \"days\" son opcionales. En los ejercicios marcados como cardio o time en la lista, usa \"time\" (segundos, o como \"30:00\") y \"distance\" (en km) en lugar de \"reps\"; para dar a cada serie sus propios valores, ponlos en \"plan\", una entrada por serie con sus propios \"reps\" y \"weight\" (añade \"type\": \"warmup\" para las series de calentamiento). \"superset\": true une un ejercicio con el siguiente. Para varias semanas, agrupa las rutinas dentro de \"weeks\" como en el segundo ejemplo.';

  @override
  String get planSets => 'Planificar series';

  @override
  String get planSetsHint =>
      'Elige el tipo, las repes y el peso de cada serie. Deja el peso en Auto para partir de tu última sesión.';

  @override
  String get planHintReps =>
      'Elige el tipo y las repes de cada serie. Auto parte de tu última sesión.';

  @override
  String get planHintTime =>
      'Elige el tipo y el tiempo de cada serie. Auto parte de tu última sesión.';

  @override
  String get planHintTimeWeight =>
      'Elige el tipo, el tiempo y el peso de cada serie. Auto parte de tu última sesión.';

  @override
  String get planHintCardio =>
      'Elige la distancia y el tiempo de cada serie. Auto parte de tu última sesión.';

  @override
  String get timeOnly => 'Solo tiempo';

  @override
  String get autoValue => 'Auto';

  @override
  String get clearPlan => 'Quitar el plan';

  @override
  String get shareRoutine => 'Compartir rutina';

  @override
  String get shareWeek => 'Compartir mi semana';

  @override
  String get shareWeekHint => 'Todas tus rutinas y el día de cada una.';

  @override
  String shareMessage(String name) {
    return '$name: abre el archivo con GymMane para añadirlo.';
  }

  @override
  String get importRoutines => 'Importar rutinas';

  @override
  String get importPasteHint =>
      'Pega aquí una rutina: una compartida desde GymMane, la respuesta de una IA, JSON o CSV.';

  @override
  String get pasteAction => 'Pegar';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutinas',
      one: '1 rutina',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Usar también su plan semanal';

  @override
  String get useTheirScheduleHint =>
      'Los días que traiga sustituyen lo que tengas planificado en ellos.';

  @override
  String get addToMyRoutines => 'Añadir a mis rutinas';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutinas añadidas',
      one: '1 rutina añadida',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Aquí no hay nada que GymMane pueda importar';

  @override
  String get aiStepCopy =>
      'Copia la petición. Lleva tu lista de ejercicios y el formato que GymMane entiende.';

  @override
  String get aiStepAsk =>
      'Pégala en cualquier IA y dile lo que quieres: días por semana, objetivo, cuántas semanas.';

  @override
  String get aiStepPaste =>
      'Pega su respuesta aquí abajo e impórtala. Sin crear ningún archivo.';

  @override
  String get copyForAi => 'Copiar para la IA';

  @override
  String get copiedDone => 'Copiado';

  @override
  String get aiPasteHint => 'Pega aquí la respuesta de la IA';

  @override
  String get importAction => 'Importar';

  @override
  String get showFormat => 'Ver el formato';

  @override
  String get shareAsFile => 'Compartir como archivo';

  @override
  String get recoveryTab => 'Recuperación';

  @override
  String recoveryOverall(int pct) {
    return 'Cuerpo recuperado al $pct%';
  }

  @override
  String get recoveryAllFresh =>
      'Todo está recuperado. Buen día para entrenar lo que quieras.';

  @override
  String recoveryStill(String muscles) {
    return 'Aún se recupera: $muscles';
  }

  @override
  String get recoveryTired => 'Fatigado';

  @override
  String get recoveryFresh => 'Fresco';

  @override
  String get recoveryHint =>
      'Toca un músculo para ver cuánto se ha recuperado. Las series recientes pesan más, y las más duras (por RPE), más aún.';

  @override
  String recoveryPct(int pct) {
    return '$pct% recuperado';
  }

  @override
  String readyInHours(int h) {
    return 'listo en ~$h h';
  }

  @override
  String get tplAbcd =>
      'Cuatro días: pecho y tríceps, espalda y bíceps, pierna, hombro y abdomen.';

  @override
  String get tplAbcde =>
      'Cinco días, un grupo cada uno: pecho, espalda, pierna, hombro y brazos.';

  @override
  String get elapsedCaps => 'TRANSCURRIDO';

  @override
  String get tapToChange => 'Toca para cambiar';

  @override
  String get swipeToSkipHint =>
      'Desliza el reloj a un lado para saltar el descanso.';

  @override
  String get screenLocked => 'Pantalla bloqueada';

  @override
  String get lockedHint =>
      'Mantén pulsada la huella de arriba para desbloquear';

  @override
  String get liveDoneSet => 'Serie hecha';

  @override
  String get liveSkipRest => 'Saltar descanso';

  @override
  String get livePause => 'Pausar';

  @override
  String get liveResume => 'Reanudar';

  @override
  String get liveNext => 'Siguiente';

  @override
  String liveUpNext(String name) {
    return 'Después: $name';
  }

  @override
  String get stickerOpen => 'Compartir en una foto';

  @override
  String get stickerNoPhoto => 'Sin foto';

  @override
  String get stickerWorkout => 'Entreno';

  @override
  String get stickerStreak => 'Racha';

  @override
  String get stickerDate => 'Fecha';

  @override
  String get stickerHint =>
      'Arrástrala para moverla y pellizca para cambiar su tamaño o girarla';

  @override
  String get stickerSaved => 'Guardada en tu galería';

  @override
  String get stickerAnimated => 'Animado';

  @override
  String get stickerMakingVideo => 'Creando el vídeo…';

  @override
  String get stickerVideoSaved => 'Vídeo guardado en tu galería';

  @override
  String get stickerMotionDraw => 'Trazo';

  @override
  String get stickerMotionComet => 'Cometa';

  @override
  String get stickerWeek => 'Esta semana';

  @override
  String get getReady => 'Prepárate';

  @override
  String sideOfTwo(String n) {
    return 'Lado $n de 2';
  }

  @override
  String get switchSides => 'Cambia de lado';

  @override
  String get stickerGallery => 'Galería';

  @override
  String get stickerCamera => 'Cámara';

  @override
  String get shareIntroTitle => 'Comparte esta rutina';

  @override
  String get shareIntroBody =>
      'Mándasela a tu pareja, a un amigo o a tu familia. Les llega un archivo pequeño que se abre con GymMane y la añade de un toque, con sus series y pesos.';

  @override
  String get removedFromRoutine => 'Quitado de la rutina';

  @override
  String get radarTitle => 'Últimos 30 días';

  @override
  String get radarHint => 'Mira qué zonas necesitan más trabajo';

  @override
  String get radarEmpty => 'Entrena unos días para ver tu equilibrio';

  @override
  String get radarBalanced => 'Buen equilibrio por ahora';

  @override
  String radarFocus(String list) {
    return 'Necesita más: $list';
  }

  @override
  String get countdownReady => 'Prepárate';

  @override
  String get countdownSkip => 'Toca para empezar ya';

  @override
  String get countdownSetting => 'Cuenta atrás al empezar';

  @override
  String get effortSetting => 'Anotar el esfuerzo';

  @override
  String get effortHint =>
      'RPE: 10 es no poder con una más; 8, que te sobraban dos. RIR cuenta las repeticiones que te quedaban. Si la serie lo lleva, el 1RM estimado usa la tabla de RPE.';

  @override
  String get rirHint => '0 es no poder con una más; 2, que te sobraban dos.';

  @override
  String get addWeekWidget => 'Añadir widget de la semana';

  @override
  String get gamificationSetting => 'Medallas y niveles';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n reps',
      one: '$n rep',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Mejor serie';

  @override
  String get weekStartSetting => 'La semana empieza el';

  @override
  String get streakByGoalSetting => 'Racha por objetivo semanal';

  @override
  String get stepOutOfWorkout => 'Pausar y salir';

  @override
  String get saveToRoutine => 'GUARDAR CAMBIOS EN LA RUTINA';

  @override
  String get routineUpdated => 'Rutina actualizada';

  @override
  String saveChangesTitle(String name) {
    return '¿Guardar cambios en $name?';
  }

  @override
  String get saveChangesBody =>
      'La próxima vez que la empieces, la rutina tendrá estos cambios.';

  @override
  String get routineOrderChanged => 'Nuevo orden de ejercicios';

  @override
  String get mineOnly => 'Creados por ti';

  @override
  String createNamed(String name) {
    return '¿No está? Crear «$name»';
  }

  @override
  String get orStartWith => 'O empieza con';

  @override
  String get warmupFocus => 'Calentamiento';

  @override
  String get warmupFocusHint => 'Movilidad y activación, con o sin material';

  @override
  String get cardioFocus => 'Cardio';

  @override
  String get cardioFocusHint =>
      'Correr, bici, remo o comba, por distancia y tiempo';

  @override
  String get homeRecommended => 'Recomendados en inicio';

  @override
  String get homeRoutines => 'Rutinas en inicio';

  @override
  String get homeRoutinesHint => 'La última que hiciste, primero';

  @override
  String get homeWeekStats => 'Esta semana en inicio';

  @override
  String get homeWeekStatsHint => 'Volumen, series y récords de la semana';

  @override
  String get stepsSetting => 'Pasos de Health Connect';

  @override
  String get stepsSettingHint => 'Los pasos de hoy en Inicio';

  @override
  String get stepsToday => 'Pasos hoy';

  @override
  String stepsOfGoal(String goal) {
    return 'de $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '$count pasos hoy';
  }

  @override
  String get stepsGoal => 'Objetivo de pasos diario';

  @override
  String get stepsNoAccess => 'Sin acceso a tus pasos';

  @override
  String get stepsGrant => 'Toca para permitirlo en Health Connect';

  @override
  String get stepsInfoRead =>
      'Solo lee tu número de pasos. Nunca lee nada más ni escribe en Health Connect.';

  @override
  String get stepsInfoLocal =>
      'Tus pasos se quedan en el móvil. GymMane nunca se conecta a internet.';

  @override
  String get stepsInfoOff =>
      'Puedes quitarlo cuando quieras, en Ajustes o en Health Connect.';

  @override
  String get stepsManage => 'Gestionar permiso';

  @override
  String get routineDoneToday => 'Hecha por hoy · buen trabajo';

  @override
  String get trainAgain => 'Entrenar otra vez';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Hace $n días',
      one: 'Hecha ayer',
      zero: 'Hecha hoy',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Archivados';

  @override
  String get archiveExercise => 'Archivar ejercicio';

  @override
  String get restoreExercise => 'Restaurar';

  @override
  String get archivedToast => 'Ejercicio archivado';

  @override
  String get archivedToastHint => 'Lo tienes en Ejercicios › Archivados';

  @override
  String get archivedBanner =>
      'Archivado. No sale en listas ni sugerencias; tu historial se conserva.';

  @override
  String get videoMarksHint =>
      'Pausa en un paso y toca la chincheta para saltar ahí la próxima vez.';

  @override
  String get videoMarkHere => 'Marcar este paso aquí';

  @override
  String get sectionGeneral => 'General';

  @override
  String get sectionTraining => 'Entreno';

  @override
  String get sectionAlerts => 'Avisos y alarma';

  @override
  String get sectionHome => 'Inicio';

  @override
  String get sectionWidgets => 'Widgets';

  @override
  String get sectionData => 'Datos y copia de seguridad';

  @override
  String get multiPlanSetting => 'Varias rutinas al día';

  @override
  String get multiPlanHint =>
      'Toca cada rutina de este día. Van en el orden en que las añadas.';

  @override
  String routineOfDay(int n, int total) {
    return '$n de $total hoy';
  }

  @override
  String get nextToday => 'Siguiente hoy';

  @override
  String get planAboutMe => 'Sobre mí:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age años, $height de altura, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Quiero entrenar $n días a la semana.';
  }

  @override
  String get planNoHistory =>
      'Aún no he registrado entrenos: trátame como principiante y sé prudente con el volumen y los pesos.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos registrados en los últimos 30 días.',
      one: '1 entreno registrado en los últimos 30 días.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Mejores series recientes';

  @override
  String get planAskFirst =>
      'Si no sabes mi objetivo (fuerza, músculo, perder grasa o forma general) o cuánto puede durar cada sesión, pregúntamelo primero en un mensaje corto. Cuando lo tengas, responde solo con JSON.';

  @override
  String get backToTop => 'Volver arriba';

  @override
  String get deleteExerciseTitle => '¿Borrar este ejercicio?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" se quitará de tu biblioteca y de tus rutinas. Tus series anteriores se conservan.';
  }

  @override
  String get exportForStravaHint =>
      'Súbelo desde el navegador en strava.com/upload/select (la app de Strava no importa archivos). Aparece como Entrenamiento con pesas, con tus series.';

  @override
  String get manualStartTime => 'Hora de inicio';

  @override
  String get manualDuration => 'Duración';

  @override
  String get manualDurationUnset => 'Añadir duración';

  @override
  String get stravaRow => 'Exportar a Strava';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Elige un entreno para llevarlo a Strava. Te llevas un archivo .fit: súbelo desde el navegador en strava.com/upload/select y aparece como Entrenamiento con pesas, con tus series.';

  @override
  String get stravaEmpty => 'Aún no hay entrenos para exportar.';

  @override
  String get tapToPause => 'Toca para pausar';

  @override
  String get holdPausedHint => 'En pausa · toca para seguir';

  @override
  String get finishHoldNow => 'Terminar la serie ya';

  @override
  String get barWeightExercise => 'Peso de la barra o carro';

  @override
  String get barWeightHint => 'Lo usa la calculadora de discos';

  @override
  String get barWeightCustom => 'Propio · toca para quitarlo';

  @override
  String get groupRename => 'Cambiar nombre';

  @override
  String get groupUngroup => 'Quitar el grupo, mantener rutinas';

  @override
  String get groupDeleteAll => 'Borrar grupo y rutinas';

  @override
  String groupDeleteTitle(String name) {
    return '¿Borrar «$name»?';
  }

  @override
  String groupDeleteBody(String count) {
    return 'Se borrarán $count. Tu historial de entrenos se mantiene.';
  }

  @override
  String get tplRr =>
      'El clásico de r/bodyweightfitness: cuerpo entero tres días a la semana. Sube un paso cuando te resulte fácil.';

  @override
  String get levelUpKicker => 'SIGUIENTE PASO';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps en $name dos entrenos seguidos. ¿Listo para el siguiente paso?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Cambiarlo en $routine';
  }

  @override
  String get levelUpSee => 'Ver cómo se hace';

  @override
  String get levelUpLater => 'Ahora no';

  @override
  String get levelUpStay => 'Me quedo con este';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name ya está en $routine';
  }

  @override
  String get levelUpStayed => 'No te sugeriremos subir en este';

  @override
  String get levelHintsSetting => 'Sugerir el siguiente paso';

  @override
  String get heatmapLabelsSetting => 'Días y meses en el mapa de actividad';

  @override
  String get rmPercent => 'PORCENTAJE';

  @override
  String rmAtPercent(String pct) {
    return '$pct de tu máximo';
  }

  @override
  String get copyWorkout => 'Copiar como texto';

  @override
  String get goalSet => 'Ponte un objetivo';

  @override
  String get goalTargetReps => 'REPETICIONES OBJETIVO';

  @override
  String goalToGo(String value) {
    return 'Te faltan $value';
  }

  @override
  String get goalReached => 'Objetivo conseguido';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Quedan $n días',
      one: 'Queda 1 día',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Se pasó la fecha';

  @override
  String get goalDeadline => 'FECHA LÍMITE';

  @override
  String get goalNoDeadline => 'Sin fecha';

  @override
  String get goalRemove => 'Quitar objetivo';

  @override
  String get exerciseNameMissing => 'Ponle un nombre';

  @override
  String get aliasesLabel => 'También se llama (opcional)';

  @override
  String get aliasesHint => 'Otros nombres, separados por comas';

  @override
  String alsoCalled(String names) {
    return 'También: $names';
  }

  @override
  String get addToRoutine => 'Añadir a rutina';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En $n rutinas',
      one: 'En 1 rutina',
      zero: 'Aún no está en ninguna rutina',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Ya está dentro';

  @override
  String get restInRoutine => 'Descanso en esta rutina';

  @override
  String get restInRoutineHint => 'El mismo que el del ejercicio';

  @override
  String get restInRoutineReset => 'Solo aquí · toca para quitar';

  @override
  String get swapExercise => 'Cambiar ejercicio';

  @override
  String get swapShort => 'Cambiar';

  @override
  String swapHint(String name) {
    return 'En lugar de $name, solo hoy. Al terminar podrás dejarlo en la rutina.';
  }

  @override
  String get swapKeepsDone =>
      'Las series que ya hiciste se quedan; el nuevo sigue con las que faltan.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Mismo músculo · $muscle';
  }

  @override
  String get swapDoneBefore => 'Ya lo has hecho';

  @override
  String get multiPlanSettingHint =>
      'Más de una rutina el mismo día de la semana';

  @override
  String get levelHintsHint => 'Propone la versión más difícil';

  @override
  String get focusCardHint => 'La rutina de hoy, arriba del todo en Inicio';

  @override
  String get gamificationHint => 'Medallas, nivel y celebración';

  @override
  String get exerciseSettings => 'Ajustes de este ejercicio';

  @override
  String get exerciseSettingsHint =>
      'Descanso, progresión, calentamiento y más';

  @override
  String get appIcon => 'Icono de la app';

  @override
  String get appIconHint => 'Cómo se ve GymMane en tu pantalla de inicio';

  @override
  String get appIconColors => 'Colores';

  @override
  String get appIconDesigns => 'Diseños';

  @override
  String get appIconNote =>
      'Tu pantalla de inicio puede tardar unos segundos en mostrar el cambio.';

  @override
  String get appIconDefault => 'Original';

  @override
  String get appIconLight => 'Claro';

  @override
  String get appIconSand => 'Arena';

  @override
  String get appIconGraphite => 'Grafito';

  @override
  String get appIconSage => 'Salvia';

  @override
  String get appIconNight => 'Noche';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medalla';

  @override
  String get appIconGlass => 'Cristal';

  @override
  String get appIconStopwatch => 'Cronómetro';

  @override
  String get appIconMarble => 'Mármol';

  @override
  String get nfcRow => 'Pegatina NFC';

  @override
  String get nfcRowHint => 'Acerca el móvil y ves el entreno de hoy';

  @override
  String get nfcTitle => 'Pegatina NFC';

  @override
  String get nfcSubtitle => 'Una pegatina para toda la semana';

  @override
  String get nfcPoint1 => 'El entreno de hoy, listo';

  @override
  String get nfcPoint1Body =>
      'Acercas el móvil y se abre la rutina que toca hoy con sus ejercicios. La empiezas tú cuando estés listo.';

  @override
  String get nfcPoint2 => 'Si es descanso, te lo dice';

  @override
  String get nfcPoint2Body =>
      'Si hoy toca descansar lo verás, y puedes entrenar igualmente si quieres.';

  @override
  String get nfcPoint3 => 'Se graba una vez';

  @override
  String get nfcPoint3Body =>
      'Cambia tu plan cuando quieras: la pegatina siempre abre lo que toca ese día.';

  @override
  String get nfcUse => 'Usar la pegatina';

  @override
  String get nfcUseHint => 'Si está apagado, acercar la pegatina no hace nada';

  @override
  String get nfcWrite => 'Grabar una pegatina';

  @override
  String get nfcOn => 'Activada';

  @override
  String get nfcOff => 'Apagada';

  @override
  String get todayRestBody =>
      'Descansar también es parte del plan. El músculo crece mientras te recuperas.';

  @override
  String get todayNotNow => 'Ahora no';

  @override
  String get nfcWaitTitle => 'Acerca la pegatina al móvil';

  @override
  String get nfcWaitBody =>
      'Ponla en la parte de atrás del móvil, cerca de la cámara, hasta que vibre.';

  @override
  String get nfcTip =>
      'Sirve cualquier pegatina NTAG213, 215 o 216. Son las más comunes y cuestan muy poco.';

  @override
  String get nfcDoneTitle => 'Pegatina lista';

  @override
  String get nfcDoneBody =>
      'Pégala donde la veas al llegar: la bolsa, la botella o la taquilla.';

  @override
  String get nfcOffTitle => 'El NFC está apagado';

  @override
  String get nfcOffBody =>
      'Activa el NFC en los ajustes del móvil para grabar la pegatina.';

  @override
  String get nfcOpenSettings => 'Abrir ajustes';

  @override
  String get nfcFailTitle => 'No se pudo grabar';

  @override
  String get nfcErrLocked =>
      'Esta pegatina está bloqueada y no se puede grabar.';

  @override
  String get nfcErrSmall =>
      'No cabe en esta pegatina. Usa una NTAG213 o mayor.';

  @override
  String get nfcErrLost =>
      'La pegatina se movió antes de acabar. Déjala quieta y prueba otra vez.';

  @override
  String get nfcErrUnsupported =>
      'Esta pegatina no es compatible. Usa una NTAG213, 215 o 216.';

  @override
  String get nfcRetry => 'Probar otra vez';

  @override
  String get raceTitle => 'Frente a tu última sesión';

  @override
  String raceSince(String date) {
    return 'Comparado con el $date';
  }

  @override
  String get raceAhead => 'Vas por delante';

  @override
  String get raceBehind => 'Aún por alcanzar';

  @override
  String get raceEven => 'Vas igual';

  @override
  String get raceToday => 'Hoy';

  @override
  String get raceThen => 'Entonces';

  @override
  String get raceHint =>
      'Se comparan las mismas series: si llevas 2, con tus 2 primeras de aquel día.';

  @override
  String get placeActiveNow => 'Estás aquí';

  @override
  String get placeTapToUse => 'toca para entrenar aquí';

  @override
  String get intervalDays => 'días';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target días';
  }

  @override
  String get toolNameRpe => 'Peso por RPE';

  @override
  String get toolTitleRpe => 'Peso por RPE';

  @override
  String get toolDescRpe => 'Qué peso poner según el esfuerzo';

  @override
  String get toolNameDots => 'Nivel de fuerza';

  @override
  String get toolTitleDots => 'Nivel de fuerza (DOTS)';

  @override
  String get toolDescDots => 'Tu fuerza según tu peso';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Para $reps repes a RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Una serie que acabas de hacer';

  @override
  String get rpeGoal => 'Lo que quieres hacer';

  @override
  String rpeOneRmLine(String value) {
    return '1RM estimado: $value';
  }

  @override
  String get rpeExplain =>
      'RPE 10 es no poder con una más; 8, que te sobraban dos.';

  @override
  String get dotsBestLifts => 'Tus mejores marcas';

  @override
  String get dotsSquat => 'SENTADILLA';

  @override
  String get dotsBench => 'PRESS DE BANCA';

  @override
  String get dotsDeadlift => 'PESO MUERTO';

  @override
  String dotsTotalLine(String value) {
    return 'Total: $value';
  }

  @override
  String get dotsExplain =>
      'Compara tu fuerza con la de cualquiera, pese lo que pese. Usa tu mejor marca a una repetición o tu 1RM estimado.';

  @override
  String get dotsLevel0 => 'Principiante';

  @override
  String get dotsLevel1 => 'Intermedio';

  @override
  String get dotsLevel2 => 'Avanzado';

  @override
  String get dotsLevel3 => 'Muy avanzado';

  @override
  String get dotsLevel4 => 'Élite';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Puntuación Wilks';

  @override
  String get toolDescWilks => 'La puntuación clásica del powerlifting';

  @override
  String get wilksExplain =>
      'La fórmula clásica del powerlifting. DOTS la sustituyó en 2020, pero muchas competiciones y rankings la siguen usando.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Índice de masa magra';

  @override
  String get toolDescFfmi => 'Cuánto músculo para tu altura';

  @override
  String get ffmiBodyFat => 'GRASA CORPORAL';

  @override
  String ffmiLeanLine(String value) {
    return 'Masa magra: $value';
  }

  @override
  String get ffmiExplain =>
      'Como el IMC, pero sin la grasa: solo cuenta tu masa magra. Ajustado a tu altura para comparar igual a altos y bajos.';

  @override
  String get ffmiLevel0 => 'Por debajo de la media';

  @override
  String get ffmiLevel1 => 'En la media';

  @override
  String get ffmiLevel2 => 'Por encima de la media';

  @override
  String get ffmiLevel3 => 'Excelente';

  @override
  String get ffmiLevel4 => 'Excepcional';

  @override
  String get rpeEffortLabel => 'Esfuerzo (RPE)';

  @override
  String get restRowHint => 'Entre series, si el ejercicio no tiene el suyo';

  @override
  String get effortRowHint => 'Anota RPE o RIR en cada serie';

  @override
  String get countdownHint => '3, 2, 1 antes de la primera serie';

  @override
  String get keepScreenOnHint => 'La pantalla no se apaga mientras entrenas';

  @override
  String get librePodsHrmSetting => 'Pulso de los AirPods con LibrePods';

  @override
  String get librePodsHrmHint =>
      'Enciende el pulso de tus AirPods Pro 3 con el entreno, lo muestra en directo y lo apaga al terminar';

  @override
  String get librePodsHrmMissing =>
      'LibrePods no está instalado, así que de momento no hace nada';

  @override
  String get demoSizeRowHint => 'El dibujo del ejercicio durante el entreno';

  @override
  String get demoLoopRowHint => 'Si la animación se repite o se para';

  @override
  String get trainReminderRowHint => 'Un aviso los días que te toca';

  @override
  String get alarmSoundRowHint => 'Lo que suena al acabar el descanso';

  @override
  String get alarmStyleRowHint => 'Si suena con el móvil en silencio';

  @override
  String get recommendedRowHint => 'Ejercicios que te proponemos en Inicio';

  @override
  String get weightStepSetting => 'Salto de peso';

  @override
  String get weightStepHint => 'Lo que suman los botones − y +';

  @override
  String get prBestWorkout => 'Mejor entreno';

  @override
  String get mergeExercise => 'Fusionar';

  @override
  String mergeExerciseInto(String name) {
    return 'Fusionar $name con…';
  }

  @override
  String get mergeExerciseTitle => '¿Fusionar ejercicios?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Todo el historial de «$from» pasa a «$to». «$from» se queda en tu biblioteca. No se puede deshacer.';
  }

  @override
  String get mergedToast => 'Historial fusionado';

  @override
  String get nutrition => 'Nutrición';

  @override
  String get nutritionHomeEmpty => 'Agua, proteína y calorías';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g de proteína';
  }

  @override
  String get nutritionToday => 'Hoy';

  @override
  String get nutritionYesterday => 'Ayer';

  @override
  String get nutritionGoals => 'Objetivos diarios';

  @override
  String get kcalLabel => 'CALORÍAS';

  @override
  String get kcalOver => 'de más';

  @override
  String get waterLabel => 'AGUA';

  @override
  String get waterDone => 'Objetivo cumplido';

  @override
  String get waterCustom => 'Otra cantidad';

  @override
  String get glassSize => 'Tamaño del vaso';

  @override
  String get supplementsLabel => 'SUPLEMENTOS';

  @override
  String get supplementsEmpty => 'Toca uno para añadirlo o + para el tuyo.';

  @override
  String get addSupplement => 'Nuevo suplemento';

  @override
  String get supplementNameHint => 'Creatina, vitamina D…';

  @override
  String removeSupplementTitle(String name) {
    return '¿Quitar $name?';
  }

  @override
  String get removeSupplementBody =>
      'Se borran también los días que lo marcaste.';

  @override
  String get suppCreatine => 'Creatina';

  @override
  String get suppVitaminD => 'Vitamina D';

  @override
  String get suppOmega3 => 'Omega 3';

  @override
  String get suppMagnesium => 'Magnesio';

  @override
  String get suppMultivitamin => 'Multivitamínico';

  @override
  String get suppCaffeine => 'Cafeína';

  @override
  String get myFoods => 'Mis alimentos';

  @override
  String get newFood => 'Nuevo alimento';

  @override
  String get editFood => 'Editar alimento';

  @override
  String get foodNameHint => 'Proteína whey, avena, pan…';

  @override
  String get servingLabel => 'RACIÓN';

  @override
  String get servingHint => '1 cacito · 30 g';

  @override
  String get perServing => 'POR RACIÓN';

  @override
  String get servingsLabel => 'Raciones';

  @override
  String get foodPhotoHint => 'Sobre un fondo liso se convierte en pegatina.';

  @override
  String get cutoutWorking => 'Recortando…';

  @override
  String get cutoutTry => 'Recortar';

  @override
  String get cutoutKeep => 'Foto entera';

  @override
  String deleteFoodTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get deleteFoodBody =>
      'Desaparece de tus alimentos. Lo que ya apuntaste se queda.';

  @override
  String get mealBreakfast => 'Desayuno';

  @override
  String get mealLunch => 'Comida';

  @override
  String get mealDinner => 'Cena';

  @override
  String get mealSnacks => 'Picoteo';

  @override
  String get nothingLogged => 'Aún no has apuntado nada.';

  @override
  String addToMeal(String meal) {
    return 'Añadir a $meal';
  }

  @override
  String get quickAdd => 'Añadido rápido';

  @override
  String get quickAddHint => 'Solo los números, sin guardar ningún alimento.';

  @override
  String get quickAddName => '¿Qué era? (opcional)';

  @override
  String get logFood => 'Añadir';

  @override
  String loggedToast(String meal) {
    return 'Añadido a $meal';
  }

  @override
  String get entryRemoved => 'Quitado';

  @override
  String get goalsFromProfile => 'Calcular con mi perfil';

  @override
  String get goalsFromProfileHint =>
      'Calorías según tu perfil, 1,8 g de proteína y 35 ml de agua por kg de peso.';

  @override
  String get kcalEaten => 'Comido';

  @override
  String get kcalRemaining => 'Quedan';

  @override
  String waterTapHint(String amount) {
    return 'Toca el vaso: + $amount';
  }

  @override
  String get shakeEmpty => 'Toca para elegir tu batido';

  @override
  String shakeTapHint(String name) {
    return 'Toca: + $name';
  }

  @override
  String get shakePick => 'Tu batido';

  @override
  String get shakePickHint => 'Tocas el shaker y se apunta de una vez.';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'H';

  @override
  String get fatLetter => 'G';

  @override
  String get addBurnedLabel => 'Sumar lo quemado';

  @override
  String get addBurnedHint =>
      'Tu objetivo ya cuenta tu actividad habitual. Actívalo solo si pusiste sedentario: suma lo que quema cada entreno por encima del reposo.';

  @override
  String get amountLabel => 'Cantidad';

  @override
  String amountIn(String unit) {
    return 'Cantidad ($unit)';
  }

  @override
  String get bodyweightLabel => 'Peso';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimentos copiados',
      one: '1 alimento copiado',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Lo que ya apuntaste se queda como está.';

  @override
  String get fiberLabel => 'Fibra';

  @override
  String get sugarLabel => 'Azúcar';

  @override
  String get sodiumLabel => 'Sodio';

  @override
  String get foodDatabase => 'Base de alimentos';

  @override
  String get kcalBurned => 'Quemado';

  @override
  String get mealOptions => 'Opciones de la comida';

  @override
  String get moreNutrients => 'Fibra, azúcar y sodio';

  @override
  String ofGoal(int goal, String unit) {
    return 'de $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'por 100 $unit';
  }

  @override
  String get perServingShort => 'por ración';

  @override
  String get foodCategory => 'CATEGORÍA';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unidades',
      one: '1 unidad',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lonchas',
      one: '1 loncha',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cacitos',
      one: '1 cacito',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cucharadas',
      one: '1 cucharada',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cucharaditas',
      one: '1 cucharadita',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tazas',
      one: '1 taza',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vasos',
      one: '1 vaso',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Recientes';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimentos',
      one: '1 alimento',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Renombrar';

  @override
  String get repeatFrom => 'Repetir de';

  @override
  String get repeatNone =>
      'Aún no hay nada apuntado en esta comida otros días.';

  @override
  String get restDayGoals => 'Objetivos distintos en descanso';

  @override
  String get trainingDays => 'Días de entreno';

  @override
  String get restDays => 'Días de descanso';

  @override
  String get trainingDay => 'Día de entreno';

  @override
  String get saveAsMeal => 'Guardar como comida';

  @override
  String get savedMealNameHint => 'p. ej. Desayuno de siempre';

  @override
  String get savedMealToast => 'Comida guardada';

  @override
  String get savedMeals => 'Comidas guardadas';

  @override
  String get searchFoodsHint => 'Buscar alimentos';

  @override
  String get searchFoodsEmpty =>
      'Busca entre más de 500 alimentos con foto o crea los tuyos.';

  @override
  String searchFoodsNone(String query) {
    return 'Nada para «$query». Créalo como alimento tuyo.';
  }

  @override
  String get servingWeight => 'GRAMOS';

  @override
  String get weekAverage => 'Esta semana';

  @override
  String get weekAvgEnergy => 'Media al día';

  @override
  String get weekAvgProtein => 'Proteína al día';

  @override
  String get weekEnergyOnTarget => 'Calorías en objetivo';

  @override
  String get weekProteinOnTarget => 'Proteína en objetivo';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g de proteína al día';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met de $days días en objetivo';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días apuntados',
      one: '1 día apuntado',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Aún sin apuntar';

  @override
  String get weekOnTargetHint =>
      'En objetivo: calorías a menos de un 10 % del objetivo y al menos un 90 % de la proteína.';

  @override
  String get weightGoalLabel => 'Peso objetivo';

  @override
  String weightGoalTitle(String unit) {
    return 'Peso objetivo ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Objetivo $weight';
  }

  @override
  String get weightGoalNone => 'Mantén para poner objetivo';

  @override
  String get weightGoalReached => 'Objetivo alcanzado';

  @override
  String weightToLose(String weight) {
    return 'Faltan $weight por bajar';
  }

  @override
  String weightToGain(String weight) {
    return 'Faltan $weight por subir';
  }

  @override
  String get aminoHis => 'histidina';

  @override
  String get aminoIle => 'isoleucina';

  @override
  String get aminoLeu => 'leucina';

  @override
  String get aminoLys => 'lisina';

  @override
  String get aminoSaa => 'metionina';

  @override
  String get aminoAaa => 'fenilalanina';

  @override
  String get aminoThr => 'treonina';

  @override
  String get aminoTrp => 'triptófano';

  @override
  String get aminoVal => 'valina';

  @override
  String get animalProtein => 'Proteína animal';

  @override
  String get proteinQuality => 'Calidad de la proteína';

  @override
  String get qualityComplete => 'Completa';

  @override
  String get qualityAlmost => 'Casi completa';

  @override
  String get qualityIncomplete => 'Incompleta';

  @override
  String get qualityNoData => 'Sin datos aún';

  @override
  String get qualityNoDataHint =>
      'Apunta alimentos de la base para ver tus aminoácidos.';

  @override
  String get qualityAllCovered => 'Cubres los nueve aminoácidos esenciales.';

  @override
  String qualityLimiting(String amino) {
    return 'Te falta $amino. Combínalo con alimentos que la tengan.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Calculado con el $pct % de tu proteína: tus alimentos propios no traen aminoácidos.';
  }

  @override
  String get fatTypes => 'Tipos de grasa';

  @override
  String get fatSaturated => 'Saturadas';

  @override
  String get fatMono => 'Mono';

  @override
  String get fatPoly => 'Poli';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Saturadas $grams g de $limit g máx. (10 % de las calorías)';
  }

  @override
  String get sugarSodium => 'Azúcar y sodio';

  @override
  String get shakeCard => 'Batido de proteína';

  @override
  String get mealOther => 'Comida';

  @override
  String get mealAdd => 'Añadir comida';

  @override
  String get mealAddHint => 'p. ej. Preentreno';

  @override
  String get mealsOfDay => 'Comidas del día';

  @override
  String get mealsHint =>
      'Crea tantas como quieras. Si quitas una, lo apuntado pasa a la de arriba.';

  @override
  String get trackersTitle => 'Personalizar';

  @override
  String get trackersHint => 'Deja solo lo que quieras seguir.';

  @override
  String get trackersDaily => 'Resumen del día';

  @override
  String get trackersDetail => 'En detalle';

  @override
  String get trackersCards => 'Tarjetas';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Nuevo lote';

  @override
  String get prepNew => 'Nuevo lote';

  @override
  String get prepEdit => 'Editar lote';

  @override
  String get prepHint => 'Apunta la olla entera una vez y ve comiendo de ella.';

  @override
  String get prepEmpty =>
      '¿Cocinaste para varios días? Apúntalo una vez y luego di cuánto comes de lo que queda.';

  @override
  String get prepNameHint => 'p. ej. Pollo con arroz';

  @override
  String get prepDefaultName => 'Lote';

  @override
  String get prepIngredients => 'Ingredientes';

  @override
  String get prepAddIngredient => 'Añadir ingrediente';

  @override
  String get prepCookedWeight => 'PESO COCINADO';

  @override
  String prepCookedHint(String grams) {
    return 'Pesa la olla ya cocinada para que salga exacto. Si lo dejas vacío se usa el total en crudo ($grams g).';
  }

  @override
  String get prepNeedWeight =>
      'Pon el peso cocinado: hay ingredientes sin gramos.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Quedan $left de $total';
  }

  @override
  String get prepOfWhatsLeft => '% de lo que queda';

  @override
  String get prepAll => 'Todo';

  @override
  String prepLogAmount(String grams) {
    return 'Apuntar $grams';
  }

  @override
  String get prepWeighLeft => 'Pesar lo que queda';

  @override
  String get prepFinished => 'Este lote se ha terminado.';

  @override
  String get approxValues => 'Aproximado';

  @override
  String get editValues => 'Editar valores';

  @override
  String get editValuesHint =>
      'Solo cambia esta entrada. Para corregir el alimento la próxima vez, edítalo desde Mis alimentos.';

  @override
  String get editLibraryHint =>
      'Se guarda como alimento tuyo, con la misma foto';

  @override
  String per100Line(String energy, String unit) {
    return '$energy por 100 $unit';
  }

  @override
  String get rawLabel => 'Crudo';

  @override
  String get cookedLabel => 'Cocido';

  @override
  String get rawHint => 'Peso antes de cocinar';

  @override
  String cookedHint(String factor) {
    return 'Peso ya cocinado (×$factor el peso en crudo)';
  }

  @override
  String get servingsUnit => 'raciones';

  @override
  String logAmount(String energy) {
    return 'Apuntar · $energy';
  }

  @override
  String get catFruit => 'Fruta';

  @override
  String get catVeg => 'Verdura';

  @override
  String get catMeat => 'Carne';

  @override
  String get catFish => 'Pescado';

  @override
  String get catEgg => 'Huevos';

  @override
  String get catDairy => 'Lácteos';

  @override
  String get catGrain => 'Cereales';

  @override
  String get catBakery => 'Pan';

  @override
  String get catLegume => 'Legumbres';

  @override
  String get catNut => 'Frutos secos';

  @override
  String get catOil => 'Aceites';

  @override
  String get catPantry => 'Despensa';

  @override
  String get catDrink => 'Bebidas';

  @override
  String get catSauce => 'Salsas';

  @override
  String get catSpice => 'Especias';

  @override
  String get searchFoodsPrompt => '¿Qué has comido?';

  @override
  String get shelfEmpty =>
      'Busca un alimento o hazle una foto al tuyo: aquí saldrán los que más apuntes.';

  @override
  String get repeatEntry => 'Repetir';

  @override
  String get notifSuppChannel => 'Suplementos';

  @override
  String get notifSuppChannelWhy => 'Aviso diario para tomar tus suplementos';

  @override
  String get energySplit => 'De dónde vienen las calorías';

  @override
  String get typicalServing => 'Ración típica';

  @override
  String cookedYieldLine(String factor) {
    return 'Pesa $factor veces lo que en crudo';
  }

  @override
  String get readyDishes => 'Platos';

  @override
  String weightLastLine(String weight) {
    return 'Última pesada $weight';
  }

  @override
  String get proteinAnimalShort => 'Animal';

  @override
  String get proteinPlantShort => 'Vegetal';

  @override
  String kcalFromMacros(String value) {
    return 'Estos macros suman unos $value';
  }

  @override
  String get useValue => 'Usar';

  @override
  String get suppRowHint => 'Toca para marcar · mantén para ver';

  @override
  String get suppPhoto => 'Foto';

  @override
  String get suppDose => 'Dosis';

  @override
  String get suppDoseHint => '5 g, 2 cápsulas…';

  @override
  String get suppRemind => 'Avisarme';

  @override
  String mealPlanDefault(int n) {
    return 'Plan $n';
  }

  @override
  String get mealPlansTitle => 'Planes de comida';

  @override
  String get mealPlanNew => 'Nuevo plan';

  @override
  String fromPlan(String name) {
    return 'Del plan $name';
  }

  @override
  String get logPlan => 'Apuntar';

  @override
  String get planFromDay => 'Copiar este día';

  @override
  String get planNewHint =>
      'Planea tus días como tus rutinas y luego apunta una comida entera de un toque.';

  @override
  String get planLogDay => 'Apuntar las comidas vacías';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos apuntados',
      one: '1 alimento apuntado',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Sin plan';

  @override
  String get planWeekHint => 'Toca un día para darle un plan.';

  @override
  String get planDuplicate => 'Duplicar';

  @override
  String planDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get planDeleteBody => 'Lo que ya apuntaste se queda como está.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Nutrición';

  @override
  String get nutritionBetaHint => 'Comidas, agua y suplementos';

  @override
  String get nutritionAboutTitle => 'Sobre Nutrición';

  @override
  String get nutritionAboutSub => 'Qué es y qué no será nunca.';

  @override
  String get nutritionAboutWhatTitle => 'Parte de tu entreno';

  @override
  String get nutritionAboutWhat =>
      'Una forma sencilla de apuntar comidas, agua, proteína y suplementos junto a tus entrenos. GymMane es ante todo una app de gimnasio: Nutrición está para que lo tengas todo en un mismo sitio, no para sustituir a una app de dietas.';

  @override
  String get nutritionAboutScanTitle => 'Sin escáner, nunca';

  @override
  String get nutritionAboutScan =>
      'Escanear un código de barras y que se rellene todo solo sería cómodo. Pero necesita internet y una base de datos enorme en línea, y lo que comes acaba en servidores ajenos. Esos datos dicen cuándo comes, qué comes y cómo cuidas tu cuerpo, y pueden usarse para publicidad o acabar en manos de grandes empresas. Por eso no hay escáner, ni lo habrá.';

  @override
  String get nutritionAboutLocalTitle => 'Todo en tu móvil';

  @override
  String get nutritionAboutLocal =>
      'La app trae más de 500 alimentos con foto. Puedes añadir los tuyos, cambiarles la foto y editar sus valores. Todo se queda en tu móvil, como el resto de GymMane.';

  @override
  String get nutritionAboutBetaTitle => 'Todavía en beta';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas y sugerencias';

  @override
  String get nutritionAboutBeta =>
      'Si echas algo en falta, proponlo en GitHub. Eso sí, ni escáner ni una base de datos más grande: además de tu privacidad, haría la app mucho más pesada. ¿No necesitas Nutrición? Apágala en Ajustes y tus datos se quedan.';

  @override
  String get nutritionAboutSuggest => 'Proponer una idea';

  @override
  String get betaAboutTitle => 'Sobre la beta';

  @override
  String get betaAboutWhyTitle => 'Por qué están en beta';

  @override
  String get betaAboutWhy =>
      'Rutas y Recuperación ya funcionan, pero son jóvenes. Algunas pantallas y detalles aún pueden cambiar mientras se pulen.';

  @override
  String get betaAboutDataTitle => 'Tus datos están a salvo';

  @override
  String get betaAboutData =>
      'Lo que apuntas aquí se guarda como lo demás y entra en tu copia de seguridad. Apagar una beta solo la esconde: tus datos se quedan.';

  @override
  String get betaAboutNextTitle => 'Lo que viene';

  @override
  String get betaAboutNext =>
      'Mejoran con cada versión, en parte gracias a lo que me cuentas. Cuando estén acabadas saldrán de la beta, como hizo Nutrición.';

  @override
  String get betaAboutIdeas =>
      '¿Algo raro o echas algo en falta? Cuéntamelo en GitHub y va a la lista.';

  @override
  String get nutritionAboutOk => 'Entendido';

  @override
  String get planShare => 'Compartir';

  @override
  String get planImport => 'Importar un plan';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n planes importados',
      one: '1 plan importado',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Ese archivo no trae planes de comida.';

  @override
  String get planMoveUp => 'Subir';

  @override
  String get planMoveDown => 'Bajar';

  @override
  String get cutoutEdit => 'Retocar recorte';

  @override
  String get cutoutEditHint =>
      'Desliza para borrar o recuperar. Toca una zona para quitarla o devolverla entera. Con dos dedos, zoom.';

  @override
  String get cutoutErase => 'Borrar';

  @override
  String get cutoutRestore => 'Recuperar';

  @override
  String get cutoutReset => 'Volver al automático';

  @override
  String get cutoutByHand => 'Recortar a mano';

  @override
  String notifSuppTitleFor(String names) {
    return 'Te toca: $names';
  }

  @override
  String get notifSuppTap => 'Márcalo en GymMane cuando lo tomes.';

  @override
  String get suppNoneToday => 'Hoy no te toca ninguno.';

  @override
  String get suppOtherDays => 'Otros días';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cada $n días',
      one: 'Cada día',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Cada día';

  @override
  String suppFromDate(String date) {
    return 'desde el $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'hasta el $date';
  }

  @override
  String get suppSomeDays => 'Algunos días';

  @override
  String get suppEveryShort => 'Cada X días';

  @override
  String get suppWhen => 'Cuándo';

  @override
  String get suppEveryLead => 'Cada';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Empieza';

  @override
  String get suppEnds => 'Termina';

  @override
  String get suppTomorrow => 'Mañana';

  @override
  String get suppPickDate => 'Elegir fecha';

  @override
  String get suppNever => 'Nunca';

  @override
  String get suppOneWeek => 'En 1 semana';

  @override
  String get suppOneMonth => 'En 1 mes';

  @override
  String get planPickHint => 'Elige el plan de este día o crea uno nuevo.';

  @override
  String planSetForDay(String day) {
    return 'Plan puesto para el $day';
  }

  @override
  String get planSaved => 'Plan guardado';

  @override
  String get planDiscardTitle => '¿Descartar los cambios?';

  @override
  String get planDiscardBody => 'Lo que has cambiado no se guardará.';

  @override
  String get planDiscard => 'Descartar';

  @override
  String get planEdit => 'Editar plan';

  @override
  String get planNameHint => 'Nombre del plan';

  @override
  String get planDaysQuestion => '¿Qué días?';

  @override
  String get planDaysHint =>
      'Esos días saldrá en Nutrición para apuntarlo de un toque.';

  @override
  String get planDaysNone =>
      'Elige al menos un día o no saldrá en ningún sitio.';

  @override
  String get planNothingToLog => 'Esas comidas ya están apuntadas';

  @override
  String get planSave => 'Guardar plan';

  @override
  String get planToday => 'Plan de hoy';

  @override
  String get planLogRest => 'Apuntar el resto';

  @override
  String get dishNew => 'Crear mi plato';

  @override
  String get dishNewHint =>
      'Elige ingredientes y cantidades, guárdalo y apúntalo de un toque.';

  @override
  String get dishEdit => 'Editar plato';

  @override
  String get dishNameHint => 'Ej. Lentejas de mi madre';

  @override
  String get dishIngredients => 'Ingredientes';

  @override
  String get dishEmptyHint =>
      'Añade lo que lleva con la cantidad que sueles comer.';

  @override
  String get dishSave => 'Guardar plato';

  @override
  String get dishNeedsName => 'Ponle un nombre';

  @override
  String get dishNeedsItems => 'Añade al menos un ingrediente';

  @override
  String get suppHistory => 'Últimos 14 días';

  @override
  String suppTakenOf(int n, int total) {
    return '$n de $total tomados';
  }

  @override
  String get suppNoReminder => 'Sin aviso';

  @override
  String get suppMarkTaken => 'Marcar como tomado';

  @override
  String get suppUnmark => 'Desmarcar';

  @override
  String get suppEdit => 'Editar';

  @override
  String get mealMoveTo => 'Mover a';

  @override
  String get mealClear => 'Vaciar comida';

  @override
  String get mealCleared => 'Comida vaciada';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimentos movidos',
      one: '1 alimento movido',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Repetir el día entero';

  @override
  String createFoodNamed(String name) {
    return 'Crear «$name»';
  }

  @override
  String get entryDay => 'Día';

  @override
  String get movedToDay => 'Movido';

  @override
  String get favFoodsHint => 'Toca ☆ en un alimento';

  @override
  String get favFoodsEmpty =>
      'Toca la estrella de cualquier alimento para tenerlo aquí, a un toque.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count comidas',
      one: '1 comida',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty =>
      'Guarda una comida desde su menú ••• o crea tu propio plato.';

  @override
  String get sugarLimitLabel => 'Tope de azúcar';

  @override
  String get sodiumLimitLabel => 'Tope de sodio';

  @override
  String get waterOptions => 'Opciones del agua';

  @override
  String get waterNone => 'Aún no has apuntado agua.';

  @override
  String get waterDailyGoal => 'Agua al día';

  @override
  String get trackersScreen => 'Pantalla';

  @override
  String get vesselMotion => 'Agua y batido en movimiento';

  @override
  String get vesselMotionHint =>
      'Apágalo si notas la pantalla lenta: los vasos se siguen llenando, solo dejan de moverse.';

  @override
  String get planFixedWeek => 'Semana fija';

  @override
  String get planRotation => 'Rotación';

  @override
  String get rotationTitle => 'ROTACIÓN';

  @override
  String get rotationHint =>
      'Te toca la siguiente de la lista, sea el día que sea.';

  @override
  String get rotationEmpty =>
      'Añade tus rutinas en el orden en que las harás: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done de $total hechas en esta vuelta';
  }

  @override
  String get rotationNext => 'Siguiente';

  @override
  String get rotationAdd => 'Añadir rutinas';

  @override
  String get rotationPickHint => 'Se añaden en el orden en que las tocas.';

  @override
  String get rotationSkip => 'Saltar a la siguiente';

  @override
  String get rotationRestart => 'Empezar vuelta nueva';

  @override
  String get rotationMakeNext => 'Que sea la siguiente';

  @override
  String get rotationRemove => 'Quitar de la rotación';

  @override
  String rotationPlace(int n, int total) {
    return '$n de $total de la rotación';
  }

  @override
  String get moveToDay => 'Mover a otro día';

  @override
  String get moveToDayHint => 'Solo esta vez; tu plan semanal no cambia.';

  @override
  String get movedToast => 'Entreno movido';

  @override
  String get backToPlan => 'Volver al plan semanal';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get untrainedTab => 'Sin entrenar';

  @override
  String get untrainedRecent => 'Reciente';

  @override
  String get untrainedLong => 'Hace mucho';

  @override
  String untrainedWaiting(String list) {
    return 'Llevan más tiempo esperando: $list';
  }

  @override
  String get untrainedAllRecent =>
      'Todos los músculos han trabajado esta semana. Bien.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Hace $n días',
      one: 'Entrenado ayer',
      zero: 'Entrenado hoy',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Aún sin entrenar';

  @override
  String get layoutSetting => 'Vista del entreno';

  @override
  String get layoutCards => 'Tarjetas';

  @override
  String get layoutList => 'Lista';

  @override
  String get layoutHint =>
      'Tarjetas enseña un ejercicio cada vez. Lista enseña todo el entreno en una pantalla, serie a serie.';

  @override
  String get layoutRowHint =>
      'Un ejercicio cada vez o todo el entreno en lista';

  @override
  String get previousCol => 'ANTERIOR';

  @override
  String get usePrevious => 'Usar lo de la última vez';

  @override
  String get skipShort => 'Saltar';

  @override
  String get moveUp => 'Subir';

  @override
  String get moveDown => 'Bajar';

  @override
  String get widgetNutritionOff =>
      'Activa Nutrición en Ajustes › Beta para usar este widget.';

  @override
  String get widgetNutritionOffHome =>
      'Activa Nutrición en Ajustes › Inicio para usar este widget.';

  @override
  String get widgetPickShake => 'Elige tu batido';

  @override
  String get heatRangeSetting => 'Calendario de actividad';

  @override
  String get heatRangeWeeks => '12 semanas';

  @override
  String get heatRangeYear => '12 meses';

  @override
  String get heatRangeHint =>
      '12 meses enseña el año entero. Deslízalo de lado para ir hacia atrás, hasta tu primer entreno.';

  @override
  String get pdfPlan => 'Plan en PDF';

  @override
  String get pdfPlanHint =>
      'Una hoja limpia con tu semana y cada rutina, lista para imprimir o enviar.';

  @override
  String get pdfExport => 'Exportar en PDF';

  @override
  String get pdfFooter => 'Gratis, de código abierto y sin conexión';

  @override
  String get shakeTag => 'Es un batido';

  @override
  String get shakeTagHint => 'Sale en «Tu batido»';

  @override
  String get shakeNone => 'Marca tus batidos y aquí saldrán solo esos.';

  @override
  String get shakeMarkLabel => 'MARCAR COMO BATIDO';

  @override
  String get shakeNew => 'Nuevo batido';

  @override
  String get shakeUntag => 'No es un batido';

  @override
  String get pdfKicker => 'PLAN DE ENTRENAMIENTO';

  @override
  String get pdfStatDays => 'DÍAS / SEMANA';

  @override
  String get pdfStatMinutes => 'MIN / ENTRENO';

  @override
  String pdfMinutes(int n) {
    return '≈ $n min';
  }

  @override
  String get workoutNotesTitle => 'Notas del ejercicio';

  @override
  String get workoutNoteEvery => 'Siempre';

  @override
  String get workoutNoteNext => 'La próxima vez';

  @override
  String get workoutNoteEveryHint =>
      'Sale cada vez que haces este ejercicio. Ideal para la altura del asiento o la polea.';

  @override
  String get workoutNoteNextHint =>
      'Sale solo la próxima vez y luego desaparece.';

  @override
  String workoutNoteFromLast(String date) {
    return 'De la última vez · $date';
  }

  @override
  String get workoutNoteHint => 'Asiento en el agujero 2, polea a 19…';

  @override
  String get notePinWorkout => 'Ver durante el entreno';

  @override
  String get assistedSetting => 'Máquina asistida';

  @override
  String get assistedSettingHint =>
      'El peso te ayuda, así que menos es mejor: tus récords y sugerencias van a la baja.';

  @override
  String get assistedRecordHint => 'Menos ayuda';

  @override
  String get trainAgainLabel => '¿Aún no has entrenado? Recordar otra vez';

  @override
  String get trainAgainOff => 'No';

  @override
  String trainAgainAfter(int n) {
    return '+$n h';
  }

  @override
  String get trainAgainHint =>
      'Solo una vez, y solo si ese día no has apuntado ningún entreno.';

  @override
  String get notifTrainAgainBody => 'Todavía estás a tiempo de entrenar hoy.';

  @override
  String nextDeload(int n) {
    return 'más ligero: $n entrenos seguidos sin todas las repes';
  }

  @override
  String get historyTitle => 'Historial';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ENTRENOS',
      one: '1 ENTRENO',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Ningún entreno este mes';

  @override
  String get historyEmptyHint =>
      'Desliza de lado o usa las flechas para ver otros meses.';

  @override
  String historyMore(int n) {
    return '+$n más';
  }

  @override
  String get stopwatch => 'Cronómetro';

  @override
  String get proteinSource => 'Origen de la proteína';

  @override
  String get proteinMixedShort => 'Mixta';

  @override
  String get kcalActive => 'activas';

  @override
  String get kcalEstimated => 'estimado';

  @override
  String get kcalYours => 'tu valor';

  @override
  String kcalTotalRest(String value) {
    return '$value en total, contando lo que gastas en reposo';
  }

  @override
  String get inclineLabel => 'Inclinación';

  @override
  String get kcalUseOwn => 'Usar mi valor';

  @override
  String get kcalBackToEstimate => 'Volver al estimado';

  @override
  String get kcalNeedsData =>
      'Pon distancia y tiempo para estimar las calorías';

  @override
  String get kcalHowEstimated =>
      'Estimado con la distancia, el tiempo, la inclinación y tu peso (fórmula ACSM).';

  @override
  String get kcalOwnTitle => 'Calorías activas';

  @override
  String get planMine => 'Mi plan';

  @override
  String get planNew => 'Nuevo plan';

  @override
  String get planSaveWeek => 'Guardar esta semana';

  @override
  String get planSaveWeekHint =>
      'Guarda la semana actual como un plan al que volver';

  @override
  String get planEmptyWeek => 'Empezar una semana vacía';

  @override
  String get planEmptyWeekHint =>
      'Tu semana actual se queda guardada como plan';

  @override
  String get planName => 'Nombre del plan';

  @override
  String get planRename => 'Cambiar nombre';

  @override
  String get planDelete => 'Borrar plan';

  @override
  String get plansHint =>
      'Los cambios en la semana se guardan en el plan elegido';

  @override
  String get progression => 'Progresión';

  @override
  String get progManual => 'Manual';

  @override
  String get progManualHint => 'Sin sugerencias: tú eliges cada peso.';

  @override
  String get progLinear => 'Lineal';

  @override
  String get progLinearHint => 'Si cumples todas las repes, sube el peso.';

  @override
  String get progDouble => 'Doble progresión';

  @override
  String get progDoubleHint =>
      'Más repes hasta el tope del rango y luego más peso.';

  @override
  String get progVolume => 'Repes, series y peso';

  @override
  String get progVolumeHint =>
      'Repes hasta el tope, luego una serie más y luego más peso.';

  @override
  String get progAmrap => 'Última serie a tope';

  @override
  String get progAmrapHint =>
      'Última serie: todas las repes que puedas. Si doblas el objetivo, sube el doble.';

  @override
  String get progStep => 'Salto de peso';

  @override
  String get progRange => 'Rango de repes';

  @override
  String get progSets => 'Series';

  @override
  String get progDeload => 'Más ligero tras';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fallos',
      one: '1 fallo',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Bajar un';

  @override
  String get progApply => 'Rellenar el siguiente entreno';

  @override
  String get progApplyHint => 'Apagado, solo sale como sugerencia.';

  @override
  String get nextMoreReps => 'mismo peso, una repe más';

  @override
  String get nextAddSet => 'una serie más';

  @override
  String get nextAmrap => 'última serie: todas las que puedas';

  @override
  String fillDay(String amount) {
    return 'Completa tu día · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return 'Te quedarán $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Te quedarán $kcal y $grams g de proteína';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal por encima de tu objetivo';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit al día';
  }

  @override
  String get byZone => 'Por zona';

  @override
  String get importAlreadyHave =>
      'Ya tienes estas rutinas. Puedes añadirlas otra vez como copia.';

  @override
  String get importAsCopy => 'Añadir como copia';

  @override
  String get routineExerciseNote => 'Nota de la rutina';

  @override
  String get importRoutineNotes => 'Añadir las notas de rutina que falten';

  @override
  String get routineNotesAdded => 'Notas de rutina añadidas';

  @override
  String get importOwned => 'Ya la tienes';

  @override
  String get setDuplicated => 'Serie duplicada';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Una serie partida en bloques pequeños con 15–30 segundos entre ellos. Apunta las repeticiones totales.';

  @override
  String timesBodyweight(String value) {
    return '$value× tu peso corporal';
  }

  @override
  String get archiveRoutine => 'Archivar rutina';

  @override
  String get routineArchived => 'Rutina archivada';

  @override
  String get archivedRoutines => 'Archivadas';

  @override
  String get autoBackup => 'Copia automática';

  @override
  String get autoBackupHint =>
      'Guarda un ZIP con todos tus datos en la carpeta que elijas. Sincroniza esa carpeta con Nextcloud, Syncthing o la app que uses para tener la copia fuera del móvil.';

  @override
  String get autoBackupFolder => 'Elegir carpeta';

  @override
  String get autoBackupNoFolder => 'Sin carpeta';

  @override
  String get autoBackupOff => 'Desactivada';

  @override
  String get autoBackupWorkout => 'Tras cada entreno';

  @override
  String get autoBackupDaily => 'Una vez al día';

  @override
  String get autoBackupWeekly => 'Una vez a la semana';

  @override
  String get autoBackupOnLeave => 'Al salir de la app';

  @override
  String get autoBackupKeep => 'Copias a guardar';

  @override
  String get autoBackupNow => 'Hacer copia ahora';

  @override
  String autoBackupLast(String when) {
    return 'Última copia $when';
  }

  @override
  String get autoBackupNever => 'Aún no hay copias';

  @override
  String get autoBackupLost =>
      'No se pudo guardar la última copia. Vuelve a elegir la carpeta.';

  @override
  String get autoBackupSaved => 'Copia guardada';

  @override
  String get prepPortions => 'Raciones';

  @override
  String get rotationAddRest => 'Añadir día de descanso';

  @override
  String get rotationRestHint => 'Pasa solo al día siguiente';

  @override
  String get rotationRestToday => 'Hoy';

  @override
  String get rotationSkipRest => 'Saltar este descanso';

  @override
  String rotationRestUpNext(String name) {
    return 'Después: $name';
  }

  @override
  String get trainAnyway => 'Entrenar igualmente';

  @override
  String get healthTitle => 'Salud';

  @override
  String get healthSetting => 'Datos de salud';

  @override
  String get healthSettingHint => 'Datos de Health Connect en Progreso';

  @override
  String get healthPickTitle => 'Datos de salud';

  @override
  String get healthPickHint =>
      'Elige qué traer de Health Connect. Android pide permiso una vez para cada uno. Solo se lee y nunca sale del móvil.';

  @override
  String get healthGroupHeart => 'Corazón';

  @override
  String get healthGroupVitals => 'Constantes';

  @override
  String get healthGroupActivity => 'Actividad';

  @override
  String get healthRestingHr => 'Pulso en reposo';

  @override
  String get healthHeartRate => 'Pulso medio';

  @override
  String get healthHrv => 'Variabilidad cardiaca';

  @override
  String get healthSpo2 => 'Oxígeno en sangre';

  @override
  String get healthRespiration => 'Frecuencia respiratoria';

  @override
  String get healthBloodPressure => 'Tensión arterial';

  @override
  String get healthTemperature => 'Temperatura corporal';

  @override
  String get healthSleep => 'Sueño';

  @override
  String get healthDistance => 'Distancia';

  @override
  String get healthFloors => 'Pisos subidos';

  @override
  String get healthElevation => 'Desnivel subido';

  @override
  String get healthActiveKcal => 'Calorías activas';

  @override
  String get healthNoData => 'Aún sin datos';

  @override
  String get healthReadFailed => 'No se pudo leer';

  @override
  String get healthAllow => 'Toca para permitir';

  @override
  String get healthLast7 => 'Últimos 7 días';

  @override
  String get healthAvg30 => 'Media 30 días';

  @override
  String get healthLow => 'Mínimo';

  @override
  String get healthHigh => 'Máximo';

  @override
  String get healthFrom => 'De Health Connect · últimos 30 días';

  @override
  String get healthBpm => 'lpm';

  @override
  String get healthBreaths => 'resp/min';

  @override
  String get weekTab => 'Semana';

  @override
  String get muscleSetsList => 'Series por músculo';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint =>
      'Opcional. Deja en blanco lo que no ponga la etiqueta.';

  @override
  String get sessionPhotos => 'Fotos del entreno';

  @override
  String get sessionPhotosAdd => 'Añadir fotos';

  @override
  String get sessionPhotosHint => 'También se guardan en Tus fotos.';

  @override
  String get ladderTitle => 'Progresión';

  @override
  String get ladderHint =>
      'Ordena los pasos de más fácil a más difícil. Cuando hagas 3 series de 8 dos sesiones seguidas (5 en los lentos), GymMane te propone el siguiente.';

  @override
  String get ladderBuiltIn =>
      'Parte de la progresión de la app. Añade, quita u ordena pasos y pasa a ser la de esta rutina.';

  @override
  String get ladderNone => 'Aún no tiene. Toca para crear una.';

  @override
  String ladderStep(int n, int total) {
    return 'Paso $n de $total';
  }

  @override
  String get ladderAdd => 'Añadir paso';

  @override
  String get ladderInRoutine => 'En la rutina';

  @override
  String get ladderClear => 'Usar la de la app';

  @override
  String get ladderPick => 'Elige un paso';

  @override
  String get periodWeek => 'esta semana';

  @override
  String get periodMonth => 'este mes';

  @override
  String get periodYear => 'este año';

  @override
  String get periodAll => 'desde siempre';

  @override
  String get settingsSearch => 'Busca un ajuste o pregunta';

  @override
  String get settingsNoResults => 'Ningún ajuste se llama así';

  @override
  String get settingsGroupApp => 'Tu app';

  @override
  String get settingsGroupHome => 'Inicio y extras';

  @override
  String get settingsGroupData => 'Datos y ayuda';

  @override
  String get healthAllowAll => 'Activar todo';

  @override
  String get healthSeeAll => 'Ver todo';

  @override
  String get healthPinTitle => 'En la tarjeta';

  @override
  String get healthPinHint => 'Elige hasta 3 para la tarjeta de Progreso.';

  @override
  String get blurSetting => 'Desenfoque';

  @override
  String get blurSettingHint => 'Quítalo si el móvil va lento';

  @override
  String get lowEndTitle => 'Tu móvil va justo de memoria';

  @override
  String get lowEndBody =>
      'Sin desenfoque todo irá más fluido en él. Puedes volver a ponerlo en Ajustes → General.';

  @override
  String get lowEndOff => 'Quitar desenfoque';

  @override
  String get lowEndKeep => 'Dejarlo';

  @override
  String get momentsThisMonth => 'Este mes';

  @override
  String get momentsDays => 'Días con foto';

  @override
  String get awardsPick => 'Elegir para tu perfil';

  @override
  String get awardsPickHint => 'Toca las que quieres en tu perfil';

  @override
  String get gymPassPicture => 'Guardar una foto del código';

  @override
  String get gymPassPictureHint =>
      'Para códigos que la app no lee: enseña tu foto con el brillo al máximo';

  @override
  String get gymPassPictureFormat => 'Foto';

  @override
  String get gymPassUsePicture => 'Guardar la foto';

  @override
  String get gymPassChangePicture => 'Cambiar la foto';

  @override
  String get cropTitle => 'Recorta el código';

  @override
  String get cropHint => 'Mueve las esquinas para que solo quede el código';

  @override
  String get rotatePhoto => 'Girar';

  @override
  String get cardioNoSets =>
      'El cardio no suma a tus series por músculo de la semana';

  @override
  String get countsAsWater => 'Cuenta como agua';

  @override
  String get countsAsWaterHint =>
      'Para batidos con agua: al apuntarlo también suma a tu agua';

  @override
  String get waterPerServing => 'Agua por ración';

  @override
  String get estOneRm => '1RM estimado';

  @override
  String get newInWorkout => 'Nuevo en este entreno';

  @override
  String newInWorkoutHint(String routine) {
    return 'Añádelo a $routine con las series que acabas de hacer. El resto de la rutina no cambia.';
  }

  @override
  String get addedToRoutine => 'Añadido';

  @override
  String get addShort => 'Añadir';

  @override
  String get allTimeLifted => 'LEVANTADO';

  @override
  String get pctBodyweight => '% de tu peso';

  @override
  String get ofBodyweight => 'de tu peso';

  @override
  String get recoveryStateMid => 'Recuperando';

  @override
  String get recoveryStateReady => 'Listo';

  @override
  String recoveringIn(String time) {
    return 'Recuperando en $time';
  }

  @override
  String readyIn(String time) {
    return 'Listo en $time';
  }

  @override
  String get recoveryReadyNow => 'Listo para entrenarlo otra vez';

  @override
  String get restAfterThisSet => 'Descanso tras esta serie';

  @override
  String restUsual(String time) {
    return 'El de siempre: $time';
  }

  @override
  String get restJustToday => 'Solo para esta serie, hoy';

  @override
  String get restUseUsual => 'Volver al descanso de siempre';

  @override
  String get restChange => 'Cambiar';

  @override
  String get noRestTimer => 'Sin temporizador';

  @override
  String get sessionMuscles => 'Músculos de este entreno';

  @override
  String get sessionMusclesHint =>
      'Lo tenue está por hacer, lo vivo ya está hecho. Series por músculo; los secundarios cuentan la mitad.';

  @override
  String get miniBodySetting => 'Mapa muscular pequeño en las rutinas';

  @override
  String get miniBodySettingHint => 'Músculos de cada rutina';

  @override
  String get balanceTitle => 'Equilibrio de fuerza';

  @override
  String get balanceWhy => 'Cómo funciona';

  @override
  String get balanceGood => 'Tus ejercicios básicos están equilibrados';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift va atrasado: te faltan unos $gap';
  }

  @override
  String get balanceHint =>
      'Compara tus 1RM estimados de los últimos 4 meses con proporciones clásicas: sentadilla 100 %, peso muerto 120 %, banca 75 %, remo 52 %, press militar 45 %. Un ejercicio muy por debajo del resto suele ser un punto débil al que darle más trabajo.';

  @override
  String get balanceEven => 'En equilibrio';

  @override
  String get balanceBehindShort => 'Atrasado';

  @override
  String get balanceAheadShort => 'Adelantado';

  @override
  String get holdProgress => 'Progresión por tiempo';

  @override
  String get holdProgressHint =>
      'Suma segundos cuando aguantas todas las series';

  @override
  String holdProgressOn(int s) {
    return '+$s s cada vez que aguantas todas las series';
  }

  @override
  String get paceTitle => 'Ritmo semanal';

  @override
  String get paceOn => 'Vas a buen ritmo';

  @override
  String get paceTooFast => 'Más rápido que el rango que pusiste';

  @override
  String get paceTooSlow => 'Más lento que el rango que pusiste';

  @override
  String get paceWrongWay => 'Vas en la dirección contraria';

  @override
  String get paceDrifting => 'Te mueves más de lo que permite mantener';

  @override
  String get paceSetAim => 'Toca para poner qué buscas';

  @override
  String get paceBasis =>
      'Tendencia de tus pesajes de las últimas 3 semanas, para que una cena salada no te engañe.';

  @override
  String get paceAimTitle => '¿Qué buscas?';

  @override
  String get paceAimHint => 'La tarjeta te dice si tu ritmo semanal encaja';

  @override
  String get paceLose => 'Perder';

  @override
  String get paceHold => 'Mantener';

  @override
  String get paceGain => 'Ganar';

  @override
  String get paceAuto => 'Automático';

  @override
  String get paceLoseRange => 'Entre 0,5 y 1 % de tu peso por semana';

  @override
  String get paceHoldRange => 'Dentro de un 0,25 % por semana';

  @override
  String get paceGainRange => 'Entre 0,25 y 0,5 % de tu peso por semana';

  @override
  String get paceAutoHint => 'Según tu objetivo de peso';

  @override
  String get weekShort => 'sem';

  @override
  String get weightStack => 'Pila de pesos';

  @override
  String get weightStackHint =>
      'Los pesos que tiene de verdad esta máquina. Los botones + y −, la progresión y las descargas solo caen en ellos.';

  @override
  String get weightStackOff => 'Apagada: saltos de peso normales';

  @override
  String get stackFrom => 'Desde';

  @override
  String get stackTo => 'Hasta';

  @override
  String get stackEvery => 'Cada';

  @override
  String get stackFill => 'Rellenar la pila';

  @override
  String get stackTapToFix => 'Toca un peso para corregir uno raro o quitarlo.';

  @override
  String get stackAddWeight => 'Añadir un peso';

  @override
  String get stackEditWeight => 'Peso en el pasador';

  @override
  String get stackClear => 'Quitar la pila';

  @override
  String stackCount(int n) {
    return '$n pesos';
  }

  @override
  String get healthLinksTitle => 'Con tus entrenos';

  @override
  String get healthLinkHeart => 'Pulso de tu reloj';

  @override
  String get healthLinkHeartHint =>
      'Pulso medio y máximo de cada entreno, sea cual sea el reloj que lo grabó';

  @override
  String get healthLinkWorkouts => 'Entrenos de tu reloj';

  @override
  String get healthLinkWorkoutsHint =>
      'Fuerza, carreras, bici, natación y deportes de los últimos 30 días. Nunca duplica uno que hayas apuntado aquí.';

  @override
  String get healthLinkWeight => 'Pesajes de otras apps';

  @override
  String get healthLinkWeightHint =>
      'Los pesajes de tu báscula de los últimos 30 días. Nunca pisa uno que hayas escrito tú.';

  @override
  String get healthLinkDenied => 'Health Connect no dio permiso';

  @override
  String get healthOpenSettings => 'Abrir';

  @override
  String hrMaxShort(int bpm) {
    return 'máx $bpm';
  }

  @override
  String get setNote => 'Nota de esta serie';

  @override
  String get setNoteHint => 'Agarre, una molestia, algo que te funcionó…';

  @override
  String setNoteLast(String note) {
    return 'La última vez: $note';
  }

  @override
  String get lastTimeNotes => 'La última vez';

  @override
  String setNoteLine(int n, String note) {
    return 'Serie $n · $note';
  }

  @override
  String get newMeasure => 'Nueva medida';

  @override
  String get newMeasureHint =>
      'Lo que quieras seguir: muñeca, pulso en reposo, agua corporal…';

  @override
  String get measureKindLength => 'Longitud';

  @override
  String get measureKindLengthHint => 'En cm o pulgadas, como las demás';

  @override
  String get measureKindOther => 'Otra';

  @override
  String get measureKindOtherHint => 'Con tu propia unidad';

  @override
  String get measureUnit => 'Unidad';

  @override
  String get measureUnitHint => 'mm, ppm, kg…';

  @override
  String get measureNameHint => 'Muñeca, pulso en reposo…';

  @override
  String get measureRename => 'Cambiar nombre';

  @override
  String measureDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get measureDeleteBody =>
      'Se borran también todos los valores que apuntaste.';

  @override
  String get measureDelete => 'Borrar esta medida';

  @override
  String get measureEvery => 'Recordarme medir';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En $n días',
      one: 'Mañana',
      zero: 'Hoy',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Toca medir';

  @override
  String get notifMeasureChannel => 'Medidas corporales';

  @override
  String get notifMeasureChannelWhy => 'Un aviso cuando toca volver a medirte.';

  @override
  String get notifMeasureTitle => 'Toca medirte';

  @override
  String notifMeasureBody(int n) {
    return '$n días desde la última vez. Mismo sitio, misma hora del día.';
  }

  @override
  String get healthLinkWrite => 'Guardar tus entrenos';

  @override
  String get healthLinkWriteHint =>
      'Cada entreno que acabes va a Health Connect con su hora y su tipo, para que otras apps también lo cuenten. Manda también los últimos 30 días.';

  @override
  String get healthWorkoutTitle => 'Entreno';

  @override
  String get circuits => 'Circuitos por tiempo';

  @override
  String get circuitsHint => 'Trabajo y pausa al reloj, ronda tras ronda';

  @override
  String get newCircuit => 'Nuevo circuito';

  @override
  String get editCircuit => 'Editar circuito';

  @override
  String get circuitDefaultName => 'Circuito';

  @override
  String get circuitNameHint => 'Nombre, como Remate de core';

  @override
  String get circuitRounds => 'Rondas';

  @override
  String get circuitRoundRest => 'Descanso entre rondas';

  @override
  String get circuitWork => 'Trabajo';

  @override
  String get circuitRest => 'Pausa';

  @override
  String get circuitAdd => 'Añadir ejercicio';

  @override
  String get circuitEmpty =>
      'Añade los ejercicios en el orden en que los harás. Uno puede ir dos veces, como la plancha lateral de cada lado.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps ejercicios',
      one: '1 ejercicio',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds rondas',
      one: '1 ronda',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Empezar';

  @override
  String get circuitGetReady => 'Prepárate';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Ronda $n de $total';
  }

  @override
  String circuitNext(String name) {
    return 'Siguiente: $name';
  }

  @override
  String get circuitFinishLine => 'El último y listo';

  @override
  String get circuitDone => 'Circuito hecho';

  @override
  String circuitDoneBody(String time) {
    return '$time · guardado en tu historial';
  }

  @override
  String get circuitStopTitle => '¿Parar el circuito?';

  @override
  String get circuitStopBody =>
      'Lo que llevas hecho se guarda en tu historial.';

  @override
  String get circuitStop => 'Parar';

  @override
  String get circuitKeepGoing => 'Seguir';

  @override
  String circuitDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get circuitDeleteBody =>
      'Los entrenos que ya hiciste con él se quedan en tu historial.';

  @override
  String get circuitPickExercise => 'Elige un ejercicio';

  @override
  String get circuitNoSteps => 'Añade al menos un ejercicio';

  @override
  String get circuitPrevious => 'Anterior';

  @override
  String get circuitUpNext => 'Ahora viene';

  @override
  String get foodGroupNew => 'Nueva categoría';

  @override
  String get foodGroupHint => 'Platos preparados, congelados…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos',
      one: '1 alimento',
      zero: 'Aún sin alimentos',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get foodGroupDeleteBody =>
      'Tus alimentos se quedan, solo pierden esta categoría.';

  @override
  String onbHello(String name) {
    return 'Hola, $name';
  }

  @override
  String get onbPlaceHero => 'ejercicios que podrás hacer';

  @override
  String get settingsRests => 'Descansos';

  @override
  String get settingsDuring => 'Durante el entreno';

  @override
  String get settingsLook => 'Cómo se ve';

  @override
  String get importCardTitle => 'Trae aquí tus entrenos';

  @override
  String get importCardBody => 'Desde Hevy, Strong, FitNotes y más';

  @override
  String get checkInTitle => '¿Cómo llegabas?';

  @override
  String get checkInSleep => 'Sueño';

  @override
  String get checkInEnergy => 'Energía';

  @override
  String get checkInSkip => 'Opcional';

  @override
  String get checkInLevel1 => 'Fatal';

  @override
  String get checkInLevel2 => 'Mal';

  @override
  String get checkInLevel3 => 'Normal';

  @override
  String get checkInLevel4 => 'Bien';

  @override
  String get checkInLevel5 => 'Genial';

  @override
  String get checkInSetting => 'Sueño y energía';

  @override
  String get checkInSettingHint => 'Preguntar al acabar el entreno';

  @override
  String get readinessTitle => 'Sueño y energía';

  @override
  String get readinessWaiting => 'Sigue anotando tus entrenos';

  @override
  String get readinessWaitingHint =>
      'Con unos cuantos días buenos y malos verás cómo cambian tus marcas.';

  @override
  String readinessSleepLess(int n) {
    return 'Los días que duermes mal levantas un $n % menos';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Curioso: los días que duermes mal levantas un $n % más';
  }

  @override
  String get readinessSleepNone => 'El sueño apenas cambia tus marcas';

  @override
  String readinessEnergyLess(int n) {
    return 'Los días con poca energía levantas un $n % menos';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'Los días con poca energía levantas incluso un $n % más';
  }

  @override
  String get readinessEnergyNone => 'Tu energía apenas cambia tus marcas';

  @override
  String get readinessHint =>
      'Compara cada 1RM estimado con tu mejor marca de los 90 días anteriores.';

  @override
  String get readinessLast30 => 'Media de los últimos 30 días';

  @override
  String get kindSport => 'Deporte';

  @override
  String get clearWorkouts => 'Borrar solo los entrenos';

  @override
  String get clearWorkoutsNone => 'No hay entrenos que borrar';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '¿Borrar $n entrenos?',
      one: '¿Borrar 1 entreno?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Se van el historial, los récords y las medallas. Se quedan rutinas, ejercicios, fotos, medidas, nutrición y ajustes. Exporta una copia antes si crees que los querrás.';

  @override
  String get clearWorkoutsConfirm => 'Borrar entrenos';

  @override
  String get clearWorkoutsDone => 'Entrenos borrados';

  @override
  String get reportTitle => 'Informe';

  @override
  String get reportHint => 'Elige las fechas y compártelo en PDF o CSV';

  @override
  String get reportCustom => 'Otras';

  @override
  String get reportPickRange => 'Elegir fechas';

  @override
  String get reportEmpty => 'No hay nada apuntado entre esas fechas.';

  @override
  String get reportKicker => 'INFORME DE ENTRENAMIENTO';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'ENTRENOS';

  @override
  String get reportPerWeek => 'POR SEMANA';

  @override
  String get reportHours => 'HORAS';

  @override
  String get reportVsPrev =>
      'Los porcentajes comparan con los mismos días justo antes.';

  @override
  String get reportRecords => 'Récords nuevos';

  @override
  String get reportLifts => 'Ejercicios';

  @override
  String get reportSessionsCol => 'DÍAS';

  @override
  String get reportBestCol => 'MEJOR 1RM';

  @override
  String get reportChangeCol => 'CAMBIO';

  @override
  String get reportBestHint =>
      'El mejor 1RM se estima con tus series. El cambio compara el primer y el último día del ejercicio en este informe.';

  @override
  String get reportMuscles => 'Series por músculo';

  @override
  String get reportBody => 'Cuerpo y recuperación';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nutrición · media de $n días',
      one: 'Nutrición · media de 1 día',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n récords nuevos',
      one: '1 récord nuevo',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ejercicios',
      one: '1 ejercicio',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal y $protein g de proteína al día · $days días apuntados';
  }

  @override
  String get reportShareCsv => 'Exportar CSV';

  @override
  String get reportChooseCsv => 'Elige qué archivos CSV compartir.';

  @override
  String get reportWeighIns => 'Registros de peso';

  @override
  String get reportSessionDetails => 'Detalles de las sesiones';

  @override
  String get reportShareCsvBoth => 'Exportar CSV (entrenos y nutrición)';

  @override
  String fastMinutes(int n) {
    return '$n min';
  }

  @override
  String fastHours(int n) {
    return '$n h';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String get fastTracker => 'Ayuno intermitente';

  @override
  String fastTitle(int fast, int eat) {
    return 'Ayuno $fast:$eat';
  }

  @override
  String get fastOptions => 'Opciones del ayuno';

  @override
  String get fastWindowOpen => 'Ventana de comida abierta';

  @override
  String get fastLeft => 'Quedan';

  @override
  String get fastDoneLabel => 'Objetivo cumplido';

  @override
  String get fastIdle => 'Empiézalo después de tu última comida';

  @override
  String fastLast(String time) {
    return 'Último ayuno: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n seguidos';
  }

  @override
  String fastReached(String time) {
    return '$time más de tu objetivo';
  }

  @override
  String fastEndsAt(String time) {
    return 'Termina a las $time';
  }

  @override
  String fastSince(String time) {
    return 'Desde las $time';
  }

  @override
  String get fastStartedAt => '¿Cuándo empezaste el ayuno?';

  @override
  String get fastStart => 'Empezar ayuno';

  @override
  String fastFromMeal(String time) {
    return 'Desde las $time';
  }

  @override
  String get fastEnd => 'Terminar';

  @override
  String get fastCancel => 'Cancelar este ayuno';

  @override
  String get fastPlan => 'Plan de ayuno';

  @override
  String get fastPlanHint => 'Horas de ayuno : horas para comer';

  @override
  String get fastThisWeek => 'Últimos 7 días';

  @override
  String get fastCount => 'Ayunos';

  @override
  String get fastReachedCount => 'Cumplidos';

  @override
  String get fastAverage => 'Media';

  @override
  String get fastHistory => 'Últimos ayunos';

  @override
  String get notifFastLiveChannel => 'Ayuno en curso';

  @override
  String get notifFastLiveChannelWhy =>
      'Una cuenta atrás silenciosa mientras ayunas.';

  @override
  String get notifRecoveryChannel => 'Temporizador de recuperación';

  @override
  String get notifRecoveryChannelWhy =>
      'Te avisa cuando termina una fase de sauna o de frío';

  @override
  String get notifRecoveryLiveChannel => 'Recuperación en marcha';

  @override
  String get notifRecoveryLiveChannelWhy =>
      'Muestra el temporizador de sauna o de frío en marcha.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'Objetivo a las $time';
  }

  @override
  String get notifRecoveryGoal => 'Objetivo cumplido';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done terminado · ahora $next';
  }

  @override
  String get notifFastChannel => 'Ayuno';

  @override
  String get notifFastChannelWhy => 'Te avisa cuando termina tu ayuno.';

  @override
  String get notifFastLiveTitle => 'Ayunando';

  @override
  String notifFastLiveBody(String time) {
    return 'Tu ventana de comida se abre a las $time';
  }

  @override
  String get notifFastDoneTitle => 'Ayuno terminado';

  @override
  String notifFastDoneBody(int n) {
    return '$n horas. Ya puedes comer.';
  }

  @override
  String get newExerciseHint =>
      'Solo hace falta el nombre. Lo demás ayuda, pero puedes añadirlo luego.';

  @override
  String get supportThanksTitle => 'Gracias por estar aquí 🤍';

  @override
  String get supportThanksBody =>
      'GymMane es gratis y lo será siempre, sin anuncios ni nada escondido.\n\nSi te ayuda a entrenar, invitarme a un café me alegra el día ☕\nY si no puedes, no pasa nada: una estrella en GitHub también ⭐';

  @override
  String get perfSetting => 'Rendimiento';

  @override
  String get perfSheetHint =>
      'Cuánto exprime GymMane tu móvil. Debajo puedes cambiar cada parte.';

  @override
  String get perfLite => 'Ahorro';

  @override
  String get perfLiteHint =>
      'Sin desenfoque y con menos animación. Para móviles que van justos.';

  @override
  String get perfBalanced => 'Equilibrado';

  @override
  String get perfBalancedHint =>
      'Desenfoque y animaciones sin gastar batería de más.';

  @override
  String get perfMax => 'Máximo';

  @override
  String perfMaxHint(int hz) {
    return 'Desenfoque más fino y la pantalla a $hz Hz. Para móviles potentes.';
  }

  @override
  String get perfMaxHintNoHz =>
      'Desenfoque más fino en todo. Para móviles potentes.';

  @override
  String get perfCustom => 'Personalizado';

  @override
  String get perfTweak => 'Ajuste fino';

  @override
  String get perfFine => 'Desenfoque fino';

  @override
  String get perfFineHint =>
      'Bordes más suaves y un fondo más nítido detrás de las hojas';

  @override
  String perfHz(int hz) {
    return 'Pantalla a $hz Hz';
  }

  @override
  String get perfHzHint =>
      'Todo se desliza más suave, a cambio de algo más de batería';

  @override
  String get lowEndLiteBody =>
      'Con el modo Ahorro (sin desenfoque y con menos animación) irá más fluido. Lo cambias en Ajustes → General → Rendimiento.';

  @override
  String get lowEndLiteOn => 'Activar Ahorro';

  @override
  String get dayOffHint => 'Tu racha y el aviso respetan este día';

  @override
  String get dayOffTrained => 'Entrené, pero no lo apunté';

  @override
  String startMoreRoutines(int n) {
    return '$n rutinas más';
  }

  @override
  String get showLess => 'Ver menos';

  @override
  String get pdfView => 'Ver PDF';

  @override
  String get pdfSaved => 'PDF guardado';

  @override
  String get pdfFailed => 'No se ha podido crear el PDF';

  @override
  String get resetPicks => 'Vaciar o reponer la selección';

  @override
  String get trainedWhat => '¿Qué hiciste?';

  @override
  String get trainedWhatHint =>
      'El día ya cuenta. Si quieres, apunta también el entreno.';

  @override
  String get trainedJustMark => 'Dejar solo el día marcado';

  @override
  String get templateHave => 'Ya está en tus rutinas';

  @override
  String get dayOffSick => 'Enfermedad';

  @override
  String get dayOffTravel => 'Viaje';

  @override
  String get dayOffInjury => 'Lesión';

  @override
  String get dayOffRest => 'Descanso';

  @override
  String get altsTitle => 'Reservas';

  @override
  String get altsHint => 'Por si la máquina está ocupada';

  @override
  String altsPickHint(int count) {
    return 'Elige hasta $count. Si la máquina está ocupada, cambias con un toque.';
  }

  @override
  String get placeDumbbells => 'Mancuernas';

  @override
  String get dumbbellsHint =>
      'El peso de una mancuerna. Aquí la progresión y los botones + y − solo caerán en estos.';

  @override
  String get dumbbellOther => 'Otro peso';

  @override
  String get tuneTitle => 'Volumen de hoy';

  @override
  String get tuneHint =>
      'Dime qué tal cada músculo y ajusto las series para la próxima vez.';

  @override
  String get tuneLess => 'Me faltó';

  @override
  String get tuneRight => 'Justo';

  @override
  String get tuneMore => 'Me pasé';

  @override
  String tuneNext(String sets, String name) {
    return 'Próxima vez: $sets de $name';
  }

  @override
  String get tuneSame => 'La próxima vez queda igual';

  @override
  String get tuneSetting => 'Ajustar series por músculo';

  @override
  String get tuneSettingHint =>
      'Al acabar una rutina, valoras cada músculo y se ajustan las series';

  @override
  String insightLoad(int pct) {
    return '$pct % más series que tu semana normal. Ojo con la recuperación.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days días sin tocar.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Empujas más de lo que tiras: $a series frente a $b en cuatro semanas.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Tiras más de lo que empujas: $a series frente a $b en cuatro semanas.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: un $pct % más fuerte que el mes pasado.';
  }

  @override
  String recapPull(String month) {
    return 'Sigue tirando para ver tu $month';
  }

  @override
  String get recapRelease => 'Suelta';

  @override
  String recapHi(String name) {
    return 'Hola, $name';
  }

  @override
  String recapReady(String month) {
    return '¿Vemos lo que hiciste en $month?';
  }

  @override
  String get recapGo => 'Vamos';

  @override
  String recapEmpty(String month) {
    return 'Aún no hay entrenos en $month. El primero lo abre todo.';
  }

  @override
  String get recapClose => 'Cerrar';

  @override
  String get recapShare => 'Compartir';

  @override
  String get recapWorkoutsKicker => 'Este mes entrenaste';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'entrenos',
      one: 'entreno',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En $n días distintos',
      one: 'En un solo día',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Tiempo bajo la barra';

  @override
  String recapLongest(String time, String date) {
    return 'Tu sesión más larga: $time, el $date';
  }

  @override
  String get recapVolumeKicker => 'Moviste';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Como levantar $count coches',
      one: 'Como levantar un coche',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Lo que más: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Tu músculo del mes';

  @override
  String get recapRecordsKicker => 'Récords nuevos';

  @override
  String recapNoRecords(int n) {
    return 'Esta vez no hubo récords, pero sumaste $n series.';
  }

  @override
  String get recapHabitKicker => 'Tu momento';

  @override
  String recapHabitStart(String time) {
    return 'Sueles empezar a las $time';
  }

  @override
  String get recapShareKicker => 'Tu mes, listo para compartir';

  @override
  String get recapTickWorkouts => 'Entrenos';

  @override
  String get recapTickTime => 'Tiempo';

  @override
  String get recapTickVolume => 'Carga';

  @override
  String get recapTickRecords => 'Récords';

  @override
  String recapAvg(int n) {
    return '$n min de media por entreno';
  }

  @override
  String get recapLiftKicker => 'Tu ejercicio del mes';

  @override
  String get recapBest => 'Mejor';

  @override
  String get recapTimes => 'Días';

  @override
  String get recapDaysLabel => 'Días';

  @override
  String get recapAvgLabel => 'Media';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$workouts entrenos en $days días';
  }

  @override
  String get recapFavLabel => 'Tu día';

  @override
  String get recapWatermark => 'tu diario de gym, gratis';

  @override
  String get recapTickSteps => 'Pasos';

  @override
  String get recapTickFood => 'Comida';

  @override
  String get recapCardioKicker => 'Cardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos',
      one: 'un entreno',
    );
    return '$minutes min en $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos de cardio',
      one: 'Un entreno de cardio',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Tu favorito: $name';
  }

  @override
  String get recapStepsKicker => 'Caminaste';

  @override
  String get recapStepsWord => 'pasos';

  @override
  String recapStepsAvg(String value) {
    return '$value al día de media';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Tu mejor día: $value, el $date';
  }

  @override
  String get recapFoodKicker => 'En tu plato';

  @override
  String get recapLiftRest => 'Le siguen';

  @override
  String recapSameAs(String month) {
    return 'Igual que en $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$value más que en $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$value menos que en $month';
  }

  @override
  String get recapTickMedals => 'Medallas';

  @override
  String get recapTickSleep => 'Sueño';

  @override
  String get recapMedalsKicker => 'Medallas que ganaste';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Y $n más',
      one: 'Y una más',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Dormiste';

  @override
  String get recapSleepAvg => 'por noche de media';

  @override
  String recapSleepBest(String value, String date) {
    return 'Tu mejor noche: $value, el $date';
  }

  @override
  String get recapCardSummary => 'Resumen';

  @override
  String get recapCardCalendar => 'Calendario';

  @override
  String get recapCardLift => 'Ejercicio';

  @override
  String get recapPeakKicker => 'Tu sesión más dura';

  @override
  String get recapTickPeak => 'Sesión';

  @override
  String get recapFreshKicker => 'Lo probaste por primera vez';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ejercicios nuevos',
      one: 'ejercicio nuevo',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Nuevo';

  @override
  String get recapYearWorkoutsKicker => 'Este año entrenaste';

  @override
  String get recapYearMuscleKicker => 'Tu músculo del año';

  @override
  String get recapYearShareKicker => 'Tu año, listo para compartir';

  @override
  String get recapYearLiftKicker => 'Tu ejercicio del año';

  @override
  String get recapYearFreshKicker => 'Lo probaste por primera vez este año';

  @override
  String get recapYearFoodStarKicker => 'Tu comida del año';

  @override
  String recapBestMonth(String month, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos',
      one: '1 entreno',
    );
    return 'Tu mejor mes: $month, con $_temp0';
  }

  @override
  String recapStreak(int n) {
    return '$n días seguidos, tu racha más larga';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos',
      one: '1 entreno',
    );
    return 'Hace un año: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Este mes se quedó fuera: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'de proteína al día · objetivo $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'En tu plato $n días',
      one: 'En tu plato 1 día',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Proteína · g/día';

  @override
  String get recapFoodGoalDays => 'Objetivo';

  @override
  String get recapFoodWaterLabel => 'Agua/día';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Tu comida del mes';

  @override
  String get onbSpeedTitle => 'Que vaya fluido';

  @override
  String get onbSpeedWhy =>
      'Parece que tu móvil va justo. Si los apagas, todo irá más suave: pruébalos y mira cómo cambia.';

  @override
  String get onbSpeedMotion => 'Animaciones';

  @override
  String get onbSpeedBlurHint => 'Cristal esmerilado detrás de hojas y barras';

  @override
  String get onbSpeedMotionHint => 'Pantallas y hojas que entran deslizándose';

  @override
  String get onbSpeedLater =>
      'Lo cambias cuando quieras en Ajustes › General › Rendimiento.';

  @override
  String get notifSoundSetting => 'Sonidos de notificación';

  @override
  String get notifSoundRowHint => 'Cómo suena cada tipo de aviso';

  @override
  String get notifSoundHint =>
      'Elige un sonido para cada tipo de aviso. Del móvil abre los sonidos de tu teléfono, y en la mayoría puedes añadir ahí tu propia canción.';

  @override
  String get notifSoundTrain => 'Entrenos';

  @override
  String get notifSoundFood => 'Comida, suplementos y ayuno';

  @override
  String get notifSoundOther => 'Fotos y medidas';

  @override
  String get notifSoundNormal => 'Normal';

  @override
  String get notifSoundPhone => 'Del móvil';

  @override
  String get notifSoundSilent => 'Sin sonido';

  @override
  String get notifSoundPhoneHint =>
      'Toca uno para oírlo. Se guarda al momento.';

  @override
  String get notifSoundMore => 'Otro archivo…';

  @override
  String get notifSoundChange => 'Cambiar';

  @override
  String get workoutNoteAdd => 'Nota fija: asiento, agarre, máquina…';

  @override
  String get autoProgressSetting => 'Progresión automática';

  @override
  String get autoProgressRowHint => 'Qué te propone para la próxima vez';

  @override
  String get autoProgressOff => 'Apagada';

  @override
  String get autoProgressWeight => 'Subir peso';

  @override
  String get autoProgressReps => 'Subir repeticiones';

  @override
  String get autoProgressHint =>
      'Al empezar un entreno, GymMane rellena el siguiente paso de cada ejercicio. Con Subir repeticiones sumas una por serie hasta 12; luego sube el peso y vuelves a 8. Cada ejercicio se puede ajustar en su ficha.';

  @override
  String get noteFolders => 'Carpetas';

  @override
  String get noteFolderNew => 'Nueva carpeta';

  @override
  String get noteFolderEdit => 'Editar carpeta';

  @override
  String get noteFolderName => 'Nombre de la carpeta';

  @override
  String get noteFolderLabel => 'Carpeta';

  @override
  String get noteFolderNone => 'Sin carpeta';

  @override
  String get noteFolderDelete => '¿Borrar la carpeta?';

  @override
  String get noteFolderDeleteBody =>
      'Las notas no se borran: se quedan sin carpeta.';

  @override
  String get foodArchivedToast => 'Alimento archivado';

  @override
  String get planArchivedToast => 'Plan archivado';

  @override
  String get suppArchivedToast => 'Suplemento archivado';

  @override
  String get voiceSetting => 'Voz en el entreno';

  @override
  String get voiceSettingHint =>
      'Te dice la siguiente serie y cuenta el final del descanso, con la voz del móvil';

  @override
  String get voiceHello => 'Voz activada';

  @override
  String voiceRest(String time) {
    return 'Descanso de $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Siguiente: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps repeticiones con $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps repeticiones';
  }

  @override
  String get voiceGo => '¡Vamos!';

  @override
  String get deloadSetting => 'Semana de descarga';

  @override
  String get deloadOff => 'Nunca';

  @override
  String deloadEvery(int weeks) {
    return 'Cada $weeks semanas';
  }

  @override
  String get deloadHint =>
      'Cada pocas semanas, una más suave para recuperar: la mitad de series y un 10 % menos de peso. Esa semana no cuenta para la progresión.';

  @override
  String get deloadRowHint => 'Una semana suave cada pocas semanas';

  @override
  String get deloadNow => 'Semana de descarga';

  @override
  String get deloadNowHint => 'Hoy, la mitad de series y un 10 % menos de peso';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Dentro de $weeks semanas',
      one: 'La próxima semana',
      zero: 'Esta semana',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Entrenar normal';

  @override
  String get voiceSheetTitle => 'Así funciona la voz';

  @override
  String get voicePointRest =>
      'Al marcar una serie te dice cuánto descansas y qué toca después.';

  @override
  String get voicePointCount =>
      'Cuenta 3, 2, 1 al final del descanso y te avisa para volver.';

  @override
  String get voicePointPhone =>
      'Usa la voz de tu móvil y suena por encima de la música.';

  @override
  String get voiceTry => 'Probar voz';

  @override
  String get voiceNoEngine => 'Tu móvil no tiene ningún motor de voz activo.';

  @override
  String get voiceNoLang =>
      'Falta la voz de tu idioma. Descárgala en los ajustes de voz del móvil.';

  @override
  String get voiceOpenSettings => 'Ajustes de voz';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      one: '1 segundo',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'y';

  @override
  String get repRecordsTitle => 'Mejor peso por reps';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'cápsulas',
      one: 'cápsula',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'pastillas',
      one: 'pastilla',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'cazos',
      one: 'cazo',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'gotas',
      one: 'gota',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'raciones',
      one: 'ración',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'UI';

  @override
  String get suppLeft => 'Quedan';

  @override
  String get suppLeftHint => 'Opcional';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Quedan para $n días',
      one: 'Queda para 1 día',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Se ha acabado';

  @override
  String get lightSession => 'Sesión ligera';

  @override
  String get lightSessionHint =>
      'Se guarda en tu historial y estadísticas, pero no cambia tus próximos objetivos.';

  @override
  String get lightSessionNote => 'No cuenta para la progresión';

  @override
  String get lightSessionOff => 'Quitar';

  @override
  String get eachSideRepsHint =>
      'Apunta las reps de la izquierda y la derecha por separado. La progresión sigue al lado más flojo.';

  @override
  String get repsLeftCol => 'REPS I';

  @override
  String get repsRightCol => 'REPS D';

  @override
  String get repsLeftTitle => 'REPS IZQUIERDA';

  @override
  String get repsRightTitle => 'REPS DERECHA';

  @override
  String sidesReps(int l, int r) {
    return 'I$l D$r';
  }

  @override
  String get progSchemeTitle => 'Progresión de peso';

  @override
  String get groupMoveUp => 'Subir el grupo';

  @override
  String get groupMoveDown => 'Bajar el grupo';

  @override
  String get mealAiRow => 'Pedir a una IA';

  @override
  String get mealAiRowHint => 'Copia la petición y pega la respuesta';

  @override
  String get mealAiTitle => 'Comidas con IA';

  @override
  String get mealAiSubtitle =>
      'Vale con cualquier IA. La app sigue sin conexión.';

  @override
  String get mealAiStepAsk => 'Pedir';

  @override
  String get mealAiStepPaste => 'Pegar';

  @override
  String get mealAiWholeDay => 'Todo el día';

  @override
  String get mealAiTarget => 'Objetivo';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Hoy te quedan $kcal y $protein g de proteína';
  }

  @override
  String get mealAiStyle => 'Tus gustos';

  @override
  String get mealAiTagProtein => 'Alto en proteína';

  @override
  String get mealAiTagVeggie => 'Vegetariano';

  @override
  String get mealAiTagVegan => 'Vegano';

  @override
  String get mealAiTagNoGluten => 'Sin gluten';

  @override
  String get mealAiTagNoLactose => 'Sin lactosa';

  @override
  String get mealAiTagQuick => 'Rápido';

  @override
  String get mealAiTagNoCook => 'Sin cocinar';

  @override
  String get mealAiTagCheap => 'Barato';

  @override
  String get mealAiNotesHint => 'Tengo en casa… no me gusta… alergias…';

  @override
  String get mealAiOptions => 'Opciones';

  @override
  String get mealAiCopy => 'Copiar petición';

  @override
  String get mealAiCopied => 'Petición copiada';

  @override
  String get mealAiCopiedHint =>
      'Pégala en tu IA y vuelve aquí con la respuesta';

  @override
  String get mealAiShowText => 'Ver la petición';

  @override
  String get mealAiHideText => 'Ocultar la petición';

  @override
  String get mealAiPasteHint => 'Pega aquí la respuesta de la IA';

  @override
  String get mealAiReview => 'Revisar respuesta';

  @override
  String get mealAiUnreadable => 'No he encontrado alimentos en ese texto';

  @override
  String get mealAiUnreadableHint =>
      'Pídele a la IA que envíe solo el JSON, en un bloque de código y con el formato de la petición.';

  @override
  String get mealAiCopyFix => 'Copiar esa frase';

  @override
  String mealAiOption(int n) {
    return 'Opción $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Añadir a $meal';
  }

  @override
  String get mealAiAddDay => 'Añadir a hoy';

  @override
  String get mealAiAddPick => 'Añadir';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos añadidos',
      one: '1 alimento añadido',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Guardar como receta';

  @override
  String get mealAiSavePlan => 'Guardar como plan';

  @override
  String get mealAiRecipeSaved => 'Receta guardada';

  @override
  String get mealAiPlanSaved => 'Plan guardado';

  @override
  String get mealAiFlagEstimated => 'Estimado por la IA';

  @override
  String get mealAiFlagAdjusted => 'Calorías corregidas según los macros';

  @override
  String get mealAiFlagDoubtful => 'No cuadra, revísalo';

  @override
  String get mealAiFlagNoValues => 'Sin valores nutricionales';

  @override
  String get mealAiFlagNoAmount => 'Sin cantidad';

  @override
  String get mealAiTruncated =>
      'La respuesta parece cortada. He guardado los alimentos completos.';

  @override
  String get mealAiAmount => 'Cantidad';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Objetivo $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Activa al menos un alimento';

  @override
  String get cholesterolLabel => 'Colesterol';

  @override
  String get mealAiFlagMatched => 'Igual que un alimento tuyo';

  @override
  String get mealAiNotSame => 'No es el mismo';

  @override
  String get homeOrderRow => 'Orden de las secciones';

  @override
  String get homeOrderHint =>
      'Mantén y arrastra para cambiar el orden de Inicio.';

  @override
  String get homeOrderFolders => 'Accesos';

  @override
  String get equipNew => 'Nuevo';

  @override
  String get equipNewTitle => 'Material nuevo';

  @override
  String get equipNewHint => 'p. ej. Cinturón de lastre';

  @override
  String get homeOrderWeekdays => 'Checks semanales';

  @override
  String get repsMaxTitle => 'Repeticiones hasta';

  @override
  String get repsRangeHint =>
      'Mantén pulsadas las repeticiones para poner un rango como 8-12.';

  @override
  String get repsRangeClear => 'Quitar rango';

  @override
  String get noteLinksLabel => 'ENLACES';

  @override
  String get noteLinkAdd => 'Añadir enlace';

  @override
  String get noteLinkEdit => 'Editar enlace';

  @override
  String get noteLinkNameHint => 'Nombre';

  @override
  String get noteLinkUrlHint => 'Dirección web';

  @override
  String get noteLinkInvalid => 'Esa dirección no parece válida';

  @override
  String get changeRest => 'Descanso entre ejercicios';

  @override
  String get changeRestHint =>
      'Tras la última serie, antes del siguiente ejercicio';

  @override
  String get notifSuppTake => 'Tomado';

  @override
  String get sideRest => 'Descanso entre lados';

  @override
  String get sideRestHint => 'Ejercicios por lados: el primer ✓ cierra un lado';

  @override
  String get gfxCompat => 'Gráficos compatibles';

  @override
  String get gfxCompatHint =>
      'Para móviles donde las letras se ven rotas. El desenfoque se queda, algún efecto se simplifica';

  @override
  String get gfxRestartTitle => '¿Reiniciar GymMane?';

  @override
  String get gfxRestartBody =>
      'Se cierra y se vuelve a abrir para cambiar cómo dibuja la pantalla. No se pierde nada de lo guardado.';

  @override
  String get gfxRestart => 'Reiniciar';

  @override
  String get webSynced => 'Actualizado con cambios de otro dispositivo';

  @override
  String get webSyncedPhone => 'Ya tienes los cambios de tu móvil';

  @override
  String get webWelcomeBlurb =>
      'Todo se queda en tu propio servidor. Sin cuenta, sin nube, sin pagar nada.';

  @override
  String get webOwnServer => 'Tu servidor, tus reglas';

  @override
  String get webOwnServerWhy =>
      'Sin cuentas ni nubes de terceros. Tus datos viven donde tú lo montas.';

  @override
  String get webServerSaved => 'Guardado en tu servidor';

  @override
  String get webServerOffline => 'Sin conexión con tu servidor';

  @override
  String get webServerLocal => 'Guardado en este navegador';

  @override
  String get webServerTitle => 'Tu servidor';

  @override
  String webPhoneLast(String date) {
    return 'Última copia del móvil: $date';
  }

  @override
  String get webPhoneNone => 'Aún no ha llegado ninguna copia del móvil';

  @override
  String get webPhoneScan => 'Traer del móvil';

  @override
  String get webPhoneExport => 'Mandar al móvil';

  @override
  String get webPhoneExportDone =>
      'Lista en la carpeta compartida. Tu móvil la trae al sincronizar';

  @override
  String get webPhoneImported => 'Ya tienes los cambios de tu móvil';

  @override
  String get webPhoneNothing => 'No hay nada nuevo del móvil';

  @override
  String get webPhoneHow =>
      'Activa en el móvil la copia automática en una carpeta que sincronices con Syncthing. El servidor y el móvil se traen solos los cambios del otro, y al juntar nunca se borra nada.';

  @override
  String get webPhoneGuide => 'Cómo montarlo';

  @override
  String get webSignOut => 'Cerrar sesión';

  @override
  String get wearSyncTitle => 'Móvil';

  @override
  String get wearSyncNever => 'Aún sin sincronizar';

  @override
  String wearSyncLast(String when) {
    return 'Sincronizado el $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n entrenos esperando para ir al móvil',
      one: '1 entreno esperando para ir al móvil',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Sincronizar ahora';

  @override
  String get wearSyncHow =>
      'En el móvil, activa Ajustes › Reloj Wear OS y abre GymMane en los dos.';

  @override
  String get routinesOrder => 'Ordenar rutinas';

  @override
  String get routinesOrderHint =>
      'Arrastra para cambiar el orden en que salen.';

  @override
  String get webPhoneOff =>
      'La sincronización con el móvil está apagada en este servidor';

  @override
  String get toolGroupBody => 'Cuerpo';

  @override
  String get toolNameProtein => 'Proteína';

  @override
  String get toolTitleProtein => 'Proteína diaria';

  @override
  String get toolDescProtein => 'Cuánta proteína al día';

  @override
  String get toolHintProtein => 'Gramos al día, repartidos en tus comidas';

  @override
  String get proteinGoalLabel => 'Objetivo';

  @override
  String get proteinExplain =>
      'Sale del rango en el que coinciden casi todos los estudios para gente que entrena: más cuando bajas de peso, para no perder músculo. Pasarte no es malo, solo aporta poco.';

  @override
  String get toolNameWater => 'Agua';

  @override
  String get toolTitleWater => 'Agua diaria';

  @override
  String get toolDescWater => 'Cuánta agua beber al día';

  @override
  String get toolHintWater => 'Litros al día, contando la comida';

  @override
  String get waterTrainingLabel => 'Entreno al día';

  @override
  String get waterExplain =>
      'Unos 35 ml por kilo de peso, más un extra por cada minuto que entrenas. Bebe más los días de calor.';

  @override
  String get autoBackupSync => 'Sincronizar ahora';

  @override
  String get autoBackupMerged =>
      'Ya tienes los cambios de tus otros dispositivos';

  @override
  String get autoBackupShareHint =>
      'Comparte esta carpeta con Syncthing y cada dispositivo trae lo que dejan los otros.';

  @override
  String get autoBackupKeepSync => 'Mantener sincronizados';

  @override
  String get autoBackupKeepSyncHint =>
      'Guarda tras cada cambio y mira la carpeta cada pocos minutos';

  @override
  String get webPhoneFolder => 'Carpeta compartida';

  @override
  String get webPhoneFolderHow =>
      'Se elige al instalar el servidor. Para cambiarla, pon GYMMANE_SYNC en el archivo .env del servidor y reinícialo.';

  @override
  String get webPhoneOffHow =>
      'Para encenderla, quita GYMMANE_SYNC=off del archivo .env del servidor y reinícialo.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n móviles sincronizados',
      one: '1 móvil sincronizado',
      zero: 'Ningún móvil ha sincronizado aún',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'No se pudo leer la carpeta: $error';
  }

  @override
  String get duplicateExercise => 'Duplicar';

  @override
  String exerciseCopyName(String name) {
    return '$name (copia)';
  }

  @override
  String get foodAiRow => 'Rellenar con una IA';

  @override
  String get foodAiRowHint => 'Desde una etiqueta, una captura o un enlace';

  @override
  String get foodAiTitle => 'Alimento con IA';

  @override
  String get foodAiHow =>
      'Copia la petición y pégala en cualquier chatbot junto con una foto de la etiqueta, una captura del producto o un enlace. Luego pega aquí su respuesta.';

  @override
  String get foodAiCheck =>
      'El formulario se rellena solo. Revisa los valores con la etiqueta antes de guardar.';

  @override
  String get foodAiFill => 'Rellenar el alimento';

  @override
  String get foodAiFilled => 'Alimento rellenado';

  @override
  String get foodAiFilledHint => 'Revisa los valores antes de guardar';

  @override
  String get fastAdd => 'Añadir un ayuno pasado';

  @override
  String get fastAddTitle => 'Añadir ayuno';

  @override
  String get fastEditTitle => 'Editar ayuno';

  @override
  String get fastStartRow => 'Inicio';

  @override
  String get fastEndRow => 'Fin';

  @override
  String get fastEndedAt => '¿Cuándo lo terminaste?';

  @override
  String fastLasted(String time) {
    return 'Duró $time';
  }

  @override
  String get fastErrFuture => 'El fin no puede ser más tarde que ahora';

  @override
  String get fastErrOrder => 'El fin tiene que ir después del inicio';

  @override
  String get fastErrShort => 'Un ayuno dura al menos 10 minutos';

  @override
  String get fastErrOverlap => 'Se solapa con otro ayuno';

  @override
  String get fastSaved => 'Ayuno guardado';

  @override
  String get fastAdjust => 'Ajustar';

  @override
  String get keepCounting => 'Seguir contando';

  @override
  String get keepCountingHint =>
      'Suena al llegar a tu tiempo y sigue hasta que lo pares';

  @override
  String get holdOvertime => 'Tiempo extra';

  @override
  String get pairSetting => 'Par de mancuernas';

  @override
  String get pairSettingHint =>
      'Apunta el peso de una. El volumen cuenta las dos.';

  @override
  String get helpCommon => 'Preguntas frecuentes';

  @override
  String get helpQuestions => 'Preguntas';

  @override
  String get helpNoResults =>
      'No hay nada con ese nombre. Prueba con otra palabra';

  @override
  String get helpLbQ => '¿Puedo usar lb solo en un ejercicio?';

  @override
  String helpLbA(String option) {
    return 'Sí. En el entreno, abre el menú ⋯ del ejercicio y elige «$option».';
  }

  @override
  String get helpSupersetQ => '¿Cómo hago una superserie?';

  @override
  String get helpSupersetA =>
      'En el editor de la rutina, toca el eslabón entre dos ejercicios para encadenarlos.';

  @override
  String get helpRangeQ => '¿Cómo pongo un rango de repeticiones, como 8-12?';

  @override
  String get helpRangeA =>
      'En el editor de la rutina, mantén pulsadas las repeticiones.';

  @override
  String get helpRestQ => '¿Puede cada ejercicio tener su propio descanso?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Sí: abre el ejercicio › $settings › $rest. El descanso general está en Ajustes › $section.';
  }

  @override
  String get helpSidesQ => '¿Cómo apunto izquierda y derecha por separado?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Abre el ejercicio › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Mancuernas: ¿apunto el peso de una o de las dos?';

  @override
  String helpPairA(String pair) {
    return 'El de una. Activa «$pair» en los ajustes del ejercicio y el volumen cuenta las dos.';
  }

  @override
  String get helpKeepQ =>
      '¿Puede una serie por tiempo seguir después de llegar?';

  @override
  String helpKeepA(String keep) {
    return 'Sí: activa «$keep» en los ajustes del ejercicio. Suena al llegar a tu tiempo y sigue hasta que lo pares.';
  }

  @override
  String get helpDayOffQ =>
      '¿Cómo marco un día de descanso, enfermo o de viaje?';

  @override
  String get helpDayOffA =>
      'En Inicio, mantén pulsado el día en tu semana. La racha y el aviso lo respetan.';

  @override
  String get helpImportQ =>
      '¿Puedo traer mis entrenos de Hevy, Strong u otra app?';

  @override
  String helpImportA(String section, String row) {
    return 'Sí: Ajustes › $section › $row. También lee FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur y Lyfta.';
  }

  @override
  String get helpPhoneQ => '¿Cómo paso mis datos a otro móvil?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Exporta una copia en Ajustes › $section y ábrela en el móvil nuevo con «$import».';
  }

  @override
  String get helpSlowQ => 'La app va lenta en mi móvil';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Ajustes › $section › $perf › $lite. Quita el desenfoque, que es lo que más pesa.';
  }

  @override
  String get helpStreakQ => '¿Por qué se ha roto mi racha?';

  @override
  String helpStreakA(String section, String row) {
    return 'Con un plan semanal, un día planeado sin entreno la rompe. Marca el día como libre con una pulsación larga en Inicio, o activa Ajustes › $section › $row para que solo cuente tu objetivo semanal.';
  }

  @override
  String get helpPlatesQ => '¿Cuántos discos pongo en la barra?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Usa «$tool» en Herramientas. Los discos y la barra de tu gimnasio se configuran en «$places».';
  }

  @override
  String get helpRaceQ => '¿Cómo me comparo con mi último entreno?';

  @override
  String helpRaceA(String race) {
    return 'En el entreno, toca la píldora de arriba: «$race».';
  }

  @override
  String get helpFastQ => 'Se me olvidó terminar el ayuno';

  @override
  String helpFastA(String adjust) {
    return 'Termínalo y toca «$adjust» en el aviso, o toca el ayuno en la hoja de ayuno para cambiar las horas.';
  }

  @override
  String get helpGo => 'Llévame';

  @override
  String get helpHomeOrderQ => '¿Puedo cambiar el orden de Inicio?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Sí: Ajustes › $section › «$row». Mantén y arrastra las secciones, o apaga las que no uses.';
  }

  @override
  String get helpCustomQ => '¿Puedo crear mi propio ejercicio?';

  @override
  String helpCustomA(String button) {
    return 'Sí: en Ejercicios, toca «$button». Le pones nombre, músculos y material, y funciona como cualquier otro.';
  }

  @override
  String get helpWarmupQ => '¿La app me puede poner series de calentamiento?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Sí: abre el ejercicio › $settings › «$warm». Para calcularlas a mano, usa «$tool» en Herramientas.';
  }

  @override
  String get helpPassQ => '¿Puedo llevar el carnet del gimnasio en la app?';

  @override
  String helpPassA(String row, String section) {
    return 'Sí: «$row» en Ajustes › $section. Enseña el código de barras o el QR para pasarlo en la entrada.';
  }

  @override
  String get helpStepsQ => '¿Por qué no me salen los pasos?';

  @override
  String helpStepsA(String row, String section) {
    return 'Los pasos se leen de Health Connect, que viene con Android 14 o superior. En móviles más antiguos no está. Si lo tienes, activa «$row» en Ajustes › $section.';
  }

  @override
  String get helpNfcQ => '¿Puedo empezar el entreno acercando el móvil?';

  @override
  String helpNfcA(String row, String section) {
    return 'Sí, con una pegatina NFC: «$row» en Ajustes › $section. Pégala en el gimnasio y al acercar el móvil se abre el entreno de hoy.';
  }

  @override
  String get helpCleanQ => '¿Cómo dejo la pantalla de Nutrición más limpia?';

  @override
  String helpCleanA(String button) {
    return 'En Nutrición, toca el botón de los controles de arriba («$button») y apaga lo que no sigas.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'También trabajan $muscles';
  }

  @override
  String get wearSyncAllow => 'Permitir Bluetooth';

  @override
  String get wearSyncSearching => 'Buscando el móvil…';

  @override
  String get wearSyncNotFound => 'No se encontró el móvil';

  @override
  String get wearSyncBluetoothOff => 'El Bluetooth está apagado';

  @override
  String get watchRow => 'Reloj Wear OS';

  @override
  String get watchTitle => 'Reloj Wear OS';

  @override
  String get watchSubtitle =>
      'Tus rutinas en la muñeca y tus entrenos de vuelta en el móvil';

  @override
  String get watchPoint1 => 'Instala GymMane en el reloj';

  @override
  String get watchPoint1Body =>
      'Es la misma app del móvil. Toca para ver la guía de instalación.';

  @override
  String get watchPoint2 => 'Abre GymMane en los dos';

  @override
  String get watchPoint2Body =>
      'Se sincronizan solos por el Bluetooth que ya une el móvil y el reloj. Sin Internet.';

  @override
  String get watchPoint3 => 'Entrena con el reloj';

  @override
  String get watchPoint3Body =>
      'Lo que hagas en el reloj llega al móvil la próxima vez que estén abiertos los dos.';

  @override
  String get watchUse => 'Sincronizar con el reloj';

  @override
  String get watchUseHint =>
      'Solo si tienes reloj. Pide permiso para usar el Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Activar Bluetooth';

  @override
  String get watchSyncNow => 'Sincronizar ahora';

  @override
  String get watchSearching => 'Buscando el reloj…';

  @override
  String get watchSearchingHint =>
      'Abre GymMane en el reloj si aún no lo está.';

  @override
  String get watchBluetoothOff => 'El Bluetooth está apagado.';

  @override
  String get watchNotFound =>
      'No se encontró el reloj. Abre GymMane en él y vuelve a probar.';

  @override
  String get watchNever => 'Aún no se ha sincronizado.';

  @override
  String watchLast(String when) {
    return 'Sincronizado el $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Sincronizado con $name el $when.';
  }

  @override
  String get watchTip =>
      'Beta: aún no se ha probado en todos los relojes. Si falla, cuéntalo en GitHub.';

  @override
  String get mineralsTracker => 'Hierro y potasio';

  @override
  String get ironLabel => 'Hierro';

  @override
  String get potassiumLabel => 'Potasio';

  @override
  String mineralsCoverage(int known, int total) {
    return '$known de $total alimentos de hoy traen hierro y potasio';
  }

  @override
  String get mineralsHint =>
      'Pocos alimentos de la lista traen hierro y potasio, así que el total solo cuenta los que sí. Añádelos en tus alimentos o con la IA.';

  @override
  String get qsRow => 'Accesos en el panel';

  @override
  String get qsRowHint =>
      'El entreno de hoy o tu pase del gimnasio, desde el panel de arriba';

  @override
  String get qsTitle => 'Accesos en el panel';

  @override
  String get qsSubtitle =>
      'Baja el panel de ajustes rápidos y entra de un toque, sin buscar la app';

  @override
  String get qsToday => 'Entreno de hoy';

  @override
  String get qsTodayHint => 'Como la pegatina NFC: abre lo que toca hoy';

  @override
  String get qsPass => 'Pase del gimnasio';

  @override
  String qsPassHint(String name) {
    return 'Abre $name para pasarla por el lector';
  }

  @override
  String get qsPassNone => 'Primero añade tu pase del gimnasio';

  @override
  String get qsRest => 'Descanso';

  @override
  String get qsAdd => 'Añadir';

  @override
  String get qsAdded => 'Añadido';

  @override
  String get qsManual =>
      'Baja el panel de ajustes rápidos, toca el lápiz y arrastra el acceso de GymMane a los tuyos.';

  @override
  String get qsPassUse => 'Abrir desde el panel';

  @override
  String get qsPassUseHint =>
      'El acceso del panel de ajustes rápidos abre este pase';

  @override
  String get measureAbdomen => 'Abdomen';

  @override
  String get bfNeckBelow => 'Cuello (bajo la nuez)';

  @override
  String get bfAbdomen => 'Abdomen (a la altura del ombligo)';

  @override
  String get bfWaistNarrow => 'Cintura (parte más estrecha)';

  @override
  String get bfHipWide => 'Cadera (parte más ancha)';

  @override
  String get measureBp => 'Tensión arterial';

  @override
  String get measureLeft => 'Izquierda';

  @override
  String get measureRight => 'Derecha';

  @override
  String get measureLeftShort => 'Izq.';

  @override
  String get measureRightShort => 'Der.';

  @override
  String get measureOneValue => 'Un valor';

  @override
  String get measureNoteHint => 'Nota (opcional)';

  @override
  String get bpHigh => 'Alta';

  @override
  String get bpLow => 'Baja';

  @override
  String get bpPulse => 'Pulso';

  @override
  String get bpPulseAdd => '+ Pulso';

  @override
  String get autoHold => 'Encadenar series por tiempo';

  @override
  String get autoHoldHint =>
      'Tras el descanso, la siguiente serie por tiempo empieza sola';

  @override
  String get recoveryTitle => 'Recuperación';

  @override
  String get recoverySettingHint =>
      'Sauna, frío y respiración, aparte de tu entreno';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Frío';

  @override
  String get recoveryKindContrast => 'Contraste';

  @override
  String get recoveryKindBreath => 'Respiración';

  @override
  String get recoveryDescSauna => 'Tiempo, calor y rondas';

  @override
  String get recoveryDescCold => 'Baño de hielo o ducha fría';

  @override
  String get recoveryDescContrast => 'Calor y frío, ronda tras ronda';

  @override
  String get recoveryDescBreath => 'Guiada, para bajar el ritmo';

  @override
  String get recoveryThisWeek => 'Esta semana';

  @override
  String get recoveryHeat => 'Calor';

  @override
  String get recoveryCold => 'Frío';

  @override
  String get recoveryLog => 'Registrar';

  @override
  String get recoveryRecent => 'Últimas';

  @override
  String get recoveryEmpty =>
      'Aún nada. Apunta una sauna, un baño frío o unos minutos de respiración: queda aparte de tus entrenos.';

  @override
  String get recoveryMinutes => 'Minutos';

  @override
  String get recoveryTemp => 'Temperatura';

  @override
  String get recoveryRounds => 'Rondas';

  @override
  String get recoveryAdd => 'Añadir';

  @override
  String get recoveryNoteHint => '¿Qué tal? (opcional)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'Cronometrar';

  @override
  String get recoveryTimerStop => 'Parar';

  @override
  String get recoveryDeleteTitle => '¿Borrar este registro?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rondas',
      one: '1 ronda',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min min esta semana';
  }

  @override
  String get breathIn => 'Inspira';

  @override
  String get breathHold => 'Aguanta';

  @override
  String get breathOut => 'Suelta';

  @override
  String get breathRest => 'Pausa';

  @override
  String get breathBox => 'Caja';

  @override
  String get breathRelax => 'Relajante';

  @override
  String get breathEven => 'Coherente';

  @override
  String get breathStart => 'Empezar';

  @override
  String get breathAgain => 'Otra vez';

  @override
  String get breathDone => 'Hecho';

  @override
  String get mealAiNoData => 'La IA contestó con texto, sin datos';

  @override
  String get mealAiNoDataHint =>
      'Vuelve a pegar la petición entera. Algunas IA se niegan si no ven la foto o la comida no está clara: descríbela en una frase.';

  @override
  String get mealAiCutOff => 'La respuesta llegó cortada';

  @override
  String get mealAiCutOffHint =>
      'Pídele que envíe el resto o que conteste con menos alimentos.';

  @override
  String get recoveryGoal => 'Meta';

  @override
  String get recoveryRest => 'Descanso';

  @override
  String get recoveryStart => 'Empezar temporizador';

  @override
  String get recoveryJustLog => 'Apuntar sin temporizador';

  @override
  String get recoveryWhen => 'Cuándo';

  @override
  String get recoveryWhenHelp => '¿Cuándo fue la sesión?';

  @override
  String get recoveryErrFuture => 'Esa hora aún no ha llegado';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Ronda $n de $total';
  }

  @override
  String get recoveryPause => 'Pausa';

  @override
  String get recoveryResume => 'Seguir';

  @override
  String get recoveryNext => 'Siguiente';

  @override
  String get recoveryFinish => 'Terminar';

  @override
  String get recoveryOvertime => 'De más';

  @override
  String get recoveryFeel => '¿Qué tal te sentó?';

  @override
  String get recoveryFeelLow => 'Peor';

  @override
  String get recoveryFeelHigh => 'Mejor';

  @override
  String get recoveryGoalHeat => 'Meta de calor (minutos a la semana)';

  @override
  String get recoveryGoalCold => 'Meta de frío (minutos a la semana)';

  @override
  String recoveryOfGoal(int min) {
    return 'de $min min esta semana';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Frío más largo: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Retención más larga: $time';
  }

  @override
  String get recoveryReadyAll => 'Listo para lo que quieras';

  @override
  String get recoveryReadyMost => 'Listo para casi todo';

  @override
  String get recoveryReadyEasy => 'Hoy, mejor suave';

  @override
  String recoveryGoalDone(int done, int goal) {
    return '$done de $goal min';
  }

  @override
  String get recoveryCalm => 'Baja el ritmo';

  @override
  String get recoveryMobility => 'Movilidad y estiramientos';

  @override
  String get recoveryMobilityHint => 'Abre los estiramientos del catálogo';

  @override
  String get recoveryTipTitle => 'Antes de empezar';

  @override
  String get recoveryTipBody =>
      'Bebe agua, sal si te mareas y nunca hagas frío intenso a solas. Si tienes algún problema de corazón o de tensión, pregunta antes a tu médico.';

  @override
  String get recoveryTipOk => 'Entendido';

  @override
  String get breathRetention => 'Retención';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths respiraciones hondas, luego suelta el aire y aguanta lo que te resulte cómodo. $rounds rondas.';
  }

  @override
  String get breathRetentionSafe =>
      'Sentado o tumbado, nunca en el agua ni conduciendo.';

  @override
  String get breathFast => 'Respira hondo';

  @override
  String get breathHoldOut => 'Suelta el aire y aguanta';

  @override
  String get breathRelease => 'Respirar';

  @override
  String get breathRecover => 'Inspira y aguanta';

  @override
  String get bodyLoadSetting => 'Contar tu peso corporal';

  @override
  String get bodyLoadSettingHint =>
      'El volumen usa tu peso de ese día más el lastre (menos la ayuda en los asistidos). Los récords siguen con el lastre.';

  @override
  String get lengthUnitsLabel => 'Medidas del cuerpo';

  @override
  String get workoutFullView => 'Ver completo';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Bloque $n de $total';
  }

  @override
  String get routineAddAgain => 'Añadir otra vez';

  @override
  String get routineAddAgainHint =>
      'Para hacerlo otra vez más tarde en este entreno, con sus propias series';

  @override
  String get routineAddedAgain => 'Añadido otra vez al final';

  @override
  String get routineAddedAgainHint => 'Arrástralo a donde lo hagas';

  @override
  String get restGlowSetting => 'Luz al acabar el descanso';

  @override
  String get restGlowHint =>
      'Los bordes de la pantalla se iluminan al acabar el descanso, para verlo aunque no oigas el pitido';

  @override
  String bodyweightRatio(String x) {
    return 'Tu 1RM estimado es $x veces tu peso';
  }

  @override
  String get healthAddReading => 'Añadir una lectura';

  @override
  String get healthFromYours =>
      'De Health Connect y tus lecturas · últimos 30 días';

  @override
  String get reportKindSummary => 'Resumen';

  @override
  String get reportKindSummaryHint =>
      'El periodo de un vistazo: totales, récords y medias';

  @override
  String get reportKindTraining => 'Entrenamiento';

  @override
  String get reportKindTrainingHint =>
      'Para tu entrenador: cada entreno con sus series, RPE y notas';

  @override
  String get reportKindNutrition => 'Nutrición';

  @override
  String get reportKindNutritionHint =>
      'Para tu nutricionista: objetivos, totales por día y cada comida';

  @override
  String get reportKindFull => 'Todo';

  @override
  String get reportKindFullHint =>
      'Entreno, nutrición, cuerpo y salud, día a día';

  @override
  String get reportKindFullNoFoodHint => 'Entreno, cuerpo y salud, día a día';

  @override
  String get reportKickerTraining => 'INFORME DE ENTRENAMIENTO DETALLADO';

  @override
  String get reportKickerNutrition => 'INFORME DE NUTRICIÓN';

  @override
  String get reportKickerFull => 'INFORME COMPLETO';

  @override
  String get reportWorkoutLog => 'Registro de entrenos';

  @override
  String get reportFoodLog => 'Registro de comidas';

  @override
  String get reportDayByDay => 'Día a día';

  @override
  String get reportGoalsLabel => 'Objetivo diario';

  @override
  String get reportGoalsRest => 'Objetivo en días de descanso';

  @override
  String get reportKcalOnTarget =>
      'Días a menos del 10 % del objetivo de calorías';

  @override
  String get reportProteinMet => 'Días que llegan a la proteína';

  @override
  String get reportDailyTotals => 'Totales por día';

  @override
  String get reportDateCol => 'FECHA';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n lecturas',
      one: '1 lectura',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Salud · media diaria';

  @override
  String get reportBodyHealth => 'Cuerpo y salud';

  @override
  String get reportCopyMarkdown => 'Copiar en Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Los informes detallados abarcan hasta $n días, hasta el último día que elegiste.';
  }

  @override
  String get nutritionCopyDay => 'Copiar el día';

  @override
  String get nutritionCopyFood => 'Solo la comida';

  @override
  String get nutritionCopyFoodHint => 'Comidas, alimentos, calorías y macros';

  @override
  String get nutritionCopyAll => 'Todo el día';

  @override
  String get nutritionCopyAllHint =>
      'También el entreno, el peso y tus datos de salud';

  @override
  String get routineGroupHint =>
      'Un grupo es una carpeta para ordenar tus rutinas. Los ejercicios siguen en la rutina.';

  @override
  String get ramadanSuhoor => 'Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanMode => 'Modo Ramadán';

  @override
  String get ramadanModeHint =>
      'Ayuno del suhoor al iftar cada día, con tus ayunos y los días por recuperar. El desayuno y la cena pasan a llamarse Suhoor e Iftar.';

  @override
  String get ramadanTimesHint =>
      'Pon las horas de tu ciudad y ajústalas cada pocos días.';

  @override
  String ramadanDay(int n) {
    return 'Ramadán · día $n';
  }

  @override
  String get ramadanUntilIftar => 'Hasta el iftar';

  @override
  String get ramadanEatWindow => 'Puedes comer';

  @override
  String ramadanIftarAt(String time) {
    return 'Iftar a las $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Suhoor hasta las $time';
  }

  @override
  String get ramadanSkippedToday => 'Hoy no ayunas';

  @override
  String get ramadanSkippedHint => 'Cuenta como día por recuperar';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ayunos',
      one: '1 ayuno',
    );
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n por recuperar';
  }

  @override
  String get ramadanSkip => 'Hoy no ayuno';

  @override
  String get ramadanSkipUndo => 'Hoy sí ayuno';

  @override
  String get ramadanRestart => 'Empezar un Ramadán nuevo';

  @override
  String get ramadanRestartBody =>
      'Tus ayunos y los días por recuperar vuelven a cero.';

  @override
  String get trendFullView => 'Ver en grande';

  @override
  String get trendTop => 'Peso máximo';

  @override
  String get trendTopAssisted => 'Menos asistencia';

  @override
  String get trendReps => 'Más reps';

  @override
  String get trendVolume => 'Volumen';

  @override
  String get trendTotalReps => 'Reps totales';

  @override
  String get trendSlope => 'Tendencia';

  @override
  String get trendFlat => 'Estable';

  @override
  String trendUpMonth(String v) {
    return 'Sube unos $v al mes';
  }

  @override
  String trendDownMonth(String v) {
    return 'Baja unos $v al mes';
  }

  @override
  String trendUpWeek(String v) {
    return 'Sube unos $v a la semana';
  }

  @override
  String trendDownWeek(String v) {
    return 'Baja unos $v a la semana';
  }

  @override
  String get trendFlatLine => 'Estable en este periodo';

  @override
  String trendPerMonth(String v) {
    return '$v/mes';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/sem';
  }

  @override
  String get trendLineHint =>
      'La línea discontinua es tu tendencia. Desliza el dedo por la gráfica para ver cada día.';

  @override
  String get trendNeedMore =>
      'Apúntalo un par de veces más en este periodo para ver la tendencia.';

  @override
  String get muscleGoalsHint =>
      'Cuántas series efectivas quieres de cada músculo. Elige un nivel para todos y ajusta el músculo que quieras.';

  @override
  String get muscleGoalsAll => 'Todos los músculos';

  @override
  String get muscleLevelKeep => 'Mantener';

  @override
  String get muscleLevelLight => 'Suave';

  @override
  String get muscleLevelStandard => 'Normal';

  @override
  String get muscleLevelHigh => 'Alto';

  @override
  String get muscleLevelMax => 'Muy alto';

  @override
  String get muscleGoalsWeek => 'Por semana';

  @override
  String get muscleGoalsMonth => 'Por mes';

  @override
  String get muscleGoalOff => 'No lo entreno';

  @override
  String get muscleGoalReset => 'Como todos';

  @override
  String get muscleGoalsEdit => 'Metas';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done de $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n de $total músculos en su meta';
  }

  @override
  String get addMusclesWidget => 'Añadir widget de series por músculo';

  @override
  String get widgetHintMuscles =>
      'Tus series de la semana por músculo, en lista';

  @override
  String get bodyShareSetting => 'Parte del peso corporal';

  @override
  String get bodyShareHint =>
      'Cuánto de tu peso mueves. Las flexiones, un 65 %; dominadas y sentadillas, el 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Propio · toca para volver al $percent %';
  }

  @override
  String get recoveryAdjust => 'Ajustar';

  @override
  String get recoverySpeedTitle => 'Tu recuperación';

  @override
  String get recoverySpeedHint =>
      'Si el mapa da un músculo por listo y aún tienes agujetas, elige Lenta.';

  @override
  String get recoverySpeedLabel => 'Lo rápido que te recuperas';

  @override
  String get recoverySpeedFast => 'Rápida';

  @override
  String get recoverySpeedNormal => 'Normal';

  @override
  String get recoverySpeedSlow => 'Lenta';

  @override
  String get recoveryHowItWorks =>
      'Cuenta cada serie con sus repeticiones, lo pesada que fue para ti (comparada con tu mejor marca en ese ejercicio) y el esfuerzo que anotas: una serie al fallo cansa más que una con 3 en reserva, y una sesión larga tarda más en pasarse.';

  @override
  String get trendChange => 'Cambio en el periodo';

  @override
  String get trendCount => 'Registros';

  @override
  String get trendLow => 'Mínimo';

  @override
  String get dayTapHint => 'Toca un ejercicio o el tiempo para corregirlo.';

  @override
  String get forgotEndTitle => '¿Se te olvidó terminar?';

  @override
  String forgotEndBody(String time) {
    return 'Tu última serie fue a las $time. Si paraste ahí, acaba el entreno a esa hora para que la duración sea real.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Acabar a las $time';
  }

  @override
  String get suppProgressTitle => 'Racha de suplementos';

  @override
  String get suppProgressAll => 'Todos los suplementos';

  @override
  String get suppStreakNow => 'Racha';

  @override
  String get suppStreakBest => 'Mejor racha';

  @override
  String get suppThisMonth => 'Este mes';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'Todo tomado';

  @override
  String get suppLegendSome => 'A medias';

  @override
  String get suppLegendNone => 'Sin tomar';

  @override
  String get suppEachOne => 'Cada uno, últimos 30 días';

  @override
  String get suppSince => 'Lo tomas desde';

  @override
  String get suppTotalTakes => 'Veces tomado';

  @override
  String get suppLast30 => 'Últimos 30 días';

  @override
  String get suppNotDueYet => 'Aún no tocaba';

  @override
  String get scanRow => 'Escanear un código de barras';

  @override
  String get scanRowHint => 'Con GymMane Scanner';

  @override
  String get scannerTitle => 'GymMane Scanner';

  @override
  String get scannerKicker => 'App de la comunidad · no es parte de GymMane';

  @override
  String get scannerBody =>
      'Escaneas el código y te manda el alimento listo para revisar.';

  @override
  String get scannerBody2 =>
      'Busca los productos en Internet, por eso va en su propia app.';

  @override
  String get scannerGet => 'Descargar GymMane Scanner';

  @override
  String get routeDistanceCaps => 'DISTANCIA';

  @override
  String get routeSplits => 'Parciales';

  @override
  String get routePaceCaps => 'RITMO';

  @override
  String get routeLabel => 'Ruta';

  @override
  String get routeMoving => 'Tiempo en movimiento';

  @override
  String get routeClimb => 'Desnivel';

  @override
  String get routeHeart => 'Pulso medio';

  @override
  String get routeSpeed => 'Velocidad media';

  @override
  String get routeEnergy => 'Calorías';

  @override
  String get routeBpm => 'ppm';

  @override
  String get routeLook => 'Estilo de la ruta';

  @override
  String get routeLookNormal => 'Normal';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'Color de la línea';

  @override
  String get importRoute => 'Importar ruta';

  @override
  String get importRouteHint => 'GPX o FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'Ese archivo no trae ninguna ruta';

  @override
  String get routeAlreadyHere => 'Esas rutas ya estaban';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutas añadidas',
      one: 'Ruta añadida',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'Añadir la ruta';

  @override
  String get routeAddHint => 'GPX o FIT de tu reloj, Strava o Komoot';

  @override
  String get useRuler => 'Usar la regla';

  @override
  String get aiSetting => 'Funciones con IA';

  @override
  String get importPasteHintNoAi =>
      'Pega aquí una rutina: una compartida desde GymMane, JSON o CSV.';

  @override
  String get momentAddNote => 'Añadir nota';

  @override
  String get momentNoteTitle => 'Nota de la foto';

  @override
  String get momentNoteHint => 'Bombeo, luz, hora del día…';

  @override
  String get saveChangesPickBody =>
      'Elige qué cambios guardar. La próxima vez que empieces la rutina, los tendrá.';

  @override
  String get stretchStartNow => 'Empezar ahora';

  @override
  String get stretchStartHint =>
      'Un entreno solo con este estiramiento, para registrarlo';

  @override
  String get stretchAddToSession => 'Añadir al entreno';

  @override
  String get stretchAddHint => 'Se suma al entreno que tienes abierto';

  @override
  String get hevyPasteRow => 'Pegar un entreno de Hevy';

  @override
  String get hevyPasteHint =>
      'En Hevy, comparte el entreno como texto, cópialo y pégalo aquí. Los ejercicios se buscan en la biblioteca por su nombre.';

  @override
  String get hevyPasteNothing => 'Todavía no hay series en este texto.';

  @override
  String get hevyImport => 'Añadir al historial';

  @override
  String get routesBeta => 'Rutas';

  @override
  String get routesBetaHint =>
      'Carreras, bici y rutas desde archivos GPX o FIT';

  @override
  String get routesEmpty =>
      'Importa una carrera, salida en bici o ruta de Strava, Garmin, Komoot o tu reloj (GPX o FIT) y aparecerá aquí con su mapa, parciales y marcas.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutas',
      one: '1 ruta',
    );
    return '$_temp0 este mes · $distance';
  }

  @override
  String get routeBestsCaps => 'MARCAS';

  @override
  String get routeRecord => 'Récord';

  @override
  String get routeLongest => 'Más larga';

  @override
  String routeYourBest(String time) {
    return 'Tu mejor: $time';
  }

  @override
  String get widgetGlassIos => 'Widgets de cristal';

  @override
  String get widgetGlassIosHint => 'Cómo verlos con el cristal del iPhone';

  @override
  String get widgetGlassIosBody => 'Dejan ver tu fondo de pantalla';

  @override
  String get widgetGlassIosStep1 =>
      'Mantén pulsada la pantalla de inicio, toca Editar y luego Personalizar';

  @override
  String get widgetGlassIosStep2 => 'Elige Transparente';

  @override
  String get widgetGlassIosNote =>
      'Lo activa el iPhone, no la app, y también cambia los iconos. Hace falta iOS 26.';

  @override
  String get widgetGlassSetting => 'Fondo translúcido';

  @override
  String get widgetGlassHint =>
      'Deja ver el fondo de pantalla detrás de los widgets. En Samsung con One UI 7 o posterior se ve desenfocado.';

  @override
  String get widgetOpacity => 'Opacidad';

  @override
  String get saveToMyFoods => 'Guardar en Mis alimentos';

  @override
  String get savedToMyFoods => 'Guardado en Mis alimentos';

  @override
  String get feelTitle => '¿Qué tal fue?';

  @override
  String get feelStars => 'Valoración';

  @override
  String get feelStrain => 'Agotamiento';

  @override
  String get strainLevel1 => 'Suave';

  @override
  String get strainLevel2 => 'Cómodo';

  @override
  String get strainLevel3 => 'Exigente';

  @override
  String get strainLevel4 => 'Duro';

  @override
  String get strainLevel5 => 'Al límite';

  @override
  String get stickerAdd => 'Añadir otra';

  @override
  String get inYourRoutines => 'En tus rutinas';

  @override
  String get progEffortCap => 'Tope de esfuerzo';

  @override
  String nextTough(String cap) {
    return 'mismo peso: la última vez pasaste de $cap';
  }

  @override
  String get colorPickTitle => 'Tu color';

  @override
  String get colorPickUse => 'Usar este color';

  @override
  String get tplCalisPush =>
      'Progresión de 5 niveles desde flexiones negativas hasta flexiones a un brazo';

  @override
  String get tplCalisPull =>
      'Calentamiento y 5 niveles desde remos y cuelgues hasta dominadas estrictas';

  @override
  String get tplCalisSquat =>
      'Calentamiento y 5 niveles desde sentadillas profundas hasta sentadilla pistol';

  @override
  String get holdToFinish => 'Mantén para terminar';

  @override
  String get arrangeAction => 'Ordenar';

  @override
  String get arrangeTitle => 'Ordenar esta rutina';

  @override
  String get arrangeSpread => 'Repartir los músculos';

  @override
  String get arrangeSpreadHint =>
      'Cambia el orden para no repetir el mismo músculo seguido';

  @override
  String get arrangePair => 'Crear superseries';

  @override
  String get arrangePairHint =>
      'Une ejercicios seguidos que no comparten músculo';

  @override
  String get arrangeSpreadDone => 'Rutina reordenada';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n superseries creadas',
      one: '1 superserie creada',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'Ya estaba bien ordenada';

  @override
  String get wearHeartLive => 'Pulso durante el entreno';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n lecturas',
      one: '1 lectura',
      zero: 'Sin lecturas',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'Normal';

  @override
  String get bpElevated => 'Elevada';

  @override
  String get bpStage1 => 'Alta · grado 1';

  @override
  String get bpStage2 => 'Alta · grado 2';

  @override
  String get bpCrisis => 'Muy alta';

  @override
  String get bpInNormal => 'Lecturas normales';

  @override
  String bpShare(int a, int b) {
    return '$a de $b';
  }

  @override
  String get bpAvgPulse => 'Pulso medio';

  @override
  String get bpGuide =>
      'Las categorías siguen la guía de la AHA: normal es menos de 120/80.';

  @override
  String get bpEmpty =>
      'Anota tu tensión y la verás aquí: la última lectura, cómo cambia y cada medida.';

  @override
  String get bpDeleteTitle => '¿Borrar esta lectura?';

  @override
  String get historyAsRoutine => 'Guardar como rutina';

  @override
  String get historyAllWarmup => 'Marcar todo como calentamiento';

  @override
  String get historyUnmarkWarmup => 'Quitar calentamiento';

  @override
  String get openExerciseSettings => 'Ajustes del ejercicio';

  @override
  String get suppOrderTitle => 'Ordenar suplementos';

  @override
  String get suppOrderHint => 'Arrástralos en el orden en que los tomas.';

  @override
  String get suppOrderByTime => 'Ordenar por hora';

  @override
  String suppHistoryTitle(String date) {
    return '¿Tomado cada día desde el $date?';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Marca los $count días que le tocaban, para que tus estadísticas empiecen con tu historial.',
      one: 'Marca el día que le tocaba, para que tus estadísticas empiecen con tu historial.',
    );
    return '$_temp0 Luego puedes desmarcar cualquier día.';
  }

  @override
  String get suppHistoryYes => 'Marcarlos';

  @override
  String get suppHistoryNo => 'Empezar de cero';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días marcados',
      one: '1 día marcado',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'Guardar tus comidas';

  @override
  String get hcFoodWriteHint =>
      'Cada comida que apuntas va a Health Connect con sus calorías y nutrientes, para que otras apps también la cuenten. Manda también los últimos 30 días.';

  @override
  String get monthlyAvgTitle => 'Media por mes';

  @override
  String get yearlyAvgTitle => 'Media por año';

  @override
  String get weightDeleteTitle => '¿Borrar este pesaje?';

  @override
  String get filterPinHint =>
      'Mantén pulsado un filtro para fijarlo en la barra';

  @override
  String get filterUnpinned => 'Quitado de la barra';

  @override
  String get voicePointStart =>
      'Al empezar te dice la primera serie. Si no descansas, te dice la siguiente al momento.';

  @override
  String get dayStartSetting => 'El día empieza';

  @override
  String get dayStartMidnight => 'Medianoche';

  @override
  String get dayStartHint =>
      'Lo que apuntes antes de esta hora (entrenos, comidas, agua) cuenta para el día anterior. Útil si te acuestas tarde.';

  @override
  String get voiceLangLabel => 'Idioma de la voz';

  @override
  String get voiceLangSame => 'El de la app';

  @override
  String get voiceLangHint => 'Puede ser distinto al de la app';

  @override
  String platesFrom(String gym) {
    return 'Discos de $gym';
  }

  @override
  String get platesStandard => 'Discos estándar';

  @override
  String get platesSetYours => 'Poner los tuyos';

  @override
  String get progScheme => 'Esquema de series';

  @override
  String get progSchemeStraight => 'Iguales';

  @override
  String get progSchemeTop => 'Serie top';

  @override
  String get progSchemePyramid => 'Pirámide';

  @override
  String get progSchemeTopHint =>
      'Una fuerte y luego más ligeras. La fuerte decide cuándo subir.';

  @override
  String get progSchemePyramidHint =>
      'Cada serie más ligera y con 2 repes más. La primera decide cuándo subir.';

  @override
  String get progSchemeDrop => 'Series ligeras';

  @override
  String get progSchemeNext => 'La próxima vez';

  @override
  String get shareInstagramStory => 'Compartir en tu historia de Instagram';

  @override
  String get progWave => '5/3/1';

  @override
  String get progWaveHint =>
      '4 semanas sobre un máximo: 5, 3, 5/3/1 y una suave. Si cumples la última serie, sube.';

  @override
  String get progWaveTm => 'Máximo de entreno';

  @override
  String get progWaveStep => 'Sube cada ciclo';

  @override
  String get progWaveExtra => 'Series extra ligeras';

  @override
  String get progWaveFail => 'Si no llegas, bajar un';

  @override
  String progWaveWeek(int n) {
    return 'Semana $n de 4';
  }

  @override
  String get progWaveNoTm =>
      'Pon tu máximo para empezar: sobre el 90 % de tu mejor repe.';

  @override
  String nextWave(int n) {
    return 'semana $n de 4 · última serie, todas las que puedas';
  }

  @override
  String get nextWaveLight => 'semana suave: aquí se cierra el ciclo';

  @override
  String repOfN(int n, int total) {
    return 'Repe $n de $total';
  }

  @override
  String get repHold => 'Pausa por repe';

  @override
  String get repHoldHint => 'Para rehabilitación y control';

  @override
  String get repHoldOn => 'Te cuenta cada pausa';

  @override
  String startRepHold(int reps, int s) {
    return 'Empezar · $reps × $s s';
  }

  @override
  String get rampUsed => 'La usan tus calentamientos automáticos';

  @override
  String get rampAdd => 'Añadir paso';

  @override
  String rampStep(int n) {
    return 'Paso $n del calentamiento';
  }

  @override
  String get rampPct => 'Del peso de trabajo';

  @override
  String get rampReps => 'Repes';

  @override
  String get rampRemove => 'Quitar paso';

  @override
  String get rampReset => 'Volver a la rampa de siempre';

  @override
  String get detailTargetPectoralisMajor => 'Pectoral mayor';

  @override
  String get detailTargetPectoralisMajorClavicular =>
      'Pectoral mayor (porción clavicular)';

  @override
  String get detailTargetPectoralisMajorSternocostal =>
      'Pectoral mayor (porción esternocostal)';

  @override
  String get detailTargetPectoralisMajorAbdominal =>
      'Pectoral mayor (porción abdominal)';

  @override
  String get detailTargetPectoralisMinor => 'Pectoral menor';

  @override
  String get detailTargetDeltoidAnterior => 'Deltoides anterior';

  @override
  String get detailTargetDeltoidLateral => 'Deltoides lateral';

  @override
  String get detailTargetDeltoidPosterior => 'Deltoides posterior';

  @override
  String get detailTargetTrapeziusUpper => 'Trapecio superior';

  @override
  String get detailTargetTrapeziusMiddle => 'Trapecio medio';

  @override
  String get detailTargetTrapeziusLower => 'Trapecio inferior';

  @override
  String get detailTargetSerratusAnterior => 'Serrato anterior';

  @override
  String get detailTargetRhomboids => 'Romboides';

  @override
  String get detailTargetRhomboidMajor => 'Romboides mayor';

  @override
  String get detailTargetRhomboidMinor => 'Romboides menor';

  @override
  String get detailTargetLevatorScapulae => 'Elevador de la escápula';

  @override
  String get detailTargetLatissimusDorsi => 'Dorsal ancho';

  @override
  String get detailTargetTeresMajor => 'Redondo mayor';

  @override
  String get detailTargetSupraspinatus => 'Supraespinoso';

  @override
  String get detailTargetInfraspinatus => 'Infraespinoso';

  @override
  String get detailTargetTeresMinor => 'Redondo menor';

  @override
  String get detailTargetSubscapularis => 'Subescapular';

  @override
  String get detailTargetBicepsBrachii => 'Bíceps braquial';

  @override
  String get detailTargetBicepsBrachiiLong => 'Bíceps braquial (cabeza larga)';

  @override
  String get detailTargetBicepsBrachiiShort => 'Bíceps braquial (cabeza corta)';

  @override
  String get detailTargetBrachialis => 'Braquial';

  @override
  String get detailTargetBrachioradialis => 'Braquiorradial';

  @override
  String get detailTargetTricepsBrachii => 'Tríceps braquial';

  @override
  String get detailTargetTricepsBrachiiLong =>
      'Tríceps braquial (cabeza larga)';

  @override
  String get detailTargetTricepsBrachiiLateral =>
      'Tríceps braquial (cabeza lateral)';

  @override
  String get detailTargetTricepsBrachiiMedial =>
      'Tríceps braquial (cabeza medial)';

  @override
  String get detailTargetAnconeus => 'Ancóneo';

  @override
  String get detailTargetForearmPronators => 'Pronadores del antebrazo';

  @override
  String get detailTargetPronatorTeres => 'Pronador redondo';

  @override
  String get detailTargetPronatorQuadratus => 'Pronador cuadrado';

  @override
  String get detailTargetForearmSupinators => 'Supinadores del antebrazo';

  @override
  String get detailTargetSupinator => 'Supinador';

  @override
  String get detailTargetWristFlexors => 'Flexores de la muñeca';

  @override
  String get detailTargetFlexorCarpiRadialis => 'Flexor radial del carpo';

  @override
  String get detailTargetFlexorCarpiUlnaris => 'Flexor cubital del carpo';

  @override
  String get detailTargetPalmarisLongus => 'Palmar largo';

  @override
  String get detailTargetWristExtensors => 'Extensores de la muñeca';

  @override
  String get detailTargetExtensorCarpiRadialisLongus =>
      'Extensor radial largo del carpo';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis =>
      'Extensor radial corto del carpo';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'Extensor cubital del carpo';

  @override
  String get detailTargetExtrinsicFingerFlexors =>
      'Flexores extrínsecos de los dedos';

  @override
  String get detailTargetFlexorDigitorumSuperficialis =>
      'Flexor superficial de los dedos';

  @override
  String get detailTargetFlexorDigitorumProfundus =>
      'Flexor profundo de los dedos';

  @override
  String get detailTargetFlexorPollicisLongus => 'Flexor largo del pulgar';

  @override
  String get detailTargetExtrinsicFingerExtensors =>
      'Extensores extrínsecos de los dedos';

  @override
  String get detailTargetExtensorDigitorum => 'Extensor de los dedos';

  @override
  String get detailTargetExtensorIndicis => 'Extensor del índice';

  @override
  String get detailTargetExtensorDigitiMinimi => 'Extensor del meñique';

  @override
  String get detailTargetExtensorPollicisLongus => 'Extensor largo del pulgar';

  @override
  String get detailTargetExtensorPollicisBrevis => 'Extensor corto del pulgar';

  @override
  String get detailTargetThenarMuscles => 'Músculos tenares';

  @override
  String get detailTargetHypothenarMuscles => 'Músculos hipotenares';

  @override
  String get detailTargetHandInterossei => 'Interóseos de la mano';

  @override
  String get detailTargetHandLumbricals => 'Lumbricales de la mano';

  @override
  String get detailTargetAdductorPollicis => 'Aductor del pulgar';

  @override
  String get detailTargetRectusAbdominis => 'Recto abdominal';

  @override
  String get detailTargetAbdominalObliques => 'Oblicuos';

  @override
  String get detailTargetExternalOblique => 'Oblicuo externo';

  @override
  String get detailTargetInternalOblique => 'Oblicuo interno';

  @override
  String get detailTargetTransversusAbdominis => 'Transverso abdominal';

  @override
  String get detailTargetErectorSpinae => 'Erectores de la columna';

  @override
  String get detailTargetIliocostalis => 'Iliocostal (erectores de la columna)';

  @override
  String get detailTargetLongissimus => 'Longísimo (erectores de la columna)';

  @override
  String get detailTargetSpinalis => 'Espinoso (erectores de la columna)';

  @override
  String get detailTargetLumbarMultifidus => 'Multífido lumbar';

  @override
  String get detailTargetSemispinalisThoracis => 'Semiespinoso torácico';

  @override
  String get detailTargetQuadratusLumborum => 'Cuadrado lumbar';

  @override
  String get detailTargetQuadriceps => 'Cuádriceps';

  @override
  String get detailTargetVasti => 'Vastos';

  @override
  String get detailTargetRectusFemoris => 'Recto femoral';

  @override
  String get detailTargetVastusLateralis => 'Vasto lateral';

  @override
  String get detailTargetVastusMedialis => 'Vasto medial';

  @override
  String get detailTargetVastusIntermedius => 'Vasto intermedio';

  @override
  String get detailTargetHipExtendingHamstrings =>
      'Isquiotibiales (extienden la cadera)';

  @override
  String get detailTargetKneeFlexingHamstrings =>
      'Isquiotibiales (flexionan la rodilla)';

  @override
  String get detailTargetBicepsFemorisLong => 'Bíceps femoral (cabeza larga)';

  @override
  String get detailTargetBicepsFemorisShort => 'Bíceps femoral (cabeza corta)';

  @override
  String get detailTargetSemitendinosus => 'Semitendinoso';

  @override
  String get detailTargetSemimembranosus => 'Semimembranoso';

  @override
  String get detailTargetGluteusMaximus => 'Glúteo mayor';

  @override
  String get detailTargetGluteusMedius => 'Glúteo medio';

  @override
  String get detailTargetGluteusMinimus => 'Glúteo menor';

  @override
  String get detailTargetGlutealAbductors => 'Abductores glúteos';

  @override
  String get detailTargetTricepsSurae => 'Tríceps sural';

  @override
  String get detailTargetGastrocnemiusMedial => 'Gemelo interno';

  @override
  String get detailTargetGastrocnemiusLateral => 'Gemelo externo';

  @override
  String get detailTargetSoleus => 'Sóleo';

  @override
  String get detailRegionChest => 'Pecho';

  @override
  String get detailRegionShoulders => 'Hombros y espalda alta';

  @override
  String get detailRegionArms => 'Brazos y manos';

  @override
  String get detailRegionTrunk => 'Tronco y columna';

  @override
  String get detailRegionLegs => 'Glúteos y piernas';

  @override
  String get detailTargets => 'Músculos en detalle';

  @override
  String get detailSets => 'Músculos en detalle';

  @override
  String get detailEmptySelection => 'Sin elegir';

  @override
  String get detailSearchTargets => 'Buscar músculo';

  @override
  String get detailClear => 'Quitar todos';

  @override
  String get detailReset => 'Volver al de por defecto';

  @override
  String get detailCreate => 'Etiqueta propia';

  @override
  String get detailLabelName => 'Nueva etiqueta';

  @override
  String get detailDuplicateLabel => 'Ese nombre ya está en uso';

  @override
  String get detailUnavailable => 'Etiqueta borrada';

  @override
  String get detailExplain => 'Una serie cuenta en cada músculo que trabaja.';

  @override
  String get detailAnatomy => 'Músculos';

  @override
  String get detailGroups => 'Grupos';

  @override
  String get detailCustom => 'Tus etiquetas';

  @override
  String get detailNoSets => 'Aún no hay series en este periodo';

  @override
  String get detailNoAssigned =>
      'Edita tus ejercicios para clasificar estas series';

  @override
  String get detailShowZero => 'Ver los que no has trabajado';

  @override
  String get detailZero => 'Sin series';

  @override
  String get detailTargetNeckFlexors => 'Flexores del cuello';

  @override
  String get detailTargetNeckExtensors => 'Extensores del cuello';

  @override
  String get detailTargetNeckLateralFlexors => 'Flexores laterales del cuello';

  @override
  String get detailTargetSternocleidomastoid => 'Esternocleidomastoideo';

  @override
  String get detailTargetScaleneAnterior => 'Escaleno anterior';

  @override
  String get detailTargetScaleneMiddle => 'Escaleno medio';

  @override
  String get detailTargetScalenePosterior => 'Escaleno posterior';

  @override
  String get detailTargetLongusColli => 'Largo del cuello';

  @override
  String get detailTargetLongusCapitis => 'Largo de la cabeza';

  @override
  String get detailTargetSpleniusCapitis => 'Esplenio de la cabeza';

  @override
  String get detailTargetSpleniusCervicis => 'Esplenio del cuello';

  @override
  String get detailTargetSemispinalisCapitis => 'Semiespinoso de la cabeza';

  @override
  String get detailTargetSemispinalisCervicis => 'Semiespinoso del cuello';

  @override
  String get detailTargetCervicalMultifidus => 'Multífido cervical';

  @override
  String get detailTargetHipAdductors => 'Aductores de la cadera';

  @override
  String get detailTargetAdductorMagnus => 'Aductor mayor';

  @override
  String get detailTargetAdductorMagnusAdductor =>
      'Aductor mayor (porción aductora)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar =>
      'Aductor mayor (porción isquiotibial)';

  @override
  String get detailTargetAdductorLongus => 'Aductor largo';

  @override
  String get detailTargetAdductorBrevis => 'Aductor corto';

  @override
  String get detailTargetGracilis => 'Grácil';

  @override
  String get detailTargetPectineus => 'Pectíneo';

  @override
  String get detailTargetHipFlexors => 'Flexores de la cadera';

  @override
  String get detailTargetIliopsoas => 'Psoasilíaco';

  @override
  String get detailTargetIliacus => 'Ilíaco';

  @override
  String get detailTargetPsoasMajor => 'Psoas mayor';

  @override
  String get detailTargetSartorius => 'Sartorio';

  @override
  String get detailTargetTensorFasciaeLatae => 'Tensor de la fascia lata';

  @override
  String get detailTargetDeepHipRotators => 'Rotadores profundos de la cadera';

  @override
  String get detailTargetPiriformis => 'Piriforme';

  @override
  String get detailTargetObturatorInternus => 'Obturador interno';

  @override
  String get detailTargetObturatorExternus => 'Obturador externo';

  @override
  String get detailTargetGemellusSuperior => 'Gémino superior';

  @override
  String get detailTargetGemellusInferior => 'Gémino inferior';

  @override
  String get detailTargetQuadratusFemoris => 'Cuadrado femoral';

  @override
  String get detailTargetAnkleDorsiflexors => 'Flexores dorsales del tobillo';

  @override
  String get detailTargetLateralFibularis => 'Peroneos laterales';

  @override
  String get detailTargetTibialisAnterior => 'Tibial anterior';

  @override
  String get detailTargetTibialisPosterior => 'Tibial posterior';

  @override
  String get detailTargetFibularisLongus => 'Peroneo largo';

  @override
  String get detailTargetFibularisBrevis => 'Peroneo corto';

  @override
  String get detailTargetFibularisTertius => 'Peroneo tercero';

  @override
  String get detailTargetExtrinsicToeFlexors =>
      'Flexores extrínsecos de los dedos del pie';

  @override
  String get detailTargetExtrinsicToeExtensors =>
      'Extensores extrínsecos de los dedos del pie';

  @override
  String get detailTargetFlexorHallucisLongus => 'Flexor largo del dedo gordo';

  @override
  String get detailTargetFlexorDigitorumLongus =>
      'Flexor largo de los dedos del pie';

  @override
  String get detailTargetExtensorHallucisLongus =>
      'Extensor largo del dedo gordo';

  @override
  String get detailTargetExtensorDigitorumLongus =>
      'Extensor largo de los dedos del pie';

  @override
  String get detailTargetIntrinsicFootMuscles => 'Músculos intrínsecos del pie';

  @override
  String get detailTargetAbductorHallucis => 'Abductor del dedo gordo';

  @override
  String get detailTargetFlexorHallucisBrevis => 'Flexor corto del dedo gordo';

  @override
  String get detailTargetAdductorHallucis => 'Aductor del dedo gordo';

  @override
  String get detailTargetAbductorDigitiMinimiFoot =>
      'Abductor del quinto dedo (pie)';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot =>
      'Flexor corto del quinto dedo (pie)';

  @override
  String get detailTargetFlexorDigitorumBrevis =>
      'Flexor corto de los dedos del pie';

  @override
  String get detailTargetQuadratusPlantae => 'Cuadrado plantar';

  @override
  String get detailTargetFootLumbricals => 'Lumbricales del pie';

  @override
  String get detailTargetPlantarInterossei => 'Interóseos plantares';

  @override
  String get detailTargetDorsalFootInterossei => 'Interóseos dorsales del pie';

  @override
  String get detailTargetExtensorDigitorumBrevis =>
      'Extensor corto de los dedos del pie';

  @override
  String get detailTargetExtensorHallucisBrevis =>
      'Extensor corto del dedo gordo';

  @override
  String get detailRegionNeck => 'Cuello';

  @override
  String get detailRegionHip => 'Cadera';

  @override
  String get detailRegionFoot => 'Pantorrilla y pie';

  @override
  String get detailNoMatches => 'No hay resultados';

  @override
  String get detailSelected => 'Elegidos';

  @override
  String get detailTargetGastrocnemius => 'Gemelos';

  @override
  String get detailManageLabel => 'Renombrar o borrar';

  @override
  String get detailDeleteLabel => '¿Borrar la etiqueta?';

  @override
  String detailDeleteLabelBody(String name) {
    return '$name se quita de todos los ejercicios que la usan. Tus entrenos no cambian.';
  }

  @override
  String detailCustomName(String name) {
    return '$name (tuya)';
  }

  @override
  String detailDuplicateName(String name, String index) {
    return '$name ($index)';
  }

  @override
  String get detailLabelHint => 'Agarre, movilidad…';

  @override
  String detailCreateNamed(String name) {
    return 'Añadir «$name»';
  }

  @override
  String detailUnclassifiedSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series aún sin detalle.',
      one: '1 serie aún sin detalle.',
    );
    return '$_temp0';
  }

  @override
  String get periodTracking => 'Seguimiento del ciclo menstrual';

  @override
  String get periodTrackingHint =>
      'Registra tus ciclos solo si lo activas; si no, no interferirá.';

  @override
  String get periodSlowDownHint =>
      'Si lo necesitas, considera hacer una sesión más suave.';

  @override
  String get periodLogTitle => 'Registro de la menstruación';

  @override
  String get periodEstimateDisclaimer =>
      'Son solo estimaciones del calendario. No sirven como anticonceptivo ni son consejo médico.';

  @override
  String get periodCalendarIntro =>
      'Elige un día para registrar tu periodo y detalles diarios opcionales.';

  @override
  String get periodLegendLogged => 'Periodo registrado';

  @override
  String get periodLegendProjected => 'Periodo previsto';

  @override
  String get periodLegendFertile => 'Ventana fértil estimada';

  @override
  String get periodLegendDetails => 'Detalles del día registrados';

  @override
  String get periodShowPeriodForecast => 'Mostrar periodo previsto';

  @override
  String get periodShowFertilityForecast => 'Mostrar ventana fértil estimada';

  @override
  String get periodForecastNeedsHistory =>
      'Aún no hay una estimación personal. Registra al menos dos inicios de ciclo y dos periodos completos.';

  @override
  String get periodNextExpected => 'Próximo periodo estimado';

  @override
  String get periodEstimatedPhase => 'Fase estimada para este día';

  @override
  String get periodLearnPhases => 'Conocer las fases';

  @override
  String get periodPhasesTitle => 'Fases del ciclo';

  @override
  String get periodPhasesIntro =>
      'Es solo una guía general. El momento de las fases varía según la persona y el ciclo.';

  @override
  String get periodPhaseMenstrual => 'Fase menstrual';

  @override
  String get periodPhaseFollicular => 'Fase folicular';

  @override
  String get periodPhaseOvulatory => 'Fase ovulatoria';

  @override
  String get periodPhaseLuteal => 'Fase lútea';

  @override
  String get periodPhaseMenstrualInfo =>
      'Durante el sangrado menstrual se desprende el revestimiento del útero.';

  @override
  String get periodPhaseFollicularInfo =>
      'Los folículos se desarrollan y el revestimiento uterino puede volver a formarse.';

  @override
  String get periodPhaseOvulatoryInfo =>
      'La ovulación puede ocurrir cerca de esta fase; una estimación del calendario no puede confirmarla.';

  @override
  String get periodPhaseLutealInfo =>
      'Esta fase sigue a la ovulación; su duración y sus síntomas pueden variar.';

  @override
  String get periodPhaseCaveat =>
      'Estas descripciones son educativas, no son un diagnóstico ni determinan la fertilidad. Consulta a un profesional de salud si tienes dudas.';

  @override
  String get periodSelectedDay => 'Día seleccionado';

  @override
  String get periodEndOnSelectedDay =>
      'Marcar el periodo como finalizado este día';

  @override
  String get periodStartOnSelectedDay =>
      'Marcar el periodo como iniciado este día';

  @override
  String get periodAlreadyRecorded =>
      'Este día ya forma parte de un periodo registrado.';

  @override
  String get periodDailyDetailsTitle => 'Detalles diarios';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => 'De Health Connect';

  @override
  String get periodFlow => 'Flujo';

  @override
  String get periodFlowIntensity => 'Intensidad del flujo';

  @override
  String get periodFlowSpotting => 'Manchado';

  @override
  String get periodFlowLight => 'Leve';

  @override
  String get periodFlowMedium => 'Moderado';

  @override
  String get periodFlowHeavy => 'Abundante';

  @override
  String get periodClots => 'Coágulos observados';

  @override
  String get periodClotsNone => 'Ninguno';

  @override
  String get periodClotsSmall => 'Pequeños';

  @override
  String get periodClotsMedium => 'Medianos';

  @override
  String get periodClotsLarge => 'Grandes';

  @override
  String get periodPainLevel => 'Dolor o cólicos (0–10)';

  @override
  String get periodNone => 'ninguno';

  @override
  String get periodSymptoms => 'Síntomas';

  @override
  String get periodCervicalMucus => 'Moco cervical';

  @override
  String get periodMucusDry => 'Seco';

  @override
  String get periodMucusSticky => 'Pegajoso';

  @override
  String get periodMucusCreamy => 'Cremoso';

  @override
  String get periodMucusWatery => 'Acuoso';

  @override
  String get periodMucusEggWhite => 'Similar a clara de huevo';

  @override
  String get periodProduct => 'Producto menstrual';

  @override
  String get periodProductPad => 'Compresa';

  @override
  String get periodProductTampon => 'Tampón';

  @override
  String get periodProductCup => 'Copa menstrual';

  @override
  String get periodProductDisc => 'Disco menstrual';

  @override
  String get periodProductOther => 'Otro';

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
  String get periodCheckProduct => 'Revisar producto';

  @override
  String get periodChangeProduct => 'Cambiar / vaciar';

  @override
  String get periodProductChecked => 'Revisado';

  @override
  String get periodProductChanged => 'Cambiado o vaciado';

  @override
  String get periodPrivateNotes => 'Notas';

  @override
  String get periodHealthConnectHint =>
      'Si se activa, los registros compatibles de flujo y moco cervical pueden sincronizarse con Health Connect. Las notas y otros detalles permanecen en Jesselicious.';

  @override
  String get periodOptional => 'Opcional';

  @override
  String get periodNotRecorded => 'Sin registrar';

  @override
  String get periodDaySaved => 'Detalles diarios guardados.';

  @override
  String get periodCycleDetails => 'Detalles del ciclo';

  @override
  String get periodCycleNotes => 'Notas del ciclo';

  @override
  String get periodCycleLength => 'Duración del ciclo';

  @override
  String periodDays(int days) {
    return '$days días';
  }

  @override
  String get periodCycleRecord => 'Registro del periodo';

  @override
  String get periodStarted => 'Inicio';

  @override
  String get periodEnded => 'Fin';

  @override
  String get periodEditCycle => 'Editar detalles del ciclo';

  @override
  String get periodSymptomCramps => 'Cólicos';

  @override
  String get periodSymptomBloating => 'Hinchazón';

  @override
  String get periodSymptomHeadache => 'Dolor de cabeza';

  @override
  String get periodSymptomFatigue => 'Fatiga';

  @override
  String get periodSymptomLowMood => 'Bajo estado de ánimo';

  @override
  String get periodSymptomNausea => 'Náuseas';

  @override
  String get periodSymptomBackPain => 'Dolor de espalda';

  @override
  String get periodSymptomBreastTenderness => 'Sensibilidad en los pechos';

  @override
  String get periodSymptomDiarrhea => 'Diarrea';

  @override
  String get periodSymptomCravings => 'Antojos';

  @override
  String get periodSymptomInsomnia => 'Dificultad para dormir';

  @override
  String get periodSymptomDizziness => 'Mareo';

  @override
  String get healthLinkReadPeriods => 'Leer registros menstruales';

  @override
  String get healthLinkReadPeriodsHint =>
      'Importa los periodos registrados por tus otras apps de salud.';

  @override
  String get healthLinkWritePeriods => 'Compartir periodos con Health Connect';

  @override
  String get healthLinkWritePeriodsHint =>
      'Envía los registros menstruales de Jesselicious a Health Connect.';

  @override
  String get periodHealthPermissionDenied =>
      'No se concedió el permiso de Health Connect.';

  @override
  String get healthPeriodSources => 'Registro de Jesselicious · Health Connect';

  @override
  String get periodMarkOngoing => 'Marcar como en curso';

  @override
  String get periodAverageCycle => 'Duración media del ciclo';

  @override
  String get periodOptionalDetails => 'Detalles opcionales';

  @override
  String get periodOngoing => 'En curso';

  @override
  String get periodAddEntry => 'Añadir un nuevo registro';

  @override
  String get periodAlreadyStarted =>
      'Ya hay un inicio de periodo registrado para este día.';

  @override
  String get healthPickHintIos =>
      'Elige qué traer de Apple Health. Solo se lee y nunca sale del móvil.';

  @override
  String get hrStrapSearching => 'Buscando pulsómetros cerca…';

  @override
  String get hrStrapNone =>
      'No se ha encontrado ninguno. Póntelo y vuelve a probar.';

  @override
  String get setMoveHint => 'Mantén pulsado su número para moverla';

  @override
  String seeAllCount(int n) {
    return 'Ver los $n';
  }

  @override
  String get measureChart => 'Gráfica';

  @override
  String get measureChartsOver => 'Cambio en';

  @override
  String get dotsFromWorkouts => 'Desde tus entrenos';

  @override
  String get dotsUseLifts => 'Usar estas marcas';

  @override
  String get weekOlder => 'Semana anterior';

  @override
  String get weekNewer => 'Semana siguiente';

  @override
  String get ingredientNew => 'Crear ingrediente';

  @override
  String get ingredientNewHint => 'Escribe su nombre y sus números';

  @override
  String get ingredientSave => 'Guardar también en mis alimentos';

  @override
  String get ingredientSaveHint => 'Para volver a usarlo';

  @override
  String get ingredientEdit => 'Editar ingrediente';

  @override
  String get addMonthWidget => 'Añadir widget del mes';

  @override
  String get widgetHintMonth => 'Los días que has entrenado este mes';

  @override
  String get addTodayMiniWidget => 'Hoy, pequeño (1×1)';

  @override
  String get widgetHintTodayMini => 'Solo la marca, en un único hueco.';

  @override
  String get warmupRest => 'Descanso de calentamiento';

  @override
  String get warmupRestHint => 'Después de cada serie de calentamiento';

  @override
  String setKindEdit(int count, String sets, String kind) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'series $sets: $kind',
      one: 'serie $sets: $kind',
    );
    return '$_temp0';
  }

  @override
  String get placesGear => 'Mis sitios y su material';

  @override
  String get placesGearHint => 'Qué hay en tu gimnasio o en casa';

  @override
  String get hideSwap => 'No proponerme más este ejercicio';

  @override
  String get hideSwapHint => 'Lo recuperas en Ejercicios › Archivados';

  @override
  String get equipBike => 'Bici estática';

  @override
  String get wattsTitle => 'Vatios de media';

  @override
  String get wattsHint => 'Los que marca la bici al acabar';

  @override
  String get wattsClear => 'Quitar';

  @override
  String wattsValue(int n) {
    return '$n W';
  }

  @override
  String placeFixTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ejercicios de tus rutinas no se pueden hacer aquí',
      one: '$n ejercicio de tus rutinas no se puede hacer aquí',
    );
    return '$_temp0';
  }

  @override
  String get placeFixSee => 'Ver y cambiar';

  @override
  String get placeFixSheet => 'No se pueden hacer aquí';

  @override
  String get placeFixHint =>
      'Cambia solo los que quieras. Nada cambia por su cuenta.';

  @override
  String placeFixNeeds(String gear) {
    return 'Necesita: $gear';
  }

  @override
  String get placeFixSwap => 'Cambiar';

  @override
  String get placeFixOther => 'Elegir otro';

  @override
  String get placeFixNone => 'No hay nada parecido con este material';

  @override
  String placeFixDone(String routine) {
    return 'Cambiado en $routine';
  }

  @override
  String get placeFixClear => 'Listo: aquí puedes hacer todas tus rutinas';

  @override
  String placeFixInstead(String name) {
    return 'En lugar de $name';
  }

  @override
  String get planMuscles => 'Músculos de tu semana';

  @override
  String get planMusclesHint =>
      'Lo que trabajas si haces todo tu plan de la semana';

  @override
  String get planMusclesHintRotation =>
      'Lo que trabajas en una semana normal de tu rotación';

  @override
  String planMusclesMissing(String names) {
    return 'Te faltan series de $names';
  }

  @override
  String planMusclesAnd(String first, String last) {
    return '$first y $last';
  }

  @override
  String planMusclesMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'y $n músculos más',
      one: 'y $n músculo más',
    );
    return '$_temp0';
  }

  @override
  String get planMusclesGood => 'Tu semana llega a todos los músculos';

  @override
  String get planMusclesShort => 'Se quedan cortos';

  @override
  String get planMusclesFine => 'Van bien';

  @override
  String get planMusclesNobody => 'Ninguna rutina de tu plan lo trabaja';

  @override
  String get planMusclesGoals => 'Cambiar mis metas';

  @override
  String get routeWatch => 'Traer la ruta del reloj';

  @override
  String get routeWatchHint => 'Android te pide permiso antes';

  @override
  String get routeFromFile => 'O añadirla desde un archivo';

  @override
  String get routeWatchNone => 'No se ha añadido la ruta';

  @override
  String watchUnnamed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tu reloj mandó $n entrenos sin decir qué eran',
      one: 'Tu reloj mandó un entreno sin decir qué era',
    );
    return '$_temp0';
  }

  @override
  String get watchUnnamedRope => 'Era comba';

  @override
  String get watchUnnamedSkip => 'Otra cosa, no lo metas';

  @override
  String get watchUnnamedHint => 'Lo recordaré para la próxima';

  @override
  String get watchUnnamedRow => 'Los entrenos sin nombre son comba';

  @override
  String get watchUnnamedRowHint => 'Cuando tu reloj solo dice «otro entreno»';

  @override
  String get addStepsWidget => 'Añadir widget de pasos';

  @override
  String get widgetHintSteps =>
      'Huellas que se encienden al andar. Hazlo más grande y verás tu semana';

  @override
  String get stepsWidgetOff => 'Toca para activar';

  @override
  String get widgetSessionDone => 'Hecho por hoy';

  @override
  String get widgetSessionRest => 'Toca recuperar';

  @override
  String get addSessionWidget => 'Tu entreno de hoy';

  @override
  String get widgetHintSession => 'Lo que toca hoy y un botón para empezar';

  @override
  String get nutritionCalendarTitle => 'Tu calendario';

  @override
  String get nutritionCalendarHint => 'Toca un día para ver lo que comiste.';

  @override
  String get goalsInGrams => 'Gramos';

  @override
  String get goalsInPercent => 'Porcentaje';

  @override
  String get goalsPercentHint =>
      'Reparte tus calorías: al subir uno, los otros dos bajan solos. Los gramos salen de ahí.';

  @override
  String get pinByHand => 'Añádelo a mano';

  @override
  String get pinIos =>
      'Mantén pulsada la pantalla de inicio, toca Editar y busca GymMane en los widgets';

  @override
  String get notifSoundTones => 'Tonos';

  @override
  String get notifSoundHintIos =>
      'Elige un sonido para cada tipo de aviso: un tono de GymMane o un audio tuyo. De los audios largos suenan los primeros 29 segundos.';

  @override
  String get nfcIosStep1 => 'Crea una automatización';

  @override
  String get nfcIosStep1Body =>
      'En Atajos, abre Automatización, añade una nueva y elige NFC. Escanea tu pegatina y ponle un nombre.';

  @override
  String get nfcIosStep2 => 'Que se ejecute sola';

  @override
  String get nfcIosStep2Body =>
      'Elige «Ejecutar inmediatamente» para que no te pregunte cada vez.';

  @override
  String get nfcIosStep3 => 'Añade la acción de GymMane';

  @override
  String get nfcIosStep3Body =>
      'Busca GymMane y elige «Entreno de hoy» o «Pase del gimnasio».';

  @override
  String get nfcIosOpen => 'Abrir Atajos';

  @override
  String get nfcIosTip =>
      'Sirve cualquier pegatina NFC y no hay que grabarla. Necesitas un iPhone XS, XR o posterior.';
}
