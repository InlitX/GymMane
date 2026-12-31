// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get languageName => '한국어';

  @override
  String vsLastMonthLabel(String pct) {
    return '지난달 대비 $pct%';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return '레벨 $level · $streak';
  }

  @override
  String get save => '저장';

  @override
  String get cancel => '취소';

  @override
  String get cancelCaps => '취소';

  @override
  String get deleteCaps => '삭제';

  @override
  String get done => '완료';

  @override
  String get set => '설정';

  @override
  String get home => '홈';

  @override
  String get progress => '진행 상황';

  @override
  String get exercises => '운동';

  @override
  String get settings => '설정';

  @override
  String get today => '오늘';

  @override
  String get thisWeek => '이번 주';

  @override
  String get recommended => '추천';

  @override
  String get goal => '목표';

  @override
  String get volume => '볼륨';

  @override
  String get setsToday => '오늘의 세트';

  @override
  String get prs => '기록';

  @override
  String get todaysFocus => '오늘의 초점';

  @override
  String get todaysRoutine => '오늘의 루틴';

  @override
  String get startWorkout => '운동 시작';

  @override
  String get routines => '루틴';

  @override
  String get tools => '도구';

  @override
  String get firstSessionHint => '운동할 근육을 선택하고 첫 운동을 기록하세요';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n개 운동', one: '$n개 운동');
    return '$_temp0';
  }

  @override
  String get pushDay => '푸시 데이';

  @override
  String get pullDay => '풀 데이';

  @override
  String get legDay => '하체';

  @override
  String get pushFocus => '가슴 · 어깨 · 삼두근';

  @override
  String get pullFocus => '등 · 이두근 · 승모근';

  @override
  String get legFocus => '대퇴사두근 · 햄스트링 · 둔근';

  @override
  String get train => '운동하기';

  @override
  String get step1 => '1/2 단계';

  @override
  String get step2 => '2/2 단계';

  @override
  String get chooseFocus => '초점 선택';

  @override
  String get buildSession => '운동 구성';

  @override
  String get tapMuscles => '운동할 근육을 탭하세요, 앞면과 뒷면.';

  @override
  String get continueBtn => '계속';

  @override
  String get nothingForFocus => '이 초점에 맞는 운동이 없습니다';

  @override
  String get goBackPick => '뒤로 가서 라이브러리에 운동이 있는 근육을 선택하세요.';

  @override
  String pickedHint(int n) {
    return '운동을 구성했어요, $n개 운동 중 원하는 항목을 추가하거나 뺄 수 있습니다.';
  }

  @override
  String get pickAnExercise => '운동 선택';

  @override
  String get searchAllExercises => '운동 검색…';

  @override
  String get noExercisesMatch => '일치하는 운동이 없습니다';

  @override
  String get createItInstead => '대신 나만의 운동 만들기';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n개 운동', one: '$n개 운동');
    return '시작 · $_temp0';
  }

  @override
  String get inProgress => '진행 중';

  @override
  String get paused => '일시정지';

  @override
  String get last => '지난번';

  @override
  String get rest => '휴식';

  @override
  String get skip => '건너뛰기';

  @override
  String get addSet => '+ 세트 추가';

  @override
  String get finishSession => '운동 종료';

  @override
  String get setDone => '세트 완료';

  @override
  String get nextExercise => '다음 운동';

  @override
  String get dropExerciseAction => '운동 빼기';

  @override
  String get restOff => '끔';

  @override
  String get miniRest => '레스트 포즈·클러스터 휴식';

  @override
  String get miniRestHint => '레스트포즈·클러스터 세트 전';

  @override
  String get gymPass => '헬스장 패스';

  @override
  String get gymPassEmpty => '헬스장 코드를 여기에 저장하고 카드 없이 입장하세요';

  @override
  String get gymPassAdd => '패스 추가';

  @override
  String get gymPassScan => '코드 사진 찍기';

  @override
  String get gymPassScanHint => '휴대폰 카메라로';

  @override
  String get gymPassPhoto => '사진이나 스크린샷에서';

  @override
  String get gymPassPhotoHint => '예: 헬스장 앱의 스크린샷';

  @override
  String get gymPassType => '번호 입력';

  @override
  String get gymPassTypeHint => '바코드는 아래에 인쇄된 번호를 입력';

  @override
  String get gymPassNotFound => '이 이미지에 QR 코드가 없어요. 더 선명한 이미지를 쓰거나 번호를 입력하세요.';

  @override
  String get gymPassName => '헬스장 이름';

  @override
  String get gymPassDefaultName => '내 헬스장';

  @override
  String get gymPassCode => '코드';

  @override
  String get gymPassFormat => '코드 종류';

  @override
  String get gymPassInvalid => '이 번호는 이 코드 종류에 맞지 않아요';

  @override
  String get gymPassShowHint => '리더기에 대세요. 밝기는 자동으로 올라가요.';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => '패스를 삭제했어요';

  @override
  String get gymPassEdit => '패스 편집';

  @override
  String get gymPassShow => '입구에서 보여주기';

  @override
  String get gymPassPrivate => '휴대폰에만 저장돼요. 아무것도 업로드되지 않아요.';

  @override
  String get gymPassColor => '색상';

  @override
  String get gymPassRescan => '코드 다시 읽기';

  @override
  String get gymPassReading => '코드 읽는 중…';

  @override
  String get gymPassSettingHint => '프로필에 헬스장 카드';

  @override
  String get gymPassMember => '회원';

  @override
  String get widgetHintActivity => '운동한 날 지도';

  @override
  String get widgetHintStats => '이번 주 연속 기록, 볼륨, 세션';

  @override
  String get widgetHintBody => '운동한 근육';

  @override
  String get widgetHintToday => '한눈에: 오늘 운동했나요?';

  @override
  String get widgetHintWeek => '이번 주 계획을 하루씩';

  @override
  String get supportHintBug => 'GitHub에서 무엇이 고장 났는지 알려주세요';

  @override
  String get supportHintFeature => '앱 아이디어 제안하기';

  @override
  String get supportHintStar => '더 많은 사람이 찾을 수 있게 도와줘요';

  @override
  String get supportHintCoffee => '개발을 후원해요. 무료, 광고 없음';

  @override
  String get bodyweightNoteHint => '메모 추가: 컨디션, 시도 중인 것… (선택)';

  @override
  String exerciseUnitSwitch(String unit) {
    return '이 운동은 $unit 사용';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => '반복';

  @override
  String weightCol(String unit) {
    return '중량 ($unit)';
  }

  @override
  String get repsTitle => '반복';

  @override
  String weightTitle(String unit) {
    return '중량 ($unit)';
  }

  @override
  String get sessionComplete => '운동 기록 완료';

  @override
  String get finishHeadlinePr => '새 개인 기록';

  @override
  String get finishHeadlineGoal => '주간 목표 달성';

  @override
  String get finishHeadlineStreak => '연속 기록 유지';

  @override
  String get finishHeadlineDefault => '운동 하나 더 완료';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(prs, locale: localeName, other: '$prs개 운동', one: '1개 운동');
    return '$_temp0에서 역대 최고 중량을 들었습니다. 기록에 저장됐습니다.';
  }

  @override
  String get finishBodyGoal => '이번 주 계획한 운동 횟수를 달성했습니다.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak일 연속. 가장 어려운 건 멈추지 않는 것입니다.';
  }

  @override
  String get finishBodyDefault => '기록하고 집계했습니다. 꾸준함이 수치를 바꿉니다.';

  @override
  String get vsLastTime => '지난번 대비';

  @override
  String get firstTime => '첫 기록';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '새 기록 $n개', one: '새 기록 $n개');
    return '$_temp0';
  }

  @override
  String get duration => '시간';

  @override
  String get setsCaps => '세트';

  @override
  String exerciseXofY(int i, int n) {
    return '운동 $i/$n';
  }

  @override
  String get decrease => '줄이기';

  @override
  String get increase => '늘리기';

  @override
  String markSet(int n) {
    return '세트 $n 완료 표시';
  }

  @override
  String get pauseWorkout => '운동 일시정지';

  @override
  String get resumeWorkout => '운동 재개';

  @override
  String get discardTitle => '운동을 취소할까요?';

  @override
  String get discardBody => '이 운동의 세트 기록이 사라집니다.';

  @override
  String get keepTraining => '계속 운동하기';

  @override
  String get discard => '취소';

  @override
  String get notifRestChannel => '휴식 타이머';

  @override
  String get notifRestChannelWhy => '세트 사이 휴식이 끝나면 알려줍니다';

  @override
  String get notifAlertChannel => '휴식 타이머(알림)';

  @override
  String get notifAlertChannelWhy => '휴식이 끝나는 즉시 배너를 표시합니다';

  @override
  String get restOverTitle => '휴식 종료';

  @override
  String get restOverBody => '다시 시작해요, 다음 세트가 기다립니다.';

  @override
  String get allTimeSessions => '운동';

  @override
  String get allTimeTime => '시간';

  @override
  String get allTimeSets => '세트';

  @override
  String get consistency => '꾸준함';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '운동 $n회 기록', one: '운동 $n회 기록');
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '$n일 연속';
  }

  @override
  String get bodyweight => '체중';

  @override
  String get logBodyweight => '체중 기록';

  @override
  String get trackWeight => '시간에 따른 체중 변화를 추적하세요';

  @override
  String get muscleMap => '근육 지도';

  @override
  String get bodyMap => '신체 지도';

  @override
  String get days7 => '7일';

  @override
  String get days30 => '30일';

  @override
  String get days90 => '90일';

  @override
  String get days365 => '1년';

  @override
  String get daysAll => '전체';

  @override
  String get weeklyAvgTitle => '주간 평균';

  @override
  String weekOfDate(String date) {
    return '$date 주';
  }

  @override
  String weightChangeRange(String change) {
    return '이 기간 $change';
  }

  @override
  String get heatLow => '운동 안 함';

  @override
  String get heatHigh => '최대 볼륨';

  @override
  String get muscleMapEmpty => '운동을 기록하면 여기서 몸이 색으로 채워지기 시작합니다.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => '근육을 탭해 얼마나 운동했는지 확인하세요.';

  @override
  String muscleMapBehind(String names) {
    return '뒤처짐: $names';
  }

  @override
  String ofTarget(int pct) {
    return '목표의 $pct%';
  }

  @override
  String get muscleSplit => '근육 분포';

  @override
  String get personalRecords => '개인 기록';

  @override
  String get strength1rm => '근력 · 예상 1RM';

  @override
  String get strengthEmpty => '같은 운동을 두 번 기록하면 근력 곡선이 표시됩니다.';

  @override
  String oneRmEst(String w) {
    return '예상 1RM: $w';
  }

  @override
  String get restDayShort => '휴식일';

  @override
  String get restDay => '휴식일, 기록 없음.';

  @override
  String get delete => '삭제';

  @override
  String get deleteEntry => '이 항목을 삭제할까요?';

  @override
  String deleteEntryBody(String name) {
    return '“$name”이(가) 이 날짜와 기록 및 차트에서 삭제됩니다.';
  }

  @override
  String get bodyweightHistory => '기록';

  @override
  String get exercisesCaps => '운동';

  @override
  String get timeCaps => '시간';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '라이브러리에 운동 $n개',
      one: '라이브러리에 운동 $n개',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => '운동 검색';

  @override
  String get muscleFilter => '근육';

  @override
  String get levelFilter => '레벨';

  @override
  String get kindLabel => '종류';

  @override
  String get kindStrength => '근력';

  @override
  String get kindCalisthenics => '맨몸 운동';

  @override
  String get kindCardio => '유산소';

  @override
  String get kindStretch => '스트레칭';

  @override
  String get newExercise => '새 운동';

  @override
  String get exerciseName => '운동 이름';

  @override
  String get equipmentLabel => '장비';

  @override
  String get addExercise => '운동 추가';

  @override
  String get advanced => '고급';

  @override
  String get demoMedia => '데모';

  @override
  String get addMedia => '미디어 추가';

  @override
  String get mediaHint => '이미지, GIF 또는 동영상';

  @override
  String get changeMedia => '변경';

  @override
  String get videoSelected => '동영상 선택됨';

  @override
  String get favouritesOnly => '즐겨찾기';

  @override
  String get noFavouritesYet => '아직 즐겨찾기가 없습니다';

  @override
  String get noFavouritesHint => '운동의 별을 탭해 여기에 저장하세요.';

  @override
  String get clearFilters => '필터 지우기';

  @override
  String get quickAddAmount => '먹은 양';

  @override
  String get homeCardsTitle => '홈 카드';

  @override
  String get homeCardsHint => '켠 항목이 홈에 표시돼요';

  @override
  String get homeCardFocus => '오늘';

  @override
  String get homeCardSteps => '걸음 수';

  @override
  String get homeCardWeek => '이번 주';

  @override
  String get homeCardRoutines => '루틴';

  @override
  String get homeCardRecommended => '추천';

  @override
  String get textSizeSetting => '글자 크기';

  @override
  String get textSizeSmall => '작게';

  @override
  String get textSizeNormal => '보통';

  @override
  String get textSizeLarge => '크게';

  @override
  String get textSizeHint => '휴대폰 글자 크기에 더해 적용';

  @override
  String get calmMotionSetting => '움직임 줄이기';

  @override
  String get calmMotionHint => '화면이 미끄러지지 않고 나타나요';

  @override
  String get dishArchive => '보관';

  @override
  String get dishUnarchive => '복원';

  @override
  String get dishArchivedToast => '요리를 보관했어요';

  @override
  String get filterShowLabel => '보기';

  @override
  String get noExercisesFound => '운동을 찾을 수 없습니다';

  @override
  String get noExercisesHint => '다른 검색어를 시도하거나 필터를 지우세요.';

  @override
  String get personalRecord => '개인 기록';

  @override
  String get history => '기록';

  @override
  String get noHistory => '아직 기록된 운동이 없습니다. 이 운동을 수행해 기록을 쌓으세요.';

  @override
  String get notes => '메모';

  @override
  String get notePlaceholder => '팁, 세팅, 느낌…';

  @override
  String notHere(String gear, String place) {
    return '$place에 $gear 없음';
  }

  @override
  String get notHereWhy => '오늘 실제로 사용할 수 있는 것으로 바꾸세요.';

  @override
  String get altHere => '여기서 할 수 있는 운동';

  @override
  String get places => '내 장소';

  @override
  String get placesHint => '각 장소의 장비를 지정하면 그곳에서 할 수 있는 운동만 라이브러리에 표시됩니다.';

  @override
  String get placeAll => '어디서나';

  @override
  String get placeNew => '새 장소';

  @override
  String get placeNamePlaceholder => '집, 헬스장, 공원…';

  @override
  String get placeGearLabel => '사용 가능한 장비';

  @override
  String placeExercises(int n) {
    return '여기서 운동 $n개';
  }

  @override
  String get placeEmptyTitle => '어디서든 운동하세요';

  @override
  String get placeEmptyBody => '장소는 그곳에 있는 장비 목록입니다. 하나를 선택해 시작하고 나중에 수정하세요.';

  @override
  String get placeDeleteTitle => '장소 삭제';

  @override
  String get placeDeleteBody => '장소만 삭제되며 운동과 운동 기록은 유지됩니다.';

  @override
  String get placeGym => '헬스장';

  @override
  String get placeHome => '집';

  @override
  String get placeOutdoors => '야외';

  @override
  String get placeFilterLabel => '장소';

  @override
  String get noGearOnly => '장비 없음';

  @override
  String placeActive(String name) {
    return '$name에서 운동';
  }

  @override
  String get journal => '저널';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '메모 $n개',
      one: '메모 1개',
      zero: '메모 없음',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => '메모';

  @override
  String get noteKindPlan => '계획';

  @override
  String get noteKindDone => '성공';

  @override
  String get noteKindPain => '불편함';

  @override
  String get noteFilterAll => '전체';

  @override
  String get newNote => '새 메모';

  @override
  String get editNote => '메모 수정';

  @override
  String get addNote => '메모 추가';

  @override
  String get noteEmptyTitle => '아직 작성된 내용이 없습니다';

  @override
  String get noteEmptyBody => '팁, 다음 계획, 운동 느낌 등을 기록하세요, 원하면 사진이나 동영상도 첨부할 수 있습니다.';

  @override
  String get noteNoneForExercise => '이 운동에 대한 메모가 아직 없습니다.';

  @override
  String get noteKindLabel => '유형';

  @override
  String get noteTextLabel => '메모';

  @override
  String get noteDateLabel => '날짜';

  @override
  String get noteExerciseLabel => '운동';

  @override
  String get noteMediaLabel => '사진 및 동영상';

  @override
  String get noteGeneral => '운동 없음';

  @override
  String get noteAttach => '첨부';

  @override
  String get noteRemoveMedia => '첨부 파일 제거';

  @override
  String get deleteNoteTitle => '메모 삭제';

  @override
  String get deleteNoteBody => '메모와 모든 첨부 파일이 영구적으로 삭제됩니다.';

  @override
  String get noteToday => '오늘';

  @override
  String get noteYesterday => '어제';

  @override
  String get noteAllNotes => '모든 메모';

  @override
  String get noteCalendar => '달력';

  @override
  String get noteNoneOnDay => '이 날 작성된 내용이 없습니다';

  @override
  String get noteAddOnDay => '이 날에 메모 추가';

  @override
  String get notePrevMonth => '이전 달';

  @override
  String get noteNextMonth => '다음 달';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '이번 달 메모 $n개',
      one: '이번 달 메모 1개',
      zero: '이번 달 메모 없음',
    );
    return '$_temp0';
  }

  @override
  String get measures => '신체 측정';

  @override
  String get measuresHint => '목부터 종아리까지, 바벨 무게뿐 아니라 몸의 변화도 확인하세요.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '측정 $n개',
      one: '측정 1개',
      zero: '측정 없음',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => '아직 측정 안 함';

  @override
  String get measureHistory => '기록';

  @override
  String get measureNeck => '목';

  @override
  String get measureShoulders => '어깨';

  @override
  String get measureChest => '가슴';

  @override
  String get measureArm => '팔';

  @override
  String get measureForearm => '전완';

  @override
  String get measureWaist => '허리';

  @override
  String get measureHips => '엉덩이';

  @override
  String get measureThigh => '허벅지';

  @override
  String get measureCalf => '종아리';

  @override
  String get measureBodyfat => '체지방';

  @override
  String get timeline => '타임라인';

  @override
  String get hidePhotos => '사진 숨기기';

  @override
  String get showPhotos => '사진 보기';

  @override
  String get timelineHint => '같은 포즈, 같은 장소, 같은 조명. 1년 뒤에는 믿기 어려울 거예요.';

  @override
  String get timelineEmptyTitle => '첫 사진부터 추적이 시작됩니다';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '사진 $n장',
      one: '사진 1장',
      zero: '사진 없음',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => '정면';

  @override
  String get poseSide => '측면';

  @override
  String get poseBack => '후면';

  @override
  String get photoEvery => '알림 설정';

  @override
  String photoEveryDays(int n) {
    return '$n일마다';
  }

  @override
  String get photoEveryOff => '안 함';

  @override
  String get timelineEvery => '간격별 그룹화';

  @override
  String get custom => '사용자 지정';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '다음 사진까지 $n일', one: '다음 사진은 내일');
    return '$_temp0';
  }

  @override
  String get photoDueNow => '사진 촬영일입니다, 오늘 찍으세요';

  @override
  String get addTodayPhotos => '오늘 사진 추가';

  @override
  String posePhoto(String pose) {
    return '$pose 사진';
  }

  @override
  String get compare => '비교';

  @override
  String get compareNeedTwo => '같은 포즈를 서로 다른 두 날에 촬영하면 여기서 비교할 수 있습니다.';

  @override
  String dayNumber(int n) {
    return '$n일차';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일 간격', one: '1일 간격', zero: '같은 날');
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => '이 날짜 삭제';

  @override
  String get deleteDayBody => '이 날의 사진도 영구적으로 삭제됩니다.';

  @override
  String get timelinePhotos => '사진';

  @override
  String get timelineBody => '근육 지도';

  @override
  String get timelineBodyEmpty => '운동을 기록하면 근육 지도가 채워지기 시작합니다, 사진은 필요 없습니다.';

  @override
  String get timelineBodyHint => '내 세트 기록으로 생성되며 아무것도 업로드되지 않습니다.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '운동 $n회',
      one: '운동 1회',
      zero: '운동 없음',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => '진행 사진';

  @override
  String get notifPhotoChannelWhy => '다음 진행 사진 촬영 시기를 알려줍니다.';

  @override
  String get notifPhotoTitle => '진행 사진을 찍을 시간입니다';

  @override
  String notifPhotoBody(int n) {
    return '지난 사진 후 $n일. 같은 포즈, 같은 조명으로 찍으세요.';
  }

  @override
  String get share => '공유';

  @override
  String get sharePick => '무엇을 보여줄까요?';

  @override
  String get shareStreak => '연속 기록과 꾸준함';

  @override
  String get shareBody => '운동한 근육';

  @override
  String get shareCompare => '전 / 후';

  @override
  String get shareHint => '카드는 휴대전화에서 생성됩니다. 공유할 곳을 선택하기 전까지 아무것도 밖으로 나가지 않습니다.';

  @override
  String get shareFailed => '카드를 만들 수 없습니다';

  @override
  String get shareWeekOf => '최근 7일';

  @override
  String get shareStreakLabel => '연속 일수';

  @override
  String get shareSessionsLabel => '운동';

  @override
  String get shareVolumeLabel => '볼륨';

  @override
  String get restForExercise => '이 운동의 휴식';

  @override
  String get restUsingDefault => '기본 시간 사용';

  @override
  String get restCustom => '이 운동에만';

  @override
  String get setType => '세트 유형';

  @override
  String get setTypeNormal => '본 세트';

  @override
  String get setTypeWarmup => '워밍업';

  @override
  String get setTypeDrop => '드롭 세트';

  @override
  String get setTypeFailure => '실패 지점까지';

  @override
  String get addWarmup => '워밍업';

  @override
  String platesPerSide(String plates) {
    return '한쪽당: $plates';
  }

  @override
  String get howTo => '수행 방법';

  @override
  String get similar => '유사 운동';

  @override
  String get primaryLabel => '주요';

  @override
  String get secondaryLabel => '보조';

  @override
  String get none => '없음';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n세트', one: '$n세트');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '볼륨 $v';
  }

  @override
  String get weeklyPlan => '주간 계획';

  @override
  String get yourRoutines => '내 루틴';

  @override
  String get noRoutines => '아직 루틴이 없습니다. 하나 만들고 운동을 추가하세요.';

  @override
  String get newRoutine => '새 루틴';

  @override
  String get routineName => '루틴 이름';

  @override
  String get schedule => '일정';

  @override
  String get addFromList => '아래 목록에서 운동을 추가하세요.';

  @override
  String get addExercises => '운동 추가';

  @override
  String get deleteRoutine => '이 루틴을 삭제할까요?';

  @override
  String exercisesWithCount(int n) {
    return '운동 · $n';
  }

  @override
  String setDay(String day) {
    return '$day 설정';
  }

  @override
  String get newRoutineName => '새 루틴';

  @override
  String get dragToReorder => '점 손잡이를 끌어 순서를 바꾸세요. 이 순서대로 운동해요.';

  @override
  String reorderHandle(String name) {
    return '$name 순서 변경';
  }

  @override
  String get removeFromRoutine => '루틴에서 제거';

  @override
  String get dropExercise => '이 운동을 뺄까요?';

  @override
  String dropExerciseBody(String name) {
    return '“$name”을 이 운동에서 뺍니다. 이미 기록된 내용은 유지됩니다.';
  }

  @override
  String get drop => '빼기';

  @override
  String get resetData => '내 모든 데이터 삭제';

  @override
  String get resetTitle => '모두 삭제할까요?';

  @override
  String get resetBody => '운동, 기록, 루틴, 메모, 프로필이 모두 삭제됩니다. 되돌릴 수 없으니 필요하다면 먼저 백업을 내보내세요.';

  @override
  String get resetConfirm => '모두 삭제';

  @override
  String get resetDone => '모든 데이터가 삭제되었습니다';

  @override
  String get support => '지원';

  @override
  String get reportBug => '버그 신고';

  @override
  String get requestFeature => '기능 제안';

  @override
  String get starOnGithub => 'GitHub에서 별 주기';

  @override
  String get buyCoffee => '커피 사주기';

  @override
  String get cantOpenLink => '링크를 열 수 없습니다';

  @override
  String get theme => '테마';

  @override
  String get darkTheme => '다크';

  @override
  String get lightTheme => '라이트';

  @override
  String get amoledTheme => 'AMOLED 블랙';

  @override
  String get editDuration => '운동 시간';

  @override
  String get sessionName => '운동 이름';

  @override
  String get nameWorkout => '이름 붙이기';

  @override
  String get sessionNameHint => '예: 하체, 푸시, 전신';

  @override
  String get secondaryPickHint => '이 운동이 함께 쓰는 다른 근육을 탭하세요.';

  @override
  String get languageLabel => '언어';

  @override
  String get unitsLabel => '단위';

  @override
  String get restTimer => '휴식 타이머';

  @override
  String get alarmBlockedTitle => '알림이 꺼져 있습니다';

  @override
  String get alarmBlockedBody => '화면이 잠겨 있으면 휴식 알람이 울리지 않습니다';

  @override
  String get alarmBlockedAction => '켜기';

  @override
  String get alarmSound => '알람 소리';

  @override
  String get alarmDefaultName => '기본값';

  @override
  String get alarmSoundHint => '직접 고른 소리 사용, 최대 15초';

  @override
  String get alarmChoose => '소리 선택…';

  @override
  String get alarmPreview => '현재 소리 재생';

  @override
  String get alarmReset => '기본 소리로 재설정';

  @override
  String get alarmTooLong => '이 소리는 15초보다 깁니다';

  @override
  String get alarmInvalid => '이 오디오 파일을 읽을 수 없습니다';

  @override
  String alarmChanged(String name) {
    return '알람 소리가 “$name”(으)로 설정되었습니다';
  }

  @override
  String get alarmChangedDefault => '기본 소리로 돌아갔습니다';

  @override
  String get addActivityWidget => '활동 위젯 추가';

  @override
  String get addStatsWidget => '통계 위젯 추가';

  @override
  String get pinUnsupported => '런처의 위젯 메뉴에서 추가하세요';

  @override
  String get background => '배경';

  @override
  String get bgNone => '없음';

  @override
  String get bgDots => '점';

  @override
  String get bgGrid => '그리드';

  @override
  String get exportCsv => '운동 내보내기(CSV)';

  @override
  String get exportBackup => '백업 내보내기(ZIP)';

  @override
  String get importBackup => '백업 가져오기';

  @override
  String get importHint => 'GymMane에서 내보낸 .zip(또는 이전 .json) 백업을 선택하세요. 미디어를 포함한 현재 데이터가 대체됩니다.';

  @override
  String get import => '가져오기';

  @override
  String get chooseFile => '파일 선택';

  @override
  String get importFromApp => '다른 앱에서 가져오기';

  @override
  String get importUnknownFormat => '이 파일에는 날짜, 운동, 반복, 중량 열이 필요합니다';

  @override
  String get importZipNoWeights => '이 zip에 체중 파일이 없습니다';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '체중 기록 $n개 가져옴',
      one: '체중 기록 $n개 가져옴',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => '이 파일을 읽을 수 없습니다';

  @override
  String get importUnitTitle => '이 파일의 단위는 무엇인가요?';

  @override
  String get importUnitBody => '이 내보내기 파일에는 중량 단위가 표시되어 있지 않습니다.';

  @override
  String get importNothing => '새로 가져올 항목이 없습니다';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '운동 $n회 가져옴', one: '운동 $n회 가져옴');
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'GymMane 정보';

  @override
  String get yourProfile => '내 프로필';

  @override
  String get autofills => '계산기에 자동 입력';

  @override
  String get onbUnitsWhy => '무게, 치수, 거리에 쓰여요. 설정에서 언제든 바꿀 수 있어요.';

  @override
  String get nameLabel => '이름';

  @override
  String get sexLabel => '성별';

  @override
  String get macroProtein => '단백질';

  @override
  String get macroCarbs => '탄수화물';

  @override
  String get macroFat => '지방';

  @override
  String get male => '남성';

  @override
  String get female => '여성';

  @override
  String get ageLabel => '나이';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => '키';

  @override
  String get weightLabel => '체중';

  @override
  String get weeklyGoal => '주간 목표';

  @override
  String get activityLabel => '활동';

  @override
  String get addPhoto => '사진 추가';

  @override
  String get removePhoto => '사진 제거';

  @override
  String get takePhoto => '사진 촬영';

  @override
  String get chooseGallery => '갤러리에서 선택';

  @override
  String get backupImported => '백업을 가져왔습니다';

  @override
  String get backupFailed => '이 백업을 읽을 수 없습니다';

  @override
  String get nothingToExport => '아직 내보낼 내용이 없습니다, 먼저 운동을 기록하세요';

  @override
  String calculatorsCount(int n) {
    return '운동용 계산기 $n개';
  }

  @override
  String get result => '결과';

  @override
  String get weightLifted => '든 중량';

  @override
  String get repsPerformed => '수행 반복 수';

  @override
  String get neck => '목';

  @override
  String get waist => '허리';

  @override
  String get hip => '엉덩이(여성)';

  @override
  String get targetWeight => '목표 체중';

  @override
  String get workingWeight => '작업 중량';

  @override
  String get activityLevel => '활동 수준';

  @override
  String get barWeight => '바 무게';

  @override
  String get perSide => '한쪽당';

  @override
  String get justTheBar => '바만 사용.';

  @override
  String perSideCount(int n) {
    return '한쪽당 × $n';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => '칼로리';

  @override
  String get toolNameBf => '체지방';

  @override
  String get toolNamePlate => '원판';

  @override
  String get toolNameWarmup => '워밍업';

  @override
  String get toolTitleRm => '1RM 계산기';

  @override
  String get toolTitleBmi => 'BMI 계산기';

  @override
  String get toolTitleCal => '칼로리 및 매크로';

  @override
  String get toolTitleBf => '체지방률';

  @override
  String get toolTitlePlate => '원판 계산기';

  @override
  String get toolTitleWarmup => '워밍업 세트';

  @override
  String get toolHintRm => '예상 1회 최대중량(Epley 공식)';

  @override
  String get toolHintCal => '일일 유지 필요량 추정';

  @override
  String get toolHintBf => '미 해군 방식 추정';

  @override
  String get toolHintPlate => '바벨 총 중량';

  @override
  String get toolHintWarmup => '목표 작업 중량';

  @override
  String get toolDescRm => '예상 1회 최대중량';

  @override
  String get toolDescBmi => '체질량지수';

  @override
  String get toolDescCal => '칼로리와 다량영양소';

  @override
  String get toolDescBf => '체지방률';

  @override
  String get toolDescPlate => '웨이트 원판 계산기';

  @override
  String get toolDescWarmup => '단계별 워밍업 세트';

  @override
  String get bmiUnderweight => '저체중';

  @override
  String get bmiNormal => '정상 체중';

  @override
  String get bmiOverweight => '과체중';

  @override
  String get bmiObese => '비만';

  @override
  String get actSedentary => '좌식';

  @override
  String get actLight => '가벼움';

  @override
  String get actActive => '활동적';

  @override
  String get actModerate => '보통';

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
  String get muscleChest => '가슴';

  @override
  String get muscleBack => '등';

  @override
  String get muscleLowerBack => '허리';

  @override
  String get muscleShoulders => '어깨';

  @override
  String get muscleBiceps => '이두근';

  @override
  String get muscleTriceps => '삼두근';

  @override
  String get muscleForearm => '전완';

  @override
  String get muscleTrapezius => '승모근';

  @override
  String get muscleAbdomen => '복근';

  @override
  String get muscleObliques => '복사근';

  @override
  String get muscleQuads => '대퇴사두근';

  @override
  String get muscleHamstrings => '햄스트링';

  @override
  String get muscleGlutes => '둔근';

  @override
  String get muscleCalves => '종아리';

  @override
  String get mgChest => '가슴';

  @override
  String get mgBack => '등';

  @override
  String get mgLegs => '하체';

  @override
  String get mgShoulders => '어깨';

  @override
  String get mgArms => '팔';

  @override
  String get mgCore => '코어';

  @override
  String get equipBarbell => '바벨';

  @override
  String get equipDumbbell => '덤벨';

  @override
  String get equipCable => '케이블';

  @override
  String get equipMachine => '머신';

  @override
  String get equipBodyweight => '맨몸';

  @override
  String get equipWeighted => '중량 추가';

  @override
  String get equipBand => '밴드';

  @override
  String get equipKettlebell => '케틀벨';

  @override
  String get equipRings => '링';

  @override
  String get equipOther => '기타';

  @override
  String get diffBeginner => '초급';

  @override
  String get diffAdvanced => '고급';

  @override
  String get diffIntermediate => '중급';

  @override
  String get about => '정보';

  @override
  String version(String v) {
    return '버전 $v';
  }

  @override
  String get freeForever => '영원히 무료';

  @override
  String get freeForeverWhy => '구독 없음, 광고 없음, 유료 잠금 없음.';

  @override
  String get fullyOffline => '100% 오프라인';

  @override
  String get fullyOfflineWhy => '계정도 서버도 없습니다. 운동 데이터는 이 휴대전화 밖으로 나가지 않습니다.';

  @override
  String get yoursToTake => '데이터는 사용자의 것입니다';

  @override
  String get yoursToTakeWhy => '언제든 CSV로 내보내고 한 번에 모두 삭제할 수 있습니다.';

  @override
  String get whatsInside => '포함 내용';

  @override
  String exercisesInside(int n) {
    return '운동 $n개';
  }

  @override
  String get exercisesInsideWhy => '각 운동에 애니메이션과 단계별 설명이 있습니다.';

  @override
  String get calculatorsInside => '계산기 12개';

  @override
  String get calculatorsInsideWhy =>
      '1RM, 원판, BMI, 칼로리, 체지방, FFMI, 워밍업, RPE 중량, DOTS·Wilks 근력 점수, 모두 공개된 공식에 기반합니다.';

  @override
  String get mathInside => '투명한 계산';

  @override
  String get mathInsideWhy => '볼륨, 기록, 세트는 사용자의 실제 데이터로 계산됩니다. 장식용 수치는 없습니다.';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy => '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => '연속';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '일', one: '일');
    return '$_temp0';
  }

  @override
  String get reset => '재설정';

  @override
  String get welcomeKicker => '환영합니다';

  @override
  String get welcomeBlurb => '모든 데이터는 휴대전화에 남습니다. 계정, 인터넷, 결제가 필요 없습니다.';

  @override
  String get welcomeStart => '시작';

  @override
  String onbStep(int i, int n) {
    return '$i/$n 단계';
  }

  @override
  String get onbNameTitle => '어떻게 불러드릴까요?';

  @override
  String get onbNameHint => '이름';

  @override
  String get onbPhotoAdd => '사진 추가';

  @override
  String get onbPhotoChange => '사진 변경';

  @override
  String get onbPhotoTitle => '프로필에 얼굴을 넣어 보세요';

  @override
  String get onbPhotoWhy => '선택 사항이에요. 휴대폰에만 저장되고 프로필에서 언제든 바꿀 수 있어요.';

  @override
  String get onbPhotoLater => '나중에';

  @override
  String get onbNameWhy => '인사에만 사용됩니다. 휴대전화 밖으로 나가지 않습니다.';

  @override
  String get onbBodyTitle => '몇 가지 정보';

  @override
  String get onbBodyWhy => '계산기에 사용됩니다. 설정에서 언제든 변경할 수 있습니다.';

  @override
  String get onbGoalTitle => '얼마나 자주 운동하나요?';

  @override
  String get onbGoalWhy => '주간 목표를 설정합니다. 너무 무리하지 말고 현실적으로 정하세요.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '주 $n회', one: '주 $n회');
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => '킬로그램 또는 파운드?';

  @override
  String get next => '다음';

  @override
  String get back => '뒤로';

  @override
  String get skip2 => '건너뛰기';

  @override
  String get madeWithLoveBy => '사랑으로 만든 사람';

  @override
  String get sourceCode => '소스 코드';

  @override
  String get suggested => '추천';

  @override
  String get results => '결과';

  @override
  String get noMatches => '이 검색과 일치하는 운동이 없습니다.';

  @override
  String get tapToEdit => '연필을 탭해 항목을 수정하거나 휴지통을 탭해 삭제하세요.';

  @override
  String get editEntry => '수정';

  @override
  String get editEntryHint => '모든 세트의 반복 수나 중량을 수정할 수 있습니다.';

  @override
  String get removeSet => '세트 삭제';

  @override
  String get continueWorkout => '계속하기';

  @override
  String get continueWorkoutBody => '체크된 세트를 유지한 채 운동이 다시 진행됩니다. 다시 종료하면 원래 날짜로 저장됩니다.';

  @override
  String get addBodyWidget => '근육 지도 위젯 추가';

  @override
  String get repsOnly => '반복만';

  @override
  String get repsOnlyHint => '이 운동을 중량 없이 기록합니다.';

  @override
  String get eachSide => '양쪽 각각';

  @override
  String get eachSideHint => '타이머가 한쪽씩 돌고, 양쪽이 끝나면 휴식이 시작돼요.';

  @override
  String get useDefaultArt => '기본 그림으로 돌아가기';

  @override
  String daysShort(int n) {
    return '$n일';
  }

  @override
  String get focusCard => '오늘의 초점';

  @override
  String get autoAdvance => '자동으로 다음으로';

  @override
  String get keepScreenOn => '운동 중에는 화면 켜 두기';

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
  String get lockWorkout => '화면 잠금';

  @override
  String get unlockWorkout => '잠금 해제';

  @override
  String get holdToUnlock => '길게 눌러 잠금 해제';

  @override
  String get liveChannel => '진행 중인 운동';

  @override
  String get liveChannelWhy => '운동 중에 현재 운동, 세트, 휴식 타이머를 보여 줍니다';

  @override
  String liveSet(int n, int total) {
    return '$total세트 중 $n세트';
  }

  @override
  String get liveResting => '휴식 중';

  @override
  String get liveAllDone => '모든 세트 완료';

  @override
  String get autoAdvanceHint => '마지막 세트 후 다음으로';

  @override
  String get placePlates => '원판과 바';

  @override
  String get platesAll => '모두 사용 가능';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n개 크기', one: '$n개 크기');
    return '$_temp0';
  }

  @override
  String get platePairs => '쌍';

  @override
  String plateAchievable(String w) {
    return '가장 가까운 가능 중량: $w';
  }

  @override
  String get autoWarmup => '워밍업 세트로 시작';

  @override
  String get autoWarmupHint => '운동을 열 때 단계별 워밍업 세트를 추가합니다.';

  @override
  String get trainReminder => '운동 알림';

  @override
  String get trainReminderHint => '이 시간에, 루틴이 예정된 날에만 알림을 보냅니다.';

  @override
  String get reminderExactTime => '정확한 시간';

  @override
  String get toastSoundSetting => '알림 소리';

  @override
  String get toastSoundHint => '알림마다 부드러운 소리';

  @override
  String get notifTrainChannel => '운동 알림';

  @override
  String get notifTrainChannelWhy => '계획한 날에 운동하도록 알려줍니다.';

  @override
  String get notifTrainTitle => '운동할 시간입니다';

  @override
  String get notifTrainBody => '루틴이 기다리고 있습니다.';

  @override
  String get planIntro => '이 목록의 운동만 사용해 운동 루틴을 만들어 주세요.';

  @override
  String get planFormat => '다음 형식의 JSON으로만 답하세요:';

  @override
  String get planNothing => '이 파일의 운동이 라이브러리와 일치하지 않습니다';

  @override
  String get planFailed => '이 파일은 GymMane이 읽을 수 있는 루틴이 아닙니다';

  @override
  String get routineGroup => '그룹';

  @override
  String get newGroup => '새 그룹';

  @override
  String get noGroup => '그룹 없음';

  @override
  String get groupNameHint => '푸시 / 풀 / 하체, 5×5…';

  @override
  String get filters => '필터';

  @override
  String get setsPlannedHint => '각 운동의 원하는 세트 수를 선택하세요. 운동을 열면 모두 준비되어 있습니다.';

  @override
  String get nextTime => '다음번';

  @override
  String get nextHold => '모든 반복을 성공할 때까지 같은 중량 유지';

  @override
  String get bgPhoto => '내 사진';

  @override
  String get bgPhotoPick => '사진 선택';

  @override
  String get bgPhotoChange => '사진 변경';

  @override
  String get bgPhotoRemove => '사진 제거';

  @override
  String get bgDim => '어둡게';

  @override
  String get dimSoft => '약하게';

  @override
  String get dimMedium => '중간';

  @override
  String get dimStrong => '강하게';

  @override
  String get bgPhotoHint => '전체 인터페이스 뒤에 표시되며 앱이 잘 보이도록 어둡게 처리됩니다.';

  @override
  String get reminderSmart => '스마트';

  @override
  String get reminderFixed => '고정 시간';

  @override
  String get reminderSmartHint => '실제로 운동하는 요일과 시간을 사용하며 그날 이미 운동했다면 알림을 보내지 않습니다.';

  @override
  String get reminderSmartEmpty => '습관을 학습할 수 있도록 운동을 몇 번 더 기록하세요.';

  @override
  String habitFocus(String day) {
    return '$day에 평소 운동하는 부위';
  }

  @override
  String get duplicateRoutine => '루틴 복제';

  @override
  String copySuffix(String name) {
    return '$name (사본)';
  }

  @override
  String get saveAsRoutine => '루틴으로 저장';

  @override
  String get savedAsRoutine => '루틴으로 저장됨';

  @override
  String get templates => '준비된 루틴';

  @override
  String get templatesHint => '내 라이브러리로 구성된 기본 루틴입니다. 나중에 모두 수정할 수 있습니다.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '루틴 $n개 추가됨', one: '루틴 $n개 추가됨');
    return '$_temp0';
  }

  @override
  String get tplFullbody => '주 3회 전신 운동. 시작하기에 좋습니다.';

  @override
  String get tplPpl => '푸시, 풀, 하체. 주 3일 또는 6일.';

  @override
  String get tplArnold => '가슴과 등, 어깨와 팔, 하체. 클래식 6일 분할.';

  @override
  String get tplUpperlower => '상체와 하체, 주 4일.';

  @override
  String get tplStronglifts => '5회×5세트 두 운동을 번갈아 진행합니다.';

  @override
  String get tplStartingstrength => '매 운동마다 스쿼트, 두 운동을 번갈아 진행합니다.';

  @override
  String get tplHome => '철봉과 바닥만 있으면 됩니다.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일', one: '$n일');
    return '$_temp0';
  }

  @override
  String get logRpe => '운동 강도 기록(RPE)';

  @override
  String get rpeHint => '10 = 더 이상 반복 불가; 8 = 약 2회 여유.';

  @override
  String get superset => '슈퍼세트';

  @override
  String get supersetLink => '다음과 연결';

  @override
  String get supersetUnlink => '다음과 연결 해제';

  @override
  String get supersetHint => '연결된 운동 사이에는 휴식 없이 바로 다음 운동으로 넘어갑니다.';

  @override
  String get jumpSet => '점프 세트';

  @override
  String get jumpSetHint => '연결된 각 운동 뒤에도 쉬고 다음 운동으로 넘어가요.';

  @override
  String get jumpSetLink => '점프 세트로 만들기';

  @override
  String get aiRoutine => 'AI 루틴';

  @override
  String get aiIntro =>
      'GymMane은 AI와 직접 통신하지 않습니다. 운동 목록을 내보내고 이미 사용하는 AI 도우미에 붙여넣은 뒤 응답을 다시 가져옵니다. 어떤 데이터도 자동으로 휴대전화 밖으로 나가지 않습니다.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '라이브러리에 없는 이름 $n개',
      one: '라이브러리에 없는 이름 1개',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv => '날짜, 운동, 반복, 중량이 포함된 다른 CSV';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => '다른 앱이 필요한가요? 추가를 요청하세요';

  @override
  String get awardFirstStepName => '첫걸음';

  @override
  String get awardFirstStepLine => 'GymMane에 오신 것을 환영합니다. 이건 선물입니다.';

  @override
  String get awardFirstWorkoutName => '첫 운동';

  @override
  String get awardFirstWorkoutLine => '첫 운동을 기록했습니다. 첫 번째가 가장 어렵죠.';

  @override
  String get awardFirstRoutineName => '첫 루틴';

  @override
  String get awardFirstRoutineLine => '이제 다시 따라갈 계획이 생겼습니다.';

  @override
  String get awardFirstRecordName => '첫 기록';

  @override
  String get awardFirstRecordLine => '한 운동에서 최고 기록을 경신했습니다.';

  @override
  String get awardStreak3Name => '3일 연속';

  @override
  String get awardStreak3Line => '3일 연속. 이렇게 시작됩니다.';

  @override
  String get awardTonne1Name => '1톤';

  @override
  String get awardTonne1Line => '세트 전체에서 총 1,000kg을 들었습니다.';

  @override
  String get awardSets100Name => '100세트';

  @override
  String get awardSets100Line => '100세트 완료, 하나씩 쌓아 올렸습니다.';

  @override
  String get awardHours10Name => '10시간';

  @override
  String get awardHours10Line => '운동 시간 10시간 달성.';

  @override
  String get awardWorkouts50Name => '운동 50회';

  @override
  String get awardWorkouts50Line => '운동 50회를 마쳤습니다.';

  @override
  String get awardHours50Name => '50시간';

  @override
  String get awardHours50Line => '운동에 50시간을 보냈습니다.';

  @override
  String get awardsTitle => '메달';

  @override
  String get yearTitle => '나의 1년';

  @override
  String get yearBestMonth => '최고의 달';

  @override
  String get yearMonths => '개월';

  @override
  String get awardSpinHint => '메달을 밀어 회전하세요';

  @override
  String get awardUnlocked => '새 업적 잠금 해제';

  @override
  String get awardNice => '좋아요!';

  @override
  String get awardSaveImage => '이미지 저장';

  @override
  String get awardSaved => '갤러리에 저장됨';

  @override
  String get awardStreak7Name => '7일';

  @override
  String get awardStreak7Line => '하루도 빠짐없이 일주일.';

  @override
  String get awardStreak30Name => '30일';

  @override
  String get awardStreak30Line => '한 달 연속. 이제 습관이 되었습니다.';

  @override
  String get awardWorkouts100Name => '운동 100회';

  @override
  String get awardWorkouts100Line => '운동 100회를 처음부터 끝까지 기록했습니다.';

  @override
  String get awardTonnes100Name => '100톤';

  @override
  String get awardTonnes100Line => '지금까지 든 총 중량이 100,000kg에 도달했습니다.';

  @override
  String get awardSets1000Name => '1,000세트';

  @override
  String get awardSets1000Line => '한 세트씩 쌓아 1,000세트까지.';

  @override
  String get profile => '프로필';

  @override
  String get editProfile => '프로필 수정';

  @override
  String get pickBadge => '배지';

  @override
  String get statWorkouts => '운동';

  @override
  String get statTrained => '운동 시간';

  @override
  String get statSets => '세트';

  @override
  String get statLifted => '든 중량';

  @override
  String get statStreak => '연속';

  @override
  String get statDays => '일';

  @override
  String get unitHours => '시간';

  @override
  String get unitDays => '일';

  @override
  String get snapshots => '사진';

  @override
  String get snapNow => '지금 찍기';

  @override
  String get addCover => '커버 추가';

  @override
  String get addTodayWidget => '오늘 운동 완료 여부';

  @override
  String get photosCard => '내 사진';

  @override
  String get handleLabel => '사용자 이름';

  @override
  String get setupTitle => '이 항목을 입력하면 나머지 페이지가 자동으로 채워집니다';

  @override
  String get setupHint => '여기의 모든 수치는 사용자가 기록한 데이터에서 나옵니다. 어디에도 전송되지 않습니다.';

  @override
  String get setupWorkout => '첫 운동 기록';

  @override
  String get setupWeight => '체중 기록';

  @override
  String get setupMeasures => '신체 치수 측정';

  @override
  String get setupPhoto => '첫 진행 사진 촬영';

  @override
  String get progressTitle => '진행 상황';

  @override
  String get tileVolume30 => '볼륨 · 30일';

  @override
  String get tileAddWeight => '내 값 추가';

  @override
  String get heatToneTitle => '히트맵 색상';

  @override
  String get heatToneHint => '그리드와 몸의 색상만 변경합니다.';

  @override
  String get thisWeekTitle => '이번 주';

  @override
  String get momentsEmptyTitle => '아직 아무것도 없습니다';

  @override
  String get deletePhotoTitle => '이 사진을 삭제할까요?';

  @override
  String get deletePhotoBody => '영구적으로 삭제됩니다.';

  @override
  String get awardsEarned => '획득';

  @override
  String get awardsLocked => '잠김';

  @override
  String get awardStreak100Name => '100일';

  @override
  String get awardWorkouts10Name => '운동 10회';

  @override
  String get awardWorkouts10Line => '처음 10회가 차이를 만듭니다.';

  @override
  String get awardWorkouts365Name => '365';

  @override
  String get awardWorkouts365Line => '1년의 매일에 해당하는 운동을 하나씩 기록했습니다.';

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
  String get awardTonnes10Name => '10톤';

  @override
  String get awardTonnes10Line => '10,000kg을 들어 올렸습니다.';

  @override
  String get awardHours100Name => '100시간';

  @override
  String get awardHours100Line => '타이머와 함께 바 아래에서 100시간.';

  @override
  String awardWonOn(String date) {
    return '$date에 획득';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {'gold': '골드', 'blue': '블루', 'green': '그린', 'other': '배지'});
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '$date부터';
  }

  @override
  String levelShort(int n) {
    return '레벨 $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '레벨 $next까지 운동 $n회',
      one: '레벨 $next까지 운동 1회',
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
      'ember': '불씨',
      'green': '그린',
      'blue': '블루',
      'mono': '회색',
      'other': '색상',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n세트';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '이번 주 $n/$goal';
  }

  @override
  String momentCount(int n) {
    return '사진 $n장';
  }

  @override
  String photosSelected(int n) {
    return '$n장 선택됨';
  }

  @override
  String deletePhotosTitle(int n) {
    return '사진 $n장을 삭제할까요?';
  }

  @override
  String get momentsEmptyHint => '헬스장, 보드, 원판을 끼운 바 등 기억하고 싶은 것을 촬영하세요. 사진은 휴대전화에만 남고 본인만 볼 수 있습니다.';

  @override
  String get awardStreak100Line => '100일 연속. 이제 동기가 아니라 습관입니다.';

  @override
  String get coverLabel => '커버';

  @override
  String get removeCover => '커버 제거';

  @override
  String get startTitle => '운동 시작';

  @override
  String get logTitle => '운동 기록';

  @override
  String get logHint => '타이머 없이, 한 내용을 간단히 입력하세요.';

  @override
  String get orStartFrom => '또는 다음에서 시작';

  @override
  String get pickExercisesOption => '운동 선택';

  @override
  String get chooseFocusOption => '초점 선택';

  @override
  String get plannedRoutine => '예정';

  @override
  String get logWorkoutAction => '운동 기록';

  @override
  String get logging => '기록 중';

  @override
  String get placesLabel => '내 장소';

  @override
  String get undo => '실행 취소';

  @override
  String get deleteSet => '세트 삭제';

  @override
  String get setDeleted => '세트를 삭제했어요';

  @override
  String get removeWarmup => '워밍업 빼기';

  @override
  String get addWeightAction => '무게 추가';

  @override
  String get workoutOverview => '이번 운동';

  @override
  String get allExercisesShort => '전체';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total세트';
  }

  @override
  String get nowLabel => '지금';

  @override
  String get deleteWorkout => '운동 삭제';

  @override
  String get deleteWorkoutBody => '이 운동과 모든 세트가 기록에서 삭제됩니다.';

  @override
  String get themeAuto => '자동';

  @override
  String get themeAutoHint => '휴대폰 설정 따름';

  @override
  String get demoSizeTitle => '운동 중 동작 데모';

  @override
  String get demoLarge => '크게';

  @override
  String get demoSmall => '작게';

  @override
  String get demoOff => '숨김';

  @override
  String get demoLoopTitle => '데모 애니메이션';

  @override
  String get demoLoopAlways => '반복';

  @override
  String get demoLoopShort => '10초';

  @override
  String get demoLoopHint => '약 10초 동안 움직인 뒤 시작 자세에서 멈춥니다. 다시 보려면 데모를 탭하세요.';

  @override
  String get alarmStyleTitle => '휴식이 끝나면';

  @override
  String get alarmStyleLoud => '항상 울림';

  @override
  String get alarmStyleQuiet => '무음 모드 따르기';

  @override
  String get alarmStyleVibrate => '진동만';

  @override
  String get alarmStyleHint =>
      '\'항상 울림\'은 무음 상태에서도 알람 볼륨을 사용합니다. \'무음 모드 따르기\'는 알림 볼륨을 사용하고, 휴대폰이 무음이면 진동만 합니다.';

  @override
  String get suggestedPicks => '추천 운동';

  @override
  String get moreOptions => '더 보기';

  @override
  String get suggestInWorkouts => '빠른 운동에서 추천';

  @override
  String get suggestInWorkoutsHint => '끄면 추천에 나오지 않아요. 직접 추가는 계속 할 수 있어요.';

  @override
  String get onbPlaceTitle => '어디서 운동하나요?';

  @override
  String get onbPlaceWhy => '운동하는 장소를 모두 골라 주세요. 장소마다 할 수 있는 운동만 추천할게요.';

  @override
  String get onbPlaceGear => '그곳에 무엇이 있나요?';

  @override
  String distanceCol(String unit) {
    return '거리($unit)';
  }

  @override
  String get timeCol => '시간';

  @override
  String get timePerSideCol => '시간/한쪽';

  @override
  String get timeMinutesTitle => '시간(분)';

  @override
  String get timeSecondsTitle => '시간(초)';

  @override
  String distanceTitle(String unit) {
    return '거리($unit)';
  }

  @override
  String get holdLabel => '버티기';

  @override
  String get stopLabel => '정지';

  @override
  String startHold(String time) {
    return '시작 · $time';
  }

  @override
  String get exerciseTypeLabel => '기록 방식';

  @override
  String get typeReps => '횟수와 무게';

  @override
  String get typeTime => '시간';

  @override
  String get typeCardio => '거리와 시간';

  @override
  String get exerciseTypeHint => '달리기나 수영 같은 유산소는 거리와 시간을 기록해요. 플랭크 같은 버티기 운동은 시간을 기록해요.';

  @override
  String get howToLabel => '운동 방법(선택)';

  @override
  String get howToHint => '한 줄에 한 단계';

  @override
  String get editExercise => '운동 편집';

  @override
  String get saveChanges => '변경 사항 저장';

  @override
  String get noStepsYet => '아직 단계가 없어요. 어떻게 하는지 기억하도록 직접 적어 보세요.';

  @override
  String get addSteps => '단계 적기';

  @override
  String get setTypeRestPause => '레스트-포즈';

  @override
  String get setTypeNormalInfo => '일반 세트입니다. 볼륨과 기록에 포함됩니다.';

  @override
  String get setTypeWarmupInfo => '준비를 위한 가벼운 세트입니다. 볼륨과 기록에 포함되지 않습니다.';

  @override
  String get setTypeDropInfo => '세트 직후 무게를 낮추고 쉬지 않고 이어갑니다.';

  @override
  String get setTypeFailureInfo => '바른 자세로 한 번도 더 못 할 때까지 계속합니다. 실제로 한 횟수를 기록하세요.';

  @override
  String get setTypeRestPauseInfo => '세트 후 10~20초 쉬고 몇 회를 더 짜냅니다.';

  @override
  String get planFormatNotes =>
      '운동 이름은 목록에 보이는 그대로 쓰세요. \"sets\", \"reps\", \"weight\"(지정한 단위), 초 단위 \"rest\", \"days\"는 선택 사항입니다. \"superset\": true는 다음 운동과 연결합니다. 여러 주는 두 번째 예시처럼 루틴을 \"weeks\" 안에 묶으세요.';

  @override
  String get planSets => '세트 계획';

  @override
  String get planSetsHint => '각 세트의 종류, 횟수, 무게를 고르세요. 무게를 자동으로 두면 지난 운동에서 시작해요.';

  @override
  String get planHintReps => '세트마다 종류와 반복 수를 정하세요. 자동은 지난 세션에서 시작해요.';

  @override
  String get planHintTime => '세트마다 종류와 시간을 정하세요. 자동은 지난 세션에서 시작해요.';

  @override
  String get planHintTimeWeight => '세트마다 종류, 시간, 무게를 정하세요. 자동은 지난 세션에서 시작해요.';

  @override
  String get planHintCardio => '세트마다 거리와 시간을 정하세요. 자동은 지난 세션에서 시작해요.';

  @override
  String get timeOnly => '시간만';

  @override
  String get autoValue => '자동';

  @override
  String get clearPlan => '계획 지우기';

  @override
  String get shareRoutine => '루틴 공유';

  @override
  String get shareWeek => '내 한 주 공유';

  @override
  String get shareWeekHint => '모든 루틴과 각 루틴의 요일.';

  @override
  String shareMessage(String name) {
    return '$name, GymMane으로 파일을 열어 추가하세요.';
  }

  @override
  String get importRoutines => '루틴 가져오기';

  @override
  String get importPasteHint => '여기에 루틴을 붙여 넣으세요: GymMane에서 공유한 루틴, AI 답변, JSON 또는 CSV.';

  @override
  String get pasteAction => '붙여 넣기';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '루틴 $n개');
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => '주간 일정도 사용';

  @override
  String get useTheirScheduleHint => '가져온 요일이 그 요일의 기존 계획을 대신해요.';

  @override
  String get addToMyRoutines => '내 루틴에 추가';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '루틴 $n개를 추가했어요');
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'GymMane이 가져올 수 있는 내용이 없어요';

  @override
  String get aiStepCopy => '요청을 복사하세요. 내 운동 목록과 GymMane이 읽는 형식이 들어 있어요.';

  @override
  String get aiStepAsk => '아무 AI에나 붙여 넣고 원하는 걸 말하세요: 주당 일수, 목표, 몇 주인지.';

  @override
  String get aiStepPaste => 'AI의 답변을 아래에 붙여 넣고 가져오세요. 파일은 필요 없어요.';

  @override
  String get copyForAi => 'AI용으로 복사';

  @override
  String get copiedDone => '복사했어요';

  @override
  String get aiPasteHint => '여기에 AI 답변을 붙여 넣기';

  @override
  String get importAction => '가져오기';

  @override
  String get showFormat => '형식 보기';

  @override
  String get shareAsFile => '파일로 공유';

  @override
  String get recoveryTab => '회복';

  @override
  String recoveryOverall(int pct) {
    return '몸 회복률 $pct%';
  }

  @override
  String get recoveryAllFresh => '모두 회복됐어요. 어떤 부위든 운동하기 좋은 날이에요.';

  @override
  String recoveryStill(String muscles) {
    return '아직 회복 중: $muscles';
  }

  @override
  String get recoveryTired => '피로';

  @override
  String get recoveryFresh => '회복됨';

  @override
  String get recoveryHint => '근육을 탭하면 회복 정도를 볼 수 있어요. 최근 세트일수록, 더 힘든 세트(RPE)일수록 더 크게 반영돼요.';

  @override
  String recoveryPct(int pct) {
    return '$pct% 회복';
  }

  @override
  String readyInHours(int h) {
    return '약 $h시간 후 준비';
  }

  @override
  String get tplAbcd => '4일: 가슴과 삼두, 등과 이두, 하체, 어깨와 복근.';

  @override
  String get tplAbcde => '5일, 하루 한 부위: 가슴, 등, 하체, 어깨, 팔.';

  @override
  String get elapsedCaps => '경과';

  @override
  String get tapToChange => '탭해서 변경';

  @override
  String get swipeToSkipHint => '타이머를 옆으로 밀면 휴식을 건너뛰어요.';

  @override
  String get screenLocked => '화면 잠김';

  @override
  String get lockedHint => '위쪽 지문 아이콘을 길게 눌러 잠금 해제';

  @override
  String get liveDoneSet => '세트 완료';

  @override
  String get liveSkipRest => '휴식 건너뛰기';

  @override
  String get livePause => '일시정지';

  @override
  String get liveResume => '재개';

  @override
  String get liveNext => '다음';

  @override
  String liveUpNext(String name) {
    return '다음: $name';
  }

  @override
  String get stickerOpen => '사진 위에 공유';

  @override
  String get stickerNoPhoto => '사진 없음';

  @override
  String get stickerWorkout => '운동';

  @override
  String get stickerStreak => '연속 기록';

  @override
  String get stickerDate => '날짜';

  @override
  String get stickerHint => '드래그해서 옮기고, 두 손가락으로 크기를 바꾸거나 돌리세요';

  @override
  String get stickerSaved => '갤러리에 저장했어요';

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
  String get stickerWeek => '이번 주';

  @override
  String get getReady => '준비';

  @override
  String sideOfTwo(String n) {
    return '$n/2쪽';
  }

  @override
  String get switchSides => '반대쪽으로';

  @override
  String get stickerGallery => '갤러리';

  @override
  String get stickerCamera => '카메라';

  @override
  String get shareIntroTitle => '이 루틴 공유하기';

  @override
  String get shareIntroBody => '연인, 친구, 가족에게 보내 보세요. GymMane으로 열리는 작은 파일이 가고, 세트와 무게까지 한 번에 추가돼요.';

  @override
  String get removedFromRoutine => '루틴에서 뺐어요';

  @override
  String get radarTitle => '최근 30일';

  @override
  String get radarHint => '더 운동이 필요한 부위를 확인하세요';

  @override
  String get radarEmpty => '며칠 운동하면 균형이 보여요';

  @override
  String get radarBalanced => '지금까지 균형이 좋아요';

  @override
  String radarFocus(String list) {
    return '더 필요해요: $list';
  }

  @override
  String get countdownReady => '준비하세요';

  @override
  String get countdownSkip => '탭하면 바로 시작해요';

  @override
  String get countdownSetting => '시작 전 카운트다운';

  @override
  String get effortSetting => '세트별 강도 기록';

  @override
  String get effortHint =>
      'RPE: 10은 한 번도 더 못 하는 상태, 8은 두 번 더 할 수 있던 상태예요. RIR은 남아 있던 반복 수예요. 기록된 세트는 예상 1RM에 RPE 표를 사용해요.';

  @override
  String get rirHint => '0은 한 번도 더 못 하는 상태, 2는 두 번 더 할 수 있던 상태예요.';

  @override
  String get addWeekWidget => '이번 주 위젯 추가';

  @override
  String get gamificationSetting => '메달과 레벨';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n회', one: '$n회');
    return '$_temp0';
  }

  @override
  String get prBestSet => '최고 세트';

  @override
  String get weekStartSetting => '한 주의 시작';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => '일시정지하고 나가기';

  @override
  String get saveToRoutine => '루틴에 변경 사항 저장';

  @override
  String get routineUpdated => '루틴을 업데이트했어요';

  @override
  String saveChangesTitle(String name) {
    return '$name에 변경 사항을 저장할까요?';
  }

  @override
  String get saveChangesBody => '다음에 시작하면 루틴에 이 변경 사항이 반영돼요.';

  @override
  String get routineOrderChanged => '새 운동 순서';

  @override
  String get mineOnly => '내가 만든 운동';

  @override
  String createNamed(String name) {
    return '없나요? “$name” 만들기';
  }

  @override
  String get orStartWith => '또는 이렇게 시작';

  @override
  String get warmupFocus => '워밍업';

  @override
  String get warmupFocusHint => '기구 유무와 상관없는 가동성·활성화';

  @override
  String get cardioFocus => '유산소';

  @override
  String get cardioFocusHint => '달리기, 자전거, 로잉, 줄넘기를 거리와 시간으로';

  @override
  String get homeRecommended => '홈 추천';

  @override
  String get homeRoutines => '홈의 루틴';

  @override
  String get homeRoutinesHint => '최근에 한 순서';

  @override
  String get homeWeekStats => '홈의 이번 주';

  @override
  String get homeWeekStatsHint => '이번 주 볼륨, 세트, 기록';

  @override
  String get stepsSetting => 'Health Connect 걸음 수';

  @override
  String get stepsSettingHint => '오늘 걸음 수를 홈에';

  @override
  String get stepsToday => '오늘 걸음 수';

  @override
  String stepsOfGoal(String goal) {
    return '/ $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '오늘 $count걸음';
  }

  @override
  String get stepsGoal => '하루 걸음 목표';

  @override
  String get stepsNoAccess => '걸음 수에 접근할 수 없어요';

  @override
  String get stepsGrant => '탭해서 Health Connect에서 허용하기';

  @override
  String get stepsInfoRead => '걸음 수만 읽어요. 다른 건 읽지 않고 Health Connect에 쓰지도 않아요.';

  @override
  String get stepsInfoLocal => '걸음 수는 휴대폰에만 남아요. GymMane은 인터넷에 연결하지 않아요.';

  @override
  String get stepsInfoOff => '설정이나 Health Connect에서 언제든 끌 수 있어요.';

  @override
  String get stepsManage => '권한 관리';

  @override
  String get routineDoneToday => '오늘 완료 · 수고했어요';

  @override
  String get trainAgain => '다시 운동하기';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일 전', one: '어제 완료', zero: '오늘 완료');
    return '$_temp0';
  }

  @override
  String get archivedFilter => '보관됨';

  @override
  String get archiveExercise => '운동 보관';

  @override
  String get restoreExercise => '복원';

  @override
  String get archivedToast => '운동을 보관했어요';

  @override
  String get archivedToastHint => '운동 › 보관됨에서 찾을 수 있어요';

  @override
  String get archivedBanner => '보관됨. 목록과 추천에 나오지 않고 기록은 그대로 남아요.';

  @override
  String get videoMarksHint => '단계에서 일시정지하고 핀을 누르면 다음에 그 지점으로 이동해요.';

  @override
  String get videoMarkHere => '이 단계를 여기로 표시';

  @override
  String get sectionGeneral => '일반';

  @override
  String get sectionTraining => '운동';

  @override
  String get sectionAlerts => '알림과 알람';

  @override
  String get sectionHome => '홈';

  @override
  String get sectionWidgets => '위젯';

  @override
  String get sectionData => '데이터와 백업';

  @override
  String get multiPlanSetting => '하루에 여러 루틴';

  @override
  String get multiPlanHint => '이날 할 루틴을 모두 누르세요. 추가한 순서대로 진행돼요.';

  @override
  String routineOfDay(int n, int total) {
    return '오늘 $n/$total';
  }

  @override
  String get nextToday => '오늘 다음 루틴';

  @override
  String get planAboutMe => '나에 대해:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age세, 키 $height, 몸무게 $weight.';
  }

  @override
  String planDays(int n) {
    return '주 $n일 운동하고 싶어요.';
  }

  @override
  String get planNoHistory => '아직 운동 기록이 없어요. 초보자로 보고 볼륨과 무게를 보수적으로 잡아 주세요.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '최근 30일 운동 $n회.',
      one: '최근 30일 운동 1회.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => '최근 최고 세트';

  @override
  String get planAskFirst =>
      '내 목표(근력, 근육, 체지방 감량, 전반적 체력)나 한 번에 운동할 수 있는 시간을 모르면 먼저 짧게 물어봐 주세요. 알게 되면 JSON으로만 답해 주세요.';

  @override
  String get backToTop => '맨 위로';

  @override
  String get deleteExerciseTitle => '이 운동을 삭제할까요?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\"이(가) 라이브러리와 루틴에서 삭제돼요. 지난 세트 기록은 남아요.';
  }

  @override
  String get exportForStravaHint =>
      '브라우저에서 strava.com/upload/select 로 올리세요(Strava 앱은 파일을 가져올 수 없어요). 세트와 함께 웨이트 트레이닝으로 표시돼요.';

  @override
  String get manualStartTime => '시작 시간';

  @override
  String get manualDuration => '운동 시간';

  @override
  String get manualDurationUnset => '시간 추가';

  @override
  String get stravaRow => 'Strava로 내보내기';

  @override
  String get stravaBeta => '베타';

  @override
  String get stravaIntro =>
      'Strava로 보낼 운동을 고르세요. .fit 파일이 만들어지면 브라우저에서 strava.com/upload/select 로 올리세요. 세트와 함께 웨이트 트레이닝으로 표시돼요.';

  @override
  String get stravaEmpty => '아직 내보낼 운동이 없어요.';

  @override
  String get tapToPause => '탭하면 일시정지';

  @override
  String get holdPausedHint => '일시정지됨 · 탭하면 계속';

  @override
  String get finishHoldNow => '지금 세트 끝내기';

  @override
  String get barWeightExercise => '바 또는 슬레드 무게';

  @override
  String get barWeightHint => '원판 계산기에 사용돼요';

  @override
  String get barWeightCustom => '직접 설정 · 탭하면 초기화';

  @override
  String get groupRename => '그룹 이름 변경';

  @override
  String get groupUngroup => '그룹만 해제 (루틴 유지)';

  @override
  String get groupDeleteAll => '그룹과 루틴 삭제';

  @override
  String groupDeleteTitle(String name) {
    return '「$name」을(를) 삭제할까요?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count이(가) 삭제됩니다. 운동 기록은 유지됩니다.';
  }

  @override
  String get tplRr => 'r/bodyweightfitness의 대표 루틴: 주 3일 전신 운동. 쉬워지면 다음 단계로 넘어가세요.';

  @override
  String get levelUpKicker => '다음 단계';

  @override
  String levelUpBody(int reps, String name) {
    return '$name 3×$reps을(를) 두 번 연속 달성했어요. 다음 단계로 갈까요?';
  }

  @override
  String levelUpSwap(String routine) {
    return '$routine에서 교체';
  }

  @override
  String get levelUpSee => '방법 보기';

  @override
  String get levelUpLater => '나중에';

  @override
  String get levelUpStay => '이대로 할게요';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name이(가) 이제 $routine에 있어요';
  }

  @override
  String get levelUpStayed => '이 운동은 더 이상 단계 상승을 제안하지 않아요';

  @override
  String get levelHintsSetting => '다음 단계 제안';

  @override
  String get heatmapLabelsSetting => '활동 지도에 요일과 월 표시';

  @override
  String get rmPercent => '퍼센트';

  @override
  String rmAtPercent(String pct) {
    return '최대치의 $pct';
  }

  @override
  String get copyWorkout => '텍스트로 복사';

  @override
  String get goalSet => '목표 설정';

  @override
  String get goalTargetReps => '목표 횟수';

  @override
  String goalToGo(String value) {
    return '$value 남음';
  }

  @override
  String get goalReached => '목표 달성';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일 남음');
    return '$_temp0';
  }

  @override
  String get goalOverdue => '기한 지남';

  @override
  String get goalDeadline => '기한';

  @override
  String get goalNoDeadline => '기한 없음';

  @override
  String get goalRemove => '목표 삭제';

  @override
  String get exerciseNameMissing => '이름을 입력하세요';

  @override
  String get aliasesLabel => '다른 이름(선택)';

  @override
  String get aliasesHint => '다른 이름을 쉼표로 구분';

  @override
  String alsoCalled(String names) {
    return '다른 이름: $names';
  }

  @override
  String get addToRoutine => '루틴에 추가';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '루틴 $n개에 있어요',
      zero: '아직 어떤 루틴에도 없어요',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => '이미 있음';

  @override
  String get restInRoutine => '이 루틴의 휴식';

  @override
  String get restInRoutineHint => '운동 설정과 같음';

  @override
  String get restInRoutineReset => '여기서만 · 탭하면 되돌림';

  @override
  String get swapExercise => '운동 바꾸기';

  @override
  String get swapShort => '바꾸기';

  @override
  String swapHint(String name) {
    return '오늘만 $name 대신. 끝나면 루틴에 남길 수 있어요.';
  }

  @override
  String get swapKeepsDone => '이미 한 세트는 남고, 새 운동이 나머지를 이어서 해요.';

  @override
  String swapSameMuscle(String muscle) {
    return '같은 부위 · $muscle';
  }

  @override
  String get swapDoneBefore => '해 본 적 있음';

  @override
  String get multiPlanSettingHint => '같은 요일에 여러 루틴';

  @override
  String get levelHintsHint => '더 어려운 버전 제안';

  @override
  String get focusCardHint => '오늘의 루틴을 홈 맨 위에';

  @override
  String get gamificationHint => '메달, 레벨, 축하';

  @override
  String get exerciseSettings => '이 운동의 설정';

  @override
  String get exerciseSettingsHint => '휴식, 점진, 워밍업 등';

  @override
  String get appIcon => '앱 아이콘';

  @override
  String get appIconHint => '홈 화면에서 GymMane이 보이는 모습';

  @override
  String get appIconColors => '색상';

  @override
  String get appIconDesigns => '디자인';

  @override
  String get appIconNote => '홈 화면에 변경 사항이 보이기까지 몇 초 걸릴 수 있어요.';

  @override
  String get appIconDefault => '기본';

  @override
  String get appIconLight => '라이트';

  @override
  String get appIconSand => '샌드';

  @override
  String get appIconGraphite => '그래파이트';

  @override
  String get appIconSage => '세이지';

  @override
  String get appIconNight => '나이트';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => '메달';

  @override
  String get appIconGlass => '유리';

  @override
  String get appIconStopwatch => '스톱워치';

  @override
  String get appIconMarble => '대리석';

  @override
  String get nfcRow => 'NFC 스티커';

  @override
  String get nfcRowHint => '휴대폰을 대고 오늘의 운동 보기';

  @override
  String get nfcTitle => 'NFC 스티커';

  @override
  String get nfcSubtitle => '일주일 내내 쓰는 스티커 하나';

  @override
  String get nfcPoint1 => '오늘의 운동, 바로 준비';

  @override
  String get nfcPoint1Body => '휴대폰을 대면 오늘의 루틴이 운동과 함께 열려요. 준비되면 직접 시작하세요.';

  @override
  String get nfcPoint2 => '휴식일이면 알려 줘요';

  @override
  String get nfcPoint2Body => '오늘이 휴식일이면 그렇게 보이고, 원하면 그래도 운동할 수 있어요.';

  @override
  String get nfcPoint3 => '한 번만 쓰면 돼요';

  @override
  String get nfcPoint3Body => '계획은 언제든 바꾸세요. 스티커는 항상 그날 예정된 운동을 열어요.';

  @override
  String get nfcUse => '스티커 사용';

  @override
  String get nfcUseHint => '꺼져 있으면 스티커에 대도 아무 일도 없어요';

  @override
  String get nfcWrite => '스티커 쓰기';

  @override
  String get nfcOn => '켜짐';

  @override
  String get nfcOff => '꺼짐';

  @override
  String get todayRestBody => '쉬는 것도 계획의 일부예요. 회복하는 동안 근육이 자라요.';

  @override
  String get todayNotNow => '나중에';

  @override
  String get nfcWaitTitle => '스티커를 휴대폰에 대세요';

  @override
  String get nfcWaitBody => '휴대폰 뒷면, 카메라 근처에 대고 진동할 때까지 기다리세요.';

  @override
  String get nfcTip => 'NTAG213, 215, 216 스티커면 무엇이든 돼요. 가장 흔하고 아주 저렴해요.';

  @override
  String get nfcDoneTitle => '스티커 준비 완료';

  @override
  String get nfcDoneBody => '도착했을 때 보이는 곳에 붙이세요. 운동 가방, 물병, 사물함 같은 곳이요.';

  @override
  String get nfcOffTitle => 'NFC가 꺼져 있어요';

  @override
  String get nfcOffBody => '스티커를 쓰려면 휴대폰 설정에서 NFC를 켜세요.';

  @override
  String get nfcOpenSettings => '설정 열기';

  @override
  String get nfcFailTitle => '쓰지 못했어요';

  @override
  String get nfcErrLocked => '이 스티커는 잠겨 있어서 쓸 수 없어요.';

  @override
  String get nfcErrSmall => '이 스티커에는 들어가지 않아요. NTAG213 이상을 사용하세요.';

  @override
  String get nfcErrLost => '끝나기 전에 스티커가 움직였어요. 움직이지 말고 다시 시도하세요.';

  @override
  String get nfcErrUnsupported => '지원하지 않는 스티커예요. NTAG213, 215, 216을 사용하세요.';

  @override
  String get nfcRetry => '다시 시도';

  @override
  String get raceTitle => '지난 세션과 비교';

  @override
  String raceSince(String date) {
    return '$date와 비교';
  }

  @override
  String get raceAhead => '앞서고 있어요';

  @override
  String get raceBehind => '아직 따라잡는 중';

  @override
  String get raceEven => '막상막하';

  @override
  String get raceToday => '오늘';

  @override
  String get raceThen => '그날';

  @override
  String get raceHint => '같은 세트만 비교해요. 2세트를 했다면 그날의 첫 2세트와 비교해요.';

  @override
  String get placeActiveNow => '지금 여기';

  @override
  String get placeTapToUse => '여기서 운동하려면 탭';

  @override
  String get intervalDays => '일';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target일';
  }

  @override
  String get toolNameRpe => 'RPE로 무게';

  @override
  String get toolTitleRpe => 'RPE로 무게';

  @override
  String get toolDescRpe => '원하는 강도에 맞는 무게';

  @override
  String get toolNameDots => '근력 레벨';

  @override
  String get toolTitleDots => '근력 레벨 (DOTS)';

  @override
  String get toolDescDots => '체중 대비 내 근력';

  @override
  String rpeResultHint(int reps, String rpe) {
    return '$reps회 · RPE $rpe 기준';
  }

  @override
  String get rpeYourSet => '방금 한 세트';

  @override
  String get rpeGoal => '하고 싶은 것';

  @override
  String rpeOneRmLine(String value) {
    return '예상 1RM: $value';
  }

  @override
  String get rpeExplain => 'RPE 10은 한 번도 더 못 하는 상태, 8은 두 번 남은 상태예요.';

  @override
  String get dotsBestLifts => '내 최고 기록';

  @override
  String get dotsSquat => '스쿼트';

  @override
  String get dotsBench => '벤치프레스';

  @override
  String get dotsDeadlift => '데드리프트';

  @override
  String dotsTotalLine(String value) {
    return '합계: $value';
  }

  @override
  String get dotsExplain => '체중과 상관없이 누구와도 근력을 비교해요. 1회 최고 기록이나 예상 1RM을 쓰세요.';

  @override
  String get dotsLevel0 => '초급';

  @override
  String get dotsLevel1 => '중급';

  @override
  String get dotsLevel2 => '상급';

  @override
  String get dotsLevel3 => '최상급';

  @override
  String get dotsLevel4 => '엘리트';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks 점수';

  @override
  String get toolDescWilks => '파워리프팅의 전통 점수';

  @override
  String get wilksExplain => '파워리프팅의 전통적인 공식입니다. 2020년에 DOTS로 대체됐지만 여전히 많은 대회와 순위에서 쓰입니다.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => '제지방량 지수';

  @override
  String get toolDescFfmi => '키 대비 근육량';

  @override
  String get ffmiBodyFat => '체지방';

  @override
  String ffmiLeanLine(String value) {
    return '제지방량: $value';
  }

  @override
  String get ffmiExplain => 'BMI와 비슷하지만 지방을 뺀 제지방량만 계산합니다. 키에 맞춰 보정해 키가 크든 작든 공정하게 비교할 수 있어요.';

  @override
  String get ffmiLevel0 => '평균 이하';

  @override
  String get ffmiLevel1 => '평균';

  @override
  String get ffmiLevel2 => '평균 이상';

  @override
  String get ffmiLevel3 => '우수';

  @override
  String get ffmiLevel4 => '최상위';

  @override
  String get rpeEffortLabel => '강도 (RPE)';

  @override
  String get restRowHint => '세트 사이, 운동별 휴식이 없을 때';

  @override
  String get effortRowHint => '세트마다 RPE나 RIR 기록';

  @override
  String get countdownHint => '첫 세트 전에 3, 2, 1';

  @override
  String get keepScreenOnHint => '운동하는 동안 화면이 꺼지지 않아요';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => '운동 중 보이는 동작 그림';

  @override
  String get demoLoopRowHint => '애니메이션 반복 또는 멈춤';

  @override
  String get trainReminderRowHint => '운동하는 날 알림';

  @override
  String get alarmSoundRowHint => '휴식이 끝날 때 나는 소리';

  @override
  String get alarmStyleRowHint => '무음 모드에서도 울릴지';

  @override
  String get recommendedRowHint => '홈에서 추천하는 운동';

  @override
  String get weightStepSetting => '무게 단위';

  @override
  String get weightStepHint => '− 및 + 버튼이 더하는 양';

  @override
  String get prBestWorkout => '최고 운동';

  @override
  String get mergeExercise => '병합';

  @override
  String mergeExerciseInto(String name) {
    return '$name 병합 대상…';
  }

  @override
  String get mergeExerciseTitle => '운동을 병합할까요?';

  @override
  String mergeExerciseBody(String from, String to) {
    return '「$from」의 모든 기록이 「$to」(으)로 옮겨집니다. 「$from」은(는) 라이브러리에 남습니다. 되돌릴 수 없습니다.';
  }

  @override
  String get mergedToast => '기록을 병합했어요';

  @override
  String get nutrition => '식단';

  @override
  String get nutritionHomeEmpty => '물, 단백질, 칼로리';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · 단백질 $protein g';
  }

  @override
  String get nutritionToday => '오늘';

  @override
  String get nutritionYesterday => '어제';

  @override
  String get nutritionGoals => '하루 목표';

  @override
  String get kcalLabel => '칼로리';

  @override
  String get kcalOver => '초과';

  @override
  String get waterLabel => '물';

  @override
  String get waterDone => '목표 달성';

  @override
  String get waterCustom => '다른 양';

  @override
  String get glassSize => '컵 용량';

  @override
  String get supplementsLabel => '보충제';

  @override
  String get supplementsEmpty => '눌러서 추가하거나 +로 직접 추가하세요.';

  @override
  String get addSupplement => '새 보충제';

  @override
  String get supplementNameHint => '크레아틴, 비타민 D…';

  @override
  String removeSupplementTitle(String name) {
    return '$name을(를) 삭제할까요?';
  }

  @override
  String get removeSupplementBody => '표시한 날짜도 함께 지워집니다.';

  @override
  String get suppCreatine => '크레아틴';

  @override
  String get suppVitaminD => '비타민 D';

  @override
  String get suppOmega3 => '오메가-3';

  @override
  String get suppMagnesium => '마그네슘';

  @override
  String get suppMultivitamin => '종합비타민';

  @override
  String get suppCaffeine => '카페인';

  @override
  String get myFoods => '내 음식';

  @override
  String get newFood => '새 음식';

  @override
  String get editFood => '음식 편집';

  @override
  String get foodNameHint => '단백질 파우더, 오트밀, 빵…';

  @override
  String get servingLabel => '1회분';

  @override
  String get servingHint => '1스쿱 · 30 g';

  @override
  String get perServing => '1회분당';

  @override
  String get servingsLabel => '회분';

  @override
  String get foodPhotoHint => '단색 배경이면 스티커가 됩니다.';

  @override
  String get cutoutWorking => '잘라내는 중…';

  @override
  String get cutoutTry => '잘라내기';

  @override
  String get cutoutKeep => '사진 전체';

  @override
  String deleteFoodTitle(String name) {
    return '$name을(를) 삭제할까요?';
  }

  @override
  String get deleteFoodBody => '내 음식에서 사라집니다. 이미 기록한 것은 남아요.';

  @override
  String get mealBreakfast => '아침';

  @override
  String get mealLunch => '점심';

  @override
  String get mealDinner => '저녁';

  @override
  String get mealSnacks => '간식';

  @override
  String get nothingLogged => '아직 기록이 없어요.';

  @override
  String addToMeal(String meal) {
    return '$meal에 추가';
  }

  @override
  String get quickAdd => '빠른 추가';

  @override
  String get quickAddHint => '음식을 저장하지 않고 숫자만.';

  @override
  String get quickAddName => '무엇이었나요? (선택)';

  @override
  String get logFood => '추가';

  @override
  String loggedToast(String meal) {
    return '$meal에 추가했어요';
  }

  @override
  String get entryRemoved => '삭제됨';

  @override
  String get goalsFromProfile => '내 프로필로 계산';

  @override
  String get goalsFromProfileHint => '프로필의 칼로리, 체중 1kg당 단백질 1.8g과 물 35ml.';

  @override
  String get kcalEaten => '섭취';

  @override
  String get kcalRemaining => '남음';

  @override
  String waterTapHint(String amount) {
    return '컵을 누르세요: + $amount';
  }

  @override
  String get shakeEmpty => '눌러서 셰이크 선택';

  @override
  String shakeTapHint(String name) {
    return '누르기: + $name';
  }

  @override
  String get shakePick => '나의 셰이크';

  @override
  String get shakePickHint => '컵을 누르면 한 번에 기록돼요.';

  @override
  String get proteinLetter => '단';

  @override
  String get carbsLetter => '탄';

  @override
  String get fatLetter => '지';

  @override
  String get addBurnedLabel => '소모 칼로리 더하기';

  @override
  String get addBurnedHint => '소모 칼로리는 운동 시간과 체중으로 추정합니다.';

  @override
  String get amountLabel => '양';

  @override
  String amountIn(String unit) {
    return '양 ($unit)';
  }

  @override
  String get bodyweightLabel => '체중';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '음식 $count개 복사됨');
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => '이미 기록한 것은 그대로 남아요.';

  @override
  String get fiberLabel => '식이섬유';

  @override
  String get sugarLabel => '당류';

  @override
  String get sodiumLabel => '나트륨';

  @override
  String get foodDatabase => '음식 데이터베이스';

  @override
  String get kcalBurned => '소모';

  @override
  String get mealOptions => '식사 옵션';

  @override
  String get moreNutrients => '식이섬유, 당류, 나트륨';

  @override
  String ofGoal(int goal, String unit) {
    return '/ $goal $unit';
  }

  @override
  String per100(String unit) {
    return '100 $unit당';
  }

  @override
  String get perServingShort => '1회분당';

  @override
  String get foodCategory => '카테고리';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count개');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count조각');
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count스쿱');
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count큰술');
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count작은술');
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count컵');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count잔');
    return '$_temp0';
  }

  @override
  String get recentFoods => '최근';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '음식 $count개');
    return '$_temp0';
  }

  @override
  String get renameLabel => '이름 바꾸기';

  @override
  String get repeatFrom => '여기서 반복';

  @override
  String get repeatNone => '다른 날에 이 식사 기록이 아직 없어요.';

  @override
  String get restDayGoals => '휴식일엔 다른 목표';

  @override
  String get trainingDays => '운동하는 날';

  @override
  String get restDays => '쉬는 날';

  @override
  String get trainingDay => '운동하는 날';

  @override
  String get saveAsMeal => '식사로 저장';

  @override
  String get savedMealNameHint => '예: 늘 먹는 아침';

  @override
  String get savedMealToast => '식사를 저장했어요';

  @override
  String get savedMeals => '저장한 식사';

  @override
  String get searchFoodsHint => '음식 검색';

  @override
  String get searchFoodsEmpty => '사진이 있는 500개 이상의 음식에서 찾거나 직접 만드세요.';

  @override
  String searchFoodsNone(String query) {
    return '“$query” 결과가 없어요. 내 음식으로 만들어 보세요.';
  }

  @override
  String get servingWeight => '그램';

  @override
  String get weekAverage => '이번 주';

  @override
  String get weekAvgEnergy => '하루 평균';

  @override
  String get weekAvgProtein => '하루 단백질';

  @override
  String get weekEnergyOnTarget => '칼로리 목표 달성';

  @override
  String get weekProteinOnTarget => '단백질 목표 달성';

  @override
  String weekProteinAvg(int grams) {
    return '하루 단백질 $grams g';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days일 중 $met일 목표 달성';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count일 기록');
    return '$_temp0';
  }

  @override
  String get weekNoData => '아직 기록이 없어요';

  @override
  String get weekOnTargetHint => '목표 달성: 칼로리가 목표의 ±10% 이내, 단백질 90% 이상.';

  @override
  String get weightGoalLabel => '목표 체중';

  @override
  String weightGoalTitle(String unit) {
    return '목표 체중 ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return '목표 $weight';
  }

  @override
  String get weightGoalNone => '길게 눌러 목표 설정';

  @override
  String get weightGoalReached => '목표 달성';

  @override
  String weightToLose(String weight) {
    return '$weight 더 감량';
  }

  @override
  String weightToGain(String weight) {
    return '$weight 더 증량';
  }

  @override
  String get aminoHis => '히스티딘';

  @override
  String get aminoIle => '이소류신';

  @override
  String get aminoLeu => '류신';

  @override
  String get aminoLys => '라이신';

  @override
  String get aminoSaa => '메티오닌';

  @override
  String get aminoAaa => '페닐알라닌';

  @override
  String get aminoThr => '트레오닌';

  @override
  String get aminoTrp => '트립토판';

  @override
  String get aminoVal => '발린';

  @override
  String get animalProtein => '동물성 단백질';

  @override
  String get proteinQuality => '단백질의 질';

  @override
  String get qualityComplete => '완전';

  @override
  String get qualityAlmost => '거의 완전';

  @override
  String get qualityIncomplete => '불완전';

  @override
  String get qualityNoData => '아직 데이터가 없어요';

  @override
  String get qualityNoDataHint => '데이터베이스의 음식을 기록하면 아미노산을 볼 수 있어요.';

  @override
  String get qualityAllCovered => '필수 아미노산 9가지를 모두 채웠어요.';

  @override
  String qualityLimiting(String amino) {
    return '$amino이(가) 부족해요. 많이 든 음식과 함께 드세요.';
  }

  @override
  String qualityCoverage(int pct) {
    return '단백질의 $pct%로 계산: 직접 만든 음식에는 아미노산 데이터가 없어요.';
  }

  @override
  String get fatTypes => '지방 종류';

  @override
  String get fatSaturated => '포화';

  @override
  String get fatMono => '단일불포화';

  @override
  String get fatPoly => '다중불포화';

  @override
  String satLimitLine(String grams, int limit) {
    return '포화지방 $grams g / 최대 $limit g (칼로리의 10%)';
  }

  @override
  String get sugarSodium => '당류와 나트륨';

  @override
  String get shakeCard => '단백질 셰이크';

  @override
  String get mealOther => '식사';

  @override
  String get mealAdd => '식사 추가';

  @override
  String get mealAddHint => '예: 운동 전';

  @override
  String get mealsOfDay => '하루 식사';

  @override
  String get mealsHint => '원하는 만큼 만드세요. 삭제하면 기록은 위의 식사로 옮겨져요.';

  @override
  String get trackersTitle => '맞춤 설정';

  @override
  String get trackersHint => '추적하고 싶은 것만 남기세요.';

  @override
  String get trackersDaily => '하루 요약';

  @override
  String get trackersDetail => '자세히';

  @override
  String get trackersCards => '카드';

  @override
  String get prepTitle => '밀프렙';

  @override
  String get prepNewShort => '새 밀프렙';

  @override
  String get prepNew => '새 밀프렙';

  @override
  String get prepEdit => '밀프렙 편집';

  @override
  String get prepHint => '냄비째 한 번 기록하고 조금씩 드세요.';

  @override
  String get prepEmpty => '며칠 분량을 만들었나요? 한 번 기록하고, 남은 것 중 얼마나 먹었는지만 입력하세요.';

  @override
  String get prepNameHint => '예: 닭가슴살 덮밥';

  @override
  String get prepDefaultName => '밀프렙';

  @override
  String get prepIngredients => '재료';

  @override
  String get prepAddIngredient => '재료 추가';

  @override
  String get prepCookedWeight => '조리 후 무게';

  @override
  String prepCookedHint(String grams) {
    return '정확하게 하려면 조리 후 냄비째 재세요. 비우면 생 재료 총합($grams g)을 씁니다.';
  }

  @override
  String get prepNeedWeight => '조리 후 무게를 입력하세요: 그램이 없는 재료가 있어요.';

  @override
  String prepLeftOf(String left, String total) {
    return '$total 중 $left 남음';
  }

  @override
  String get prepOfWhatsLeft => '남은 양의 %';

  @override
  String get prepAll => '전부';

  @override
  String prepLogAmount(String grams) {
    return '$grams 기록';
  }

  @override
  String get prepWeighLeft => '남은 양 재기';

  @override
  String get prepFinished => '이 밀프렙은 다 먹었어요.';

  @override
  String get approxValues => '대략';

  @override
  String get editValues => '값 편집';

  @override
  String get editValuesHint => '이 기록만 바뀌어요. 다음을 위해 고치려면 내 음식에서 편집하세요.';

  @override
  String get editLibraryHint => '같은 사진으로 내 음식에 저장돼요';

  @override
  String per100Line(String energy, String unit) {
    return '100 $unit당 $energy';
  }

  @override
  String get rawLabel => '생것';

  @override
  String get cookedLabel => '조리 후';

  @override
  String get rawHint => '조리 전 무게';

  @override
  String cookedHint(String factor) {
    return '조리 후 무게 (생것의 ×$factor)';
  }

  @override
  String get servingsUnit => '회분';

  @override
  String logAmount(String energy) {
    return '기록 · $energy';
  }

  @override
  String get catFruit => '과일';

  @override
  String get catVeg => '채소';

  @override
  String get catMeat => '고기';

  @override
  String get catFish => '생선';

  @override
  String get catEgg => '달걀';

  @override
  String get catDairy => '유제품';

  @override
  String get catGrain => '곡물';

  @override
  String get catBakery => '빵';

  @override
  String get catLegume => '콩류';

  @override
  String get catNut => '견과류';

  @override
  String get catOil => '기름';

  @override
  String get catPantry => '식료품';

  @override
  String get catDrink => '음료';

  @override
  String get catSauce => '소스';

  @override
  String get catSpice => '향신료';

  @override
  String get searchFoodsPrompt => '무엇을 먹었나요?';

  @override
  String get shelfEmpty => '음식을 검색하거나 직접 찍어 보세요: 자주 기록하는 음식이 여기에 나와요.';

  @override
  String get repeatEntry => '다시 기록';

  @override
  String get notifSuppChannel => '보충제';

  @override
  String get notifSuppChannelWhy => '보충제 복용을 위한 매일 알림';

  @override
  String get energySplit => '칼로리 구성';

  @override
  String get typicalServing => '보통 1회 분량';

  @override
  String cookedYieldLine(String factor) {
    return '생것 무게의 $factor배';
  }

  @override
  String get readyDishes => '요리';

  @override
  String weightLastLine(String weight) {
    return '마지막 체중 $weight';
  }

  @override
  String get proteinAnimalShort => '동물성';

  @override
  String get proteinPlantShort => '식물성';

  @override
  String kcalFromMacros(String value) {
    return '이 영양소를 합치면 약 $value';
  }

  @override
  String get useValue => '사용';

  @override
  String get suppRowHint => '탭해서 체크 · 길게 눌러 자세히';

  @override
  String get suppPhoto => '사진';

  @override
  String get suppDose => '복용량';

  @override
  String get suppDoseHint => '5 g, 캡슐 2개…';

  @override
  String get suppRemind => '알려 주기';

  @override
  String mealPlanDefault(int n) {
    return '플랜 $n';
  }

  @override
  String get mealPlansTitle => '식단 플랜';

  @override
  String get mealPlanNew => '새 플랜';

  @override
  String fromPlan(String name) {
    return '$name에서';
  }

  @override
  String get logPlan => '기록';

  @override
  String get planFromDay => '이날 복사';

  @override
  String get planNewHint => '루틴처럼 하루를 계획하고, 한 끼를 탭 한 번으로 통째로 기록하세요.';

  @override
  String get planLogDay => '빈 식사 기록';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '음식 $n개 기록됨');
    return '$_temp0';
  }

  @override
  String get planNoPlan => '플랜 없음';

  @override
  String get planWeekHint => '요일을 탭해서 플랜을 지정하세요.';

  @override
  String get planDuplicate => '복제';

  @override
  String planDeleteTitle(String name) {
    return '$name을(를) 삭제할까요?';
  }

  @override
  String get planDeleteBody => '루틴은 그대로 남아요. 저장된 이 주만 삭제됩니다.';

  @override
  String get sectionBeta => '베타';

  @override
  String get nutritionBeta => '식단';

  @override
  String get nutritionBetaHint => '식사, 물, 보충제';

  @override
  String get nutritionAboutTitle => '식단 정보';

  @override
  String get nutritionAboutSub => '무엇인지, 그리고 절대 되지 않을 것.';

  @override
  String get nutritionAboutWhatTitle => '운동의 일부';

  @override
  String get nutritionAboutWhat =>
      '식사, 물, 단백질, 보충제를 운동 바로 옆에 기록하는 간단한 방법입니다. GymMane은 무엇보다 헬스 앱입니다. 식단은 모든 것을 한곳에 모으기 위한 것이지, 다이어트 앱을 대신하려는 것이 아닙니다.';

  @override
  String get nutritionAboutScanTitle => '스캐너는 앞으로도 없음';

  @override
  String get nutritionAboutScan =>
      '바코드를 찍으면 모든 정보가 자동으로 채워진다면 편하겠죠. 하지만 그러려면 인터넷과 거대한 온라인 음식 데이터베이스가 필요하고, 당신이 먹는 것이 남의 서버로 넘어갑니다. 그 데이터는 언제, 무엇을 먹는지, 몸을 어떻게 관리하는지 보여 주며, 광고에 쓰이거나 대기업의 손에 들어갈 수 있습니다. 그래서 스캐너는 없고, 앞으로도 없을 겁니다.';

  @override
  String get nutritionAboutLocalTitle => '모든 것은 휴대폰 안에';

  @override
  String get nutritionAboutLocal =>
      '앱에는 사진이 있는 음식이 500개 넘게 들어 있습니다. 직접 음식을 추가하고, 사진을 바꾸고, 값을 수정할 수 있습니다. GymMane의 다른 부분처럼 모든 것이 휴대폰에 남습니다.';

  @override
  String get nutritionAboutBetaTitle => '아직 베타';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      '부족한 것이 있다면 GitHub에 제안해 주세요. 다만 스캐너나 더 큰 음식 데이터베이스는 빼고요. 개인정보 문제 외에도 앱이 훨씬 무거워집니다. 식단이 필요 없나요? 설정에서 끄면 되고, 데이터는 그대로 남습니다.';

  @override
  String get nutritionAboutSuggest => '아이디어 제안';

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
  String get nutritionAboutOk => '알겠어요';

  @override
  String get planShare => '공유';

  @override
  String get planImport => '플랜 가져오기';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '플랜 $n개를 가져왔어요');
    return '$_temp0';
  }

  @override
  String get planImportNone => '이 파일에는 식단 플랜이 없어요.';

  @override
  String get planMoveUp => '위로 이동';

  @override
  String get planMoveDown => '아래로 이동';

  @override
  String get cutoutEdit => '누끼 다듬기';

  @override
  String get cutoutEditHint => '드래그해서 지우거나 되살리세요. 영역을 탭하면 통째로 지우거나 되살려요. 두 손가락으로 확대하세요.';

  @override
  String get cutoutErase => '지우기';

  @override
  String get cutoutRestore => '되살리기';

  @override
  String get cutoutReset => '자동으로 되돌리기';

  @override
  String get cutoutByHand => '직접 오려 내기';

  @override
  String notifSuppTitleFor(String names) {
    return '먹을 시간이에요: $names';
  }

  @override
  String get notifSuppTap => '먹고 나면 GymMane에서 체크하세요.';

  @override
  String get suppNoneToday => '오늘은 먹을 게 없어요.';

  @override
  String get suppOtherDays => '다른 날';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일마다', one: '매일');
    return '$_temp0';
  }

  @override
  String get suppDaily => '매일';

  @override
  String suppFromDate(String date) {
    return '$date부터';
  }

  @override
  String suppUntilDate(String date) {
    return '$date까지';
  }

  @override
  String get suppSomeDays => '특정 요일';

  @override
  String get suppEveryShort => 'X일마다';

  @override
  String get suppWhen => '언제';

  @override
  String get suppEveryLead => '간격';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '일마다');
    return '$_temp0';
  }

  @override
  String get suppStarts => '시작';

  @override
  String get suppEnds => '종료';

  @override
  String get suppTomorrow => '내일';

  @override
  String get suppPickDate => '날짜 선택';

  @override
  String get suppNever => '없음';

  @override
  String get suppOneWeek => '1주 후';

  @override
  String get suppOneMonth => '1개월 후';

  @override
  String get planPickHint => '이날의 플랜을 고르거나 새로 만드세요.';

  @override
  String planSetForDay(String day) {
    return '$day에 플랜을 지정했어요';
  }

  @override
  String get planSaved => '플랜을 저장했어요';

  @override
  String get planDiscardTitle => '변경 사항을 버릴까요?';

  @override
  String get planDiscardBody => '바꾼 내용은 저장되지 않아요.';

  @override
  String get planDiscard => '버리기';

  @override
  String get planEdit => '플랜 편집';

  @override
  String get planNameHint => '여름, 여행…';

  @override
  String get planDaysQuestion => '어느 요일에?';

  @override
  String get planDaysHint => '그날에는 식단에 표시되어 탭 한 번으로 기록할 수 있어요.';

  @override
  String get planDaysNone => '요일을 하나 이상 고르세요. 아니면 어디에도 표시되지 않아요.';

  @override
  String get planNothingToLog => '그 식사는 이미 기록됐어요';

  @override
  String get planSave => '플랜 저장';

  @override
  String get planToday => '오늘의 플랜';

  @override
  String get planLogRest => '나머지 기록';

  @override
  String get dishNew => '내 요리 만들기';

  @override
  String get dishNewHint => '재료와 양을 고르고 저장하면 탭 한 번으로 기록돼요.';

  @override
  String get dishEdit => '요리 편집';

  @override
  String get dishNameHint => '예: 엄마표 렌틸콩';

  @override
  String get dishIngredients => '재료';

  @override
  String get dishEmptyHint => '들어가는 재료를 평소 먹는 양으로 추가하세요.';

  @override
  String get dishSave => '요리 저장';

  @override
  String get dishNeedsName => '이름을 정해 주세요';

  @override
  String get dishNeedsItems => '재료를 하나 이상 추가하세요';

  @override
  String get suppHistory => '최근 14일';

  @override
  String suppTakenOf(int n, int total) {
    return '$total번 중 $n번 복용';
  }

  @override
  String get suppNoReminder => '알림 없음';

  @override
  String get suppMarkTaken => '먹었음으로 표시';

  @override
  String get suppUnmark => '표시 해제';

  @override
  String get suppEdit => '편집';

  @override
  String get mealMoveTo => '이동할 곳';

  @override
  String get mealClear => '식사 비우기';

  @override
  String get mealCleared => '식사를 비웠어요';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '음식 $count개를 옮겼어요');
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => '하루 전체 반복';

  @override
  String createFoodNamed(String name) {
    return '“$name” 만들기';
  }

  @override
  String get entryDay => '날짜';

  @override
  String get movedToDay => '이동됨';

  @override
  String get favFoodsHint => '음식의 ☆를 탭하세요';

  @override
  String get favFoodsEmpty => '음식의 별을 탭하면 여기에 두고 바로 꺼내 쓸 수 있어요.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '식사 $count개');
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => '식사의 ••• 메뉴에서 저장하거나 나만의 요리를 만드세요.';

  @override
  String get sugarLimitLabel => '당류 한도';

  @override
  String get sodiumLimitLabel => '나트륨 한도';

  @override
  String get waterOptions => '물 옵션';

  @override
  String get waterNone => '아직 기록한 물이 없어요.';

  @override
  String get waterDailyGoal => '하루 물';

  @override
  String get trackersScreen => '화면';

  @override
  String get vesselMotion => '움직이는 물과 셰이커';

  @override
  String get vesselMotionHint => '화면이 느리게 느껴지면 끄세요. 잔은 그대로 채워지고 움직임만 멈춰요.';

  @override
  String get planFixedWeek => '고정 주간';

  @override
  String get planRotation => '로테이션';

  @override
  String get rotationTitle => '로테이션';

  @override
  String get rotationHint => '요일과 상관없이 마지막 운동 다음 루틴이 차례예요.';

  @override
  String get rotationEmpty => '할 순서대로 루틴을 추가하세요: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '이번 바퀴에서 $total개 중 $done개 완료';
  }

  @override
  String get rotationNext => '다음';

  @override
  String get rotationAdd => '루틴 추가';

  @override
  String get rotationPickHint => '누른 순서대로 들어가요.';

  @override
  String get rotationSkip => '다음으로 건너뛰기';

  @override
  String get rotationRestart => '새 바퀴 시작';

  @override
  String get rotationMakeNext => '다음으로 지정';

  @override
  String get rotationRemove => '로테이션에서 빼기';

  @override
  String rotationPlace(int n, int total) {
    return '로테이션 $n/$total';
  }

  @override
  String get moveToDay => '다른 날로 옮기기';

  @override
  String get moveToDayHint => '이번만이에요. 주간 계획은 그대로예요.';

  @override
  String get movedToast => '운동을 옮겼어요';

  @override
  String get backToPlan => '주간 계획으로 되돌리기';

  @override
  String get tomorrow => '내일';

  @override
  String get untrainedTab => '미훈련';

  @override
  String get untrainedRecent => '최근';

  @override
  String get untrainedLong => '오래 전';

  @override
  String untrainedWaiting(String list) {
    return '가장 오래 쉰 곳: $list';
  }

  @override
  String get untrainedAllRecent => '이번 주에 모든 근육을 썼어요. 좋아요.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n일 전',
      one: '어제 운동함',
      zero: '오늘 운동함',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => '아직 안 했어요';

  @override
  String get layoutSetting => '운동 화면 보기';

  @override
  String get layoutCards => '카드';

  @override
  String get layoutList => '목록';

  @override
  String get layoutHint => '카드는 한 번에 한 운동씩 보여줘요. 목록은 운동 전체를 한 화면에 세트별로 보여줘요.';

  @override
  String get layoutRowHint => '한 운동씩 또는 전체를 목록으로';

  @override
  String get previousCol => '이전';

  @override
  String get usePrevious => '지난번 값 사용';

  @override
  String get skipShort => '건너뛰기';

  @override
  String get moveUp => '위로 이동';

  @override
  String get moveDown => '아래로 이동';

  @override
  String get widgetNutritionOff => '이 위젯을 쓰려면 설정 › 베타에서 식단을 켜세요.';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => '셰이크 고르기';

  @override
  String get heatRangeSetting => '활동 캘린더';

  @override
  String get heatRangeWeeks => '12주';

  @override
  String get heatRangeYear => '12개월';

  @override
  String get heatRangeHint => '12개월은 1년 전체를 보여줘요. 옆으로 밀면 첫 운동까지 거슬러 갈 수 있어요.';

  @override
  String get pdfPlan => '플랜을 PDF로';

  @override
  String get pdfPlanHint => '한 주와 모든 루틴을 담은 깔끔한 시트예요. 바로 인쇄하거나 보낼 수 있어요.';

  @override
  String get pdfExport => 'PDF로 내보내기';

  @override
  String get pdfFooter => '무료 · 오픈 소스 · 오프라인';

  @override
  String get shakeTag => '셰이크예요';

  @override
  String get shakeTagHint => '나의 셰이크에 표시돼요';

  @override
  String get shakeNone => '셰이크를 표시해 두면 여기에는 그것만 보여요.';

  @override
  String get shakeMarkLabel => '셰이크로 표시';

  @override
  String get shakeNew => '새 셰이크';

  @override
  String get shakeUntag => '셰이크 아님';

  @override
  String get pdfKicker => '운동 계획';

  @override
  String get pdfStatDays => '일 / 주';

  @override
  String get pdfStatMinutes => '분 / 회';

  @override
  String pdfMinutes(int n) {
    return '약 $n분';
  }

  @override
  String get workoutNotesTitle => '운동 메모';

  @override
  String get workoutNoteEvery => '매번';

  @override
  String get workoutNoteNext => '다음번';

  @override
  String get workoutNoteEveryHint => '이 운동을 할 때마다 보여요. 시트나 케이블 설정에 좋아요.';

  @override
  String get workoutNoteNextHint => '다음번에만 보이고 그 뒤엔 사라져요.';

  @override
  String workoutNoteFromLast(String date) {
    return '지난번 메모 · $date';
  }

  @override
  String get workoutNoteHint => '시트 2번, 케이블 19…';

  @override
  String get notePinWorkout => '운동 중에 보기';

  @override
  String get assistedSetting => '어시스트 머신';

  @override
  String get assistedSettingHint => '무게가 도와주니 적을수록 좋아요. 기록과 추천이 내려가요.';

  @override
  String get assistedRecordHint => '최소 보조';

  @override
  String get trainAgainLabel => '아직 운동 안 했나요? 다시 알림';

  @override
  String get trainAgainOff => '안 함';

  @override
  String trainAgainAfter(int n) {
    return '+$n시간';
  }

  @override
  String get trainAgainHint => '한 번만, 그날 운동을 기록하지 않았을 때만요.';

  @override
  String get notifTrainAgainBody => '오늘 운동할 시간이 아직 있어요.';

  @override
  String nextDeload(int n) {
    return '가볍게: $n회 연속 모든 반복 미달';
  }

  @override
  String get historyTitle => '기록';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '운동 $n회');
    return '$_temp0';
  }

  @override
  String get historyEmpty => '이번 달 운동이 없어요';

  @override
  String get historyEmptyHint => '옆으로 밀거나 화살표로 다른 달을 볼 수 있어요.';

  @override
  String historyMore(int n) {
    return '+$n개 더';
  }

  @override
  String get stopwatch => '스톱워치';

  @override
  String get proteinSource => '단백질 공급원';

  @override
  String get proteinMixedShort => '혼합';

  @override
  String get kcalActive => '활동';

  @override
  String get kcalEstimated => '추정';

  @override
  String get kcalYours => '내 값';

  @override
  String kcalTotalRest(String value) {
    return '휴식 중 소모 포함 총 $value';
  }

  @override
  String get inclineLabel => '경사';

  @override
  String get kcalUseOwn => '내 값 사용';

  @override
  String get kcalBackToEstimate => '추정치로 돌아가기';

  @override
  String get kcalNeedsData => '칼로리를 추정하려면 거리와 시간을 입력하세요';

  @override
  String get kcalHowEstimated => '거리, 시간, 경사, 체중으로 추정 (ACSM 공식).';

  @override
  String get kcalOwnTitle => '활동 칼로리';

  @override
  String get planMine => '내 플랜';

  @override
  String get planNew => '새 플랜';

  @override
  String get planSaveWeek => '이번 주 저장';

  @override
  String get planSaveWeekHint => '현재 주를 언제든 돌아갈 수 있는 플랜으로 저장';

  @override
  String get planEmptyWeek => '빈 주로 시작';

  @override
  String get planEmptyWeekHint => '현재 주는 플랜으로 저장됩니다';

  @override
  String get planName => '플랜 이름';

  @override
  String get planRename => '이름 바꾸기';

  @override
  String get planDelete => '플랜 삭제';

  @override
  String get plansHint => '주간 변경 사항은 선택한 플랜에 저장됩니다';

  @override
  String get progression => '점진적 과부하';

  @override
  String get progManual => '수동';

  @override
  String get progManualHint => '제안 없음: 무게는 직접 정해요.';

  @override
  String get progLinear => '선형';

  @override
  String get progLinearHint => '모든 반복을 채우면 무게가 올라가요.';

  @override
  String get progDouble => '더블 프로그레션';

  @override
  String get progDoubleHint => '범위 상단까지 반복을 늘리고, 그다음 무게를 올려요.';

  @override
  String get progVolume => '반복, 세트, 무게';

  @override
  String get progVolumeHint => '상단까지 반복, 그다음 세트 하나 추가, 그다음 무게 증가.';

  @override
  String get progAmrap => '마지막 세트는 한계까지';

  @override
  String get progAmrapHint => '마지막 세트: 할 수 있는 만큼. 목표의 두 배면 두 단계 올라가요.';

  @override
  String get progStep => '무게 증가폭';

  @override
  String get progRange => '반복 범위';

  @override
  String get progSets => '세트';

  @override
  String get progDeload => '가볍게: 실패';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n회 후', one: '1회 후');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => '감량 폭';

  @override
  String get progApply => '다음 운동에 채우기';

  @override
  String get progApplyHint => '끄면 제안으로만 보여요.';

  @override
  String get nextMoreReps => '같은 무게, 1회 더';

  @override
  String get nextAddSet => '세트 하나 더';

  @override
  String get nextAmrap => '마지막 세트: 할 수 있는 만큼';

  @override
  String fillDay(String amount) {
    return '하루 채우기 · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return '$kcal 남아요';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return '$kcal와 단백질 $grams g이 남아요';
  }

  @override
  String leftAfterOver(String kcal) {
    return '목표보다 $kcal 초과';
  }

  @override
  String perDayUnit(String unit) {
    return '하루 $unit';
  }

  @override
  String get byZone => '부위별';

  @override
  String get importAlreadyHave => '이미 있는 루틴이에요. 사본으로 다시 추가할 수 있어요.';

  @override
  String get importAsCopy => '사본으로 추가';

  @override
  String get routineExerciseNote => '루틴 메모';

  @override
  String get importRoutineNotes => '빠진 루틴 메모 추가';

  @override
  String get routineNotesAdded => '루틴 메모를 추가했어요';

  @override
  String get importOwned => '이미 있음';

  @override
  String get setDuplicated => '세트를 복제했어요';

  @override
  String get setTypeCluster => '클러스터';

  @override
  String get setTypeClusterInfo => '한 세트를 15~30초 쉬는 작은 블록으로 나눠요. 총 반복 수를 기록하세요.';

  @override
  String timesBodyweight(String value) {
    return '체중의 $value배';
  }

  @override
  String get archiveRoutine => '루틴 보관';

  @override
  String get routineArchived => '루틴을 보관했어요';

  @override
  String get archivedRoutines => '보관함';

  @override
  String get autoBackup => '자동 백업';

  @override
  String get autoBackupHint =>
      '모든 데이터를 ZIP으로 선택한 폴더에 저장해요. Nextcloud, Syncthing 같은 동기화 앱으로 그 폴더를 동기화하면 휴대폰 밖에도 사본을 둘 수 있어요.';

  @override
  String get autoBackupFolder => '폴더 선택';

  @override
  String get autoBackupNoFolder => '폴더 없음';

  @override
  String get autoBackupOff => '끔';

  @override
  String get autoBackupWorkout => '운동할 때마다';

  @override
  String get autoBackupDaily => '하루 한 번';

  @override
  String get autoBackupWeekly => '일주일에 한 번';

  @override
  String get autoBackupOnLeave => '앱을 나갈 때';

  @override
  String get autoBackupKeep => '보관할 개수';

  @override
  String get autoBackupNow => '지금 백업';

  @override
  String autoBackupLast(String when) {
    return '마지막 백업 $when';
  }

  @override
  String get autoBackupNever => '아직 백업이 없어요';

  @override
  String get autoBackupLost => '마지막 백업을 저장하지 못했어요. 폴더를 다시 선택하세요.';

  @override
  String get autoBackupSaved => '백업을 저장했어요';

  @override
  String get prepPortions => '나누기';

  @override
  String get rotationAddRest => '휴식일 추가';

  @override
  String get rotationRestHint => '다음 날 자동으로 넘어가요';

  @override
  String get rotationRestToday => '오늘';

  @override
  String get rotationSkipRest => '이 휴식일 건너뛰기';

  @override
  String rotationRestUpNext(String name) {
    return '다음: $name';
  }

  @override
  String get trainAnyway => '그래도 운동하기';

  @override
  String get healthTitle => '건강';

  @override
  String get healthSetting => '건강 데이터';

  @override
  String get healthSettingHint => 'Health Connect 데이터를 진행 상황에';

  @override
  String get healthPickTitle => '건강 데이터';

  @override
  String get healthPickHint =>
      'Health Connect에서 가져올 항목을 골라요. Android가 항목마다 한 번씩 물어봐요. 읽기만 하고 휴대폰 밖으로 나가지 않아요.';

  @override
  String get healthGroupHeart => '심장';

  @override
  String get healthGroupVitals => '활력 징후';

  @override
  String get healthGroupActivity => '활동';

  @override
  String get healthRestingHr => '안정 시 심박수';

  @override
  String get healthHeartRate => '평균 심박수';

  @override
  String get healthHrv => '심박 변이도';

  @override
  String get healthSpo2 => '혈중 산소';

  @override
  String get healthRespiration => '호흡수';

  @override
  String get healthBloodPressure => '혈압';

  @override
  String get healthTemperature => '체온';

  @override
  String get healthSleep => '수면';

  @override
  String get healthDistance => '거리';

  @override
  String get healthFloors => '오른 층수';

  @override
  String get healthElevation => '상승 고도';

  @override
  String get healthActiveKcal => '활동 칼로리';

  @override
  String get healthNoData => '아직 데이터가 없어요';

  @override
  String get healthReadFailed => '읽지 못했어요';

  @override
  String get healthAllow => '탭해서 허용';

  @override
  String get healthLast7 => '최근 7일';

  @override
  String get healthAvg30 => '30일 평균';

  @override
  String get healthLow => '최저';

  @override
  String get healthHigh => '최고';

  @override
  String get healthFrom => 'Health Connect에서 · 최근 30일';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => '회/분';

  @override
  String get weekTab => '이번 주';

  @override
  String get muscleSetsList => '근육별 세트';

  @override
  String get fatTrans => '트랜스';

  @override
  String get fatTypesHint => '선택 사항. 라벨에 없는 항목은 비워 두세요.';

  @override
  String get sessionPhotos => '운동 사진';

  @override
  String get sessionPhotosAdd => '사진 추가';

  @override
  String get sessionPhotosHint => '내 사진에도 저장돼요.';

  @override
  String get ladderTitle => '단계별 진행';

  @override
  String get ladderHint => '쉬운 단계부터 어려운 단계 순으로 정렬하세요. 두 번 연속 8회 3세트를 해내면(느린 동작은 5회) GymMane이 다음 단계를 제안해요.';

  @override
  String get ladderBuiltIn => '앱의 단계에서 시작해요. 단계를 추가, 삭제, 정렬하면 이 루틴만의 단계가 돼요.';

  @override
  String get ladderNone => '아직 없어요. 탭해서 만드세요.';

  @override
  String ladderStep(int n, int total) {
    return '$total단계 중 $n단계';
  }

  @override
  String get ladderAdd => '단계 추가';

  @override
  String get ladderInRoutine => '루틴에 있음';

  @override
  String get ladderClear => '앱 단계 사용';

  @override
  String get ladderPick => '단계 선택';

  @override
  String get periodWeek => '이번 주';

  @override
  String get periodMonth => '이번 달';

  @override
  String get periodYear => '올해';

  @override
  String get periodAll => '전체 기간';

  @override
  String get settingsSearch => '설정 검색';

  @override
  String get settingsNoResults => '그 이름의 설정이 없어요';

  @override
  String get settingsGroupApp => '내 앱';

  @override
  String get settingsGroupHome => '홈과 추가 기능';

  @override
  String get settingsGroupData => '데이터와 도움말';

  @override
  String get healthAllowAll => '모두 켜기';

  @override
  String get healthSeeAll => '모두 보기';

  @override
  String get healthPinTitle => '카드에 표시';

  @override
  String get healthPinHint => '진행 카드에 최대 3개까지 고르세요.';

  @override
  String get blurSetting => '흐림 효과';

  @override
  String get blurSettingHint => '폰이 느리면 끄기';

  @override
  String get lowEndTitle => '휴대폰 메모리가 부족해요';

  @override
  String get lowEndBody => '흐림을 끄면 훨씬 부드러워져요. 설정 → 일반에서 다시 켤 수 있어요.';

  @override
  String get lowEndOff => '흐림 끄기';

  @override
  String get lowEndKeep => '그대로 두기';

  @override
  String get momentsThisMonth => '이번 달';

  @override
  String get momentsDays => '사진이 있는 날';

  @override
  String get awardsPick => '프로필용으로 고르기';

  @override
  String get awardsPickHint => '프로필에 보이고 싶은 것을 탭하세요';

  @override
  String get gymPassPicture => '코드 사진 저장';

  @override
  String get gymPassPictureHint => '앱이 읽지 못하는 코드용: 사진을 최대 밝기로 보여 줘요';

  @override
  String get gymPassPictureFormat => '사진';

  @override
  String get gymPassUsePicture => '사진 저장';

  @override
  String get gymPassChangePicture => '사진 바꾸기';

  @override
  String get cropTitle => '코드 자르기';

  @override
  String get cropHint => '모서리를 끌어 코드만 남기세요';

  @override
  String get rotatePhoto => '회전';

  @override
  String get cardioNoSets => '유산소는 부위별 주간 세트에 포함되지 않아요';

  @override
  String get countsAsWater => '물로 계산';

  @override
  String get countsAsWaterHint => '물로 만든 셰이크용: 기록하면 물에도 더해져요';

  @override
  String get waterPerServing => '1회분당 물';

  @override
  String get estOneRm => '예상 1RM';

  @override
  String get newInWorkout => '이번 운동에 새로 추가';

  @override
  String newInWorkoutHint(String routine) {
    return '방금 한 세트 그대로 $routine에 추가해요. 나머지 루틴은 그대로예요.';
  }

  @override
  String get addedToRoutine => '추가됨';

  @override
  String get addShort => '추가';

  @override
  String get allTimeLifted => '총 들어 올린 무게';

  @override
  String get pctBodyweight => '체중 대비 %';

  @override
  String get ofBodyweight => '체중 대비';

  @override
  String get recoveryStateMid => '회복 중';

  @override
  String get recoveryStateReady => '준비됨';

  @override
  String recoveringIn(String time) {
    return '$time 후 회복 중';
  }

  @override
  String readyIn(String time) {
    return '$time 후 준비됨';
  }

  @override
  String get recoveryReadyNow => '다시 운동해도 돼요';

  @override
  String get restAfterThisSet => '이 세트 후 휴식';

  @override
  String restUsual(String time) {
    return '평소: $time';
  }

  @override
  String get restJustToday => '오늘 이 세트만';

  @override
  String get restUseUsual => '평소 휴식으로';

  @override
  String get restChange => '변경';

  @override
  String get noRestTimer => '타이머 없음';

  @override
  String get sessionMuscles => '이번 운동의 근육';

  @override
  String get sessionMusclesHint => '흐린 곳은 남은 것, 진한 곳은 끝난 것. 근육별 세트, 보조근은 절반으로 계산해요.';

  @override
  String get miniBodySetting => '루틴에 작은 근육 지도';

  @override
  String get miniBodySettingHint => '루틴별 근육';

  @override
  String get balanceTitle => '근력 균형';

  @override
  String get balanceWhy => '작동 방식';

  @override
  String get balanceGood => '기본 운동이 균형 잡혀 있어요';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift이(가) 뒤처져요: 약 $gap 부족';
  }

  @override
  String get balanceHint =>
      '최근 4개월의 예상 1RM을 고전적인 비율과 비교해요: 스쿼트 100%, 데드리프트 120%, 벤치 75%, 로우 52%, 오버헤드 프레스 45%. 다른 운동보다 크게 낮은 운동은 보통 약점이에요.';

  @override
  String get balanceEven => '균형';

  @override
  String get balanceBehindShort => '뒤처짐';

  @override
  String get balanceAheadShort => '앞섬';

  @override
  String get holdProgress => '시간으로 진행';

  @override
  String get holdProgressHint => '모든 세트를 버티면 초를 더해요';

  @override
  String holdProgressOn(int s) {
    return '모든 세트를 버틸 때마다 +$s초';
  }

  @override
  String get paceTitle => '주간 속도';

  @override
  String get paceOn => '순조로워요';

  @override
  String get paceTooFast => '정한 범위보다 빨라요';

  @override
  String get paceTooSlow => '정한 범위보다 느려요';

  @override
  String get paceWrongWay => '반대 방향이에요';

  @override
  String get paceDrifting => '유지하기엔 변동이 커요';

  @override
  String get paceSetAim => '눌러서 목표 정하기';

  @override
  String get paceBasis => '최근 3주 체중의 추세라 짠 저녁 한 끼에 속지 않아요.';

  @override
  String get paceAimTitle => '목표가 뭐예요?';

  @override
  String get paceAimHint => '카드가 주간 속도가 맞는지 알려 줘요';

  @override
  String get paceLose => '감량';

  @override
  String get paceHold => '유지';

  @override
  String get paceGain => '증량';

  @override
  String get paceAuto => '자동';

  @override
  String get paceLoseRange => '주당 체중의 0.5~1%';

  @override
  String get paceHoldRange => '주당 0.25% 이내';

  @override
  String get paceGainRange => '주당 체중의 0.25~0.5%';

  @override
  String get paceAutoHint => '목표 체중 기준';

  @override
  String get weekShort => '주';

  @override
  String get weightStack => '웨이트 스택';

  @override
  String get weightStackHint => '이 기구의 실제 무게예요. +와 −, 진행, 디로드는 이 값에만 맞춰요.';

  @override
  String get weightStackOff => '꺼짐: 일반 무게 단위';

  @override
  String get stackFrom => '부터';

  @override
  String get stackTo => '까지';

  @override
  String get stackEvery => '간격';

  @override
  String get stackFill => '스택 채우기';

  @override
  String get stackTapToFix => '이상한 무게를 고치거나 빼려면 누르세요.';

  @override
  String get stackAddWeight => '무게 추가';

  @override
  String get stackEditWeight => '핀의 무게';

  @override
  String get stackClear => '스택 삭제';

  @override
  String stackCount(int n) {
    return '$n단';
  }

  @override
  String get healthLinksTitle => '운동과 함께';

  @override
  String get healthLinkHeart => '시계의 심박수';

  @override
  String get healthLinkHeartHint => '어떤 시계로 기록했든 각 운동의 평균·최대 심박수';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => '다른 앱의 체중';

  @override
  String get healthLinkWeightHint => '체중계의 최근 30일 기록. 직접 입력한 값은 덮어쓰지 않아요.';

  @override
  String get healthLinkDenied => 'Health Connect가 권한을 주지 않았어요';

  @override
  String get healthOpenSettings => '열기';

  @override
  String hrMaxShort(int bpm) {
    return '최대 $bpm';
  }

  @override
  String get setNote => '이 세트 메모';

  @override
  String get setNoteHint => '그립, 통증, 효과 있던 팁…';

  @override
  String setNoteLast(String note) {
    return '지난번: $note';
  }

  @override
  String get lastTimeNotes => '지난번';

  @override
  String setNoteLine(int n, String note) {
    return '세트 $n · $note';
  }

  @override
  String get newMeasure => '새 측정';

  @override
  String get newMeasureHint => '기록하고 싶은 것: 손목, 안정 시 심박, 체수분…';

  @override
  String get measureKindLength => '길이';

  @override
  String get measureKindLengthHint => '다른 것처럼 cm 또는 인치';

  @override
  String get measureKindOther => '기타';

  @override
  String get measureKindOtherHint => '내 단위로';

  @override
  String get measureUnit => '단위';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => '손목, 안정 시 심박…';

  @override
  String get measureRename => '이름 바꾸기';

  @override
  String measureDeleteTitle(String name) {
    return '$name을(를) 삭제할까요?';
  }

  @override
  String get measureDeleteBody => '기록한 값도 모두 삭제돼요.';

  @override
  String get measureDelete => '이 측정 삭제';

  @override
  String get measureEvery => '측정 알림';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일 후', one: '내일', zero: '오늘');
    return '$_temp0';
  }

  @override
  String get measureDueNow => '측정할 때예요';

  @override
  String get notifMeasureChannel => '신체 측정';

  @override
  String get notifMeasureChannelWhy => '다시 측정할 때 알려 드려요.';

  @override
  String get notifMeasureTitle => '측정할 시간이에요';

  @override
  String notifMeasureBody(int n) {
    return '지난번 이후 $n일. 같은 부위, 같은 시간대에.';
  }

  @override
  String get healthLinkWrite => '운동 저장';

  @override
  String get healthLinkWriteHint => '끝낸 운동을 시간과 종류와 함께 Health Connect로 보내 다른 앱에서도 반영돼요. 최근 30일도 보내요.';

  @override
  String get healthWorkoutTitle => '운동';

  @override
  String get circuits => '타이머 서킷';

  @override
  String get circuitsHint => '시간에 맞춰 운동하고 쉬기, 라운드마다';

  @override
  String get newCircuit => '새 서킷';

  @override
  String get editCircuit => '서킷 편집';

  @override
  String get circuitDefaultName => '서킷';

  @override
  String get circuitNameHint => '이름(예: 코어 마무리)';

  @override
  String get circuitRounds => '라운드';

  @override
  String get circuitRoundRest => '라운드 사이 휴식';

  @override
  String get circuitWork => '운동';

  @override
  String get circuitRest => '휴식';

  @override
  String get circuitAdd => '운동 추가';

  @override
  String get circuitEmpty => '할 순서대로 운동을 추가하세요. 사이드 플랭크 좌우처럼 같은 운동을 두 번 넣어도 돼요.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(steps, locale: localeName, other: '운동 $steps개');
    String _temp1 = intl.Intl.pluralLogic(rounds, locale: localeName, other: '$rounds라운드');
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => '시작';

  @override
  String get circuitGetReady => '준비하세요';

  @override
  String circuitRoundOf(int n, int total) {
    return '라운드 $n/$total';
  }

  @override
  String circuitNext(String name) {
    return '다음: $name';
  }

  @override
  String get circuitFinishLine => '마지막이에요';

  @override
  String get circuitDone => '서킷 완료';

  @override
  String circuitDoneBody(String time) {
    return '$time · 기록에 저장됨';
  }

  @override
  String get circuitStopTitle => '서킷을 멈출까요?';

  @override
  String get circuitStopBody => '지금까지 한 건 기록에 저장돼요.';

  @override
  String get circuitStop => '멈추기';

  @override
  String get circuitKeepGoing => '계속하기';

  @override
  String circuitDeleteTitle(String name) {
    return '$name을(를) 삭제할까요?';
  }

  @override
  String get circuitDeleteBody => '이걸로 한 운동은 기록에 남아요.';

  @override
  String get circuitPickExercise => '운동 선택';

  @override
  String get circuitNoSteps => '운동을 하나 이상 추가하세요';

  @override
  String get circuitPrevious => '이전';

  @override
  String get circuitUpNext => '이제';

  @override
  String get foodGroupNew => '새 카테고리';

  @override
  String get foodGroupHint => '간편식, 냉동…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '음식 $n개', zero: '아직 음식이 없어요');
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '$name을(를) 삭제할까요?';
  }

  @override
  String get foodGroupDeleteBody => '음식은 남아요. 이 카테고리만 없어져요.';

  @override
  String onbHello(String name) {
    return '안녕하세요, $name';
  }

  @override
  String get onbPlaceHero => '할 수 있는 운동';

  @override
  String get settingsRests => '휴식';

  @override
  String get settingsDuring => '운동 중';

  @override
  String get settingsLook => '보기';

  @override
  String get importCardTitle => '운동 기록을 여기로 가져오세요';

  @override
  String get importCardBody => 'Hevy, Strong, FitNotes 등에서';

  @override
  String get checkInTitle => '컨디션은 어땠나요?';

  @override
  String get checkInSleep => '수면';

  @override
  String get checkInEnergy => '에너지';

  @override
  String get checkInSkip => '선택';

  @override
  String get checkInLevel1 => '최악';

  @override
  String get checkInLevel2 => '별로';

  @override
  String get checkInLevel3 => '보통';

  @override
  String get checkInLevel4 => '좋음';

  @override
  String get checkInLevel5 => '최고';

  @override
  String get checkInSetting => '수면과 에너지';

  @override
  String get checkInSettingHint => '운동이 끝나면 물어보기';

  @override
  String get readinessTitle => '수면과 에너지';

  @override
  String get readinessWaiting => '계속 운동을 평가해 보세요';

  @override
  String get readinessWaitingHint => '좋은 날과 나쁜 날이 며칠 쌓이면 무게에 어떤 영향을 주는지 보여요.';

  @override
  String readinessSleepLess(int n) {
    return '잠이 부족한 날엔 $n% 덜 들어요';
  }

  @override
  String readinessSleepMore(int n) {
    return '재밌게도 잠이 부족한 날엔 $n% 더 들어요';
  }

  @override
  String get readinessSleepNone => '수면은 무게에 거의 영향이 없어요';

  @override
  String readinessEnergyLess(int n) {
    return '에너지가 낮은 날엔 $n% 덜 들어요';
  }

  @override
  String readinessEnergyMore(int n) {
    return '에너지가 낮은 날에도 $n% 더 들어요';
  }

  @override
  String get readinessEnergyNone => '에너지는 무게에 거의 영향이 없어요';

  @override
  String get readinessHint => '추정 1RM을 이전 90일의 최고 기록과 비교해요.';

  @override
  String get readinessLast30 => '최근 30일 평균';

  @override
  String get kindSport => '스포츠';

  @override
  String get clearWorkouts => '운동 기록만 삭제';

  @override
  String get clearWorkoutsNone => '삭제할 운동이 없어요';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '운동 $n개를 삭제할까요?');
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      '기록, 최고 기록, 메달이 사라져요. 루틴, 운동, 사진, 측정, 영양, 설정은 남아요. 되돌리고 싶을 수도 있다면 먼저 백업을 내보내세요.';

  @override
  String get clearWorkoutsConfirm => '운동 삭제';

  @override
  String get clearWorkoutsDone => '운동을 삭제했어요';

  @override
  String get reportTitle => '리포트';

  @override
  String get reportHint => '날짜를 고르고 PDF나 CSV로 공유하세요';

  @override
  String get reportCustom => '기타';

  @override
  String get reportPickRange => '날짜 선택';

  @override
  String get reportEmpty => '이 기간에는 기록이 없어요.';

  @override
  String get reportKicker => '운동 리포트';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => '운동';

  @override
  String get reportPerWeek => '주당';

  @override
  String get reportHours => '시간';

  @override
  String get reportVsPrev => '비율은 바로 이전의 같은 일수와 비교해요.';

  @override
  String get reportRecords => '새 기록';

  @override
  String get reportLifts => '운동';

  @override
  String get reportSessionsCol => '일수';

  @override
  String get reportBestCol => '최고 1RM';

  @override
  String get reportChangeCol => '변화';

  @override
  String get reportBestHint => '최고 1RM은 세트에서 추정해요. 변화는 이 리포트에서 해당 운동의 첫날과 마지막 날을 비교해요.';

  @override
  String get reportMuscles => '근육별 세트';

  @override
  String get reportBody => '몸과 회복';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '영양 · $n일 평균');
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '새 기록 $n개');
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '운동 $n개');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '하루 $kcal, 단백질 $protein g · $days일 기록';
  }

  @override
  String get reportShareCsv => 'CSV 내보내기';

  @override
  String get reportChooseCsv => '공유할 CSV 파일을 고르세요.';

  @override
  String get reportWeighIns => '체중 기록';

  @override
  String get reportSessionDetails => '세션 상세';

  @override
  String get reportShareCsvBoth => 'CSV 내보내기 (운동과 영양)';

  @override
  String fastMinutes(int n) {
    return '$n분';
  }

  @override
  String fastHours(int n) {
    return '$n시간';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h시간 $m분';
  }

  @override
  String get fastTracker => '간헐적 단식';

  @override
  String fastTitle(int fast, int eat) {
    return '단식 $fast:$eat';
  }

  @override
  String get fastOptions => '단식 옵션';

  @override
  String get fastWindowOpen => '식사 시간이에요';

  @override
  String get fastLeft => '남음';

  @override
  String get fastDoneLabel => '목표 달성';

  @override
  String get fastIdle => '마지막 식사 후에 시작하세요';

  @override
  String fastLast(String time) {
    return '지난 단식: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n회 연속';
  }

  @override
  String fastReached(String time) {
    return '목표보다 $time 더';
  }

  @override
  String fastEndsAt(String time) {
    return '$time에 끝나요';
  }

  @override
  String fastSince(String time) {
    return '$time부터';
  }

  @override
  String get fastStartedAt => '단식을 언제 시작했나요?';

  @override
  String get fastStart => '단식 시작';

  @override
  String fastFromMeal(String time) {
    return '$time부터';
  }

  @override
  String get fastEnd => '단식 끝내기';

  @override
  String get fastCancel => '이 단식 취소';

  @override
  String get fastPlan => '단식 플랜';

  @override
  String get fastPlanHint => '단식 시간 : 식사 시간';

  @override
  String get fastThisWeek => '최근 7일';

  @override
  String get fastCount => '단식';

  @override
  String get fastReachedCount => '달성';

  @override
  String get fastAverage => '평균';

  @override
  String get fastHistory => '최근 단식';

  @override
  String get notifFastLiveChannel => '단식 중';

  @override
  String get notifFastLiveChannelWhy => '단식하는 동안 조용한 카운트다운.';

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
  String get notifFastChannel => '단식';

  @override
  String get notifFastChannelWhy => '단식이 끝나면 알려 줘요.';

  @override
  String get notifFastLiveTitle => '단식 중';

  @override
  String notifFastLiveBody(String time) {
    return '$time에 식사 시간이 시작돼요';
  }

  @override
  String get notifFastDoneTitle => '단식 완료';

  @override
  String notifFastDoneBody(int n) {
    return '$n시간. 이제 식사 시간이에요.';
  }

  @override
  String get newExerciseHint => '이름만 있으면 돼요. 나머지는 나중에 추가해도 돼요.';

  @override
  String get supportThanksTitle => '함께해 줘서 고마워요 🤍';

  @override
  String get supportThanksBody =>
      'GymMane은 앞으로도 계속 무료예요. 광고도, 숨겨진 것도 없어요.\n\n운동에 도움이 된다면 커피 한 잔 사 주시면 하루가 즐거워져요 ☕\n어렵다면 괜찮아요. GitHub 별 하나도 충분히 기뻐요 ⭐';

  @override
  String get perfSetting => '성능';

  @override
  String get perfSheetHint => 'GymMane이 휴대폰을 얼마나 쓰는지 정해요. 아래에서 하나씩 바꿀 수 있어요.';

  @override
  String get perfLite => '절약';

  @override
  String get perfLiteHint => '흐림 효과 없이, 움직임은 차분하게. 버거워하는 휴대폰용.';

  @override
  String get perfBalanced => '균형';

  @override
  String get perfBalancedHint => '배터리를 크게 쓰지 않는 흐림 효과와 애니메이션.';

  @override
  String get perfMax => '최대';

  @override
  String perfMaxHint(int hz) {
    return '더 섬세한 흐림 효과와 $hz Hz 화면. 고사양 휴대폰용.';
  }

  @override
  String get perfMaxHintNoHz => '어디서나 더 섬세한 흐림 효과. 고사양 휴대폰용.';

  @override
  String get perfCustom => '사용자 지정';

  @override
  String get perfTweak => '세부 조정';

  @override
  String get perfFine => '섬세한 흐림';

  @override
  String get perfFineHint => '패널 뒤 가장자리는 더 부드럽고 배경은 더 선명하게';

  @override
  String perfHz(int hz) {
    return '$hz Hz 화면';
  }

  @override
  String get perfHzHint => '배터리를 조금 더 쓰는 대신 모든 스크롤이 더 부드러워요';

  @override
  String get lowEndLiteBody => '절약 모드(흐림 효과 없음, 차분한 움직임)에서 더 부드럽게 돌아가요. 설정 → 일반 → 성능에서 바꿀 수 있어요.';

  @override
  String get lowEndLiteOn => '절약 켜기';

  @override
  String get dayOffHint => '연속 기록과 알림이 이날은 건드리지 않아요';

  @override
  String get dayOffTrained => '운동했는데 기록만 안 했어요';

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
  String get dayOffSick => '아픔';

  @override
  String get dayOffTravel => '여행';

  @override
  String get dayOffInjury => '부상';

  @override
  String get dayOffRest => '휴식';

  @override
  String get altsTitle => '대체 운동';

  @override
  String get altsHint => '기구를 다른 사람이 쓰고 있을 때';

  @override
  String altsPickHint(int count) {
    return '최대 $count개까지 고르세요. 기구가 사용 중이면 탭 한 번으로 바꿔요.';
  }

  @override
  String get placeDumbbells => '덤벨';

  @override
  String get dumbbellsHint => '덤벨 한 개의 무게. 여기서는 점진적 과부하와 + − 버튼이 이 값에만 맞춰져요.';

  @override
  String get dumbbellOther => '다른 무게';

  @override
  String get tuneTitle => '오늘의 볼륨';

  @override
  String get tuneHint => '근육별 느낌을 알려 주면 다음번 세트 수를 조정할게요.';

  @override
  String get tuneLess => '너무 적음';

  @override
  String get tuneRight => '적당함';

  @override
  String get tuneMore => '너무 많음';

  @override
  String tuneNext(String sets, String name) {
    return '다음번: $name $sets';
  }

  @override
  String get tuneSame => '다음번에도 그대로';

  @override
  String get tuneSetting => '근육별 세트 조정';

  @override
  String get tuneSettingHint => '루틴을 마친 뒤 근육별로 평가하면 세트가 조정돼요';

  @override
  String insightLoad(int pct) {
    return '평소 한 주보다 세트가 $pct % 많아요. 회복에 신경 쓰세요.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days일째 운동하지 않았어요.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return '당기기보다 밀기가 많아요: 4주 동안 $a세트 대 $b세트.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return '밀기보다 당기기가 많아요: 4주 동안 $a세트 대 $b세트.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: 지난달보다 $pct % 더 강해졌어요.';
  }

  @override
  String recapPull(String month) {
    return '계속 당겨서 $month 보기';
  }

  @override
  String get recapRelease => '놓으세요';

  @override
  String recapHi(String name) {
    return '안녕하세요, $name님';
  }

  @override
  String recapReady(String month) {
    return '$month에 한 운동을 볼까요?';
  }

  @override
  String get recapGo => '보기';

  @override
  String recapEmpty(String month) {
    return '$month에는 아직 운동이 없어요. 첫 운동이 모두 열어 줘요.';
  }

  @override
  String get recapClose => '닫기';

  @override
  String get recapShare => '공유';

  @override
  String get recapWorkoutsKicker => '이번 달 운동';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '회');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '서로 다른 $n일 동안', one: '하루 동안');
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => '바벨 아래에서 보낸 시간';

  @override
  String recapLongest(String time, String date) {
    return '가장 긴 세션: $date, $time';
  }

  @override
  String get recapVolumeKicker => '들어 올린 무게';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '자동차 $count대를 든 셈',
      one: '자동차 1대를 든 셈',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return '가장 많이: $name, $volume';
  }

  @override
  String get recapMuscleKicker => '이달의 근육';

  @override
  String get recapRecordsKicker => '새 기록';

  @override
  String recapNoRecords(int n) {
    return '이번엔 기록이 없지만 $n세트를 쌓았어요.';
  }

  @override
  String get recapHabitKicker => '나의 시간';

  @override
  String recapHabitStart(String time) {
    return '보통 $time에 시작해요';
  }

  @override
  String get recapShareKicker => '공유할 준비가 된 나의 한 달';

  @override
  String get recapTickWorkouts => '운동';

  @override
  String get recapTickTime => '시간';

  @override
  String get recapTickVolume => '무게';

  @override
  String get recapTickRecords => '기록';

  @override
  String recapAvg(int n) {
    return '운동당 평균 $n분';
  }

  @override
  String get recapLiftKicker => '이달의 운동';

  @override
  String get recapBest => '최고';

  @override
  String get recapTimes => '일수';

  @override
  String get recapDaysLabel => '일수';

  @override
  String get recapAvgLabel => '평균';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days일 동안 $workouts회';
  }

  @override
  String get recapFavLabel => '나의 요일';

  @override
  String get recapWatermark => '무료 운동 기록';

  @override
  String get recapTickSteps => '걸음';

  @override
  String get recapTickFood => '식단';

  @override
  String get recapCardioKicker => '유산소';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n번의 운동으로', one: '한 번의 운동으로');
    return '$_temp0 $minutes분';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '유산소 운동 $n회');
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return '자주 한 운동: $name';
  }

  @override
  String get recapStepsKicker => '걸은 걸음';

  @override
  String get recapStepsWord => '걸음';

  @override
  String recapStepsAvg(String value) {
    return '하루 평균 $value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return '최고의 날: $date, $value';
  }

  @override
  String get recapFoodKicker => '나의 접시';

  @override
  String get recapLiftRest => '그 뒤를 이어';

  @override
  String recapSameAs(String month) {
    return '$month와 같아요';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$month보다 $value 많아요';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$month보다 $value 적어요';
  }

  @override
  String get recapTickMedals => '메달';

  @override
  String get recapTickSleep => '수면';

  @override
  String get recapMedalsKicker => '획득한 메달';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '외 $n개');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => '잠잔 시간';

  @override
  String get recapSleepAvg => '하룻밤 평균';

  @override
  String recapSleepBest(String value, String date) {
    return '최고의 밤: $date, $value';
  }

  @override
  String get recapCardSummary => '요약';

  @override
  String get recapCardCalendar => '캘린더';

  @override
  String get recapCardLift => '운동';

  @override
  String get recapPeakKicker => '가장 힘들었던 세션';

  @override
  String get recapTickPeak => '세션';

  @override
  String get recapFreshKicker => '이번 달 처음';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '새 운동');
    return '$_temp0';
  }

  @override
  String get recapTickFresh => '새로움';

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
    return '$n일 연속, 최장 기록';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n회');
    return '1년 전: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return '이번 달 빠진 부위: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return '하루 단백질 · 목표 $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일 접시에');
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => '단백질 · g/일';

  @override
  String get recapFoodGoalDays => '목표 달성';

  @override
  String get recapFoodWaterLabel => '물/일';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => '이달의 음식';

  @override
  String get onbSpeedTitle => '부드럽게 돌아가게';

  @override
  String get onbSpeedWhy => '휴대폰이 힘들어하는 것 같아요. 이것들을 끄면 모든 게 더 부드러워져요. 직접 바꿔 보고 미리보기를 확인하세요.';

  @override
  String get onbSpeedMotion => '애니메이션';

  @override
  String get onbSpeedBlurHint => '패널과 바 뒤의 반투명 유리';

  @override
  String get onbSpeedMotionHint => '미끄러져 들어오는 화면과 패널';

  @override
  String get onbSpeedLater => '설정 › 일반 › 성능에서 언제든 바꿀 수 있어요.';

  @override
  String get notifSoundSetting => '알림 소리';

  @override
  String get notifSoundRowHint => '알림 종류별 소리';

  @override
  String get notifSoundHint => '알림 종류마다 소리를 고르세요. 휴대폰에서를 누르면 휴대폰 소리가 열리고, 대부분의 휴대폰에서는 거기에 내 노래도 추가할 수 있어요.';

  @override
  String get notifSoundTrain => '운동';

  @override
  String get notifSoundFood => '식사, 보충제, 단식';

  @override
  String get notifSoundOther => '사진과 신체 치수';

  @override
  String get notifSoundNormal => '기본';

  @override
  String get notifSoundPhone => '휴대폰에서';

  @override
  String get notifSoundSilent => '무음';

  @override
  String get notifSoundPhoneHint => '탭해서 들어 보세요. 바로 저장돼요.';

  @override
  String get notifSoundMore => '다른 파일…';

  @override
  String get notifSoundChange => '바꾸기';

  @override
  String get workoutNoteAdd => '고정 메모: 시트, 그립, 기구…';

  @override
  String get autoProgressSetting => '자동 점진적 과부하';

  @override
  String get autoProgressRowHint => '다음번에 제안하는 내용';

  @override
  String get autoProgressOff => '끔';

  @override
  String get autoProgressWeight => '무게 늘리기';

  @override
  String get autoProgressReps => '반복 늘리기';

  @override
  String get autoProgressHint =>
      '운동을 시작하면 GymMane이 운동마다 다음 단계를 채워 줘요. 반복 늘리기를 쓰면 세트마다 12회까지 한 번씩 늘리고, 그다음 무게를 올려 다시 8회부터 시작해요. 각 운동은 해당 페이지에서 따로 조정할 수 있어요.';

  @override
  String get noteFolders => '폴더';

  @override
  String get noteFolderNew => '새 폴더';

  @override
  String get noteFolderEdit => '폴더 편집';

  @override
  String get noteFolderName => '폴더 이름';

  @override
  String get noteFolderLabel => '폴더';

  @override
  String get noteFolderNone => '폴더 없음';

  @override
  String get noteFolderDelete => '폴더를 삭제할까요?';

  @override
  String get noteFolderDeleteBody => '메모는 남아요. 폴더에서 빠지기만 해요.';

  @override
  String get foodArchivedToast => '음식을 보관했어요';

  @override
  String get planArchivedToast => '플랜을 보관했어요';

  @override
  String get suppArchivedToast => '보충제를 보관했어요';

  @override
  String get voiceSetting => '운동 음성';

  @override
  String get voiceSettingHint => '휴대폰 음성으로 다음 세트를 알려 주고 휴식 끝을 카운트다운해요';

  @override
  String get voiceHello => '음성 켜짐';

  @override
  String voiceRest(String time) {
    return '휴식 $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return '다음: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight으로 $reps회';
  }

  @override
  String voiceReps(int reps) {
    return '$reps회';
  }

  @override
  String get voiceGo => '가 볼까요!';

  @override
  String get deloadSetting => '디로드 주간';

  @override
  String get deloadOff => '안 함';

  @override
  String deloadEvery(int weeks) {
    return '$weeks주마다';
  }

  @override
  String get deloadHint => '몇 주마다 회복을 위한 가벼운 주를 넣어요: 세트는 절반, 무게는 10 % 줄여서. 그 주는 점진적 과부하에 포함되지 않아요.';

  @override
  String get deloadRowHint => '몇 주마다 가벼운 한 주';

  @override
  String get deloadNow => '디로드 주간';

  @override
  String get deloadNowHint => '오늘은 세트 절반, 무게 10 % 감소';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks주 후',
      one: '다음 주',
      zero: '이번 주',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => '평소대로 운동';

  @override
  String get voiceSheetTitle => '음성은 이렇게 작동해요';

  @override
  String get voicePointRest => '세트를 체크하면 휴식 시간과 다음에 할 일을 알려 줘요.';

  @override
  String get voicePointCount => '휴식이 끝날 때 3, 2, 1을 세고 다시 불러 줘요.';

  @override
  String get voicePointPhone => '휴대폰 음성을 쓰고 음악 위에 재생돼요.';

  @override
  String get voiceTry => '음성 들어 보기';

  @override
  String get voiceNoEngine => '휴대폰에 켜진 음성 엔진이 없어요.';

  @override
  String get voiceNoLang => '사용 언어의 음성이 없어요. 휴대폰 음성 설정에서 내려받으세요.';

  @override
  String get voiceOpenSettings => '음성 설정';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count분');
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count초');
    return '$_temp0';
  }

  @override
  String get voiceAnd => '';

  @override
  String get repRecordsTitle => '반복 횟수별 최고 무게';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '캡슐');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '정');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '스쿱');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '방울');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '회분');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => '남은 양';

  @override
  String get suppLeftHint => '선택 사항';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일분 남음');
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일');
    return '$_temp0';
  }

  @override
  String get suppRanOut => '다 떨어짐';

  @override
  String get lightSession => '가벼운 세션';

  @override
  String get lightSessionHint => '기록과 통계에는 저장되지만 다음 목표는 바꾸지 않아요.';

  @override
  String get lightSessionNote => '점진적 과부하에 포함되지 않아요';

  @override
  String get lightSessionOff => '끄기';

  @override
  String get eachSideRepsHint => '왼쪽과 오른쪽 반복 횟수를 따로 기록하세요. 점진적 과부하는 약한 쪽을 따라가요.';

  @override
  String get repsLeftCol => '반복 왼';

  @override
  String get repsRightCol => '반복 오';

  @override
  String get repsLeftTitle => '왼쪽 반복';

  @override
  String get repsRightTitle => '오른쪽 반복';

  @override
  String sidesReps(int l, int r) {
    return '왼$l 오$r';
  }

  @override
  String get progSchemeTitle => '무게 증량 방식';

  @override
  String get groupMoveUp => '그룹을 위로';

  @override
  String get groupMoveDown => '그룹을 아래로';

  @override
  String get mealAiRow => 'AI에게 묻기';

  @override
  String get mealAiRowHint => '요청을 복사하고 답을 붙여 넣기';

  @override
  String get mealAiTitle => 'AI로 식사 짜기';

  @override
  String get mealAiSubtitle => '어떤 챗봇과도 쓸 수 있어요. 앱은 오프라인 그대로예요.';

  @override
  String get mealAiStepAsk => '묻기';

  @override
  String get mealAiStepPaste => '붙여 넣기';

  @override
  String get mealAiWholeDay => '하루 전체';

  @override
  String get mealAiTarget => '목표';

  @override
  String mealAiLeft(String kcal, int protein) {
    return '오늘 $kcal와 단백질 $protein g이 남았어요';
  }

  @override
  String get mealAiStyle => '내 취향';

  @override
  String get mealAiTagProtein => '고단백';

  @override
  String get mealAiTagVeggie => '채식';

  @override
  String get mealAiTagVegan => '비건';

  @override
  String get mealAiTagNoGluten => '글루텐 프리';

  @override
  String get mealAiTagNoLactose => '유당 프리';

  @override
  String get mealAiTagQuick => '빠르게';

  @override
  String get mealAiTagNoCook => '조리 없이';

  @override
  String get mealAiTagCheap => '알뜰하게';

  @override
  String get mealAiNotesHint => '집에 있는 것… 싫어하는 것… 알레르기…';

  @override
  String get mealAiOptions => '선택지';

  @override
  String get mealAiCopy => '요청 복사';

  @override
  String get mealAiCopied => '요청을 복사했어요';

  @override
  String get mealAiCopiedHint => 'AI에 붙여 넣고 답을 가지고 여기로 돌아오세요';

  @override
  String get mealAiShowText => '요청 보기';

  @override
  String get mealAiHideText => '요청 숨기기';

  @override
  String get mealAiPasteHint => 'AI의 답을 여기에 붙여 넣으세요';

  @override
  String get mealAiReview => '답 확인';

  @override
  String get mealAiUnreadable => '그 글에서 음식을 찾지 못했어요';

  @override
  String get mealAiUnreadableHint => '요청의 형식대로 JSON만, 코드 블록 하나에 담아 보내 달라고 AI에게 부탁하세요.';

  @override
  String get mealAiCopyFix => '그 문장 복사';

  @override
  String mealAiOption(int n) {
    return '선택지 $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return '$meal에 추가';
  }

  @override
  String get mealAiAddDay => '오늘에 추가';

  @override
  String get mealAiAddPick => '추가';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '음식 $n개를 추가했어요');
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => '레시피로 저장';

  @override
  String get mealAiSavePlan => '플랜으로 저장';

  @override
  String get mealAiRecipeSaved => '레시피를 저장했어요';

  @override
  String get mealAiPlanSaved => '플랜을 저장했어요';

  @override
  String get mealAiFlagEstimated => 'AI 추정치';

  @override
  String get mealAiFlagAdjusted => '영양소에 맞게 칼로리를 고쳤어요';

  @override
  String get mealAiFlagDoubtful => '수치가 맞지 않아요, 확인하세요';

  @override
  String get mealAiFlagNoValues => '영양 정보 없음';

  @override
  String get mealAiFlagNoAmount => '양이 없음';

  @override
  String get mealAiTruncated => '답이 잘린 것 같아요. 온전한 음식만 남겼어요.';

  @override
  String get mealAiAmount => '양';

  @override
  String mealAiTargetLine(String kcal) {
    return '목표 $kcal';
  }

  @override
  String get mealAiNothingChosen => '음식을 하나 이상 켜세요';

  @override
  String get cholesterolLabel => '콜레스테롤';

  @override
  String get mealAiFlagMatched => '저장한 음식과 같아요';

  @override
  String get mealAiNotSame => '같지 않아요';

  @override
  String get homeOrderRow => '섹션 순서';

  @override
  String get homeOrderHint => '길게 누르고 끌어서 홈의 순서를 바꾸세요.';

  @override
  String get homeOrderFolders => '바로가기';

  @override
  String get equipNew => '새로 만들기';

  @override
  String get equipNewTitle => '새 장비';

  @override
  String get equipNewHint => '예: 리프팅 벨트';

  @override
  String get homeOrderWeekdays => '주간 체크';

  @override
  String get repsMaxTitle => '반복 최대';

  @override
  String get repsRangeHint => '반복 횟수를 길게 눌러 8-12 같은 범위를 정하세요.';

  @override
  String get repsRangeClear => '범위 없애기';

  @override
  String get noteLinksLabel => '링크';

  @override
  String get noteLinkAdd => '링크 추가';

  @override
  String get noteLinkEdit => '링크 편집';

  @override
  String get noteLinkNameHint => '이름';

  @override
  String get noteLinkUrlHint => '웹 주소';

  @override
  String get noteLinkInvalid => '주소가 올바르지 않은 것 같아요';

  @override
  String get changeRest => '운동 사이 휴식';

  @override
  String get changeRestHint => '마지막 세트 후, 다음 운동 전';

  @override
  String get notifSuppTake => '먹었어요';

  @override
  String get sideRest => '좌우 사이 휴식';

  @override
  String get sideRestHint => '한쪽씩 하는 운동: 첫 ✓가 한쪽을 끝내요';

  @override
  String get gfxCompat => '호환 그래픽';

  @override
  String get gfxCompatHint => '글자가 깨져 보이는 휴대폰용. 흐림 효과는 그대로, 일부 효과만 단순해져요';

  @override
  String get gfxRestartTitle => 'GymMane을 다시 시작할까요?';

  @override
  String get gfxRestartBody => '화면 그리는 방식을 바꾸려고 닫았다가 다시 열어요. 저장한 건 하나도 사라지지 않아요.';

  @override
  String get gfxRestart => '다시 시작';

  @override
  String get webSynced => '다른 기기의 변경 사항으로 업데이트했어요';

  @override
  String get webSyncedPhone => '휴대폰의 변경 사항이 들어왔어요';

  @override
  String get webWelcomeBlurb => '모든 게 내 서버에 남아요. 계정도, 클라우드도, 결제도 없어요.';

  @override
  String get webOwnServer => '내 서버, 내 규칙';

  @override
  String get webOwnServerWhy => '계정도 제3자 클라우드도 없어요. 데이터는 직접 돌리는 곳에 있어요.';

  @override
  String get webServerSaved => '내 서버에 저장됨';

  @override
  String get webServerOffline => '서버에 연결할 수 없어요';

  @override
  String get webServerLocal => '이 브라우저에 저장됨';

  @override
  String get webServerTitle => '내 서버';

  @override
  String webPhoneLast(String date) {
    return '휴대폰에서 온 마지막 사본: $date';
  }

  @override
  String get webPhoneNone => '아직 휴대폰에서 온 사본이 없어요';

  @override
  String get webPhoneScan => '휴대폰에서 가져오기';

  @override
  String get webPhoneExport => '휴대폰으로 보내기';

  @override
  String get webPhoneExportDone => '공유 폴더에 두었어요. 동기화할 때 휴대폰이 가져가요';

  @override
  String get webPhoneImported => '휴대폰의 변경 사항이 들어왔어요';

  @override
  String get webPhoneNothing => '휴대폰에서 새로 온 게 없어요';

  @override
  String get webPhoneHow =>
      '휴대폰에서 Syncthing으로 동기화하는 폴더에 자동 백업을 켜세요. 서버와 휴대폰이 서로의 변경 사항을 알아서 가져가고, 합칠 때 아무것도 지우지 않아요.';

  @override
  String get webPhoneGuide => '설정 방법';

  @override
  String get webSignOut => '로그아웃';

  @override
  String get wearSyncTitle => '휴대폰';

  @override
  String get wearSyncNever => '아직 동기화하지 않음';

  @override
  String wearSyncLast(String when) {
    return '$when 동기화됨';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '운동 $n개가 휴대폰으로 보내기를 기다리는 중');
    return '$_temp0';
  }

  @override
  String get wearSyncNow => '지금 동기화';

  @override
  String get wearSyncHow => '휴대폰에서 설정 › Wear OS 워치를 켜고 두 기기에서 GymMane을 여세요.';

  @override
  String get routinesOrder => '루틴 순서 바꾸기';

  @override
  String get routinesOrderHint => '끌어서 표시 순서를 바꾸세요.';

  @override
  String get webPhoneOff => '이 서버에서는 휴대폰 동기화가 꺼져 있어요';

  @override
  String get toolGroupBody => '신체';

  @override
  String get toolNameProtein => '단백질';

  @override
  String get toolTitleProtein => '하루 단백질';

  @override
  String get toolDescProtein => '하루 단백질 섭취량';

  @override
  String get toolHintProtein => '하루 그램 수, 식사에 나눠서';

  @override
  String get proteinGoalLabel => '목표';

  @override
  String get proteinExplain =>
      '운동하는 사람에 대해 대부분의 연구가 동의하는 범위를 기준으로 해요. 체중을 줄일 때는 근육을 지키려고 더 많이. 넘겨도 안전하지만 더 얻는 건 적어요.';

  @override
  String get toolNameWater => '물';

  @override
  String get toolTitleWater => '하루 물';

  @override
  String get toolDescWater => '하루에 마실 양';

  @override
  String get toolHintWater => '하루 리터 수, 음식 포함';

  @override
  String get waterTrainingLabel => '하루 운동 시간';

  @override
  String get waterExplain => '체중 1 kg당 약 35 ml, 여기에 운동 1분마다 조금씩 더. 더운 날엔 더 마시세요.';

  @override
  String get autoBackupSync => '지금 동기화';

  @override
  String get autoBackupMerged => '다른 기기의 변경 사항이 들어왔어요';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => '공유 폴더';

  @override
  String get webPhoneFolderHow => '서버를 설치할 때 정해져요. 바꾸려면 서버의 .env 파일에 GYMMANE_SYNC를 지정하고 다시 시작하세요.';

  @override
  String get webPhoneOffHow => '켜려면 서버의 .env 파일에서 GYMMANE_SYNC=off를 지우고 다시 시작하세요.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '휴대폰 $n대 동기화됨',
      zero: '아직 동기화한 휴대폰이 없어요',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return '폴더를 읽지 못했어요: $error';
  }

  @override
  String get duplicateExercise => '복제';

  @override
  String exerciseCopyName(String name) {
    return '$name (사본)';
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
  String get keepCounting => '계속 세기';

  @override
  String get keepCountingHint => '정한 시간에 알리고 멈출 때까지 계속됩니다';

  @override
  String get holdOvertime => '추가 시간';

  @override
  String get pairSetting => '덤벨 한 쌍';

  @override
  String get pairSettingHint => '하나의 무게만 기록하세요. 볼륨은 둘 다 셉니다.';

  @override
  String get helpCommon => '자주 묻는 질문';

  @override
  String get helpQuestions => '질문';

  @override
  String get helpNoResults => '일치하는 항목이 없어요. 다른 단어로 찾아보세요';

  @override
  String get helpLbQ => '한 운동만 lb로 쓸 수 있나요?';

  @override
  String helpLbA(String option) {
    return '네. 운동 중에 해당 운동의 ⋯ 메뉴를 열고 “$option”을 고르세요.';
  }

  @override
  String get helpSupersetQ => '슈퍼세트는 어떻게 만드나요?';

  @override
  String get helpSupersetA => '루틴 편집에서 두 운동 사이의 연결을 탭해 이어 주세요.';

  @override
  String get helpRangeQ => '8-12처럼 반복 범위를 정하려면?';

  @override
  String get helpRangeA => '루틴 편집에서 반복 횟수를 길게 누르세요.';

  @override
  String get helpRestQ => '운동마다 휴식 시간을 따로 둘 수 있나요?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return '네: 운동 열기 › $settings › $rest. 기본 휴식은 설정 › $section에 있어요.';
  }

  @override
  String get helpSidesQ => '왼쪽과 오른쪽을 따로 기록하려면?';

  @override
  String helpSidesA(String settings, String sides) {
    return '운동 열기 › $settings › $sides.';
  }

  @override
  String get helpPairQ => '덤벨은 하나만 기록하나요, 둘 다 기록하나요?';

  @override
  String helpPairA(String pair) {
    return '하나만요. 운동 설정에서 “$pair”을 켜면 볼륨은 둘 다 셉니다.';
  }

  @override
  String get helpKeepQ => '시간 세트가 시간을 넘겨 계속될 수 있나요?';

  @override
  String helpKeepA(String keep) {
    return '네: 운동 설정에서 “$keep”를 켜세요. 정한 시간에 알리고 멈출 때까지 계속 셉니다.';
  }

  @override
  String get helpDayOffQ => '휴식일, 아픈 날, 여행일은 어떻게 표시하나요?';

  @override
  String get helpDayOffA => '홈에서 이번 주의 그 날을 길게 누르세요. 연속 기록과 알림은 그 날을 건드리지 않아요.';

  @override
  String get helpImportQ => 'Hevy, Strong 같은 다른 앱의 운동을 가져올 수 있나요?';

  @override
  String helpImportA(String section, String row) {
    return '네: 설정 › $section › $row. FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur, Lyfta도 읽어요.';
  }

  @override
  String get helpPhoneQ => '새 휴대폰으로 데이터를 옮기려면?';

  @override
  String helpPhoneA(String section, String import) {
    return '설정 › $section에서 사본을 내보내고 새 휴대폰에서 “$import”로 여세요.';
  }

  @override
  String get helpSlowQ => '휴대폰에서 앱이 느려요';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return '설정 › $section › $perf › $lite. 가장 무거운 흐림 효과를 끕니다.';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or turn on Settings › $section › $row so only your weekly goal counts.';
  }

  @override
  String get helpPlatesQ => '바에 원판을 몇 개 끼우나요?';

  @override
  String helpPlatesA(String tool, String places) {
    return '도구의 “$tool”을 쓰세요. 헬스장의 원판과 바는 “$places”에서 정해요.';
  }

  @override
  String get helpRaceQ => '지난 운동과 비교하려면?';

  @override
  String helpRaceA(String race) {
    return '운동 중에 위쪽 알약 모양을 탭하세요: “$race”.';
  }

  @override
  String get helpFastQ => '단식 종료를 깜빡했어요';

  @override
  String helpFastA(String adjust) {
    return '종료한 뒤 알림의 “$adjust”을 탭하거나, 단식 시트에서 그 단식을 탭해 시간을 바꾸세요.';
  }

  @override
  String get helpGo => '보여 줘';

  @override
  String get helpHomeOrderQ => '홈 순서를 바꿀 수 있나요?';

  @override
  String helpHomeOrderA(String section, String row) {
    return '네: 설정 › $section › “$row”. 섹션을 길게 눌러 끌거나 안 쓰는 섹션을 끄세요.';
  }

  @override
  String get helpCustomQ => '나만의 운동을 만들 수 있나요?';

  @override
  String helpCustomA(String button) {
    return '네: 운동에서 “$button”을 탭하세요. 이름, 근육, 장비를 고르면 다른 운동처럼 작동해요.';
  }

  @override
  String get helpWarmupQ => '앱이 워밍업 세트를 추가해 줄 수 있나요?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return '네: 운동 열기 › $settings › “$warm”. 직접 계산하려면 도구의 “$tool”을 쓰세요.';
  }

  @override
  String get helpPassQ => '헬스장 회원 카드를 앱에 넣을 수 있나요?';

  @override
  String helpPassA(String row, String section) {
    return '네: 설정 › $section의 “$row”. 입구에서 찍을 바코드나 QR 코드를 보여 줘요.';
  }

  @override
  String get helpStepsQ => '걸음 수가 왜 안 보이나요?';

  @override
  String helpStepsA(String row, String section) {
    return '걸음 수는 Android 14 이상에 들어 있는 Health Connect에서 읽어요. 더 오래된 휴대폰에는 없어요. 있다면 설정 › $section에서 “$row”을 켜세요.';
  }

  @override
  String get helpNfcQ => '휴대폰을 대서 운동을 시작할 수 있나요?';

  @override
  String helpNfcA(String row, String section) {
    return '네, NFC 스티커로요: 설정 › $section의 “$row”. 헬스장에 붙여 두면 대기만 해도 오늘 운동이 열려요.';
  }

  @override
  String get helpCleanQ => '영양 화면을 더 깔끔하게 하려면?';

  @override
  String helpCleanA(String button) {
    return '영양에서 위쪽 슬라이더 버튼(“$button”)을 탭하고 기록하지 않는 항목을 끄세요.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return '$muscles도 운동';
  }

  @override
  String get wearSyncAllow => '블루투스 허용';

  @override
  String get wearSyncSearching => '휴대폰을 찾는 중…';

  @override
  String get wearSyncNotFound => '휴대폰을 찾을 수 없음';

  @override
  String get wearSyncBluetoothOff => '블루투스가 꺼져 있음';

  @override
  String get watchRow => 'Wear OS 워치';

  @override
  String get watchTitle => 'Wear OS 워치';

  @override
  String get watchSubtitle => '루틴은 손목에, 운동 기록은 다시 휴대폰으로';

  @override
  String get watchPoint1 => '워치에 GymMane 설치';

  @override
  String get watchPoint1Body => '휴대폰과 같은 앱이에요. 탭해서 설치 안내를 보세요.';

  @override
  String get watchPoint2 => '두 기기에서 GymMane 열기';

  @override
  String get watchPoint2Body => '휴대폰과 워치를 이미 잇는 블루투스로 알아서 동기화돼요. 인터넷은 필요 없어요.';

  @override
  String get watchPoint3 => '워치로 운동하기';

  @override
  String get watchPoint3Body => '워치에서 한 운동은 다음에 둘 다 열려 있을 때 휴대폰으로 와요.';

  @override
  String get watchUse => '워치와 동기화';

  @override
  String get watchUseHint => '워치가 있을 때만. 블루투스 권한을 요청해요';

  @override
  String get watchTurnOnBluetooth => '블루투스 켜기';

  @override
  String get watchSyncNow => '지금 동기화';

  @override
  String get watchSearching => '워치를 찾는 중…';

  @override
  String get watchSearchingHint => '아직이라면 워치에서 GymMane을 여세요.';

  @override
  String get watchBluetoothOff => '블루투스가 꺼져 있어요.';

  @override
  String get watchNotFound => '워치를 찾을 수 없어요. 워치에서 GymMane을 열고 다시 시도하세요.';

  @override
  String get watchNever => '아직 동기화하지 않았어요.';

  @override
  String watchLast(String when) {
    return '$when 동기화됨.';
  }

  @override
  String watchLastWith(String name, String when) {
    return '$name와 $when 동기화됨.';
  }

  @override
  String get watchTip => '베타: 아직 모든 워치에서 시험하지 않았어요. 안 되면 GitHub에 알려 주세요.';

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
  String get qsRow => '빠른 설정 타일';

  @override
  String get qsRowHint => '오늘의 운동이나 헬스장 회원증을 위쪽 패널에서';

  @override
  String get qsTitle => '빠른 설정 타일';

  @override
  String get qsSubtitle => '빠른 설정을 내리면 앱을 찾지 않고 한 번에 들어갈 수 있어요';

  @override
  String get qsToday => '오늘의 운동';

  @override
  String get qsTodayHint => 'NFC 스티커처럼 오늘 예정된 운동을 엽니다';

  @override
  String get qsPass => '헬스장 회원증';

  @override
  String qsPassHint(String name) {
    return '입구에서 찍을 수 있게 $name을(를) 엽니다';
  }

  @override
  String get qsPassNone => '먼저 헬스장 회원증을 추가하세요';

  @override
  String get qsRest => '휴식일';

  @override
  String get qsAdd => '추가';

  @override
  String get qsAdded => '추가됨';

  @override
  String get qsManual => '빠른 설정을 내리고 연필을 탭한 뒤 GymMane 타일을 내 타일로 끌어오세요.';

  @override
  String get qsPassUse => '빠른 설정에서 열기';

  @override
  String get qsPassUseHint => '빠른 설정 타일이 이 회원증을 엽니다';

  @override
  String get measureAbdomen => '복부';

  @override
  String get bfNeckBelow => '목 (울대뼈 아래)';

  @override
  String get bfAbdomen => '복부 (배꼽 높이)';

  @override
  String get bfWaistNarrow => '허리 (가장 가는 곳)';

  @override
  String get bfHipWide => '엉덩이 (가장 넓은 곳)';

  @override
  String get measureBp => '혈압';

  @override
  String get measureLeft => '왼쪽';

  @override
  String get measureRight => '오른쪽';

  @override
  String get measureLeftShort => '왼';

  @override
  String get measureRightShort => '오';

  @override
  String get measureOneValue => '값 하나';

  @override
  String get measureNoteHint => '메모 (선택)';

  @override
  String get bpHigh => '수축기';

  @override
  String get bpLow => '이완기';

  @override
  String get bpPulse => '맥박';

  @override
  String get bpPulseAdd => '+ 맥박';

  @override
  String get autoHold => '시간 세트 이어가기';

  @override
  String get autoHoldHint => '휴식이 끝나면 다음 시간 세트가 자동으로 시작돼요';

  @override
  String get recoveryTitle => '회복';

  @override
  String get recoverySettingHint => '사우나, 냉수, 호흡을 근력 운동과 따로 기록';

  @override
  String get recoveryKindSauna => '사우나';

  @override
  String get recoveryKindCold => '냉수욕';

  @override
  String get recoveryKindContrast => '냉온욕';

  @override
  String get recoveryKindBreath => '호흡';

  @override
  String get recoveryDescSauna => '시간, 온도, 라운드';

  @override
  String get recoveryDescCold => '얼음물 목욕 또는 찬물 샤워';

  @override
  String get recoveryDescContrast => '뜨겁고 차갑게, 라운드마다';

  @override
  String get recoveryDescBreath => '안내에 따라, 모든 걸 천천히';

  @override
  String get recoveryThisWeek => '이번 주';

  @override
  String get recoveryHeat => '온';

  @override
  String get recoveryCold => '냉';

  @override
  String get recoveryLog => '기록';

  @override
  String get recoveryRecent => '최근';

  @override
  String get recoveryEmpty => '아직 없어요. 사우나, 냉수욕이나 몇 분의 호흡을 기록해 보세요. 운동 기록과는 따로 저장돼요.';

  @override
  String get recoveryMinutes => '분';

  @override
  String get recoveryTemp => '온도';

  @override
  String get recoveryRounds => '라운드';

  @override
  String get recoveryAdd => '추가';

  @override
  String get recoveryNoteHint => '어땠나요? (선택)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => '시간 재기';

  @override
  String get recoveryTimerStop => '정지';

  @override
  String get recoveryDeleteTitle => '이 기록을 삭제할까요?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n라운드', one: '1라운드');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '이번 주 $min분';
  }

  @override
  String get breathIn => '들이쉬기';

  @override
  String get breathHold => '참기';

  @override
  String get breathOut => '내쉬기';

  @override
  String get breathRest => '쉬기';

  @override
  String get breathBox => '박스';

  @override
  String get breathRelax => '이완';

  @override
  String get breathEven => '균등';

  @override
  String get breathStart => '시작';

  @override
  String get breathAgain => '다시';

  @override
  String get breathDone => '완료';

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
  String get recoveryGoal => '목표';

  @override
  String get recoveryRest => '휴식';

  @override
  String get recoveryStart => '타이머 시작';

  @override
  String get recoveryJustLog => '타이머 없이 기록';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return '$total 중 $n라운드';
  }

  @override
  String get recoveryPause => '일시정지';

  @override
  String get recoveryResume => '계속';

  @override
  String get recoveryNext => '다음';

  @override
  String get recoveryFinish => '마치기';

  @override
  String get recoveryOvertime => '추가 시간';

  @override
  String get recoveryFeel => '어땠나요?';

  @override
  String get recoveryFeelLow => '나빠짐';

  @override
  String get recoveryFeelHigh => '좋아짐';

  @override
  String get recoveryGoalHeat => '온 목표 (주당 분)';

  @override
  String get recoveryGoalCold => '냉 목표 (주당 분)';

  @override
  String recoveryOfGoal(int min) {
    return '이번 주 목표 $min분 중';
  }

  @override
  String recoveryBestCold(String time) {
    return '가장 긴 냉수: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return '가장 긴 참기: $time';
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
  String get recoveryMobility => '가동성과 스트레칭';

  @override
  String get recoveryMobilityHint => '라이브러리에서 스트레칭 열기';

  @override
  String get recoveryTipTitle => '시작하기 전에';

  @override
  String get recoveryTipBody => '물을 마시고, 어지러우면 나오고, 강한 냉수는 절대 혼자 하지 마세요. 심장이나 혈압 질환이 있다면 먼저 의사와 상담하세요.';

  @override
  String get recoveryTipOk => '알겠어요';

  @override
  String get breathRetention => '숨 참기';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '깊은 호흡 $breaths번 후 내쉬고 편안한 만큼 참아요. $rounds라운드.';
  }

  @override
  String get breathRetentionSafe => '앉거나 누워서 하고, 물속이나 운전 중에는 절대 하지 마세요.';

  @override
  String get breathFast => '깊게 호흡';

  @override
  String get breathHoldOut => '내쉬고 참기';

  @override
  String get breathRelease => '호흡하기';

  @override
  String get breathRecover => '들이쉬고 참기';

  @override
  String get bodyLoadSetting => '체중 포함하기';

  @override
  String get bodyLoadSettingHint => '볼륨은 그날 체중에 추가 무게를 더해 계산해요(보조 운동은 보조만큼 뺌). 기록은 계속 추가 무게로 판단해요.';

  @override
  String get lengthUnitsLabel => '신체 치수';

  @override
  String get workoutFullView => '전체 보기';

  @override
  String routineRepeatTag(int n, int total) {
    return '$total 중 블록 $n';
  }

  @override
  String get routineAddAgain => '다시 추가';

  @override
  String get routineAddAgainHint => '이 운동 후반에 자체 세트로 한 번 더';

  @override
  String get routineAddedAgain => '끝에 다시 추가했어요';

  @override
  String get routineAddedAgainHint => '하는 위치로 끌어다 놓으세요';

  @override
  String get restGlowSetting => '휴식 종료 빛';

  @override
  String get restGlowHint => '휴식이 끝나면 화면 가장자리가 빛나서 소리를 못 들어도 알 수 있어요';

  @override
  String bodyweightRatio(String x) {
    return '예상 1RM은 체중의 $x×예요';
  }

  @override
  String get healthAddReading => '측정값 추가';

  @override
  String get healthFromYours => 'Health Connect와 직접 입력한 측정값 · 최근 30일';

  @override
  String get reportKindSummary => '요약';

  @override
  String get reportKindSummaryHint => '기간을 한눈에: 합계, 기록, 평균';

  @override
  String get reportKindTraining => '운동';

  @override
  String get reportKindTrainingHint => '코치용: 세트, RPE, 메모가 담긴 모든 운동';

  @override
  String get reportKindNutrition => '영양';

  @override
  String get reportKindNutritionHint => '영양사용: 목표, 일일 합계, 모든 식사';

  @override
  String get reportKindFull => '전체';

  @override
  String get reportKindFullHint => '운동, 영양, 신체, 건강을 날짜별로';

  @override
  String get reportKindFullNoFoodHint => '운동, 신체, 건강을 날짜별로';

  @override
  String get reportKickerTraining => '상세 운동 보고서';

  @override
  String get reportKickerNutrition => '영양 보고서';

  @override
  String get reportKickerFull => '전체 보고서';

  @override
  String get reportWorkoutLog => '운동 기록';

  @override
  String get reportFoodLog => '식단 기록';

  @override
  String get reportDayByDay => '날짜별';

  @override
  String get reportGoalsLabel => '일일 목표';

  @override
  String get reportGoalsRest => '휴식일 목표';

  @override
  String get reportKcalOnTarget => '칼로리 목표의 10 % 이내인 날';

  @override
  String get reportProteinMet => '단백질 목표를 채운 날';

  @override
  String get reportDailyTotals => '일일 합계';

  @override
  String get reportDateCol => '날짜';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '측정 $n회', one: '측정 1회');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => '건강 · 일일 평균';

  @override
  String get reportBodyHealth => '신체와 건강';

  @override
  String get reportCopyMarkdown => 'Markdown으로 복사';

  @override
  String reportDetailCap(int n) {
    return '상세 보고서는 최대 $n일까지이며, 선택한 마지막 날에 끝나요.';
  }

  @override
  String get nutritionCopyDay => '하루 복사';

  @override
  String get nutritionCopyFood => '음식만';

  @override
  String get nutritionCopyFoodHint => '식사, 음식, 칼로리, 매크로';

  @override
  String get nutritionCopyAll => '하루 전체';

  @override
  String get nutritionCopyAllHint => '운동, 체중, 건강 데이터도 함께';

  @override
  String get routineGroupHint => '그룹은 루틴을 정리하는 폴더예요. 운동은 루틴에 그대로 있어요.';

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
  String get trendFullView => '전체 보기';

  @override
  String get trendTop => '가장 무거운 세트';

  @override
  String get trendTopAssisted => '가장 적은 보조';

  @override
  String get trendReps => '최다 반복';

  @override
  String get trendVolume => '볼륨';

  @override
  String get trendTotalReps => '총 반복';

  @override
  String get trendSlope => '추세';

  @override
  String get trendFlat => '유지';

  @override
  String trendUpMonth(String v) {
    return '한 달에 약 $v 증가';
  }

  @override
  String trendDownMonth(String v) {
    return '한 달에 약 $v 감소';
  }

  @override
  String trendUpWeek(String v) {
    return '한 주에 약 $v 증가';
  }

  @override
  String trendDownWeek(String v) {
    return '한 주에 약 $v 감소';
  }

  @override
  String get trendFlatLine => '이 기간 동안 유지';

  @override
  String trendPerMonth(String v) {
    return '$v/월';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/주';
  }

  @override
  String get trendLineHint => '점선이 추세예요. 차트를 문질러 날짜별로 확인하세요.';

  @override
  String get trendNeedMore => '추세를 보려면 이 기간에 몇 번 더 기록하세요.';

  @override
  String get muscleGoalsHint => '근육별로 원하는 고강도 세트 수예요. 전체 수준을 고른 뒤 근육마다 조정하세요.';

  @override
  String get muscleGoalsAll => '모든 근육';

  @override
  String get muscleLevelKeep => '유지';

  @override
  String get muscleLevelLight => '가볍게';

  @override
  String get muscleLevelStandard => '표준';

  @override
  String get muscleLevelHigh => '많이';

  @override
  String get muscleLevelMax => '아주 많이';

  @override
  String get muscleGoalsWeek => '주당';

  @override
  String get muscleGoalsMonth => '월당';

  @override
  String get muscleGoalOff => '운동 안 함';

  @override
  String get muscleGoalReset => '전체와 같게';

  @override
  String get muscleGoalsEdit => '목표';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$goal 중 $done';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$total개 근육 중 $n개 목표 달성';
  }

  @override
  String get addMusclesWidget => '근육별 세트 위젯 추가';

  @override
  String get widgetHintMuscles => '이번 주 근육별 세트 수를 목록으로';

  @override
  String get bodyShareSetting => '체중 비율';

  @override
  String get bodyShareHint => '체중의 얼마를 움직이는지예요. 팔굽혀펴기는 약 65 %, 턱걸이와 스쿼트는 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return '직접 설정한 값 · 탭하면 $percent %로 돌아가요';
  }

  @override
  String get recoveryAdjust => '조정';

  @override
  String get recoverySpeedTitle => '나의 회복';

  @override
  String get recoverySpeedHint => '지도에서는 회복됐다는데 아직 근육통이 있다면 느림을 고르세요.';

  @override
  String get recoverySpeedLabel => '회복 속도';

  @override
  String get recoverySpeedFast => '빠름';

  @override
  String get recoverySpeedNormal => '보통';

  @override
  String get recoverySpeedSlow => '느림';

  @override
  String get recoveryHowItWorks =>
      '각 세트의 반복 수, 나에게 얼마나 무거웠는지(그 운동의 최고 기록과 비교), 기록한 강도를 함께 계산해요. 실패 지점까지 한 세트는 3회 여유를 둔 세트보다 더 지치게 하고, 긴 세션은 풀리는 데 더 오래 걸려요.';

  @override
  String get trendChange => '기간 내 변화';

  @override
  String get trendCount => '기록 수';

  @override
  String get trendLow => '최저';

  @override
  String get dayTapHint => '운동이나 시간을 탭해 고칠 수 있어요.';

  @override
  String get forgotEndTitle => '종료하는 걸 잊으셨나요?';

  @override
  String forgotEndBody(String time) {
    return '마지막 세트는 $time였어요. 거기서 멈췄다면 그 시간에 운동을 종료해야 시간이 정확해요.';
  }

  @override
  String forgotEndAction(String time) {
    return '$time에 종료';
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
