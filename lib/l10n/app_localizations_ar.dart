// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get languageName => 'العربية';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% مقارنة بالشهر الماضي';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'المستوى $level · $streak';
  }

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get cancelCaps => 'إلغاء';

  @override
  String get deleteCaps => 'حذف';

  @override
  String get done => 'تم';

  @override
  String get set => 'حفظ';

  @override
  String get home => 'الرئيسية';

  @override
  String get progress => 'التقدم';

  @override
  String get exercises => 'التمارين';

  @override
  String get settings => 'الإعدادات';

  @override
  String get today => 'اليوم';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get recommended => 'موصى به';

  @override
  String get goal => 'الهدف';

  @override
  String get volume => 'الحجم';

  @override
  String get setsToday => 'مجموعات اليوم';

  @override
  String get prs => 'الأرقام القياسية';

  @override
  String get todaysFocus => 'تركيز اليوم';

  @override
  String get todaysRoutine => 'روتين اليوم';

  @override
  String get startWorkout => 'ابدأ التمرين';

  @override
  String get routines => 'الروتينات';

  @override
  String get tools => 'الأدوات';

  @override
  String get firstSessionHint => 'اختر عضلاتك وسجّل تمرينك الأول';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n تمارين', one: 'تمرين واحد');
    return '$_temp0';
  }

  @override
  String get pushDay => 'يوم الدفع';

  @override
  String get pullDay => 'يوم السحب';

  @override
  String get legDay => 'الأرجل';

  @override
  String get pushFocus => 'الصدر · الكتفين · الترايسبس';

  @override
  String get pullFocus => 'الظهر · البايسبس · الترابيس';

  @override
  String get legFocus => 'الرباعية · أوتار الركبة · الألوية';

  @override
  String get train => 'تدرّب';

  @override
  String get step1 => 'الخطوة 1 من 2';

  @override
  String get step2 => 'الخطوة 2 من 2';

  @override
  String get chooseFocus => 'اختر تركيزك';

  @override
  String get buildSession => 'أنشئ تمرينك';

  @override
  String get tapMuscles => 'اضغط على العضلات التي تريد تدريبها، من الأمام والخلف.';

  @override
  String get continueBtn => 'متابعة';

  @override
  String get nothingForFocus => 'لا توجد تمارين لهذا التركيز';

  @override
  String get goBackPick => 'ارجع واختر عضلة لها تمارين في مكتبتك.';

  @override
  String pickedHint(int n) {
    return 'جهزنا لك تمرينًا، اضغط لإضافة أو إزالة أي من التمارين الـ $n.';
  }

  @override
  String get pickAnExercise => 'اختر تمرينًا';

  @override
  String get searchAllExercises => 'ابحث عن تمرين…';

  @override
  String get noExercisesMatch => 'لا توجد تمارين مطابقة';

  @override
  String get createItInstead => 'أنشئ تمرينك الخاص بدلًا من ذلك';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n تمارين', one: 'تمرين واحد');
    return 'ابدأ · $_temp0';
  }

  @override
  String get inProgress => 'قيد التنفيذ';

  @override
  String get paused => 'متوقف مؤقتًا';

  @override
  String get last => 'الأخير';

  @override
  String get rest => 'راحة';

  @override
  String get skip => 'تخطَّ';

  @override
  String get addSet => '+ إضافة مجموعة';

  @override
  String get finishSession => 'إنهاء التمرين';

  @override
  String get setDone => 'اكتملت المجموعة';

  @override
  String get nextExercise => 'التمرين التالي';

  @override
  String get dropExerciseAction => 'إزالة التمرين';

  @override
  String get restOff => 'متوقف';

  @override
  String get miniRest => 'الراحة في rest-pause وcluster';

  @override
  String get miniRestHint => 'قبل مجموعات rest-pause أو cluster';

  @override
  String get gymPass => 'بطاقة النادي';

  @override
  String get gymPassEmpty => 'احفظ هنا رمز ناديك وادخل دون إخراج البطاقة';

  @override
  String get gymPassAdd => 'إضافة بطاقة';

  @override
  String get gymPassScan => 'صوّر الرمز';

  @override
  String get gymPassScanHint => 'بكاميرا هاتفك';

  @override
  String get gymPassPhoto => 'من صورة أو لقطة شاشة';

  @override
  String get gymPassPhotoHint => 'مثلًا لقطة شاشة من تطبيق ناديك';

  @override
  String get gymPassType => 'اكتب الرقم';

  @override
  String get gymPassTypeHint => 'للباركود: الرقم المطبوع تحته';

  @override
  String get gymPassNotFound => 'لا يوجد رمز QR في هذه الصورة. جرّب صورة أوضح أو اكتب الرقم.';

  @override
  String get gymPassName => 'اسم النادي';

  @override
  String get gymPassDefaultName => 'ناديّ';

  @override
  String get gymPassCode => 'الرمز';

  @override
  String get gymPassFormat => 'نوع الرمز';

  @override
  String get gymPassInvalid => 'هذا الرقم لا يناسب هذا النوع من الرموز';

  @override
  String get gymPassShowHint => 'قرّبه من القارئ. يرتفع السطوع تلقائيًا.';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => 'حُذفت البطاقة';

  @override
  String get gymPassEdit => 'تعديل البطاقة';

  @override
  String get gymPassShow => 'إظهار عند المدخل';

  @override
  String get gymPassPrivate => 'تبقى على هاتفك فقط. لا يُرفع أي شيء.';

  @override
  String get gymPassColor => 'اللون';

  @override
  String get gymPassRescan => 'قراءة الرمز من جديد';

  @override
  String get gymPassReading => 'جارٍ قراءة الرمز…';

  @override
  String get gymPassSettingHint => 'بطاقة النادي في ملفك';

  @override
  String get gymPassMember => 'عضو';

  @override
  String get widgetHintActivity => 'خريطة أيام تمرينك';

  @override
  String get widgetHintStats => 'السلسلة والحجم والجلسات هذا الأسبوع';

  @override
  String get widgetHintBody => 'العضلات التي تمرّنتها';

  @override
  String get widgetHintToday => 'بنظرة سريعة: هل تمرّنت اليوم؟';

  @override
  String get widgetHintWeek => 'خطة أسبوعك يومًا بيوم';

  @override
  String get supportHintBug => 'أخبرني بما تعطّل على GitHub';

  @override
  String get supportHintFeature => 'اقترح فكرة للتطبيق';

  @override
  String get supportHintStar => 'يساعد المزيد من الناس على إيجاده';

  @override
  String get supportHintCoffee => 'يدعم التطوير. مجاني وبلا إعلانات';

  @override
  String get bodyweightNoteHint => 'أضف ملاحظة: كيف تشعر، وما الذي تجرّبه… (اختياري)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'استخدم $unit لهذا التمرين';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'التكرارات';

  @override
  String weightCol(String unit) {
    return 'الوزن ($unit)';
  }

  @override
  String get repsTitle => 'التكرارات';

  @override
  String weightTitle(String unit) {
    return 'الوزن ($unit)';
  }

  @override
  String get sessionComplete => 'تم تسجيل التمرين';

  @override
  String get finishHeadlinePr => 'رقم شخصي جديد';

  @override
  String get finishHeadlineGoal => 'تم تحقيق الهدف الأسبوعي';

  @override
  String get finishHeadlineStreak => 'تم الحفاظ على السلسلة';

  @override
  String get finishHeadlineDefault => 'تمرين آخر في الرصيد';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(prs, locale: localeName, other: '$prs تمارين', one: 'تمرين واحد');
    return 'رفعت وزنًا أكبر من أي وقت مضى في $_temp0. تم حفظه في سجلاتك.';
  }

  @override
  String get finishBodyGoal => 'أكملت عدد التمارين الذي خططت له هذا الأسبوع.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak أيام متتالية. الأصعب هو ألا تتوقف.';
  }

  @override
  String get finishBodyDefault => 'تم التسجيل والاحتساب. الاستمرارية هي ما يصنع التقدم.';

  @override
  String get vsLastTime => 'مقارنة بالمرة السابقة';

  @override
  String get firstTime => 'أول تسجيل';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أرقام قياسية جديدة',
      one: 'رقم قياسي جديد واحد',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'المدة';

  @override
  String get setsCaps => 'المجموعات';

  @override
  String exerciseXofY(int i, int n) {
    return 'التمرين $i من $n';
  }

  @override
  String get decrease => 'تقليل';

  @override
  String get increase => 'زيادة';

  @override
  String markSet(int n) {
    return 'وضع علامة على المجموعة $n كمكتملة';
  }

  @override
  String get pauseWorkout => 'إيقاف التمرين مؤقتًا';

  @override
  String get resumeWorkout => 'استئناف التمرين';

  @override
  String get discardTitle => 'تجاهل التمرين؟';

  @override
  String get discardBody => 'ستفقد مجموعات هذا التمرين.';

  @override
  String get keepTraining => 'متابعة التمرين';

  @override
  String get discard => 'تجاهل';

  @override
  String get notifRestChannel => 'مؤقت الراحة';

  @override
  String get notifRestChannelWhy => 'يخبرك عند انتهاء الراحة بين المجموعات';

  @override
  String get notifAlertChannel => 'مؤقت الراحة (تنبيه)';

  @override
  String get notifAlertChannelWhy => 'يعرض إشعارًا فور انتهاء الراحة';

  @override
  String get restOverTitle => 'انتهت الراحة';

  @override
  String get restOverBody => 'عد إلى التمرين، المجموعة التالية تنتظرك.';

  @override
  String get allTimeSessions => 'التمارين';

  @override
  String get allTimeTime => 'الوقت';

  @override
  String get allTimeSets => 'المجموعات';

  @override
  String get consistency => 'الاستمرارية';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم تسجيل $n تمارين',
      one: 'تم تسجيل تمرين واحد',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return 'سلسلة $n أيام';
  }

  @override
  String get bodyweight => 'وزن الجسم';

  @override
  String get logBodyweight => 'تسجيل الوزن';

  @override
  String get trackWeight => 'تتبّع وزنك مع مرور الوقت';

  @override
  String get muscleMap => 'خريطة العضلات';

  @override
  String get bodyMap => 'خريطة الجسم';

  @override
  String get days7 => '7 أيام';

  @override
  String get days30 => '30 يومًا';

  @override
  String get days90 => '90 يومًا';

  @override
  String get days365 => 'سنة';

  @override
  String get daysAll => 'الكل';

  @override
  String get weeklyAvgTitle => 'المتوسط الأسبوعي';

  @override
  String weekOfDate(String date) {
    return 'أسبوع $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change في هذه الفترة';
  }

  @override
  String get heatLow => 'غير مُدرَّب';

  @override
  String get heatHigh => 'أقصى حجم';

  @override
  String get muscleMapEmpty => 'سجّل تمرينًا وسيبدأ جسمك بالإضاءة هنا.';

  @override
  String get muscleSeeExercises => 'التمارين';

  @override
  String get muscleMapHint => 'اضغط على عضلة لترى مقدار تمرينها.';

  @override
  String muscleMapBehind(String names) {
    return 'متأخرة: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% من الهدف';
  }

  @override
  String get muscleSplit => 'توزيع العضلات';

  @override
  String get personalRecords => 'الأرقام الشخصية';

  @override
  String get strength1rm => 'القوة · 1RM مقدر';

  @override
  String get strengthEmpty => 'سجّل تمرينًا مرتين لتظهر منحنيات القوة هنا.';

  @override
  String oneRmEst(String w) {
    return '1RM المقدر: $w';
  }

  @override
  String get restDayShort => 'يوم راحة';

  @override
  String get restDay => 'يوم راحة، لم يُسجل شيء.';

  @override
  String get delete => 'حذف';

  @override
  String get deleteEntry => 'حذف هذا الإدخال؟';

  @override
  String deleteEntryBody(String name) {
    return 'ستتم إزالة \"$name\" من هذا اليوم ومن سجلاتك ورسومك البيانية.';
  }

  @override
  String get bodyweightHistory => 'السجل';

  @override
  String get exercisesCaps => 'التمارين';

  @override
  String get timeCaps => 'الوقت';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمارين في مكتبتك',
      one: 'تمرين واحد في مكتبتك',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'البحث عن تمارين';

  @override
  String get muscleFilter => 'العضلة';

  @override
  String get levelFilter => 'المستوى';

  @override
  String get kindLabel => 'النوع';

  @override
  String get kindStrength => 'قوة';

  @override
  String get kindCalisthenics => 'كاليستينكس';

  @override
  String get kindCardio => 'كارديو';

  @override
  String get kindStretch => 'إطالة';

  @override
  String get newExercise => 'تمرين جديد';

  @override
  String get exerciseName => 'اسم التمرين';

  @override
  String get equipmentLabel => 'المعدات';

  @override
  String get addExercise => 'إضافة تمرين';

  @override
  String get advanced => 'متقدم';

  @override
  String get demoMedia => 'عرض توضيحي';

  @override
  String get addMedia => 'إضافة وسائط';

  @override
  String get mediaHint => 'صورة أو GIF أو فيديو';

  @override
  String get changeMedia => 'تغيير';

  @override
  String get videoSelected => 'تم اختيار الفيديو';

  @override
  String get favouritesOnly => 'المفضلة';

  @override
  String get noFavouritesYet => 'لا توجد مفضلة بعد';

  @override
  String get noFavouritesHint => 'اضغط على نجمة التمرين للاحتفاظ به هنا.';

  @override
  String get clearFilters => 'مسح عوامل التصفية';

  @override
  String get quickAddAmount => 'الكمية التي تناولتها';

  @override
  String get homeCardsTitle => 'بطاقات الرئيسية';

  @override
  String get homeCardsHint => 'ما تفعّله يظهر في الرئيسية';

  @override
  String get homeCardFocus => 'اليوم';

  @override
  String get homeCardSteps => 'الخطوات';

  @override
  String get homeCardWeek => 'هذا الأسبوع';

  @override
  String get homeCardRoutines => 'الروتينات';

  @override
  String get homeCardRecommended => 'مقترحة';

  @override
  String get textSizeSetting => 'حجم النص';

  @override
  String get textSizeSmall => 'صغير';

  @override
  String get textSizeNormal => 'عادي';

  @override
  String get textSizeLarge => 'كبير';

  @override
  String get textSizeHint => 'فوق حجم نص هاتفك';

  @override
  String get calmMotionSetting => 'تقليل الحركة';

  @override
  String get calmMotionHint => 'تظهر الشاشات دون انزلاق';

  @override
  String get dishArchive => 'أرشفة';

  @override
  String get dishUnarchive => 'استعادة';

  @override
  String get dishArchivedToast => 'تمت أرشفة الطبق';

  @override
  String get filterShowLabel => 'إظهار';

  @override
  String get noExercisesFound => 'لم يتم العثور على تمارين';

  @override
  String get noExercisesHint => 'جرّب بحثًا آخر أو امسح عوامل التصفية.';

  @override
  String get personalRecord => 'رقم شخصي';

  @override
  String get history => 'السجل';

  @override
  String get noHistory => 'لا توجد جلسات مسجلة بعد. تدرب على هذا التمرين لبناء السجل.';

  @override
  String get notes => 'ملاحظات';

  @override
  String get notePlaceholder => 'ملاحظات، إعداد، شعور…';

  @override
  String notHere(String gear, String place) {
    return 'لا يوجد $gear في $place';
  }

  @override
  String get notHereWhy => 'استبدله بشيء يمكنك استخدامه فعليًا اليوم.';

  @override
  String get altHere => 'ما يمكنك فعله هنا';

  @override
  String get places => 'أماكني';

  @override
  String get placesHint => 'حدّد المعدات الموجودة في كل مكان وستعرض المكتبة فقط ما يمكنك فعله هناك.';

  @override
  String get placeAll => 'في أي مكان';

  @override
  String get placeNew => 'مكان جديد';

  @override
  String get placeNamePlaceholder => 'المنزل، النادي، الحديقة…';

  @override
  String get placeGearLabel => 'المعدات المتاحة';

  @override
  String placeExercises(int n) {
    return '$n تمارين هنا';
  }

  @override
  String get placeEmptyTitle => 'تمرّن أينما كنت';

  @override
  String get placeEmptyBody => 'المكان هو قائمة بالمعدات الموجودة فيه. اختر واحدًا للبدء وعدّله لاحقًا.';

  @override
  String get placeDeleteTitle => 'حذف المكان';

  @override
  String get placeDeleteBody => 'سيُحذف المكان فقط، ستبقى تمارينك وجلساتك.';

  @override
  String get placeGym => 'النادي الرياضي';

  @override
  String get placeHome => 'المنزل';

  @override
  String get placeOutdoors => 'في الخارج';

  @override
  String get placeFilterLabel => 'المكان';

  @override
  String get noGearOnly => 'بدون معدات';

  @override
  String placeActive(String name) {
    return 'التمرين في $name';
  }

  @override
  String get journal => 'اليوميات';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ملاحظات',
      one: 'ملاحظة واحدة',
      zero: 'لا توجد ملاحظات',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'ملاحظة';

  @override
  String get noteKindPlan => 'خطة';

  @override
  String get noteKindDone => 'إنجاز';

  @override
  String get noteKindPain => 'ألم بسيط';

  @override
  String get noteFilterAll => 'الكل';

  @override
  String get newNote => 'ملاحظة جديدة';

  @override
  String get editNote => 'تعديل الملاحظة';

  @override
  String get addNote => 'إضافة ملاحظة';

  @override
  String get noteEmptyTitle => 'لم يُكتب شيء بعد';

  @override
  String get noteEmptyBody =>
      'سجّل الملاحظات وخطط المرة القادمة وشعورك بعد التمرين، مع صور أو فيديو إن أردت.';

  @override
  String get noteNoneForExercise => 'لا توجد ملاحظات لهذا التمرين بعد.';

  @override
  String get noteKindLabel => 'النوع';

  @override
  String get noteTextLabel => 'ملاحظة';

  @override
  String get noteDateLabel => 'التاريخ';

  @override
  String get noteExerciseLabel => 'التمرين';

  @override
  String get noteMediaLabel => 'الصور والفيديو';

  @override
  String get noteGeneral => 'بدون تمرين';

  @override
  String get noteAttach => 'إرفاق';

  @override
  String get noteRemoveMedia => 'إزالة المرفق';

  @override
  String get deleteNoteTitle => 'حذف الملاحظة';

  @override
  String get deleteNoteBody => 'سيتم حذف الملاحظة وجميع مرفقاتها نهائيًا.';

  @override
  String get noteToday => 'اليوم';

  @override
  String get noteYesterday => 'أمس';

  @override
  String get noteAllNotes => 'كل الملاحظات';

  @override
  String get noteCalendar => 'التقويم';

  @override
  String get noteNoneOnDay => 'لم يُكتب شيء في هذا اليوم';

  @override
  String get noteAddOnDay => 'إضافة ملاحظة لهذا اليوم';

  @override
  String get notePrevMonth => 'الشهر السابق';

  @override
  String get noteNextMonth => 'الشهر التالي';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ملاحظات هذا الشهر',
      one: 'ملاحظة واحدة هذا الشهر',
      zero: 'لا توجد ملاحظات هذا الشهر',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'القياسات';

  @override
  String get measuresHint => 'من الرقبة إلى ربلة الساق، راقب تغير جسمك لا البار فقط.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قياسات',
      one: 'قياس واحد',
      zero: 'لا توجد قياسات',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'لم يُقَس بعد';

  @override
  String get measureHistory => 'السجل';

  @override
  String get measureNeck => 'الرقبة';

  @override
  String get measureShoulders => 'الكتفان';

  @override
  String get measureChest => 'الصدر';

  @override
  String get measureArm => 'الذراع';

  @override
  String get measureForearm => 'الساعد';

  @override
  String get measureWaist => 'الخصر';

  @override
  String get measureHips => 'الورك';

  @override
  String get measureThigh => 'الفخذ';

  @override
  String get measureCalf => 'ربلة الساق';

  @override
  String get measureBodyfat => 'دهون الجسم';

  @override
  String get timeline => 'الخط الزمني';

  @override
  String get hidePhotos => 'إخفاء الصور';

  @override
  String get showPhotos => 'إظهار الصور';

  @override
  String get timelineHint => 'نفس الوضعية والمكان والإضاءة. بعد سنة لن تصدق الفرق.';

  @override
  String get timelineEmptyTitle => 'صورتك الأولى تبدأ التتبع';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n صور',
      one: 'صورة واحدة',
      zero: 'لا توجد صور',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'أمام';

  @override
  String get poseSide => 'جانب';

  @override
  String get poseBack => 'خلف';

  @override
  String get photoEvery => 'ذكّرني';

  @override
  String photoEveryDays(int n) {
    return 'كل $n أيام';
  }

  @override
  String get photoEveryOff => 'أبدًا';

  @override
  String get timelineEvery => 'تجميع كل';

  @override
  String get custom => 'مخصص';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'الصورة التالية بعد $n أيام',
      one: 'الصورة التالية غدًا',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'حان وقت الصورة، التقطها اليوم';

  @override
  String get addTodayPhotos => 'إضافة صور اليوم';

  @override
  String posePhoto(String pose) {
    return 'صورة $pose';
  }

  @override
  String get compare => 'مقارنة';

  @override
  String get compareNeedTwo => 'التقط نفس الوضعية في يومين مختلفين لتتمكن من المقارنة هنا.';

  @override
  String dayNumber(int n) {
    return 'اليوم $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بفارق $n أيام',
      one: 'بفارق يوم واحد',
      zero: 'في اليوم نفسه',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'حذف هذا اليوم';

  @override
  String get deleteDayBody => 'ستُحذف صور هذا اليوم نهائيًا أيضًا.';

  @override
  String get timelinePhotos => 'الصور';

  @override
  String get timelineBody => 'خريطة العضلات';

  @override
  String get timelineBodyEmpty => 'سجّل تمرينًا وستبدأ خريطة العضلات بالامتلاء هنا، دون حاجة إلى صور.';

  @override
  String get timelineBodyHint => 'مبنية من مجموعاتك أنت، لا يتم رفع أي شيء.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمارين',
      one: 'تمرين واحد',
      zero: 'لا توجد تمارين',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'صور التقدم';

  @override
  String get notifPhotoChannelWhy => 'تذكير عندما يحين موعد صورة التقدم التالية.';

  @override
  String get notifPhotoTitle => 'حان وقت صورة التقدم';

  @override
  String notifPhotoBody(int n) {
    return 'مرّ $n أيام منذ الأخيرة. نفس الوضعية ونفس الإضاءة.';
  }

  @override
  String get share => 'مشاركة';

  @override
  String get sharePick => 'ماذا تريد أن تعرض؟';

  @override
  String get shareStreak => 'السلسلة والاستمرارية';

  @override
  String get shareBody => 'العضلات المستهدفة';

  @override
  String get shareCompare => 'قبل / بعد';

  @override
  String get shareHint => 'يتم إنشاء البطاقة على هاتفك. لا يغادر شيء الهاتف حتى تختار وجهة الإرسال.';

  @override
  String get shareFailed => 'تعذر إنشاء البطاقة';

  @override
  String get shareWeekOf => 'آخر 7 أيام';

  @override
  String get shareStreakLabel => 'أيام متتالية';

  @override
  String get shareSessionsLabel => 'التمارين';

  @override
  String get shareVolumeLabel => 'الحجم';

  @override
  String get restForExercise => 'الراحة لهذا التمرين';

  @override
  String get restUsingDefault => 'استخدام المدة الافتراضية';

  @override
  String get restCustom => 'لهذا فقط';

  @override
  String get setType => 'نوع المجموعة';

  @override
  String get setTypeNormal => 'عمل';

  @override
  String get setTypeWarmup => 'إحماء';

  @override
  String get setTypeDrop => 'مجموعة إسقاط';

  @override
  String get setTypeFailure => 'حتى الفشل';

  @override
  String get addWarmup => 'إحماء';

  @override
  String platesPerSide(String plates) {
    return 'لكل جانب: $plates';
  }

  @override
  String get howTo => 'كيفية الأداء';

  @override
  String get similar => 'مشابهة';

  @override
  String get primaryLabel => 'أساسي';

  @override
  String get secondaryLabel => 'ثانوي';

  @override
  String get none => 'لا شيء';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n مجموعات', one: 'مجموعة واحدة');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return 'حجم $v';
  }

  @override
  String get weeklyPlan => 'الخطة الأسبوعية';

  @override
  String get yourRoutines => 'روتيناتك';

  @override
  String get noRoutines => 'لا توجد روتينات بعد. أنشئ واحدًا وأضف تمارينك.';

  @override
  String get newRoutine => 'روتين جديد';

  @override
  String get routineName => 'اسم الروتين';

  @override
  String get schedule => 'الجدول';

  @override
  String get addFromList => 'أضف تمارين من القائمة أدناه.';

  @override
  String get addExercises => 'إضافة تمارين';

  @override
  String get deleteRoutine => 'حذف هذا الروتين؟';

  @override
  String exercisesWithCount(int n) {
    return 'التمارين · $n';
  }

  @override
  String setDay(String day) {
    return 'تعيين $day';
  }

  @override
  String get newRoutineName => 'روتين جديد';

  @override
  String get dragToReorder => 'اسحب المقبض المنقّط لإعادة الترتيب، هذا هو ترتيب تمرينك.';

  @override
  String reorderHandle(String name) {
    return 'إعادة ترتيب $name';
  }

  @override
  String get removeFromRoutine => 'إزالة من الروتين';

  @override
  String get dropExercise => 'إزالة هذا التمرين؟';

  @override
  String dropExerciseBody(String name) {
    return 'ستتم إزالة \"$name\" من هذا التمرين. لن تفقد أي بيانات مسجلة.';
  }

  @override
  String get drop => 'إزالة';

  @override
  String get resetData => 'حذف جميع بياناتي';

  @override
  String get resetTitle => 'حذف كل شيء؟';

  @override
  String get resetBody =>
      'التمارين والسجلات والروتينات والملاحظات والملف الشخصي. لا يمكن التراجع عن ذلك، صدّر نسخة احتياطية أولًا إذا قد تحتاجها.';

  @override
  String get resetConfirm => 'حذف كل شيء';

  @override
  String get resetDone => 'تم حذف جميع البيانات';

  @override
  String get support => 'الدعم';

  @override
  String get reportBug => 'الإبلاغ عن خطأ';

  @override
  String get requestFeature => 'اقتراح ميزة';

  @override
  String get starOnGithub => 'أضف نجمة على GitHub';

  @override
  String get buyCoffee => 'اشترِ لي قهوة';

  @override
  String get cantOpenLink => 'تعذر فتح الرابط';

  @override
  String get theme => 'السمة';

  @override
  String get darkTheme => 'داكن';

  @override
  String get lightTheme => 'فاتح';

  @override
  String get amoledTheme => 'أسود AMOLED';

  @override
  String get editDuration => 'مدة التمرين';

  @override
  String get sessionName => 'اسم التمرين';

  @override
  String get nameWorkout => 'سمِّه';

  @override
  String get sessionNameHint => 'مثلًا: أرجل، دفع، الجسم كامل';

  @override
  String get secondaryPickHint => 'اضغط على العضلات الأخرى التي يعمل عليها هذا التمرين.';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get unitsLabel => 'الوحدات';

  @override
  String get restTimer => 'مؤقت الراحة';

  @override
  String get alarmBlockedTitle => 'الإشعارات متوقفة';

  @override
  String get alarmBlockedBody => 'لن يصدر منبه الراحة صوتًا عندما تكون الشاشة مقفلة';

  @override
  String get alarmBlockedAction => 'تشغيل';

  @override
  String get alarmSound => 'صوت المنبه';

  @override
  String get alarmDefaultName => 'افتراضي';

  @override
  String get alarmSoundHint => 'استخدم صوتك الخاص، حتى 15 ثانية';

  @override
  String get alarmChoose => 'اختر صوتًا…';

  @override
  String get alarmPreview => 'تشغيل الصوت الحالي';

  @override
  String get alarmReset => 'إعادة الضبط إلى الصوت الافتراضي';

  @override
  String get alarmTooLong => 'هذا الصوت أطول من 15 ثانية';

  @override
  String get alarmInvalid => 'تعذر قراءة ملف الصوت هذا';

  @override
  String alarmChanged(String name) {
    return 'تم تعيين صوت المنبه إلى \"$name\"';
  }

  @override
  String get alarmChangedDefault => 'تمت استعادة الصوت الافتراضي';

  @override
  String get addActivityWidget => 'إضافة أداة النشاط';

  @override
  String get addStatsWidget => 'إضافة أداة الإحصاءات';

  @override
  String get pinUnsupported => 'أضفه من قائمة الأدوات في المشغّل';

  @override
  String get background => 'الخلفية';

  @override
  String get bgNone => 'لا شيء';

  @override
  String get bgDots => 'نقاط';

  @override
  String get bgGrid => 'شبكة';

  @override
  String get exportCsv => 'تصدير التمارين (CSV)';

  @override
  String get exportBackup => 'تصدير نسخة احتياطية (ZIP)';

  @override
  String get importBackup => 'استيراد نسخة احتياطية';

  @override
  String get importHint =>
      'اختر نسخة احتياطية .zip (أو .json أقدم) تم تصديرها من GymMane. سيؤدي ذلك إلى استبدال بياناتك الحالية بما فيها الوسائط.';

  @override
  String get import => 'استيراد';

  @override
  String get chooseFile => 'اختر ملفًا';

  @override
  String get importFromApp => 'الاستيراد من تطبيق آخر';

  @override
  String get importUnknownFormat => 'يجب أن يحتوي الملف على أعمدة التاريخ والتمرين والتكرارات والوزن';

  @override
  String get importZipNoWeights => 'ملف ZIP هذا لا يحتوي على ملف وزن';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم استيراد $n قياسات وزن',
      one: 'تم استيراد قياس وزن واحد',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'تعذر قراءة هذا الملف';

  @override
  String get importUnitTitle => 'ما الوحدة المستخدمة في هذا الملف؟';

  @override
  String get importUnitBody => 'لا يحدد هذا التصدير وحدة الأوزان.';

  @override
  String get importNothing => 'لا يوجد شيء جديد لاستيراده';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم استيراد $n تمارين',
      one: 'تم استيراد تمرين واحد',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'حول GymMane';

  @override
  String get yourProfile => 'ملفك الشخصي';

  @override
  String get autofills => 'يملأ الحاسبات تلقائيًا';

  @override
  String get onbUnitsWhy => 'للأوزان والقياسات والمسافات. يمكنك تغييره متى شئت من الإعدادات.';

  @override
  String get nameLabel => 'الاسم';

  @override
  String get sexLabel => 'الجنس';

  @override
  String get macroProtein => 'البروتين';

  @override
  String get macroCarbs => 'الكربوهيدرات';

  @override
  String get macroFat => 'الدهون';

  @override
  String get male => 'ذكر';

  @override
  String get female => 'أنثى';

  @override
  String get ageLabel => 'العمر';

  @override
  String get birthDate => 'تاريخ الميلاد';

  @override
  String get heightLabel => 'الطول';

  @override
  String get weightLabel => 'الوزن';

  @override
  String get weeklyGoal => 'الهدف الأسبوعي';

  @override
  String get activityLabel => 'النشاط';

  @override
  String get addPhoto => 'إضافة صورة';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get chooseGallery => 'اختر من المعرض';

  @override
  String get backupImported => 'تم استيراد النسخة الاحتياطية';

  @override
  String get backupFailed => 'تعذر قراءة هذه النسخة الاحتياطية';

  @override
  String get nothingToExport => 'لا يوجد شيء لتصديره بعد، سجّل تمرينًا أولًا';

  @override
  String calculatorsCount(int n) {
    return '$n حاسبات لتدريبك';
  }

  @override
  String get result => 'النتيجة';

  @override
  String get weightLifted => 'الوزن المرفوع';

  @override
  String get repsPerformed => 'التكرارات المنفذة';

  @override
  String get neck => 'الرقبة';

  @override
  String get waist => 'الخصر';

  @override
  String get hip => 'الورك (للنساء)';

  @override
  String get targetWeight => 'الوزن المستهدف';

  @override
  String get workingWeight => 'وزن العمل';

  @override
  String get activityLevel => 'مستوى النشاط';

  @override
  String get barWeight => 'وزن البار';

  @override
  String get perSide => 'لكل جانب';

  @override
  String get justTheBar => 'البار فقط.';

  @override
  String perSideCount(int n) {
    return '× $n لكل جانب';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'مؤشر كتلة الجسم';

  @override
  String get toolNameCal => 'السعرات الحرارية';

  @override
  String get toolNameBf => 'دهون الجسم';

  @override
  String get toolNamePlate => 'الأقراص';

  @override
  String get toolNameWarmup => 'الإحماء';

  @override
  String get toolTitleRm => 'حاسبة 1RM';

  @override
  String get toolTitleBmi => 'حاسبة مؤشر كتلة الجسم';

  @override
  String get toolTitleCal => 'السعرات والمغذيات الكبرى';

  @override
  String get toolTitleBf => 'نسبة دهون الجسم';

  @override
  String get toolTitlePlate => 'حاسبة الأقراص';

  @override
  String get toolTitleWarmup => 'مجموعات الإحماء';

  @override
  String get toolHintRm => 'الحد الأقصى المقدر لتكرار واحد (معادلة إبلي)';

  @override
  String get toolHintCal => 'تقدير احتياجات الصيانة اليومية';

  @override
  String get toolHintBf => 'تقدير بطريقة البحرية الأمريكية';

  @override
  String get toolHintPlate => 'الوزن الإجمالي للبار';

  @override
  String get toolHintWarmup => 'وزن العمل المستهدف';

  @override
  String get toolDescRm => 'الحد الأقصى المقدر لتكرار واحد';

  @override
  String get toolDescBmi => 'مؤشر كتلة الجسم';

  @override
  String get toolDescCal => 'السعرات والمغذيات الكبرى';

  @override
  String get toolDescBf => 'نسبة دهون الجسم';

  @override
  String get toolDescPlate => 'حاسبة أقراص الأوزان';

  @override
  String get toolDescWarmup => 'مجموعات إحماء تصاعدية';

  @override
  String get bmiUnderweight => 'نقص الوزن';

  @override
  String get bmiNormal => 'وزن طبيعي';

  @override
  String get bmiOverweight => 'زيادة الوزن';

  @override
  String get bmiObese => 'السمنة';

  @override
  String get actSedentary => 'خامل';

  @override
  String get actLight => 'خفيف';

  @override
  String get actActive => 'نشط';

  @override
  String get actModerate => 'متوسط';

  @override
  String get actSedentaryHint => 'عمل مكتبي وتمرين قليل أو معدوم';

  @override
  String get actLightHint => 'تتمرن يوم أو يومين في الأسبوع';

  @override
  String get actModerateHint => 'تتمرن من 3 إلى 5 أيام في الأسبوع';

  @override
  String get actActiveHint => 'تتمرن 6 أو 7 أيام في الأسبوع أو عملك بدني';

  @override
  String activityFromWorkouts(String level) {
    return 'تمارينك تقول: $level';
  }

  @override
  String get activityUse => 'استخدم';

  @override
  String get muscleChest => 'الصدر';

  @override
  String get muscleBack => 'الظهر';

  @override
  String get muscleLowerBack => 'أسفل الظهر';

  @override
  String get muscleShoulders => 'الكتفان';

  @override
  String get muscleBiceps => 'البايسبس';

  @override
  String get muscleTriceps => 'الترايسبس';

  @override
  String get muscleForearm => 'الساعد';

  @override
  String get muscleTrapezius => 'الترابيس';

  @override
  String get muscleAbdomen => 'البطن';

  @override
  String get muscleObliques => 'العضلات المائلة';

  @override
  String get muscleQuads => 'العضلة الرباعية';

  @override
  String get muscleHamstrings => 'أوتار الركبة';

  @override
  String get muscleGlutes => 'الألوية';

  @override
  String get muscleCalves => 'ربلة الساق';

  @override
  String get mgChest => 'الصدر';

  @override
  String get mgBack => 'الظهر';

  @override
  String get mgLegs => 'الأرجل';

  @override
  String get mgShoulders => 'الكتفان';

  @override
  String get mgArms => 'الذراعان';

  @override
  String get mgCore => 'الجذع';

  @override
  String get equipBarbell => 'بار حديد';

  @override
  String get equipDumbbell => 'دمبل';

  @override
  String get equipCable => 'كابل';

  @override
  String get equipMachine => 'آلة';

  @override
  String get equipBodyweight => 'وزن الجسم';

  @override
  String get equipWeighted => 'بوزن إضافي';

  @override
  String get equipBand => 'شريط مقاومة';

  @override
  String get equipKettlebell => 'كيتل بيل';

  @override
  String get equipRings => 'حلقات';

  @override
  String get equipOther => 'أخرى';

  @override
  String get diffBeginner => 'مبتدئ';

  @override
  String get diffAdvanced => 'متقدم';

  @override
  String get diffIntermediate => 'متوسط';

  @override
  String get about => 'حول';

  @override
  String version(String v) {
    return 'الإصدار $v';
  }

  @override
  String get freeForever => 'مجاني إلى الأبد';

  @override
  String get freeForeverWhy => 'لا اشتراك ولا إعلانات ولا ميزات محجوبة بالدفع.';

  @override
  String get fullyOffline => '100% دون اتصال';

  @override
  String get fullyOfflineWhy => 'لا حساب ولا خادم. تمارينك لا تغادر هذا الهاتف أبدًا.';

  @override
  String get yoursToTake => 'بياناتك ملكك';

  @override
  String get yoursToTakeWhy => 'صدّرها بصيغة CSV متى شئت واحذف كل شيء بخطوة واحدة.';

  @override
  String get whatsInside => 'المحتوى';

  @override
  String exercisesInside(int n) {
    return '$n تمارين';
  }

  @override
  String get exercisesInsideWhy => 'لكل تمرين رسوم متحركة وتعليمات خطوة بخطوة.';

  @override
  String get calculatorsInside => '12 حاسبات';

  @override
  String get calculatorsInsideWhy =>
      '1RM والأقراص ومؤشر كتلة الجسم والسعرات ودهون الجسم وFFMI والإحماء والوزن حسب RPE ونقاط القوة DOTS وWilks، كلها مبنية على معادلات منشورة.';

  @override
  String get mathInside => 'حسابات شفافة';

  @override
  String get mathInsideWhy =>
      'يتم حساب الحجم والأرقام القياسية والمجموعات من بياناتك أنت. لا شيء للزينة فقط.';

  @override
  String get aboutToolsTitle => 'الحاسبات';

  @override
  String get aboutToolsWhy => 'الحد الأقصى لمرة واحدة، الأقراص، السعرات والمزيد، وكل واحدة مع معادلتها.';

  @override
  String get aboutContact => 'التواصل والدعم';

  @override
  String get writeToMe => 'راسلني';

  @override
  String get streakCaps => 'السلسلة';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'أيام', one: 'يوم');
    return '$_temp0';
  }

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get welcomeKicker => 'مرحبًا بك في';

  @override
  String get welcomeBlurb => 'كل شيء يبقى على هاتفك. لا حساب ولا إنترنت ولا دفع.';

  @override
  String get welcomeStart => 'ابدأ';

  @override
  String onbStep(int i, int n) {
    return 'الخطوة $i من $n';
  }

  @override
  String get onbNameTitle => 'ماذا نادِيك؟';

  @override
  String get onbNameHint => 'اسمك الأول';

  @override
  String get onbPhotoAdd => 'أضف صورة';

  @override
  String get onbPhotoChange => 'غيّر الصورة';

  @override
  String get onbPhotoTitle => 'ضع صورة لملفك';

  @override
  String get onbPhotoWhy => 'اختياري. تبقى على هاتفك ويمكنك تغييرها متى شئت من ملفك.';

  @override
  String get onbPhotoLater => 'لاحقًا';

  @override
  String get onbNameWhy => 'يُستخدم فقط لتحيتك. لا يغادر هاتفك أبدًا.';

  @override
  String get onbBodyTitle => 'بعض البيانات';

  @override
  String get onbBodyWhy => 'تُستخدم في الحاسبات. يمكنك تغييرها في الإعدادات في أي وقت.';

  @override
  String get onbGoalTitle => 'كم مرة تتمرن؟';

  @override
  String get onbGoalWhy => 'يحدد هدفك الأسبوعي. كن واقعيًا ولا تبالغ في الطموح.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمارين في الأسبوع',
      one: 'تمرين واحد في الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'كيلوغرام أم رطل؟';

  @override
  String get next => 'التالي';

  @override
  String get back => 'رجوع';

  @override
  String get skip2 => 'تخطَّ';

  @override
  String get madeWithLoveBy => 'صُنع بحب بواسطة';

  @override
  String get sourceCode => 'الكود المصدري';

  @override
  String get suggested => 'مقترح';

  @override
  String get results => 'النتائج';

  @override
  String get noMatches => 'لا يوجد تمرين يطابق هذا البحث.';

  @override
  String get tapToEdit => 'اضغط على القلم لتعديل الإدخال أو سلة المهملات لحذفه.';

  @override
  String get editEntry => 'تعديل';

  @override
  String get editEntryHint => 'صحح التكرارات أو الوزن لأي مجموعة.';

  @override
  String get removeSet => 'حذف المجموعة';

  @override
  String get continueWorkout => 'متابعة';

  @override
  String get continueWorkoutBody =>
      'سيستأنف التمرين مع المجموعات المحددة مسبقًا. عند إنهائه مرة أخرى سيُحفظ بتاريخِه الأصلي.';

  @override
  String get addBodyWidget => 'إضافة أداة خريطة العضلات';

  @override
  String get repsOnly => 'تكرارات فقط';

  @override
  String get repsOnlyHint => 'سجّل هذا التمرين دون وزن.';

  @override
  String get eachSide => 'كل جانب';

  @override
  String get eachSideHint => 'يعمل المؤقت مرة لكل جانب، وتبدأ الراحة بعد الجانبين.';

  @override
  String get useDefaultArt => 'العودة إلى الرسم الافتراضي';

  @override
  String daysShort(int n) {
    return '$n ي';
  }

  @override
  String get focusCard => 'تركيز اليوم';

  @override
  String get autoAdvance => 'الانتقال تلقائيًا إلى التالي';

  @override
  String get keepScreenOn => 'إبقاء الشاشة مضاءة أثناء التمرين';

  @override
  String get hrStrapSetting => 'جهاز قياس نبض القلب';

  @override
  String get hrStrapHint => 'حزام أو ساعة تبث نبض قلبك عبر البلوتوث';

  @override
  String get hrStrapConnect => 'اتصال';

  @override
  String get hrStrapForgetTitle => 'نسيان هذا الجهاز؟';

  @override
  String get hrStrapForgetBody => 'سيتوقف GymMane عن قراءة نبض قلبك أثناء التمارين.';

  @override
  String get hrStrapForget => 'نسيان';

  @override
  String get lockWorkout => 'قفل الشاشة';

  @override
  String get unlockWorkout => 'فتح القفل';

  @override
  String get holdToUnlock => 'اضغط مطولًا لفتح القفل';

  @override
  String get liveChannel => 'تمرين جارٍ';

  @override
  String get liveChannelWhy => 'يعرض التمرين الحالي والمجموعة ومؤقت الراحة أثناء التمرين';

  @override
  String liveSet(int n, int total) {
    return 'المجموعة $n من $total';
  }

  @override
  String get liveResting => 'راحة';

  @override
  String get liveAllDone => 'اكتملت كل المجموعات';

  @override
  String get autoAdvanceHint => 'ينتقل للتالي بعد آخر مجموعة';

  @override
  String get placePlates => 'الأقراص والبار';

  @override
  String get platesAll => 'كل شيء متاح';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n مقاسات', one: 'مقاس واحد');
    return '$_temp0';
  }

  @override
  String get platePairs => 'الأزواج';

  @override
  String plateAchievable(String w) {
    return 'أقرب وزن ممكن: $w';
  }

  @override
  String get autoWarmup => 'ابدأ بمجموعات الإحماء';

  @override
  String get autoWarmupHint => 'يضيف مجموعات إحماء تصاعدية عند فتح التمرين.';

  @override
  String get trainReminder => 'تذكير بالتمرين';

  @override
  String get trainReminderHint => 'تذكير في هذا الوقت، فقط في الأيام التي يكون فيها روتينك مجدولًا.';

  @override
  String get reminderExactTime => 'الوقت بالضبط';

  @override
  String get toastSoundSetting => 'صوت التنبيهات';

  @override
  String get toastSoundHint => 'نغمة خفيفة مع كل تنبيه';

  @override
  String get notifTrainChannel => 'تذكير بالتمرين';

  @override
  String get notifTrainChannelWhy => 'تذكير للتمرن في الأيام التي خططت لها.';

  @override
  String get notifTrainTitle => 'حان وقت التمرين';

  @override
  String get notifTrainBody => 'روتينك بانتظارك.';

  @override
  String get planIntro => 'أنشئ لي روتين تدريب باستخدام التمارين الموجودة في هذه القائمة فقط.';

  @override
  String get planFormat => 'أجب بصيغة JSON فقط، بهذا الشكل:';

  @override
  String get planNothing => 'لا يوجد تمرين في هذا الملف يطابق مكتبتك';

  @override
  String get planFailed => 'هذا الملف ليس روتينًا يمكن لـ GymMane قراءته';

  @override
  String get routineGroup => 'مجموعة';

  @override
  String get newGroup => 'مجموعة جديدة';

  @override
  String get noGroup => 'بدون مجموعة';

  @override
  String get groupNameHint => 'دفع / سحب / أرجل، 5×5…';

  @override
  String get filters => 'عوامل التصفية';

  @override
  String get setsPlannedHint => 'اختر عدد المجموعات لكل تمرين. سيفتح التمرين وكل شيء جاهز.';

  @override
  String get nextTime => 'المرة القادمة';

  @override
  String get nextHold => 'حافظ على نفس الوزن حتى تكمل كل التكرارات';

  @override
  String get bgPhoto => 'صورتك';

  @override
  String get bgPhotoPick => 'اختر صورة';

  @override
  String get bgPhotoChange => 'تغيير الصورة';

  @override
  String get bgPhotoRemove => 'إزالة الصورة';

  @override
  String get bgDim => 'التعتيم';

  @override
  String get dimSoft => 'خفيف';

  @override
  String get dimMedium => 'متوسط';

  @override
  String get dimStrong => 'قوي';

  @override
  String get bgPhotoHint => 'تظهر خلف الواجهة كلها مع تعتيمها للحفاظ على وضوح التطبيق.';

  @override
  String get reminderSmart => 'ذكي';

  @override
  String get reminderFixed => 'وقت ثابت';

  @override
  String get reminderSmartHint =>
      'يستخدم الأيام والأوقات التي تتمرن فيها فعليًا ويبقى صامتًا إذا كنت قد تمرنت في ذلك اليوم بالفعل.';

  @override
  String get reminderSmartEmpty => 'سجّل بضعة تمارين أخرى ليتعلم عاداتك.';

  @override
  String habitFocus(String day) {
    return 'ما تتمرن عليه عادةً يوم $day';
  }

  @override
  String get duplicateRoutine => 'تكرار الروتين';

  @override
  String copySuffix(String name) {
    return '$name (نسخة)';
  }

  @override
  String get saveAsRoutine => 'حفظ كروتين';

  @override
  String get savedAsRoutine => 'تم الحفظ كروتين';

  @override
  String get templates => 'روتينات جاهزة';

  @override
  String get templatesHint => 'روتينات كلاسيكية مبنية من مكتبتك. يمكنك تعديل كل شيء بعدها.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تمت إضافة $n روتينات',
      one: 'تمت إضافة روتين واحد',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'ثلاث تمارين لكامل الجسم أسبوعيًا. مثالي للبداية.';

  @override
  String get tplPpl => 'دفع وسحب وأرجل. ثلاثة أو ستة أيام أسبوعيًا.';

  @override
  String get tplArnold => 'صدر وظهر، أكتاف وذراعان، أرجل. التقسيم الكلاسيكي على ستة أيام.';

  @override
  String get tplUpperlower => 'الجزء العلوي والسفلي، أربعة أيام أسبوعيًا.';

  @override
  String get tplStronglifts => 'تمرينان بالتناوب، خمس مجموعات من خمس تكرارات.';

  @override
  String get tplStartingstrength => 'قرفصاء في كل تمرين، مع تمرينين بالتناوب.';

  @override
  String get tplHome => 'لا شيء سوى عقلة وأرضية.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n أيام', one: 'يوم واحد');
    return '$_temp0';
  }

  @override
  String get logRpe => 'تسجيل الجهد (RPE)';

  @override
  String get rpeHint => '10 = لا يمكن تكرار إضافي؛ 8 = نحو تكرارين احتياطيين.';

  @override
  String get superset => 'سوبر سيت';

  @override
  String get supersetLink => 'ربط بالتالي';

  @override
  String get supersetUnlink => 'فصل عن التالي';

  @override
  String get supersetHint => 'لا راحة بين التمارين المرتبطة، تنتقل مباشرة إلى التالي.';

  @override
  String get jumpSet => 'مجموعة قفز';

  @override
  String get jumpSetHint => 'استرح أيضًا بعد كل تمرين مرتبط، ثم انتقل إلى التالي.';

  @override
  String get jumpSetLink => 'اجعلها مجموعة قفز';

  @override
  String get aiRoutine => 'روتين بالذكاء الاصطناعي';

  @override
  String get aiIntro =>
      'لا يتواصل GymMane مباشرةً مع أي ذكاء اصطناعي. تصدّر قائمة تمارينك وتلصقها في المساعد الذي تستخدمه ثم تستورد رده. لا شيء يغادر هاتفك تلقائيًا.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أسماء غير موجودة في مكتبتك',
      one: 'اسم واحد غير موجود في مكتبتك',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv => 'أي ملف CSV آخر يحتوي على التاريخ والتمرين والتكرارات والوزن';

  @override
  String get importAppsHint =>
      'تُضاف تمارينك إلى ما لديك بالفعل. لا يُستبدل شيء، وتُتخطى التمارين التي استوردتها من قبل.';

  @override
  String get importAskApp => 'تحتاج تطبيقًا آخر؟ اطلب إضافته';

  @override
  String get awardFirstStepName => 'الخطوة الأولى';

  @override
  String get awardFirstStepLine => 'مرحبًا بك في GymMane. هذه هدية لك.';

  @override
  String get awardFirstWorkoutName => 'التمرين الأول';

  @override
  String get awardFirstWorkoutLine => 'تم تسجيل الأول. وهو الأصعب.';

  @override
  String get awardFirstRoutineName => 'الروتين الأول';

  @override
  String get awardFirstRoutineLine => 'لديك الآن خطة يمكنك العودة إليها.';

  @override
  String get awardFirstRecordName => 'الرقم القياسي الأول';

  @override
  String get awardFirstRecordLine => 'تفوقت على أفضل نتيجة لك في تمرين.';

  @override
  String get awardStreak3Name => 'ثلاثة متتالية';

  @override
  String get awardStreak3Line => 'ثلاثة أيام متتالية. هكذا تبدأ العادة.';

  @override
  String get awardTonne1Name => 'طن واحد';

  @override
  String get awardTonne1Line => 'رفعت ألف كيلوغرام إجمالًا عبر مجموعاتك.';

  @override
  String get awardSets100Name => 'مئة مجموعة';

  @override
  String get awardSets100Line => 'أكملت مئة مجموعة، واحدة تلو الأخرى.';

  @override
  String get awardHours10Name => 'عشر ساعات';

  @override
  String get awardHours10Line => 'عشر ساعات من التدريب على العداد.';

  @override
  String get awardWorkouts50Name => 'خمسون تمرينًا';

  @override
  String get awardWorkouts50Line => 'خمسون تمرينًا أصبحت خلفك.';

  @override
  String get awardHours50Name => 'خمسون ساعة';

  @override
  String get awardHours50Line => 'خمسون ساعة قضيتها في التدريب.';

  @override
  String get awardsTitle => 'الميداليات';

  @override
  String get yearTitle => 'سنتك';

  @override
  String get yearBestMonth => 'أفضل شهر';

  @override
  String get yearMonths => 'أشهر';

  @override
  String get awardSpinHint => 'اسحب على الميدالية لتدويرها';

  @override
  String get awardUnlocked => 'تم فتح إنجاز جديد';

  @override
  String get awardNice => 'رائع!';

  @override
  String get awardSaveImage => 'حفظ الصورة';

  @override
  String get awardSaved => 'تم الحفظ في معرض الصور';

  @override
  String get awardStreak7Name => 'سبعة أيام';

  @override
  String get awardStreak7Line => 'أسبوع كامل دون تفويت يوم.';

  @override
  String get awardStreak30Name => 'ثلاثون يومًا';

  @override
  String get awardStreak30Line => 'شهر كامل متواصل. أصبحت عادة الآن.';

  @override
  String get awardWorkouts100Name => 'مئة تمرين';

  @override
  String get awardWorkouts100Line => 'تم تسجيل مئة تمرين من البداية حتى النهاية.';

  @override
  String get awardTonnes100Name => 'مئة طن';

  @override
  String get awardTonnes100Line => 'بلغ مجموع ما رفعته 100,000 كغ.';

  @override
  String get awardSets1000Name => 'ألف مجموعة';

  @override
  String get awardSets1000Line => 'مجموعة تلو الأخرى حتى الألف.';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get pickBadge => 'شارة';

  @override
  String get statWorkouts => 'التمارين';

  @override
  String get statTrained => 'التدريب';

  @override
  String get statSets => 'المجموعات';

  @override
  String get statLifted => 'مرفوع';

  @override
  String get statStreak => 'السلسلة';

  @override
  String get statDays => 'أيام';

  @override
  String get unitHours => 'س';

  @override
  String get unitDays => 'أيام';

  @override
  String get snapshots => 'الصور';

  @override
  String get snapNow => 'التقاط الآن';

  @override
  String get addCover => 'إضافة غلاف';

  @override
  String get addTodayWidget => 'هل تم تمرين اليوم أم لا';

  @override
  String get photosCard => 'صورك';

  @override
  String get handleLabel => 'اسم المستخدم';

  @override
  String get setupTitle => 'املأ هذه البيانات وسيتم ملء بقية الصفحة تلقائيًا';

  @override
  String get setupHint => 'كل رقم هنا يأتي مما تسجله. لا يتم إرسال شيء إلى أي مكان.';

  @override
  String get setupWorkout => 'سجّل تمرينك الأول';

  @override
  String get setupWeight => 'سجّل وزن جسمك';

  @override
  String get setupMeasures => 'خذ قياسات جسمك';

  @override
  String get setupPhoto => 'التقط أول صورة تقدم';

  @override
  String get progressTitle => 'التقدم';

  @override
  String get tileVolume30 => 'الحجم · 30 يومًا';

  @override
  String get tileAddWeight => 'أضف قيمتك';

  @override
  String get heatToneTitle => 'لون الخريطة الحرارية';

  @override
  String get heatToneHint => 'يغير لون الشبكة والجسم فقط.';

  @override
  String get thisWeekTitle => 'هذا الأسبوع';

  @override
  String get momentsEmptyTitle => 'لا يوجد شيء هنا بعد';

  @override
  String get deletePhotoTitle => 'حذف هذه الصورة؟';

  @override
  String get deletePhotoBody => 'سيتم حذفها نهائيًا.';

  @override
  String get awardsEarned => 'مكتسبة';

  @override
  String get awardsLocked => 'مقفلة';

  @override
  String get awardStreak100Name => 'مئة يوم';

  @override
  String get awardWorkouts10Name => 'عشرة تمارين';

  @override
  String get awardWorkouts10Line => 'العشرة الأولى هي التي تصنع الفرق.';

  @override
  String get awardWorkouts365Name => 'ثلاثمئة وخمسة وستون';

  @override
  String get awardWorkouts365Line => 'تمرين لكل يوم من أيام السنة، مسجل واحدًا تلو الآخر.';

  @override
  String get awardFood1Name => 'أول لقمة';

  @override
  String get awardFood1Line => 'سجّلت أول وجبة لك.';

  @override
  String get awardFood7Name => 'أسبوع على الطبق';

  @override
  String get awardFood7Line => 'سجّلت طعامك في سبعة أيام مختلفة.';

  @override
  String get awardWater30Name => 'مروي جيدًا';

  @override
  String get awardWater30Line => 'سجّلت الماء في ثلاثين يومًا مختلفًا.';

  @override
  String get awardFood30Name => 'عادة المطبخ';

  @override
  String get awardFood30Line => 'سجّلت طعامك في ثلاثين يومًا مختلفًا.';

  @override
  String get awardFood100Name => 'حارس الوقود';

  @override
  String get awardFood100Line => 'مئة يوم من الوجبات المسجّلة.';

  @override
  String get awardKm5Name => 'أول 5 كم';

  @override
  String get awardKm5Line => 'خمسة كيلومترات من الكارديو في المجموع.';

  @override
  String get awardKm21Name => 'نصف ماراثون';

  @override
  String get awardKm21Line => 'قطعت 21 كيلومترًا في المجموع.';

  @override
  String get awardKm42Name => 'ماراثون';

  @override
  String get awardKm42Line => 'ماراثون كامل من المسافة، قطعة قطعة.';

  @override
  String get awardKm100Name => 'المئة';

  @override
  String get awardKm100Line => 'مئة كيلومتر خلفك.';

  @override
  String get awardKm250Name => 'طريق طويل';

  @override
  String get awardKm250Line => 'قطعت مئتين وخمسين كيلومترًا.';

  @override
  String get awardStreak365Name => 'سنة كاملة';

  @override
  String get awardStreak365Line => 'سلسلة من 365 يومًا. قلّة من يصلون إلى هنا.';

  @override
  String get awardWorkouts500Name => 'الخمسمئة';

  @override
  String get awardWorkouts500Line => 'سجّلت خمسمئة تمرين.';

  @override
  String get awardWorkouts1000Name => 'الألف';

  @override
  String get awardWorkouts1000Line => 'ألف تمرين. حياة من التدريب.';

  @override
  String get awardTonnes1000Name => 'ألف طن';

  @override
  String get awardTonnes1000Line => 'مليون كيلوغرام رفعتها عبر مجموعاتك.';

  @override
  String get awardHours500Name => 'خمسمئة ساعة';

  @override
  String get awardHours500Line => 'خمسمئة ساعة من التدريب على الساعة.';

  @override
  String get awardRecords100Name => 'صائد الأرقام';

  @override
  String get awardRecords100Line => 'حطّمت مئة رقم شخصي قياسي.';

  @override
  String get awardHeavyDayName => 'يوم ثقيل';

  @override
  String get awardHeavyDayLine => 'عشرة أطنان رفعتها في تمرين واحد.';

  @override
  String get awardEarlyBirdName => 'الطائر المبكر';

  @override
  String get awardEarlyBirdLine => 'خمسة وعشرون تمرينًا بدأتها قبل الساعة 7 صباحًا.';

  @override
  String get awardExercises75Name => 'مستكشف';

  @override
  String get awardExercises75Line => 'تدرّبت على خمسة وسبعين تمرينًا مختلفًا.';

  @override
  String get awardSets10000Name => 'عشرة آلاف';

  @override
  String get awardSets10000Line => 'عشرة آلاف مجموعة أنهيتها، واحدة تلو الأخرى.';

  @override
  String get awardWinterName => 'نسخة الشتاء';

  @override
  String get awardWinterLine => 'خمسة تمارين بين 20 ديسمبر و6 يناير. فقط ما دام الشتاء.';

  @override
  String get festiveSetting => 'عيد الميلاد';

  @override
  String get festiveSettingHint => 'ثلج وقبعة وأضواء حتى 6 يناير';

  @override
  String get festiveEve => 'ليلة عيد الميلاد';

  @override
  String get festiveChristmas => 'يوم عيد الميلاد';

  @override
  String get festiveNewYearsEve => 'ليلة رأس السنة';

  @override
  String get festiveNewYear => 'يوم رأس السنة';

  @override
  String get festiveKings => 'عيد الغطاس';

  @override
  String yearCardTitle(String year) {
    return 'عامك $year';
  }

  @override
  String get awardTonnes10Name => 'عشرة أطنان';

  @override
  String get awardTonnes10Line => 'مرّ عشرة آلاف كيلوغرام بين يديك.';

  @override
  String get awardHours100Name => 'مئة ساعة';

  @override
  String get awardHours100Line => 'مئة ساعة تحت البار، والمؤقت يعمل.';

  @override
  String awardWonOn(String date) {
    return 'تم الحصول عليها في $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'ذهبي',
      'blue': 'أزرق',
      'green': 'أخضر',
      'other': 'شارة',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'منذ $date';
  }

  @override
  String levelShort(int n) {
    return 'المستوى $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمارين حتى المستوى $next',
      one: 'تمرين واحد حتى المستوى $next',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n سم';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'جمر',
      'green': 'أخضر',
      'blue': 'أزرق',
      'mono': 'رمادي',
      'other': 'لون',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n مجموعات';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n من $goal هذا الأسبوع';
  }

  @override
  String momentCount(int n) {
    return '$n صور';
  }

  @override
  String photosSelected(int n) {
    return '$n محددة';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'حذف $n صور؟';
  }

  @override
  String get momentsEmptyHint =>
      'التقط صورة للنادي أو اللوح أو بار محمّل، أي شيء تريد تذكره. تبقى الصور على هاتفك ولا يراها سواك.';

  @override
  String get awardStreak100Line => 'مئة يوم متتالية. لم يعد الأمر دافعًا، بل أصبح عادة.';

  @override
  String get coverLabel => 'الغلاف';

  @override
  String get removeCover => 'إزالة الغلاف';

  @override
  String get startTitle => 'بدء تمرين';

  @override
  String get logTitle => 'تسجيل تمرين';

  @override
  String get logHint => 'بدون مؤقت، فقط أدخل ما فعلته.';

  @override
  String get orStartFrom => 'أو ابدأ بـ';

  @override
  String get pickExercisesOption => 'اختيار تمارين';

  @override
  String get chooseFocusOption => 'اختيار التركيز';

  @override
  String get plannedRoutine => 'مخطط';

  @override
  String get logWorkoutAction => 'تسجيل تمرين';

  @override
  String get logging => 'جارٍ التسجيل';

  @override
  String get placesLabel => 'أماكني';

  @override
  String get undo => 'تراجع';

  @override
  String get deleteSet => 'حذف المجموعة';

  @override
  String get setDeleted => 'حُذفت المجموعة';

  @override
  String get removeWarmup => 'إزالة الإحماء';

  @override
  String get addWeightAction => 'إضافة وزن';

  @override
  String get workoutOverview => 'هذا التمرين';

  @override
  String get allExercisesShort => 'الكل';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total مجموعات';
  }

  @override
  String get nowLabel => 'الآن';

  @override
  String get deleteWorkout => 'حذف التمرين';

  @override
  String get deleteWorkoutBody => 'سيُحذف هذا التمرين وكل مجموعاته من سجلك.';

  @override
  String get themeAuto => 'تلقائي';

  @override
  String get themeAutoHint => 'يتبع هاتفك';

  @override
  String get demoSizeTitle => 'عرض التمرين أثناء التدريب';

  @override
  String get demoLarge => 'كبير';

  @override
  String get demoSmall => 'صغير';

  @override
  String get demoOff => 'مخفي';

  @override
  String get demoLoopTitle => 'حركة العرض';

  @override
  String get demoLoopAlways => 'متكررة';

  @override
  String get demoLoopShort => '10 ثوانٍ';

  @override
  String get demoLoopHint => 'تتحرك نحو 10 ثوانٍ ثم تتوقف عند وضعية البداية. المس العرض لمشاهدته مرة أخرى.';

  @override
  String get alarmStyleTitle => 'عند انتهاء الراحة';

  @override
  String get alarmStyleLoud => 'رنين دائمًا';

  @override
  String get alarmStyleQuiet => 'اتباع الوضع الصامت';

  @override
  String get alarmStyleVibrate => 'اهتزاز فقط';

  @override
  String get alarmStyleHint =>
      '«رنين دائمًا» يستخدم صوت المنبه حتى في الوضع الصامت. «اتباع الوضع الصامت» يستخدم صوت الإشعارات ويهتز فقط عندما يكون الهاتف صامتًا.';

  @override
  String get suggestedPicks => 'مقترحة لك';

  @override
  String get moreOptions => 'خيارات أخرى';

  @override
  String get suggestInWorkouts => 'اقتراحه في التمارين السريعة';

  @override
  String get suggestInWorkoutsHint => 'عند إيقافه لن يظهر في الاقتراحات. يمكنك دائمًا إضافته يدويًا.';

  @override
  String get onbPlaceTitle => 'أين تتمرن؟';

  @override
  String get onbPlaceWhy => 'اختر كل الأماكن التي تتمرن فيها. سنقترح فقط ما يمكنك فعله في كل منها.';

  @override
  String get onbPlaceGear => 'ماذا لديك هناك؟';

  @override
  String distanceCol(String unit) {
    return 'المسافة ($unit)';
  }

  @override
  String get timeCol => 'الوقت';

  @override
  String get timePerSideCol => 'الوقت / جانب';

  @override
  String get timeMinutesTitle => 'الوقت (دقائق)';

  @override
  String get timeSecondsTitle => 'الوقت (ثوانٍ)';

  @override
  String distanceTitle(String unit) {
    return 'المسافة ($unit)';
  }

  @override
  String get holdLabel => 'ثبات';

  @override
  String get stopLabel => 'إيقاف';

  @override
  String startHold(String time) {
    return 'ابدأ · $time';
  }

  @override
  String get exerciseTypeLabel => 'التسجيل حسب';

  @override
  String get typeReps => 'التكرارات والوزن';

  @override
  String get typeTime => 'الوقت';

  @override
  String get typeCardio => 'المسافة والوقت';

  @override
  String get exerciseTypeHint =>
      'الكارديو مثل الجري أو السباحة يسجل المسافة والوقت. تمارين الثبات مثل البلانك تسجل الوقت.';

  @override
  String get howToLabel => 'طريقة الأداء (اختياري)';

  @override
  String get howToHint => 'خطوة في كل سطر';

  @override
  String get editExercise => 'تعديل التمرين';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get noStepsYet => 'لا توجد خطوات بعد. اكتب خطواتك لتتذكر كيف تؤديه.';

  @override
  String get addSteps => 'اكتب الخطوات';

  @override
  String get setTypeRestPause => 'راحة-توقف';

  @override
  String get setTypeNormalInfo => 'مجموعة عادية. تُحتسب في الحجم والأرقام القياسية.';

  @override
  String get setTypeWarmupInfo => 'مجموعات خفيفة للتهيئة. لا تُحتسب في الحجم ولا في الأرقام القياسية.';

  @override
  String get setTypeDropInfo => 'بعد المجموعة مباشرة، خفّف الوزن وتابع دون راحة.';

  @override
  String get setTypeFailureInfo =>
      'استمر حتى لا تستطيع تكرارًا نظيفًا آخر. سجّل التكرارات التي أنجزتها فعلًا.';

  @override
  String get setTypeRestPauseInfo => 'استرح من 10 إلى 20 ثانية بعد المجموعة، ثم أضف بضع تكرارات أخرى.';

  @override
  String get planFormatNotes =>
      'استخدم أسماء التمارين كما تظهر في القائمة تمامًا. الحقول \"sets\" و\"reps\" و\"weight\" (بالوحدة المحددة) و\"rest\" بالثواني و\"days\" اختيارية. \"superset\": true يربط التمرين بالتالي. لعدة أسابيع، اجمع الروتينات داخل \"weeks\" كما في المثال الثاني.';

  @override
  String get planSets => 'تخطيط المجموعات';

  @override
  String get planSetsHint =>
      'اختر النوع والتكرارات والوزن لكل مجموعة. اترك الوزن على «تلقائي» لتبدأ من آخر تمرين.';

  @override
  String get planHintReps => 'اختر نوع كل مجموعة وعدد تكراراتها. «تلقائي» يبدأ من جلستك الأخيرة.';

  @override
  String get planHintTime => 'اختر نوع كل مجموعة ومدتها. «تلقائي» يبدأ من جلستك الأخيرة.';

  @override
  String get planHintTimeWeight => 'اختر نوع كل مجموعة ومدتها ووزنها. «تلقائي» يبدأ من جلستك الأخيرة.';

  @override
  String get planHintCardio => 'اختر مسافة كل مجموعة ومدتها. «تلقائي» يبدأ من جلستك الأخيرة.';

  @override
  String get timeOnly => 'الوقت فقط';

  @override
  String get autoValue => 'تلقائي';

  @override
  String get clearPlan => 'مسح الخطة';

  @override
  String get shareRoutine => 'مشاركة الروتين';

  @override
  String get shareWeek => 'مشاركة أسبوعي';

  @override
  String get shareWeekHint => 'كل روتيناتك واليوم المخصص لكل منها.';

  @override
  String shareMessage(String name) {
    return '$name، افتح الملف باستخدام GymMane لإضافته.';
  }

  @override
  String get importRoutines => 'استيراد روتينات';

  @override
  String get importPasteHint => 'الصق روتينًا هنا: مشارك من GymMane أو رد من ذكاء اصطناعي أو JSON أو CSV.';

  @override
  String get pasteAction => 'لصق';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n روتين',
      few: '$n روتينات',
      two: 'روتينان',
      one: 'روتين واحد',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'استخدام جدوله الأسبوعي أيضًا';

  @override
  String get useTheirScheduleHint => 'الأيام التي يحملها تحل محل ما خططت له في تلك الأيام.';

  @override
  String get addToMyRoutines => 'إضافة إلى روتيناتي';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أُضيف $n روتين',
      few: 'أُضيفت $n روتينات',
      two: 'أُضيف روتينان',
      one: 'أُضيف روتين واحد',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'لا يوجد هنا ما يمكن لـ GymMane استيراده';

  @override
  String get aiStepCopy => 'انسخ الطلب. يحتوي على قائمة تمارينك والتنسيق الذي يقرؤه GymMane.';

  @override
  String get aiStepAsk => 'الصقه في أي ذكاء اصطناعي وقل ما تريد: أيام في الأسبوع، الهدف، عدد الأسابيع.';

  @override
  String get aiStepPaste => 'الصق رده بالأسفل واستورده. لا حاجة لملف.';

  @override
  String get copyForAi => 'نسخ للذكاء الاصطناعي';

  @override
  String get copiedDone => 'تم النسخ';

  @override
  String get aiPasteHint => 'الصق رد الذكاء الاصطناعي هنا';

  @override
  String get importAction => 'استيراد';

  @override
  String get showFormat => 'عرض التنسيق';

  @override
  String get shareAsFile => 'مشاركة كملف';

  @override
  String get recoveryTab => 'التعافي';

  @override
  String recoveryOverall(int pct) {
    return 'الجسم متعافٍ بنسبة $pct%';
  }

  @override
  String get recoveryAllFresh => 'كل شيء متعافٍ. يوم جيد لتمرين أي شيء.';

  @override
  String recoveryStill(String muscles) {
    return 'ما زال يتعافى: $muscles';
  }

  @override
  String get recoveryTired => 'مُجهد';

  @override
  String get recoveryFresh => 'منتعش';

  @override
  String get recoveryHint =>
      'اضغط على عضلة لترى مدى تعافيها. المجموعات الأحدث تُحتسب أكثر، والأصعب (حسب RPE) أكثر بعد.';

  @override
  String recoveryPct(int pct) {
    return 'متعافٍ بنسبة $pct%';
  }

  @override
  String readyInHours(int h) {
    return 'جاهز خلال ~$h س';
  }

  @override
  String get tplAbcd => 'أربعة أيام: صدر وترايسبس، ظهر وبايسبس، أرجل، أكتاف وبطن.';

  @override
  String get tplAbcde => 'خمسة أيام، مجموعة عضلية لكل يوم: صدر، ظهر، أرجل، أكتاف، ذراعان.';

  @override
  String get elapsedCaps => 'المنقضي';

  @override
  String get tapToChange => 'اضغط للتغيير';

  @override
  String get swipeToSkipHint => 'اسحب المؤقت جانبًا لتخطي الراحة.';

  @override
  String get screenLocked => 'الشاشة مقفلة';

  @override
  String get lockedHint => 'اضغط مطولًا على البصمة في الأعلى لفتح القفل';

  @override
  String get liveDoneSet => 'انتهت المجموعة';

  @override
  String get liveSkipRest => 'تخطي الراحة';

  @override
  String get livePause => 'إيقاف مؤقت';

  @override
  String get liveResume => 'استئناف';

  @override
  String get liveNext => 'التالي';

  @override
  String liveUpNext(String name) {
    return 'التالي: $name';
  }

  @override
  String get stickerOpen => 'مشاركة على صورة';

  @override
  String get stickerNoPhoto => 'بدون صورة';

  @override
  String get stickerWorkout => 'تمرين';

  @override
  String get stickerStreak => 'سلسلة';

  @override
  String get stickerDate => 'التاريخ';

  @override
  String get stickerHint => 'اسحبها لتحريكها، واقرص لتغيير حجمها أو تدويرها';

  @override
  String get stickerSaved => 'حُفظت في معرض الصور';

  @override
  String get stickerAnimated => 'متحرك';

  @override
  String get stickerMakingVideo => 'جارٍ إنشاء الفيديو…';

  @override
  String get stickerVideoSaved => 'تم حفظ الفيديو في معرض الصور';

  @override
  String get stickerMotionDraw => 'رسم';

  @override
  String get stickerMotionComet => 'مذنّب';

  @override
  String get stickerWeek => 'هذا الأسبوع';

  @override
  String get getReady => 'استعد';

  @override
  String sideOfTwo(String n) {
    return 'الجانب $n من 2';
  }

  @override
  String get switchSides => 'بدّل الجانب';

  @override
  String get stickerGallery => 'المعرض';

  @override
  String get stickerCamera => 'الكاميرا';

  @override
  String get shareIntroTitle => 'شارك هذا الروتين';

  @override
  String get shareIntroBody =>
      'أرسله إلى شريكك أو صديق أو عائلتك. سيصلهم ملف صغير يُفتح في GymMane ويضيف الروتين بلمسة واحدة، مع مجموعاته وأوزانه.';

  @override
  String get removedFromRoutine => 'أُزيل من الروتين';

  @override
  String get radarTitle => 'آخر 30 يومًا';

  @override
  String get radarHint => 'اعرف أي المناطق تحتاج إلى تمرين أكثر';

  @override
  String get radarEmpty => 'تمرن بضعة أيام لترى توازنك';

  @override
  String get radarBalanced => 'توازن جيد حتى الآن';

  @override
  String radarFocus(String list) {
    return 'يحتاج إلى المزيد: $list';
  }

  @override
  String get countdownReady => 'استعد';

  @override
  String get countdownSkip => 'اضغط للبدء الآن';

  @override
  String get countdownSetting => 'عدّ تنازلي قبل البدء';

  @override
  String get effortSetting => 'سجّل الجهد';

  @override
  String get effortHint =>
      'RPE: ‏10 يعني أنك لا تستطيع تكرارًا آخر، و8 يعني أنه بقي لديك تكراران. RIR يعدّ التكرارات المتبقية. إذا كانت المجموعة تحتوي عليه، يستخدم الحد الأقصى المقدَّر جدول RPE.';

  @override
  String get rirHint => '0 يعني أنك لا تستطيع تكرارًا آخر، و2 يعني أنه بقي لديك تكراران.';

  @override
  String get addWeekWidget => 'إضافة أداة الأسبوع';

  @override
  String get gamificationSetting => 'الميداليات والمستويات';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تكرارًا',
      few: '$n تكرارات',
      two: 'تكراران',
      one: 'تكرار واحد',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'أفضل مجموعة';

  @override
  String get weekStartSetting => 'يبدأ الأسبوع يوم';

  @override
  String get streakByGoalSetting => 'السلسلة حسب الهدف الأسبوعي';

  @override
  String get stepOutOfWorkout => 'إيقاف مؤقت والخروج';

  @override
  String get saveToRoutine => 'حفظ التغييرات في الروتين';

  @override
  String get routineUpdated => 'تم تحديث الروتين';

  @override
  String saveChangesTitle(String name) {
    return 'حفظ التغييرات في $name؟';
  }

  @override
  String get saveChangesBody => 'في المرة القادمة التي تبدأه فيها، سيتضمن الروتين هذه التغييرات.';

  @override
  String get routineOrderChanged => 'ترتيب جديد للتمارين';

  @override
  String get mineOnly => 'من إنشائك';

  @override
  String createNamed(String name) {
    return 'غير موجود؟ أنشئ «$name»';
  }

  @override
  String get orStartWith => 'أو ابدأ بـ';

  @override
  String get warmupFocus => 'الإحماء';

  @override
  String get warmupFocusHint => 'مرونة وتنشيط، بأدوات أو بدونها';

  @override
  String get cardioFocus => 'كارديو';

  @override
  String get cardioFocusHint => 'جري أو دراجة أو تجديف أو حبل، بالمسافة والوقت';

  @override
  String get homeRecommended => 'المقترحات في الرئيسية';

  @override
  String get homeRoutines => 'الروتينات في الرئيسية';

  @override
  String get homeRoutinesHint => 'الأحدث أولًا';

  @override
  String get homeWeekStats => 'هذا الأسبوع في الرئيسية';

  @override
  String get homeWeekStatsHint => 'الحجم والمجموعات والأرقام القياسية لهذا الأسبوع';

  @override
  String get stepsSetting => 'الخطوات من Health Connect';

  @override
  String get stepsSettingHint => 'خطوات اليوم في الرئيسية';

  @override
  String get stepsToday => 'خطوات اليوم';

  @override
  String stepsOfGoal(String goal) {
    return 'من $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '$count خطوة اليوم';
  }

  @override
  String get stepsGoal => 'هدف الخطوات اليومي';

  @override
  String get stepsNoAccess => 'لا يوجد وصول إلى خطواتك';

  @override
  String get stepsGrant => 'اضغط للسماح بذلك في Health Connect';

  @override
  String get stepsInfoRead => 'يقرأ عدد خطواتك فقط. لا يقرأ أي شيء آخر ولا يكتب في Health Connect.';

  @override
  String get stepsInfoLocal => 'تبقى خطواتك على هاتفك. GymMane لا يتصل بالإنترنت أبدًا.';

  @override
  String get stepsInfoOff => 'يمكنك إيقافه متى شئت من الإعدادات أو من Health Connect.';

  @override
  String get stepsManage => 'إدارة الإذن';

  @override
  String get routineDoneToday => 'انتهيت لليوم · عمل رائع';

  @override
  String get trainAgain => 'تمرّن مرة أخرى';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قبل $n يوم',
      one: 'أُنجز أمس',
      zero: 'أُنجز اليوم',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'المؤرشفة';

  @override
  String get archiveExercise => 'أرشفة التمرين';

  @override
  String get restoreExercise => 'استعادة';

  @override
  String get archivedToast => 'تمت أرشفة التمرين';

  @override
  String get archivedToastHint => 'تجده في التمارين › المؤرشفة';

  @override
  String get archivedBanner => 'مؤرشف. لا يظهر في القوائم ولا الاقتراحات، ويبقى سجلك محفوظًا.';

  @override
  String get videoMarksHint => 'أوقف مؤقتًا عند خطوة واضغط الدبوس لتنتقل إليها في المرة القادمة.';

  @override
  String get videoMarkHere => 'حدّد هذه الخطوة هنا';

  @override
  String get sectionGeneral => 'عام';

  @override
  String get sectionTraining => 'التمرين';

  @override
  String get sectionAlerts => 'التذكيرات والمنبّه';

  @override
  String get sectionHome => 'الرئيسية';

  @override
  String get sectionWidgets => 'الأدوات';

  @override
  String get sectionData => 'البيانات والنسخ الاحتياطي';

  @override
  String get multiPlanSetting => 'أكثر من روتين في اليوم';

  @override
  String get multiPlanHint => 'اضغط كل روتين لهذا اليوم. تأتي بالترتيب الذي تضيفها به.';

  @override
  String routineOfDay(int n, int total) {
    return '$n من $total اليوم';
  }

  @override
  String get nextToday => 'التالي اليوم';

  @override
  String get planAboutMe => 'عني:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex، $age سنة، الطول $height، الوزن $weight.';
  }

  @override
  String planDays(int n) {
    return 'أريد التمرين $n أيام في الأسبوع.';
  }

  @override
  String get planNoHistory => 'لم أسجّل أي تمرين بعد: اعتبرني مبتدئًا وكن حذرًا في الحجم والأوزان.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمارين في آخر 30 يومًا.',
      one: 'تمرين واحد في آخر 30 يومًا.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'أفضل المجموعات الأخيرة';

  @override
  String get planAskFirst =>
      'إذا لم تكن تعرف هدفي (قوة أو عضل أو خسارة دهون أو لياقة عامة) أو مدة كل حصة، فاسألني أولًا برسالة قصيرة. بعدها أجب بـ JSON فقط.';

  @override
  String get backToTop => 'العودة للأعلى';

  @override
  String get deleteExerciseTitle => 'حذف هذا التمرين؟';

  @override
  String deleteExerciseBody(String name) {
    return 'سيُزال «$name» من مكتبتك ومن روتيناتك. تبقى مجموعاتك السابقة محفوظة.';
  }

  @override
  String get exportForStravaHint =>
      'ارفعه من المتصفح على strava.com/upload/select (تطبيق Strava لا يستورد الملفات). سيظهر كتمرين أوزان مع مجموعاتك.';

  @override
  String get manualStartTime => 'وقت البدء';

  @override
  String get manualDuration => 'المدة';

  @override
  String get manualDurationUnset => 'أضف المدة';

  @override
  String get stravaRow => 'تصدير إلى Strava';

  @override
  String get stravaBeta => 'تجريبي';

  @override
  String get stravaIntro =>
      'اختر تمرينًا لنقله إلى Strava. ستحصل على ملف .fit: ارفعه من المتصفح على strava.com/upload/select وسيظهر كتمرين أوزان مع مجموعاتك.';

  @override
  String get stravaEmpty => 'لا توجد تمارين للتصدير بعد.';

  @override
  String get tapToPause => 'اضغط للإيقاف المؤقت';

  @override
  String get holdPausedHint => 'متوقف مؤقتًا · اضغط للمتابعة';

  @override
  String get finishHoldNow => 'أنهِ المجموعة الآن';

  @override
  String get barWeightExercise => 'وزن البار أو المزلجة';

  @override
  String get barWeightHint => 'تستخدمه حاسبة الأقراص';

  @override
  String get barWeightCustom => 'مخصص · اضغط لإعادة الضبط';

  @override
  String get groupRename => 'إعادة تسمية المجموعة';

  @override
  String get groupUngroup => 'إزالة المجموعة مع إبقاء الروتينات';

  @override
  String get groupDeleteAll => 'حذف المجموعة وروتيناتها';

  @override
  String groupDeleteTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String groupDeleteBody(String count) {
    return 'سيتم حذف $count. يبقى سجل تمارينك كما هو.';
  }

  @override
  String get tplRr =>
      'الروتين الكلاسيكي من r/bodyweightfitness: الجسم كله ثلاثة أيام في الأسبوع. انتقل إلى المستوى التالي حين يصبح سهلًا.';

  @override
  String get levelUpKicker => 'الخطوة التالية';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps في $name في تمرينين متتاليين. هل أنت مستعد للخطوة التالية؟';
  }

  @override
  String levelUpSwap(String routine) {
    return 'استبدله في $routine';
  }

  @override
  String get levelUpSee => 'شاهد طريقة الأداء';

  @override
  String get levelUpLater => 'ليس الآن';

  @override
  String get levelUpStay => 'سأبقى على هذا';

  @override
  String levelUpSwapped(String name, String routine) {
    return 'أصبح $name في $routine';
  }

  @override
  String get levelUpStayed => 'لن نقترح الترقي في هذا التمرين';

  @override
  String get levelHintsSetting => 'اقتراح الخطوة التالية';

  @override
  String get heatmapLabelsSetting => 'الأيام والأشهر على خريطة النشاط';

  @override
  String get rmPercent => 'النسبة';

  @override
  String rmAtPercent(String pct) {
    return '$pct من حدك الأقصى';
  }

  @override
  String get copyWorkout => 'نسخ كنص';

  @override
  String get goalSet => 'حدّد هدفًا';

  @override
  String get goalTargetReps => 'التكرارات المستهدفة';

  @override
  String goalToGo(String value) {
    return 'بقي $value';
  }

  @override
  String get goalReached => 'تم بلوغ الهدف';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'بقي $n يوم', one: 'بقي يوم واحد');
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'فات الموعد';

  @override
  String get goalDeadline => 'الموعد النهائي';

  @override
  String get goalNoDeadline => 'بلا موعد';

  @override
  String get goalRemove => 'إزالة الهدف';

  @override
  String get exerciseNameMissing => 'أعطه اسمًا';

  @override
  String get aliasesLabel => 'أسماء أخرى (اختياري)';

  @override
  String get aliasesHint => 'أسماء أخرى، مفصولة بفواصل';

  @override
  String alsoCalled(String names) {
    return 'يُعرف أيضًا بـ: $names';
  }

  @override
  String get addToRoutine => 'إضافة إلى روتين';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'في $n روتينات',
      one: 'في روتين واحد',
      zero: 'ليس في أي روتين بعد',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'موجود بالفعل';

  @override
  String get restInRoutine => 'الراحة في هذا الروتين';

  @override
  String get restInRoutineHint => 'نفس راحة التمرين';

  @override
  String get restInRoutineReset => 'هنا فقط · اضغط للإلغاء';

  @override
  String get swapExercise => 'تبديل التمرين';

  @override
  String get swapShort => 'تبديل';

  @override
  String swapHint(String name) {
    return 'بدلًا من $name، لهذا اليوم فقط. عند الانتهاء يمكنك إبقاؤه في الروتين.';
  }

  @override
  String get swapKeepsDone => 'المجموعات التي أنهيتها تبقى؛ والتمرين الجديد يكمل الباقي.';

  @override
  String swapSameMuscle(String muscle) {
    return 'نفس العضلة · $muscle';
  }

  @override
  String get swapDoneBefore => 'قمت به من قبل';

  @override
  String get multiPlanSettingHint => 'أكثر من روتين في نفس يوم الأسبوع';

  @override
  String get levelHintsHint => 'يقترح النسخة الأصعب';

  @override
  String get focusCardHint => 'روتين اليوم في أعلى الصفحة الرئيسية';

  @override
  String get gamificationHint => 'ميداليات ومستوى واحتفال';

  @override
  String get exerciseSettings => 'إعدادات هذا التمرين';

  @override
  String get exerciseSettingsHint => 'الراحة والتدرّج والإحماء والمزيد';

  @override
  String get appIcon => 'أيقونة التطبيق';

  @override
  String get appIconHint => 'كيف يظهر GymMane على شاشتك الرئيسية';

  @override
  String get appIconColors => 'الألوان';

  @override
  String get appIconDesigns => 'التصاميم';

  @override
  String get appIconNote => 'قد تحتاج الشاشة الرئيسية بضع ثوانٍ لإظهار التغيير.';

  @override
  String get appIconDefault => 'الأصلية';

  @override
  String get appIconLight => 'فاتحة';

  @override
  String get appIconSand => 'رملي';

  @override
  String get appIconGraphite => 'جرافيت';

  @override
  String get appIconSage => 'مريمية';

  @override
  String get appIconNight => 'ليل';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'ميدالية';

  @override
  String get appIconGlass => 'زجاج';

  @override
  String get appIconStopwatch => 'ساعة إيقاف';

  @override
  String get appIconMarble => 'رخام';

  @override
  String get nfcRow => 'ملصق NFC';

  @override
  String get nfcRowHint => 'قرّب هاتفك لترى تمرين اليوم';

  @override
  String get nfcTitle => 'ملصق NFC';

  @override
  String get nfcSubtitle => 'ملصق واحد لكل أيام الأسبوع';

  @override
  String get nfcPoint1 => 'تمرين اليوم جاهز';

  @override
  String get nfcPoint1Body => 'قرّب هاتفك فيُفتح روتين اليوم مع تمارينه. تبدأه أنت متى كنت مستعدًا.';

  @override
  String get nfcPoint2 => 'في أيام الراحة يخبرك';

  @override
  String get nfcPoint2Body => 'إذا كان اليوم يوم راحة فسترى ذلك، ويمكنك التمرّن على أي حال إن أردت.';

  @override
  String get nfcPoint3 => 'يُكتب مرة واحدة';

  @override
  String get nfcPoint3Body => 'غيّر خطتك متى شئت: الملصق يفتح دائمًا ما هو مقرّر لذلك اليوم.';

  @override
  String get nfcUse => 'استخدام الملصق';

  @override
  String get nfcUseHint => 'عند إطفائه، لا يفعل تقريب الملصق شيئًا';

  @override
  String get nfcWrite => 'كتابة ملصق';

  @override
  String get nfcOn => 'مفعّل';

  @override
  String get nfcOff => 'مطفأ';

  @override
  String get todayRestBody => 'الراحة جزء من الخطة. عضلاتك تنمو وأنت تتعافى.';

  @override
  String get todayNotNow => 'ليس الآن';

  @override
  String get nfcWaitTitle => 'قرّب الملصق من هاتفك';

  @override
  String get nfcWaitBody => 'ضعه على ظهر الهاتف قرب الكاميرا حتى يهتز.';

  @override
  String get nfcTip => 'يصلح أي ملصق NTAG213 أو 215 أو 216. إنها الأكثر شيوعًا وثمنها زهيد جدًا.';

  @override
  String get nfcDoneTitle => 'الملصق جاهز';

  @override
  String get nfcDoneBody => 'ألصقه حيث تراه عند وصولك: حقيبة النادي أو القارورة أو الخزانة.';

  @override
  String get nfcOffTitle => 'NFC مطفأ';

  @override
  String get nfcOffBody => 'شغّل NFC من إعدادات الهاتف لكتابة الملصق.';

  @override
  String get nfcOpenSettings => 'فتح الإعدادات';

  @override
  String get nfcFailTitle => 'تعذّرت الكتابة';

  @override
  String get nfcErrLocked => 'هذا الملصق مقفل ولا يمكن الكتابة عليه.';

  @override
  String get nfcErrSmall => 'لا يتّسع على هذا الملصق. استخدم NTAG213 أو أكبر.';

  @override
  String get nfcErrLost => 'تحرّك الملصق قبل الانتهاء. أبقه ثابتًا وحاول مرة أخرى.';

  @override
  String get nfcErrUnsupported => 'هذا الملصق غير مدعوم. استخدم NTAG213 أو 215 أو 216.';

  @override
  String get nfcRetry => 'حاول مرة أخرى';

  @override
  String get raceTitle => 'مقابل جلستك الأخيرة';

  @override
  String raceSince(String date) {
    return 'مقارنةً بـ $date';
  }

  @override
  String get raceAhead => 'أنت متقدّم';

  @override
  String get raceBehind => 'ما زلت تلحق';

  @override
  String get raceEven => 'متعادلان';

  @override
  String get raceToday => 'اليوم';

  @override
  String get raceThen => 'آنذاك';

  @override
  String get raceHint => 'تُقارن المجموعات نفسها فقط: إذا أنهيت 2، فمع أول 2 لك في ذلك اليوم.';

  @override
  String get placeActiveNow => 'أنت هنا';

  @override
  String get placeTapToUse => 'اضغط للتمرن هنا';

  @override
  String get intervalDays => 'أيام';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target أيام';
  }

  @override
  String get toolNameRpe => 'الوزن حسب RPE';

  @override
  String get toolTitleRpe => 'الوزن حسب RPE';

  @override
  String get toolDescRpe => 'أي وزن للجهد الذي تريده';

  @override
  String get toolNameDots => 'مستوى القوة';

  @override
  String get toolTitleDots => 'مستوى القوة (DOTS)';

  @override
  String get toolDescDots => 'قوتك بالنسبة لوزنك';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'لـ $reps تكرارات عند RPE $rpe';
  }

  @override
  String get rpeYourSet => 'مجموعة أنهيتها للتو';

  @override
  String get rpeGoal => 'ما تريد فعله';

  @override
  String rpeOneRmLine(String value) {
    return 'الحد الأقصى المقدّر: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 يعني أنك لم تستطع تكرارًا آخر؛ 8 يعني أنه بقي لديك اثنان.';

  @override
  String get dotsBestLifts => 'أفضل أرقامك';

  @override
  String get dotsSquat => 'القرفصاء';

  @override
  String get dotsBench => 'ضغط البنش';

  @override
  String get dotsDeadlift => 'الرفعة الميتة';

  @override
  String dotsTotalLine(String value) {
    return 'المجموع: $value';
  }

  @override
  String get dotsExplain =>
      'يقارن قوتك بقوة أي شخص مهما كان وزنه. استخدم أفضل تكرار واحد لك أو الحد الأقصى المقدّر.';

  @override
  String get dotsLevel0 => 'مبتدئ';

  @override
  String get dotsLevel1 => 'متوسط';

  @override
  String get dotsLevel2 => 'متقدم';

  @override
  String get dotsLevel3 => 'متقدم جدًا';

  @override
  String get dotsLevel4 => 'نخبة';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'نقاط Wilks';

  @override
  String get toolDescWilks => 'النقاط الكلاسيكية لرفع القوة';

  @override
  String get wilksExplain =>
      'المعادلة الكلاسيكية لرفع القوة. حلّت DOTS محلها في 2020، لكن كثيرًا من البطولات والتصنيفات ما زالت تستخدمها.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'مؤشر الكتلة الخالية من الدهون';

  @override
  String get toolDescFfmi => 'كمية العضل بالنسبة لطولك';

  @override
  String get ffmiBodyFat => 'دهون الجسم';

  @override
  String ffmiLeanLine(String value) {
    return 'الكتلة الخالية من الدهون: $value';
  }

  @override
  String get ffmiExplain =>
      'مثل مؤشر كتلة الجسم لكن بدون الدهون: يحسب كتلتك الخالية من الدهون فقط، ومعدّل حسب طولك لتكون المقارنة عادلة بين الطوال والقصار.';

  @override
  String get ffmiLevel0 => 'أقل من المتوسط';

  @override
  String get ffmiLevel1 => 'متوسط';

  @override
  String get ffmiLevel2 => 'فوق المتوسط';

  @override
  String get ffmiLevel3 => 'ممتاز';

  @override
  String get ffmiLevel4 => 'استثنائي';

  @override
  String get rpeEffortLabel => 'الجهد (RPE)';

  @override
  String get restRowHint => 'بين المجموعات، إن لم يكن للتمرين وقته الخاص';

  @override
  String get effortRowHint => 'سجّل RPE أو RIR في كل مجموعة';

  @override
  String get countdownHint => '3، 2، 1 قبل أول مجموعة';

  @override
  String get keepScreenOnHint => 'تبقى الشاشة مضاءة أثناء التمرين';

  @override
  String get librePodsHrmSetting => 'التحكم بنبض AirPods عبر LibrePods';

  @override
  String get librePodsHrmHint =>
      'يبدأ قياس النبض على AirPods Pro 3 مع التمرين، ويعرضه مباشرة ويوقفه في النهاية';

  @override
  String get librePodsHrmMissing => 'LibrePods غير مثبّت، لذا لا يفعل هذا شيئًا بعد';

  @override
  String get demoSizeRowHint => 'رسم التمرين أثناء الحصة';

  @override
  String get demoLoopRowHint => 'هل تتكرر الحركة أم تتوقف';

  @override
  String get trainReminderRowHint => 'تذكير في أيام تمرينك';

  @override
  String get alarmSoundRowHint => 'ما يرن عند انتهاء الراحة';

  @override
  String get alarmStyleRowHint => 'هل يرن في الوضع الصامت';

  @override
  String get recommendedRowHint => 'تمارين نقترحها في الرئيسية';

  @override
  String get weightStepSetting => 'خطوة الوزن';

  @override
  String get weightStepHint => 'ما تضيفه زرّا − و+';

  @override
  String get prBestWorkout => 'أفضل تمرين';

  @override
  String get mergeExercise => 'دمج';

  @override
  String mergeExerciseInto(String name) {
    return 'دمج $name في…';
  }

  @override
  String get mergeExerciseTitle => 'دمج التمارين؟';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'ينتقل كل سجل «$from» إلى «$to». يبقى «$from» في مكتبتك. لا يمكن التراجع عن ذلك.';
  }

  @override
  String get mergedToast => 'تم دمج السجل';

  @override
  String get nutrition => 'التغذية';

  @override
  String get nutritionHomeEmpty => 'الماء والبروتين والسعرات';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein غ بروتين';
  }

  @override
  String get nutritionToday => 'اليوم';

  @override
  String get nutritionYesterday => 'أمس';

  @override
  String get nutritionGoals => 'أهداف اليوم';

  @override
  String get kcalLabel => 'السعرات';

  @override
  String get kcalOver => 'زيادة';

  @override
  String get waterLabel => 'الماء';

  @override
  String get waterDone => 'تم بلوغ الهدف';

  @override
  String get waterCustom => 'كمية أخرى';

  @override
  String get glassSize => 'حجم الكوب';

  @override
  String get supplementsLabel => 'المكملات';

  @override
  String get supplementsEmpty => 'اضغط على واحد لإضافته، أو + لإضافة مكملك.';

  @override
  String get addSupplement => 'مكمل جديد';

  @override
  String get supplementNameHint => 'كرياتين، فيتامين د…';

  @override
  String removeSupplementTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get removeSupplementBody => 'تُحذف معه الأيام التي علّمته فيها.';

  @override
  String get suppCreatine => 'كرياتين';

  @override
  String get suppVitaminD => 'فيتامين د';

  @override
  String get suppOmega3 => 'أوميغا 3';

  @override
  String get suppMagnesium => 'مغنيسيوم';

  @override
  String get suppMultivitamin => 'فيتامينات متعددة';

  @override
  String get suppCaffeine => 'كافيين';

  @override
  String get myFoods => 'أطعمتي';

  @override
  String get newFood => 'طعام جديد';

  @override
  String get editFood => 'تعديل الطعام';

  @override
  String get foodNameHint => 'واي بروتين، شوفان، خبز…';

  @override
  String get servingLabel => 'الحصة';

  @override
  String get servingHint => '1 مغرفة · 30 غ';

  @override
  String get perServing => 'لكل حصة';

  @override
  String get servingsLabel => 'حصص';

  @override
  String get foodPhotoHint => 'على خلفية سادة يتحول إلى ملصق.';

  @override
  String get cutoutWorking => 'جارٍ القص…';

  @override
  String get cutoutTry => 'قص';

  @override
  String get cutoutKeep => 'الصورة كاملة';

  @override
  String deleteFoodTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get deleteFoodBody => 'سيُحذف من أطعمتك. ما سجلته يبقى.';

  @override
  String get mealBreakfast => 'الفطور';

  @override
  String get mealLunch => 'الغداء';

  @override
  String get mealDinner => 'العشاء';

  @override
  String get mealSnacks => 'وجبات خفيفة';

  @override
  String get nothingLogged => 'لا شيء مسجل بعد.';

  @override
  String addToMeal(String meal) {
    return 'إضافة إلى $meal';
  }

  @override
  String get quickAdd => 'إضافة سريعة';

  @override
  String get quickAddHint => 'الأرقام فقط، دون حفظ طعام.';

  @override
  String get quickAddName => 'ماذا كان؟ (اختياري)';

  @override
  String get logFood => 'إضافة';

  @override
  String loggedToast(String meal) {
    return 'أُضيف إلى $meal';
  }

  @override
  String get entryRemoved => 'تم الحذف';

  @override
  String get goalsFromProfile => 'احسب من ملفي';

  @override
  String get goalsFromProfileHint => 'السعرات من ملفك، و1.8 غ بروتين و35 مل ماء لكل كغ من الوزن.';

  @override
  String get kcalEaten => 'المأكول';

  @override
  String get kcalRemaining => 'المتبقي';

  @override
  String waterTapHint(String amount) {
    return 'اضغط على الكوب: + $amount';
  }

  @override
  String get shakeEmpty => 'اضغط لاختيار مشروبك';

  @override
  String shakeTapHint(String name) {
    return 'اضغط: + $name';
  }

  @override
  String get shakePick => 'مشروب البروتين';

  @override
  String get shakePickHint => 'اضغط على الكوب فيُسجَّل دفعة واحدة.';

  @override
  String get proteinLetter => 'ب';

  @override
  String get carbsLetter => 'ك';

  @override
  String get fatLetter => 'د';

  @override
  String get addBurnedLabel => 'إضافة السعرات المحروقة';

  @override
  String get addBurnedHint => 'تُقدَّر السعرات المحروقة من مدة تمرينك ووزنك.';

  @override
  String get amountLabel => 'الكمية';

  @override
  String amountIn(String unit) {
    return 'الكمية ($unit)';
  }

  @override
  String get bodyweightLabel => 'الوزن';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم نسخ $count أطعمة',
      one: 'تم نسخ طعام واحد',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'ما سجلته يبقى كما هو.';

  @override
  String get fiberLabel => 'الألياف';

  @override
  String get sugarLabel => 'السكر';

  @override
  String get sodiumLabel => 'الصوديوم';

  @override
  String get foodDatabase => 'قاعدة الأطعمة';

  @override
  String get kcalBurned => 'المحروق';

  @override
  String get mealOptions => 'خيارات الوجبة';

  @override
  String get moreNutrients => 'الألياف والسكر والصوديوم';

  @override
  String ofGoal(int goal, String unit) {
    return 'من $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'لكل 100 $unit';
  }

  @override
  String get perServingShort => 'لكل حصة';

  @override
  String get foodCategory => 'الفئة';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count قطع', one: 'قطعة واحدة');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شرائح',
      one: 'شريحة واحدة',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مغارف',
      one: 'مغرفة واحدة',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملاعق كبيرة',
      one: 'ملعقة كبيرة',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملاعق صغيرة',
      one: 'ملعقة صغيرة',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count أكواب', one: 'كوب واحد');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count كؤوس', one: 'كأس واحدة');
    return '$_temp0';
  }

  @override
  String get recentFoods => 'الأخيرة';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count أطعمة', one: 'طعام واحد');
    return '$_temp0';
  }

  @override
  String get renameLabel => 'إعادة التسمية';

  @override
  String get repeatFrom => 'كرّر من';

  @override
  String get repeatNone => 'لا يوجد شيء مسجل لهذه الوجبة في أيام أخرى بعد.';

  @override
  String get restDayGoals => 'أهداف مختلفة في أيام الراحة';

  @override
  String get trainingDays => 'أيام التمرين';

  @override
  String get restDays => 'أيام الراحة';

  @override
  String get trainingDay => 'يوم تمرين';

  @override
  String get saveAsMeal => 'حفظ كوجبة';

  @override
  String get savedMealNameHint => 'مثلاً: الفطور المعتاد';

  @override
  String get savedMealToast => 'تم حفظ الوجبة';

  @override
  String get savedMeals => 'الوجبات المحفوظة';

  @override
  String get searchFoodsHint => 'ابحث عن طعام';

  @override
  String get searchFoodsEmpty => 'ابحث بين أكثر من 500 طعام بالصور، أو أنشئ أطعمتك.';

  @override
  String searchFoodsNone(String query) {
    return 'لا نتائج لـ «$query». أنشئه كطعام خاص بك.';
  }

  @override
  String get servingWeight => 'غرام';

  @override
  String get weekAverage => 'هذا الأسبوع';

  @override
  String get weekAvgEnergy => 'المتوسط اليومي';

  @override
  String get weekAvgProtein => 'البروتين يومياً';

  @override
  String get weekEnergyOnTarget => 'السعرات ضمن الهدف';

  @override
  String get weekProteinOnTarget => 'البروتين ضمن الهدف';

  @override
  String weekProteinAvg(int grams) {
    return '$grams غ بروتين يومياً';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met من $days أيام ضمن الهدف';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أيام مسجلة',
      one: 'يوم واحد مسجل',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'لا شيء مسجل بعد';

  @override
  String get weekOnTargetHint => 'ضمن الهدف: السعرات في حدود 10% من الهدف و90% على الأقل من البروتين.';

  @override
  String get weightGoalLabel => 'الوزن المستهدف';

  @override
  String weightGoalTitle(String unit) {
    return 'الوزن المستهدف ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'الهدف $weight';
  }

  @override
  String get weightGoalNone => 'اضغط مطولاً لتحديد هدف';

  @override
  String get weightGoalReached => 'تم بلوغ الهدف';

  @override
  String weightToLose(String weight) {
    return 'باقٍ $weight للنزول';
  }

  @override
  String weightToGain(String weight) {
    return 'باقٍ $weight للزيادة';
  }

  @override
  String get aminoHis => 'الهستيدين';

  @override
  String get aminoIle => 'الأيزوليوسين';

  @override
  String get aminoLeu => 'الليوسين';

  @override
  String get aminoLys => 'الليسين';

  @override
  String get aminoSaa => 'الميثيونين';

  @override
  String get aminoAaa => 'الفينيل ألانين';

  @override
  String get aminoThr => 'الثريونين';

  @override
  String get aminoTrp => 'التريبتوفان';

  @override
  String get aminoVal => 'الفالين';

  @override
  String get animalProtein => 'بروتين حيواني';

  @override
  String get proteinQuality => 'جودة البروتين';

  @override
  String get qualityComplete => 'كامل';

  @override
  String get qualityAlmost => 'شبه كامل';

  @override
  String get qualityIncomplete => 'غير كامل';

  @override
  String get qualityNoData => 'لا توجد بيانات بعد';

  @override
  String get qualityNoDataHint => 'سجّل أطعمة من القاعدة لترى أحماضك الأمينية.';

  @override
  String get qualityAllCovered => 'الأحماض الأمينية الأساسية التسعة مغطاة كلها.';

  @override
  String qualityLimiting(String amino) {
    return 'ينقصك $amino. اجمعه مع أطعمة غنية به.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'محسوب على $pct% من بروتينك: أطعمتك الخاصة بلا بيانات أحماض أمينية.';
  }

  @override
  String get fatTypes => 'أنواع الدهون';

  @override
  String get fatSaturated => 'مشبعة';

  @override
  String get fatMono => 'أحادية';

  @override
  String get fatPoly => 'متعددة';

  @override
  String satLimitLine(String grams, int limit) {
    return 'المشبعة $grams غ من حد أقصى $limit غ (10% من السعرات)';
  }

  @override
  String get sugarSodium => 'السكر والصوديوم';

  @override
  String get shakeCard => 'مشروب البروتين';

  @override
  String get mealOther => 'وجبة';

  @override
  String get mealAdd => 'إضافة وجبة';

  @override
  String get mealAddHint => 'مثلاً: قبل التمرين';

  @override
  String get mealsOfDay => 'وجبات اليوم';

  @override
  String get mealsHint => 'أنشئ ما تشاء منها. عند حذف وجبة ينتقل ما فيها إلى التي فوقها.';

  @override
  String get trackersTitle => 'تخصيص';

  @override
  String get trackersHint => 'اترك فقط ما تريد متابعته.';

  @override
  String get trackersDaily => 'ملخص اليوم';

  @override
  String get trackersDetail => 'بالتفصيل';

  @override
  String get trackersCards => 'البطاقات';

  @override
  String get prepTitle => 'تحضير الوجبات';

  @override
  String get prepNewShort => 'دفعة جديدة';

  @override
  String get prepNew => 'دفعة جديدة';

  @override
  String get prepEdit => 'تعديل الدفعة';

  @override
  String get prepHint => 'سجّل القدر كله مرة واحدة ثم كُل منه شيئاً فشيئاً.';

  @override
  String get prepEmpty => 'طبخت لعدة أيام؟ سجّله مرة واحدة، ثم قل فقط كم أكلت من المتبقي.';

  @override
  String get prepNameHint => 'مثلاً: دجاج بالأرز';

  @override
  String get prepDefaultName => 'دفعة';

  @override
  String get prepIngredients => 'المكونات';

  @override
  String get prepAddIngredient => 'إضافة مكوّن';

  @override
  String get prepCookedWeight => 'الوزن بعد الطهي';

  @override
  String prepCookedHint(String grams) {
    return 'زِن القدر بعد الطهي لأرقام دقيقة. إن تُرك فارغاً يُستخدم الوزن النيء ($grams غ).';
  }

  @override
  String get prepNeedWeight => 'أدخل الوزن بعد الطهي: بعض المكونات بلا غرامات.';

  @override
  String prepLeftOf(String left, String total) {
    return 'تبقّى $left من $total';
  }

  @override
  String get prepOfWhatsLeft => '% من المتبقي';

  @override
  String get prepAll => 'الكل';

  @override
  String prepLogAmount(String grams) {
    return 'سجّل $grams';
  }

  @override
  String get prepWeighLeft => 'زِن المتبقي';

  @override
  String get prepFinished => 'انتهت هذه الدفعة.';

  @override
  String get approxValues => 'تقريبي';

  @override
  String get editValues => 'تعديل القيم';

  @override
  String get editValuesHint => 'يغيّر هذا الإدخال فقط. لتصحيح الطعام للمرات القادمة عدّله من أطعمتي.';

  @override
  String get editLibraryHint => 'يُحفظ كطعام خاص بك بالصورة نفسها';

  @override
  String per100Line(String energy, String unit) {
    return '$energy لكل 100 $unit';
  }

  @override
  String get rawLabel => 'نيء';

  @override
  String get cookedLabel => 'مطهو';

  @override
  String get rawHint => 'الوزن قبل الطهي';

  @override
  String cookedHint(String factor) {
    return 'الوزن بعد الطهي (×$factor من الوزن النيء)';
  }

  @override
  String get servingsUnit => 'حصص';

  @override
  String logAmount(String energy) {
    return 'سجّل · $energy';
  }

  @override
  String get catFruit => 'فواكه';

  @override
  String get catVeg => 'خضار';

  @override
  String get catMeat => 'لحوم';

  @override
  String get catFish => 'أسماك';

  @override
  String get catEgg => 'بيض';

  @override
  String get catDairy => 'ألبان';

  @override
  String get catGrain => 'حبوب';

  @override
  String get catBakery => 'خبز';

  @override
  String get catLegume => 'بقوليات';

  @override
  String get catNut => 'مكسرات';

  @override
  String get catOil => 'زيوت';

  @override
  String get catPantry => 'مؤونة';

  @override
  String get catDrink => 'مشروبات';

  @override
  String get catSauce => 'صلصات';

  @override
  String get catSpice => 'بهارات';

  @override
  String get searchFoodsPrompt => 'ماذا أكلت؟';

  @override
  String get shelfEmpty => 'ابحث عن طعام أو صوّر طعامك: ستظهر هنا الأطعمة التي تسجلها أكثر.';

  @override
  String get repeatEntry => 'كرّر';

  @override
  String get notifSuppChannel => 'المكملات';

  @override
  String get notifSuppChannelWhy => 'تذكير يومي بتناول مكملاتك';

  @override
  String get energySplit => 'من أين تأتي السعرات';

  @override
  String get typicalServing => 'الحصة المعتادة';

  @override
  String cookedYieldLine(String factor) {
    return 'يزن $factor× وزنه نيئًا';
  }

  @override
  String get readyDishes => 'الأطباق';

  @override
  String weightLastLine(String weight) {
    return 'آخر وزن $weight';
  }

  @override
  String get proteinAnimalShort => 'حيواني';

  @override
  String get proteinPlantShort => 'نباتي';

  @override
  String kcalFromMacros(String value) {
    return 'هذه العناصر الكبرى تعادل نحو $value';
  }

  @override
  String get useValue => 'استخدام';

  @override
  String get suppRowHint => 'اضغط للتأشير · اضغط مطولًا للتفاصيل';

  @override
  String get suppPhoto => 'صورة';

  @override
  String get suppDose => 'الجرعة';

  @override
  String get suppDoseHint => '5 غ، كبسولتان…';

  @override
  String get suppRemind => 'ذكّرني';

  @override
  String mealPlanDefault(int n) {
    return 'خطة $n';
  }

  @override
  String get mealPlansTitle => 'خطط الوجبات';

  @override
  String get mealPlanNew => 'خطة جديدة';

  @override
  String fromPlan(String name) {
    return 'من $name';
  }

  @override
  String get logPlan => 'تسجيل';

  @override
  String get planFromDay => 'نسخ هذا اليوم';

  @override
  String get planNewHint => 'خطط لأيامك كما تخطط لروتيناتك، ثم سجّل وجبة كاملة بلمسة واحدة.';

  @override
  String get planLogDay => 'تسجيل الوجبات الفارغة';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم تسجيل $n طعام',
      many: 'تم تسجيل $n طعامًا',
      few: 'تم تسجيل $n أطعمة',
      two: 'تم تسجيل طعامين',
      one: 'تم تسجيل طعام واحد',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'بلا خطة';

  @override
  String get planWeekHint => 'اضغط على يوم لتمنحه خطة.';

  @override
  String get planDuplicate => 'تكرار';

  @override
  String planDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get planDeleteBody => 'تبقى روتيناتك. يُحذف هذا الأسبوع المحفوظ فقط.';

  @override
  String get sectionBeta => 'تجريبي';

  @override
  String get nutritionBeta => 'التغذية';

  @override
  String get nutritionBetaHint => 'وجبات وماء ومكملات';

  @override
  String get nutritionAboutTitle => 'حول التغذية';

  @override
  String get nutritionAboutSub => 'ما هي، وما لن تكونه أبدًا.';

  @override
  String get nutritionAboutWhatTitle => 'جزء من تمرينك';

  @override
  String get nutritionAboutWhat =>
      'طريقة بسيطة لتسجيل وجباتك والماء والبروتين والمكملات بجانب تمارينك. GymMane تطبيق للصالة الرياضية أولًا: التغذية موجودة لتجمع كل شيء في مكان واحد، لا لتحل محل تطبيق حمية.';

  @override
  String get nutritionAboutScanTitle => 'لا ماسح ضوئي، أبدًا';

  @override
  String get nutritionAboutScan =>
      'مسح الباركود وتعبئة كل التفاصيل تلقائيًا سيكون مريحًا. لكن ذلك يحتاج إلى الإنترنت وقاعدة بيانات ضخمة للأطعمة على الإنترنت، وما تأكله ينتهي على خوادم غيرك. هذه البيانات تكشف متى تأكل وماذا تأكل وكيف تعتني بجسمك، ويمكن استخدامها للإعلانات أو أن تصل إلى شركات كبرى. لهذا لا يوجد ماسح ضوئي، ولن يوجد.';

  @override
  String get nutritionAboutLocalTitle => 'كل شيء على هاتفك';

  @override
  String get nutritionAboutLocal =>
      'يأتي التطبيق بأكثر من 500 طعام مع صورها. يمكنك إضافة أطعمتك، وتغيير صورها، وتعديل قيمها. كل شيء يبقى على هاتفك، مثل بقية GymMane.';

  @override
  String get nutritionAboutBetaTitle => 'ما زالت تجريبية';

  @override
  String get nutritionAboutIdeasTitle => 'أفكار واقتراحات';

  @override
  String get nutritionAboutBeta =>
      'إذا افتقدت شيئًا، فاقترحه على GitHub. ما عدا الماسح الضوئي أو قاعدة أطعمة أكبر: فإلى جانب خصوصيتك، سيصبح التطبيق أثقل بكثير. لا تحتاج إلى التغذية؟ أوقفها من الإعدادات، وتبقى بياناتك.';

  @override
  String get nutritionAboutSuggest => 'اقترح فكرة';

  @override
  String get betaAboutTitle => 'عن النسخة التجريبية';

  @override
  String get betaAboutWhyTitle => 'لماذا هي تجريبية';

  @override
  String get betaAboutWhy =>
      'المسارات والاستشفاء تعمل بالفعل، لكنهما حديثتان. قد تتغير بعض الشاشات والتفاصيل أثناء صقلهما.';

  @override
  String get betaAboutDataTitle => 'بياناتك بأمان';

  @override
  String get betaAboutData =>
      'ما تسجّله هنا يُحفظ مثل بقية البيانات ويدخل في نسختك الاحتياطية. إيقاف التجريبية يخفيها فقط: بياناتك تبقى.';

  @override
  String get betaAboutNextTitle => 'ما القادم';

  @override
  String get betaAboutNext =>
      'تتحسن مع كل إصدار، بفضل ما تخبرني به أيضًا. وحين تصبح مكتملة تخرج من التجريبية، تمامًا مثل التغذية.';

  @override
  String get betaAboutIdeas => 'وجدت شيئًا غريبًا أو تفتقد ميزة؟ أخبرني على GitHub وسأضيفها إلى القائمة.';

  @override
  String get nutritionAboutOk => 'فهمت';

  @override
  String get planShare => 'مشاركة';

  @override
  String get planImport => 'استيراد خطة';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم استيراد $n خطة',
      many: 'تم استيراد $n خطة',
      few: 'تم استيراد $n خطط',
      two: 'تم استيراد خطتين',
      one: 'تم استيراد خطة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'هذا الملف لا يحتوي على خطط وجبات.';

  @override
  String get planMoveUp => 'نقل للأعلى';

  @override
  String get planMoveDown => 'نقل للأسفل';

  @override
  String get cutoutEdit => 'تحسين القصّ';

  @override
  String get cutoutEditHint =>
      'اسحب للمسح أو للاستعادة. اضغط على منطقة لإزالتها أو إعادتها كاملة. باعد بين إصبعيك للتكبير.';

  @override
  String get cutoutErase => 'مسح';

  @override
  String get cutoutRestore => 'استعادة';

  @override
  String get cutoutReset => 'العودة إلى التلقائي';

  @override
  String get cutoutByHand => 'القص يدويًا';

  @override
  String notifSuppTitleFor(String names) {
    return 'حان وقت تناول: $names';
  }

  @override
  String get notifSuppTap => 'أشّر عليه في GymMane بعد أن تتناوله.';

  @override
  String get suppNoneToday => 'لا شيء لتتناوله اليوم.';

  @override
  String get suppOtherDays => 'أيام أخرى';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'كل $n يوم',
      many: 'كل $n يومًا',
      few: 'كل $n أيام',
      two: 'كل يومين',
      one: 'كل يوم',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'كل يوم';

  @override
  String suppFromDate(String date) {
    return 'من $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'حتى $date';
  }

  @override
  String get suppSomeDays => 'بعض الأيام';

  @override
  String get suppEveryShort => 'كل X أيام';

  @override
  String get suppWhen => 'متى';

  @override
  String get suppEveryLead => 'كل';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يوم',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'يبدأ';

  @override
  String get suppEnds => 'ينتهي';

  @override
  String get suppTomorrow => 'غدًا';

  @override
  String get suppPickDate => 'اختر تاريخًا';

  @override
  String get suppNever => 'أبدًا';

  @override
  String get suppOneWeek => 'بعد أسبوع';

  @override
  String get suppOneMonth => 'بعد شهر';

  @override
  String get planPickHint => 'اختر خطة لهذا اليوم أو أنشئ خطة جديدة.';

  @override
  String planSetForDay(String day) {
    return 'تم تعيين الخطة ليوم $day';
  }

  @override
  String get planSaved => 'تم حفظ الخطة';

  @override
  String get planDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get planDiscardBody => 'لن يُحفظ ما غيّرته.';

  @override
  String get planDiscard => 'تجاهل';

  @override
  String get planEdit => 'تعديل الخطة';

  @override
  String get planNameHint => 'صيف، سفر…';

  @override
  String get planDaysQuestion => 'أي أيام؟';

  @override
  String get planDaysHint => 'في هذه الأيام تظهر في التغذية لتسجّلها بلمسة واحدة.';

  @override
  String get planDaysNone => 'اختر يومًا واحدًا على الأقل، وإلا فلن تظهر في أي مكان.';

  @override
  String get planNothingToLog => 'هذه الوجبات مسجّلة بالفعل';

  @override
  String get planSave => 'حفظ الخطة';

  @override
  String get planToday => 'خطة اليوم';

  @override
  String get planLogRest => 'تسجيل الباقي';

  @override
  String get dishNew => 'إنشاء طبقي';

  @override
  String get dishNewHint => 'اختر المكونات والكميات، احفظه وسجّله بلمسة واحدة.';

  @override
  String get dishEdit => 'تعديل الطبق';

  @override
  String get dishNameHint => 'مثلًا: عدس أمي';

  @override
  String get dishIngredients => 'المكونات';

  @override
  String get dishEmptyHint => 'أضف ما يدخل فيه بالكمية التي تأكلها عادة.';

  @override
  String get dishSave => 'حفظ الطبق';

  @override
  String get dishNeedsName => 'امنحه اسمًا';

  @override
  String get dishNeedsItems => 'أضف مكوّنًا واحدًا على الأقل';

  @override
  String get suppHistory => 'آخر 14 يومًا';

  @override
  String suppTakenOf(int n, int total) {
    return 'تم تناول $n من $total';
  }

  @override
  String get suppNoReminder => 'بلا تذكير';

  @override
  String get suppMarkTaken => 'التأشير كمتناوَل';

  @override
  String get suppUnmark => 'إلغاء التأشير';

  @override
  String get suppEdit => 'تعديل';

  @override
  String get mealMoveTo => 'نقل إلى';

  @override
  String get mealClear => 'إفراغ الوجبة';

  @override
  String get mealCleared => 'تم إفراغ الوجبة';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم نقل $count طعام',
      many: 'تم نقل $count طعامًا',
      few: 'تم نقل $count أطعمة',
      two: 'تم نقل طعامين',
      one: 'تم نقل طعام واحد',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'تكرار اليوم كاملًا';

  @override
  String createFoodNamed(String name) {
    return 'إنشاء «$name»';
  }

  @override
  String get entryDay => 'اليوم';

  @override
  String get movedToDay => 'تم النقل';

  @override
  String get favFoodsHint => 'اضغط ☆ على أي طعام';

  @override
  String get favFoodsEmpty => 'اضغط النجمة على أي طعام لتبقيه هنا، على بُعد لمسة.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وجبة',
      many: '$count وجبة',
      few: '$count وجبات',
      two: 'وجبتان',
      one: 'وجبة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'احفظ وجبة من قائمة ••• الخاصة بها، أو اصنع طبقك الخاص.';

  @override
  String get sugarLimitLabel => 'حد السكر';

  @override
  String get sodiumLimitLabel => 'حد الصوديوم';

  @override
  String get waterOptions => 'خيارات الماء';

  @override
  String get waterNone => 'لم يُسجَّل أي ماء بعد.';

  @override
  String get waterDailyGoal => 'الماء اليومي';

  @override
  String get trackersScreen => 'الشاشة';

  @override
  String get vesselMotion => 'ماء متحرك وخلّاط';

  @override
  String get vesselMotionHint => 'أوقفه إذا بدت الشاشة بطيئة: تبقى الأكواب تمتلئ، لكنها تتوقف عن الحركة فقط.';

  @override
  String get planFixedWeek => 'أسبوع ثابت';

  @override
  String get planRotation => 'تناوب';

  @override
  String get rotationTitle => 'التناوب';

  @override
  String get rotationHint => 'التالي هو ما يلي آخر تمرين لك، أيًّا كان اليوم.';

  @override
  String get rotationEmpty => 'أضف روتيناتك بالترتيب الذي ستؤديها به: A، B، C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done من $total في هذه الجولة';
  }

  @override
  String get rotationNext => 'التالي';

  @override
  String get rotationAdd => 'إضافة روتينات';

  @override
  String get rotationPickHint => 'تُضاف بالترتيب الذي تلمسها به.';

  @override
  String get rotationSkip => 'تخطَّ إلى التالي';

  @override
  String get rotationRestart => 'ابدأ جولة جديدة';

  @override
  String get rotationMakeNext => 'اجعله التالي';

  @override
  String get rotationRemove => 'إزالة من التناوب';

  @override
  String rotationPlace(int n, int total) {
    return '$n من $total في التناوب';
  }

  @override
  String get moveToDay => 'انقل إلى يوم آخر';

  @override
  String get moveToDayHint => 'لهذه المرة فقط؛ تبقى خطتك الأسبوعية كما هي.';

  @override
  String get movedToast => 'تم نقل التمرين';

  @override
  String get backToPlan => 'العودة إلى الخطة الأسبوعية';

  @override
  String get tomorrow => 'غدًا';

  @override
  String get untrainedTab => 'غير مُدرَّبة';

  @override
  String get untrainedRecent => 'حديثًا';

  @override
  String get untrainedLong => 'منذ زمن';

  @override
  String untrainedWaiting(String list) {
    return 'الأطول انتظارًا: $list';
  }

  @override
  String get untrainedAllRecent => 'عملت كل العضلات هذا الأسبوع. رائع.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قبل $n يومًا',
      one: 'تمرّن أمس',
      zero: 'تمرّن اليوم',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'لم يُدرَّب بعد';

  @override
  String get layoutSetting => 'عرض التمرين';

  @override
  String get layoutCards => 'بطاقات';

  @override
  String get layoutList => 'قائمة';

  @override
  String get layoutHint =>
      'تعرض البطاقات تمرينًا واحدًا في كل مرة. وتعرض القائمة التمرين كله في شاشة واحدة، مجموعة بمجموعة.';

  @override
  String get layoutRowHint => 'تمرين واحد في كل مرة أو كل شيء كقائمة';

  @override
  String get previousCol => 'السابق';

  @override
  String get usePrevious => 'استخدم أرقام المرة الماضية';

  @override
  String get skipShort => 'تخطَّ';

  @override
  String get moveUp => 'نقل لأعلى';

  @override
  String get moveDown => 'نقل لأسفل';

  @override
  String get widgetNutritionOff => 'فعّل التغذية من الإعدادات › تجريبي لاستخدام هذه الأداة.';

  @override
  String get widgetNutritionOffHome => 'فعّل التغذية في الإعدادات › الرئيسية لاستخدام هذه الأداة.';

  @override
  String get widgetPickShake => 'اختر مشروبك';

  @override
  String get heatRangeSetting => 'تقويم النشاط';

  @override
  String get heatRangeWeeks => '12 أسبوعًا';

  @override
  String get heatRangeYear => '12 شهرًا';

  @override
  String get heatRangeHint => 'يعرض خيار 12 شهرًا السنة كاملة. اسحب جانبيًا للرجوع حتى أول تمرين لك.';

  @override
  String get pdfPlan => 'الخطة بصيغة PDF';

  @override
  String get pdfPlanHint => 'ورقة مرتبة بأسبوعك وكل روتين، جاهزة للطباعة أو الإرسال.';

  @override
  String get pdfExport => 'تصدير بصيغة PDF';

  @override
  String get pdfFooter => 'مجاني ومفتوح المصدر ويعمل دون اتصال';

  @override
  String get shakeTag => 'هذا مشروب بروتين';

  @override
  String get shakeTagHint => 'يظهر في مشروب البروتين';

  @override
  String get shakeNone => 'علّم مشروباتك، وستظهر هنا هي فقط.';

  @override
  String get shakeMarkLabel => 'التعليم كمشروب بروتين';

  @override
  String get shakeNew => 'مشروب جديد';

  @override
  String get shakeUntag => 'ليس مشروب بروتين';

  @override
  String get pdfKicker => 'خطة التمرين';

  @override
  String get pdfStatDays => 'أيام / أسبوع';

  @override
  String get pdfStatMinutes => 'دقيقة / تمرين';

  @override
  String pdfMinutes(int n) {
    return '≈ $n دقيقة';
  }

  @override
  String get workoutNotesTitle => 'ملاحظات التمرين';

  @override
  String get workoutNoteEvery => 'في كل مرة';

  @override
  String get workoutNoteNext => 'في المرة القادمة';

  @override
  String get workoutNoteEveryHint => 'تظهر كلما أديت هذا التمرين. مفيدة لضبط المقعد أو البكرة.';

  @override
  String get workoutNoteNextHint => 'تظهر في المرة القادمة فقط ثم تختفي.';

  @override
  String workoutNoteFromLast(String date) {
    return 'من المرة الماضية · $date';
  }

  @override
  String get workoutNoteHint => 'المقعد على الفتحة 2، البكرة على 19…';

  @override
  String get notePinWorkout => 'عرض أثناء التمرين';

  @override
  String get assistedSetting => 'آلة مساعدة';

  @override
  String get assistedSettingHint => 'الوزن يساعدك، لذا الأقل أفضل: تنخفض أرقامك القياسية والاقتراحات.';

  @override
  String get assistedRecordHint => 'أقل مساعدة';

  @override
  String get trainAgainLabel => 'لم تتمرن بعد؟ ذكّرني مرة أخرى';

  @override
  String get trainAgainOff => 'لا';

  @override
  String trainAgainAfter(int n) {
    return '+$n س';
  }

  @override
  String get trainAgainHint => 'مرة واحدة فقط، وإذا لم تسجل تمرينًا في ذلك اليوم.';

  @override
  String get notifTrainAgainBody => 'ما زال لديك وقت للتمرن اليوم.';

  @override
  String nextDeload(int n) {
    return 'أخف: $n تمارين متتالية دون كل التكرارات';
  }

  @override
  String get historyTitle => 'السجل';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمرين',
      many: '$n تمرينًا',
      few: '$n تمارين',
      two: 'تمرينان',
      one: 'تمرين واحد',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'لا تمارين هذا الشهر';

  @override
  String get historyEmptyHint => 'اسحب جانبيًا أو استخدم الأسهم لرؤية أشهر أخرى.';

  @override
  String historyMore(int n) {
    return '+$n أخرى';
  }

  @override
  String get stopwatch => 'ساعة الإيقاف';

  @override
  String get proteinSource => 'مصدر البروتين';

  @override
  String get proteinMixedShort => 'مختلط';

  @override
  String get kcalActive => 'نشطة';

  @override
  String get kcalEstimated => 'تقديري';

  @override
  String get kcalYours => 'قيمتك';

  @override
  String kcalTotalRest(String value) {
    return '$value إجمالاً، مع ما تحرقه أثناء الراحة';
  }

  @override
  String get inclineLabel => 'الميل';

  @override
  String get kcalUseOwn => 'استخدم قيمتي';

  @override
  String get kcalBackToEstimate => 'العودة إلى التقدير';

  @override
  String get kcalNeedsData => 'أضف المسافة والوقت لتقدير السعرات';

  @override
  String get kcalHowEstimated => 'تقدير من المسافة والوقت والميل ووزنك (معادلة ACSM).';

  @override
  String get kcalOwnTitle => 'السعرات النشطة';

  @override
  String get planMine => 'خطتي';

  @override
  String get planNew => 'خطة جديدة';

  @override
  String get planSaveWeek => 'احفظ هذا الأسبوع';

  @override
  String get planSaveWeekHint => 'احتفظ بالأسبوع الحالي كخطة تعود إليها';

  @override
  String get planEmptyWeek => 'ابدأ أسبوعاً فارغاً';

  @override
  String get planEmptyWeekHint => 'يبقى أسبوعك الحالي محفوظاً كخطة';

  @override
  String get planName => 'اسم الخطة';

  @override
  String get planRename => 'إعادة التسمية';

  @override
  String get planDelete => 'حذف الخطة';

  @override
  String get plansHint => 'تُحفظ تغييرات الأسبوع في الخطة المختارة';

  @override
  String get progression => 'التدرّج';

  @override
  String get progManual => 'يدوي';

  @override
  String get progManualHint => 'بلا اقتراحات: أنت تختار كل وزن.';

  @override
  String get progLinear => 'خطّي';

  @override
  String get progLinearHint => 'أكمل كل التكرارات فيرتفع الوزن.';

  @override
  String get progDouble => 'تدرّج مزدوج';

  @override
  String get progDoubleHint => 'تكرارات أكثر حتى أعلى النطاق، ثم وزن أكبر.';

  @override
  String get progVolume => 'تكرارات ومجموعات ووزن';

  @override
  String get progVolumeHint => 'تكرارات حتى الأعلى، ثم مجموعة إضافية، ثم وزن أكبر.';

  @override
  String get progAmrap => 'آخر مجموعة حتى النهاية';

  @override
  String get progAmrapHint => 'آخر مجموعة: أكبر عدد تستطيعه. ضاعف الهدف فيرتفع الوزن مرتين.';

  @override
  String get progStep => 'قفزة الوزن';

  @override
  String get progRange => 'نطاق التكرارات';

  @override
  String get progSets => 'المجموعات';

  @override
  String get progDeload => 'أخفّ بعد';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n محاولات فاشلة',
      one: 'محاولة فاشلة',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'خفّض بنسبة';

  @override
  String get progApply => 'املأ التمرين التالي';

  @override
  String get progApplyHint => 'عند الإيقاف يظهر كاقتراح فقط.';

  @override
  String get nextMoreReps => 'الوزن نفسه، تكرار إضافي';

  @override
  String get nextAddSet => 'مجموعة إضافية';

  @override
  String get nextAmrap => 'آخر مجموعة: أكبر عدد تستطيعه';

  @override
  String fillDay(String amount) {
    return 'أكمل يومك · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return 'سيتبقى لك $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'سيتبقى لك $kcal و$grams غ بروتين';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal فوق هدفك';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit يوميًا';
  }

  @override
  String get byZone => 'حسب المنطقة';

  @override
  String get importAlreadyHave => 'لديك هذه الروتينات بالفعل. يمكنك إضافتها مرة أخرى كنسخة.';

  @override
  String get importAsCopy => 'أضف كنسخة';

  @override
  String get routineExerciseNote => 'ملاحظة الروتين';

  @override
  String get importRoutineNotes => 'إضافة ملاحظات الروتين الناقصة';

  @override
  String get routineNotesAdded => 'أُضيفت ملاحظات الروتين';

  @override
  String get importOwned => 'لديك';

  @override
  String get setDuplicated => 'تم نسخ المجموعة';

  @override
  String get setTypeCluster => 'كلستر';

  @override
  String get setTypeClusterInfo => 'مجموعة مقسّمة إلى كتل صغيرة بينها 15–30 ثانية. سجّل مجموع التكرارات.';

  @override
  String timesBodyweight(String value) {
    return '$value× وزن جسمك';
  }

  @override
  String get archiveRoutine => 'أرشفة الروتين';

  @override
  String get routineArchived => 'تمت أرشفة الروتين';

  @override
  String get archivedRoutines => 'المؤرشفة';

  @override
  String get autoBackup => 'نسخ احتياطي تلقائي';

  @override
  String get autoBackupHint =>
      'يحفظ ملف ZIP بكل بياناتك في المجلد الذي تختاره. زامن هذا المجلد مع Nextcloud أو Syncthing أو أي تطبيق مزامنة لتبقى نسخة خارج هاتفك.';

  @override
  String get autoBackupFolder => 'اختر مجلدًا';

  @override
  String get autoBackupNoFolder => 'لا يوجد مجلد';

  @override
  String get autoBackupOff => 'متوقف';

  @override
  String get autoBackupWorkout => 'بعد كل تمرين';

  @override
  String get autoBackupDaily => 'مرة في اليوم';

  @override
  String get autoBackupWeekly => 'مرة في الأسبوع';

  @override
  String get autoBackupOnLeave => 'عند مغادرة التطبيق';

  @override
  String get autoBackupKeep => 'عدد النسخ المحفوظة';

  @override
  String get autoBackupNow => 'انسخ الآن';

  @override
  String autoBackupLast(String when) {
    return 'آخر نسخة $when';
  }

  @override
  String get autoBackupNever => 'لا توجد نسخ بعد';

  @override
  String get autoBackupLost => 'تعذّر حفظ آخر نسخة. اختر المجلد مرة أخرى.';

  @override
  String get autoBackupSaved => 'تم حفظ النسخة';

  @override
  String get prepPortions => 'حصص';

  @override
  String get rotationAddRest => 'أضف يوم راحة';

  @override
  String get rotationRestHint => 'ينتقل تلقائيًا في اليوم التالي';

  @override
  String get rotationRestToday => 'اليوم';

  @override
  String get rotationSkipRest => 'تخطَّ يوم الراحة هذا';

  @override
  String rotationRestUpNext(String name) {
    return 'التالي: $name';
  }

  @override
  String get trainAnyway => 'تمرّن على أي حال';

  @override
  String get healthTitle => 'الصحة';

  @override
  String get healthSetting => 'بيانات الصحة';

  @override
  String get healthSettingHint => 'بيانات Health Connect في التقدم';

  @override
  String get healthPickTitle => 'بيانات الصحة';

  @override
  String get healthPickHint =>
      'اختر ما تريد جلبه من Health Connect. يطلب Android الإذن مرة واحدة لكل عنصر. تُقرأ فقط ولا تغادر هاتفك أبدًا.';

  @override
  String get healthGroupHeart => 'القلب';

  @override
  String get healthGroupVitals => 'المؤشرات الحيوية';

  @override
  String get healthGroupActivity => 'النشاط';

  @override
  String get healthRestingHr => 'نبض الراحة';

  @override
  String get healthHeartRate => 'متوسط النبض';

  @override
  String get healthHrv => 'تباين نبض القلب';

  @override
  String get healthSpo2 => 'أكسجين الدم';

  @override
  String get healthRespiration => 'معدل التنفس';

  @override
  String get healthBloodPressure => 'ضغط الدم';

  @override
  String get healthTemperature => 'حرارة الجسم';

  @override
  String get healthSleep => 'النوم';

  @override
  String get healthDistance => 'المسافة';

  @override
  String get healthFloors => 'الطوابق المصعودة';

  @override
  String get healthElevation => 'الارتفاع المكتسب';

  @override
  String get healthActiveKcal => 'السعرات النشطة';

  @override
  String get healthNoData => 'لا توجد بيانات بعد';

  @override
  String get healthReadFailed => 'تعذّرت القراءة';

  @override
  String get healthAllow => 'اضغط للسماح';

  @override
  String get healthLast7 => 'آخر 7 أيام';

  @override
  String get healthAvg30 => 'متوسط 30 يومًا';

  @override
  String get healthLow => 'الأدنى';

  @override
  String get healthHigh => 'الأعلى';

  @override
  String get healthFrom => 'من Health Connect · آخر 30 يومًا';

  @override
  String get healthBpm => 'نبضة/د';

  @override
  String get healthBreaths => 'نفَس/د';

  @override
  String get weekTab => 'الأسبوع';

  @override
  String get muscleSetsList => 'المجموعات لكل عضلة';

  @override
  String get fatTrans => 'متحولة';

  @override
  String get fatTypesHint => 'اختياري. اترك فارغًا ما لا يذكره الملصق.';

  @override
  String get sessionPhotos => 'صور التمرين';

  @override
  String get sessionPhotosAdd => 'إضافة صور';

  @override
  String get sessionPhotosHint => 'تُحفظ أيضًا في صورك.';

  @override
  String get ladderTitle => 'التدرج';

  @override
  String get ladderHint =>
      'رتّب الخطوات من الأسهل إلى الأصعب. عندما تؤدي 3 مجموعات من 8 في حصتين متتاليتين (5 في البطيئة)، يقترح GymMane الخطوة التالية.';

  @override
  String get ladderBuiltIn =>
      'يبدأ من تدرج التطبيق. أضف خطوات أو احذفها أو أعد ترتيبها ليصبح خاصًا بهذا الروتين.';

  @override
  String get ladderNone => 'لا يوجد بعد. اضغط لإنشاء واحد.';

  @override
  String ladderStep(int n, int total) {
    return 'الخطوة $n من $total';
  }

  @override
  String get ladderAdd => 'إضافة خطوة';

  @override
  String get ladderInRoutine => 'في الروتين';

  @override
  String get ladderClear => 'استخدام تدرج التطبيق';

  @override
  String get ladderPick => 'اختر خطوة';

  @override
  String get periodWeek => 'هذا الأسبوع';

  @override
  String get periodMonth => 'هذا الشهر';

  @override
  String get periodYear => 'هذا العام';

  @override
  String get periodAll => 'منذ البداية';

  @override
  String get settingsSearch => 'ابحث في الإعدادات';

  @override
  String get settingsNoResults => 'لا يوجد إعداد بهذا الاسم';

  @override
  String get settingsGroupApp => 'تطبيقك';

  @override
  String get settingsGroupHome => 'الرئيسية والإضافات';

  @override
  String get settingsGroupData => 'البيانات والمساعدة';

  @override
  String get healthAllowAll => 'تشغيل الكل';

  @override
  String get healthSeeAll => 'عرض الكل';

  @override
  String get healthPinTitle => 'على البطاقة';

  @override
  String get healthPinHint => 'اختر حتى 3 لبطاقة التقدّم.';

  @override
  String get blurSetting => 'تأثيرات الضبابية';

  @override
  String get blurSettingHint => 'أطفئه إن كان الهاتف بطيئًا';

  @override
  String get lowEndTitle => 'ذاكرة هاتفك محدودة';

  @override
  String get lowEndBody => 'إيقاف الضبابية يجعل كل شيء أكثر سلاسة. يمكنك إعادتها من الإعدادات ← عام.';

  @override
  String get lowEndOff => 'إيقاف الضبابية';

  @override
  String get lowEndKeep => 'إبقاؤها';

  @override
  String get momentsThisMonth => 'هذا الشهر';

  @override
  String get momentsDays => 'أيام فيها صورة';

  @override
  String get awardsPick => 'اختر لملفك الشخصي';

  @override
  String get awardsPickHint => 'اضغط على ما تريده في ملفك الشخصي';

  @override
  String get gymPassPicture => 'احفظ صورة للرمز';

  @override
  String get gymPassPictureHint => 'للرموز التي لا يقرؤها التطبيق: يعرض صورتك بأقصى سطوع';

  @override
  String get gymPassPictureFormat => 'صورة';

  @override
  String get gymPassUsePicture => 'احفظ الصورة';

  @override
  String get gymPassChangePicture => 'غيّر الصورة';

  @override
  String get cropTitle => 'قصّ الرمز';

  @override
  String get cropHint => 'اسحب الزوايا ليبقى الرمز وحده';

  @override
  String get rotatePhoto => 'تدوير';

  @override
  String get cardioNoSets => 'الكارديو لا يُحتسب في مجموعاتك الأسبوعية لكل عضلة';

  @override
  String get countsAsWater => 'يُحتسب ماءً';

  @override
  String get countsAsWaterHint => 'للمشروبات المحضّرة بالماء: تسجيله يُضاف إلى مائك أيضًا';

  @override
  String get waterPerServing => 'الماء في كل حصة';

  @override
  String get estOneRm => '1RM تقديري';

  @override
  String get newInWorkout => 'جديد في هذا التمرين';

  @override
  String newInWorkoutHint(String routine) {
    return 'أضفه إلى $routine بالمجموعات التي أنهيتها للتو. يبقى باقي الروتين كما هو.';
  }

  @override
  String get addedToRoutine => 'أُضيف';

  @override
  String get addShort => 'إضافة';

  @override
  String get allTimeLifted => 'المرفوع';

  @override
  String get pctBodyweight => '% من وزن الجسم';

  @override
  String get ofBodyweight => 'من وزنك';

  @override
  String get recoveryStateMid => 'يتعافى';

  @override
  String get recoveryStateReady => 'جاهز';

  @override
  String recoveringIn(String time) {
    return 'يتعافى خلال $time';
  }

  @override
  String readyIn(String time) {
    return 'جاهز خلال $time';
  }

  @override
  String get recoveryReadyNow => 'جاهز لتمرينه من جديد';

  @override
  String get restAfterThisSet => 'الراحة بعد هذه المجموعة';

  @override
  String restUsual(String time) {
    return 'المعتاد: $time';
  }

  @override
  String get restJustToday => 'لهذه المجموعة فقط، اليوم';

  @override
  String get restUseUsual => 'العودة إلى الراحة المعتادة';

  @override
  String get restChange => 'تغيير';

  @override
  String get noRestTimer => 'بلا مؤقّت';

  @override
  String get sessionMuscles => 'عضلات هذا التمرين';

  @override
  String get sessionMusclesHint =>
      'الباهت لم يُنجز بعد، والواضح أُنجز. مجموعات لكل عضلة، والثانوية تُحسب بالنصف.';

  @override
  String get miniBodySetting => 'خريطة عضلات صغيرة في الروتينات';

  @override
  String get miniBodySettingHint => 'عضلات كل روتين';

  @override
  String get balanceTitle => 'توازن القوة';

  @override
  String get balanceWhy => 'كيف يعمل';

  @override
  String get balanceGood => 'تمارينك الأساسية متوازنة';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift متأخر: ينقصه نحو $gap';
  }

  @override
  String get balanceHint =>
      'يقارن أقصى تكرار تقديري لآخر 4 أشهر بنسب كلاسيكية: القرفصاء 100٪، الرفعة المميتة 120٪، ضغط البنش 75٪، التجديف 52٪، الضغط العلوي 45٪. التمرين الأضعف بكثير من البقية غالبًا نقطة ضعف.';

  @override
  String get balanceEven => 'متوازن';

  @override
  String get balanceBehindShort => 'متأخر';

  @override
  String get balanceAheadShort => 'متقدّم';

  @override
  String get holdProgress => 'تقدّم بالوقت';

  @override
  String get holdProgressHint => 'يضيف ثوانٍ عندما تصمد في كل المجموعات';

  @override
  String holdProgressOn(int s) {
    return '+$s ث كلما صمدت في كل المجموعات';
  }

  @override
  String get paceTitle => 'المعدل الأسبوعي';

  @override
  String get paceOn => 'على المسار';

  @override
  String get paceTooFast => 'أسرع من النطاق الذي حددته';

  @override
  String get paceTooSlow => 'أبطأ من النطاق الذي حددته';

  @override
  String get paceWrongWay => 'في الاتجاه المعاكس';

  @override
  String get paceDrifting => 'يتحرك أكثر مما يسمح به الثبات';

  @override
  String get paceSetAim => 'اضغط لتحديد هدفك';

  @override
  String get paceBasis => 'اتجاه أوزانك في آخر 3 أسابيع، كي لا يخدعك عشاء مالح.';

  @override
  String get paceAimTitle => 'ما هدفك؟';

  @override
  String get paceAimHint => 'تخبرك البطاقة إن كان معدلك مناسبًا';

  @override
  String get paceLose => 'خسارة';

  @override
  String get paceHold => 'ثبات';

  @override
  String get paceGain => 'زيادة';

  @override
  String get paceAuto => 'تلقائي';

  @override
  String get paceLoseRange => 'من 0.5 إلى 1٪ من وزنك أسبوعيًا';

  @override
  String get paceHoldRange => 'ضمن 0.25٪ أسبوعيًا';

  @override
  String get paceGainRange => 'من 0.25 إلى 0.5٪ من وزنك أسبوعيًا';

  @override
  String get paceAutoHint => 'حسب وزنك المستهدف';

  @override
  String get weekShort => 'أسبوع';

  @override
  String get weightStack => 'كتلة الأوزان';

  @override
  String get weightStackHint => 'الأوزان الحقيقية لهذه الآلة. أزرار + و− والتقدّم والتخفيف تقع عليها فقط.';

  @override
  String get weightStackOff => 'متوقفة: خطوات وزن عادية';

  @override
  String get stackFrom => 'من';

  @override
  String get stackTo => 'إلى';

  @override
  String get stackEvery => 'كل';

  @override
  String get stackFill => 'املأ الكتلة';

  @override
  String get stackTapToFix => 'اضغط على وزن لتصحيح وزن غريب أو إزالته.';

  @override
  String get stackAddWeight => 'أضف وزنًا';

  @override
  String get stackEditWeight => 'الوزن عند المسمار';

  @override
  String get stackClear => 'إزالة الكتلة';

  @override
  String stackCount(int n) {
    return '$n أوزان';
  }

  @override
  String get healthLinksTitle => 'مع تمارينك';

  @override
  String get healthLinkHeart => 'النبض من ساعتك';

  @override
  String get healthLinkHeartHint => 'متوسط النبض وأقصاه في كل تمرين، من أي ساعة سجّلته';

  @override
  String get healthLinkWorkouts => 'تمارين من ساعتك';

  @override
  String get healthLinkWorkoutsHint =>
      'الجري وركوب الدراجة والسباحة والرياضات من آخر 30 يومًا. لا تتكرر مع ما سجّلته هنا.';

  @override
  String get healthLinkWeight => 'أوزان من تطبيقات أخرى';

  @override
  String get healthLinkWeightHint => 'أوزان ميزانك في آخر 30 يومًا. لا تستبدل أبدًا وزنًا كتبته بنفسك.';

  @override
  String get healthLinkDenied => 'لم يمنح Health Connect الإذن';

  @override
  String get healthOpenSettings => 'فتح';

  @override
  String hrMaxShort(int bpm) {
    return 'الأقصى $bpm';
  }

  @override
  String get setNote => 'ملاحظة لهذه المجموعة';

  @override
  String get setNoteHint => 'القبضة، ألم، نصيحة نفعت…';

  @override
  String setNoteLast(String note) {
    return 'المرة الماضية: $note';
  }

  @override
  String get lastTimeNotes => 'المرة الماضية';

  @override
  String setNoteLine(int n, String note) {
    return 'المجموعة $n · $note';
  }

  @override
  String get newMeasure => 'قياس جديد';

  @override
  String get newMeasureHint => 'ما تريد متابعته: المعصم، نبض الراحة، ماء الجسم…';

  @override
  String get measureKindLength => 'طول';

  @override
  String get measureKindLengthHint => 'بالسنتيمتر أو البوصة، مثل البقية';

  @override
  String get measureKindOther => 'أخرى';

  @override
  String get measureKindOtherHint => 'بوحدتك الخاصة';

  @override
  String get measureUnit => 'الوحدة';

  @override
  String get measureUnitHint => 'مم، نبضة/د، كغ…';

  @override
  String get measureNameHint => 'المعصم، نبض الراحة…';

  @override
  String get measureRename => 'إعادة التسمية';

  @override
  String measureDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get measureDeleteBody => 'ستُحذف معه كل القيم التي سجلتها.';

  @override
  String get measureDelete => 'حذف هذا القياس';

  @override
  String get measureEvery => 'ذكّرني بالقياس';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'بعد $n يوم',
      one: 'غدًا',
      zero: 'اليوم',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'حان وقت القياس';

  @override
  String get notifMeasureChannel => 'قياسات الجسم';

  @override
  String get notifMeasureChannelWhy => 'تنبيه عندما يحين وقت القياس من جديد.';

  @override
  String get notifMeasureTitle => 'حان وقت القياس';

  @override
  String notifMeasureBody(int n) {
    return '$n يوم منذ آخر مرة. نفس المكان، نفس الوقت من اليوم.';
  }

  @override
  String get healthLinkWrite => 'حفظ تمارينك';

  @override
  String get healthLinkWriteHint =>
      'كل تمرين تنهيه يذهب إلى Health Connect بوقته ونوعه، لتحسبه التطبيقات الأخرى أيضًا. يرسل أيضًا آخر 30 يومًا.';

  @override
  String get healthWorkoutTitle => 'تمرين';

  @override
  String get circuits => 'دوائر بالوقت';

  @override
  String get circuitsHint => 'عمل وراحة بالساعة، جولة بعد جولة';

  @override
  String get newCircuit => 'دائرة جديدة';

  @override
  String get editCircuit => 'تعديل الدائرة';

  @override
  String get circuitDefaultName => 'دائرة';

  @override
  String get circuitNameHint => 'الاسم، مثل ختام البطن';

  @override
  String get circuitRounds => 'الجولات';

  @override
  String get circuitRoundRest => 'راحة بين الجولات';

  @override
  String get circuitWork => 'عمل';

  @override
  String get circuitRest => 'راحة';

  @override
  String get circuitAdd => 'إضافة تمرين';

  @override
  String get circuitEmpty =>
      'أضف التمارين بالترتيب الذي ستؤديها به. يمكن أن يتكرر تمرين، مثل البلانك الجانبي لكل جهة.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps تمارين',
      one: 'تمرين واحد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds جولات',
      one: 'جولة واحدة',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'ابدأ';

  @override
  String get circuitGetReady => 'استعد';

  @override
  String circuitRoundOf(int n, int total) {
    return 'الجولة $n من $total';
  }

  @override
  String circuitNext(String name) {
    return 'التالي: $name';
  }

  @override
  String get circuitFinishLine => 'الأخير ثم انتهيت';

  @override
  String get circuitDone => 'انتهت الدائرة';

  @override
  String circuitDoneBody(String time) {
    return '$time · حُفظ في سجلك';
  }

  @override
  String get circuitStopTitle => 'إيقاف الدائرة؟';

  @override
  String get circuitStopBody => 'ما أنجزته حتى الآن يُحفظ في سجلك.';

  @override
  String get circuitStop => 'إيقاف';

  @override
  String get circuitKeepGoing => 'تابع';

  @override
  String circuitDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get circuitDeleteBody => 'التمارين التي أديتها بها تبقى في سجلك.';

  @override
  String get circuitPickExercise => 'اختر تمرينًا';

  @override
  String get circuitNoSteps => 'أضف تمرينًا واحدًا على الأقل';

  @override
  String get circuitPrevious => 'السابق';

  @override
  String get circuitUpNext => 'الآن';

  @override
  String get foodGroupNew => 'فئة جديدة';

  @override
  String get foodGroupHint => 'وجبات جاهزة، مجمدات…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n طعام',
      many: '$n طعامًا',
      few: '$n أطعمة',
      two: 'طعامان',
      one: 'طعام واحد',
      zero: 'لا أطعمة بعد',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get foodGroupDeleteBody => 'تبقى أطعمتك، فقط بدون هذه الفئة.';

  @override
  String onbHello(String name) {
    return 'أهلًا، $name';
  }

  @override
  String get onbPlaceHero => 'تمرينًا يمكنك أداؤه';

  @override
  String get settingsRests => 'الراحة';

  @override
  String get settingsDuring => 'أثناء التمرين';

  @override
  String get settingsLook => 'المظهر';

  @override
  String get importCardTitle => 'انقل تمارينك إلى هنا';

  @override
  String get importCardBody => 'من Hevy وStrong وFitNotes وغيرها';

  @override
  String get checkInTitle => 'كيف كنت؟';

  @override
  String get checkInSleep => 'النوم';

  @override
  String get checkInEnergy => 'الطاقة';

  @override
  String get checkInSkip => 'اختياري';

  @override
  String get checkInLevel1 => 'سيئ جدًا';

  @override
  String get checkInLevel2 => 'ضعيف';

  @override
  String get checkInLevel3 => 'مقبول';

  @override
  String get checkInLevel4 => 'جيد';

  @override
  String get checkInLevel5 => 'ممتاز';

  @override
  String get checkInSetting => 'النوم والطاقة';

  @override
  String get checkInSettingHint => 'اسأل عند نهاية كل تمرين';

  @override
  String get readinessTitle => 'النوم والطاقة';

  @override
  String get readinessWaiting => 'واصل تقييم تمارينك';

  @override
  String get readinessWaitingHint => 'بعد بضعة أيام جيدة وسيئة سترى كيف تغيّر أوزانك.';

  @override
  String readinessSleepLess(int n) {
    return 'في أيام قلة النوم ترفع أقل بنسبة $n%';
  }

  @override
  String readinessSleepMore(int n) {
    return 'طريف: في أيام قلة النوم ترفع أكثر بنسبة $n%';
  }

  @override
  String get readinessSleepNone => 'النوم بالكاد يغيّر أوزانك';

  @override
  String readinessEnergyLess(int n) {
    return 'في أيام قلة الطاقة ترفع أقل بنسبة $n%';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'في أيام قلة الطاقة ما زلت ترفع أكثر بنسبة $n%';
  }

  @override
  String get readinessEnergyNone => 'طاقتك بالكاد تغيّر أوزانك';

  @override
  String get readinessHint => 'يقارن كل 1RM تقديري بأفضل ما لديك في الـ 90 يومًا السابقة.';

  @override
  String get readinessLast30 => 'متوسط آخر 30 يومًا';

  @override
  String get kindSport => 'رياضة';

  @override
  String get clearWorkouts => 'حذف التمارين فقط';

  @override
  String get clearWorkoutsNone => 'لا توجد تمارين للحذف';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'حذف $n تمارين؟',
      one: 'حذف تمرين واحد؟',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'سيذهب سجلك وأرقامك القياسية وميدالياتك. تبقى الروتينات والتمارين والصور والقياسات والتغذية والإعدادات. صدّر نسخة احتياطية أولًا إن أردت استعادتها.';

  @override
  String get clearWorkoutsConfirm => 'حذف التمارين';

  @override
  String get clearWorkoutsDone => 'تم حذف التمارين';

  @override
  String get reportTitle => 'تقرير';

  @override
  String get reportHint => 'اختر التواريخ وشاركه بصيغة PDF أو CSV';

  @override
  String get reportCustom => 'أخرى';

  @override
  String get reportPickRange => 'اختر التواريخ';

  @override
  String get reportEmpty => 'لا شيء مسجّل بين هذين التاريخين.';

  @override
  String get reportKicker => 'تقرير التدريب';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يومًا',
      few: '$n أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'التمارين';

  @override
  String get reportPerWeek => 'في الأسبوع';

  @override
  String get reportHours => 'الساعات';

  @override
  String get reportVsPrev => 'تقارن النسب مع العدد نفسه من الأيام التي سبقته مباشرة.';

  @override
  String get reportRecords => 'أرقام قياسية جديدة';

  @override
  String get reportLifts => 'التمارين';

  @override
  String get reportSessionsCol => 'الأيام';

  @override
  String get reportBestCol => 'أفضل 1RM';

  @override
  String get reportChangeCol => 'التغيّر';

  @override
  String get reportBestHint =>
      'يُقدَّر أفضل 1RM من مجموعاتك. يقارن التغيّر أول وآخر يوم للتمرين في هذا التقرير.';

  @override
  String get reportMuscles => 'مجموعات لكل عضلة';

  @override
  String get reportBody => 'الجسم والتعافي';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'التغذية · متوسط $n أيام',
      one: 'التغذية · متوسط يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أرقام قياسية جديدة',
      one: 'رقم قياسي جديد',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n تمارين', one: 'تمرين واحد');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal و$protein غ بروتين يوميًا · $days أيام مسجّلة';
  }

  @override
  String get reportShareCsv => 'تصدير CSV';

  @override
  String get reportChooseCsv => 'اختر ملفات CSV التي تريد مشاركتها.';

  @override
  String get reportWeighIns => 'أوزان مسجّلة';

  @override
  String get reportSessionDetails => 'تفاصيل الجلسات';

  @override
  String get reportShareCsvBoth => 'تصدير CSV (التمارين والتغذية)';

  @override
  String fastMinutes(int n) {
    return '$n د';
  }

  @override
  String fastHours(int n) {
    return '$n س';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h س $m د';
  }

  @override
  String get fastTracker => 'الصيام المتقطع';

  @override
  String fastTitle(int fast, int eat) {
    return 'صيام $fast:$eat';
  }

  @override
  String get fastOptions => 'خيارات الصيام';

  @override
  String get fastWindowOpen => 'نافذة الأكل مفتوحة';

  @override
  String get fastLeft => 'المتبقي';

  @override
  String get fastDoneLabel => 'تم بلوغ الهدف';

  @override
  String get fastIdle => 'ابدأه بعد آخر وجبة';

  @override
  String fastLast(String time) {
    return 'آخر صيام: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n على التوالي';
  }

  @override
  String fastReached(String time) {
    return '$time فوق هدفك';
  }

  @override
  String fastEndsAt(String time) {
    return 'ينتهي الساعة $time';
  }

  @override
  String fastSince(String time) {
    return 'منذ $time';
  }

  @override
  String get fastStartedAt => 'متى بدأت الصيام؟';

  @override
  String get fastStart => 'بدء الصيام';

  @override
  String fastFromMeal(String time) {
    return 'من $time';
  }

  @override
  String get fastEnd => 'إنهاء الصيام';

  @override
  String get fastCancel => 'إلغاء هذا الصيام';

  @override
  String get fastPlan => 'خطة الصيام';

  @override
  String get fastPlanHint => 'ساعات الصيام : ساعات الأكل';

  @override
  String get fastThisWeek => 'آخر 7 أيام';

  @override
  String get fastCount => 'مرات الصيام';

  @override
  String get fastReachedCount => 'المكتملة';

  @override
  String get fastAverage => 'المتوسط';

  @override
  String get fastHistory => 'الصيام الأخير';

  @override
  String get notifFastLiveChannel => 'صيام جارٍ';

  @override
  String get notifFastLiveChannelWhy => 'عدّ تنازلي هادئ أثناء صيامك.';

  @override
  String get notifRecoveryChannel => 'مؤقت الاستشفاء';

  @override
  String get notifRecoveryChannelWhy => 'يخبرك عند انتهاء مرحلة الساونا أو الغطس البارد';

  @override
  String get notifRecoveryLiveChannel => 'الاستشفاء قيد التنفيذ';

  @override
  String get notifRecoveryLiveChannelWhy => 'يعرض مؤقت الساونا أو الغطس البارد الجاري.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'الهدف عند $time';
  }

  @override
  String get notifRecoveryGoal => 'تم بلوغ الهدف';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return 'انتهى $done · الآن $next';
  }

  @override
  String get notifFastChannel => 'الصيام';

  @override
  String get notifFastChannelWhy => 'يخبرك عندما ينتهي صيامك.';

  @override
  String get notifFastLiveTitle => 'صيام';

  @override
  String notifFastLiveBody(String time) {
    return 'تُفتح نافذة الأكل الساعة $time';
  }

  @override
  String get notifFastDoneTitle => 'انتهى الصيام';

  @override
  String notifFastDoneBody(int n) {
    return '$n ساعة. نافذة الأكل مفتوحة.';
  }

  @override
  String get newExerciseHint => 'الاسم وحده مطلوب. الباقي يساعد، لكن يمكنك إضافته لاحقًا.';

  @override
  String get supportThanksTitle => 'شكرًا لوجودك هنا 🤍';

  @override
  String get supportThanksBody =>
      'GymMane مجاني وسيبقى مجانيًا دائمًا، بلا إعلانات ولا شيء مخفي.\n\nإن كان يساعدك في التمرين، فدعوتي إلى قهوة تُسعد يومي ☕\nوإن لم تستطع فلا بأس: نجمة على GitHub تكفي أيضًا ⭐';

  @override
  String get perfSetting => 'الأداء';

  @override
  String get perfSheetHint => 'مقدار ما يستخدمه GymMane من هاتفك. يمكنك تغيير كل جزء بالأسفل.';

  @override
  String get perfLite => 'توفير';

  @override
  String get perfLiteHint => 'بلا تمويه وبحركة أهدأ. للهواتف التي تعاني.';

  @override
  String get perfBalanced => 'متوازن';

  @override
  String get perfBalancedHint => 'تمويه وحركات دون استنزاف البطارية.';

  @override
  String get perfMax => 'أقصى';

  @override
  String perfMaxHint(int hz) {
    return 'تمويه أدق وشاشة بتردد $hz هرتز. للهواتف الراقية.';
  }

  @override
  String get perfMaxHintNoHz => 'تمويه أدق في كل مكان. للهواتف الراقية.';

  @override
  String get perfCustom => 'مخصص';

  @override
  String get perfTweak => 'ضبط دقيق';

  @override
  String get perfFine => 'تمويه دقيق';

  @override
  String get perfFineHint => 'حواف أنعم وخلفية أوضح خلف اللوحات';

  @override
  String perfHz(int hz) {
    return 'شاشة بتردد $hz هرتز';
  }

  @override
  String get perfHzHint => 'كل شيء يتمرر بسلاسة أكبر، مقابل قليل من البطارية';

  @override
  String get lowEndLiteBody =>
      'وضع التوفير (بلا تمويه، حركة أهدأ) سيعمل عليه بسلاسة أكبر. يمكنك تغييره من الإعدادات → عام → الأداء.';

  @override
  String get lowEndLiteOn => 'تفعيل التوفير';

  @override
  String get dayOffHint => 'سلسلتك والتذكير لن يمسّا هذا اليوم';

  @override
  String get dayOffTrained => 'تمرّنت، لكني لم أسجّل';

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
  String get dayOffSick => 'مرض';

  @override
  String get dayOffTravel => 'سفر';

  @override
  String get dayOffInjury => 'إصابة';

  @override
  String get dayOffRest => 'راحة';

  @override
  String get altsTitle => 'البدائل';

  @override
  String get altsHint => 'في حال كانت الآلة مشغولة';

  @override
  String altsPickHint(int count) {
    return 'اختر حتى $count. إذا كانت الآلة مشغولة، بدّل بلمسة واحدة.';
  }

  @override
  String get placeDumbbells => 'الدمبلز';

  @override
  String get dumbbellsHint => 'وزن دمبل واحد. التدرّج وزرّا + و − لن يقعا هنا إلا على هذه القيم.';

  @override
  String get dumbbellOther => 'وزن آخر';

  @override
  String get tuneTitle => 'حجم اليوم';

  @override
  String get tuneHint => 'أخبرني كيف شعرت كل عضلة، وسأعدّل المجموعات للمرة القادمة.';

  @override
  String get tuneLess => 'قليل جدًا';

  @override
  String get tuneRight => 'مناسب';

  @override
  String get tuneMore => 'كثير جدًا';

  @override
  String tuneNext(String sets, String name) {
    return 'المرة القادمة: $sets من $name';
  }

  @override
  String get tuneSame => 'يبقى كما هو المرة القادمة';

  @override
  String get tuneSetting => 'ضبط المجموعات لكل عضلة';

  @override
  String get tuneSettingHint => 'بعد الروتين، قيّم كل عضلة فتتعدّل المجموعات';

  @override
  String insightLoad(int pct) {
    return 'مجموعات أكثر بنسبة $pct % من أسبوعك المعتاد. انتبه لتعافيك.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: لم تُمرَّن منذ $days أيام.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'تدفع أكثر مما تسحب: $a مجموعة مقابل $b في أربعة أسابيع.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'تسحب أكثر مما تدفع: $a مجموعة مقابل $b في أربعة أسابيع.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: أقوى بنسبة $pct % من الشهر الماضي.';
  }

  @override
  String recapPull(String month) {
    return 'واصل السحب لرؤية شهر $month';
  }

  @override
  String get recapRelease => 'اترك';

  @override
  String recapHi(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String recapReady(String month) {
    return 'هل نرى ما أنجزته في $month؟';
  }

  @override
  String get recapGo => 'هيا';

  @override
  String recapEmpty(String month) {
    return 'لا تمارين في $month بعد. أول تمرين يفتح كل شيء.';
  }

  @override
  String get recapClose => 'إغلاق';

  @override
  String get recapShare => 'مشاركة';

  @override
  String get recapWorkoutsKicker => 'هذا الشهر أنجزت';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تمرين',
      few: 'تمارين',
      two: 'تمرينان',
      one: 'تمرين',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'في $n يومًا مختلفًا',
      few: 'في $n أيام مختلفة',
      two: 'في يومين مختلفين',
      one: 'في يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'الوقت تحت البار';

  @override
  String recapLongest(String time, String date) {
    return 'أطول جلسة: $time، في $date';
  }

  @override
  String get recapVolumeKicker => 'رفعت';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'كأنك رفعت $count سيارات',
      one: 'كأنك رفعت سيارة',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'الأكثر: $name، $volume';
  }

  @override
  String get recapMuscleKicker => 'عضلة الشهر';

  @override
  String get recapRecordsKicker => 'أرقام قياسية جديدة';

  @override
  String recapNoRecords(int n) {
    return 'لا أرقام قياسية هذه المرة، لكنك أضفت $n مجموعة.';
  }

  @override
  String get recapHabitKicker => 'وقتك';

  @override
  String recapHabitStart(String time) {
    return 'عادةً تبدأ في $time';
  }

  @override
  String get recapShareKicker => 'شهرك، جاهز للمشاركة';

  @override
  String get recapTickWorkouts => 'التمارين';

  @override
  String get recapTickTime => 'الوقت';

  @override
  String get recapTickVolume => 'الحمل';

  @override
  String get recapTickRecords => 'الأرقام القياسية';

  @override
  String recapAvg(int n) {
    return '$n دقيقة في المتوسط لكل تمرين';
  }

  @override
  String get recapLiftKicker => 'تمرين الشهر';

  @override
  String get recapBest => 'الأفضل';

  @override
  String get recapTimes => 'الأيام';

  @override
  String get recapDaysLabel => 'الأيام';

  @override
  String get recapAvgLabel => 'المتوسط';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$workouts تمارين في $days أيام';
  }

  @override
  String get recapFavLabel => 'يومك';

  @override
  String get recapWatermark => 'سجل نادٍ مجاني';

  @override
  String get recapTickSteps => 'الخطوات';

  @override
  String get recapTickFood => 'الطعام';

  @override
  String get recapCardioKicker => 'الكارديو';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n تمارين', one: 'تمرين واحد');
    return '$minutes دقيقة في $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمارين كارديو',
      one: 'تمرين كارديو واحد',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'المفضل لديك: $name';
  }

  @override
  String get recapStepsKicker => 'مشيت';

  @override
  String get recapStepsWord => 'خطوة';

  @override
  String recapStepsAvg(String value) {
    return '$value يوميًا في المتوسط';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'أفضل يوم: $value، $date';
  }

  @override
  String get recapFoodKicker => 'في طبقك';

  @override
  String get recapLiftRest => 'يليه مباشرة';

  @override
  String recapSameAs(String month) {
    return 'مثل $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$value أكثر من $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$value أقل من $month';
  }

  @override
  String get recapTickMedals => 'الميداليات';

  @override
  String get recapTickSleep => 'النوم';

  @override
  String get recapMedalsKicker => 'ميداليات فزت بها';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'و$n أخرى', one: 'وواحدة أخرى');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'نمت';

  @override
  String get recapSleepAvg => 'في الليلة في المتوسط';

  @override
  String recapSleepBest(String value, String date) {
    return 'أفضل ليلة: $value، $date';
  }

  @override
  String get recapCardSummary => 'الملخص';

  @override
  String get recapCardCalendar => 'التقويم';

  @override
  String get recapCardLift => 'التمرين';

  @override
  String get recapPeakKicker => 'أصعب جلسة لك';

  @override
  String get recapTickPeak => 'الجلسة';

  @override
  String get recapFreshKicker => 'لأول مرة هذا الشهر';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'تمارين جديدة', one: 'تمرين جديد');
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'جديد';

  @override
  String get recapYearWorkoutsKicker => 'هذا العام تدرّبت';

  @override
  String get recapYearMuscleKicker => 'عضلة العام';

  @override
  String get recapYearShareKicker => 'عامك، جاهز للمشاركة';

  @override
  String get recapYearLiftKicker => 'تمرين العام';

  @override
  String get recapYearFreshKicker => 'أول مرة هذا العام';

  @override
  String get recapYearFoodStarKicker => 'طعام عامك';

  @override
  String recapBestMonth(String month, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمرينًا',
      few: '$n تمارين',
      two: 'تمرينين',
      one: 'تمرين واحد',
    );
    return 'أفضل شهر: $month، بـ$_temp0';
  }

  @override
  String recapStreak(int n) {
    return '$n أيام متتالية، أطول سلسلة لك';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n تمارين', one: 'تمرين واحد');
    return 'قبل عام: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'غاب هذا الشهر: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'بروتين يوميًا · الهدف $goal غ';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'في طبقك $n أيام',
      one: 'في طبقك يومًا واحدًا',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'البروتين · غ/يوم';

  @override
  String get recapFoodGoalDays => 'تحقق الهدف';

  @override
  String get recapFoodWaterLabel => 'الماء/يوم';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n أيام', one: 'يوم واحد');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'طعامك لهذا الشهر';

  @override
  String get onbSpeedTitle => 'اجعله يعمل بسلاسة';

  @override
  String get onbSpeedWhy =>
      'يبدو أن هاتفك يجهد نفسه. أوقف هذه الخيارات وسيصبح كل شيء أسلس: جرّبها وشاهد المعاينة.';

  @override
  String get onbSpeedMotion => 'الحركات';

  @override
  String get onbSpeedBlurHint => 'زجاج مصنفر خلف اللوحات والأشرطة';

  @override
  String get onbSpeedMotionHint => 'شاشات ولوحات تنزلق للداخل';

  @override
  String get onbSpeedLater => 'يمكنك تغييره في أي وقت من الإعدادات › عام › الأداء.';

  @override
  String get notifSoundSetting => 'أصوات الإشعارات';

  @override
  String get notifSoundRowHint => 'صوت كل نوع من التذكيرات';

  @override
  String get notifSoundHint =>
      'اختر صوتًا لكل نوع من التذكيرات. «من الهاتف» يفتح أصوات هاتفك، وفي معظم الهواتف يمكنك إضافة أغنيتك هناك.';

  @override
  String get notifSoundTrain => 'التمارين';

  @override
  String get notifSoundFood => 'الطعام والمكملات والصيام';

  @override
  String get notifSoundOther => 'الصور والقياسات';

  @override
  String get notifSoundNormal => 'عادي';

  @override
  String get notifSoundPhone => 'من الهاتف';

  @override
  String get notifSoundSilent => 'صامت';

  @override
  String get notifSoundPhoneHint => 'اضغط على أحدها لتسمعه. يُحفظ فورًا.';

  @override
  String get notifSoundMore => 'ملف آخر…';

  @override
  String get notifSoundChange => 'تغيير';

  @override
  String get workoutNoteAdd => 'ملاحظة مثبتة: المقعد، القبضة، الآلة…';

  @override
  String get autoProgressSetting => 'التدرّج التلقائي';

  @override
  String get autoProgressRowHint => 'ما يقترحه للمرة القادمة';

  @override
  String get autoProgressOff => 'متوقف';

  @override
  String get autoProgressWeight => 'زيادة الوزن';

  @override
  String get autoProgressReps => 'زيادة التكرارات';

  @override
  String get autoProgressHint =>
      'عندما تبدأ تمرينًا، يملأ GymMane الخطوة التالية لكل تمرين. مع «زيادة التكرارات» تضيف تكرارًا لكل مجموعة حتى 12، ثم يرتفع الوزن وتبدأ من جديد عند 8. يمكنك دائمًا ضبط كل تمرين من صفحته.';

  @override
  String get noteFolders => 'المجلدات';

  @override
  String get noteFolderNew => 'مجلد جديد';

  @override
  String get noteFolderEdit => 'تعديل المجلد';

  @override
  String get noteFolderName => 'اسم المجلد';

  @override
  String get noteFolderLabel => 'المجلد';

  @override
  String get noteFolderNone => 'بلا مجلد';

  @override
  String get noteFolderDelete => 'حذف المجلد؟';

  @override
  String get noteFolderDeleteBody => 'تبقى الملاحظات: فقط تخرج من المجلد.';

  @override
  String get foodArchivedToast => 'تمت أرشفة الطعام';

  @override
  String get planArchivedToast => 'تمت أرشفة الخطة';

  @override
  String get suppArchivedToast => 'تمت أرشفة المكمّل';

  @override
  String get voiceSetting => 'صوت التمرين';

  @override
  String get voiceSettingHint => 'يعلن مجموعتك التالية ويعدّ نهاية الراحة تنازليًا بصوت الهاتف';

  @override
  String get voiceHello => 'الصوت مفعّل';

  @override
  String voiceRest(String time) {
    return 'راحة $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'التالي: $name، $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps تكرار بوزن $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps تكرار';
  }

  @override
  String get voiceGo => 'هيا بنا!';

  @override
  String get deloadSetting => 'أسبوع التخفيف';

  @override
  String get deloadOff => 'أبدًا';

  @override
  String deloadEvery(int weeks) {
    return 'كل $weeks أسابيع';
  }

  @override
  String get deloadHint =>
      'كل بضعة أسابيع، أسبوع أسهل للتعافي: نصف المجموعات ووزن أقل بنسبة 10 %. ذلك الأسبوع لا يُحتسب في التدرّج.';

  @override
  String get deloadRowHint => 'أسبوع خفيف كل بضعة أسابيع';

  @override
  String get deloadNow => 'أسبوع التخفيف';

  @override
  String get deloadNowHint => 'اليوم نصف المجموعات ووزن أقل بنسبة 10 %';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'بعد $weeks أسبوع',
      many: 'بعد $weeks أسبوعًا',
      few: 'بعد $weeks أسابيع',
      two: 'بعد أسبوعين',
      one: 'الأسبوع القادم',
      zero: 'هذا الأسبوع',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'تمرّن كالمعتاد';

  @override
  String get voiceSheetTitle => 'كيف يعمل الصوت';

  @override
  String get voicePointRest => 'عندما تؤشّر على مجموعة، يخبرك بوقت الراحة وبما يأتي بعدها.';

  @override
  String get voicePointCount => 'يعدّ 3، 2، 1 في نهاية الراحة ويناديك للعودة.';

  @override
  String get voicePointPhone => 'يستخدم صوت هاتفك ويُسمع فوق موسيقاك.';

  @override
  String get voiceTry => 'جرّب الصوت';

  @override
  String get voiceNoEngine => 'لا يوجد محرك صوت مفعّل على هاتفك.';

  @override
  String get voiceNoLang => 'صوت لغتك غير موجود. نزّله من إعدادات الصوت في هاتفك.';

  @override
  String get voiceOpenSettings => 'إعدادات الصوت';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانية',
      many: '$count ثانية',
      few: '$count ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'و';

  @override
  String get repRecordsTitle => 'أفضل وزن حسب التكرارات';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'كبسولة',
      few: 'كبسولات',
      two: 'كبسولة',
      one: 'كبسولة',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قرص',
      few: 'أقراص',
      two: 'قرص',
      one: 'قرص',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'مغرفة',
      few: 'مغارف',
      two: 'مغرفة',
      one: 'مغرفة',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قطرة',
      few: 'قطرات',
      two: 'قطرة',
      one: 'قطرة',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'حصة',
      few: 'حصص',
      two: 'حصة',
      one: 'حصة',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'وحدة دولية';

  @override
  String get suppLeft => 'المتبقي';

  @override
  String get suppLeftHint => 'اختياري';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'يكفي $n يوم',
      many: 'يكفي $n يومًا',
      few: 'يكفي $n أيام',
      two: 'يكفي ليومين',
      one: 'يكفي ليوم واحد',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يوم',
      many: '$n يومًا',
      few: '$n أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'نفد';

  @override
  String get lightSession => 'حصة خفيفة';

  @override
  String get lightSessionHint => 'تُحفظ في سجلك وإحصاءاتك، لكنها لا تغيّر أهدافك التالية.';

  @override
  String get lightSessionNote => 'لا تُحتسب في التدرّج';

  @override
  String get lightSessionOff => 'إيقاف';

  @override
  String get eachSideRepsHint => 'سجّل تكرارات اليسار واليمين كلًّا على حدة. يتبع التدرّج الجانب الأضعف.';

  @override
  String get repsLeftCol => 'تكرار ي';

  @override
  String get repsRightCol => 'تكرار م';

  @override
  String get repsLeftTitle => 'تكرارات اليسار';

  @override
  String get repsRightTitle => 'تكرارات اليمين';

  @override
  String sidesReps(int l, int r) {
    return 'ي$l م$r';
  }

  @override
  String get progSchemeTitle => 'تدرّج الوزن';

  @override
  String get groupMoveUp => 'نقل المجموعة للأعلى';

  @override
  String get groupMoveDown => 'نقل المجموعة للأسفل';

  @override
  String get mealAiRow => 'اسأل ذكاءً اصطناعيًا';

  @override
  String get mealAiRowHint => 'انسخ طلبًا، والصق الإجابة';

  @override
  String get mealAiTitle => 'وجبات بالذكاء الاصطناعي';

  @override
  String get mealAiSubtitle => 'يعمل مع أي روبوت دردشة. يبقى التطبيق دون اتصال.';

  @override
  String get mealAiStepAsk => 'اسأل';

  @override
  String get mealAiStepPaste => 'الصق';

  @override
  String get mealAiWholeDay => 'اليوم كاملًا';

  @override
  String get mealAiTarget => 'الهدف';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'تبقّى لك اليوم $kcal و$protein غ بروتين';
  }

  @override
  String get mealAiStyle => 'ذوقك';

  @override
  String get mealAiTagProtein => 'غني بالبروتين';

  @override
  String get mealAiTagVeggie => 'نباتي';

  @override
  String get mealAiTagVegan => 'نباتي صرف';

  @override
  String get mealAiTagNoGluten => 'خالٍ من الغلوتين';

  @override
  String get mealAiTagNoLactose => 'خالٍ من اللاكتوز';

  @override
  String get mealAiTagQuick => 'سريع';

  @override
  String get mealAiTagNoCook => 'بلا طهي';

  @override
  String get mealAiTagCheap => 'اقتصادي';

  @override
  String get mealAiNotesHint => 'لديّ في البيت… لا أحب… حساسية…';

  @override
  String get mealAiOptions => 'الخيارات';

  @override
  String get mealAiCopy => 'نسخ الطلب';

  @override
  String get mealAiCopied => 'تم نسخ الطلب';

  @override
  String get mealAiCopiedHint => 'الصقه في الذكاء الاصطناعي الذي تستخدمه وعُد إلى هنا بالإجابة';

  @override
  String get mealAiShowText => 'عرض الطلب';

  @override
  String get mealAiHideText => 'إخفاء الطلب';

  @override
  String get mealAiPasteHint => 'الصق إجابة الذكاء الاصطناعي هنا';

  @override
  String get mealAiReview => 'مراجعة الإجابة';

  @override
  String get mealAiUnreadable => 'لم أجد أي طعام في هذا النص';

  @override
  String get mealAiUnreadableHint =>
      'اطلب من الذكاء الاصطناعي أن يرسل JSON فقط، في كتلة شيفرة واحدة، بتنسيق الطلب.';

  @override
  String get mealAiCopyFix => 'نسخ تلك الجملة';

  @override
  String mealAiOption(int n) {
    return 'الخيار $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'إضافة إلى $meal';
  }

  @override
  String get mealAiAddDay => 'إضافة إلى اليوم';

  @override
  String get mealAiAddPick => 'إضافة';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تمت إضافة $n طعام',
      many: 'تمت إضافة $n طعامًا',
      few: 'تمت إضافة $n أطعمة',
      two: 'تمت إضافة طعامين',
      one: 'تمت إضافة طعام واحد',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'حفظ كوصفة';

  @override
  String get mealAiSavePlan => 'حفظ كخطة';

  @override
  String get mealAiRecipeSaved => 'تم حفظ الوصفة';

  @override
  String get mealAiPlanSaved => 'تم حفظ الخطة';

  @override
  String get mealAiFlagEstimated => 'تقدير الذكاء الاصطناعي';

  @override
  String get mealAiFlagAdjusted => 'صُحّحت السعرات لتطابق العناصر الكبرى';

  @override
  String get mealAiFlagDoubtful => 'الأرقام لا تتطابق، راجعها';

  @override
  String get mealAiFlagNoValues => 'لا قيم غذائية';

  @override
  String get mealAiFlagNoAmount => 'لم تُحدَّد الكمية';

  @override
  String get mealAiTruncated => 'تبدو الإجابة مقطوعة. احتفظت بالأطعمة الكاملة.';

  @override
  String get mealAiAmount => 'الكمية';

  @override
  String mealAiTargetLine(String kcal) {
    return 'الهدف $kcal';
  }

  @override
  String get mealAiNothingChosen => 'فعّل طعامًا واحدًا على الأقل';

  @override
  String get cholesterolLabel => 'الكوليسترول';

  @override
  String get mealAiFlagMatched => 'مطابق لطعام حفظته';

  @override
  String get mealAiNotSame => 'ليس نفسه';

  @override
  String get homeOrderRow => 'ترتيب الأقسام';

  @override
  String get homeOrderHint => 'اضغط مطولًا واسحب لتغيير ترتيب الرئيسية.';

  @override
  String get homeOrderFolders => 'الاختصارات';

  @override
  String get equipNew => 'جديد';

  @override
  String get equipNewTitle => 'معدّات جديدة';

  @override
  String get equipNewHint => 'مثلًا: حزام رفع الأثقال';

  @override
  String get homeOrderWeekdays => 'علامات الأسبوع';

  @override
  String get repsMaxTitle => 'التكرارات حتى';

  @override
  String get repsRangeHint => 'اضغط مطولًا على التكرارات لتحديد نطاق مثل 8-12.';

  @override
  String get repsRangeClear => 'إزالة النطاق';

  @override
  String get noteLinksLabel => 'الروابط';

  @override
  String get noteLinkAdd => 'إضافة رابط';

  @override
  String get noteLinkEdit => 'تعديل الرابط';

  @override
  String get noteLinkNameHint => 'الاسم';

  @override
  String get noteLinkUrlHint => 'عنوان الويب';

  @override
  String get noteLinkInvalid => 'يبدو هذا العنوان غير صحيح';

  @override
  String get changeRest => 'الراحة بين التمارين';

  @override
  String get changeRestHint => 'بعد آخر مجموعة، قبل التمرين التالي';

  @override
  String get notifSuppTake => 'تم التناول';

  @override
  String get sideRest => 'الراحة بين الجانبين';

  @override
  String get sideRestHint => 'تمارين كل جانب على حدة: أول ✓ ينهي جانبًا';

  @override
  String get gfxCompat => 'رسوميات متوافقة';

  @override
  String get gfxCompatHint => 'للهواتف التي تظهر فيها الحروف مكسورة. يبقى التمويه، وتصبح بعض التأثيرات أبسط';

  @override
  String get gfxRestartTitle => 'إعادة تشغيل GymMane؟';

  @override
  String get gfxRestartBody => 'يُغلق ثم يُفتح من جديد لتغيير طريقة رسم الشاشة. لن يضيع شيء مما حفظته.';

  @override
  String get gfxRestart => 'إعادة التشغيل';

  @override
  String get webSynced => 'تم التحديث بتغييرات من جهاز آخر';

  @override
  String get webSyncedPhone => 'وصلت تغييرات هاتفك';

  @override
  String get webWelcomeBlurb => 'كل شيء يبقى على خادمك الخاص. بلا حساب، بلا سحابة، بلا أي دفع.';

  @override
  String get webOwnServer => 'خادمك، قواعدك';

  @override
  String get webOwnServerWhy => 'بلا حسابات ولا سحابة طرف ثالث. بياناتك تعيش حيث تشغّله.';

  @override
  String get webServerSaved => 'محفوظ على خادمك';

  @override
  String get webServerOffline => 'تعذّر الوصول إلى خادمك';

  @override
  String get webServerLocal => 'محفوظ في هذا المتصفح';

  @override
  String get webServerTitle => 'خادمك';

  @override
  String webPhoneLast(String date) {
    return 'آخر نسخة من هاتفك: $date';
  }

  @override
  String get webPhoneNone => 'لا توجد نسخة من هاتفك بعد';

  @override
  String get webPhoneScan => 'جلب من الهاتف';

  @override
  String get webPhoneExport => 'إرسال إلى الهاتف';

  @override
  String get webPhoneExportDone => 'تُركت في المجلد المشترك. سيجلبها هاتفك عند المزامنة';

  @override
  String get webPhoneImported => 'وصلت تغييرات هاتفك';

  @override
  String get webPhoneNothing => 'لا جديد من هاتفك';

  @override
  String get webPhoneHow =>
      'فعّل على هاتفك النسخ الاحتياطي التلقائي إلى مجلد تزامنه عبر Syncthing. يجلب الخادم والهاتف تغييرات بعضهما تلقائيًا، والدمج لا يحذف أي شيء أبدًا.';

  @override
  String get webPhoneGuide => 'طريقة الإعداد';

  @override
  String get webSignOut => 'تسجيل الخروج';

  @override
  String get wearSyncTitle => 'الهاتف';

  @override
  String get wearSyncNever => 'لم تتم المزامنة بعد';

  @override
  String wearSyncLast(String when) {
    return 'تمت المزامنة $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n تمارين تنتظر الإرسال إلى الهاتف',
      one: 'تمرين واحد ينتظر الإرسال إلى الهاتف',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'زامِن الآن';

  @override
  String get wearSyncHow => 'على الهاتف، فعّل الإعدادات › ساعة Wear OS وافتح GymMane على الجهازين.';

  @override
  String get routinesOrder => 'إعادة ترتيب الروتينات';

  @override
  String get routinesOrderHint => 'اسحب لتغيير ترتيب ظهورها.';

  @override
  String get webPhoneOff => 'مزامنة الهاتف متوقفة على هذا الخادم';

  @override
  String get toolGroupBody => 'الجسم';

  @override
  String get toolNameProtein => 'البروتين';

  @override
  String get toolTitleProtein => 'البروتين اليومي';

  @override
  String get toolDescProtein => 'كم بروتينًا في اليوم';

  @override
  String get toolHintProtein => 'غرامات يوميًا، موزعة على وجباتك';

  @override
  String get proteinGoalLabel => 'الهدف';

  @override
  String get proteinExplain =>
      'يستند إلى النطاق الذي تتفق عليه معظم الدراسات لمن يتمرّنون: أكثر عندما تخسر الوزن، للحفاظ على عضلاتك. تجاوزه آمن، لكنه لا يضيف الكثير.';

  @override
  String get toolNameWater => 'الماء';

  @override
  String get toolTitleWater => 'الماء اليومي';

  @override
  String get toolDescWater => 'كم تشرب في اليوم';

  @override
  String get toolHintWater => 'لترات يوميًا، مع الطعام';

  @override
  String get waterTrainingLabel => 'التمرين يوميًا';

  @override
  String get waterExplain =>
      'نحو 35 مل لكل كيلوغرام من وزن الجسم، مع قليل إضافي لكل دقيقة تمرين. اشرب أكثر في الأيام الحارة.';

  @override
  String get autoBackupSync => 'مزامنة الآن';

  @override
  String get autoBackupMerged => 'وصلت تغييرات أجهزتك الأخرى';

  @override
  String get autoBackupShareHint =>
      'شارك هذا المجلد عبر Syncthing وسيجلب كل جهاز ما تتركه الأجهزة الأخرى هنا.';

  @override
  String get autoBackupKeepSync => 'إبقاء الأجهزة متزامنة';

  @override
  String get autoBackupKeepSyncHint => 'يحفظ بعد كل تغيير ويفحص المجلد كل بضع دقائق';

  @override
  String get webPhoneFolder => 'المجلد المشترك';

  @override
  String get webPhoneFolderHow =>
      'يُختار عند تثبيت الخادم. لتغييره، اضبط GYMMANE_SYNC في ملف ‎.env الخاص بالخادم وأعد تشغيله.';

  @override
  String get webPhoneOffHow => 'لتفعيلها، احذف GYMMANE_SYNC=off من ملف ‎.env الخاص بالخادم وأعد تشغيله.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تمت مزامنة $n هاتف',
      many: 'تمت مزامنة $n هاتفًا',
      few: 'تمت مزامنة $n هواتف',
      two: 'تمت مزامنة هاتفين',
      one: 'تمت مزامنة هاتف واحد',
      zero: 'لم يزامن أي هاتف بعد',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'تعذّرت قراءة المجلد: $error';
  }

  @override
  String get duplicateExercise => 'تكرار';

  @override
  String exerciseCopyName(String name) {
    return '$name (نسخة)';
  }

  @override
  String get foodAiRow => 'املأ بالذكاء الاصطناعي';

  @override
  String get foodAiRowHint => 'من ملصق أو لقطة شاشة أو رابط';

  @override
  String get foodAiTitle => 'طعام بالذكاء الاصطناعي';

  @override
  String get foodAiHow =>
      'انسخ الطلب والصقه في أي روبوت محادثة مع صورة الملصق الغذائي أو لقطة شاشة للمنتج أو رابطه. ثم الصق إجابته هنا.';

  @override
  String get foodAiCheck => 'تُملأ الاستمارة تلقائيًا. تحقق من القيم مقابل الملصق قبل الحفظ.';

  @override
  String get foodAiFill => 'املأ الطعام';

  @override
  String get foodAiFilled => 'تم ملء الطعام';

  @override
  String get foodAiFilledHint => 'تحقق من القيم قبل الحفظ';

  @override
  String get fastAdd => 'أضف صيامًا سابقًا';

  @override
  String get fastAddTitle => 'إضافة صيام';

  @override
  String get fastEditTitle => 'تعديل الصيام';

  @override
  String get fastStartRow => 'البداية';

  @override
  String get fastEndRow => 'النهاية';

  @override
  String get fastEndedAt => 'متى أنهيته؟';

  @override
  String fastLasted(String time) {
    return 'استمر $time';
  }

  @override
  String get fastErrFuture => 'لا يمكن أن تكون النهاية بعد الآن';

  @override
  String get fastErrOrder => 'يجب أن تأتي النهاية بعد البداية';

  @override
  String get fastErrShort => 'يستمر الصيام 10 دقائق على الأقل';

  @override
  String get fastErrOverlap => 'يتداخل مع صيام آخر';

  @override
  String get fastSaved => 'تم حفظ الصيام';

  @override
  String get fastAdjust => 'تعديل';

  @override
  String get keepCounting => 'واصل العدّ';

  @override
  String get keepCountingHint => 'ينبّه عند وقتك ويستمر حتى توقفه';

  @override
  String get holdOvertime => 'وقت إضافي';

  @override
  String get pairSetting => 'زوج دمبل';

  @override
  String get pairSettingHint => 'سجّل وزن واحد فقط. الحجم يحسب الاثنين.';

  @override
  String get helpCommon => 'أسئلة شائعة';

  @override
  String get helpQuestions => 'أسئلة';

  @override
  String get helpNoResults => 'لا شيء يطابق ذلك. جرّب كلمة أخرى';

  @override
  String get helpLbQ => 'هل يمكنني استخدام الرطل لتمرين واحد فقط؟';

  @override
  String helpLbA(String option) {
    return 'نعم. أثناء التمرين، افتح قائمة ⋯ الخاصة بالتمرين واختر «$option».';
  }

  @override
  String get helpSupersetQ => 'كيف أعمل سوبرسِت؟';

  @override
  String get helpSupersetA => 'في محرر الروتين، اضغط على الرابط بين تمرينين لربطهما.';

  @override
  String get helpRangeQ => 'كيف أحدد نطاق تكرارات مثل 8-12؟';

  @override
  String get helpRangeA => 'في محرر الروتين، اضغط مطولًا على التكرارات.';

  @override
  String get helpRestQ => 'هل يمكن أن يكون لكل تمرين راحته الخاصة؟';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'نعم: افتح التمرين › $settings › $rest. الراحة الافتراضية في الإعدادات › $section.';
  }

  @override
  String get helpSidesQ => 'كيف أسجّل اليسار واليمين كلًّا على حدة؟';

  @override
  String helpSidesA(String settings, String sides) {
    return 'افتح التمرين › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'الدمبل: أسجّل واحدًا أم الاثنين؟';

  @override
  String helpPairA(String pair) {
    return 'واحدًا. فعّل «$pair» في إعدادات التمرين وسيحسب الحجم الاثنين.';
  }

  @override
  String get helpKeepQ => 'هل يمكن لمجموعة موقوتة أن تتجاوز الوقت؟';

  @override
  String helpKeepA(String keep) {
    return 'نعم: فعّل «$keep» في إعدادات التمرين. ينبّه عند وقتك ويواصل العدّ حتى توقفه.';
  }

  @override
  String get helpDayOffQ => 'كيف أحدد يوم راحة أو مرض أو سفر؟';

  @override
  String get helpDayOffA => 'في الرئيسية، اضغط مطولًا على اليوم في أسبوعك. السلسلة والتذكير لن يمسّاه.';

  @override
  String get helpImportQ => 'هل يمكنني جلب تماريني من Hevy أو Strong أو تطبيق آخر؟';

  @override
  String helpImportA(String section, String row) {
    return 'نعم: الإعدادات › $section › $row. يقرأ أيضًا FitNotes وFitbod وJEFIT وStrongLifts وLiftosaur وLyfta.';
  }

  @override
  String get helpPhoneQ => 'كيف أنقل بياناتي إلى هاتف جديد؟';

  @override
  String helpPhoneA(String section, String import) {
    return 'صدّر نسخة من الإعدادات › $section وافتحها على الهاتف الجديد عبر «$import».';
  }

  @override
  String get helpSlowQ => 'التطبيق بطيء على هاتفي';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'الإعدادات › $section › $perf › $lite. يوقف التمويه، وهو الجزء الأثقل.';
  }

  @override
  String get helpStreakQ => 'لماذا انقطعت سلسلتي؟';

  @override
  String helpStreakA(String section, String row) {
    return 'مع الخطة الأسبوعية، يقطعها أي يوم مخطط بلا تمرين. علّم اليوم كراحة بضغطة مطولة في الرئيسية، أو فعّل الإعدادات › $section › $row ليُحتسب هدفك الأسبوعي فقط.';
  }

  @override
  String get helpPlatesQ => 'كم قرصًا أضع على البار؟';

  @override
  String helpPlatesA(String tool, String places) {
    return 'استخدم «$tool» في الأدوات. أقراص صالتك والبار تُضبط في «$places».';
  }

  @override
  String get helpRaceQ => 'كيف أقارن نفسي بآخر تمرين؟';

  @override
  String helpRaceA(String race) {
    return 'أثناء التمرين، اضغط على الشارة في الأعلى: «$race».';
  }

  @override
  String get helpFastQ => 'نسيت إنهاء صيامي';

  @override
  String helpFastA(String adjust) {
    return 'أنهِه واضغط «$adjust» في الإشعار، أو اضغط على الصيام في لوحة الصيام لتغيير أوقاته.';
  }

  @override
  String get helpGo => 'أرِني';

  @override
  String get helpHomeOrderQ => 'هل يمكنني تغيير ترتيب الرئيسية؟';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'نعم: الإعدادات › $section › «$row». اضغط مطولًا واسحب الأقسام، أو أوقف ما لا تستخدمه.';
  }

  @override
  String get helpCustomQ => 'هل يمكنني إنشاء تمرين خاص بي؟';

  @override
  String helpCustomA(String button) {
    return 'نعم: في التمارين اضغط «$button». تختار الاسم والعضلات والمعدات، ويعمل مثل أي تمرين آخر.';
  }

  @override
  String get helpWarmupQ => 'هل يضيف التطبيق مجموعات الإحماء عني؟';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'نعم: افتح التمرين › $settings › «$warm». لحسابها يدويًا استخدم «$tool» في الأدوات.';
  }

  @override
  String get helpPassQ => 'هل يمكنني حفظ بطاقة الصالة في التطبيق؟';

  @override
  String helpPassA(String row, String section) {
    return 'نعم: «$row» في الإعدادات › $section. تعرض الباركود أو رمز QR للمسح عند الباب.';
  }

  @override
  String get helpStepsQ => 'لماذا لا أرى خطواتي؟';

  @override
  String helpStepsA(String row, String section) {
    return 'تُقرأ الخطوات من Health Connect الموجود في Android 14 وما بعده. لا يتوفر في الهواتف الأقدم. إن كان لديك، فعّل «$row» في الإعدادات › $section.';
  }

  @override
  String get helpNfcQ => 'هل يمكنني بدء التمرين بلمس هاتفي؟';

  @override
  String helpNfcA(String row, String section) {
    return 'نعم، بملصق NFC: «$row» في الإعدادات › $section. ألصقه في الصالة ولمسه يفتح تمرين اليوم.';
  }

  @override
  String get helpCleanQ => 'كيف أجعل شاشة التغذية أبسط؟';

  @override
  String helpCleanA(String button) {
    return 'في التغذية، اضغط زر المنزلقات في الأعلى («$button») وأوقف ما لا تتابعه.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'يعمل أيضًا على $muscles';
  }

  @override
  String get wearSyncAllow => 'السماح بالبلوتوث';

  @override
  String get wearSyncSearching => 'جارٍ البحث عن الهاتف…';

  @override
  String get wearSyncNotFound => 'لم يُعثر على الهاتف';

  @override
  String get wearSyncBluetoothOff => 'البلوتوث مغلق';

  @override
  String get watchRow => 'ساعة Wear OS';

  @override
  String get watchTitle => 'ساعة Wear OS';

  @override
  String get watchSubtitle => 'روتيناتك على معصمك، وتمارينك تعود إلى هاتفك';

  @override
  String get watchPoint1 => 'ثبّت GymMane على الساعة';

  @override
  String get watchPoint1Body => 'إنه التطبيق نفسه الموجود على الهاتف. اضغط لرؤية دليل التثبيت.';

  @override
  String get watchPoint2 => 'افتح GymMane على الجهازين';

  @override
  String get watchPoint2Body => 'يتزامنان وحدهما عبر البلوتوث الذي يربط الهاتف والساعة أصلًا. بلا إنترنت.';

  @override
  String get watchPoint3 => 'تمرّن بالساعة';

  @override
  String get watchPoint3Body =>
      'ما تفعله على الساعة يصل إلى الهاتف في المرة القادمة التي يكون فيها الاثنان مفتوحين.';

  @override
  String get watchUse => 'المزامنة مع الساعة';

  @override
  String get watchUseHint => 'فقط إن كانت لديك ساعة. يطلب إذن البلوتوث';

  @override
  String get watchTurnOnBluetooth => 'شغّل البلوتوث';

  @override
  String get watchSyncNow => 'زامِن الآن';

  @override
  String get watchSearching => 'جارٍ البحث عن الساعة…';

  @override
  String get watchSearchingHint => 'افتح GymMane على الساعة إن لم يكن مفتوحًا.';

  @override
  String get watchBluetoothOff => 'البلوتوث مغلق.';

  @override
  String get watchNotFound => 'لم يُعثر على الساعة. افتح GymMane عليها وحاول مجددًا.';

  @override
  String get watchNever => 'لم تتم المزامنة بعد.';

  @override
  String watchLast(String when) {
    return 'تمت المزامنة $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'تمت المزامنة مع $name $when.';
  }

  @override
  String get watchTip => 'تجريبي: لم يُجرَّب على كل الساعات بعد. إن لم يعمل، أخبرنا على GitHub.';

  @override
  String get mineralsTracker => 'الحديد والبوتاسيوم';

  @override
  String get ironLabel => 'الحديد';

  @override
  String get potassiumLabel => 'البوتاسيوم';

  @override
  String mineralsCoverage(int known, int total) {
    return '$known من $total أطعمة اليوم فيها الحديد والبوتاسيوم';
  }

  @override
  String get mineralsHint =>
      'قلّة من الأطعمة في القائمة تأتي مع الحديد والبوتاسيوم، لذا يحسب المجموع ما يحتويها فقط. أضفها إلى أطعمتك أو بالذكاء الاصطناعي.';

  @override
  String get qsRow => 'مربعات الإعدادات السريعة';

  @override
  String get qsRowHint => 'تمرين اليوم أو بطاقة النادي، من اللوحة العلوية';

  @override
  String get qsTitle => 'مربعات الإعدادات السريعة';

  @override
  String get qsSubtitle => 'اسحب الإعدادات السريعة للأسفل وادخل بلمسة واحدة دون البحث عن التطبيق';

  @override
  String get qsToday => 'تمرين اليوم';

  @override
  String get qsTodayHint => 'مثل ملصق NFC: يفتح ما هو مقرر لليوم';

  @override
  String get qsPass => 'بطاقة النادي';

  @override
  String qsPassHint(String name) {
    return 'يفتح $name لتمريرها عند المدخل';
  }

  @override
  String get qsPassNone => 'أضف بطاقة النادي أولًا';

  @override
  String get qsRest => 'يوم راحة';

  @override
  String get qsAdd => 'إضافة';

  @override
  String get qsAdded => 'تمت الإضافة';

  @override
  String get qsManual => 'اسحب الإعدادات السريعة للأسفل، واضغط على القلم، واسحب مربع GymMane إلى مربعاتك.';

  @override
  String get qsPassUse => 'الفتح من الإعدادات السريعة';

  @override
  String get qsPassUseHint => 'مربع الإعدادات السريعة يفتح هذه البطاقة';

  @override
  String get measureAbdomen => 'البطن';

  @override
  String get bfNeckBelow => 'الرقبة (أسفل تفاحة آدم)';

  @override
  String get bfAbdomen => 'البطن (عند السرة)';

  @override
  String get bfWaistNarrow => 'الخصر (أضيق نقطة)';

  @override
  String get bfHipWide => 'الورك (أعرض نقطة)';

  @override
  String get measureBp => 'ضغط الدم';

  @override
  String get measureLeft => 'اليسار';

  @override
  String get measureRight => 'اليمين';

  @override
  String get measureLeftShort => 'ي';

  @override
  String get measureRightShort => 'م';

  @override
  String get measureOneValue => 'قيمة واحدة';

  @override
  String get measureNoteHint => 'ملاحظة (اختيارية)';

  @override
  String get bpHigh => 'الانقباضي';

  @override
  String get bpLow => 'الانبساطي';

  @override
  String get bpPulse => 'النبض';

  @override
  String get bpPulseAdd => '+ النبض';

  @override
  String get autoHold => 'ربط المجموعات الموقوتة';

  @override
  String get autoHoldHint => 'بعد الراحة تبدأ المجموعة الموقوتة التالية وحدها';

  @override
  String get recoveryTitle => 'التعافي';

  @override
  String get recoverySettingHint => 'الساونا والبرد والتنفس، بعيدًا عن تمارين الأثقال';

  @override
  String get recoveryKindSauna => 'ساونا';

  @override
  String get recoveryKindCold => 'غطس بارد';

  @override
  String get recoveryKindContrast => 'تبديل';

  @override
  String get recoveryKindBreath => 'تنفس';

  @override
  String get recoveryDescSauna => 'الوقت والحرارة والجولات';

  @override
  String get recoveryDescCold => 'حمام ثلج أو دش بارد';

  @override
  String get recoveryDescContrast => 'حار وبارد، جولة بعد جولة';

  @override
  String get recoveryDescBreath => 'موجّه، لتهدئة كل شيء';

  @override
  String get recoveryThisWeek => 'هذا الأسبوع';

  @override
  String get recoveryHeat => 'حرارة';

  @override
  String get recoveryCold => 'برد';

  @override
  String get recoveryLog => 'سجّل';

  @override
  String get recoveryRecent => 'الأحدث';

  @override
  String get recoveryEmpty =>
      'لا شيء بعد. سجّل ساونا أو غطسًا باردًا أو بضع دقائق من التنفس: يبقى منفصلًا عن تمارينك.';

  @override
  String get recoveryMinutes => 'دقائق';

  @override
  String get recoveryTemp => 'الحرارة';

  @override
  String get recoveryRounds => 'الجولات';

  @override
  String get recoveryAdd => 'إضافة';

  @override
  String get recoveryNoteHint => 'كيف كان الشعور؟ (اختياري)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'توقيت';

  @override
  String get recoveryTimerStop => 'إيقاف';

  @override
  String get recoveryDeleteTitle => 'حذف هذا الإدخال؟';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n جولات', one: 'جولة واحدة');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min د هذا الأسبوع';
  }

  @override
  String get breathIn => 'شهيق';

  @override
  String get breathHold => 'احبس';

  @override
  String get breathOut => 'زفير';

  @override
  String get breathRest => 'راحة';

  @override
  String get breathBox => 'مربع';

  @override
  String get breathRelax => 'استرخاء';

  @override
  String get breathEven => 'متساوٍ';

  @override
  String get breathStart => 'ابدأ';

  @override
  String get breathAgain => 'مرة أخرى';

  @override
  String get breathDone => 'تم';

  @override
  String get mealAiNoData => 'أجاب الذكاء الاصطناعي بكلام، بلا بيانات';

  @override
  String get mealAiNoDataHint =>
      'الصق الطلب كاملًا مرة أخرى. بعض المساعدين يرفضون إذا لم يروا الصورة أو كانت الوجبة غير واضحة: صفها في جملة واحدة.';

  @override
  String get mealAiCutOff => 'انقطعت الإجابة';

  @override
  String get mealAiCutOffHint => 'اطلب منه إرسال الباقي، أو الإجابة بعدد أقل من الأطعمة.';

  @override
  String get recoveryGoal => 'الهدف';

  @override
  String get recoveryRest => 'راحة';

  @override
  String get recoveryStart => 'بدء المؤقت';

  @override
  String get recoveryJustLog => 'سجّل بدون مؤقت';

  @override
  String get recoveryWhen => 'متى';

  @override
  String get recoveryWhenHelp => 'متى كانت الجلسة؟';

  @override
  String get recoveryErrFuture => 'هذا الوقت لم يحن بعد';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'الجولة $n من $total';
  }

  @override
  String get recoveryPause => 'إيقاف مؤقت';

  @override
  String get recoveryResume => 'متابعة';

  @override
  String get recoveryNext => 'التالي';

  @override
  String get recoveryFinish => 'إنهاء';

  @override
  String get recoveryOvertime => 'إضافي';

  @override
  String get recoveryFeel => 'كيف كان الشعور؟';

  @override
  String get recoveryFeelLow => 'أسوأ';

  @override
  String get recoveryFeelHigh => 'أفضل';

  @override
  String get recoveryGoalHeat => 'هدف الحرارة (دقائق أسبوعيًا)';

  @override
  String get recoveryGoalCold => 'هدف البرد (دقائق أسبوعيًا)';

  @override
  String recoveryOfGoal(int min) {
    return 'من $min د هذا الأسبوع';
  }

  @override
  String recoveryBestCold(String time) {
    return 'أطول برد: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'أطول حبس: $time';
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
  String get recoveryMobility => 'المرونة والإطالة';

  @override
  String get recoveryMobilityHint => 'افتح تمارين الإطالة في المكتبة';

  @override
  String get recoveryTipTitle => 'قبل أن تبدأ';

  @override
  String get recoveryTipBody =>
      'اشرب الماء، واخرج إذا شعرت بدوار، ولا تمارس البرد الشديد وحدك أبدًا. إذا كانت لديك مشكلة في القلب أو ضغط الدم، فاسأل طبيبك أولًا.';

  @override
  String get recoveryTipOk => 'فهمت';

  @override
  String get breathRetention => 'حبس النفس';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths أنفاس عميقة، ثم ازفر واحبس ما دام ذلك مريحًا. $rounds جولات.';
  }

  @override
  String get breathRetentionSafe => 'جالسًا أو مستلقيًا، وليس في الماء أو أثناء القيادة أبدًا.';

  @override
  String get breathFast => 'تنفس بعمق';

  @override
  String get breathHoldOut => 'ازفر واحبس';

  @override
  String get breathRelease => 'تنفس';

  @override
  String get breathRecover => 'اشهق واحبس';

  @override
  String get bodyLoadSetting => 'احتساب وزن جسمك';

  @override
  String get bodyLoadSettingHint =>
      'يستخدم الحجم وزن جسمك في ذلك اليوم مع الوزن المضاف (ناقص المساعدة في التمارين المساعَدة). تبقى الأرقام القياسية على الوزن المضاف.';

  @override
  String get lengthUnitsLabel => 'قياسات الجسم';

  @override
  String get workoutFullView => 'عرض كامل';

  @override
  String routineRepeatTag(int n, int total) {
    return 'الكتلة $n من $total';
  }

  @override
  String get routineAddAgain => 'أضفه مرة أخرى';

  @override
  String get routineAddAgainHint => 'كرّره لاحقًا في هذا التمرين، بمجموعاته الخاصة';

  @override
  String get routineAddedAgain => 'أضيف مرة أخرى في النهاية';

  @override
  String get routineAddedAgainHint => 'اسحبه إلى حيث تؤديه';

  @override
  String get restGlowSetting => 'ضوء عند انتهاء الراحة';

  @override
  String get restGlowHint => 'تتوهج حواف الشاشة عند انتهاء الراحة، لتلاحظ ذلك حتى إن لم تسمع التنبيه';

  @override
  String bodyweightRatio(String x) {
    return 'الحد الأقصى المقدّر لديك $x× وزن جسمك';
  }

  @override
  String get healthAddReading => 'إضافة قراءة';

  @override
  String get healthFromYours => 'من Health Connect وقراءاتك · آخر 30 يومًا';

  @override
  String get reportKindSummary => 'ملخص';

  @override
  String get reportKindSummaryHint => 'الفترة بنظرة: المجاميع والأرقام القياسية والمتوسطات';

  @override
  String get reportKindTraining => 'التدريب';

  @override
  String get reportKindTrainingHint => 'لمدربك: كل تمرين بمجموعاته وRPE والملاحظات';

  @override
  String get reportKindNutrition => 'التغذية';

  @override
  String get reportKindNutritionHint => 'لأخصائي التغذية: الأهداف والمجاميع اليومية وكل وجبة';

  @override
  String get reportKindFull => 'كل شيء';

  @override
  String get reportKindFullHint => 'التدريب والتغذية والجسم والصحة، يومًا بيوم';

  @override
  String get reportKindFullNoFoodHint => 'التدريب والجسم والصحة، يومًا بيوم';

  @override
  String get reportKickerTraining => 'تقرير تدريب مفصّل';

  @override
  String get reportKickerNutrition => 'تقرير التغذية';

  @override
  String get reportKickerFull => 'تقرير كامل';

  @override
  String get reportWorkoutLog => 'سجل التمارين';

  @override
  String get reportFoodLog => 'سجل الطعام';

  @override
  String get reportDayByDay => 'يومًا بيوم';

  @override
  String get reportGoalsLabel => 'الهدف اليومي';

  @override
  String get reportGoalsRest => 'الهدف في أيام الراحة';

  @override
  String get reportKcalOnTarget => 'أيام ضمن 10 % من هدف السعرات';

  @override
  String get reportProteinMet => 'أيام بلوغ هدف البروتين';

  @override
  String get reportDailyTotals => 'المجاميع اليومية';

  @override
  String get reportDateCol => 'التاريخ';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n قراءات', one: 'قراءة واحدة');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'الصحة · المتوسط اليومي';

  @override
  String get reportBodyHealth => 'الجسم والصحة';

  @override
  String get reportCopyMarkdown => 'نسخ كـ Markdown';

  @override
  String reportDetailCap(int n) {
    return 'تغطي التقارير المفصلة حتى $n يومًا، وتنتهي في آخر يوم اخترته.';
  }

  @override
  String get nutritionCopyDay => 'نسخ اليوم';

  @override
  String get nutritionCopyFood => 'الطعام فقط';

  @override
  String get nutritionCopyFoodHint => 'الوجبات والأطعمة والسعرات والمغذيات';

  @override
  String get nutritionCopyAll => 'اليوم كاملًا';

  @override
  String get nutritionCopyAllHint => 'وأيضًا تمرينك ووزنك وبيانات صحتك';

  @override
  String get routineGroupHint => 'المجموعة مجلد لترتيب برامجك. تبقى التمارين داخل البرنامج.';

  @override
  String get ramadanSuhoor => 'السحور';

  @override
  String get ramadanIftar => 'الإفطار';

  @override
  String get ramadanMode => 'وضع رمضان';

  @override
  String get ramadanModeHint =>
      'صم من السحور إلى الإفطار كل يوم، وعُدّ صيامك والأيام التي ستقضيها. يصبح الفطور والعشاء سحورًا وإفطارًا.';

  @override
  String get ramadanTimesHint => 'استخدم مواقيت مدينتك وعدّلها كل بضعة أيام.';

  @override
  String ramadanDay(int n) {
    return 'رمضان · اليوم $n';
  }

  @override
  String get ramadanUntilIftar => 'حتى الإفطار';

  @override
  String get ramadanEatWindow => 'يمكنك الأكل';

  @override
  String ramadanIftarAt(String time) {
    return 'الإفطار عند $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'السحور حتى $time';
  }

  @override
  String get ramadanSkippedToday => 'لا تصوم اليوم';

  @override
  String get ramadanSkippedHint => 'يُحتسب يومًا للقضاء';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يوم صيام',
      few: '$n أيام صيام',
      two: 'صيامان',
      one: 'صيام واحد',
    );
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n للقضاء';
  }

  @override
  String get ramadanSkip => 'لا أصوم اليوم';

  @override
  String get ramadanSkipUndo => 'أصوم اليوم';

  @override
  String get ramadanRestart => 'ابدأ رمضان جديدًا';

  @override
  String get ramadanRestartBody => 'تعود أيام صيامك والأيام التي عليك قضاؤها إلى الصفر.';

  @override
  String get trendFullView => 'عرض كامل';

  @override
  String get trendTop => 'أثقل مجموعة';

  @override
  String get trendTopAssisted => 'أقل مساعدة';

  @override
  String get trendReps => 'أكثر تكرارات';

  @override
  String get trendVolume => 'الحجم';

  @override
  String get trendTotalReps => 'مجموع التكرارات';

  @override
  String get trendSlope => 'الاتجاه';

  @override
  String get trendFlat => 'ثابت';

  @override
  String trendUpMonth(String v) {
    return 'ارتفاع بنحو $v شهريًا';
  }

  @override
  String trendDownMonth(String v) {
    return 'انخفاض بنحو $v شهريًا';
  }

  @override
  String trendUpWeek(String v) {
    return 'ارتفاع بنحو $v أسبوعيًا';
  }

  @override
  String trendDownWeek(String v) {
    return 'انخفاض بنحو $v أسبوعيًا';
  }

  @override
  String get trendFlatLine => 'ثابت خلال هذه الفترة';

  @override
  String trendPerMonth(String v) {
    return '$v/شهر';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/أسبوع';
  }

  @override
  String get trendLineHint => 'الخط المتقطع هو اتجاهك. اسحب على الرسم لرؤية كل يوم.';

  @override
  String get trendNeedMore => 'سجّله مرتين أخريين في هذه الفترة لترى اتجاهًا.';

  @override
  String get muscleGoalsHint => 'كم مجموعة صعبة تريد لكل عضلة. اختر مستوى للجميع، ثم اضبط كل عضلة.';

  @override
  String get muscleGoalsAll => 'كل العضلات';

  @override
  String get muscleLevelKeep => 'محافظة';

  @override
  String get muscleLevelLight => 'خفيف';

  @override
  String get muscleLevelStandard => 'قياسي';

  @override
  String get muscleLevelHigh => 'مرتفع';

  @override
  String get muscleLevelMax => 'مرتفع جدًا';

  @override
  String get muscleGoalsWeek => 'أسبوعيًا';

  @override
  String get muscleGoalsMonth => 'شهريًا';

  @override
  String get muscleGoalOff => 'لا أمرّنها';

  @override
  String get muscleGoalReset => 'مثل الجميع';

  @override
  String get muscleGoalsEdit => 'الأهداف';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done من $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n من $total عضلات ضمن الهدف';
  }

  @override
  String get addMusclesWidget => 'إضافة أداة المجموعات لكل عضلة';

  @override
  String get widgetHintMuscles => 'مجموعاتك هذا الأسبوع لكل عضلة، كقائمة';

  @override
  String get bodyShareSetting => 'نسبة وزن الجسم';

  @override
  String get bodyShareHint => 'كم من وزنك تحرّك. الضغط نحو 65 %، والعقلة والقرفصاء 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'قيمتك الخاصة · اضغط للعودة إلى $percent %';
  }

  @override
  String get recoveryAdjust => 'ضبط';

  @override
  String get recoverySpeedTitle => 'تعافيك';

  @override
  String get recoverySpeedHint => 'إذا قالت الخريطة إن العضلة جاهزة وما زالت تؤلمك، فاختر بطيء.';

  @override
  String get recoverySpeedLabel => 'سرعة تعافيك';

  @override
  String get recoverySpeedFast => 'سريع';

  @override
  String get recoverySpeedNormal => 'عادي';

  @override
  String get recoverySpeedSlow => 'بطيء';

  @override
  String get recoveryHowItWorks =>
      'يحسب كل مجموعة بتكراراتها، ومدى ثقلها عليك (مقارنة بأفضل ما لديك في ذلك التمرين)، والجهد الذي تسجله: المجموعة حتى الفشل تُتعب أكثر من مجموعة بثلاث تكرارات احتياطية، والجلسة الطويلة تحتاج وقتًا أطول لتزول.';

  @override
  String get trendChange => 'التغير في الفترة';

  @override
  String get trendCount => 'الإدخالات';

  @override
  String get trendLow => 'الأدنى';

  @override
  String get dayTapHint => 'اضغط على تمرين أو على الوقت لتصحيحه.';

  @override
  String get forgotEndTitle => 'نسيت الإنهاء؟';

  @override
  String forgotEndBody(String time) {
    return 'كانت آخر مجموعة لك عند $time. إذا توقفت هناك، فأنهِ التمرين في ذلك الوقت لتكون المدة صحيحة.';
  }

  @override
  String forgotEndAction(String time) {
    return 'إنهاء عند $time';
  }

  @override
  String get suppProgressTitle => 'سلسلة المكملات';

  @override
  String get suppProgressAll => 'كل المكملات';

  @override
  String get suppStreakNow => 'السلسلة';

  @override
  String get suppStreakBest => 'أفضل سلسلة';

  @override
  String get suppThisMonth => 'هذا الشهر';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يومًا',
      few: '$n أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'أُخذت كلها';

  @override
  String get suppLegendSome => 'بعضها';

  @override
  String get suppLegendNone => 'فائتة';

  @override
  String get suppEachOne => 'كل واحد، آخر 30 يومًا';

  @override
  String get suppSince => 'تتناوله منذ';

  @override
  String get suppTotalTakes => 'عدد المرات';

  @override
  String get suppLast30 => 'آخر 30 يومًا';

  @override
  String get suppNotDueYet => 'لا شيء مستحق بعد';

  @override
  String get scanRow => 'امسح باركود';

  @override
  String get scanRowHint => 'عبر GymMane Scanner';

  @override
  String get scannerTitle => 'GymMane Scanner';

  @override
  String get scannerKicker => 'تطبيق مجتمعي · ليس جزءًا من GymMane';

  @override
  String get scannerBody => 'امسح الباركود ويرسل لك الطعام جاهزًا للمراجعة.';

  @override
  String get scannerBody2 => 'يبحث عن المنتجات عبر الإنترنت، لذا له تطبيقه الخاص.';

  @override
  String get scannerGet => 'احصل على GymMane Scanner';

  @override
  String get routeDistanceCaps => 'المسافة';

  @override
  String get routeSplits => 'الأجزاء';

  @override
  String get routePaceCaps => 'الوتيرة';

  @override
  String get routeLabel => 'المسار';

  @override
  String get routeMoving => 'وقت الحركة';

  @override
  String get routeClimb => 'الارتفاع المكتسب';

  @override
  String get routeHeart => 'متوسط النبض';

  @override
  String get routeSpeed => 'متوسط السرعة';

  @override
  String get routeEnergy => 'السعرات';

  @override
  String get routeBpm => 'نبضة/د';

  @override
  String get routeLook => 'شكل المسار';

  @override
  String get routeLookNormal => 'عادي';

  @override
  String get routeLook3d => 'ثلاثي الأبعاد';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'لون الخط';

  @override
  String get importRoute => 'استيراد مسار';

  @override
  String get importRouteHint => 'GPX أو FIT · Strava وGarmin وKomoot';

  @override
  String get routeNoneFound => 'لا يوجد مسار في هذا الملف';

  @override
  String get routeAlreadyHere => 'هذه المسارات موجودة من قبل';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'أُضيف $n مسارًا',
      few: 'أُضيفت $n مسارات',
      two: 'أُضيف مساران',
      one: 'أُضيف المسار',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'أضف المسار';

  @override
  String get routeAddHint => 'GPX أو FIT من ساعتك أو Strava أو Komoot';

  @override
  String get useRuler => 'استخدم المسطرة';

  @override
  String get aiSetting => 'ميزات الذكاء الاصطناعي';

  @override
  String get importPasteHintNoAi => 'الصق روتينًا هنا: روتينًا مشاركًا من GymMane أو JSON أو CSV.';

  @override
  String get momentAddNote => 'أضف ملاحظة';

  @override
  String get momentNoteTitle => 'ملاحظة الصورة';

  @override
  String get momentNoteHint => 'الضخ، الإضاءة، وقت اليوم…';

  @override
  String get saveChangesPickBody =>
      'اختر التغييرات التي تريد الاحتفاظ بها. في المرة القادمة التي تبدأ فيها الروتين ستجدها فيه.';

  @override
  String get stretchStartNow => 'ابدأ الآن';

  @override
  String get stretchStartHint => 'جلسة بهذا التمدد فقط، لتسجيله';

  @override
  String get stretchAddToSession => 'أضف إلى التمرين';

  @override
  String get stretchAddHint => 'يُضاف إلى التمرين المفتوح لديك';

  @override
  String get hevyPasteRow => 'الصق تمرينًا من Hevy';

  @override
  String get hevyPasteHint =>
      'في Hevy، شارك التمرين كنص وانسخه والصقه هنا. تُطابق التمارين مع المكتبة بالاسم.';

  @override
  String get hevyPasteNothing => 'لا توجد مجموعات في هذا النص بعد.';

  @override
  String get hevyImport => 'أضف إلى السجل';

  @override
  String get routesBeta => 'المسارات';

  @override
  String get routesBetaHint => 'الجري وركوب الدراجة والمشي من ملفات GPX أو FIT';

  @override
  String get routesEmpty =>
      'استورد جريًا أو رحلة دراجة أو مشيًا من Strava أو Garmin أو Komoot أو ساعتك (GPX أو FIT) وسيظهر هنا مع خريطته وأجزائه وأرقامه الأفضل.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n مسارًا',
      few: '$n مسارات',
      two: 'مساران',
      one: 'مسار واحد',
    );
    return '$_temp0 هذا الشهر · $distance';
  }

  @override
  String get routeBestsCaps => 'الأفضل';

  @override
  String get routeRecord => 'الرقم القياسي';

  @override
  String get routeLongest => 'الأطول';

  @override
  String routeYourBest(String time) {
    return 'أفضل رقم لك $time';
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
  String get widgetGlassSetting => 'خلفية شفافة';

  @override
  String get widgetGlassHint =>
      'تُظهر خلفية هاتفك وراء الأدوات. على سامسونج مع One UI 7 أو أحدث تظهر ضبابية.';

  @override
  String get widgetOpacity => 'الشفافية';

  @override
  String get saveToMyFoods => 'احفظ في أطعمتي';

  @override
  String get savedToMyFoods => 'تم الحفظ في أطعمتي';

  @override
  String get feelTitle => 'كيف كان؟';

  @override
  String get feelStars => 'التقييم';

  @override
  String get feelStrain => 'الجهد';

  @override
  String get strainLevel1 => 'سهل';

  @override
  String get strainLevel2 => 'مريح';

  @override
  String get strainLevel3 => 'صعب';

  @override
  String get strainLevel4 => 'صعب جدًا';

  @override
  String get strainLevel5 => 'بكل طاقتي';

  @override
  String get stickerAdd => 'أضف آخر';

  @override
  String get inYourRoutines => 'في روتيناتك';

  @override
  String get progEffortCap => 'أقصى جهد';

  @override
  String nextTough(String cap) {
    return 'الوزن نفسه: المرة الماضية تجاوزت $cap';
  }

  @override
  String get colorPickTitle => 'لونك';

  @override
  String get colorPickUse => 'استخدم هذا اللون';

  @override
  String get tplCalisPush => 'تدرّج دفع بوزن الجسم من 5 مستويات، من التمارين السلبية إلى الضغط بذراع واحدة';

  @override
  String get tplCalisPull => 'إحماء مع 5 مستويات من التجديف والتعليق إلى العقلة الصارمة';

  @override
  String get tplCalisSquat => 'إحماء مع 5 مستويات من القرفصاء العميقة إلى قرفصاء المسدس بلا مساعدة';

  @override
  String get holdToFinish => 'اضغط مطولًا للإنهاء';

  @override
  String get arrangeAction => 'ترتيب';

  @override
  String get arrangeTitle => 'رتّب هذا الروتين';

  @override
  String get arrangeSpread => 'وزّع العضلات';

  @override
  String get arrangeSpreadHint => 'يعيد الترتيب كي لا تتكرر العضلة نفسها مرتين متتاليتين';

  @override
  String get arrangePair => 'كوّن سوبرسيت';

  @override
  String get arrangePairHint => 'يربط التمارين المتتالية التي لا تشترك في عضلة';

  @override
  String get arrangeSpreadDone => 'أُعيد ترتيب الروتين';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'تم تكوين $n سوبرسيت',
      few: 'تم تكوين $n سوبرسيتات',
      two: 'تم تكوين سوبرسيتين',
      one: 'تم تكوين سوبرسيت واحد',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'الترتيب جيد بالفعل';

  @override
  String get wearHeartLive => 'النبض أثناء التمارين';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n قراءة',
      few: '$n قراءات',
      two: 'قراءتان',
      one: 'قراءة واحدة',
      zero: 'لا قراءات بعد',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'طبيعي';

  @override
  String get bpElevated => 'مرتفع قليلًا';

  @override
  String get bpStage1 => 'مرتفع · المرحلة 1';

  @override
  String get bpStage2 => 'مرتفع · المرحلة 2';

  @override
  String get bpCrisis => 'مرتفع جدًا';

  @override
  String get bpInNormal => 'قراءات طبيعية';

  @override
  String bpShare(int a, int b) {
    return '$a من $b';
  }

  @override
  String get bpAvgPulse => 'متوسط النبض';

  @override
  String get bpGuide => 'التصنيفات وفق دليل AHA: الطبيعي أقل من 120/80.';

  @override
  String get bpEmpty => 'سجّل ضغط دمك وسترى هنا: آخر قراءة وكيف تتغير وكل القراءات.';

  @override
  String get bpDeleteTitle => 'حذف هذه القراءة؟';

  @override
  String get historyAsRoutine => 'احفظ كروتين';

  @override
  String get historyAllWarmup => 'علّم الكل كإحماء';

  @override
  String get historyUnmarkWarmup => 'إلغاء الإحماء';

  @override
  String get openExerciseSettings => 'إعدادات التمرين';

  @override
  String get suppOrderTitle => 'ترتيب المكملات';

  @override
  String get suppOrderHint => 'اسحبها بالترتيب الذي تتناولها به.';

  @override
  String get suppOrderByTime => 'رتّب حسب الوقت';

  @override
  String suppHistoryTitle(String date) {
    return 'هل تناولته كل يوم منذ $date؟';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يضع علامة على الأيام الـ$count التي كانت مستحقة، لتبدأ إحصاءاتك بسجلك.',
      few: 'يضع علامة على الأيام الـ$count التي كانت مستحقة، لتبدأ إحصاءاتك بسجلك.',
      two: 'يضع علامة على اليومين اللذين كانا مستحقين، لتبدأ إحصاءاتك بسجلك.',
      one: 'يضع علامة على اليوم الذي كان مستحقًا فيه، لتبدأ إحصاءاتك بسجلك.',
    );
    return '$_temp0 يمكنك إلغاء علامة أي يوم لاحقًا.';
  }

  @override
  String get suppHistoryYes => 'ضع العلامات';

  @override
  String get suppHistoryNo => 'ابدأ فارغًا';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تعليم $count يومًا',
      few: 'تم تعليم $count أيام',
      two: 'تم تعليم يومين',
      one: 'تم تعليم يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'احفظ وجباتك';

  @override
  String get hcFoodWriteHint =>
      'كل طعام تسجّله يذهب إلى Health Connect مع سعراته ومغذياته، فتحسبه التطبيقات الأخرى أيضًا. ويرسل كذلك آخر 30 يومًا.';

  @override
  String get monthlyAvgTitle => 'المتوسط الشهري';

  @override
  String get yearlyAvgTitle => 'المتوسط السنوي';

  @override
  String get weightDeleteTitle => 'حذف هذا الوزن؟';

  @override
  String get filterPinHint => 'اضغط مطولًا على فلتر لتثبيته في الشريط';

  @override
  String get filterUnpinned => 'أُلغي تثبيته من الشريط';

  @override
  String get voicePointStart =>
      'عندما تبدأ، يخبرك بالمجموعة الأولى. وإن لم تستردّ أنفاسك يخبرك بالتالية فورًا.';

  @override
  String get dayStartSetting => 'يبدأ اليوم';

  @override
  String get dayStartMidnight => 'منتصف الليل';

  @override
  String get dayStartHint =>
      'كل ما تسجّله قبل هذا الوقت (تمارين، وجبات، ماء) يُحسب لليوم السابق. مفيد إن كنت تنام متأخرًا.';

  @override
  String get voiceLangLabel => 'لغة الصوت';

  @override
  String get voiceLangSame => 'مثل التطبيق';

  @override
  String get voiceLangHint => 'يمكن أن تختلف عن لغة التطبيق';

  @override
  String platesFrom(String gym) {
    return 'الأقراص في $gym';
  }

  @override
  String get platesStandard => 'الأقراص القياسية';

  @override
  String get platesSetYours => 'حدد أقراصك';

  @override
  String get progScheme => 'نظام المجموعات';

  @override
  String get progSchemeStraight => 'متساوية';

  @override
  String get progSchemeTop => 'مجموعة قمة';

  @override
  String get progSchemePyramid => 'هرم';

  @override
  String get progSchemeTopHint => 'مجموعة ثقيلة واحدة ثم مجموعات أخف. الثقيلة تقرر متى ترفع الوزن.';

  @override
  String get progSchemePyramidHint => 'كل مجموعة أخف مع تكرارين إضافيين. الأولى تقرر متى ترفع الوزن.';

  @override
  String get progSchemeDrop => 'مجموعات أخف';

  @override
  String get progSchemeNext => 'المرة القادمة';

  @override
  String get shareInstagramStory => 'شارك في قصة إنستغرام';

  @override
  String get progWave => '5/3/1';

  @override
  String get progWaveHint =>
      '4 أسابيع: 5 وثلاثات و5/3/1 وأسبوع خفيف، على أقصى وزن تدريبي. أنجز المجموعة الأخيرة فيرتفع.';

  @override
  String get progWaveTm => 'أقصى وزن تدريبي';

  @override
  String get progWaveStep => 'زيادة كل دورة';

  @override
  String get progWaveExtra => 'مجموعات إضافية خفيفة';

  @override
  String get progWaveFail => 'لم تنجح؟ خفّض بمقدار';

  @override
  String progWaveWeek(int n) {
    return 'الأسبوع $n من 4';
  }

  @override
  String get progWaveNoTm => 'حدد أقصى وزن تدريبي لتبدأ: نحو 90% من أفضل مرة واحدة لك.';

  @override
  String nextWave(int n) {
    return 'الأسبوع $n من 4 · المجموعة الأخيرة، بأقصى ما تستطيع';
  }

  @override
  String get nextWaveLight => 'أسبوع خفيف: تُغلق الدورة هنا';

  @override
  String repOfN(int n, int total) {
    return 'التكرار $n من $total';
  }

  @override
  String get repHold => 'ثبّت كل تكرار';

  @override
  String get repHoldHint => 'للتأهيل والتحكم';

  @override
  String get repHoldOn => 'يعدّ لك كل تثبيت';

  @override
  String startRepHold(int reps, int s) {
    return 'ابدأ · $reps × $s ث';
  }

  @override
  String get rampUsed => 'إحماءاتك التلقائية تستخدمه';

  @override
  String get rampAdd => 'أضف خطوة';

  @override
  String rampStep(int n) {
    return 'خطوة الإحماء $n';
  }

  @override
  String get rampPct => 'من وزن عملك';

  @override
  String get rampReps => 'التكرارات';

  @override
  String get rampRemove => 'احذف الخطوة';

  @override
  String get rampReset => 'العودة إلى التدرج المعتاد';

  @override
  String get detailTargetPectoralisMajor => 'العضلة الصدرية الكبرى';

  @override
  String get detailTargetPectoralisMajorClavicular => 'العضلة الصدرية الكبرى (الجزء الترقوي)';

  @override
  String get detailTargetPectoralisMajorSternocostal => 'العضلة الصدرية الكبرى (الجزء القصي الضلعي)';

  @override
  String get detailTargetPectoralisMajorAbdominal => 'العضلة الصدرية الكبرى (الجزء البطني)';

  @override
  String get detailTargetPectoralisMinor => 'العضلة الصدرية الصغرى';

  @override
  String get detailTargetDeltoidAnterior => 'الدالية الأمامية';

  @override
  String get detailTargetDeltoidLateral => 'الدالية الجانبية';

  @override
  String get detailTargetDeltoidPosterior => 'الدالية الخلفية';

  @override
  String get detailTargetTrapeziusUpper => 'شبه المنحرفة العلوية';

  @override
  String get detailTargetTrapeziusMiddle => 'شبه المنحرفة الوسطى';

  @override
  String get detailTargetTrapeziusLower => 'شبه المنحرفة السفلية';

  @override
  String get detailTargetSerratusAnterior => 'المنشارية الأمامية';

  @override
  String get detailTargetRhomboids => 'العضلات المعينية';

  @override
  String get detailTargetRhomboidMajor => 'المعينية الكبرى';

  @override
  String get detailTargetRhomboidMinor => 'المعينية الصغرى';

  @override
  String get detailTargetLevatorScapulae => 'رافعة الكتف';

  @override
  String get detailTargetLatissimusDorsi => 'العضلة الظهرية العريضة';

  @override
  String get detailTargetTeresMajor => 'المدورة الكبرى';

  @override
  String get detailTargetSupraspinatus => 'فوق الشوكة';

  @override
  String get detailTargetInfraspinatus => 'تحت الشوكة';

  @override
  String get detailTargetTeresMinor => 'المدورة الصغرى';

  @override
  String get detailTargetSubscapularis => 'تحت الكتف';

  @override
  String get detailTargetBicepsBrachii => 'العضلة ذات الرأسين العضدية';

  @override
  String get detailTargetBicepsBrachiiLong => 'ذات الرأسين العضدية (الرأس الطويل)';

  @override
  String get detailTargetBicepsBrachiiShort => 'ذات الرأسين العضدية (الرأس القصير)';

  @override
  String get detailTargetBrachialis => 'العضدية';

  @override
  String get detailTargetBrachioradialis => 'العضدية الكعبرية';

  @override
  String get detailTargetTricepsBrachii => 'العضلة ثلاثية الرؤوس العضدية';

  @override
  String get detailTargetTricepsBrachiiLong => 'ثلاثية الرؤوس العضدية (الرأس الطويل)';

  @override
  String get detailTargetTricepsBrachiiLateral => 'ثلاثية الرؤوس العضدية (الرأس الوحشي)';

  @override
  String get detailTargetTricepsBrachiiMedial => 'ثلاثية الرؤوس العضدية (الرأس الإنسي)';

  @override
  String get detailTargetAnconeus => 'المرفقية';

  @override
  String get detailTargetForearmPronators => 'كابّات الساعد';

  @override
  String get detailTargetPronatorTeres => 'الكابّة المدورة';

  @override
  String get detailTargetPronatorQuadratus => 'الكابّة المربعة';

  @override
  String get detailTargetForearmSupinators => 'باطحات الساعد';

  @override
  String get detailTargetSupinator => 'الباطحة';

  @override
  String get detailTargetWristFlexors => 'عاطفات الرسغ';

  @override
  String get detailTargetFlexorCarpiRadialis => 'العاطفة الكعبرية للرسغ';

  @override
  String get detailTargetFlexorCarpiUlnaris => 'العاطفة الزندية للرسغ';

  @override
  String get detailTargetPalmarisLongus => 'الراحية الطويلة';

  @override
  String get detailTargetWristExtensors => 'باسطات الرسغ';

  @override
  String get detailTargetExtensorCarpiRadialisLongus => 'الباسطة الكعبرية الطويلة للرسغ';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis => 'الباسطة الكعبرية القصيرة للرسغ';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'الباسطة الزندية للرسغ';

  @override
  String get detailTargetExtrinsicFingerFlexors => 'عاطفات الأصابع الخارجية';

  @override
  String get detailTargetFlexorDigitorumSuperficialis => 'العاطفة السطحية للأصابع';

  @override
  String get detailTargetFlexorDigitorumProfundus => 'العاطفة العميقة للأصابع';

  @override
  String get detailTargetFlexorPollicisLongus => 'العاطفة الطويلة للإبهام';

  @override
  String get detailTargetExtrinsicFingerExtensors => 'باسطات الأصابع الخارجية';

  @override
  String get detailTargetExtensorDigitorum => 'الباسطة للأصابع';

  @override
  String get detailTargetExtensorIndicis => 'الباسطة للسبابة';

  @override
  String get detailTargetExtensorDigitiMinimi => 'الباسطة للخنصر';

  @override
  String get detailTargetExtensorPollicisLongus => 'الباسطة الطويلة للإبهام';

  @override
  String get detailTargetExtensorPollicisBrevis => 'الباسطة القصيرة للإبهام';

  @override
  String get detailTargetThenarMuscles => 'عضلات الراحة الإبهامية';

  @override
  String get detailTargetHypothenarMuscles => 'عضلات الراحة الخنصرية';

  @override
  String get detailTargetHandInterossei => 'العضلات بين العظام في اليد';

  @override
  String get detailTargetHandLumbricals => 'العضلات الدودية في اليد';

  @override
  String get detailTargetAdductorPollicis => 'مقرّبة الإبهام';

  @override
  String get detailTargetRectusAbdominis => 'المستقيمة البطنية';

  @override
  String get detailTargetAbdominalObliques => 'العضلات المائلة البطنية';

  @override
  String get detailTargetExternalOblique => 'المائلة الخارجية';

  @override
  String get detailTargetInternalOblique => 'المائلة الداخلية';

  @override
  String get detailTargetTransversusAbdominis => 'المستعرضة البطنية';

  @override
  String get detailTargetErectorSpinae => 'الناصبة للفقار';

  @override
  String get detailTargetIliocostalis => 'الحرقفية الضلعية (عمود الناصبة للفقار)';

  @override
  String get detailTargetLongissimus => 'الأطول (عمود الناصبة للفقار)';

  @override
  String get detailTargetSpinalis => 'الشوكية (عمود الناصبة للفقار)';

  @override
  String get detailTargetLumbarMultifidus => 'المفلوجة القطنية';

  @override
  String get detailTargetSemispinalisThoracis => 'نصف الشوكية الصدرية';

  @override
  String get detailTargetQuadratusLumborum => 'المربعة القطنية';

  @override
  String get detailTargetQuadriceps => 'العضلة الرباعية';

  @override
  String get detailTargetVasti => 'العضلات الواسعة';

  @override
  String get detailTargetRectusFemoris => 'المستقيمة الفخذية';

  @override
  String get detailTargetVastusLateralis => 'الواسعة الوحشية';

  @override
  String get detailTargetVastusMedialis => 'الواسعة الإنسية';

  @override
  String get detailTargetVastusIntermedius => 'الواسعة المتوسطة';

  @override
  String get detailTargetHipExtendingHamstrings => 'أوتار الركبة الباسطة للورك';

  @override
  String get detailTargetKneeFlexingHamstrings => 'أوتار الركبة العاطفة للركبة';

  @override
  String get detailTargetBicepsFemorisLong => 'ذات الرأسين الفخذية (الرأس الطويل)';

  @override
  String get detailTargetBicepsFemorisShort => 'ذات الرأسين الفخذية (الرأس القصير)';

  @override
  String get detailTargetSemitendinosus => 'نصف الوترية';

  @override
  String get detailTargetSemimembranosus => 'نصف الغشائية';

  @override
  String get detailTargetGluteusMaximus => 'الإلية الكبرى';

  @override
  String get detailTargetGluteusMedius => 'الإلية الوسطى';

  @override
  String get detailTargetGluteusMinimus => 'الإلية الصغرى';

  @override
  String get detailTargetGlutealAbductors => 'مبعّدات الألية';

  @override
  String get detailTargetTricepsSurae => 'ثلاثية رؤوس الساق';

  @override
  String get detailTargetGastrocnemiusMedial => 'التوأمية (الرأس الإنسي)';

  @override
  String get detailTargetGastrocnemiusLateral => 'التوأمية (الرأس الوحشي)';

  @override
  String get detailTargetSoleus => 'النعلية';

  @override
  String get detailRegionChest => 'الصدر';

  @override
  String get detailRegionShoulders => 'الكتفان وأعلى الظهر';

  @override
  String get detailRegionArms => 'الذراعان واليدان';

  @override
  String get detailRegionTrunk => 'الجذع والعمود الفقري';

  @override
  String get detailRegionLegs => 'الألوية والساقان';

  @override
  String get detailTargets => 'العضلات بالتفصيل';

  @override
  String get detailSets => 'العضلات بالتفصيل';

  @override
  String get detailEmptySelection => 'لا شيء بعد';

  @override
  String get detailSearchTargets => 'ابحث عن عضلات';

  @override
  String get detailClear => 'مسح الكل';

  @override
  String get detailReset => 'استعادة الافتراضي';

  @override
  String get detailCreate => 'تسميتك الخاصة';

  @override
  String get detailLabelName => 'تسمية جديدة';

  @override
  String get detailDuplicateLabel => 'هذا الاسم مستخدم بالفعل';

  @override
  String get detailUnavailable => 'تسمية محذوفة';

  @override
  String get detailExplain => 'تُحسب المجموعة لكل عضلة تعمل عليها.';

  @override
  String get detailAnatomy => 'العضلات';

  @override
  String get detailGroups => 'المجموعات';

  @override
  String get detailCustom => 'تسمياتك';

  @override
  String get detailNoSets => 'لا مجموعات في هذه الفترة بعد';

  @override
  String get detailNoAssigned => 'عدّل تمارينك لتصنيف هذه المجموعات';

  @override
  String get detailShowZero => 'أظهر غير المدرَّبة';

  @override
  String get detailZero => 'لا مجموعات';

  @override
  String get detailTargetNeckFlexors => 'عاطفات الرقبة';

  @override
  String get detailTargetNeckExtensors => 'باسطات الرقبة';

  @override
  String get detailTargetNeckLateralFlexors => 'عاطفات الرقبة الجانبية';

  @override
  String get detailTargetSternocleidomastoid => 'القصية الترقوية الخشائية';

  @override
  String get detailTargetScaleneAnterior => 'الأخمعية الأمامية';

  @override
  String get detailTargetScaleneMiddle => 'الأخمعية الوسطى';

  @override
  String get detailTargetScalenePosterior => 'الأخمعية الخلفية';

  @override
  String get detailTargetLongusColli => 'الطويلة العنقية';

  @override
  String get detailTargetLongusCapitis => 'الطويلة الرأسية';

  @override
  String get detailTargetSpleniusCapitis => 'الطحالية الرأسية';

  @override
  String get detailTargetSpleniusCervicis => 'الطحالية العنقية';

  @override
  String get detailTargetSemispinalisCapitis => 'نصف الشوكية الرأسية';

  @override
  String get detailTargetSemispinalisCervicis => 'نصف الشوكية العنقية';

  @override
  String get detailTargetCervicalMultifidus => 'المفلوجة العنقية';

  @override
  String get detailTargetHipAdductors => 'مقرّبات الورك';

  @override
  String get detailTargetAdductorMagnus => 'المقرّبة الكبرى';

  @override
  String get detailTargetAdductorMagnusAdductor => 'المقرّبة الكبرى (الجزء المقرّب)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar => 'المقرّبة الكبرى (الجزء الإسكي اللقمي)';

  @override
  String get detailTargetAdductorLongus => 'المقرّبة الطويلة';

  @override
  String get detailTargetAdductorBrevis => 'المقرّبة القصيرة';

  @override
  String get detailTargetGracilis => 'الرشيقة';

  @override
  String get detailTargetPectineus => 'المشطية';

  @override
  String get detailTargetHipFlexors => 'عاطفات الورك';

  @override
  String get detailTargetIliopsoas => 'الحرقفية القطنية';

  @override
  String get detailTargetIliacus => 'الحرقفية';

  @override
  String get detailTargetPsoasMajor => 'القطنية الكبرى';

  @override
  String get detailTargetSartorius => 'الخياطية';

  @override
  String get detailTargetTensorFasciaeLatae => 'مدّدة اللفافة العريضة';

  @override
  String get detailTargetDeepHipRotators => 'مدوّرات الورك العميقة';

  @override
  String get detailTargetPiriformis => 'الكمثرية';

  @override
  String get detailTargetObturatorInternus => 'السدادة الداخلية';

  @override
  String get detailTargetObturatorExternus => 'السدادة الخارجية';

  @override
  String get detailTargetGemellusSuperior => 'التوأمية العلوية';

  @override
  String get detailTargetGemellusInferior => 'التوأمية السفلية';

  @override
  String get detailTargetQuadratusFemoris => 'المربعة الفخذية';

  @override
  String get detailTargetAnkleDorsiflexors => 'عاطفات الكاحل الظهرية';

  @override
  String get detailTargetLateralFibularis => 'العضلات الشظوية الوحشية';

  @override
  String get detailTargetTibialisAnterior => 'الظنبوبية الأمامية';

  @override
  String get detailTargetTibialisPosterior => 'الظنبوبية الخلفية';

  @override
  String get detailTargetFibularisLongus => 'الشظوية الطويلة';

  @override
  String get detailTargetFibularisBrevis => 'الشظوية القصيرة';

  @override
  String get detailTargetFibularisTertius => 'الشظوية الثالثة';

  @override
  String get detailTargetExtrinsicToeFlexors => 'عاطفات أصابع القدم الخارجية';

  @override
  String get detailTargetExtrinsicToeExtensors => 'باسطات أصابع القدم الخارجية';

  @override
  String get detailTargetFlexorHallucisLongus => 'العاطفة الطويلة للإبهام (القدم)';

  @override
  String get detailTargetFlexorDigitorumLongus => 'العاطفة الطويلة للأصابع (القدم)';

  @override
  String get detailTargetExtensorHallucisLongus => 'الباسطة الطويلة للإبهام (القدم)';

  @override
  String get detailTargetExtensorDigitorumLongus => 'الباسطة الطويلة للأصابع (القدم)';

  @override
  String get detailTargetIntrinsicFootMuscles => 'عضلات القدم الداخلية';

  @override
  String get detailTargetAbductorHallucis => 'المبعّدة للإبهام (القدم)';

  @override
  String get detailTargetFlexorHallucisBrevis => 'العاطفة القصيرة للإبهام (القدم)';

  @override
  String get detailTargetAdductorHallucis => 'المقرّبة للإبهام (القدم)';

  @override
  String get detailTargetAbductorDigitiMinimiFoot => 'مبعّدة الخنصر (القدم)';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot => 'العاطفة القصيرة للخنصر (القدم)';

  @override
  String get detailTargetFlexorDigitorumBrevis => 'العاطفة القصيرة للأصابع';

  @override
  String get detailTargetQuadratusPlantae => 'المربعة الأخمصية';

  @override
  String get detailTargetFootLumbricals => 'العضلات الدودية في القدم';

  @override
  String get detailTargetPlantarInterossei => 'العضلات الأخمصية بين العظام';

  @override
  String get detailTargetDorsalFootInterossei => 'العضلات الظهرية بين عظام القدم';

  @override
  String get detailTargetExtensorDigitorumBrevis => 'الباسطة القصيرة للأصابع';

  @override
  String get detailTargetExtensorHallucisBrevis => 'الباسطة القصيرة للإبهام (القدم)';

  @override
  String get detailRegionNeck => 'الرقبة';

  @override
  String get detailRegionHip => 'الورك';

  @override
  String get detailRegionFoot => 'أسفل الساق والقدم';

  @override
  String get detailNoMatches => 'لم يُعثر على شيء';

  @override
  String get detailSelected => 'المحدد';

  @override
  String get detailTargetGastrocnemius => 'التوأمية';

  @override
  String get detailManageLabel => 'إعادة تسمية أو حذف';

  @override
  String get detailDeleteLabel => 'حذف التسمية؟';

  @override
  String detailDeleteLabelBody(String name) {
    return 'تُزال $name من كل تمرين يستخدمها. تبقى تمارينك كما هي.';
  }

  @override
  String detailCustomName(String name) {
    return '$name (خاصتك)';
  }

  @override
  String detailDuplicateName(String name, String index) {
    return '$name ($index)';
  }

  @override
  String get detailLabelHint => 'القبضة، المرونة…';

  @override
  String detailCreateNamed(String name) {
    return 'أضف «$name»';
  }

  @override
  String detailUnclassifiedSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعة بلا تفصيل بعد.',
      few: '$count مجموعات بلا تفصيل بعد.',
      two: 'مجموعتان بلا تفصيل بعد.',
      one: 'مجموعة واحدة بلا تفصيل بعد.',
    );
    return '$_temp0';
  }

  @override
  String get periodTracking => 'تتبع الدورة الشهرية';

  @override
  String get periodTrackingHint => 'التسجيل اختياري؛ سيبقى خارج طريقك ما لم تفعّله.';

  @override
  String get periodSettingsOpenCalendar => 'Open period calendar';

  @override
  String get periodSlowDownHint => 'يمكنك اختيار تمرين أخف إذا احتجت لذلك.';

  @override
  String get periodLogTitle => 'سجل الدورة الشهرية';

  @override
  String get periodEstimateDisclaimer => 'هذه تقديرات تقويمية فقط، وليست وسيلة لمنع الحمل أو نصيحة طبية.';

  @override
  String get periodCalendarIntro => 'اختر يومًا لتسجيل الدورة والتفاصيل اليومية الاختيارية.';

  @override
  String get periodLegendLogged => 'دورة مسجلة';

  @override
  String get periodLegendProjected => 'دورة متوقعة';

  @override
  String get periodLegendFertile => 'نافذة خصوبة تقديرية';

  @override
  String get periodLegendDetails => 'تفاصيل اليوم مسجلة';

  @override
  String get periodShowPeriodForecast => 'إظهار الدورة المتوقعة';

  @override
  String get periodShowFertilityForecast => 'إظهار نافذة الخصوبة التقديرية';

  @override
  String get periodForecastNeedsHistory =>
      'لا يوجد تقدير شخصي بعد. سجّل بدايتي دورتين ونهايتي فترتين مكتملتين على الأقل.';

  @override
  String get periodNextExpected => 'موعد الدورة التالية التقديري';

  @override
  String get periodEstimatedPhase => 'المرحلة التقديرية لهذا اليوم';

  @override
  String get periodLearnPhases => 'تعرّف على المراحل';

  @override
  String get periodPhasesTitle => 'مراحل الدورة';

  @override
  String get periodPhasesIntro => 'هذا دليل عام فقط؛ يختلف توقيت المراحل بين الأشخاص والدورات.';

  @override
  String get periodPhaseMenstrual => 'مرحلة الحيض';

  @override
  String get periodPhaseFollicular => 'المرحلة الجُريبية';

  @override
  String get periodPhaseOvulatory => 'مرحلة الإباضة';

  @override
  String get periodPhaseLuteal => 'المرحلة الأصفَرية';

  @override
  String get periodPhaseMenstrualInfo => 'تنسلخ بطانة الرحم أثناء نزف الحيض.';

  @override
  String get periodPhaseFollicularInfo => 'تنمو الجريبات وقد تتكوّن بطانة الرحم من جديد.';

  @override
  String get periodPhaseOvulatoryInfo => 'قد تحدث الإباضة قرب هذه المرحلة؛ لا يؤكدها تقدير التقويم.';

  @override
  String get periodPhaseLutealInfo => 'تلي هذه المرحلة الإباضة، وقد تختلف مدتها وأعراضها.';

  @override
  String get periodPhaseCaveat =>
      'هذه المعلومات للتثقيف وليست تشخيصًا أو وسيلة لتحديد الخصوبة. استشر مختصًا صحيًا بشأن مخاوفك.';

  @override
  String get periodSelectedDay => 'اليوم المحدد';

  @override
  String get periodEndOnSelectedDay => 'تحديد انتهاء الدورة في هذا اليوم';

  @override
  String get periodStartOnSelectedDay => 'تحديد بدء الدورة في هذا اليوم';

  @override
  String get periodAlreadyRecorded => 'هذا اليوم ضمن دورة مسجلة بالفعل.';

  @override
  String get periodDailyDetailsTitle => 'التفاصيل اليومية';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => 'من Health Connect';

  @override
  String get periodFlow => 'التدفق';

  @override
  String get periodFlowIntensity => 'شدة التدفق';

  @override
  String get periodFlowSpotting => 'تبقيع';

  @override
  String get periodFlowLight => 'خفيف';

  @override
  String get periodFlowMedium => 'متوسط';

  @override
  String get periodFlowHeavy => 'غزير';

  @override
  String get periodClots => 'ملاحظة خثرات';

  @override
  String get periodClotsNone => 'لا يوجد';

  @override
  String get periodClotsSmall => 'صغيرة';

  @override
  String get periodClotsMedium => 'متوسطة';

  @override
  String get periodClotsLarge => 'كبيرة';

  @override
  String get periodPainLevel => 'الألم أو التقلصات (٠–١٠)';

  @override
  String get periodNone => 'لا شيء';

  @override
  String get periodSymptoms => 'الأعراض';

  @override
  String get periodCervicalMucus => 'مخاط عنق الرحم';

  @override
  String get periodMucusDry => 'جاف';

  @override
  String get periodMucusSticky => 'لزج';

  @override
  String get periodMucusCreamy => 'كريمي';

  @override
  String get periodMucusWatery => 'مائي';

  @override
  String get periodMucusEggWhite => 'مثل بياض البيض';

  @override
  String get periodProduct => 'منتج الدورة';

  @override
  String get periodProductPad => 'فوطة صحية';

  @override
  String get periodProductTampon => 'سدادة قطنية';

  @override
  String get periodProductCup => 'كأس الدورة';

  @override
  String get periodProductDisc => 'قرص الدورة';

  @override
  String get periodProductOther => 'أخرى';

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
  String get periodCheckProduct => 'فحص المنتج';

  @override
  String get periodChangeProduct => 'تغيير / إفراغ';

  @override
  String get periodProductChecked => 'تم الفحص';

  @override
  String get periodProductChanged => 'تم التغيير أو الإفراغ';

  @override
  String get periodPrivateNotes => 'ملاحظات';

  @override
  String get periodHealthConnectHint =>
      'عند التفعيل، يمكن مزامنة سجلات التدفق ومخاط عنق الرحم المدعومة مع Health Connect. تبقى الملاحظات والتفاصيل الأخرى في Jesselicious.';

  @override
  String get periodOptional => 'اختياري';

  @override
  String get periodNotRecorded => 'غير مسجل';

  @override
  String get periodDaySaved => 'تم حفظ التفاصيل اليومية.';

  @override
  String get periodCycleDetails => 'تفاصيل الدورة';

  @override
  String get periodCycleNotes => 'ملاحظات الدورة';

  @override
  String get periodCycleLength => 'طول الدورة';

  @override
  String periodDays(int days) {
    return '$days يوم';
  }

  @override
  String get periodCycleRecord => 'سجل الدورة';

  @override
  String get periodStarted => 'بدأت';

  @override
  String get periodEnded => 'انتهت';

  @override
  String get periodEditCycle => 'تعديل تفاصيل الدورة';

  @override
  String get periodSymptomCramps => 'تقلصات';

  @override
  String get periodSymptomBloating => 'انتفاخ';

  @override
  String get periodSymptomHeadache => 'صداع';

  @override
  String get periodSymptomFatigue => 'إرهاق';

  @override
  String get periodSymptomLowMood => 'انخفاض المزاج';

  @override
  String get periodSymptomNausea => 'غثيان';

  @override
  String get periodSymptomBackPain => 'ألم الظهر';

  @override
  String get periodSymptomBreastTenderness => 'ألم الثدي';

  @override
  String get periodSymptomDiarrhea => 'إسهال';

  @override
  String get periodSymptomCravings => 'اشتهاء الطعام';

  @override
  String get periodSymptomInsomnia => 'صعوبة النوم';

  @override
  String get periodSymptomDizziness => 'دوخة';

  @override
  String get healthLinkReadPeriods => 'قراءة سجلات الدورة';

  @override
  String get healthLinkReadPeriodsHint => 'استيراد الدورات المسجلة في تطبيقاتك الصحية الأخرى.';

  @override
  String get healthLinkWritePeriods => 'مشاركة الدورات مع Health Connect';

  @override
  String get healthLinkWritePeriodsHint => 'إرسال سجلات الدورة من Jesselicious إلى Health Connect.';

  @override
  String get periodHealthPermissionDenied => 'لم يتم منح إذن Health Connect.';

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
  String get healthPeriodSources => 'سجل Jesselicious · Health Connect';

  @override
  String get periodMarkOngoing => 'تحديد الدورة على أنها مستمرة';

  @override
  String get periodAverageCycle => 'متوسط طول الدورة';

  @override
  String get periodOptionalDetails => 'تفاصيل اختيارية';

  @override
  String get periodOngoing => 'مستمرة';

  @override
  String get periodAddEntry => 'إضافة سجل جديد';

  @override
  String get periodAlreadyStarted => 'سُجّل بدء دورة في هذا اليوم بالفعل.';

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
