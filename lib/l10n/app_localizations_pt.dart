// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get languageName => 'Português (Brasil)';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% em relação ao mês passado';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Nível $level · $streak';
  }

  @override
  String get save => 'SALVAR';

  @override
  String get cancel => 'Cancelar';

  @override
  String get cancelCaps => 'CANCELAR';

  @override
  String get deleteCaps => 'EXCLUIR';

  @override
  String get done => 'CONCLUÍDO';

  @override
  String get set => 'Definir';

  @override
  String get home => 'INÍCIO';

  @override
  String get progress => 'PROGRESSO';

  @override
  String get exercises => 'EXERCÍCIOS';

  @override
  String get settings => 'CONFIGURAÇÕES';

  @override
  String get today => 'HOJE';

  @override
  String get thisWeek => 'ESTA SEMANA';

  @override
  String get recommended => 'RECOMENDADOS';

  @override
  String get goal => 'META';

  @override
  String get volume => 'VOLUME';

  @override
  String get setsToday => 'SÉRIES DE HOJE';

  @override
  String get prs => 'RECORDES PESSOAIS';

  @override
  String get todaysFocus => 'FOCO DE HOJE';

  @override
  String get todaysRoutine => 'ROTINA DE HOJE';

  @override
  String get startWorkout => 'INICIAR TREINO';

  @override
  String get routines => 'ROTINAS';

  @override
  String get tools => 'FERRAMENTAS';

  @override
  String get firstSessionHint =>
      'Escolha seus músculos e registre sua primeira sessão';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercícios',
      one: '$n exercício',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'DIA DE EMPURRAR';

  @override
  String get pullDay => 'DIA DE PUXAR';

  @override
  String get legDay => 'DIA DE PERNAS';

  @override
  String get pushFocus => 'Peito · Ombros · Tríceps';

  @override
  String get pullFocus => 'Costas · Bíceps · Trapézios';

  @override
  String get legFocus => 'Quadríceps · Isquiotibiais · Glúteos';

  @override
  String get train => 'TREINAR';

  @override
  String get step1 => 'PASSO 1 DE 2';

  @override
  String get step2 => 'PASSO 2 DE 2';

  @override
  String get chooseFocus => 'ESCOLHA SEU FOCO';

  @override
  String get buildSession => 'CRIE SUA SESSÃO';

  @override
  String get tapMuscles =>
      'Toque nos músculos que deseja treinar, frente e costas.';

  @override
  String get continueBtn => 'CONTINUAR';

  @override
  String get nothingForFocus => 'Ainda não há nada para este foco';

  @override
  String get goBackPick =>
      'Volte e escolha um músculo com exercícios na sua biblioteca.';

  @override
  String pickedHint(int n) {
    return 'Escolhemos uma sessão para você. Toque para adicionar ou remover qualquer um dos $n.';
  }

  @override
  String get pickAnExercise => 'ESCOLHA UM EXERCÍCIO';

  @override
  String get searchAllExercises => 'Pesquise qualquer exercício…';

  @override
  String get noExercisesMatch => 'Nenhum exercício corresponde';

  @override
  String get createItInstead => 'Crie você mesmo';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n EXERCÍCIOS',
      one: '$n EXERCÍCIO',
    );
    return 'INICIAR · $_temp0';
  }

  @override
  String get inProgress => 'EM ANDAMENTO';

  @override
  String get paused => 'PAUSADO';

  @override
  String get last => 'ÚLTIMO';

  @override
  String get rest => 'DESCANSO';

  @override
  String get skip => 'PULAR';

  @override
  String get addSet => '+ ADICIONAR SÉRIE';

  @override
  String get finishSession => 'ENCERRAR SESSÃO';

  @override
  String get setDone => 'SÉRIE FEITA';

  @override
  String get nextExercise => 'PRÓXIMO';

  @override
  String get dropExerciseAction => 'Remover exercício';

  @override
  String get restOff => 'Desligado';

  @override
  String get miniRest => 'Descanso em rest-pause e cluster';

  @override
  String get miniRestHint => 'Antes de séries rest-pause ou cluster';

  @override
  String get gymPass => 'Passe do ginásio';

  @override
  String get gymPassEmpty =>
      'Guarda aqui o código do teu ginásio e entra sem tirar o cartão';

  @override
  String get gymPassAdd => 'Adicionar passe';

  @override
  String get gymPassScan => 'Tirar foto ao código';

  @override
  String get gymPassScanHint => 'Com a câmara do telemóvel';

  @override
  String get gymPassPhoto => 'De uma foto ou captura de ecrã';

  @override
  String get gymPassPhotoHint =>
      'Por exemplo, uma captura da app do teu ginásio';

  @override
  String get gymPassType => 'Escrever o número';

  @override
  String get gymPassTypeHint =>
      'Para códigos de barras: o número impresso por baixo';

  @override
  String get gymPassNotFound =>
      'Não há nenhum QR nessa imagem. Tenta outra mais nítida ou escreve o número.';

  @override
  String get gymPassName => 'Nome do ginásio';

  @override
  String get gymPassDefaultName => 'O meu ginásio';

  @override
  String get gymPassCode => 'Código';

  @override
  String get gymPassFormat => 'Tipo de código';

  @override
  String get gymPassInvalid => 'Esse número não serve para este tipo de código';

  @override
  String get gymPassShowHint => 'Aproxima-o do leitor. O brilho sobe sozinho.';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => 'Passe apagado';

  @override
  String get gymPassEdit => 'Editar passe';

  @override
  String get gymPassShow => 'Mostrar à entrada';

  @override
  String get gymPassPrivate => 'Fica só no teu telemóvel. Nada é enviado.';

  @override
  String get gymPassColor => 'Cor';

  @override
  String get gymPassRescan => 'Ler o código outra vez';

  @override
  String get gymPassReading => 'A ler o código…';

  @override
  String get gymPassSettingHint => 'O teu cartão do ginásio no perfil';

  @override
  String get gymPassMember => 'Sócio';

  @override
  String get widgetHintActivity => 'O teu mapa de dias treinados';

  @override
  String get widgetHintStats => 'Sequência, volume e sessões desta semana';

  @override
  String get widgetHintBody => 'Os músculos que trabalhaste';

  @override
  String get widgetHintToday => 'De relance: treinaste hoje?';

  @override
  String get widgetHintWeek => 'O plano da semana, dia a dia';

  @override
  String get supportHintBug => 'Diz-me o que falhou, no GitHub';

  @override
  String get supportHintFeature => 'Sugere uma ideia para a app';

  @override
  String get supportHintStar => 'Ajuda mais pessoas a encontrá-la';

  @override
  String get supportHintCoffee =>
      'Apoia o desenvolvimento. Grátis e sem anúncios';

  @override
  String get bodyweightNoteHint =>
      'Adiciona uma nota: como te sentes, o que estás a experimentar… (opcional)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Usar $unit neste exercício';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'REPETIÇÕES';

  @override
  String weightCol(String unit) {
    return 'PESO ($unit)';
  }

  @override
  String get repsTitle => 'REPETIÇÕES';

  @override
  String weightTitle(String unit) {
    return 'PESO ($unit)';
  }

  @override
  String get sessionComplete => 'TREINO REGISTRADO';

  @override
  String get finishHeadlinePr => 'Novo recorde pessoal';

  @override
  String get finishHeadlineGoal => 'Meta semanal alcançada';

  @override
  String get finishHeadlineStreak => 'Sequência mantida';

  @override
  String get finishHeadlineDefault => 'Mais uma conquistada';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs exercícios',
      one: 'un exercício',
    );
    return 'Você levantou mais do que nunca em $_temp0. Agora isso faz parte dos seus recordes.';
  }

  @override
  String get finishBodyGoal =>
      'Você cumpriu todas as sessões que se propôs a fazer esta semana.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak dias seguidos. O difícil é não parar.';
  }

  @override
  String get finishBodyDefault =>
      'Registrado e contabilizado. A consistência é o que faz os números crescerem.';

  @override
  String get vsLastTime => 'EM COMPARAÇÃO À ÚLTIMA VEZ';

  @override
  String get firstTime => 'Primeiro registro';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n novos recordes',
      one: '$n novo recorde',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'DURAÇÃO';

  @override
  String get setsCaps => 'SÉRIES';

  @override
  String exerciseXofY(int i, int n) {
    return 'EXERCÍCIO $i DE $n';
  }

  @override
  String get decrease => 'Diminuir';

  @override
  String get increase => 'Aumentar';

  @override
  String markSet(int n) {
    return 'Marcar a série $n como concluída';
  }

  @override
  String get pauseWorkout => 'Pausar treino';

  @override
  String get resumeWorkout => 'Retomar treino';

  @override
  String get discardTitle => 'Descartar treino?';

  @override
  String get discardBody => 'Suas séries desta sessão serão perdidas.';

  @override
  String get keepTraining => 'Manter o treino';

  @override
  String get discard => 'Descartar';

  @override
  String get notifRestChannel => 'Temporizador de descanso';

  @override
  String get notifRestChannelWhy =>
      'Avisa quando o seu descanso entre as séries terminar';

  @override
  String get notifAlertChannel => 'Temporizador de descanso (alerta)';

  @override
  String get notifAlertChannelWhy =>
      'Exibe um banner no momento em que o seu descanso terminar';

  @override
  String get restOverTitle => 'Descanso encerrado';

  @override
  String get restOverBody =>
      'De volta ao treino, a próxima série está esperando.';

  @override
  String get allTimeSessions => 'SESSÕES';

  @override
  String get allTimeTime => 'TEMPO';

  @override
  String get allTimeSets => 'SÉRIE';

  @override
  String get consistency => 'CONSISTÊNCIA';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sessões registradas',
      one: '$n sessão registrada',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'dias',
      one: 'dia',
    );
    return 'Sequência de $n $_temp0';
  }

  @override
  String get bodyweight => 'PESO CORPORAL';

  @override
  String get logBodyweight => 'REGISTRAR PESO CORPORAL';

  @override
  String get trackWeight => 'Acompanhe seu peso ao longo do tempo';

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
  String get daysAll => 'Tudo';

  @override
  String get weeklyAvgTitle => 'Média por semana';

  @override
  String weekOfDate(String date) {
    return 'Semana de $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change neste período';
  }

  @override
  String get heatLow => 'Sem treino';

  @override
  String get heatHigh => 'Volume total';

  @override
  String get muscleMapEmpty =>
      'Registre uma sessão e seu corpo começa a se iluminar aqui.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint =>
      'Toque em um músculo para ver quanto ele foi treinado.';

  @override
  String muscleMapBehind(String names) {
    return 'Ficando para trás: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% da meta';
  }

  @override
  String get muscleSplit => 'DIVISÃO MUSCULAR';

  @override
  String get personalRecords => 'RECORDES PESSOAIS';

  @override
  String get strength1rm => 'FORÇA · 1RM EST.';

  @override
  String get strengthEmpty =>
      'Registre um exercício duas vezes e sua curva de força aparecerá aqui.';

  @override
  String oneRmEst(String w) {
    return '1RM est. $w';
  }

  @override
  String get restDayShort => 'Dia de descanso';

  @override
  String get restDay => 'Dia de descanso, nada registrado.';

  @override
  String get delete => 'Excluir';

  @override
  String get deleteEntry => 'Excluir este registro?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" será removido deste dia, bem como de seus registros e gráficos.';
  }

  @override
  String get bodyweightHistory => 'HISTÓRICO';

  @override
  String get exercisesCaps => 'EXERCÍCIOS';

  @override
  String get timeCaps => 'TEMPO';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercícios na sua biblioteca',
      one: '$n exercício na sua biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Pesquisar exercícios';

  @override
  String get muscleFilter => 'MÚSCULOS';

  @override
  String get levelFilter => 'NÍVEL';

  @override
  String get kindLabel => 'TIPO';

  @override
  String get kindStrength => 'Força';

  @override
  String get kindCalisthenics => 'Calistenia';

  @override
  String get kindCardio => 'Cardio';

  @override
  String get kindStretch => 'Alongamento';

  @override
  String get newExercise => 'NOVO EXERCÍCIO';

  @override
  String get exerciseName => 'Nome do exercício';

  @override
  String get equipmentLabel => 'EQUIPAMENTO';

  @override
  String get addExercise => 'ADICIONAR EXERCÍCIO';

  @override
  String get advanced => 'AVANÇADO';

  @override
  String get demoMedia => 'DEMONSTRAÇÃO';

  @override
  String get addMedia => 'Adicionar mídia';

  @override
  String get mediaHint => 'Imagem, GIF ou vídeo';

  @override
  String get changeMedia => 'Alterar';

  @override
  String get videoSelected => 'Vídeo selecionado';

  @override
  String get favouritesOnly => 'Favoritos';

  @override
  String get noFavouritesYet => 'Ainda sem favoritos';

  @override
  String get noFavouritesHint =>
      'Toque na estrela de um exercício para salvá-lo.';

  @override
  String get clearFilters => 'Limpar filtros';

  @override
  String get quickAddAmount => 'Quanto você consumiu';

  @override
  String get homeCardsTitle => 'Cartões do Início';

  @override
  String get homeCardsHint => 'O que você ativar aparece no Início';

  @override
  String get homeCardFocus => 'Hoje';

  @override
  String get homeCardSteps => 'Passos';

  @override
  String get homeCardWeek => 'Esta semana';

  @override
  String get homeCardRoutines => 'Rotinas';

  @override
  String get homeCardRecommended => 'Sugeridos';

  @override
  String get textSizeSetting => 'Tamanho do texto';

  @override
  String get textSizeSmall => 'Pequeno';

  @override
  String get textSizeNormal => 'Normal';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get textSizeHint => 'Além do tamanho de texto do celular';

  @override
  String get calmMotionSetting => 'Reduzir animações';

  @override
  String get calmMotionHint => 'As telas aparecem sem deslizar';

  @override
  String get dishArchive => 'Arquivar';

  @override
  String get dishUnarchive => 'Restaurar';

  @override
  String get dishArchivedToast => 'Prato arquivado';

  @override
  String get filterShowLabel => 'Mostrar';

  @override
  String get noExercisesFound => 'Nenhum exercício encontrado';

  @override
  String get noExercisesHint =>
      'Tente uma busca diferente ou limpe seus filtros.';

  @override
  String get personalRecord => 'RECORDE PESSOAL';

  @override
  String get history => 'HISTÓRICO';

  @override
  String get noHistory =>
      'Ainda não há sessões registradas. Treine este exercício para criar um histórico.';

  @override
  String get notes => 'NOTAS';

  @override
  String get notePlaceholder => 'Dicas, preparação, como foi a sensação…';

  @override
  String notHere(String gear, String place) {
    return 'Sem $gear no $place';
  }

  @override
  String get notHereWhy =>
      'Troque por algo que você realmente consiga puxar hoje.';

  @override
  String get altHere => 'O QUE VOCÊ PODE FAZER AQUI';

  @override
  String get places => 'MEUS LOCAIS';

  @override
  String get placesHint =>
      'Diga o que você tem em cada lugar e a biblioteca mostrará apenas o que você realmente pode fazer ali.';

  @override
  String get placeAll => 'Qualquer lugar';

  @override
  String get placeNew => 'Novo lugar';

  @override
  String get placeNamePlaceholder => 'Casa, academia, parque…';

  @override
  String get placeGearLabel => 'O QUE HÁ LÁ';

  @override
  String placeExercises(int n) {
    return '$n exercícios aqui';
  }

  @override
  String get placeEmptyTitle => 'Treine onde quer que você esteja';

  @override
  String get placeEmptyBody =>
      'Um lugar é uma lista dos equipamentos que você possui ali. Escolha um para começar e edite-o mais tarde.';

  @override
  String get placeDeleteTitle => 'Deletar lugar';

  @override
  String get placeDeleteBody =>
      'Apenas o lugar muda. Seus exercícios e sessões permanecem.';

  @override
  String get placeGym => 'Academia';

  @override
  String get placeHome => 'Casa';

  @override
  String get placeOutdoors => 'Ao ar livre';

  @override
  String get placeFilterLabel => 'LUGAR';

  @override
  String get noGearOnly => 'Sem kit';

  @override
  String placeActive(String name) {
    return 'Treinando na/em $name';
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
      zero: 'Sem notas',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Nota';

  @override
  String get noteKindPlan => 'Plano';

  @override
  String get noteKindDone => 'Vitoria';

  @override
  String get noteKindPain => 'Incômodo';

  @override
  String get noteFilterAll => 'Tudo';

  @override
  String get newNote => 'Nova nota';

  @override
  String get editNote => 'Editar nota';

  @override
  String get addNote => 'ADICIONAR NOTA';

  @override
  String get noteEmptyTitle => 'Nada escrito ainda';

  @override
  String get noteEmptyBody =>
      'Dicas, planos para a próxima vez, como foi a sessão. Com fotos ou vídeo, se desejar.';

  @override
  String get noteNoneForExercise =>
      'Ainda não há anotações sobre este exercício.';

  @override
  String get noteKindLabel => 'TIPO';

  @override
  String get noteTextLabel => 'NOTA';

  @override
  String get noteDateLabel => 'DATA';

  @override
  String get noteExerciseLabel => 'EXERCÍCIO';

  @override
  String get noteMediaLabel => 'FOTO & VIDEO';

  @override
  String get noteGeneral => 'Sem exercício';

  @override
  String get noteAttach => 'Anexar';

  @override
  String get noteRemoveMedia => 'Remover anexo';

  @override
  String get deleteNoteTitle => 'Deletar nota';

  @override
  String get deleteNoteBody =>
      'O nota e tudo o que estiver anexado a ela serão perdidos para sempre.';

  @override
  String get noteToday => 'Hoje';

  @override
  String get noteYesterday => 'Ontem';

  @override
  String get noteAllNotes => 'Todas as notas';

  @override
  String get noteCalendar => 'Calendario';

  @override
  String get noteNoneOnDay => 'Nada escrito neste dia';

  @override
  String get noteAddOnDay => 'Nota desse dia';

  @override
  String get notePrevMonth => 'Mês passado';

  @override
  String get noteNextMonth => 'Próximo mês';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notas neste mês',
      one: '1 nota esse mês',
      zero: 'Sem notas neste mês',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'MEDIDAS';

  @override
  String get measuresHint =>
      'Do pescoço à panturrilha: veja as mudanças no seu corpo, não apenas na barra.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n leituras',
      one: '1 leitura',
      zero: 'Nada registrado',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Nada registrado ainda';

  @override
  String get measureHistory => 'HISTÓRICO';

  @override
  String get measureNeck => 'Pescoço';

  @override
  String get measureShoulders => 'Ombros';

  @override
  String get measureChest => 'Peito';

  @override
  String get measureArm => 'Braço';

  @override
  String get measureForearm => 'Antebraço';

  @override
  String get measureWaist => 'Cintura';

  @override
  String get measureHips => 'Quadris';

  @override
  String get measureThigh => 'Coxas';

  @override
  String get measureCalf => 'Panturrilha';

  @override
  String get measureBodyfat => 'Gordura corporal';

  @override
  String get timeline => 'LINHA DO TEMPO';

  @override
  String get hidePhotos => 'Ocultar fotos';

  @override
  String get showPhotos => 'Mostrar fotos';

  @override
  String get timelineHint =>
      'Mesma pose, mesmo lugar, mesma luz. Daqui a um ano você não vai acreditar.';

  @override
  String get timelineEmptyTitle => 'Sua primeira foto inicia a contagem.';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotos',
      one: '1 foto',
      zero: 'Sem fotos',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Frente';

  @override
  String get poseSide => 'Lado';

  @override
  String get poseBack => 'Costas';

  @override
  String get photoEvery => 'LEMBRE-ME';

  @override
  String photoEveryDays(int n) {
    return 'A cada $n dias';
  }

  @override
  String get photoEveryOff => 'Nunca';

  @override
  String get timelineEvery => 'AGRUPAR A CADA';

  @override
  String get custom => 'Outro';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Proxima foto em $n dias',
      one: 'Proxima foto amanhã',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Devendo uma foto: tire uma hoje mesmo';

  @override
  String get addTodayPhotos => 'ADICIONAR AS FOTOS DE HOJE';

  @override
  String posePhoto(String pose) {
    return 'foto de $pose';
  }

  @override
  String get compare => 'COMPARE';

  @override
  String get compareNeedTwo =>
      'Fotografe a mesma pose em dois dias diferentes e compare elas aqui.';

  @override
  String dayNumber(int n) {
    return 'Dia $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias de diferença',
      one: '1 dia de diferença',
      zero: 'Mesmo dia',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Apague este dia';

  @override
  String get deleteDayBody => 'As fotos vão embora, para sempre.';

  @override
  String get timelinePhotos => 'Fotos';

  @override
  String get timelineBody => 'Mapa muscular';

  @override
  String get timelineBodyEmpty =>
      'Registre uma sessão e seu mapa muscular começará a ser preenchido aqui, sem precisar de fotos.';

  @override
  String get timelineBodyHint =>
      'Construído a partir de suas séries, nada de uploads.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sessões',
      one: '1 sessão',
      zero: 'Sem sessões',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Fotos de progresso';

  @override
  String get notifPhotoChannelWhy =>
      'Um lembrete para quando a próxima foto de progresso estiver próxima.';

  @override
  String get notifPhotoTitle => 'Chegou a hora da sua foto de progresso';

  @override
  String notifPhotoBody(int n) {
    return '$n Dias desde a última. Mesma pose, mesma luz.';
  }

  @override
  String get share => 'COMPARTILHAR';

  @override
  String get sharePick => 'O que você quer mostrar?';

  @override
  String get shareStreak => 'Sequência e consistência';

  @override
  String get shareBody => 'Músculos trabalhados';

  @override
  String get shareCompare => 'Antes e depois';

  @override
  String get shareHint =>
      'O cartão é criado no seu celular. Nada sai de lá até que você escolha para onde vai.';

  @override
  String get shareFailed => 'O cartão não pôde ser construído.';

  @override
  String get shareWeekOf => 'ÚLTIMOS 7 DIAS';

  @override
  String get shareStreakLabel => 'SEQUÊNCIA DE DIAS';

  @override
  String get shareSessionsLabel => 'SESSÕES';

  @override
  String get shareVolumeLabel => 'VOLUME';

  @override
  String get restForExercise => 'DESCANSO PARA ESTE EXERCÍCIO';

  @override
  String get restUsingDefault => 'Usando seu padrão';

  @override
  String get restCustom => 'Só para este';

  @override
  String get setType => 'TIPO DE SÉRIE';

  @override
  String get setTypeNormal => 'Trabalho';

  @override
  String get setTypeWarmup => 'Aquecimento';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeFailure => 'Até a falha';

  @override
  String get addWarmup => 'AQUECIMENTO';

  @override
  String platesPerSide(String plates) {
    return 'Por lado: $plates';
  }

  @override
  String get howTo => 'PASSO A PASSO';

  @override
  String get similar => 'SEMELHANTE';

  @override
  String get primaryLabel => 'PRIMÁRIO';

  @override
  String get secondaryLabel => 'SECUNDÁRIO';

  @override
  String get none => 'Nenhum';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n séries',
      one: '$n série',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v de volume';
  }

  @override
  String get weeklyPlan => 'PLANO SEMANAL';

  @override
  String get yourRoutines => 'SUAS ROTINAS';

  @override
  String get noRoutines =>
      'Ainda não há rotinas. Crie uma e adicione seus exercícios.';

  @override
  String get newRoutine => 'NOVA ROTINA';

  @override
  String get routineName => 'Nome da rotina';

  @override
  String get schedule => 'PROGRAMAÇÃO';

  @override
  String get addFromList => 'Adicione exercícios da lista abaixo.';

  @override
  String get addExercises => 'Adicionar exercícios';

  @override
  String get deleteRoutine => 'Excluir esta rotina?';

  @override
  String exercisesWithCount(int n) {
    return 'EXERCÍCIOS · $n';
  }

  @override
  String setDay(String day) {
    return 'DEFINIR $day';
  }

  @override
  String get newRoutineName => 'Nova rotina';

  @override
  String get dragToReorder =>
      'Arrasta a pega de pontos para reordenar: é a ordem em que treinas.';

  @override
  String reorderHandle(String name) {
    return 'Reordenar $name';
  }

  @override
  String get removeFromRoutine => 'Remover da rotina';

  @override
  String get dropExercise => 'Deseja remover este exercício?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" sai deste treino. Nenhum registro será perdido';
  }

  @override
  String get drop => 'Remover';

  @override
  String get resetData => 'Excluir todos os meus dados';

  @override
  String get resetTitle => 'Excluir tudo?';

  @override
  String get resetBody =>
      'Sessões, registros, rotinas, notas e perfil. Isso não pode ser desfeito: exporte um backup primeiro, caso queira mantê-lo';

  @override
  String get resetConfirm => 'Excluir tudo';

  @override
  String get resetDone => 'Todos os dados excluídos';

  @override
  String get support => 'SUPORTE';

  @override
  String get reportBug => 'Relatar um bug';

  @override
  String get requestFeature => 'Solicitar um recurso';

  @override
  String get starOnGithub => 'Marcar como favorito no GitHub';

  @override
  String get buyCoffee => 'Me pague um café';

  @override
  String get cantOpenLink => 'Não foi possível abrir o link';

  @override
  String get theme => 'Tema';

  @override
  String get darkTheme => 'Escuro';

  @override
  String get lightTheme => 'Claro';

  @override
  String get amoledTheme => 'Preto AMOLED';

  @override
  String get editDuration => 'Duração do treino';

  @override
  String get sessionName => 'Nome do treino';

  @override
  String get nameWorkout => 'Dar nome';

  @override
  String get sessionNameHint => 'ex.: Pernas, Empurrar, Corpo inteiro';

  @override
  String get secondaryPickHint =>
      'Toque nos outros músculos que este exercício trabalha.';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get unitsLabel => 'Unidades';

  @override
  String get restTimer => 'Descanso';

  @override
  String get alarmBlockedTitle => 'Notificações desativadas';

  @override
  String get alarmBlockedBody =>
      'O alarme de descanso não tocará com a tela bloqueada';

  @override
  String get alarmBlockedAction => 'ATIVAR';

  @override
  String get alarmSound => 'Som do alarme';

  @override
  String get alarmDefaultName => 'Padrão';

  @override
  String get alarmSoundHint => 'Use o seu próprio som, até 15 segundos';

  @override
  String get alarmChoose => 'Escolha um som…';

  @override
  String get alarmPreview => 'Reproduzir som atual';

  @override
  String get alarmReset => 'Redefinir para o padrão';

  @override
  String get alarmTooLong => 'Esse som tem mais de 15 segundos';

  @override
  String get alarmInvalid => 'Não foi possível ler esse arquivo de áudio';

  @override
  String alarmChanged(String name) {
    return 'Som do alarme definido como «$name»';
  }

  @override
  String get alarmChangedDefault => 'Voltar ao som padrão';

  @override
  String get addActivityWidget => 'Adicionar widget de atividade';

  @override
  String get addStatsWidget => 'Adicionar widget de estatísticas';

  @override
  String get pinUnsupported =>
      'Adicione-o pelo menu de widgets da tela inicial';

  @override
  String get background => 'Fundo';

  @override
  String get bgNone => 'Nenhum';

  @override
  String get bgDots => 'Pontos';

  @override
  String get bgGrid => 'Grade';

  @override
  String get exportCsv => 'Exportar treinos (CSV)';

  @override
  String get exportBackup => 'Exportar backup (JSON)';

  @override
  String get importBackup => 'Importar backup';

  @override
  String get importHint =>
      'Escolha um backup .json exportado do GymMane. Isso substituirá seus dados atuais.';

  @override
  String get import => 'Importar';

  @override
  String get chooseFile => 'Escolher arquivo';

  @override
  String get importFromApp => 'Importar de outro aplicativo';

  @override
  String get importUnknownFormat =>
      'Esse arquivo precisa de colunas de data, exercício, repetições e peso';

  @override
  String get importZipNoWeights => 'Esse zip não contém nenhum arquivo de peso';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pesagem importadas',
      one: '$n pesagem importada',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Não foi possível ler esse arquivo';

  @override
  String get importUnitTitle => 'Em qual unidade esse arquivo está?';

  @override
  String get importUnitBody =>
      'Esta exportação não indica em qual unidade os pesos estão.';

  @override
  String get importNothing => 'Nada novo para importar';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sessões importadas',
      one: '$n sessão importada',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'Sobre GymMane';

  @override
  String get yourProfile => 'SEU PERFIL';

  @override
  String get autofills => 'Preenche automaticamente as calculadoras';

  @override
  String get onbUnitsWhy =>
      'Para pesos, medidas e distâncias. Podes mudar quando quiseres nas Definições.';

  @override
  String get nameLabel => 'NOME';

  @override
  String get sexLabel => 'SEXO';

  @override
  String get macroProtein => 'PROTEÍNA';

  @override
  String get macroCarbs => 'CARBOIDRATOS';

  @override
  String get macroFat => 'GORDURA';

  @override
  String get male => 'Masculino';

  @override
  String get female => 'Feminino';

  @override
  String get ageLabel => 'IDADE';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'ALTURA';

  @override
  String get weightLabel => 'PESO';

  @override
  String get weeklyGoal => 'META SEMANAL';

  @override
  String get activityLabel => 'ATIVIDADE';

  @override
  String get addPhoto => 'Adicionar uma foto';

  @override
  String get removePhoto => 'Remover foto';

  @override
  String get takePhoto => 'Tirar uma foto';

  @override
  String get chooseGallery => 'Escolher da galeria';

  @override
  String get backupImported => 'Backup importado';

  @override
  String get backupFailed => 'Não foi possível ler esse backup';

  @override
  String get nothingToExport =>
      'Ainda não há nada para exportar: registre uma sessão primeiro';

  @override
  String calculatorsCount(int n) {
    return '$n calculadoras para o seu treinamento';
  }

  @override
  String get result => 'RESULTADO';

  @override
  String get weightLifted => 'PESO LEVANTADO';

  @override
  String get repsPerformed => 'REPETIÇÕES REALIZADAS';

  @override
  String get neck => 'PESCOÇO';

  @override
  String get waist => 'CINTURA';

  @override
  String get hip => 'QUADRIL (mulheres)';

  @override
  String get targetWeight => 'PESO ALVO';

  @override
  String get workingWeight => 'PESO DE TREINO';

  @override
  String get activityLevel => 'NÍVEL DE ATIVIDADE';

  @override
  String get barWeight => 'PESO DA BARRA';

  @override
  String get perSide => 'POR LADO';

  @override
  String get justTheBar => 'Apenas a barra.';

  @override
  String perSideCount(int n) {
    return '× $n por lado';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'IMC';

  @override
  String get toolNameCal => 'Calorias';

  @override
  String get toolNameBf => 'Gordura corporal';

  @override
  String get toolNamePlate => 'Discos';

  @override
  String get toolNameWarmup => 'Aquecimento';

  @override
  String get toolTitleRm => 'Calculadora de 1RM';

  @override
  String get toolTitleBmi => 'Calculadora de IMC';

  @override
  String get toolTitleCal => 'Calorias e macros';

  @override
  String get toolTitleBf => '% de gordura corporal';

  @override
  String get toolTitlePlate => 'Calculadora de pesos';

  @override
  String get toolTitleWarmup => 'Séries de aquecimento';

  @override
  String get toolHintRm =>
      'Máximo estimado para 1 repetição (fórmula de Epley)';

  @override
  String get toolHintCal => 'Manutenção diária estimada';

  @override
  String get toolHintBf => 'Estimativa pelo método da Marinha dos EUA';

  @override
  String get toolHintPlate => 'Peso total da barra';

  @override
  String get toolHintWarmup => 'Meta de peso de trabalho';

  @override
  String get toolDescRm => 'Máximo estimado para uma repetição';

  @override
  String get toolDescBmi => 'Índice de massa corporal';

  @override
  String get toolDescCal => 'Calorias e macros';

  @override
  String get toolDescBf => 'Porcentagem de gordura corporal';

  @override
  String get toolDescPlate => 'Calculadora de discos de barra';

  @override
  String get toolDescWarmup => 'Séries de aquecimento';

  @override
  String get bmiUnderweight => 'Abaixo do peso';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOverweight => 'Excesso de peso';

  @override
  String get bmiObese => 'Obesidade';

  @override
  String get actSedentary => 'Sedentário';

  @override
  String get actLight => 'Leve';

  @override
  String get actActive => 'Ativo';

  @override
  String get actModerate => 'Moderado';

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
  String get muscleChest => 'Peito';

  @override
  String get muscleBack => 'Costas';

  @override
  String get muscleLowerBack => 'Lombar';

  @override
  String get muscleShoulders => 'Ombros';

  @override
  String get muscleBiceps => 'Bíceps';

  @override
  String get muscleTriceps => 'Tríceps';

  @override
  String get muscleForearm => 'Antebraço';

  @override
  String get muscleTrapezius => 'Trapézio';

  @override
  String get muscleAbdomen => 'Abdômen';

  @override
  String get muscleObliques => 'Oblíquos';

  @override
  String get muscleQuads => 'Quadríceps';

  @override
  String get muscleHamstrings => 'Isquiotibiais';

  @override
  String get muscleGlutes => 'Glúteos';

  @override
  String get muscleCalves => 'Panturrilhas';

  @override
  String get mgChest => 'Peito';

  @override
  String get mgBack => 'Costas';

  @override
  String get mgLegs => 'Pernas';

  @override
  String get mgShoulders => 'Ombros';

  @override
  String get mgArms => 'Braços';

  @override
  String get mgCore => 'Tronco';

  @override
  String get equipBarbell => 'Barra';

  @override
  String get equipDumbbell => 'Halteres';

  @override
  String get equipCable => 'Cabo';

  @override
  String get equipMachine => 'Aparelho';

  @override
  String get equipBodyweight => 'Peso corporal';

  @override
  String get equipWeighted => 'Com peso';

  @override
  String get equipBand => 'Faixa elástica';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Argolas';

  @override
  String get equipOther => 'Outros';

  @override
  String get diffBeginner => 'Iniciante';

  @override
  String get diffAdvanced => 'Avançado';

  @override
  String get diffIntermediate => 'Intermediário';

  @override
  String get about => 'SOBRE';

  @override
  String version(String v) {
    return 'Versão $v';
  }

  @override
  String get freeForever => 'Gratuito para sempre';

  @override
  String get freeForeverWhy =>
      'Sem assinatura, sem anúncios, nada bloqueado por um paywall.';

  @override
  String get fullyOffline => 'Totalmente offline';

  @override
  String get fullyOfflineWhy =>
      'Sem conta, sem servidores. Seu treino nunca sai deste celular.';

  @override
  String get yoursToTake => 'Seus dados são seus';

  @override
  String get yoursToTakeWhy =>
      'Exporte-os para CSV quando quiser e apague tudo com um único toque.';

  @override
  String get whatsInside => 'O QUE HÁ DENTRO';

  @override
  String exercisesInside(int n) {
    return '$n exercícios';
  }

  @override
  String get exercisesInsideWhy =>
      'Todos com animação e instruções passo a passo.';

  @override
  String get calculatorsInside => '12 calculadoras';

  @override
  String get calculatorsInsideWhy =>
      '1RM, pesos, IMC, calorias, gordura corporal, FFMI, aquecimento, carga por RPE e pontuações de força DOTS e Wilks, tudo com fórmulas publicadas.';

  @override
  String get mathInside => 'Matemática honesta';

  @override
  String get mathInsideWhy =>
      'Volume, recordes e sequências vêm das suas próprias séries. Nada aqui é falso.';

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
  String get streakCaps => 'SÉRIE';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'dias',
      one: 'dia',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'REINICIAR';

  @override
  String get welcomeKicker => 'BEM-VINDO AO';

  @override
  String get welcomeBlurb =>
      'Tudo fica no seu celular. Sem conta, sem internet, sem nada para pagar.';

  @override
  String get welcomeStart => 'COMECE AGORA';

  @override
  String onbStep(int i, int n) {
    return 'PASSO $i DE $n';
  }

  @override
  String get onbNameTitle => 'Como podemos chamá-lo(a)?';

  @override
  String get onbNameHint => 'Seu nome';

  @override
  String get onbPhotoAdd => 'Adicionar foto';

  @override
  String get onbPhotoChange => 'Trocar foto';

  @override
  String get onbPhotoTitle => 'Coloque um rosto no seu perfil';

  @override
  String get onbPhotoWhy =>
      'Opcional. Fica no celular e você pode trocar quando quiser pelo perfil.';

  @override
  String get onbPhotoLater => 'MAIS TARDE';

  @override
  String get onbNameWhy =>
      'Usado apenas para cumprimentá-lo(a). Nunca sai do seu celular.';

  @override
  String get onbBodyTitle => 'Alguns números';

  @override
  String get onbBodyWhy =>
      'Eles alimentam as calculadoras. Você pode alterá-los a qualquer momento nas Configurações.';

  @override
  String get onbGoalTitle => 'Com que frequência você treina?';

  @override
  String get onbGoalWhy =>
      'Define sua meta semanal. Seja honesto, não ambicioso.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sessões por semana',
      one: '$n sessão por semana',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Quilos ou libras?';

  @override
  String get next => 'PRÓXIMO';

  @override
  String get back => 'VOLTAR';

  @override
  String get skip2 => 'Pular';

  @override
  String get madeWithLoveBy => 'FEITO COM AMOR POR';

  @override
  String get sourceCode => 'CÓDIGO-FONTE';

  @override
  String get suggested => 'SUGERIDO';

  @override
  String get results => 'RESULTADOS';

  @override
  String get noMatches => 'Nenhum exercício corresponde a essa pesquisa.';

  @override
  String get tapToEdit =>
      'Toque no lápis para consertar uma entrada ou na lixeira para removê-la.';

  @override
  String get editEntry => 'Editar';

  @override
  String get editEntryHint =>
      'Ajuste as repetições ou o peso de qualquer série.';

  @override
  String get removeSet => 'Remover série';

  @override
  String get continueWorkout => 'CONTINUAR';

  @override
  String get continueWorkoutBody =>
      'O treino volta a ficar em andamento, com as séries já concluídas. Finalizá-lo novamente o salva no dia original.';

  @override
  String get addBodyWidget => 'Adicionar widget do mapa muscular';

  @override
  String get repsOnly => 'Somente repetições';

  @override
  String get repsOnlyHint => 'Registre este exercício sem peso.';

  @override
  String get eachSide => 'Cada lado';

  @override
  String get eachSideHint =>
      'O tempo corre uma vez por lado e o descanso começa depois dos dois.';

  @override
  String get useDefaultArt => 'Voltar à arte padrão';

  @override
  String daysShort(int n) {
    return '${n}d';
  }

  @override
  String get focusCard => 'O foco de hoje';

  @override
  String get autoAdvance => 'Avançar ao próximo sozinho';

  @override
  String get keepScreenOn => 'Manter a tela ligada durante o treino';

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
  String get lockWorkout => 'Bloquear a tela';

  @override
  String get unlockWorkout => 'Desbloquear';

  @override
  String get holdToUnlock => 'Pressione para desbloquear';

  @override
  String get liveChannel => 'Treino em andamento';

  @override
  String get liveChannelWhy =>
      'Mostra o exercício, a série e o descanso enquanto treina';

  @override
  String liveSet(int n, int total) {
    return 'Série $n de $total';
  }

  @override
  String get liveResting => 'Descansando';

  @override
  String get liveAllDone => 'Séries concluídas';

  @override
  String get autoAdvanceHint => 'Avança após a última série';

  @override
  String get placePlates => 'Discos e barra';

  @override
  String get platesAll => 'Tudo disponível';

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
  String get platePairs => 'PARES';

  @override
  String plateAchievable(String w) {
    return 'O mais perto que consegue carregar: $w';
  }

  @override
  String get autoWarmup => 'Começar com aquecimento';

  @override
  String get autoWarmupHint =>
      'Adiciona as séries de aquecimento ao abrir o treino.';

  @override
  String get trainReminder => 'Aviso para treinar';

  @override
  String get trainReminderHint =>
      'Um aviso nesta hora, só nos dias com rotina planejada.';

  @override
  String get reminderExactTime => 'Hora exata';

  @override
  String get toastSoundSetting => 'Som dos avisos';

  @override
  String get toastSoundHint => 'Um toque suave a cada aviso';

  @override
  String get notifTrainChannel => 'Aviso para treinar';

  @override
  String get notifTrainChannelWhy =>
      'Um toque para treinar nos dias que planejou.';

  @override
  String get notifTrainTitle => 'Hora de treinar';

  @override
  String get notifTrainBody => 'A sua rotina está te esperando.';

  @override
  String get planIntro =>
      'Faça-me uma rotina de treino usando só os exercícios desta lista.';

  @override
  String get planFormat => 'Responda só em JSON, seguindo este formato:';

  @override
  String get planNothing =>
      'Nenhum exercício desse arquivo está na sua biblioteca';

  @override
  String get planFailed => 'Esse arquivo não é formatado em uma rotina aceita';

  @override
  String get routineGroup => 'Grupo';

  @override
  String get newGroup => 'Novo grupo';

  @override
  String get noGroup => 'Sem grupo';

  @override
  String get groupNameHint => 'Empurrar / Puxar / Pernas, 5×5…';

  @override
  String get filters => 'Filtros';

  @override
  String get setsPlannedHint =>
      'Escolha quantas séries quer de cada um. O treino abre com elas prontas.';

  @override
  String get nextTime => 'PRÓXIMO';

  @override
  String get nextHold => 'o mesmo peso até completar todas as repetições';

  @override
  String get bgPhoto => 'A sua foto';

  @override
  String get bgPhotoPick => 'Escolher uma foto';

  @override
  String get bgPhotoChange => 'Mudar a foto';

  @override
  String get bgPhotoRemove => 'Tirar a foto';

  @override
  String get bgDim => 'QUANTO ESCURECE';

  @override
  String get dimSoft => 'Suave';

  @override
  String get dimMedium => 'Média';

  @override
  String get dimStrong => 'Forte';

  @override
  String get bgPhotoHint =>
      'Fica atrás de tudo, escurecida, para o app continuar legível.';

  @override
  String get reminderSmart => 'Inteligente';

  @override
  String get reminderFixed => 'Hora fixa';

  @override
  String get reminderSmartHint =>
      'Usa os dias e a hora em que você costuma treinar e não notifica se você já treinou nesse dia.';

  @override
  String get reminderSmartEmpty =>
      'Treine mais algumas vezes o app vai aprender a sua rotina.';

  @override
  String habitFocus(String day) {
    return 'o que costuma fazer às $day';
  }

  @override
  String get duplicateRoutine => 'Duplicar a rotina';

  @override
  String copySuffix(String name) {
    return '$name (cópiar)';
  }

  @override
  String get saveAsRoutine => 'GUARDAR COMO ROTINA';

  @override
  String get savedAsRoutine => 'Guardada como rotina';

  @override
  String get templates => 'Planos prontos';

  @override
  String get templatesHint =>
      'Programas clássicos, montados com a sua biblioteca. Depois Poderá mudar tudo.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rotinas adicionadas',
      one: '$n rotina adicionada',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody =>
      'Três dias de corpo inteiro por semana. Por onde se começa.';

  @override
  String get tplPpl =>
      'Empurrar, puxar e pernas. Três ou seis dias por semana.';

  @override
  String get tplArnold =>
      'Peito e costas, ombros e braços, pernas. O clássico split de seis dias.';

  @override
  String get tplUpperlower => 'Superior e inferior, quatro dias por semana.';

  @override
  String get tplStronglifts =>
      'Dois treinos, cinco séries de cinco, alternados.';

  @override
  String get tplStartingstrength =>
      'Agachamento em todos, dois treinos que se alternam.';

  @override
  String get tplHome => 'Só uma barra para se pendurar e o chão.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias',
      one: '$n dia',
    );
    return '$_temp0';
  }

  @override
  String get logRpe => 'Registar o esforço (RPE)';

  @override
  String get rpeHint =>
      '10 é não conseguir fazer mais nenhuma repetição; 8, é que sobravam duas.';

  @override
  String get superset => 'Supersérie';

  @override
  String get supersetLink => 'Encadear com o próximo';

  @override
  String get supersetUnlink => 'Separar do próximo';

  @override
  String get supersetHint =>
      'Sem descanso entre exercícios encadeados: passa logo ao próximo.';

  @override
  String get jumpSet => 'Série em salto';

  @override
  String get jumpSetHint =>
      'Descanse também depois de cada exercício encadeado e passe ao próximo.';

  @override
  String get jumpSetLink => 'Transformar em série em salto';

  @override
  String get aiRoutine => 'Rotina com IA';

  @override
  String get aiIntro =>
      'O GymMane não fala com nenhuma IA. Você copia a sua lista de exercícios, cola no assistente que a usa e traz a resposta de volta. Do seu celular não sai nada sozinho.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nomes não estavam na sua biblioteca',
      one: '1 nome não estava na sua biblioteca',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv =>
      'Qualquer outro CSV com data, exercício, repetições e peso';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'Precisa de outro app? Peça-me';

  @override
  String get awardFirstStepName => 'Primeiro passo';

  @override
  String get awardFirstStepLine =>
      'Bem-vindo ao GymMane. Esta é por conta da casa.';

  @override
  String get awardFirstWorkoutName => 'Primeiro treino';

  @override
  String get awardFirstWorkoutLine =>
      'O primeiro já está registado. Esse é a parte difícil.';

  @override
  String get awardFirstRoutineName => 'Primeira rotina';

  @override
  String get awardFirstRoutineLine => 'Já tem um plano para voltar.';

  @override
  String get awardFirstRecordName => 'Primeiro recorde';

  @override
  String get awardFirstRecordLine =>
      'Superou a sua melhor marca num exercício.';

  @override
  String get awardStreak3Name => 'Três seguidos';

  @override
  String get awardStreak3Line => 'Três dias seguidos. É assim que se começa.';

  @override
  String get awardTonne1Name => 'Uma tonelada';

  @override
  String get awardTonne1Line =>
      'Mil quilos levantados entre todas as suas séries.';

  @override
  String get awardSets100Name => 'Cem séries';

  @override
  String get awardSets100Line => 'Cem séries concluídas, uma a uma.';

  @override
  String get awardHours10Name => 'Dez horas';

  @override
  String get awardHours10Line => 'Dez horas de treino cronometradas.';

  @override
  String get awardWorkouts50Name => 'Cinquenta treinos';

  @override
  String get awardWorkouts50Line => 'Cinquenta sessões nas suas costas.';

  @override
  String get awardHours50Name => 'Cinquenta horas';

  @override
  String get awardHours50Line => 'Cinquenta horas dentro da academia.';

  @override
  String get awardsTitle => 'Medalhas';

  @override
  String get yearTitle => 'O teu ano';

  @override
  String get yearBestMonth => 'Melhor mês';

  @override
  String get yearMonths => 'meses';

  @override
  String get awardSpinHint => 'Arraste a medalha para girá-la';

  @override
  String get awardUnlocked => 'Nova conquista desbloqueada';

  @override
  String get awardNice => 'Boa!';

  @override
  String get awardSaveImage => 'Guardar imagem';

  @override
  String get awardSaved => 'Guardada na sua galeria';

  @override
  String get awardStreak7Name => 'Sete dias';

  @override
  String get awardStreak7Line => 'Uma semana inteira sem falhar um dia.';

  @override
  String get awardStreak30Name => 'Trinta dias';

  @override
  String get awardStreak30Line => 'Um mês seguido. Agora já é hábito.';

  @override
  String get awardWorkouts100Name => 'Cem treinos';

  @override
  String get awardWorkouts100Line =>
      'Cem sessões registradas do início ao fim.';

  @override
  String get awardTonnes100Name => 'Cem toneladas';

  @override
  String get awardTonnes100Line => 'Tudo o que você levantou soma 100.000 kg.';

  @override
  String get awardSets1000Name => 'Mil séries';

  @override
  String get awardSets1000Line => 'Série a série, até mil.';

  @override
  String get profile => 'Perfil';

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get pickBadge => 'Selo';

  @override
  String get statWorkouts => 'Treinos';

  @override
  String get statTrained => 'Treinada';

  @override
  String get statSets => 'Séries';

  @override
  String get statLifted => 'Levantado';

  @override
  String get statStreak => 'Sequência';

  @override
  String get statDays => 'dias';

  @override
  String get unitHours => 'h';

  @override
  String get unitDays => 'dias';

  @override
  String get snapshots => 'Fotos';

  @override
  String get snapNow => 'Tirar uma';

  @override
  String get addCover => 'Adicionar capa';

  @override
  String get addTodayWidget => 'Hoje: feito ou não';

  @override
  String get photosCard => 'Suas fotos';

  @override
  String get handleLabel => 'Nome de usuário';

  @override
  String get setupTitle =>
      'Preencha isto e o resto da página se preenche sozinho';

  @override
  String get setupHint =>
      'Cada número daqui vem do que você registra. Nada é enviado a lugar nenhum.';

  @override
  String get setupWorkout => 'Registre seu primeiro treino';

  @override
  String get setupWeight => 'Anote seu peso';

  @override
  String get setupMeasures => 'Tire suas medidas';

  @override
  String get setupPhoto => 'Tire sua primeira foto de progresso';

  @override
  String get progressTitle => 'Progresso';

  @override
  String get tileVolume30 => 'Volume · 30d';

  @override
  String get tileAddWeight => 'Anote o seu';

  @override
  String get heatToneTitle => 'Cor do mapa';

  @override
  String get heatToneHint => 'Só muda como a grade e o corpo são pintados.';

  @override
  String get thisWeekTitle => 'Esta semana';

  @override
  String get momentsEmptyTitle => 'Ainda não há nada aqui';

  @override
  String get deletePhotoTitle => 'Apagar esta foto?';

  @override
  String get deletePhotoBody => 'Vai embora para sempre.';

  @override
  String get awardsEarned => 'Conquistadas';

  @override
  String get awardsLocked => 'A conquistar';

  @override
  String get awardStreak100Name => 'Cem dias';

  @override
  String get awardWorkouts10Name => 'Dez treinos';

  @override
  String get awardWorkouts10Line => 'Os dez primeiros são os que decidem.';

  @override
  String get awardWorkouts365Name => 'Trezentos e sessenta e cinco';

  @override
  String get awardWorkouts365Line =>
      'Um treino para cada dia do ano, registrados um a um.';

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
  String get awardTonnes10Name => 'Dez toneladas';

  @override
  String get awardTonnes10Line => 'Dez mil quilos já passaram pelas suas mãos.';

  @override
  String get awardHours100Name => 'Cem horas';

  @override
  String get awardHours100Line =>
      'Cem horas debaixo da barra, cronômetro na mão.';

  @override
  String awardWonOn(String date) {
    return 'Conquistada em $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Dourado',
      'blue': 'Azul',
      'green': 'Verde',
      'other': 'Selo',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Desde $date';
  }

  @override
  String levelShort(int n) {
    return 'Nível $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treinos para o nível $next',
      one: '1 treino para o nível $next',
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
      'mono': 'Cinza',
      'other': 'Cor',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n séries';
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
    return '$n selecionadas';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'Apagar $n fotos?';
  }

  @override
  String get momentsEmptyHint =>
      'Fotografe a academia, o quadro, como montou a barra… o que quiser lembrar. Ficam no seu celular e só você vê.';

  @override
  String get awardStreak100Line =>
      'Cem dias seguidos. Isso já não é motivação, é quem você é.';

  @override
  String get coverLabel => 'CAPA';

  @override
  String get removeCover => 'Tirar capa';

  @override
  String get startTitle => 'Iniciar treino';

  @override
  String get logTitle => 'Registrar um treino';

  @override
  String get logHint => 'Sem cronômetro, só preencha o que você fez.';

  @override
  String get orStartFrom => 'Ou comece por';

  @override
  String get pickExercisesOption => 'Escolher exercícios';

  @override
  String get chooseFocusOption => 'Escolher por músculos';

  @override
  String get plannedRoutine => 'PLANEJADA';

  @override
  String get logWorkoutAction => 'REGISTRAR UM TREINO';

  @override
  String get logging => 'REGISTRANDO';

  @override
  String get placesLabel => 'Meus locais';

  @override
  String get undo => 'Desfazer';

  @override
  String get deleteSet => 'Excluir série';

  @override
  String get setDeleted => 'Série excluída';

  @override
  String get removeWarmup => 'Tirar aquecimento';

  @override
  String get addWeightAction => 'Adicionar peso';

  @override
  String get workoutOverview => 'Este treino';

  @override
  String get allExercisesShort => 'Todos';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total séries';
  }

  @override
  String get nowLabel => 'Agora';

  @override
  String get deleteWorkout => 'Excluir treino';

  @override
  String get deleteWorkoutBody =>
      'Este treino e todas as suas séries serão removidos do histórico.';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeAutoHint => 'Segue o celular';

  @override
  String get demoSizeTitle => 'Demonstração durante o treino';

  @override
  String get demoLarge => 'Grande';

  @override
  String get demoSmall => 'Pequena';

  @override
  String get demoOff => 'Oculta';

  @override
  String get demoLoopTitle => 'Animação da demo';

  @override
  String get demoLoopAlways => 'Em loop';

  @override
  String get demoLoopShort => '10 segundos';

  @override
  String get demoLoopHint =>
      'Mexe-se durante cerca de 10 segundos e para na posição inicial. Toca na demo para a voltar a ver.';

  @override
  String get alarmStyleTitle => 'Quando o descanso acaba';

  @override
  String get alarmStyleLoud => 'Tocar sempre';

  @override
  String get alarmStyleQuiet => 'Respeitar o modo silencioso';

  @override
  String get alarmStyleVibrate => 'Só vibrar';

  @override
  String get alarmStyleHint =>
      '«Tocar sempre» usa o volume de alarme, mesmo no silencioso. «Respeitar o modo silencioso» usa o volume de notificações e, com o celular no mudo, só vibra.';

  @override
  String get suggestedPicks => 'Sugeridos para você';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get suggestInWorkouts => 'Sugerir em treinos rápidos';

  @override
  String get suggestInWorkoutsHint =>
      'Desligado, não aparece nas sugestões. Você ainda pode adicioná-los manualmente.';

  @override
  String get onbPlaceTitle => 'Onde você treina?';

  @override
  String get onbPlaceWhy =>
      'Marque todos os lugares onde você treina. Só vamos sugerir o que dá para fazer em cada um.';

  @override
  String get onbPlaceGear => 'O que você tem lá?';

  @override
  String distanceCol(String unit) {
    return 'DISTÂNCIA ($unit)';
  }

  @override
  String get timeCol => 'TEMPO';

  @override
  String get timePerSideCol => 'TEMPO / LADO';

  @override
  String get timeMinutesTitle => 'Tempo (minutos)';

  @override
  String get timeSecondsTitle => 'Tempo (segundos)';

  @override
  String distanceTitle(String unit) {
    return 'Distância ($unit)';
  }

  @override
  String get holdLabel => 'Segure';

  @override
  String get stopLabel => 'Parar';

  @override
  String startHold(String time) {
    return 'Começar · $time';
  }

  @override
  String get exerciseTypeLabel => 'Registrar por';

  @override
  String get typeReps => 'Repetições e peso';

  @override
  String get typeTime => 'Tempo';

  @override
  String get typeCardio => 'Distância e tempo';

  @override
  String get exerciseTypeHint =>
      'Cardio, como correr ou nadar, registra distância e tempo. Isometrias, como a prancha, só tempo.';

  @override
  String get howToLabel => 'Passo a passo (opcional)';

  @override
  String get howToHint => 'Um passo por linha';

  @override
  String get editExercise => 'Editar exercício';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get noStepsYet =>
      'Ainda não há passos. Escreva os seus para lembrar como você faz.';

  @override
  String get addSteps => 'Escrever os passos';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo =>
      'Uma série normal. Conta para o volume e para os recordes.';

  @override
  String get setTypeWarmupInfo =>
      'Séries leves para aquecer. Não contam para o volume nem para os recordes.';

  @override
  String get setTypeDropInfo =>
      'Logo a seguir a uma série, baixa o peso e continua sem descansar.';

  @override
  String get setTypeFailureInfo =>
      'Continua até não conseguires mais uma repetição limpa. Regista as que fizeste mesmo.';

  @override
  String get setTypeRestPauseInfo =>
      'Descansa 10 a 20 segundos depois da série e tira mais algumas repetições.';

  @override
  String get planFormatNotes =>
      'Use os nomes dos exercícios exatamente como aparecem na lista. \"sets\", \"reps\", \"weight\" (na unidade indicada), \"rest\" em segundos e \"days\" são opcionais. \"superset\": true liga um exercício ao seguinte. Para várias semanas, agrupe as rotinas dentro de \"weeks\" como no segundo exemplo.';

  @override
  String get planSets => 'Planejar séries';

  @override
  String get planSetsHint =>
      'Escolha o tipo, as repetições e o peso de cada série. Deixe o peso em Auto para partir da última sessão.';

  @override
  String get planHintReps =>
      'Escolha o tipo e as repetições de cada série. Auto parte da última sessão.';

  @override
  String get planHintTime =>
      'Escolha o tipo e o tempo de cada série. Auto parte da última sessão.';

  @override
  String get planHintTimeWeight =>
      'Escolha o tipo, o tempo e o peso de cada série. Auto parte da última sessão.';

  @override
  String get planHintCardio =>
      'Escolha a distância e o tempo de cada série. Auto parte da última sessão.';

  @override
  String get timeOnly => 'Somente tempo';

  @override
  String get autoValue => 'Auto';

  @override
  String get clearPlan => 'Limpar o plano';

  @override
  String get shareRoutine => 'Compartilhar rotina';

  @override
  String get shareWeek => 'Compartilhar minha semana';

  @override
  String get shareWeekHint => 'Todas as suas rotinas e o dia de cada uma.';

  @override
  String shareMessage(String name) {
    return '$name: abra o arquivo com o GymMane para adicionar.';
  }

  @override
  String get importRoutines => 'Importar rotinas';

  @override
  String get importPasteHint =>
      'Cole aqui: Uma rotina compartilhada do GymMane, a resposta de uma IA, um JSON ou CSV.';

  @override
  String get pasteAction => 'Colar';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rotinas',
      one: '1 rotina',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Usar também o plano semanal';

  @override
  String get useTheirScheduleHint =>
      'Os dias que ele traz substituem o que você tem planejado neles.';

  @override
  String get addToMyRoutines => 'Adicionar às minhas rotinas';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rotinas adicionadas',
      one: '1 rotina adicionada',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Não há nada aqui que o GymMane possa importar';

  @override
  String get aiStepCopy =>
      'Copie o pedido. Ele leva sua lista de exercícios e o formato que o GymMane lê.';

  @override
  String get aiStepAsk =>
      'Cole em qualquer IA e diga o que quer: dias por semana, objetivo, quantas semanas.';

  @override
  String get aiStepPaste =>
      'Cole a resposta aqui embaixo e importe. Sem precisar de arquivo.';

  @override
  String get copyForAi => 'Copiar para a IA';

  @override
  String get copiedDone => 'Copiado';

  @override
  String get aiPasteHint => 'Cole aqui a resposta da IA';

  @override
  String get importAction => 'Importar';

  @override
  String get showFormat => 'Ver o formato';

  @override
  String get shareAsFile => 'Compartilhar como arquivo';

  @override
  String get recoveryTab => 'Recuperação';

  @override
  String recoveryOverall(int pct) {
    return 'Corpo $pct% recuperado';
  }

  @override
  String get recoveryAllFresh =>
      'Tudo recuperado. Um bom dia para treinar o que quiser.';

  @override
  String recoveryStill(String muscles) {
    return 'Ainda se recuperando: $muscles';
  }

  @override
  String get recoveryTired => 'Fadigado';

  @override
  String get recoveryFresh => 'Descansado';

  @override
  String get recoveryHint =>
      'Toque num músculo para ver quanto ele se recuperou. Séries recentes pesam mais, e as mais pesadas (pelo RPE) mais ainda.';

  @override
  String recoveryPct(int pct) {
    return '$pct% recuperado';
  }

  @override
  String readyInHours(int h) {
    return 'pronto em ~$h h';
  }

  @override
  String get tplAbcd =>
      'Quatro dias: peito e tríceps, costas e bíceps, pernas, ombros e abdômen.';

  @override
  String get tplAbcde =>
      'Cinco dias, um grupo em cada: peito, costas, pernas, ombros, braços.';

  @override
  String get elapsedCaps => 'DECORRIDO';

  @override
  String get tapToChange => 'Toque para mudar';

  @override
  String get swipeToSkipHint =>
      'Deslize o cronômetro para o lado para pular o descanso.';

  @override
  String get screenLocked => 'Tela bloqueada';

  @override
  String get lockedHint =>
      'Mantenha pressionada a digital no topo para desbloquear';

  @override
  String get liveDoneSet => 'Série feita';

  @override
  String get liveSkipRest => 'Pular descanso';

  @override
  String get livePause => 'Pausar';

  @override
  String get liveResume => 'Retomar';

  @override
  String get liveNext => 'Próximo';

  @override
  String liveUpNext(String name) {
    return 'Depois: $name';
  }

  @override
  String get stickerOpen => 'Compartilhar numa foto';

  @override
  String get stickerNoPhoto => 'Sem foto';

  @override
  String get stickerWorkout => 'Treino';

  @override
  String get stickerStreak => 'Sequência';

  @override
  String get stickerDate => 'Data';

  @override
  String get stickerHint =>
      'Arraste para mover e pinçe a tela para mudar o tamanho ou girar';

  @override
  String get stickerSaved => 'Salva na sua galeria';

  @override
  String get stickerAnimated => 'Animado';

  @override
  String get stickerMakingVideo => 'Criando o vídeo…';

  @override
  String get stickerVideoSaved => 'Vídeo salvo na sua galeria';

  @override
  String get stickerMotionDraw => 'Traçado';

  @override
  String get stickerMotionComet => 'Cometa';

  @override
  String get stickerWeek => 'Esta semana';

  @override
  String get getReady => 'Prepare-se';

  @override
  String sideOfTwo(String n) {
    return 'Lado $n de 2';
  }

  @override
  String get switchSides => 'Troque de lado';

  @override
  String get stickerGallery => 'Galeria';

  @override
  String get stickerCamera => 'Câmera';

  @override
  String get shareIntroTitle => 'Compartilhe esta rotina';

  @override
  String get shareIntroBody =>
      'Envie para seu parceiro, um amigo ou sua família. Eles recebem um pequeno arquivo que abre no GymMane e adiciona a rotina com um toque, com séries e pesos.';

  @override
  String get removedFromRoutine => 'Removido da rotina';

  @override
  String get radarTitle => 'Últimos 30 dias';

  @override
  String get radarHint => 'Veja quais áreas precisam de mais trabalho';

  @override
  String get radarEmpty => 'Treine alguns dias para ver seu equilíbrio';

  @override
  String get radarBalanced => 'Bom equilíbrio até agora';

  @override
  String radarFocus(String list) {
    return 'Precisa de mais: $list';
  }

  @override
  String get countdownReady => 'Prepare-se';

  @override
  String get countdownSkip => 'Toque para começar já';

  @override
  String get countdownSetting => 'Contagem regressiva ao começar';

  @override
  String get effortSetting => 'Anotar o esforço';

  @override
  String get effortHint =>
      'RPE: 10 é não conseguir fazer mais nenhuma; 8, que sobravam duas. RIR conta as repetições que te sobravam. Se a série o tiver, o 1RM estimado usa a tabela de RPE.';

  @override
  String get rirHint =>
      '0 é não conseguir fazer mais nenhuma; 2, que sobravam duas.';

  @override
  String get addWeekWidget => 'Adicionar widget da semana';

  @override
  String get gamificationSetting => 'Medalhas e níveis';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n reps.',
      one: '$n rep.',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Melhor série';

  @override
  String get weekStartSetting => 'A semana começa a';

  @override
  String get streakByGoalSetting => 'Sequência pela meta semanal';

  @override
  String get stepOutOfWorkout => 'Pausar e sair';

  @override
  String get saveToRoutine => 'GUARDAR ALTERAÇÕES NA ROTINA';

  @override
  String get routineUpdated => 'Rotina atualizada';

  @override
  String saveChangesTitle(String name) {
    return 'Guardar alterações em $name?';
  }

  @override
  String get saveChangesBody =>
      'Da próxima vez que você começar, a rotina terá essas alterações.';

  @override
  String get routineOrderChanged => 'Nova ordem dos exercícios';

  @override
  String get mineOnly => 'Criados por ti';

  @override
  String createNamed(String name) {
    return 'Não está? Criar «$name»';
  }

  @override
  String get orStartWith => 'Ou começa com';

  @override
  String get warmupFocus => 'Aquecimento';

  @override
  String get warmupFocusHint => 'Mobilidade e ativação, com ou sem material';

  @override
  String get cardioFocus => 'Cardio';

  @override
  String get cardioFocusHint =>
      'Corrida, bicicleta, remo ou corda, por distância e tempo';

  @override
  String get homeRecommended => 'Recomendados no início';

  @override
  String get homeRoutines => 'Rotinas no início';

  @override
  String get homeRoutinesHint => 'A última feita primeiro';

  @override
  String get homeWeekStats => 'Esta semana no início';

  @override
  String get homeWeekStatsHint => 'Volume, séries e recordes da semana';

  @override
  String get stepsSetting => 'Passos do Health Connect';

  @override
  String get stepsSettingHint => 'Os passos de hoje no Início';

  @override
  String get stepsToday => 'Passos hoje';

  @override
  String stepsOfGoal(String goal) {
    return 'de $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '$count passos hoje';
  }

  @override
  String get stepsGoal => 'Meta diária de passos';

  @override
  String get stepsNoAccess => 'Sem acesso aos teus passos';

  @override
  String get stepsGrant => 'Toca para permitir no Health Connect';

  @override
  String get stepsInfoRead =>
      'Só lê o número de passos. Nunca lê mais nada nem escreve no Health Connect.';

  @override
  String get stepsInfoLocal =>
      'Os teus passos ficam no telemóvel. O GymMane nunca se liga à internet.';

  @override
  String get stepsInfoOff =>
      'Podes desligar quando quiseres, nos Ajustes ou no Health Connect.';

  @override
  String get stepsManage => 'Gerir permissão';

  @override
  String get routineDoneToday => 'Feito por hoje · mandou bem';

  @override
  String get trainAgain => 'Treinar de novo';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Há $n dias',
      one: 'Feita ontem',
      zero: 'Feita hoje',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Arquivados';

  @override
  String get archiveExercise => 'Arquivar exercício';

  @override
  String get restoreExercise => 'Restaurar';

  @override
  String get archivedToast => 'Exercício arquivado';

  @override
  String get archivedToastHint => 'Está em Exercícios › Arquivados';

  @override
  String get archivedBanner =>
      'Arquivado. Não aparece em listas nem sugestões; o teu histórico mantém-se.';

  @override
  String get videoMarksHint =>
      'Pausa num passo e toca no alfinete para saltar para lá da próxima vez.';

  @override
  String get videoMarkHere => 'Marcar este passo aqui';

  @override
  String get sectionGeneral => 'Geral';

  @override
  String get sectionTraining => 'Treino';

  @override
  String get sectionAlerts => 'Lembretes e alarme';

  @override
  String get sectionHome => 'Início';

  @override
  String get sectionWidgets => 'Widgets';

  @override
  String get sectionData => 'Dados e cópia de segurança';

  @override
  String get multiPlanSetting => 'Várias rotinas por dia';

  @override
  String get multiPlanHint =>
      'Toca em cada rotina deste dia. Seguem a ordem em que as adicionas.';

  @override
  String routineOfDay(int n, int total) {
    return '$n de $total hoje';
  }

  @override
  String get nextToday => 'Próxima hoje';

  @override
  String get planAboutMe => 'Sobre mim:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age anos, $height de altura, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Quero treinar $n dias por semana.';
  }

  @override
  String get planNoHistory =>
      'Ainda não registei treinos: trata-me como principiante e sê prudente com o volume e os pesos.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treinos registados nos últimos 30 dias.',
      one: '1 treino registado nos últimos 30 dias.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Melhores séries recentes';

  @override
  String get planAskFirst =>
      'Se não souberes o meu objetivo (força, músculo, perder gordura ou forma geral) ou quanto pode durar cada sessão, pergunta-me primeiro numa mensagem curta. Depois responde só com JSON.';

  @override
  String get backToTop => 'Voltar ao topo';

  @override
  String get deleteExerciseTitle => 'Apagar este exercício?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" será removido da tua biblioteca e das tuas rotinas. As séries anteriores ficam guardadas.';
  }

  @override
  String get exportForStravaHint =>
      'Envia pelo navegador em strava.com/upload/select (a app do Strava não importa ficheiros). Aparece como treino de musculação, com as tuas séries.';

  @override
  String get manualStartTime => 'Hora de início';

  @override
  String get manualDuration => 'Duração';

  @override
  String get manualDurationUnset => 'Adicionar duração';

  @override
  String get stravaRow => 'Exportar para o Strava';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Escolhe um treino para levar para o Strava. Recebes um ficheiro .fit: envia pelo navegador em strava.com/upload/select e aparece como treino de musculação, com as tuas séries.';

  @override
  String get stravaEmpty => 'Ainda não há treinos para exportar.';

  @override
  String get tapToPause => 'Toca para pausar';

  @override
  String get holdPausedHint => 'Em pausa · toca para continuar';

  @override
  String get finishHoldNow => 'Terminar a série já';

  @override
  String get barWeightExercise => 'Peso da barra ou do carro';

  @override
  String get barWeightHint => 'Usado pela calculadora de discos';

  @override
  String get barWeightCustom => 'Próprio · toca para repor';

  @override
  String get groupRename => 'Renomear grupo';

  @override
  String get groupUngroup => 'Remover grupo, manter rotinas';

  @override
  String get groupDeleteAll => 'Excluir grupo e rotinas';

  @override
  String groupDeleteTitle(String name) {
    return 'Excluir “$name”?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count serão excluídas. Seu histórico de treinos é mantido.';
  }

  @override
  String get tplRr =>
      'O clássico do r/bodyweightfitness: corpo inteiro três dias por semana. Suba um nível quando ficar fácil.';

  @override
  String get levelUpKicker => 'PRÓXIMO PASSO';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps em $name dois treinos seguidos. Pronto para o próximo passo?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Trocar em $routine';
  }

  @override
  String get levelUpSee => 'Ver como se faz';

  @override
  String get levelUpLater => 'Agora não';

  @override
  String get levelUpStay => 'Fico com este';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name agora está em $routine';
  }

  @override
  String get levelUpStayed => 'Sem mais sugestões de progressão para este';

  @override
  String get levelHintsSetting => 'Sugerir o próximo passo';

  @override
  String get heatmapLabelsSetting => 'Dias e meses no mapa de atividade';

  @override
  String get rmPercent => 'PERCENTAGEM';

  @override
  String rmAtPercent(String pct) {
    return '$pct do teu máximo';
  }

  @override
  String get copyWorkout => 'Copiar como texto';

  @override
  String get goalSet => 'Definir um objetivo';

  @override
  String get goalTargetReps => 'REPETIÇÕES ALVO';

  @override
  String goalToGo(String value) {
    return 'Faltam $value';
  }

  @override
  String get goalReached => 'Objetivo atingido';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Faltam $n dias',
      one: 'Falta 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Data ultrapassada';

  @override
  String get goalDeadline => 'PRAZO';

  @override
  String get goalNoDeadline => 'Sem prazo';

  @override
  String get goalRemove => 'Remover objetivo';

  @override
  String get exerciseNameMissing => 'Dê um nome';

  @override
  String get aliasesLabel => 'Também chamado (opcional)';

  @override
  String get aliasesHint => 'Outros nomes, separados por vírgulas';

  @override
  String alsoCalled(String names) {
    return 'Também: $names';
  }

  @override
  String get addToRoutine => 'Adicionar à rotina';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Em $n rotinas',
      one: 'Em 1 rotina',
      zero: 'Ainda não está em nenhuma rotina',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Já está nela';

  @override
  String get restInRoutine => 'Descanso nesta rotina';

  @override
  String get restInRoutineHint => 'O mesmo do exercício';

  @override
  String get restInRoutineReset => 'Só aqui · toque para tirar';

  @override
  String get swapExercise => 'Trocar exercício';

  @override
  String get swapShort => 'Trocar';

  @override
  String swapHint(String name) {
    return 'No lugar de $name, só hoje. No fim você pode deixar na rotina.';
  }

  @override
  String get swapKeepsDone =>
      'As séries que você já fez ficam; o novo segue com as que faltam.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Mesmo músculo · $muscle';
  }

  @override
  String get swapDoneBefore => 'Já fez antes';

  @override
  String get multiPlanSettingHint =>
      'Mais de uma rotina no mesmo dia da semana';

  @override
  String get levelHintsHint => 'Sugere a versão mais difícil';

  @override
  String get focusCardHint => 'A rotina de hoje, no topo do Início';

  @override
  String get gamificationHint => 'Medalhas, nível e comemoração';

  @override
  String get exerciseSettings => 'Ajustes deste exercício';

  @override
  String get exerciseSettingsHint => 'Descanso, progressão, aquecimento e mais';

  @override
  String get appIcon => 'Ícone do app';

  @override
  String get appIconHint => 'Como o GymMane aparece na tela inicial';

  @override
  String get appIconColors => 'Cores';

  @override
  String get appIconDesigns => 'Designs';

  @override
  String get appIconNote =>
      'A tela inicial pode levar alguns segundos para mostrar a mudança.';

  @override
  String get appIconDefault => 'Original';

  @override
  String get appIconLight => 'Claro';

  @override
  String get appIconSand => 'Areia';

  @override
  String get appIconGraphite => 'Grafite';

  @override
  String get appIconSage => 'Sálvia';

  @override
  String get appIconNight => 'Noite';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medalha';

  @override
  String get appIconGlass => 'Vidro';

  @override
  String get appIconStopwatch => 'Cronômetro';

  @override
  String get appIconMarble => 'Mármore';

  @override
  String get nfcRow => 'Adesivo NFC';

  @override
  String get nfcRowHint => 'Encoste o celular e veja o treino de hoje';

  @override
  String get nfcTitle => 'Adesivo NFC';

  @override
  String get nfcSubtitle => 'Um adesivo para a semana toda';

  @override
  String get nfcPoint1 => 'O treino de hoje, pronto';

  @override
  String get nfcPoint1Body =>
      'Encoste o celular e a rotina de hoje abre com os exercícios. Você começa quando estiver pronto.';

  @override
  String get nfcPoint2 => 'Em dia de descanso, ele avisa';

  @override
  String get nfcPoint2Body =>
      'Se hoje for dia de descanso você vai ver, e pode treinar mesmo assim.';

  @override
  String get nfcPoint3 => 'Grava uma vez só';

  @override
  String get nfcPoint3Body =>
      'Mude seu plano quando quiser: o adesivo sempre abre o que está previsto para o dia.';

  @override
  String get nfcUse => 'Usar o adesivo';

  @override
  String get nfcUseHint => 'Desligado, encostar no adesivo não faz nada';

  @override
  String get nfcWrite => 'Gravar um adesivo';

  @override
  String get nfcOn => 'Ligado';

  @override
  String get nfcOff => 'Desligado';

  @override
  String get todayRestBody =>
      'Descansar também faz parte do plano. Os músculos crescem enquanto você se recupera.';

  @override
  String get todayNotNow => 'Agora não';

  @override
  String get nfcWaitTitle => 'Encoste o adesivo no celular';

  @override
  String get nfcWaitBody =>
      'Encoste na parte de trás do celular, perto da câmera, até vibrar.';

  @override
  String get nfcTip =>
      'Serve qualquer adesivo NTAG213, 215 ou 216. São os mais comuns e custam muito pouco.';

  @override
  String get nfcDoneTitle => 'Adesivo pronto';

  @override
  String get nfcDoneBody =>
      'Cole onde você vai ver ao chegar: a mochila, a garrafa ou o armário.';

  @override
  String get nfcOffTitle => 'O NFC está desligado';

  @override
  String get nfcOffBody =>
      'Ative o NFC nas configurações do celular para gravar o adesivo.';

  @override
  String get nfcOpenSettings => 'Abrir configurações';

  @override
  String get nfcFailTitle => 'Não foi possível gravar';

  @override
  String get nfcErrLocked =>
      'Este adesivo está bloqueado e não pode ser gravado.';

  @override
  String get nfcErrSmall => 'Não cabe neste adesivo. Use um NTAG213 ou maior.';

  @override
  String get nfcErrLost =>
      'O adesivo se mexeu antes de terminar. Deixe parado e tente de novo.';

  @override
  String get nfcErrUnsupported =>
      'Este adesivo não é compatível. Use um NTAG213, 215 ou 216.';

  @override
  String get nfcRetry => 'Tentar de novo';

  @override
  String get raceTitle => 'Contra a sua última sessão';

  @override
  String raceSince(String date) {
    return 'Comparado com $date';
  }

  @override
  String get raceAhead => 'Você está na frente';

  @override
  String get raceBehind => 'Ainda alcançando';

  @override
  String get raceEven => 'Empatado';

  @override
  String get raceToday => 'Hoje';

  @override
  String get raceThen => 'Naquele dia';

  @override
  String get raceHint =>
      'Só as mesmas séries são comparadas: se você fez 2, com as suas 2 primeiras daquele dia.';

  @override
  String get placeActiveNow => 'Você está aqui';

  @override
  String get placeTapToUse => 'toque para treinar aqui';

  @override
  String get intervalDays => 'dias';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target dias';
  }

  @override
  String get toolNameRpe => 'Carga por RPE';

  @override
  String get toolTitleRpe => 'Carga por RPE';

  @override
  String get toolDescRpe => 'Que peso usar para o esforço que você quer';

  @override
  String get toolNameDots => 'Nível de força';

  @override
  String get toolTitleDots => 'Nível de força (DOTS)';

  @override
  String get toolDescDots => 'Sua força para o seu peso';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Para $reps reps a RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Uma série que você acabou de fazer';

  @override
  String get rpeGoal => 'O que você quer fazer';

  @override
  String rpeOneRmLine(String value) {
    return '1RM estimado: $value';
  }

  @override
  String get rpeExplain =>
      'RPE 10 é não conseguir mais nenhuma; 8, que sobravam duas.';

  @override
  String get dotsBestLifts => 'Suas melhores marcas';

  @override
  String get dotsSquat => 'AGACHAMENTO';

  @override
  String get dotsBench => 'SUPINO';

  @override
  String get dotsDeadlift => 'LEVANTAMENTO TERRA';

  @override
  String dotsTotalLine(String value) {
    return 'Total: $value';
  }

  @override
  String get dotsExplain =>
      'Compara sua força com a de qualquer pessoa, seja qual for o peso. Use sua melhor marca de uma repetição ou o 1RM estimado.';

  @override
  String get dotsLevel0 => 'Iniciante';

  @override
  String get dotsLevel1 => 'Intermediário';

  @override
  String get dotsLevel2 => 'Avançado';

  @override
  String get dotsLevel3 => 'Muito avançado';

  @override
  String get dotsLevel4 => 'Elite';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Pontuação Wilks';

  @override
  String get toolDescWilks => 'A pontuação clássica do powerlifting';

  @override
  String get wilksExplain =>
      'A fórmula clássica do powerlifting. A DOTS a substituiu em 2020, mas muitas competições e rankings ainda a usam.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Índice de massa magra';

  @override
  String get toolDescFfmi => 'Quanto músculo para sua altura';

  @override
  String get ffmiBodyFat => 'GORDURA CORPORAL';

  @override
  String ffmiLeanLine(String value) {
    return 'Massa magra: $value';
  }

  @override
  String get ffmiExplain =>
      'Como o IMC, mas sem a gordura: conta só sua massa magra. Ajustado à altura para comparar altos e baixos de forma justa.';

  @override
  String get ffmiLevel0 => 'Abaixo da média';

  @override
  String get ffmiLevel1 => 'Na média';

  @override
  String get ffmiLevel2 => 'Acima da média';

  @override
  String get ffmiLevel3 => 'Excelente';

  @override
  String get ffmiLevel4 => 'Excepcional';

  @override
  String get rpeEffortLabel => 'Esforço (RPE)';

  @override
  String get restRowHint => 'Entre séries, se o exercício não tiver o seu';

  @override
  String get effortRowHint => 'Anote RPE ou RIR em cada série';

  @override
  String get countdownHint => '3, 2, 1 antes da primeira série';

  @override
  String get keepScreenOnHint => 'A tela não apaga enquanto você treina';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing =>
      'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'O desenho do exercício durante o treino';

  @override
  String get demoLoopRowHint => 'Se a animação repete ou para';

  @override
  String get trainReminderRowHint => 'Um aviso nos dias de treino';

  @override
  String get alarmSoundRowHint => 'O que toca ao fim do descanso';

  @override
  String get alarmStyleRowHint => 'Se toca com o celular no silencioso';

  @override
  String get recommendedRowHint => 'Exercícios que sugerimos no Início';

  @override
  String get weightStepSetting => 'Incremento de peso';

  @override
  String get weightStepHint => 'O que os botões − e + somam';

  @override
  String get prBestWorkout => 'Melhor treino';

  @override
  String get mergeExercise => 'Mesclar';

  @override
  String mergeExerciseInto(String name) {
    return 'Mesclar $name com…';
  }

  @override
  String get mergeExerciseTitle => 'Mesclar exercícios?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Todo o histórico de “$from” passa para “$to”. “$from” continua na sua biblioteca. Não dá para desfazer.';
  }

  @override
  String get mergedToast => 'Histórico mesclado';

  @override
  String get nutrition => 'Nutrição';

  @override
  String get nutritionHomeEmpty => 'Água, proteína e calorias';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g de proteína';
  }

  @override
  String get nutritionToday => 'Hoje';

  @override
  String get nutritionYesterday => 'Ontem';

  @override
  String get nutritionGoals => 'Metas do dia';

  @override
  String get kcalLabel => 'CALORIAS';

  @override
  String get kcalOver => 'a mais';

  @override
  String get waterLabel => 'ÁGUA';

  @override
  String get waterDone => 'Meta atingida';

  @override
  String get waterCustom => 'Outra quantidade';

  @override
  String get glassSize => 'Tamanho do copo';

  @override
  String get supplementsLabel => 'SUPLEMENTOS';

  @override
  String get supplementsEmpty => 'Toque em um para adicionar, ou + para o seu.';

  @override
  String get addSupplement => 'Novo suplemento';

  @override
  String get supplementNameHint => 'Creatina, vitamina D…';

  @override
  String removeSupplementTitle(String name) {
    return 'Remover $name?';
  }

  @override
  String get removeSupplementBody => 'Os dias em que você marcou vão junto.';

  @override
  String get suppCreatine => 'Creatina';

  @override
  String get suppVitaminD => 'Vitamina D';

  @override
  String get suppOmega3 => 'Ômega-3';

  @override
  String get suppMagnesium => 'Magnésio';

  @override
  String get suppMultivitamin => 'Multivitamínico';

  @override
  String get suppCaffeine => 'Cafeína';

  @override
  String get myFoods => 'Meus alimentos';

  @override
  String get newFood => 'Novo alimento';

  @override
  String get editFood => 'Editar alimento';

  @override
  String get foodNameHint => 'Whey, aveia, pão…';

  @override
  String get servingLabel => 'PORÇÃO';

  @override
  String get servingHint => '1 scoop · 30 g';

  @override
  String get perServing => 'POR PORÇÃO';

  @override
  String get servingsLabel => 'Porções';

  @override
  String get foodPhotoHint => 'Num fundo liso vira um sticker.';

  @override
  String get cutoutWorking => 'Recortando…';

  @override
  String get cutoutTry => 'Recortar';

  @override
  String get cutoutKeep => 'Foto inteira';

  @override
  String deleteFoodTitle(String name) {
    return 'Apagar $name?';
  }

  @override
  String get deleteFoodBody =>
      'Sai dos seus alimentos. O que você já registrou fica.';

  @override
  String get mealBreakfast => 'Café da manhã';

  @override
  String get mealLunch => 'Almoço';

  @override
  String get mealDinner => 'Jantar';

  @override
  String get mealSnacks => 'Lanches';

  @override
  String get nothingLogged => 'Nada registrado ainda.';

  @override
  String addToMeal(String meal) {
    return 'Adicionar ao $meal';
  }

  @override
  String get quickAdd => 'Registro rápido';

  @override
  String get quickAddHint => 'Só os números, sem salvar um alimento.';

  @override
  String get quickAddName => 'O que era? (opcional)';

  @override
  String get logFood => 'Adicionar';

  @override
  String loggedToast(String meal) {
    return 'Adicionado ao $meal';
  }

  @override
  String get entryRemoved => 'Removido';

  @override
  String get goalsFromProfile => 'Calcular pelo meu perfil';

  @override
  String get goalsFromProfileHint =>
      'Calorias do seu perfil, 1,8 g de proteína e 35 ml de água por kg de peso.';

  @override
  String get kcalEaten => 'Comido';

  @override
  String get kcalRemaining => 'Restam';

  @override
  String waterTapHint(String amount) {
    return 'Toque no copo: + $amount';
  }

  @override
  String get shakeEmpty => 'Toque para escolher seu shake';

  @override
  String shakeTapHint(String name) {
    return 'Toque: + $name';
  }

  @override
  String get shakePick => 'Seu shake';

  @override
  String get shakePickHint => 'Toque no copo e ele é registrado de uma vez.';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'C';

  @override
  String get fatLetter => 'G';

  @override
  String get addBurnedLabel => 'Somar calorias queimadas';

  @override
  String get addBurnedHint =>
      'As calorias queimadas são estimadas pela duração dos treinos e pelo seu peso.';

  @override
  String get amountLabel => 'Quantidade';

  @override
  String amountIn(String unit) {
    return 'Quantidade ($unit)';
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
  String get deleteSavedMealBody => 'O que você já registrou fica como está.';

  @override
  String get fiberLabel => 'Fibras';

  @override
  String get sugarLabel => 'Açúcar';

  @override
  String get sodiumLabel => 'Sódio';

  @override
  String get foodDatabase => 'Base de alimentos';

  @override
  String get kcalBurned => 'Queimado';

  @override
  String get mealOptions => 'Opções da refeição';

  @override
  String get moreNutrients => 'Fibras, açúcar e sódio';

  @override
  String ofGoal(int goal, String unit) {
    return 'de $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'por 100 $unit';
  }

  @override
  String get perServingShort => 'por porção';

  @override
  String get foodCategory => 'CATEGORIA';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unidades',
      one: '1 unidade',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fatias',
      one: '1 fatia',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scoops',
      one: '1 scoop',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colheres de sopa',
      one: '1 colher de sopa',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colheres de chá',
      one: '1 colher de chá',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count xícaras',
      one: '1 xícara',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copos',
      one: '1 copo',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Recentes';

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
  String get renameLabel => 'Renomear';

  @override
  String get repeatFrom => 'Repetir de';

  @override
  String get repeatNone => 'Nada registrado nesta refeição em outros dias.';

  @override
  String get restDayGoals => 'Metas diferentes nos dias de descanso';

  @override
  String get trainingDays => 'Dias de treino';

  @override
  String get restDays => 'Dias de descanso';

  @override
  String get trainingDay => 'Dia de treino';

  @override
  String get saveAsMeal => 'Salvar como refeição';

  @override
  String get savedMealNameHint => 'ex. Café da manhã de sempre';

  @override
  String get savedMealToast => 'Refeição salva';

  @override
  String get savedMeals => 'Refeições salvas';

  @override
  String get searchFoodsHint => 'Buscar alimentos';

  @override
  String get searchFoodsEmpty =>
      'Busque entre mais de 500 alimentos com foto, ou crie os seus.';

  @override
  String searchFoodsNone(String query) {
    return 'Nada para “$query”. Crie como alimento seu.';
  }

  @override
  String get servingWeight => 'GRAMAS';

  @override
  String get weekAverage => 'Esta semana';

  @override
  String get weekAvgEnergy => 'Média por dia';

  @override
  String get weekAvgProtein => 'Proteína por dia';

  @override
  String get weekEnergyOnTarget => 'Calorias na meta';

  @override
  String get weekProteinOnTarget => 'Proteína na meta';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g de proteína por dia';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met de $days dias na meta';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias registrados',
      one: '1 dia registrado',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Nada registrado ainda';

  @override
  String get weekOnTargetHint =>
      'Na meta: calorias a menos de 10 % da meta e pelo menos 90 % da proteína.';

  @override
  String get weightGoalLabel => 'Peso meta';

  @override
  String weightGoalTitle(String unit) {
    return 'Peso meta ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Meta $weight';
  }

  @override
  String get weightGoalNone => 'Segure para definir uma meta';

  @override
  String get weightGoalReached => 'Meta atingida';

  @override
  String weightToLose(String weight) {
    return 'Faltam $weight para perder';
  }

  @override
  String weightToGain(String weight) {
    return 'Faltam $weight para ganhar';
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
  String get aminoTrp => 'triptofano';

  @override
  String get aminoVal => 'valina';

  @override
  String get animalProtein => 'Proteína animal';

  @override
  String get proteinQuality => 'Qualidade da proteína';

  @override
  String get qualityComplete => 'Completa';

  @override
  String get qualityAlmost => 'Quase completa';

  @override
  String get qualityIncomplete => 'Incompleta';

  @override
  String get qualityNoData => 'Sem dados ainda';

  @override
  String get qualityNoDataHint =>
      'Registre alimentos da base para ver seus aminoácidos.';

  @override
  String get qualityAllCovered => 'Você cobre os nove aminoácidos essenciais.';

  @override
  String qualityLimiting(String amino) {
    return 'Falta $amino. Combine com alimentos ricos nela.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Calculado com $pct % da sua proteína: seus alimentos próprios não têm aminoácidos.';
  }

  @override
  String get fatTypes => 'Tipos de gordura';

  @override
  String get fatSaturated => 'Saturada';

  @override
  String get fatMono => 'Mono';

  @override
  String get fatPoly => 'Poli';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Saturada $grams g de no máx. $limit g (10 % das calorias)';
  }

  @override
  String get sugarSodium => 'Açúcar e sódio';

  @override
  String get shakeCard => 'Shake de proteína';

  @override
  String get mealOther => 'Refeição';

  @override
  String get mealAdd => 'Adicionar refeição';

  @override
  String get mealAddHint => 'ex. Pré-treino';

  @override
  String get mealsOfDay => 'Refeições do dia';

  @override
  String get mealsHint =>
      'Crie quantas quiser. Ao remover uma, o que estava nela passa para a de cima.';

  @override
  String get trackersTitle => 'Personalizar';

  @override
  String get trackersHint => 'Deixe só o que você quer acompanhar.';

  @override
  String get trackersDaily => 'Resumo do dia';

  @override
  String get trackersDetail => 'Em detalhe';

  @override
  String get trackersCards => 'Cartões';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Novo lote';

  @override
  String get prepNew => 'Novo lote';

  @override
  String get prepEdit => 'Editar lote';

  @override
  String get prepHint =>
      'Registre a panela inteira uma vez e vá comendo aos poucos.';

  @override
  String get prepEmpty =>
      'Cozinhou para vários dias? Registre uma vez e depois diga só quanto comeu do que sobrou.';

  @override
  String get prepNameHint => 'ex. Frango com arroz';

  @override
  String get prepDefaultName => 'Lote';

  @override
  String get prepIngredients => 'Ingredientes';

  @override
  String get prepAddIngredient => 'Adicionar ingrediente';

  @override
  String get prepCookedWeight => 'PESO COZIDO';

  @override
  String prepCookedHint(String grams) {
    return 'Pese a panela já cozida para números exatos. Vazio = peso cru total ($grams g).';
  }

  @override
  String get prepNeedWeight =>
      'Informe o peso cozido: alguns ingredientes não têm gramas.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Restam $left de $total';
  }

  @override
  String get prepOfWhatsLeft => '% do que sobrou';

  @override
  String get prepAll => 'Tudo';

  @override
  String prepLogAmount(String grams) {
    return 'Registrar $grams';
  }

  @override
  String get prepWeighLeft => 'Pesar o que sobrou';

  @override
  String get prepFinished => 'Este lote acabou.';

  @override
  String get approxValues => 'Aproximado';

  @override
  String get editValues => 'Editar valores';

  @override
  String get editValuesHint =>
      'Só muda este registro. Para corrigir o alimento da próxima vez, edite em Meus alimentos.';

  @override
  String get editLibraryHint => 'Salvo como alimento seu, com a mesma foto';

  @override
  String per100Line(String energy, String unit) {
    return '$energy por 100 $unit';
  }

  @override
  String get rawLabel => 'Cru';

  @override
  String get cookedLabel => 'Cozido';

  @override
  String get rawHint => 'Peso antes de cozinhar';

  @override
  String cookedHint(String factor) {
    return 'Peso já cozido (×$factor o peso cru)';
  }

  @override
  String get servingsUnit => 'porções';

  @override
  String logAmount(String energy) {
    return 'Registrar · $energy';
  }

  @override
  String get catFruit => 'Frutas';

  @override
  String get catVeg => 'Verduras';

  @override
  String get catMeat => 'Carne';

  @override
  String get catFish => 'Peixe';

  @override
  String get catEgg => 'Ovos';

  @override
  String get catDairy => 'Laticínios';

  @override
  String get catGrain => 'Cereais';

  @override
  String get catBakery => 'Pães';

  @override
  String get catLegume => 'Leguminosas';

  @override
  String get catNut => 'Castanhas';

  @override
  String get catOil => 'Óleos';

  @override
  String get catPantry => 'Despensa';

  @override
  String get catDrink => 'Bebidas';

  @override
  String get catSauce => 'Molhos';

  @override
  String get catSpice => 'Temperos';

  @override
  String get searchFoodsPrompt => 'O que você comeu?';

  @override
  String get shelfEmpty =>
      'Busque um alimento ou fotografe o seu: os que você mais registra aparecem aqui.';

  @override
  String get repeatEntry => 'Repetir';

  @override
  String get notifSuppChannel => 'Suplementos';

  @override
  String get notifSuppChannelWhy =>
      'Lembrete diário para tomar seus suplementos';

  @override
  String get energySplit => 'De onde vêm as calorias';

  @override
  String get typicalServing => 'Porção típica';

  @override
  String cookedYieldLine(String factor) {
    return 'Pesa $factor× o peso cru';
  }

  @override
  String get readyDishes => 'Pratos';

  @override
  String weightLastLine(String weight) {
    return 'Última pesagem: $weight';
  }

  @override
  String get proteinAnimalShort => 'Animal';

  @override
  String get proteinPlantShort => 'Vegetal';

  @override
  String kcalFromMacros(String value) {
    return 'Estes macros somam cerca de $value';
  }

  @override
  String get useValue => 'Usar';

  @override
  String get suppRowHint => 'Toque para marcar · segure para ver detalhes';

  @override
  String get suppPhoto => 'Foto';

  @override
  String get suppDose => 'Dose';

  @override
  String get suppDoseHint => '5 g, 2 cápsulas…';

  @override
  String get suppRemind => 'Lembrar-me';

  @override
  String mealPlanDefault(int n) {
    return 'Plano $n';
  }

  @override
  String get mealPlansTitle => 'Planos alimentares';

  @override
  String get mealPlanNew => 'Novo plano';

  @override
  String fromPlan(String name) {
    return 'Do plano $name';
  }

  @override
  String get logPlan => 'Registrar';

  @override
  String get planFromDay => 'Copiar este dia';

  @override
  String get planNewHint =>
      'Planeje seus dias como suas rotinas de treino e registre uma refeição inteira com um toque.';

  @override
  String get planLogDay => 'Registrar refeições pendentes';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos registrados',
      one: '1 alimento registrado',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Sem plano';

  @override
  String get planWeekHint => 'Toque em um dia para atribuir um plano.';

  @override
  String get planDuplicate => 'Duplicar';

  @override
  String planDeleteTitle(String name) {
    return 'Excluir $name?';
  }

  @override
  String get planDeleteBody =>
      'Suas rotinas ficam. Só esta semana salva é removida.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Nutrição';

  @override
  String get nutritionBetaHint => 'Refeições, água e suplementos';

  @override
  String get nutritionAboutTitle => 'Sobre a nutrição';

  @override
  String get nutritionAboutSub => 'O que é, e o que nunca vai ser.';

  @override
  String get nutritionAboutWhatTitle => 'Parte do seu treino';

  @override
  String get nutritionAboutWhat =>
      'Um jeito simples de anotar refeições, água, proteína e suplementos ao lado dos seus treinos. O GymMane é antes de tudo um app de academia: a nutrição está aqui para você ter tudo num só lugar, não para substituir um app de dieta.';

  @override
  String get nutritionAboutScanTitle => 'Sem scanner, nunca';

  @override
  String get nutritionAboutScan =>
      'Escanear um código de barras e ver tudo preenchido sozinho seria prático. Mas isso exige internet e um enorme banco de dados de alimentos online, e o que você come vai parar nos servidores de outra pessoa. Esses dados mostram quando você come, o que você come e como cuida do seu corpo, e podem ser usados para publicidade ou acabar nas mãos de grandes empresas. Por isso não há scanner, e não vai haver.';

  @override
  String get nutritionAboutLocalTitle => 'Tudo no seu celular';

  @override
  String get nutritionAboutLocal =>
      'O app já vem com mais de 500 alimentos com foto. Você pode adicionar os seus, trocar as fotos e editar os valores. Tudo fica no seu celular, como o resto do GymMane.';

  @override
  String get nutritionAboutBetaTitle => 'Ainda em beta';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Se sentir falta de algo, sugira no GitHub. Só não peça scanner nem um banco de alimentos maior: além da sua privacidade, isso deixaria o app muito mais pesado. Não precisa da nutrição? Desative em Configurações e seus dados continuam lá.';

  @override
  String get nutritionAboutSuggest => 'Sugerir uma ideia';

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
  String get nutritionAboutOk => 'Entendi';

  @override
  String get planShare => 'Compartilhar';

  @override
  String get planImport => 'Importar plano';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n planos importados',
      one: '1 plano importado',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Esse arquivo não contém planos alimentares.';

  @override
  String get planMoveUp => 'Mover para cima';

  @override
  String get planMoveDown => 'Mover para baixo';

  @override
  String get cutoutEdit => 'Ajustar recorte';

  @override
  String get cutoutEditHint =>
      'Arraste para apagar ou restaurar. Toque em uma área para remover ou trazer de volta inteira. Faça pinça para zoom.';

  @override
  String get cutoutErase => 'Apagar';

  @override
  String get cutoutRestore => 'Restaurar';

  @override
  String get cutoutReset => 'Voltar ao automático';

  @override
  String get cutoutByHand => 'Recortar manualmente';

  @override
  String notifSuppTitleFor(String names) {
    return 'Hora de tomar: $names';
  }

  @override
  String get notifSuppTap => 'Marque no GymMane assim que tomar.';

  @override
  String get suppNoneToday => 'Nada para tomar hoje.';

  @override
  String get suppOtherDays => 'Outros dias';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'A cada $n dias',
      one: 'Todo dia',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Todo dia';

  @override
  String suppFromDate(String date) {
    return 'a partir de $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'até $date';
  }

  @override
  String get suppSomeDays => 'Alguns dias';

  @override
  String get suppEveryShort => 'A cada X dias';

  @override
  String get suppWhen => 'Quando';

  @override
  String get suppEveryLead => 'A cada';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'dias',
      one: 'dia',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Início';

  @override
  String get suppEnds => 'Fim';

  @override
  String get suppTomorrow => 'Amanhã';

  @override
  String get suppPickDate => 'Escolha uma data';

  @override
  String get suppNever => 'Nunca';

  @override
  String get suppOneWeek => 'Em 1 semana';

  @override
  String get suppOneMonth => 'Em 1 mês';

  @override
  String get planPickHint => 'Escolha o plano para este dia ou crie um novo.';

  @override
  String planSetForDay(String day) {
    return 'Plano definido para $day';
  }

  @override
  String get planSaved => 'Plano salvo';

  @override
  String get planDiscardTitle => 'Descartar alterações?';

  @override
  String get planDiscardBody => 'As alterações feitas não serão salvas.';

  @override
  String get planDiscard => 'Descartar';

  @override
  String get planEdit => 'Editar plano';

  @override
  String get planNameHint => 'Verão, viagem…';

  @override
  String get planDaysQuestion => 'Em quais dias?';

  @override
  String get planDaysHint =>
      'Nesses dias ele aparecerá em Nutrição para você registrar com um toque.';

  @override
  String get planDaysNone =>
      'Escolha pelo menos um dia, senão não aparecerá em lugar nenhum.';

  @override
  String get planNothingToLog => 'Essas refeições já foram registradas';

  @override
  String get planSave => 'Salvar plano';

  @override
  String get planToday => 'Plano de hoje';

  @override
  String get planLogRest => 'Registrar o restante';

  @override
  String get dishNew => 'Criar meu prato';

  @override
  String get dishNewHint =>
      'Escolha ingredientes e quantidades, salve e registre com um toque.';

  @override
  String get dishEdit => 'Editar prato';

  @override
  String get dishNameHint => 'Ex: Lentilha da mãe';

  @override
  String get dishIngredients => 'Ingredientes';

  @override
  String get dishEmptyHint =>
      'Adicione os ingredientes com a quantidade que você costuma consumir.';

  @override
  String get dishSave => 'Salvar prato';

  @override
  String get dishNeedsName => 'Dê um nome ao prato';

  @override
  String get dishNeedsItems => 'Adicione pelo menos um ingrediente';

  @override
  String get suppHistory => 'Últimos 14 dias';

  @override
  String suppTakenOf(int n, int total) {
    return '$n de $total tomados';
  }

  @override
  String get suppNoReminder => 'Sem lembrete';

  @override
  String get suppMarkTaken => 'Marcar como tomado';

  @override
  String get suppUnmark => 'Desmarcar';

  @override
  String get suppEdit => 'Editar';

  @override
  String get mealMoveTo => 'Mover para';

  @override
  String get mealClear => 'Limpar refeição';

  @override
  String get mealCleared => 'Refeição limpa';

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
  String get repeatWholeDay => 'Repetir o dia inteiro';

  @override
  String createFoodNamed(String name) {
    return 'Criar “$name”';
  }

  @override
  String get entryDay => 'Dia';

  @override
  String get movedToDay => 'Movido';

  @override
  String get favFoodsHint => 'Toque na estrela de um alimento';

  @override
  String get favFoodsEmpty =>
      'Toque na estrela de qualquer alimento para deixá-lo aqui, a um toque de distância.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count refeições',
      one: '1 refeição',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty =>
      'Salve uma refeição pelo menu ••• ou monte seu próprio prato.';

  @override
  String get sugarLimitLabel => 'Limite de açúcar';

  @override
  String get sodiumLimitLabel => 'Limite de sódio';

  @override
  String get waterOptions => 'Opções de água';

  @override
  String get waterNone => 'Nenhum consumo de água registrado ainda.';

  @override
  String get waterDailyGoal => 'Meta diária de água';

  @override
  String get trackersScreen => 'Tela';

  @override
  String get vesselMotion => 'Água e shake em movimento';

  @override
  String get vesselMotionHint =>
      'Desative se a tela parecer lenta: os copos continuam enchendo, apenas param de oscilar.';

  @override
  String get planFixedWeek => 'Semana fixa';

  @override
  String get planRotation => 'Rotação';

  @override
  String get rotationTitle => 'ROTAÇÃO';

  @override
  String get rotationHint =>
      'A próxima é a que vem depois do último treino, seja qual for o dia.';

  @override
  String get rotationEmpty =>
      'Adicione suas rotinas na ordem em que vai fazê-las: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done de $total feitas nesta volta';
  }

  @override
  String get rotationNext => 'Próxima';

  @override
  String get rotationAdd => 'Adicionar rotinas';

  @override
  String get rotationPickHint => 'Entram na ordem em que você toca.';

  @override
  String get rotationSkip => 'Pular para a próxima';

  @override
  String get rotationRestart => 'Começar nova volta';

  @override
  String get rotationMakeNext => 'Tornar a próxima';

  @override
  String get rotationRemove => 'Tirar da rotação';

  @override
  String rotationPlace(int n, int total) {
    return '$n de $total da rotação';
  }

  @override
  String get moveToDay => 'Mover para outro dia';

  @override
  String get moveToDayHint => 'Só desta vez; seu plano semanal continua igual.';

  @override
  String get movedToast => 'Treino movido';

  @override
  String get backToPlan => 'Voltar ao plano semanal';

  @override
  String get tomorrow => 'Amanhã';

  @override
  String get untrainedTab => 'Sem treino';

  @override
  String get untrainedRecent => 'Recente';

  @override
  String get untrainedLong => 'Faz tempo';

  @override
  String untrainedWaiting(String list) {
    return 'Esperando há mais tempo: $list';
  }

  @override
  String get untrainedAllRecent =>
      'Todos os músculos trabalharam esta semana. Boa.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Há $n dias',
      one: 'Treinado ontem',
      zero: 'Treinado hoje',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Ainda sem treino';

  @override
  String get layoutSetting => 'Visual do treino';

  @override
  String get layoutCards => 'Cartões';

  @override
  String get layoutList => 'Lista';

  @override
  String get layoutHint =>
      'Cartões mostram um exercício por vez. Lista mostra o treino inteiro numa tela, série a série.';

  @override
  String get layoutRowHint => 'Um exercício por vez ou tudo em lista';

  @override
  String get previousCol => 'ANTERIOR';

  @override
  String get usePrevious => 'Usar os valores da última vez';

  @override
  String get skipShort => 'Pular';

  @override
  String get moveUp => 'Mover para cima';

  @override
  String get moveDown => 'Mover para baixo';

  @override
  String get widgetNutritionOff =>
      'Ative Nutrição em Configurações ➔ Beta para usar este widget.';

  @override
  String get widgetNutritionOffHome =>
      'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Escolha seu shake';

  @override
  String get heatRangeSetting => 'Calendário de atividade';

  @override
  String get heatRangeWeeks => '12 semanas';

  @override
  String get heatRangeYear => '12 meses';

  @override
  String get heatRangeHint =>
      '12 meses mostra o ano inteiro. Deslize para o lado para voltar, até o seu primeiro treino.';

  @override
  String get pdfPlan => 'Plano em PDF';

  @override
  String get pdfPlanHint =>
      'Uma folha limpa com a sua semana e cada rotina, pronta para imprimir ou enviar.';

  @override
  String get pdfExport => 'Exportar em PDF';

  @override
  String get pdfFooter => 'Grátis, de código aberto e offline';

  @override
  String get shakeTag => 'É um shake';

  @override
  String get shakeTagHint => 'Aparece na seção Seu shake';

  @override
  String get shakeNone =>
      'Marque seus shakes para que apenas eles apareçam aqui.';

  @override
  String get shakeMarkLabel => 'MARCAR COMO SHAKE';

  @override
  String get shakeNew => 'Novo shake';

  @override
  String get shakeUntag => 'Não é um shake';

  @override
  String get pdfKicker => 'PLANO DE TREINO';

  @override
  String get pdfStatDays => 'DIAS / SEMANA';

  @override
  String get pdfStatMinutes => 'MIN / TREINO';

  @override
  String pdfMinutes(int n) {
    return '≈ $n min';
  }

  @override
  String get workoutNotesTitle => 'Notas do exercício';

  @override
  String get workoutNoteEvery => 'Sempre';

  @override
  String get workoutNoteNext => 'Na próxima vez';

  @override
  String get workoutNoteEveryHint =>
      'Aparece sempre que você faz este exercício. Ótimo para ajuste do banco ou da polia.';

  @override
  String get workoutNoteNextHint => 'Aparece só na próxima vez e depois some.';

  @override
  String workoutNoteFromLast(String date) {
    return 'Da última vez · $date';
  }

  @override
  String get workoutNoteHint => 'Banco no furo 2, polia no 19…';

  @override
  String get notePinWorkout => 'Mostrar durante o treino';

  @override
  String get assistedSetting => 'Máquina assistida';

  @override
  String get assistedSettingHint =>
      'O peso ajuda você, então menos é melhor: recordes e sugestões vão diminuindo.';

  @override
  String get assistedRecordHint => 'Menos ajuda';

  @override
  String get trainAgainLabel => 'Ainda não treinou? Lembrar de novo';

  @override
  String get trainAgainOff => 'Não';

  @override
  String trainAgainAfter(int n) {
    return '+$n h';
  }

  @override
  String get trainAgainHint =>
      'Só uma vez, e só se você não registrou treino nesse dia.';

  @override
  String get notifTrainAgainBody => 'Ainda dá tempo de treinar hoje.';

  @override
  String nextDeload(int n) {
    return 'mais leve: $n treinos seguidos sem todas as reps';
  }

  @override
  String get historyTitle => 'Histórico';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n TREINOS',
      one: '1 TREINO',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Nenhum treino neste mês';

  @override
  String get historyEmptyHint =>
      'Deslize para o lado ou use as setas para ver outros meses.';

  @override
  String historyMore(int n) {
    return '+$n mais';
  }

  @override
  String get stopwatch => 'Cronômetro';

  @override
  String get proteinSource => 'Fonte de proteína';

  @override
  String get proteinMixedShort => 'Mista';

  @override
  String get kcalActive => 'ativas';

  @override
  String get kcalEstimated => 'estimado';

  @override
  String get kcalYours => 'seu valor';

  @override
  String kcalTotalRest(String value) {
    return '$value no total, contando o que você gasta em repouso';
  }

  @override
  String get inclineLabel => 'Inclinação';

  @override
  String get kcalUseOwn => 'Usar meu valor';

  @override
  String get kcalBackToEstimate => 'Voltar à estimativa';

  @override
  String get kcalNeedsData =>
      'Adicione distância e tempo para estimar as calorias';

  @override
  String get kcalHowEstimated =>
      'Estimado pela distância, tempo, inclinação e seu peso (fórmula ACSM).';

  @override
  String get kcalOwnTitle => 'Calorias ativas';

  @override
  String get planMine => 'Meu plano';

  @override
  String get planNew => 'Novo plano';

  @override
  String get planSaveWeek => 'Salvar esta semana';

  @override
  String get planSaveWeekHint =>
      'Guarde a semana atual como um plano para voltar depois';

  @override
  String get planEmptyWeek => 'Começar uma semana vazia';

  @override
  String get planEmptyWeekHint => 'Sua semana atual fica salva como plano';

  @override
  String get planName => 'Nome do plano';

  @override
  String get planRename => 'Renomear';

  @override
  String get planDelete => 'Excluir plano';

  @override
  String get plansHint => 'As mudanças na semana são salvas no plano escolhido';

  @override
  String get progression => 'Progressão';

  @override
  String get progManual => 'Manual';

  @override
  String get progManualHint => 'Sem sugestões: você escolhe cada peso.';

  @override
  String get progLinear => 'Linear';

  @override
  String get progLinearHint => 'Cumpra todas as repetições e o peso sobe.';

  @override
  String get progDouble => 'Progressão dupla';

  @override
  String get progDoubleHint =>
      'Mais repetições até o topo da faixa, depois mais peso.';

  @override
  String get progVolume => 'Repetições, séries e peso';

  @override
  String get progVolumeHint =>
      'Repetições até o topo, depois uma série a mais, depois mais peso.';

  @override
  String get progAmrap => 'Última série no máximo';

  @override
  String get progAmrapHint =>
      'Última série: todas as repetições que conseguir. Se dobrar a meta, sobe o dobro.';

  @override
  String get progStep => 'Aumento de peso';

  @override
  String get progRange => 'Faixa de repetições';

  @override
  String get progSets => 'Séries';

  @override
  String get progDeload => 'Mais leve após';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n falhas',
      one: '1 falha',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Reduzir';

  @override
  String get progApply => 'Preencher o próximo treino';

  @override
  String get progApplyHint => 'Desligado, aparece só como sugestão.';

  @override
  String get nextMoreReps => 'mesmo peso, uma repetição a mais';

  @override
  String get nextAddSet => 'uma série a mais';

  @override
  String get nextAmrap => 'última série: todas que conseguir';

  @override
  String fillDay(String amount) {
    return 'Completar seu dia · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return 'Restarão $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Restarão $kcal e $grams g de proteína';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal acima da sua meta';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit por dia';
  }

  @override
  String get byZone => 'Por região';

  @override
  String get importAlreadyHave =>
      'Você já tem estas rotinas. Pode adicioná-las de novo como cópia.';

  @override
  String get importAsCopy => 'Adicionar como cópia';

  @override
  String get routineExerciseNote => 'Nota da rotina';

  @override
  String get importRoutineNotes => 'Adicionar as notas de rotina que faltam';

  @override
  String get routineNotesAdded => 'Notas da rotina adicionadas';

  @override
  String get importOwned => 'Você já tem';

  @override
  String get setDuplicated => 'Série duplicada';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Uma série dividida em pequenos blocos com 15–30 segundos entre eles. Anote o total de repetições.';

  @override
  String timesBodyweight(String value) {
    return '$value× seu peso corporal';
  }

  @override
  String get archiveRoutine => 'Arquivar rotina';

  @override
  String get routineArchived => 'Rotina arquivada';

  @override
  String get archivedRoutines => 'Arquivadas';

  @override
  String get autoBackup => 'Backup automático';

  @override
  String get autoBackupHint =>
      'Salva um ZIP com todos os seus dados na pasta que você escolher. Sincronize essa pasta com Nextcloud, Syncthing ou outro app para ter uma cópia fora do celular.';

  @override
  String get autoBackupFolder => 'Escolher pasta';

  @override
  String get autoBackupNoFolder => 'Nenhuma pasta';

  @override
  String get autoBackupOff => 'Desativado';

  @override
  String get autoBackupWorkout => 'Após cada treino';

  @override
  String get autoBackupDaily => 'Uma vez por dia';

  @override
  String get autoBackupWeekly => 'Uma vez por semana';

  @override
  String get autoBackupOnLeave => 'Ao sair do app';

  @override
  String get autoBackupKeep => 'Cópias a manter';

  @override
  String get autoBackupNow => 'Fazer backup agora';

  @override
  String autoBackupLast(String when) {
    return 'Último backup $when';
  }

  @override
  String get autoBackupNever => 'Nenhum backup ainda';

  @override
  String get autoBackupLost =>
      'Não deu para salvar o último backup. Escolha a pasta de novo.';

  @override
  String get autoBackupSaved => 'Backup salvo';

  @override
  String get prepPortions => 'Porções';

  @override
  String get rotationAddRest => 'Adicionar dia de descanso';

  @override
  String get rotationRestHint => 'Avança sozinho no dia seguinte';

  @override
  String get rotationRestToday => 'Hoje';

  @override
  String get rotationSkipRest => 'Pular este descanso';

  @override
  String rotationRestUpNext(String name) {
    return 'Depois: $name';
  }

  @override
  String get trainAnyway => 'Treinar mesmo assim';

  @override
  String get healthTitle => 'Saúde';

  @override
  String get healthSetting => 'Dados de saúde';

  @override
  String get healthSettingHint => 'Dados do Health Connect em Progresso';

  @override
  String get healthPickTitle => 'Dados de saúde';

  @override
  String get healthPickHint =>
      'Escolhe o que trazer do Health Connect. O Android pede uma vez para cada um. Só é lido e nunca sai do telemóvel.';

  @override
  String get healthGroupHeart => 'Coração';

  @override
  String get healthGroupVitals => 'Sinais vitais';

  @override
  String get healthGroupActivity => 'Atividade';

  @override
  String get healthRestingHr => 'Frequência cardíaca em repouso';

  @override
  String get healthHeartRate => 'Frequência cardíaca média';

  @override
  String get healthHrv => 'Variabilidade cardíaca';

  @override
  String get healthSpo2 => 'Oxigénio no sangue';

  @override
  String get healthRespiration => 'Frequência respiratória';

  @override
  String get healthBloodPressure => 'Pressão arterial';

  @override
  String get healthTemperature => 'Temperatura corporal';

  @override
  String get healthSleep => 'Sono';

  @override
  String get healthDistance => 'Distância';

  @override
  String get healthFloors => 'Andares subidos';

  @override
  String get healthElevation => 'Desnível subido';

  @override
  String get healthActiveKcal => 'Calorias ativas';

  @override
  String get healthNoData => 'Ainda sem dados';

  @override
  String get healthReadFailed => 'Não foi possível ler';

  @override
  String get healthAllow => 'Toca para permitir';

  @override
  String get healthLast7 => 'Últimos 7 dias';

  @override
  String get healthAvg30 => 'Média 30 dias';

  @override
  String get healthLow => 'Mínimo';

  @override
  String get healthHigh => 'Máximo';

  @override
  String get healthFrom => 'Do Health Connect · últimos 30 dias';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => 'resp/min';

  @override
  String get weekTab => 'Semana';

  @override
  String get muscleSetsList => 'Séries por músculo';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint =>
      'Opcional. Deixa em branco o que o rótulo não diz.';

  @override
  String get sessionPhotos => 'Fotos do treino';

  @override
  String get sessionPhotosAdd => 'Adicionar fotos';

  @override
  String get sessionPhotosHint => 'Também ficam em Suas fotos.';

  @override
  String get ladderTitle => 'Progressão';

  @override
  String get ladderHint =>
      'Ordena os passos do mais fácil ao mais difícil. Quando fizeres 3 séries de 8 duas sessões seguidas (5 nos lentos), o GymMane propõe o seguinte.';

  @override
  String get ladderBuiltIn =>
      'Parte da progressão da app. Adiciona, remove ou reordena passos e passa a ser a desta rotina.';

  @override
  String get ladderNone => 'Ainda não tem. Toca para criar uma.';

  @override
  String ladderStep(int n, int total) {
    return 'Passo $n de $total';
  }

  @override
  String get ladderAdd => 'Adicionar passo';

  @override
  String get ladderInRoutine => 'Na rotina';

  @override
  String get ladderClear => 'Usar a da app';

  @override
  String get ladderPick => 'Escolhe um passo';

  @override
  String get periodWeek => 'esta semana';

  @override
  String get periodMonth => 'este mês';

  @override
  String get periodYear => 'este ano';

  @override
  String get periodAll => 'desde sempre';

  @override
  String get settingsSearch => 'Pesquisar definições';

  @override
  String get settingsNoResults => 'Nenhuma definição com esse nome';

  @override
  String get settingsGroupApp => 'A tua app';

  @override
  String get settingsGroupHome => 'Início e extras';

  @override
  String get settingsGroupData => 'Dados e ajuda';

  @override
  String get healthAllowAll => 'Ativar tudo';

  @override
  String get healthSeeAll => 'Ver tudo';

  @override
  String get healthPinTitle => 'No cartão';

  @override
  String get healthPinHint => 'Escolhe até 3 para o cartão de Progresso.';

  @override
  String get blurSetting => 'Efeitos de desfoque';

  @override
  String get blurSettingHint => 'Desliga se o telemóvel estiver lento';

  @override
  String get lowEndTitle => 'O teu telemóvel tem pouca memória';

  @override
  String get lowEndBody =>
      'Sem desfoque tudo fica mais fluido. Podes voltar a ligá-lo em Definições → Geral.';

  @override
  String get lowEndOff => 'Desligar desfoque';

  @override
  String get lowEndKeep => 'Manter';

  @override
  String get momentsThisMonth => 'Este mês';

  @override
  String get momentsDays => 'Dias com foto';

  @override
  String get awardsPick => 'Escolher para o perfil';

  @override
  String get awardsPickHint => 'Toca nas que queres no teu perfil';

  @override
  String get gymPassPicture => 'Guardar uma foto do código';

  @override
  String get gymPassPictureHint =>
      'Para códigos que a app não lê: mostra a tua foto com o brilho no máximo';

  @override
  String get gymPassPictureFormat => 'Foto';

  @override
  String get gymPassUsePicture => 'Guardar a foto';

  @override
  String get gymPassChangePicture => 'Mudar a foto';

  @override
  String get cropTitle => 'Recorta o código';

  @override
  String get cropHint => 'Arrasta os cantos até ficar só o código';

  @override
  String get rotatePhoto => 'Rodar';

  @override
  String get cardioNoSets =>
      'O cardio não conta para as tuas séries por músculo da semana';

  @override
  String get countsAsWater => 'Conta como água';

  @override
  String get countsAsWaterHint =>
      'Para shakes feitos com água: registrá-lo também adiciona à sua meta de água';

  @override
  String get waterPerServing => 'Água por porção';

  @override
  String get estOneRm => '1RM estimado';

  @override
  String get newInWorkout => 'Novo neste treino';

  @override
  String newInWorkoutHint(String routine) {
    return 'Adiciona-o a $routine com as séries que acabaste de fazer. O resto da rotina não muda.';
  }

  @override
  String get addedToRoutine => 'Adicionado';

  @override
  String get addShort => 'Adicionar';

  @override
  String get allTimeLifted => 'LEVANTADO';

  @override
  String get pctBodyweight => '% do peso';

  @override
  String get ofBodyweight => 'do teu peso';

  @override
  String get recoveryStateMid => 'A recuperar';

  @override
  String get recoveryStateReady => 'Pronto';

  @override
  String recoveringIn(String time) {
    return 'A recuperar em $time';
  }

  @override
  String readyIn(String time) {
    return 'Pronto em $time';
  }

  @override
  String get recoveryReadyNow => 'Pronto para treinar outra vez';

  @override
  String get restAfterThisSet => 'Descanso após esta série';

  @override
  String restUsual(String time) {
    return 'Habitual: $time';
  }

  @override
  String get restJustToday => 'Só para esta série, hoje';

  @override
  String get restUseUsual => 'Voltar ao descanso habitual';

  @override
  String get restChange => 'Mudar';

  @override
  String get noRestTimer => 'Sem temporizador';

  @override
  String get sessionMuscles => 'Músculos deste treino';

  @override
  String get sessionMusclesHint =>
      'Fraco ainda falta, vivo já está feito. Séries por músculo, os secundários contam metade.';

  @override
  String get miniBodySetting => 'Mapa muscular pequeno nas rotinas';

  @override
  String get miniBodySettingHint => 'Músculos de cada rotina';

  @override
  String get balanceTitle => 'Equilíbrio de força';

  @override
  String get balanceWhy => 'Como funciona';

  @override
  String get balanceGood => 'Os teus exercícios base estão equilibrados';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift está atrasado: faltam cerca de $gap';
  }

  @override
  String get balanceHint =>
      'Compara os teus 1RM estimados dos últimos 4 meses com proporções clássicas: agachamento 100 %, peso morto 120 %, supino 75 %, remada 52 %, press militar 45 %. Um exercício muito abaixo dos outros costuma ser um ponto fraco.';

  @override
  String get balanceEven => 'Equilibrado';

  @override
  String get balanceBehindShort => 'Atrás';

  @override
  String get balanceAheadShort => 'À frente';

  @override
  String get holdProgress => 'Progressão por tempo';

  @override
  String get holdProgressHint =>
      'Soma segundos quando aguentas todas as séries';

  @override
  String holdProgressOn(int s) {
    return '+$s s cada vez que aguentas todas as séries';
  }

  @override
  String get paceTitle => 'Ritmo semanal';

  @override
  String get paceOn => 'Bom ritmo';

  @override
  String get paceTooFast => 'Mais rápido do que o teu intervalo';

  @override
  String get paceTooSlow => 'Mais lento do que o teu intervalo';

  @override
  String get paceWrongWay => 'No sentido contrário';

  @override
  String get paceDrifting => 'Mexe-se mais do que manter permite';

  @override
  String get paceSetAim => 'Toca para escolher o objetivo';

  @override
  String get paceBasis =>
      'Tendência das tuas pesagens das últimas 3 semanas, para um jantar salgado não te enganar.';

  @override
  String get paceAimTitle => 'Qual é o teu objetivo?';

  @override
  String get paceAimHint => 'O cartão diz-te se o ritmo encaixa';

  @override
  String get paceLose => 'Perder';

  @override
  String get paceHold => 'Manter';

  @override
  String get paceGain => 'Ganhar';

  @override
  String get paceAuto => 'Automático';

  @override
  String get paceLoseRange => '0,5 a 1 % do teu peso por semana';

  @override
  String get paceHoldRange => 'Dentro de 0,25 % por semana';

  @override
  String get paceGainRange => '0,25 a 0,5 % do teu peso por semana';

  @override
  String get paceAutoHint => 'A partir do teu peso objetivo';

  @override
  String get weekShort => 'sem.';

  @override
  String get weightStack => 'Pilha de pesos';

  @override
  String get weightStackHint =>
      'Os pesos reais desta máquina. + e −, progressão e descargas só caem neles.';

  @override
  String get weightStackOff => 'Desligada: saltos de peso normais';

  @override
  String get stackFrom => 'De';

  @override
  String get stackTo => 'Até';

  @override
  String get stackEvery => 'A cada';

  @override
  String get stackFill => 'Preencher a pilha';

  @override
  String get stackTapToFix =>
      'Toca num peso para corrigir um estranho ou tirá-lo.';

  @override
  String get stackAddWeight => 'Adicionar um peso';

  @override
  String get stackEditWeight => 'Peso no pino';

  @override
  String get stackClear => 'Tirar a pilha';

  @override
  String stackCount(int n) {
    return '$n pesos';
  }

  @override
  String get healthLinksTitle => 'Com os teus treinos';

  @override
  String get healthLinkHeart => 'Frequência cardíaca do relógio';

  @override
  String get healthLinkHeartHint =>
      'Frequência média e máxima de cada treino, seja qual for o relógio';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Pesagens de outras apps';

  @override
  String get healthLinkWeightHint =>
      'As pesagens da tua balança dos últimos 30 dias. Nunca substitui uma que escreveste.';

  @override
  String get healthLinkDenied => 'O Health Connect não deu permissão';

  @override
  String get healthOpenSettings => 'Abrir';

  @override
  String hrMaxShort(int bpm) {
    return 'máx. $bpm';
  }

  @override
  String get setNote => 'Nota desta série';

  @override
  String get setNoteHint => 'Pegada, um incômodo, uma dica que funcionou…';

  @override
  String setNoteLast(String note) {
    return 'Da última vez: $note';
  }

  @override
  String get lastTimeNotes => 'Da última vez';

  @override
  String setNoteLine(int n, String note) {
    return 'Série $n · $note';
  }

  @override
  String get newMeasure => 'Nova medida';

  @override
  String get newMeasureHint =>
      'O que quiser acompanhar: pulso, frequência em repouso, água corporal…';

  @override
  String get measureKindLength => 'Comprimento';

  @override
  String get measureKindLengthHint => 'Em cm ou polegadas, como as outras';

  @override
  String get measureKindOther => 'Outra';

  @override
  String get measureKindOtherHint => 'Com a sua própria unidade';

  @override
  String get measureUnit => 'Unidade';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => 'Pulso, frequência em repouso…';

  @override
  String get measureRename => 'Renomear';

  @override
  String measureDeleteTitle(String name) {
    return 'Apagar $name?';
  }

  @override
  String get measureDeleteBody =>
      'Todos os valores que você anotou para ela vão junto.';

  @override
  String get measureDelete => 'Apagar esta medida';

  @override
  String get measureEvery => 'Lembrar de medir';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Em $n dias',
      one: 'Amanhã',
      zero: 'Hoje',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Hora de medir';

  @override
  String get notifMeasureChannel => 'Medidas corporais';

  @override
  String get notifMeasureChannelWhy =>
      'Um aviso quando for hora de medir de novo.';

  @override
  String get notifMeasureTitle => 'Hora de se medir';

  @override
  String notifMeasureBody(int n) {
    return '$n dias desde a última vez. Mesmo lugar, mesma hora do dia.';
  }

  @override
  String get healthLinkWrite => 'Salvar seus treinos';

  @override
  String get healthLinkWriteHint =>
      'Cada treino terminado vai para o Health Connect com horário e tipo, para outros apps também contarem. Envia também os últimos 30 dias.';

  @override
  String get healthWorkoutTitle => 'Treino';

  @override
  String get circuits => 'Circuitos por tempo';

  @override
  String get circuitsHint =>
      'Trabalho e descanso no relógio, rodada após rodada';

  @override
  String get newCircuit => 'Novo circuito';

  @override
  String get editCircuit => 'Editar circuito';

  @override
  String get circuitDefaultName => 'Circuito';

  @override
  String get circuitNameHint => 'Nome, como Finalizador de core';

  @override
  String get circuitRounds => 'Rodadas';

  @override
  String get circuitRoundRest => 'Descanso entre rodadas';

  @override
  String get circuitWork => 'Trabalho';

  @override
  String get circuitRest => 'Pausa';

  @override
  String get circuitAdd => 'Adicionar exercício';

  @override
  String get circuitEmpty =>
      'Adicione os exercícios na ordem em que vai fazê-los. Um pode aparecer duas vezes, como a prancha lateral de cada lado.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps exercícios',
      one: '1 exercício',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds rodadas',
      one: '1 rodada',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Começar';

  @override
  String get circuitGetReady => 'Prepare-se';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Rodada $n de $total';
  }

  @override
  String circuitNext(String name) {
    return 'Próximo: $name';
  }

  @override
  String get circuitFinishLine => 'O último e pronto';

  @override
  String get circuitDone => 'Circuito feito';

  @override
  String circuitDoneBody(String time) {
    return '$time · salvo no seu histórico';
  }

  @override
  String get circuitStopTitle => 'Parar o circuito?';

  @override
  String get circuitStopBody => 'O que você já fez fica salvo no histórico.';

  @override
  String get circuitStop => 'Parar';

  @override
  String get circuitKeepGoing => 'Continuar';

  @override
  String circuitDeleteTitle(String name) {
    return 'Apagar $name?';
  }

  @override
  String get circuitDeleteBody =>
      'Os treinos que você já fez com ele ficam no histórico.';

  @override
  String get circuitPickExercise => 'Escolha um exercício';

  @override
  String get circuitNoSteps => 'Adicione pelo menos um exercício';

  @override
  String get circuitPrevious => 'Anterior';

  @override
  String get circuitUpNext => 'Agora vem';

  @override
  String get foodGroupNew => 'Nova categoria';

  @override
  String get foodGroupHint => 'Pratos prontos, congelados…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos',
      one: '1 alimento',
      zero: 'Nenhum alimento ainda',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'Excluir $name?';
  }

  @override
  String get foodGroupDeleteBody =>
      'Seus alimentos continuarão salvos, apenas sem essa categoria.';

  @override
  String onbHello(String name) {
    return 'Olá, $name';
  }

  @override
  String get onbPlaceHero => 'exercícios que você pode fazer';

  @override
  String get settingsRests => 'Descansos';

  @override
  String get settingsDuring => 'Durante o treino';

  @override
  String get settingsLook => 'Aparência';

  @override
  String get importCardTitle => 'Traz os teus treinos para aqui';

  @override
  String get importCardBody => 'Do Hevy, Strong, FitNotes e mais';

  @override
  String get checkInTitle => 'Como você estava?';

  @override
  String get checkInSleep => 'Sono';

  @override
  String get checkInEnergy => 'Energia';

  @override
  String get checkInSkip => 'Opcional';

  @override
  String get checkInLevel1 => 'Péssimo';

  @override
  String get checkInLevel2 => 'Fraco';

  @override
  String get checkInLevel3 => 'Ok';

  @override
  String get checkInLevel4 => 'Bom';

  @override
  String get checkInLevel5 => 'Ótimo';

  @override
  String get checkInSetting => 'Sono e energia';

  @override
  String get checkInSettingHint => 'Perguntar ao terminar cada treino';

  @override
  String get readinessTitle => 'Sono e energia';

  @override
  String get readinessWaiting => 'Continue avaliando seus treinos';

  @override
  String get readinessWaitingHint =>
      'Depois de alguns dias bons e ruins você vai ver como eles mudam suas cargas.';

  @override
  String readinessSleepLess(int n) {
    return 'Nos dias de pouco sono você levanta $n% menos';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Curioso: nos dias de pouco sono você levanta $n% mais';
  }

  @override
  String get readinessSleepNone => 'O sono quase não muda suas cargas';

  @override
  String readinessEnergyLess(int n) {
    return 'Nos dias de pouca energia você levanta $n% menos';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'Nos dias de pouca energia você ainda levanta $n% mais';
  }

  @override
  String get readinessEnergyNone => 'Sua energia quase não muda suas cargas';

  @override
  String get readinessHint =>
      'Compara cada 1RM estimado com o seu melhor dos 90 dias anteriores.';

  @override
  String get readinessLast30 => 'Média dos últimos 30 dias';

  @override
  String get kindSport => 'Esporte';

  @override
  String get clearWorkouts => 'Apagar só os treinos';

  @override
  String get clearWorkoutsNone => 'Não há treinos para apagar';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Apagar $n treinos?',
      one: 'Apagar 1 treino?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Seu histórico, recordes e medalhas vão embora. Rotinas, exercícios, fotos, medidas, nutrição e ajustes ficam. Exporte um backup antes se quiser recuperá-los.';

  @override
  String get clearWorkoutsConfirm => 'Apagar treinos';

  @override
  String get clearWorkoutsDone => 'Treinos apagados';

  @override
  String get reportTitle => 'Relatório';

  @override
  String get reportHint => 'Escolha as datas e compartilhe em PDF ou CSV';

  @override
  String get reportCustom => 'Outro';

  @override
  String get reportPickRange => 'Escolher datas';

  @override
  String get reportEmpty => 'Nada registrado entre essas datas.';

  @override
  String get reportKicker => 'RELATÓRIO DE TREINO';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'TREINOS';

  @override
  String get reportPerWeek => 'POR SEMANA';

  @override
  String get reportHours => 'HORAS';

  @override
  String get reportVsPrev =>
      'As porcentagens comparam com o mesmo número de dias logo antes.';

  @override
  String get reportRecords => 'Novos recordes';

  @override
  String get reportLifts => 'Exercícios';

  @override
  String get reportSessionsCol => 'DIAS';

  @override
  String get reportBestCol => 'MELHOR 1RM';

  @override
  String get reportChangeCol => 'MUDANÇA';

  @override
  String get reportBestHint =>
      'O melhor 1RM é estimado a partir das suas séries. A mudança compara o primeiro e o último dia do exercício neste relatório.';

  @override
  String get reportMuscles => 'Séries por músculo';

  @override
  String get reportBody => 'Corpo e recuperação';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nutrição · média de $n dias',
      one: 'Nutrição · média de 1 dia',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n novos recordes',
      one: '1 novo recorde',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercícios',
      one: '1 exercício',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal e $protein g de proteína por dia · $days dias registrados';
  }

  @override
  String get reportShareCsv => 'Exportar CSV';

  @override
  String get reportChooseCsv => 'Escolha quais arquivos CSV compartilhar.';

  @override
  String get reportWeighIns => 'Pesagens';

  @override
  String get reportSessionDetails => 'Detalhes das sessões';

  @override
  String get reportShareCsvBoth => 'Exportar CSV (treinos e nutrição)';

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
  String get fastTracker => 'Jejum intermitente';

  @override
  String fastTitle(int fast, int eat) {
    return 'Jejum $fast:$eat';
  }

  @override
  String get fastOptions => 'Opções de jejum';

  @override
  String get fastWindowOpen => 'Janela de alimentação aberta';

  @override
  String get fastLeft => 'Restante';

  @override
  String get fastDoneLabel => 'Meta atingida';

  @override
  String get fastIdle => 'Inicie após sua última refeição';

  @override
  String fastLast(String time) {
    return 'Último jejum: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n seguidos';
  }

  @override
  String fastReached(String time) {
    return '$time além da sua meta';
  }

  @override
  String fastEndsAt(String time) {
    return 'Termina às $time';
  }

  @override
  String fastSince(String time) {
    return 'Desde $time';
  }

  @override
  String get fastStartedAt => 'Quando você começou o jejum?';

  @override
  String get fastStart => 'Iniciar jejum';

  @override
  String fastFromMeal(String time) {
    return 'A partir de $time';
  }

  @override
  String get fastEnd => 'Finalizar jejum';

  @override
  String get fastCancel => 'Cancelar este jejum';

  @override
  String get fastPlan => 'Plano de jejum';

  @override
  String get fastPlanHint => 'Horas de jejum : horas de alimentação';

  @override
  String get fastThisWeek => 'Últimos 7 dias';

  @override
  String get fastCount => 'Jejuns';

  @override
  String get fastReachedCount => 'Atingidos';

  @override
  String get fastAverage => 'Média';

  @override
  String get fastHistory => 'Jejuns recentes';

  @override
  String get notifFastLiveChannel => 'Jejum em andamento';

  @override
  String get notifFastLiveChannelWhy =>
      'Uma contagem discreta enquanto você está em jejum.';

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
  String get notifFastChannel => 'Jejum';

  @override
  String get notifFastChannelWhy =>
      'Avisa quando sua meta de jejum for concluída.';

  @override
  String get notifFastLiveTitle => 'Em jejum';

  @override
  String notifFastLiveBody(String time) {
    return 'Sua janela de alimentação abre às $time';
  }

  @override
  String get notifFastDoneTitle => 'Jejum concluído';

  @override
  String notifFastDoneBody(int n) {
    return '$n horas. Sua janela de alimentação está aberta.';
  }

  @override
  String get newExerciseHint =>
      'Só o nome é obrigatório. O resto ajuda, mas você pode adicionar depois.';

  @override
  String get supportThanksTitle => 'Obrigado por estar aqui 🤍';

  @override
  String get supportThanksBody =>
      'O GymMane é grátis e sempre será, sem anúncios e nada escondido.\n\nSe ele te ajuda a treinar, me pagar um café alegra o meu dia ☕\nE se não der, tudo bem: uma estrela no GitHub também ⭐';

  @override
  String get perfSetting => 'Desempenho';

  @override
  String get perfSheetHint =>
      'Quanto dos recursos do celular o GymMane usa. Você pode ajustar cada parte abaixo.';

  @override
  String get perfLite => 'Econômico';

  @override
  String get perfLiteHint =>
      'Sem desfoque e animações mais discretas. Para celulares que sofrem com lentidão.';

  @override
  String get perfBalanced => 'Equilibrado';

  @override
  String get perfBalancedHint =>
      'Desfoque e animações fluidas sem drenar a bateria.';

  @override
  String get perfMax => 'Desempenho máximo';

  @override
  String perfMaxHint(int hz) {
    return 'Desfoque refinado e tela a $hz Hz. Para celulares topo de linha.';
  }

  @override
  String get perfMaxHintNoHz =>
      'Desfoque refinado em tudo. Para celulares topo de linha.';

  @override
  String get perfCustom => 'Personalizado';

  @override
  String get perfTweak => 'Ajuste fino';

  @override
  String get perfFine => 'Desfoque refinado';

  @override
  String get perfFineHint =>
      'Bordas mais suaves e fundo mais nítido atrás de painéis';

  @override
  String perfHz(int hz) {
    return 'Tela a $hz Hz';
  }

  @override
  String get perfHzHint =>
      'Rolagem muito mais fluida, consumindo um pouco mais de bateria';

  @override
  String get lowEndLiteBody =>
      'O modo Econômico (sem desfoque, animações mais simples) rodará melhor no seu aparelho. Você pode mudar em Configurações ➔ Geral ➔ Desempenho.';

  @override
  String get lowEndLiteOn => 'Ativar modo Econômico';

  @override
  String get dayOffHint => 'Sua sequência e os lembretes ignoram este dia';

  @override
  String get dayOffTrained => 'Treinei, só esqueci de registrar';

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
  String get dayOffSick => 'Doença';

  @override
  String get dayOffTravel => 'Viagem';

  @override
  String get dayOffInjury => 'Lesão';

  @override
  String get dayOffRest => 'Descanso';

  @override
  String get altsTitle => 'Alternativas';

  @override
  String get altsHint => 'Caso o aparelho esteja ocupado';

  @override
  String altsPickHint(int count) {
    return 'Escolha até $count. Se o aparelho estiver ocupado, troque com um toque.';
  }

  @override
  String get placeDumbbells => 'Halteres';

  @override
  String get dumbbellsHint =>
      'O peso de um único halter. A progressão e os botões + e − só passarão por estes valores.';

  @override
  String get dumbbellOther => 'Outro peso';

  @override
  String get tuneTitle => 'Volume de hoje';

  @override
  String get tuneHint =>
      'Diga como cada músculo respondeu para ajustar as séries do próximo treino.';

  @override
  String get tuneLess => 'Pouco estímulo';

  @override
  String get tuneRight => 'Na medida';

  @override
  String get tuneMore => 'Exagerado';

  @override
  String tuneNext(String sets, String name) {
    return 'Próxima vez: $sets de $name';
  }

  @override
  String get tuneSame => 'Mantém o mesmo na próxima vez';

  @override
  String get tuneSetting => 'Ajustar séries por músculo';

  @override
  String get tuneSettingHint =>
      'Após o treino, avalie cada músculo para calibrar as próximas séries';

  @override
  String insightLoad(int pct) {
    return '$pct% mais séries que a sua média semanal. Fique atento à sua recuperação.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias sem treinar',
      one: '1 dia sem treinar',
    );
    return '$muscle: $_temp0.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Você empurra mais do que puxa: $a séries contra $b nas últimas quatro semanas.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Você puxa mais do que empurra: $a séries contra $b nas últimas quatro semanas.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: $pct% mais forte que no mês passado.';
  }

  @override
  String recapPull(String month) {
    return 'Continue puxando para ver seu $month';
  }

  @override
  String get recapRelease => 'Solte';

  @override
  String recapHi(String name) {
    return 'Olá, $name';
  }

  @override
  String recapReady(String month) {
    return 'Vamos ver o que você fez em $month?';
  }

  @override
  String get recapGo => 'Vamos lá';

  @override
  String recapEmpty(String month) {
    return 'Ainda não há treinos em $month. O primeiro libera tudo.';
  }

  @override
  String get recapClose => 'Fechar';

  @override
  String get recapShare => 'Compartilhar';

  @override
  String get recapWorkoutsKicker => 'Este mês você fez';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'treinos',
      one: 'treino',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Em $n dias diferentes',
      one: 'Em um só dia',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Tempo sob a barra';

  @override
  String recapLongest(String time, String date) {
    return 'Sessão mais longa: $time, em $date';
  }

  @override
  String get recapVolumeKicker => 'Você moveu';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Como levantar $count carros',
      one: 'Como levantar um carro',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'O que mais: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Músculo do mês';

  @override
  String get recapRecordsKicker => 'Recordes novos';

  @override
  String recapNoRecords(int n) {
    return 'Sem recordes desta vez, mas $n séries na conta.';
  }

  @override
  String get recapHabitKicker => 'Seu momento';

  @override
  String recapHabitStart(String time) {
    return 'Você costuma começar às $time';
  }

  @override
  String get recapShareKicker => 'Seu mês, pronto para compartilhar';

  @override
  String get recapTickWorkouts => 'Treinos';

  @override
  String get recapTickTime => 'Tempo';

  @override
  String get recapTickVolume => 'Carga';

  @override
  String get recapTickRecords => 'Recordes';

  @override
  String recapAvg(int n) {
    return '$n min por treino em média';
  }

  @override
  String get recapLiftKicker => 'Exercício do mês';

  @override
  String get recapBest => 'Melhor';

  @override
  String get recapTimes => 'Dias';

  @override
  String get recapDaysLabel => 'Dias';

  @override
  String get recapAvgLabel => 'Média';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$workouts treinos em $days dias';
  }

  @override
  String get recapFavLabel => 'Seu dia';

  @override
  String get recapWatermark => 'diário de academia grátis';

  @override
  String get recapTickSteps => 'Passos';

  @override
  String get recapTickFood => 'Comida';

  @override
  String get recapCardioKicker => 'Cardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treinos',
      one: 'um treino',
    );
    return '$minutes min em $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treinos de cardio',
      one: 'Um treino de cardio',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Seu favorito: $name';
  }

  @override
  String get recapStepsKicker => 'Você caminhou';

  @override
  String get recapStepsWord => 'passos';

  @override
  String recapStepsAvg(String value) {
    return '$value por dia em média';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Melhor dia: $value, $date';
  }

  @override
  String get recapFoodKicker => 'No seu prato';

  @override
  String get recapLiftRest => 'Logo atrás';

  @override
  String recapSameAs(String month) {
    return 'Igual a $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$value a mais que em $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$value a menos que em $month';
  }

  @override
  String get recapTickMedals => 'Medalhas';

  @override
  String get recapTickSleep => 'Sono';

  @override
  String get recapMedalsKicker => 'Medalhas que você ganhou';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'E mais $n',
      one: 'E mais uma',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Você dormiu';

  @override
  String get recapSleepAvg => 'por noite em média';

  @override
  String recapSleepBest(String value, String date) {
    return 'Melhor noite: $value, $date';
  }

  @override
  String get recapCardSummary => 'Resumo';

  @override
  String get recapCardCalendar => 'Calendário';

  @override
  String get recapCardLift => 'Exercício';

  @override
  String get recapPeakKicker => 'Sua sessão mais dura';

  @override
  String get recapTickPeak => 'Sessão';

  @override
  String get recapFreshKicker => 'Primeira vez este mês';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'exercícios novos',
      one: 'exercício novo',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Novo';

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
    return '$n dias seguidos, sua maior sequência';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treinos',
      one: '1 treino',
    );
    return 'Há um ano: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Ficou de fora este mês: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'de proteína por dia · meta $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'No seu prato $n dias',
      one: 'No seu prato 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Proteína · g/dia';

  @override
  String get recapFoodGoalDays => 'Meta cumprida';

  @override
  String get recapFoodWaterLabel => 'Água/dia';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Sua comida do mês';

  @override
  String get onbSpeedTitle => 'Deixar o app mais leve';

  @override
  String get onbSpeedWhy =>
      'Seu celular parece estar trabalhando pesado. Desative estes efeitos para tudo fluir melhor: teste e veja a prévia.';

  @override
  String get onbSpeedMotion => 'Animações';

  @override
  String get onbSpeedBlurHint =>
      'Efeito de vidro fosco atrás de painéis e barras';

  @override
  String get onbSpeedMotionHint => 'Transições e telas que deslizam';

  @override
  String get onbSpeedLater =>
      'Você pode alterar isso quando quiser em Configurações ➔ Geral ➔ Desempenho.';

  @override
  String get notifSoundSetting => 'Sons de notificação';

  @override
  String get notifSoundRowHint => 'Como cada tipo de lembrete soa';

  @override
  String get notifSoundHint =>
      'Escolha um som para cada lembrete. “Do telefone” abre os toques do sistema, onde você pode usar músicas próprias.';

  @override
  String get notifSoundTrain => 'Treinos';

  @override
  String get notifSoundFood => 'Alimentação, suplementos e jejum';

  @override
  String get notifSoundOther => 'Fotos e medidas';

  @override
  String get notifSoundNormal => 'Padrão';

  @override
  String get notifSoundPhone => 'Do telefone';

  @override
  String get notifSoundSilent => 'Silencioso';

  @override
  String get notifSoundPhoneHint => 'Toque para ouvir. O som é salvo na hora.';

  @override
  String get notifSoundMore => 'Outro arquivo…';

  @override
  String get notifSoundChange => 'Alterar';

  @override
  String get workoutNoteAdd =>
      'Nota fixada: regulagem do banco, pegada, máquina…';

  @override
  String get autoProgressSetting => 'Progressão automática';

  @override
  String get autoProgressRowHint => 'O que sugerir para o próximo treino';

  @override
  String get autoProgressOff => 'Desativada';

  @override
  String get autoProgressWeight => 'Aumentar carga';

  @override
  String get autoProgressReps => 'Aumentar repetições';

  @override
  String get autoProgressHint =>
      'Ao iniciar um treino, o GymMane já preenche o próximo passo de cada exercício. Em “Aumentar repetições”, você adiciona uma repetição por série até 12; ao atingir a meta, a carga sobe e você recomeça em 8. Você ainda pode ajustar cada exercício individualmente.';

  @override
  String get noteFolders => 'Pastas';

  @override
  String get noteFolderNew => 'Nova pasta';

  @override
  String get noteFolderEdit => 'Editar pasta';

  @override
  String get noteFolderName => 'Nome da pasta';

  @override
  String get noteFolderLabel => 'Pasta';

  @override
  String get noteFolderNone => 'Sem pasta';

  @override
  String get noteFolderDelete => 'Excluir esta pasta?';

  @override
  String get noteFolderDeleteBody =>
      'As notas serão mantidas: elas apenas sairão da pasta.';

  @override
  String get foodArchivedToast => 'Alimento arquivado';

  @override
  String get planArchivedToast => 'Plano arquivado';

  @override
  String get suppArchivedToast => 'Suplemento arquivado';

  @override
  String get voiceSetting => 'Voz no treino';

  @override
  String get voiceSettingHint =>
      'Fala sua próxima série e faz a contagem regressiva do descanso com a voz do celular';

  @override
  String get voiceHello => 'Voz ativada';

  @override
  String voiceRest(String time) {
    return 'Descanse $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Próximo: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    String _temp0 = intl.Intl.pluralLogic(
      reps,
      locale: localeName,
      other: '$reps repetições',
      one: '1 repetição',
    );
    return '$_temp0 com $weight';
  }

  @override
  String voiceReps(int reps) {
    String _temp0 = intl.Intl.pluralLogic(
      reps,
      locale: localeName,
      other: '$reps repetições',
      one: '1 repetição',
    );
    return '$_temp0';
  }

  @override
  String get voiceGo => 'Bora!';

  @override
  String get deloadSetting => 'Semana de deload';

  @override
  String get deloadOff => 'Nunca';

  @override
  String deloadEvery(int weeks) {
    return 'A cada $weeks semanas';
  }

  @override
  String get deloadHint =>
      'A cada poucas semanas, uma mais leve para se recuperar: metade das séries e 10% menos carga. Essa semana não conta para a progressão.';

  @override
  String get deloadRowHint => 'Uma semana regenerativa a cada ciclo';

  @override
  String get deloadNow => 'Semana de deload';

  @override
  String get deloadNowHint => 'Hoje: metade das séries e 10% menos carga';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Em $weeks semanas',
      one: 'Na próxima semana',
      zero: 'Esta semana',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Treinar normalmente';

  @override
  String get voiceSheetTitle => 'Como funciona a voz';

  @override
  String get voicePointRest =>
      'Ao marcar uma série concluída, a voz informa o tempo de descanso e qual é a próxima.';

  @override
  String get voicePointCount =>
      'Ela faz a contagem 3, 2, 1 no fim do descanso para chamar você de volta ao treino.';

  @override
  String get voicePointPhone =>
      'Usa a voz nativa do seu telefone e toca por cima da sua música.';

  @override
  String get voiceTry => 'Testar voz';

  @override
  String get voiceNoEngine =>
      'Seu celular não tem nenhum mecanismo de voz ativado.';

  @override
  String get voiceNoLang =>
      'O pacote de voz do seu idioma não está instalado. Baixe-o nas configurações de voz do celular.';

  @override
  String get voiceOpenSettings => 'Configurações de voz';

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
  String get voiceAnd => 'e';

  @override
  String get repRecordsTitle => 'Recorde de carga por repetições';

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
      other: 'comprimidos',
      one: 'comprimido',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'dosadores',
      one: 'dosador',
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
      other: 'porções',
      one: 'porção',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'UI';

  @override
  String get suppLeft => 'Restante';

  @override
  String get suppLeftHint => 'Opcional';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dura mais $n dias',
      one: 'Dura mais 1 dia',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Acabou';

  @override
  String get lightSession => 'Sessão leve';

  @override
  String get lightSessionHint =>
      'Salva no seu histórico e estatísticas, mas não alterará suas próximas metas de carga.';

  @override
  String get lightSessionNote => 'Não conta para a progressão';

  @override
  String get lightSessionOff => 'Desativar';

  @override
  String get eachSideRepsHint =>
      'Registre as repetições dos lados esquerdo e direito separadamente. A progressão segue o lado mais fraco.';

  @override
  String get repsLeftCol => 'REPS E';

  @override
  String get repsRightCol => 'REPS D';

  @override
  String get repsLeftTitle => 'REPETIÇÕES ESQUERDA';

  @override
  String get repsRightTitle => 'REPETIÇÕES DIREITA';

  @override
  String sidesReps(int l, int r) {
    return 'E$l D$r';
  }

  @override
  String get progSchemeTitle => 'Progressão de carga';

  @override
  String get groupMoveUp => 'Mover grupo para cima';

  @override
  String get groupMoveDown => 'Mover grupo para baixo';

  @override
  String get mealAiRow => 'Perguntar a uma IA';

  @override
  String get mealAiRowHint => 'Copie o pedido e cole a resposta aqui';

  @override
  String get mealAiTitle => 'Refeições com IA';

  @override
  String get mealAiSubtitle =>
      'Funciona com qualquer IA. O app continua 100% offline.';

  @override
  String get mealAiStepAsk => 'Perguntar';

  @override
  String get mealAiStepPaste => 'Colar';

  @override
  String get mealAiWholeDay => 'Dia inteiro';

  @override
  String get mealAiTarget => 'Meta';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Restam $kcal e $protein g de proteína para hoje';
  }

  @override
  String get mealAiStyle => 'Suas preferências';

  @override
  String get mealAiTagProtein => 'Alta proteína';

  @override
  String get mealAiTagVeggie => 'Vegetariano';

  @override
  String get mealAiTagVegan => 'Vegano';

  @override
  String get mealAiTagNoGluten => 'Sem glúten';

  @override
  String get mealAiTagNoLactose => 'Sem lactose';

  @override
  String get mealAiTagQuick => 'Rápido de fazer';

  @override
  String get mealAiTagNoCook => 'Sem cozinhar';

  @override
  String get mealAiTagCheap => 'Econômico';

  @override
  String get mealAiNotesHint => 'Tenho em casa… Não gosto de… Alergias…';

  @override
  String get mealAiOptions => 'Opções';

  @override
  String get mealAiCopy => 'Copiar pedido';

  @override
  String get mealAiCopied => 'Pedido copiado';

  @override
  String get mealAiCopiedHint =>
      'Cole na sua IA favorita e volte aqui com a resposta';

  @override
  String get mealAiShowText => 'Ver o texto do pedido';

  @override
  String get mealAiHideText => 'Ocultar o texto do pedido';

  @override
  String get mealAiPasteHint => 'Cole a resposta da IA aqui';

  @override
  String get mealAiReview => 'Revisar resposta';

  @override
  String get mealAiUnreadable => 'Não encontrei nenhum alimento nesse texto';

  @override
  String get mealAiUnreadableHint =>
      'Peça à IA para enviar apenas o JSON, em um único bloco de código, no formato solicitado.';

  @override
  String get mealAiCopyFix => 'Copiar essa instrução';

  @override
  String mealAiOption(int n) {
    return 'Opção $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Adicionar em $meal';
  }

  @override
  String get mealAiAddDay => 'Adicionar ao dia de hoje';

  @override
  String get mealAiAddPick => 'Adicionar';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimentos adicionados',
      one: '1 alimento adicionado',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Salvar como receita';

  @override
  String get mealAiSavePlan => 'Salvar como plano';

  @override
  String get mealAiRecipeSaved => 'Receita salva';

  @override
  String get mealAiPlanSaved => 'Plano salvo';

  @override
  String get mealAiFlagEstimated => 'Estimado pela IA';

  @override
  String get mealAiFlagAdjusted =>
      'Calorias ajustadas para bater com os macros';

  @override
  String get mealAiFlagDoubtful => 'Valores inconsistentes, confira';

  @override
  String get mealAiFlagNoValues => 'Sem valores nutricionais';

  @override
  String get mealAiFlagNoAmount => 'Sem quantidade informada';

  @override
  String get mealAiTruncated =>
      'A resposta parece cortada. Mantive os alimentos que estavam completos.';

  @override
  String get mealAiAmount => 'Quantidade';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Meta: $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Selecione pelo menos um alimento';

  @override
  String get cholesterolLabel => 'Colesterol';

  @override
  String get mealAiFlagMatched => 'Igual a um alimento que você salvou';

  @override
  String get mealAiNotSame => 'Não é o mesmo';

  @override
  String get homeOrderRow => 'Ordem das seções';

  @override
  String get homeOrderHint =>
      'Toque, segure e arraste para mudar a ordem do Início.';

  @override
  String get homeOrderFolders => 'Atalhos';

  @override
  String get equipNew => 'Novo';

  @override
  String get equipNewTitle => 'Novo equipamento';

  @override
  String get equipNewHint => 'ex. Cinto de musculação';

  @override
  String get homeOrderWeekdays => 'Marcações da semana';

  @override
  String get repsMaxTitle => 'Repetições até';

  @override
  String get repsRangeHint =>
      'Segure as repetições para definir uma faixa como 8-12.';

  @override
  String get repsRangeClear => 'Remover faixa';

  @override
  String get noteLinksLabel => 'LINKS';

  @override
  String get noteLinkAdd => 'Adicionar link';

  @override
  String get noteLinkEdit => 'Editar link';

  @override
  String get noteLinkNameHint => 'Nome';

  @override
  String get noteLinkUrlHint => 'Endereço da web';

  @override
  String get noteLinkInvalid => 'Esse endereço não parece certo';

  @override
  String get changeRest => 'Descanso entre exercícios';

  @override
  String get changeRestHint =>
      'Depois da última série, antes do próximo exercício';

  @override
  String get notifSuppTake => 'Tomado';

  @override
  String get sideRest => 'Descanso entre lados';

  @override
  String get sideRestHint =>
      'Exercícios por lado: o primeiro ✓ encerra um lado';

  @override
  String get gfxCompat => 'Gráficos compatíveis';

  @override
  String get gfxCompatHint =>
      'Para celulares em que as letras aparecem quebradas. O desfoque continua, alguns efeitos ficam mais simples';

  @override
  String get gfxRestartTitle => 'Reiniciar o GymMane?';

  @override
  String get gfxRestartBody =>
      'Ele fecha e abre de novo para mudar o jeito de desenhar a tela. Nada do que você salvou se perde.';

  @override
  String get gfxRestart => 'Reiniciar';

  @override
  String get webSynced => 'Atualizado com mudanças de outro dispositivo';

  @override
  String get webSyncedPhone => 'As mudanças do seu celular chegaram';

  @override
  String get webWelcomeBlurb =>
      'Tudo fica no seu próprio servidor. Sem conta, sem nuvem, nada para pagar.';

  @override
  String get webOwnServer => 'Seu servidor, suas regras';

  @override
  String get webOwnServerWhy =>
      'Sem contas e sem nuvem de terceiros. Seus dados ficam onde você roda.';

  @override
  String get webServerSaved => 'Salvo no seu servidor';

  @override
  String get webServerOffline => 'Não foi possível conectar ao seu servidor';

  @override
  String get webServerLocal => 'Salvo neste navegador';

  @override
  String get webServerTitle => 'Seu servidor';

  @override
  String webPhoneLast(String date) {
    return 'Última cópia do seu celular: $date';
  }

  @override
  String get webPhoneNone => 'Ainda não chegou nenhuma cópia do seu celular';

  @override
  String get webPhoneScan => 'Trazer do celular';

  @override
  String get webPhoneExport => 'Enviar para o celular';

  @override
  String get webPhoneExportDone =>
      'Deixado na pasta compartilhada. Seu celular traz quando sincronizar';

  @override
  String get webPhoneImported => 'As mudanças do seu celular chegaram';

  @override
  String get webPhoneNothing => 'Nada de novo do seu celular';

  @override
  String get webPhoneHow =>
      'Ative no celular o backup automático numa pasta que você sincroniza com o Syncthing. O servidor e o celular trazem sozinhos as mudanças um do outro, e juntar nunca apaga nada.';

  @override
  String get webPhoneGuide => 'Como configurar';

  @override
  String get webSignOut => 'Sair';

  @override
  String get wearSyncTitle => 'Celular';

  @override
  String get wearSyncNever => 'Ainda não sincronizado';

  @override
  String wearSyncLast(String when) {
    return 'Sincronizado em $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treinos esperando para ir ao celular',
      one: '1 treino esperando para ir ao celular',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Sincronizar agora';

  @override
  String get wearSyncHow =>
      'No celular, ative Configurações › Relógio Wear OS e abra o GymMane nos dois.';

  @override
  String get routinesOrder => 'Reordenar rotinas';

  @override
  String get routinesOrderHint => 'Arraste para mudar a ordem em que aparecem.';

  @override
  String get webPhoneOff =>
      'A sincronização com o celular está desligada neste servidor';

  @override
  String get toolGroupBody => 'Corpo';

  @override
  String get toolNameProtein => 'Proteína';

  @override
  String get toolTitleProtein => 'Proteína por dia';

  @override
  String get toolDescProtein => 'Quanta proteína por dia';

  @override
  String get toolHintProtein => 'Gramas por dia, divididos entre as refeições';

  @override
  String get proteinGoalLabel => 'Meta';

  @override
  String get proteinExplain =>
      'Baseado na faixa em que a maioria dos estudos concorda para quem treina: mais quando você está perdendo peso, para manter o músculo. Passar dela é seguro, só acrescenta pouco.';

  @override
  String get toolNameWater => 'Água';

  @override
  String get toolTitleWater => 'Água por dia';

  @override
  String get toolDescWater => 'Quanto beber por dia';

  @override
  String get toolHintWater => 'Litros por dia, contando a comida';

  @override
  String get waterTrainingLabel => 'Treino por dia';

  @override
  String get waterExplain =>
      'Cerca de 35 ml por quilo de peso corporal, mais um pouco para cada minuto de treino. Beba mais em dias quentes.';

  @override
  String get autoBackupSync => 'Sincronizar agora';

  @override
  String get autoBackupMerged =>
      'As mudanças dos seus outros dispositivos chegaram';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint =>
      'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Pasta compartilhada';

  @override
  String get webPhoneFolderHow =>
      'Escolhida ao instalar o servidor. Para mudar, defina GYMMANE_SYNC no arquivo .env do servidor e reinicie.';

  @override
  String get webPhoneOffHow =>
      'Para ativar, remova GYMMANE_SYNC=off do arquivo .env do servidor e reinicie.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n celulares sincronizados',
      one: '1 celular sincronizado',
      zero: 'Nenhum celular sincronizou ainda',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Não foi possível ler a pasta: $error';
  }

  @override
  String get duplicateExercise => 'Duplicar';

  @override
  String exerciseCopyName(String name) {
    return '$name (cópia)';
  }

  @override
  String get foodAiRow => 'Preencher com IA';

  @override
  String get foodAiRowHint => 'A partir de um rótulo, um print ou um link';

  @override
  String get foodAiTitle => 'Alimento com IA';

  @override
  String get foodAiHow =>
      'Copie a solicitação e cole em um chatbot junto com uma foto do rótulo nutricional, um print do produto ou um link. Depois, cole a resposta aqui.';

  @override
  String get foodAiCheck =>
      'O formulário é preenchido automaticamente. Confira os valores no rótulo antes de salvar.';

  @override
  String get foodAiFill => 'Preencher os dados do alimento';

  @override
  String get foodAiFilled => 'Dados do alimento preenchidos';

  @override
  String get foodAiFilledHint => 'Confira os valores antes de salvar';

  @override
  String get fastAdd => 'Registrar um jejum anterior';

  @override
  String get fastAddTitle => 'Adicionar jejum';

  @override
  String get fastEditTitle => 'Editar jejum';

  @override
  String get fastStartRow => 'Início';

  @override
  String get fastEndRow => 'Término';

  @override
  String get fastEndedAt => 'Quando você terminou o jejum?';

  @override
  String fastLasted(String time) {
    return 'Durou $time';
  }

  @override
  String get fastErrFuture => 'O horário de término não pode estar no futuro';

  @override
  String get fastErrOrder => 'O término deve ser depois do início';

  @override
  String get fastErrShort => 'O jejum deve durar pelo menos 10 minutos';

  @override
  String get fastErrOverlap => 'Esse período coincide com outro jejum';

  @override
  String get fastSaved => 'Jejum salvo';

  @override
  String get fastAdjust => 'Ajustar';

  @override
  String get keepCounting => 'Continuar contando';

  @override
  String get keepCountingHint => 'Apita no seu tempo e continua até você parar';

  @override
  String get holdOvertime => 'Tempo extra';

  @override
  String get pairSetting => 'Par de halteres';

  @override
  String get pairSettingHint =>
      'Registre o peso de um. O volume conta os dois.';

  @override
  String get helpCommon => 'Perguntas frequentes';

  @override
  String get helpQuestions => 'Perguntas';

  @override
  String get helpNoResults => 'Nada corresponde. Tente outra palavra';

  @override
  String get helpLbQ => 'Posso usar lb em só um exercício?';

  @override
  String helpLbA(String option) {
    return 'Sim. Durante o treino, abra o menu ⋯ do exercício e escolha “$option”.';
  }

  @override
  String get helpSupersetQ => 'Como faço um superset?';

  @override
  String get helpSupersetA =>
      'No editor da rotina, toque no elo entre dois exercícios para encadeá-los.';

  @override
  String get helpRangeQ => 'Como defino uma faixa de repetições como 8-12?';

  @override
  String get helpRangeA =>
      'No editor da rotina, mantenha pressionadas as repetições.';

  @override
  String get helpRestQ => 'Cada exercício pode ter seu próprio descanso?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Sim: abra o exercício › $settings › $rest. Seu descanso padrão fica em Configurações › $section.';
  }

  @override
  String get helpSidesQ => 'Como registro esquerda e direita separadamente?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Abra o exercício › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Halteres: registro um ou os dois?';

  @override
  String helpPairA(String pair) {
    return 'Um. Ative “$pair” nas configurações do exercício e o volume conta os dois.';
  }

  @override
  String get helpKeepQ => 'Uma série por tempo pode passar do tempo?';

  @override
  String helpKeepA(String keep) {
    return 'Sim: ative “$keep” nas configurações do exercício. Apita no seu tempo e continua contando até você parar.';
  }

  @override
  String get helpDayOffQ => 'Como marco um dia de descanso, doença ou viagem?';

  @override
  String get helpDayOffA =>
      'No Início, mantenha pressionado o dia na sua semana. A sequência e o lembrete o deixam em paz.';

  @override
  String get helpImportQ =>
      'Posso trazer meus treinos do Hevy, Strong ou outro app?';

  @override
  String helpImportA(String section, String row) {
    return 'Sim: Configurações › $section › $row. Também lê FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur e Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Como passo meus dados para um celular novo?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Exporte uma cópia em Configurações › $section e abra-a no celular novo com “$import”.';
  }

  @override
  String get helpSlowQ => 'O app está lento no meu celular';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Configurações › $section › $perf › $lite. Desliga o desfoque, a parte mais pesada.';
  }

  @override
  String get helpStreakQ => 'Por que perdi minha sequência?';

  @override
  String helpStreakA(String section, String row) {
    return 'No plano semanal, deixar de treinar num dia previsto interrompe a sequência. Pressione e segure o dia na tela Início para marcá-lo como folga ou ative Configurações › $section › $row para contar só a meta semanal.';
  }

  @override
  String get helpPlatesQ => 'Quantas anilhas vão na barra?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Use “$tool” em Ferramentas. As anilhas e a barra da sua academia ficam em “$places”.';
  }

  @override
  String get helpRaceQ => 'Como me comparo com meu último treino?';

  @override
  String helpRaceA(String race) {
    return 'Durante o treino, toque na pílula no topo: “$race”.';
  }

  @override
  String get helpFastQ => 'Esqueci de terminar meu jejum';

  @override
  String helpFastA(String adjust) {
    return 'Termine-o e toque em “$adjust” no aviso, ou toque no jejum na folha de jejum para mudar os horários.';
  }

  @override
  String get helpGo => 'Mostrar';

  @override
  String get helpHomeOrderQ => 'Posso mudar a ordem do Início?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Sim: Configurações › $section › “$row”. Segure e arraste as seções, ou desligue as que você não usa.';
  }

  @override
  String get helpCustomQ => 'Posso criar meu próprio exercício?';

  @override
  String helpCustomA(String button) {
    return 'Sim: em Exercícios, toque em “$button”. Você escolhe nome, músculos e equipamento, e ele funciona como qualquer outro.';
  }

  @override
  String get helpWarmupQ => 'O app pode adicionar séries de aquecimento?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Sim: abra o exercício › $settings › “$warm”. Para calcular à mão, use “$tool” em Ferramentas.';
  }

  @override
  String get helpPassQ => 'Posso guardar o cartão da academia no app?';

  @override
  String helpPassA(String row, String section) {
    return 'Sim: “$row” em Configurações › $section. Mostra o código de barras ou QR para escanear na entrada.';
  }

  @override
  String get helpStepsQ => 'Por que não vejo meus passos?';

  @override
  String helpStepsA(String row, String section) {
    return 'Os passos vêm do Health Connect, que vem com o Android 14 ou mais novo. Em celulares mais antigos não está disponível. Se você tiver, ative “$row” em Configurações › $section.';
  }

  @override
  String get helpNfcQ => 'Posso começar o treino tocando o celular?';

  @override
  String helpNfcA(String row, String section) {
    return 'Sim, com um adesivo NFC: “$row” em Configurações › $section. Cole na academia e tocar nele abre o treino de hoje.';
  }

  @override
  String get helpCleanQ => 'Como deixo a tela de Nutrição mais limpa?';

  @override
  String helpCleanA(String button) {
    return 'Em Nutrição, toque no botão de controles no topo (“$button”) e desligue o que você não acompanha.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Também trabalha $muscles';
  }

  @override
  String get wearSyncAllow => 'Permitir Bluetooth';

  @override
  String get wearSyncSearching => 'Procurando o celular…';

  @override
  String get wearSyncNotFound => 'Celular não encontrado';

  @override
  String get wearSyncBluetoothOff => 'O Bluetooth está desligado';

  @override
  String get watchRow => 'Relógio Wear OS';

  @override
  String get watchTitle => 'Relógio Wear OS';

  @override
  String get watchSubtitle =>
      'Suas rotinas no pulso e seus treinos de volta no celular';

  @override
  String get watchPoint1 => 'Instale o GymMane no relógio';

  @override
  String get watchPoint1Body =>
      'É o mesmo app do celular. Toque para ver o guia de instalação.';

  @override
  String get watchPoint2 => 'Abra o GymMane nos dois';

  @override
  String get watchPoint2Body =>
      'Eles sincronizam sozinhos pelo Bluetooth que já liga o celular e o relógio. Sem Internet.';

  @override
  String get watchPoint3 => 'Treine com o relógio';

  @override
  String get watchPoint3Body =>
      'O que você faz no relógio chega ao celular na próxima vez que os dois estiverem abertos.';

  @override
  String get watchUse => 'Sincronizar com o relógio';

  @override
  String get watchUseHint =>
      'Só se você tiver relógio. Pede permissão para usar o Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Ativar Bluetooth';

  @override
  String get watchSyncNow => 'Sincronizar agora';

  @override
  String get watchSearching => 'Procurando o relógio…';

  @override
  String get watchSearchingHint =>
      'Abra o GymMane no relógio se ainda não estiver aberto.';

  @override
  String get watchBluetoothOff => 'O Bluetooth está desligado.';

  @override
  String get watchNotFound =>
      'Relógio não encontrado. Abra o GymMane nele e tente de novo.';

  @override
  String get watchNever => 'Ainda não sincronizado.';

  @override
  String watchLast(String when) {
    return 'Sincronizado em $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Sincronizado com $name em $when.';
  }

  @override
  String get watchTip =>
      'Beta: ainda não testado em todos os relógios. Se falhar, conte no GitHub.';

  @override
  String get mineralsTracker => 'Ferro e potássio';

  @override
  String get ironLabel => 'Ferro';

  @override
  String get potassiumLabel => 'Potássio';

  @override
  String mineralsCoverage(int known, int total) {
    return '$known de $total alimentos de hoje têm dados de ferro e potássio';
  }

  @override
  String get mineralsHint =>
      'Poucos alimentos da lista têm dados de ferro e potássio, então o total só inclui os que têm. Adicione esses dados aos seus alimentos ou preencha com IA.';

  @override
  String get qsRow => 'Blocos nas configurações rápidas';

  @override
  String get qsRowHint =>
      'O treino de hoje ou o seu passe da academia, pelo painel de cima';

  @override
  String get qsTitle => 'Blocos nas configurações rápidas';

  @override
  String get qsSubtitle =>
      'Puxe as configurações rápidas e chegue com um toque, sem procurar o app';

  @override
  String get qsToday => 'Treino de hoje';

  @override
  String get qsTodayHint =>
      'Como o adesivo NFC: abre o que está planejado para hoje';

  @override
  String get qsPass => 'Passe da academia';

  @override
  String qsPassHint(String name) {
    return 'Abre $name para passar na catraca';
  }

  @override
  String get qsPassNone => 'Adicione primeiro o seu passe da academia';

  @override
  String get qsRest => 'Dia de descanso';

  @override
  String get qsAdd => 'Adicionar';

  @override
  String get qsAdded => 'Adicionado';

  @override
  String get qsManual =>
      'Puxe as configurações rápidas, toque no lápis e arraste o bloco do GymMane para os seus.';

  @override
  String get qsPassUse => 'Abrir pelas configurações rápidas';

  @override
  String get qsPassUseHint =>
      'O bloco das configurações rápidas abre este passe';

  @override
  String get measureAbdomen => 'Abdômen';

  @override
  String get bfNeckBelow => 'Pescoço (abaixo do pomo de Adão)';

  @override
  String get bfAbdomen => 'Abdômen (na altura do umbigo)';

  @override
  String get bfWaistNarrow => 'Cintura (parte mais estreita)';

  @override
  String get bfHipWide => 'Quadril (parte mais larga)';

  @override
  String get measureBp => 'Pressão arterial';

  @override
  String get measureLeft => 'Esquerda';

  @override
  String get measureRight => 'Direita';

  @override
  String get measureLeftShort => 'E';

  @override
  String get measureRightShort => 'D';

  @override
  String get measureOneValue => 'Um valor';

  @override
  String get measureNoteHint => 'Nota (opcional)';

  @override
  String get bpHigh => 'Sistólica';

  @override
  String get bpLow => 'Diastólica';

  @override
  String get bpPulse => 'Pulso';

  @override
  String get bpPulseAdd => '+ Pulso';

  @override
  String get autoHold => 'Encadear séries por tempo';

  @override
  String get autoHoldHint =>
      'Depois do descanso, a próxima série por tempo começa sozinha';

  @override
  String get recoveryTitle => 'Recuperação';

  @override
  String get recoverySettingHint =>
      'Sauna, frio e respiração, separados do treino de força';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Banho frio';

  @override
  String get recoveryKindContrast => 'Contraste';

  @override
  String get recoveryKindBreath => 'Respiração';

  @override
  String get recoveryDescSauna => 'Tempo, calor e rondas';

  @override
  String get recoveryDescCold => 'Banho de gelo ou chuveiro frio';

  @override
  String get recoveryDescContrast => 'Quente e frio, ronda após ronda';

  @override
  String get recoveryDescBreath => 'Guiada, para desacelerar tudo';

  @override
  String get recoveryThisWeek => 'Esta semana';

  @override
  String get recoveryHeat => 'Calor';

  @override
  String get recoveryCold => 'Frio';

  @override
  String get recoveryLog => 'Registrar';

  @override
  String get recoveryRecent => 'Últimos';

  @override
  String get recoveryEmpty =>
      'Ainda nada. Registre uma sauna, um banho frio ou alguns minutos de respiração: fica separado dos seus treinos.';

  @override
  String get recoveryMinutes => 'Minutos';

  @override
  String get recoveryTemp => 'Temperatura';

  @override
  String get recoveryRounds => 'Rondas';

  @override
  String get recoveryAdd => 'Adicionar';

  @override
  String get recoveryNoteHint => 'Como se sentiu? (opcional)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'Cronometrar';

  @override
  String get recoveryTimerStop => 'Parar';

  @override
  String get recoveryDeleteTitle => 'Excluir este registro?';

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
  String get breathIn => 'Inspire';

  @override
  String get breathHold => 'Segure';

  @override
  String get breathOut => 'Expire';

  @override
  String get breathRest => 'Pausa';

  @override
  String get breathBox => 'Quadrada';

  @override
  String get breathRelax => 'Relaxar';

  @override
  String get breathEven => 'Uniforme';

  @override
  String get breathStart => 'Começar';

  @override
  String get breathAgain => 'Outra vez';

  @override
  String get breathDone => 'Feito';

  @override
  String get mealAiNoData => 'A IA respondeu em texto, sem enviar dados';

  @override
  String get mealAiNoDataHint =>
      'Cole a solicitação inteira de novo. Alguns assistentes recusam quando não conseguem ver a foto ou identificar a refeição. Descreva a refeição em uma frase.';

  @override
  String get mealAiCutOff => 'A resposta veio incompleta';

  @override
  String get mealAiCutOffHint =>
      'Peça para enviar o restante ou responder com menos alimentos.';

  @override
  String get recoveryGoal => 'Meta';

  @override
  String get recoveryRest => 'Pausa';

  @override
  String get recoveryStart => 'Iniciar temporizador';

  @override
  String get recoveryJustLog => 'Registrar sem temporizador';

  @override
  String get recoveryWhen => 'Quando';

  @override
  String get recoveryWhenHelp => 'Quando foi a sessão?';

  @override
  String get recoveryErrFuture => 'Esse horário ainda não chegou';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Ronda $n de $total';
  }

  @override
  String get recoveryPause => 'Pausar';

  @override
  String get recoveryResume => 'Retomar';

  @override
  String get recoveryNext => 'Seguinte';

  @override
  String get recoveryFinish => 'Terminar';

  @override
  String get recoveryOvertime => 'Extra';

  @override
  String get recoveryFeel => 'Como se sentiu?';

  @override
  String get recoveryFeelLow => 'Pior';

  @override
  String get recoveryFeelHigh => 'Melhor';

  @override
  String get recoveryGoalHeat => 'Meta de calor (minutos por semana)';

  @override
  String get recoveryGoalCold => 'Meta de frio (minutos por semana)';

  @override
  String recoveryOfGoal(int min) {
    return 'de $min min esta semana';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Frio mais longo: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Apneia mais longa: $time';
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
  String get recoveryMobility => 'Mobilidade e alongamentos';

  @override
  String get recoveryMobilityHint => 'Abrir os alongamentos na biblioteca';

  @override
  String get recoveryTipTitle => 'Antes de começar';

  @override
  String get recoveryTipBody =>
      'Beba água, saia se ficar tonto e nunca faça frio intenso sozinho. Se você tem problemas de coração ou pressão arterial, pergunte primeiro ao seu médico.';

  @override
  String get recoveryTipOk => 'Entendido';

  @override
  String get breathRetention => 'Retenção';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths respirações profundas, depois expire e segure enquanto for confortável. $rounds rondas.';
  }

  @override
  String get breathRetentionSafe =>
      'Sentado ou deitado, nunca na água nem dirigindo.';

  @override
  String get breathFast => 'Respire fundo';

  @override
  String get breathHoldOut => 'Expire e segure';

  @override
  String get breathRelease => 'Respire';

  @override
  String get breathRecover => 'Inspire e segure';

  @override
  String get bodyLoadSetting => 'Contar o peso corporal';

  @override
  String get bodyLoadSettingHint =>
      'O volume usa o seu peso desse dia mais a carga extra (menos a ajuda nos assistidos). Os recordes continuam a usar a carga extra.';

  @override
  String get lengthUnitsLabel => 'Medidas corporais';

  @override
  String get workoutFullView => 'Vista completa';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Bloco $n de $total';
  }

  @override
  String get routineAddAgain => 'Adicionar outra vez';

  @override
  String get routineAddAgainHint =>
      'Repetir mais tarde neste treino, com as suas próprias séries';

  @override
  String get routineAddedAgain => 'Adicionado outra vez no fim';

  @override
  String get routineAddedAgainHint => 'Arraste para onde você faz';

  @override
  String get restGlowSetting => 'Luz no fim do descanso';

  @override
  String get restGlowHint =>
      'As margens do tela brilham quando o descanso acaba, para você perceber mesmo sem ouvir o aviso sonoro';

  @override
  String bodyweightRatio(String x) {
    return 'O seu 1RM estimado é $x× o seu peso corporal';
  }

  @override
  String get healthAddReading => 'Adicionar medição';

  @override
  String get healthFromYours =>
      'Do Health Connect e das suas medições · últimos 30 dias';

  @override
  String get reportKindSummary => 'Resumo';

  @override
  String get reportKindSummaryHint =>
      'O período de relance: totais, recordes e médias';

  @override
  String get reportKindTraining => 'Treino';

  @override
  String get reportKindTrainingHint =>
      'Para o seu treinador: cada treino com séries, RPE e notas';

  @override
  String get reportKindNutrition => 'Nutrição';

  @override
  String get reportKindNutritionHint =>
      'Para o seu nutricionista: metas, totais diários e cada refeição';

  @override
  String get reportKindFull => 'Tudo';

  @override
  String get reportKindFullHint => 'Treino, nutrição, corpo e saúde, dia a dia';

  @override
  String get reportKindFullNoFoodHint => 'Treino, corpo e saúde, dia a dia';

  @override
  String get reportKickerTraining => 'RELATÓRIO DE TREINO DETALHADO';

  @override
  String get reportKickerNutrition => 'RELATÓRIO DE NUTRIÇÃO';

  @override
  String get reportKickerFull => 'RELATÓRIO COMPLETO';

  @override
  String get reportWorkoutLog => 'Registro de treinos';

  @override
  String get reportFoodLog => 'Registro alimentar';

  @override
  String get reportDayByDay => 'Dia a dia';

  @override
  String get reportGoalsLabel => 'Meta diária';

  @override
  String get reportGoalsRest => 'Meta nos dias de descanso';

  @override
  String get reportKcalOnTarget => 'Dias a menos de 10 % da meta de calorias';

  @override
  String get reportProteinMet => 'Dias a atingir a meta de proteína';

  @override
  String get reportDailyTotals => 'Totais diários';

  @override
  String get reportDateCol => 'DATA';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n medições',
      one: '1 medição',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Saúde · média diária';

  @override
  String get reportBodyHealth => 'Corpo e saúde';

  @override
  String get reportCopyMarkdown => 'Copiar como Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Os relatórios detalhados cobrem até $n dias, terminando no último dia escolhido.';
  }

  @override
  String get nutritionCopyDay => 'Copiar o dia';

  @override
  String get nutritionCopyFood => 'Só comida';

  @override
  String get nutritionCopyFoodHint => 'Refeições, alimentos, calorias e macros';

  @override
  String get nutritionCopyAll => 'O dia inteiro';

  @override
  String get nutritionCopyAllHint =>
      'Também o treino, o peso e os dados de saúde';

  @override
  String get routineGroupHint =>
      'Um grupo é uma pasta para organizar as suas rotinas. Os exercícios ficam na rotina.';

  @override
  String get ramadanSuhoor => 'Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanMode => 'Modo Ramadã';

  @override
  String get ramadanModeHint =>
      'Faça jejum do suhoor ao iftar todos os dias e acompanhe os jejuns feitos e os dias a repor. Café da manhã e jantar passam a se chamar Suhoor e Iftar.';

  @override
  String get ramadanTimesHint =>
      'Use os horários da sua cidade e ajuste-os a cada poucos dias.';

  @override
  String ramadanDay(int n) {
    return 'Ramadã · dia $n';
  }

  @override
  String get ramadanUntilIftar => 'Até o iftar';

  @override
  String get ramadanEatWindow => 'Você já pode comer';

  @override
  String ramadanIftarAt(String time) {
    return 'Iftar às $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Suhoor até $time';
  }

  @override
  String get ramadanSkippedToday => 'Sem jejum hoje';

  @override
  String get ramadanSkippedHint => 'Conta como um dia a repor';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jejuns',
      one: '1 jejum',
    );
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n a repor';
  }

  @override
  String get ramadanSkip => 'Não fazer jejum hoje';

  @override
  String get ramadanSkipUndo => 'Fazer jejum hoje';

  @override
  String get ramadanRestart => 'Começar um novo Ramadã';

  @override
  String get ramadanRestartBody =>
      'A contagem de jejuns feitos e dias a repor volta a zero.';

  @override
  String get trendFullView => 'Vista completa';

  @override
  String get trendTop => 'Série mais pesada';

  @override
  String get trendTopAssisted => 'Menos assistência';

  @override
  String get trendReps => 'Mais repetições';

  @override
  String get trendVolume => 'Volume';

  @override
  String get trendTotalReps => 'Repetições totais';

  @override
  String get trendSlope => 'Tendência';

  @override
  String get trendFlat => 'Estável';

  @override
  String trendUpMonth(String v) {
    return 'Cerca de $v a mais por mês';
  }

  @override
  String trendDownMonth(String v) {
    return 'Cerca de $v a menos por mês';
  }

  @override
  String trendUpWeek(String v) {
    return 'Cerca de $v a mais por semana';
  }

  @override
  String trendDownWeek(String v) {
    return 'Cerca de $v a menos por semana';
  }

  @override
  String get trendFlatLine => 'Estável neste período';

  @override
  String trendPerMonth(String v) {
    return '$v/mês';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/sem.';
  }

  @override
  String get trendLineHint =>
      'A linha tracejada é a sua tendência. Arraste pelo gráfico para ver cada dia.';

  @override
  String get trendNeedMore =>
      'Registre mais algumas vezes neste período para ver uma tendência.';

  @override
  String get muscleGoalsHint =>
      'Quantas séries duras quer para cada músculo. Escolha um nível para todos e depois ajuste cada músculo.';

  @override
  String get muscleGoalsAll => 'Todos os músculos';

  @override
  String get muscleLevelKeep => 'Manter';

  @override
  String get muscleLevelLight => 'Leve';

  @override
  String get muscleLevelStandard => 'Padrão';

  @override
  String get muscleLevelHigh => 'Alto';

  @override
  String get muscleLevelMax => 'Muito alto';

  @override
  String get muscleGoalsWeek => 'Por semana';

  @override
  String get muscleGoalsMonth => 'Por mês';

  @override
  String get muscleGoalOff => 'Não o treino';

  @override
  String get muscleGoalReset => 'Igual a todos';

  @override
  String get muscleGoalsEdit => 'Metas';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done de $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n de $total músculos na meta';
  }

  @override
  String get addMusclesWidget => 'Adicionar widget de séries por músculo';

  @override
  String get widgetHintMuscles =>
      'As suas séries desta semana por músculo, em lista';

  @override
  String get bodyShareSetting => 'Parte do peso corporal';

  @override
  String get bodyShareHint =>
      'Quanto do seu peso move. Flexões cerca de 65 %, barras e agachamentos 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Seu valor · toque para voltar a $percent %';
  }

  @override
  String get recoveryAdjust => 'Ajustar';

  @override
  String get recoverySpeedTitle => 'A sua recuperação';

  @override
  String get recoverySpeedHint =>
      'Se o mapa diz que um músculo está pronto e ainda está dolorido, escolha Lenta.';

  @override
  String get recoverySpeedLabel => 'Quão rápido você se recupera';

  @override
  String get recoverySpeedFast => 'Rápida';

  @override
  String get recoverySpeedNormal => 'Normal';

  @override
  String get recoverySpeedSlow => 'Lenta';

  @override
  String get recoveryHowItWorks =>
      'Conta cada série com as repetições, quão pesada foi para si (comparada com o seu melhor nesse exercício) e o esforço que regista: uma série até a falha cansa mais do que uma com 3 repetições em reserva, e uma sessão longa demora mais para passar.';

  @override
  String get trendChange => 'Variação no período';

  @override
  String get trendCount => 'Registros';

  @override
  String get trendLow => 'Mínimo';

  @override
  String get dayTapHint => 'Toque em um exercício ou na duração para corrigir.';

  @override
  String get forgotEndTitle => 'Esqueceu de terminar?';

  @override
  String forgotEndBody(String time) {
    return 'A sua última série foi às $time. Se você parou aí, termine o treino a essa hora para a duração ficar certa.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Terminar às $time';
  }

  @override
  String get suppProgressTitle => 'Sequência de suplementação';

  @override
  String get suppProgressAll => 'Todos os suplementos';

  @override
  String get suppStreakNow => 'Sequência';

  @override
  String get suppStreakBest => 'Melhor sequência';

  @override
  String get suppThisMonth => 'Este mês';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'Todos tomados';

  @override
  String get suppLegendSome => 'Alguns tomados';

  @override
  String get suppLegendNone => 'Nenhum tomado';

  @override
  String get suppEachOne => 'Por suplemento, últimos 30 dias';

  @override
  String get suppSince => 'Tomando desde';

  @override
  String get suppTotalTakes => 'Vezes que tomou';

  @override
  String get suppLast30 => 'Últimos 30 dias';

  @override
  String get suppNotDueYet => 'Ainda não é hora de tomar';

  @override
  String get scanRow => 'Escanear código de barras';

  @override
  String get scanRowHint => 'Com o GymMane Scanner';

  @override
  String get scannerTitle => 'GymMane Scanner';

  @override
  String get scannerKicker => 'App da comunidade · separado do GymMane';

  @override
  String get scannerBody =>
      'Escaneie um código de barras. O app envia os dados do alimento para você conferir.';

  @override
  String get scannerBody2 =>
      'A busca de produtos é feita pela internet, em um app separado.';

  @override
  String get scannerGet => 'Obter o GymMane Scanner';

  @override
  String get routeDistanceCaps => 'DISTÂNCIA';

  @override
  String get routeSplits => 'Parciais';

  @override
  String get routePaceCaps => 'RITMO';

  @override
  String get routeLabel => 'Percurso';

  @override
  String get routeMoving => 'Tempo em movimento';

  @override
  String get routeClimb => 'Ganho de elevação';

  @override
  String get routeHeart => 'Frequência cardíaca média';

  @override
  String get routeSpeed => 'Velocidade média';

  @override
  String get routeEnergy => 'Calorias';

  @override
  String get routeBpm => 'bpm';

  @override
  String get routeLook => 'Estilo do percurso';

  @override
  String get routeLookNormal => 'Normal';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'Cor da linha';

  @override
  String get importRoute => 'Importar percurso';

  @override
  String get importRouteHint => 'GPX ou FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'Nenhum percurso encontrado no arquivo';

  @override
  String get routeAlreadyHere => 'Esses percursos já estavam aqui';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n percursos adicionados',
      one: 'Percurso adicionado',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'Adicionar percurso';

  @override
  String get routeAddHint => 'GPX ou FIT do seu relógio, Strava ou Komoot';

  @override
  String get useRuler => 'Usar a régua';

  @override
  String get aiSetting => 'Recursos com IA';

  @override
  String get importPasteHintNoAi =>
      'Cole aqui uma rotina compartilhada pelo GymMane ou em formato JSON ou CSV.';

  @override
  String get momentAddNote => 'Adicionar nota';

  @override
  String get momentNoteTitle => 'Nota da foto';

  @override
  String get momentNoteHint => 'Pump, iluminação, horário…';

  @override
  String get saveChangesPickBody =>
      'Escolha quais mudanças guardar. Elas serão aplicadas na próxima vez que você iniciar a rotina.';

  @override
  String get stretchStartNow => 'Começar agora';

  @override
  String get stretchStartHint =>
      'Uma sessão só com esse alongamento, para registrar';

  @override
  String get stretchAddToSession => 'Adicionar ao treino';

  @override
  String get stretchAddHint => 'Vai para o treino que está aberto';

  @override
  String get hevyPasteRow => 'Colar um treino do Hevy';

  @override
  String get hevyPasteHint =>
      'No Hevy, compartilhe o treino como texto, copie e cole aqui. Os exercícios são associados aos da biblioteca pelo nome.';

  @override
  String get hevyPasteNothing => 'Nenhuma série encontrada nesse texto.';

  @override
  String get hevyImport => 'Adicionar ao histórico';

  @override
  String get routesBeta => 'Percursos';

  @override
  String get routesBetaHint =>
      'Corridas, pedaladas e trilhas de arquivos GPX ou FIT';

  @override
  String get routesEmpty =>
      'Importe uma corrida, pedalada ou trilha do Strava, Garmin, Komoot ou do seu relógio (GPX ou FIT) para ver aqui o mapa, as parciais e os melhores resultados.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n percursos',
      one: '1 percurso',
    );
    return '$_temp0 neste mês · $distance';
  }

  @override
  String get routeBestsCaps => 'MELHORES RESULTADOS';

  @override
  String get routeRecord => 'Recorde';

  @override
  String get routeLongest => 'Mais longo';

  @override
  String routeYourBest(String time) {
    return 'Seu melhor tempo: $time';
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
  String get widgetGlassSetting => 'Fundo transparente';

  @override
  String get widgetGlassHint =>
      'Deixa o papel de parede aparecer atrás dos widgets. Em aparelhos Samsung com One UI 7 ou mais recente, o fundo fica desfocado.';

  @override
  String get widgetOpacity => 'Opacidade';

  @override
  String get saveToMyFoods => 'Salvar em Meus alimentos';

  @override
  String get savedToMyFoods => 'Salvo em Meus alimentos';

  @override
  String get feelTitle => 'Como foi?';

  @override
  String get feelStars => 'Avaliação';

  @override
  String get feelStrain => 'Esforço';

  @override
  String get strainLevel1 => 'Leve';

  @override
  String get strainLevel2 => 'Confortável';

  @override
  String get strainLevel3 => 'Difícil';

  @override
  String get strainLevel4 => 'Muito difícil';

  @override
  String get strainLevel5 => 'Máximo';

  @override
  String get stickerAdd => 'Adicionar outro';

  @override
  String get inYourRoutines => 'Nas suas rotinas';

  @override
  String get progEffortCap => 'Limite de esforço';

  @override
  String nextTough(String cap) {
    return 'Mesmo peso: da última vez, você passou de $cap';
  }

  @override
  String get colorPickTitle => 'Sua cor';

  @override
  String get colorPickUse => 'Usar esta cor';

  @override
  String get tplCalisPush =>
      'Progressão de empurrar com o peso do corpo em 5 níveis, de flexões negativas a flexões com um braço';

  @override
  String get tplCalisPull =>
      'Aquecimento e 5 níveis, de remadas e suspensão na barra a barras fixas sem impulso';

  @override
  String get tplCalisSquat =>
      'Aquecimento e 5 níveis, de agachamentos profundos a agachamentos unilaterais sem apoio';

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
  String get periodTracking => 'Acompanhamento menstrual';

  @override
  String get periodTrackingHint =>
      'O registro do ciclo é opcional; sem ativá-lo, o recurso não aparece.';

  @override
  String get periodSlowDownHint =>
      'Se precisar, considere fazer um treino mais leve.';

  @override
  String get periodLogTitle => 'Registro menstrual';

  @override
  String get periodEstimateDisclaimer =>
      'Estimativas baseadas apenas no calendário. Não servem como método contraceptivo nem substituem orientação médica.';

  @override
  String get periodCalendarIntro =>
      'Escolha um dia para registar o período e detalhes diários opcionais.';

  @override
  String get periodLegendLogged => 'Período registado';

  @override
  String get periodLegendProjected => 'Período previsto';

  @override
  String get periodLegendFertile => 'Janela fértil estimada';

  @override
  String get periodLegendDetails => 'Detalhes do dia registados';

  @override
  String get periodShowPeriodForecast => 'Mostrar período previsto';

  @override
  String get periodShowFertilityForecast => 'Mostrar janela fértil estimada';

  @override
  String get periodForecastNeedsHistory =>
      'Ainda não há uma estimativa pessoal. Registe pelo menos dois inícios de ciclo e dois períodos completos.';

  @override
  String get periodNextExpected => 'Próximo período estimado';

  @override
  String get periodEstimatedPhase => 'Fase estimada para este dia';

  @override
  String get periodLearnPhases => 'Saiba mais sobre as fases';

  @override
  String get periodPhasesTitle => 'Fases do ciclo';

  @override
  String get periodPhasesIntro =>
      'Apenas um guia geral. O momento das fases varia entre pessoas e ciclos.';

  @override
  String get periodPhaseMenstrual => 'Fase menstrual';

  @override
  String get periodPhaseFollicular => 'Fase folicular';

  @override
  String get periodPhaseOvulatory => 'Fase ovulatória';

  @override
  String get periodPhaseLuteal => 'Fase lútea';

  @override
  String get periodPhaseMenstrualInfo =>
      'O revestimento do útero é eliminado durante o sangramento menstrual.';

  @override
  String get periodPhaseFollicularInfo =>
      'Os folículos desenvolvem-se e o revestimento uterino pode voltar a formar-se.';

  @override
  String get periodPhaseOvulatoryInfo =>
      'A ovulação pode ocorrer perto desta fase; uma estimativa do calendário não a confirma.';

  @override
  String get periodPhaseLutealInfo =>
      'Esta fase segue-se à ovulação; a duração e os sintomas podem variar.';

  @override
  String get periodPhaseCaveat =>
      'Estas descrições são educativas, não são um diagnóstico nem uma forma de determinar a fertilidade. Consulte um profissional de saúde se tiver preocupações.';

  @override
  String get periodSelectedDay => 'Dia selecionado';

  @override
  String get periodEndOnSelectedDay => 'Marcar o fim do período neste dia';

  @override
  String get periodStartOnSelectedDay => 'Marcar o início do período neste dia';

  @override
  String get periodAlreadyRecorded =>
      'Este dia já faz parte de um período registado.';

  @override
  String get periodDailyDetailsTitle => 'Detalhes diários';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => 'Do Health Connect';

  @override
  String get periodFlow => 'Fluxo';

  @override
  String get periodFlowIntensity => 'Intensidade do fluxo';

  @override
  String get periodFlowSpotting => 'Pequenas perdas';

  @override
  String get periodFlowLight => 'Ligeiro';

  @override
  String get periodFlowMedium => 'Moderado';

  @override
  String get periodFlowHeavy => 'Intenso';

  @override
  String get periodClots => 'Coágulos observados';

  @override
  String get periodClotsNone => 'Nenhum';

  @override
  String get periodClotsSmall => 'Pequenos';

  @override
  String get periodClotsMedium => 'Médios';

  @override
  String get periodClotsLarge => 'Grandes';

  @override
  String get periodPainLevel => 'Dor ou cólicas (0–10)';

  @override
  String get periodNone => 'nenhum';

  @override
  String get periodSymptoms => 'Sintomas';

  @override
  String get periodCervicalMucus => 'Muco cervical';

  @override
  String get periodMucusDry => 'Seco';

  @override
  String get periodMucusSticky => 'Pegajoso';

  @override
  String get periodMucusCreamy => 'Cremoso';

  @override
  String get periodMucusWatery => 'Aquoso';

  @override
  String get periodMucusEggWhite => 'Semelhante a clara de ovo';

  @override
  String get periodProduct => 'Produto menstrual';

  @override
  String get periodProductPad => 'Penso higiénico';

  @override
  String get periodProductTampon => 'Tampão';

  @override
  String get periodProductCup => 'Copo menstrual';

  @override
  String get periodProductDisc => 'Disco menstrual';

  @override
  String get periodProductOther => 'Outro';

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
  String get periodCheckProduct => 'Verificar produto';

  @override
  String get periodChangeProduct => 'Trocar / esvaziar';

  @override
  String get periodProductChecked => 'Verificado';

  @override
  String get periodProductChanged => 'Trocado ou esvaziado';

  @override
  String get periodPrivateNotes => 'Notas';

  @override
  String get periodHealthConnectHint =>
      'Se ativado, os registos compatíveis de fluxo e muco cervical podem ser sincronizados com o Health Connect. As notas e outros detalhes ficam no Jesselicious.';

  @override
  String get periodOptional => 'Opcional';

  @override
  String get periodNotRecorded => 'Não registado';

  @override
  String get periodDaySaved => 'Detalhes diários guardados.';

  @override
  String get periodCycleDetails => 'Detalhes do ciclo';

  @override
  String get periodCycleNotes => 'Notas do ciclo';

  @override
  String get periodCycleLength => 'Duração do ciclo';

  @override
  String periodDays(int days) {
    return '$days dias';
  }

  @override
  String get periodCycleRecord => 'Registo menstrual';

  @override
  String get periodStarted => 'Início';

  @override
  String get periodEnded => 'Fim';

  @override
  String get periodEditCycle => 'Editar detalhes do ciclo';

  @override
  String get periodSymptomCramps => 'Cólicas';

  @override
  String get periodSymptomBloating => 'Inchaço';

  @override
  String get periodSymptomHeadache => 'Dor de cabeça';

  @override
  String get periodSymptomFatigue => 'Fadiga';

  @override
  String get periodSymptomLowMood => 'Humor deprimido';

  @override
  String get periodSymptomNausea => 'Náuseas';

  @override
  String get periodSymptomBackPain => 'Dor nas costas';

  @override
  String get periodSymptomBreastTenderness => 'Sensibilidade mamária';

  @override
  String get periodSymptomDiarrhea => 'Diarreia';

  @override
  String get periodSymptomCravings => 'Desejos alimentares';

  @override
  String get periodSymptomInsomnia => 'Dificuldade em dormir';

  @override
  String get periodSymptomDizziness => 'Tonturas';

  @override
  String get healthLinkReadPeriods => 'Ler registos menstruais';

  @override
  String get healthLinkReadPeriodsHint =>
      'Importe os períodos registados por outras aplicações de saúde.';

  @override
  String get healthLinkWritePeriods =>
      'Partilhar períodos com o Health Connect';

  @override
  String get healthLinkWritePeriodsHint =>
      'Envie os registos menstruais do Jesselicious para o Health Connect.';

  @override
  String get periodHealthPermissionDenied =>
      'A permissão do Health Connect não foi concedida.';

  @override
  String get healthPeriodSources => 'Registo Jesselicious · Health Connect';

  @override
  String get periodMarkOngoing => 'Marcar como em andamento';

  @override
  String get periodAverageCycle => 'Duração média do ciclo';

  @override
  String get periodOptionalDetails => 'Detalhes opcionais';

  @override
  String get periodOngoing => 'Em andamento';

  @override
  String get periodAddEntry => 'Adicionar novo registro';

  @override
  String get periodAlreadyStarted =>
      'Já existe um início de período registado neste dia.';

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
