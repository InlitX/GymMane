// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get languageName => 'हिन्दी';

  @override
  String vsLastMonthLabel(String pct) {
    return 'पिछले महीने से $pct%';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'लेवल $level · $streak';
  }

  @override
  String get save => 'सेव करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get cancelCaps => 'रद्द करें';

  @override
  String get deleteCaps => 'हटाएँ';

  @override
  String get done => 'हो गया';

  @override
  String get set => 'सेट';

  @override
  String get home => 'होम';

  @override
  String get progress => 'प्रगति';

  @override
  String get exercises => 'एक्सरसाइज़';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get today => 'आज';

  @override
  String get thisWeek => 'इस हफ़्ते';

  @override
  String get recommended => 'सुझाए गए';

  @override
  String get goal => 'लक्ष्य';

  @override
  String get volume => 'वॉल्यूम';

  @override
  String get setsToday => 'आज के सेट';

  @override
  String get prs => 'PR';

  @override
  String get todaysFocus => 'आज का फ़ोकस';

  @override
  String get todaysRoutine => 'आज का रूटीन';

  @override
  String get startWorkout => 'वर्कआउट शुरू करें';

  @override
  String get routines => 'रूटीन';

  @override
  String get tools => 'टूल्स';

  @override
  String get firstSessionHint => 'अपनी मांसपेशियाँ चुनो और पहला सेशन दर्ज करो';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n एक्सरसाइज़',
      one: '$n एक्सरसाइज़',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'पुश डे';

  @override
  String get pullDay => 'पुल डे';

  @override
  String get legDay => 'लेग डे';

  @override
  String get pushFocus => 'छाती · कंधे · ट्राइसेप्स';

  @override
  String get pullFocus => 'पीठ · बाइसेप्स · ट्रैप्स';

  @override
  String get legFocus => 'क्वाड्स · हैमस्ट्रिंग · ग्लूट्स';

  @override
  String get train => 'ट्रेनिंग';

  @override
  String get step1 => 'चरण 1 / 2';

  @override
  String get step2 => 'चरण 2 / 2';

  @override
  String get chooseFocus => 'अपना फ़ोकस चुनो';

  @override
  String get buildSession => 'अपना सेशन बनाओ';

  @override
  String get tapMuscles =>
      'जिन मांसपेशियों को ट्रेन करना है उन पर टैप करो, आगे और पीछे।';

  @override
  String get continueBtn => 'आगे बढ़ें';

  @override
  String get nothingForFocus => 'इस फ़ोकस के लिए अभी कुछ नहीं';

  @override
  String get goBackPick =>
      'वापस जाओ और ऐसी मांसपेशी चुनो जिसकी एक्सरसाइज़ तुम्हारी लाइब्रेरी में हों।';

  @override
  String pickedHint(int n) {
    return 'हमने तुम्हारे लिए एक सेशन चुना है। $n में से किसी को जोड़ने या हटाने के लिए टैप करो।';
  }

  @override
  String get pickAnExercise => 'एक एक्सरसाइज़ चुनो';

  @override
  String get searchAllExercises => 'कोई भी एक्सरसाइज़ खोजो…';

  @override
  String get noExercisesMatch => 'कोई एक्सरसाइज़ मेल नहीं खाती';

  @override
  String get createItInstead => 'इसे अपनी एक्सरसाइज़ के रूप में बनाओ';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n एक्सरसाइज़',
      one: '$n एक्सरसाइज़',
    );
    return 'शुरू करें · $_temp0';
  }

  @override
  String get inProgress => 'जारी है';

  @override
  String get paused => 'रुका हुआ';

  @override
  String get last => 'पिछला';

  @override
  String get rest => 'आराम';

  @override
  String get skip => 'छोड़ें';

  @override
  String get addSet => '+ सेट जोड़ें';

  @override
  String get finishSession => 'सेशन ख़त्म करें';

  @override
  String get setDone => 'सेट पूरा';

  @override
  String get nextExercise => 'अगली एक्सरसाइज़';

  @override
  String get dropExerciseAction => 'एक्सरसाइज़ हटाएँ';

  @override
  String get restOff => 'बंद';

  @override
  String get miniRest => 'रेस्ट-पॉज़ और क्लस्टर आराम';

  @override
  String get miniRestHint => 'रेस्ट-पॉज़ या क्लस्टर सेट से पहले';

  @override
  String get gymPass => 'जिम पास';

  @override
  String get gymPassEmpty =>
      'अपने जिम का कोड यहाँ रखो और बिना कार्ड के अंदर जाओ';

  @override
  String get gymPassAdd => 'पास जोड़ें';

  @override
  String get gymPassScan => 'कोड की फ़ोटो लो';

  @override
  String get gymPassScanHint => 'फ़ोन के कैमरे से';

  @override
  String get gymPassPhoto => 'फ़ोटो या स्क्रीनशॉट से';

  @override
  String get gymPassPhotoHint => 'जैसे, तुम्हारे जिम ऐप का स्क्रीनशॉट';

  @override
  String get gymPassType => 'नंबर टाइप करो';

  @override
  String get gymPassTypeHint => 'बारकोड के लिए: उसके नीचे छपा नंबर';

  @override
  String get gymPassNotFound =>
      'उस तस्वीर में कोई QR कोड नहीं है। साफ़ तस्वीर आज़माओ या नंबर टाइप करो।';

  @override
  String get gymPassName => 'जिम का नाम';

  @override
  String get gymPassDefaultName => 'मेरा जिम';

  @override
  String get gymPassCode => 'कोड';

  @override
  String get gymPassFormat => 'कोड का प्रकार';

  @override
  String get gymPassInvalid => 'वह नंबर इस कोड प्रकार से मेल नहीं खाता';

  @override
  String get gymPassShowHint =>
      'इसे रीडर के पास रखो। ब्राइटनेस अपने-आप बढ़ जाती है।';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => 'पास हटाया गया';

  @override
  String get gymPassEdit => 'पास बदलें';

  @override
  String get gymPassShow => 'दरवाज़े पर दिखाएँ';

  @override
  String get gymPassPrivate =>
      'सिर्फ़ तुम्हारे फ़ोन पर रहता है। कुछ भी अपलोड नहीं होता।';

  @override
  String get gymPassColor => 'रंग';

  @override
  String get gymPassRescan => 'कोड फिर से पढ़ें';

  @override
  String get gymPassReading => 'कोड पढ़ा जा रहा है…';

  @override
  String get gymPassSettingHint => 'प्रोफ़ाइल में तुम्हारा जिम कार्ड';

  @override
  String get gymPassMember => 'सदस्य';

  @override
  String get widgetHintActivity => 'तुम्हारे ट्रेनिंग वाले दिनों का नक्शा';

  @override
  String get widgetHintStats => 'इस हफ़्ते की स्ट्रीक, वॉल्यूम और सेशन';

  @override
  String get widgetHintBody => 'जिन मांसपेशियों पर काम किया';

  @override
  String get widgetHintToday => 'एक नज़र में: आज ट्रेनिंग हुई?';

  @override
  String get widgetHintWeek => 'तुम्हारे हफ़्ते का प्लान, दिन-ब-दिन';

  @override
  String get supportHintBug => 'GitHub पर बताओ क्या टूटा';

  @override
  String get supportHintFeature => 'ऐप के लिए कोई आइडिया सुझाओ';

  @override
  String get supportHintStar => 'इससे और लोग इसे ढूँढ पाते हैं';

  @override
  String get supportHintCoffee =>
      'डेवलपमेंट में मदद करता है। मुफ़्त और बिना विज्ञापन';

  @override
  String get bodyweightNoteHint =>
      'नोट जोड़ो: कैसा महसूस हो रहा है, क्या आज़मा रहे हो… (वैकल्पिक)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'इस एक्सरसाइज़ के लिए $unit इस्तेमाल करें';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'रेप्स';

  @override
  String weightCol(String unit) {
    return 'वज़न ($unit)';
  }

  @override
  String get repsTitle => 'रेप्स';

  @override
  String weightTitle(String unit) {
    return 'वज़न ($unit)';
  }

  @override
  String get sessionComplete => 'वर्कआउट दर्ज हुआ';

  @override
  String get finishHeadlinePr => 'नया पर्सनल रिकॉर्ड';

  @override
  String get finishHeadlineGoal => 'हफ़्ते का लक्ष्य पूरा';

  @override
  String get finishHeadlineStreak => 'स्ट्रीक जारी है';

  @override
  String get finishHeadlineDefault => 'एक और खाते में';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs एक्सरसाइज़',
      one: 'एक एक्सरसाइज़',
    );
    return 'तुमने $_temp0 में अब तक का सबसे ज़्यादा उठाया। अब यह तुम्हारे रिकॉर्ड में है।';
  }

  @override
  String get finishBodyGoal => 'इस हफ़्ते जितने सेशन तय किए थे, सब पूरे किए।';

  @override
  String finishBodyStreak(int streak) {
    return 'लगातार $streak दिन। मुश्किल हिस्सा रुकना नहीं है।';
  }

  @override
  String get finishBodyDefault =>
      'दर्ज हुआ और गिना गया। निरंतरता ही आँकड़े बढ़ाती है।';

  @override
  String get vsLastTime => 'पिछली बार से';

  @override
  String get firstTime => 'पहली बार दर्ज';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नए रिकॉर्ड',
      one: '$n नया रिकॉर्ड',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'अवधि';

  @override
  String get setsCaps => 'सेट';

  @override
  String exerciseXofY(int i, int n) {
    return 'एक्सरसाइज़ $i / $n';
  }

  @override
  String get decrease => 'घटाएँ';

  @override
  String get increase => 'बढ़ाएँ';

  @override
  String markSet(int n) {
    return 'सेट $n को पूरा चिह्नित करें';
  }

  @override
  String get pauseWorkout => 'वर्कआउट रोकें';

  @override
  String get resumeWorkout => 'वर्कआउट फिर शुरू करें';

  @override
  String get discardTitle => 'वर्कआउट छोड़ दें?';

  @override
  String get discardBody => 'इस सेशन के तुम्हारे सेट खो जाएँगे।';

  @override
  String get keepTraining => 'ट्रेनिंग जारी रखें';

  @override
  String get discard => 'छोड़ दें';

  @override
  String get notifRestChannel => 'आराम टाइमर';

  @override
  String get notifRestChannelWhy =>
      'बताता है कि सेट के बीच का आराम कब ख़त्म हुआ';

  @override
  String get notifAlertChannel => 'आराम टाइमर (अलर्ट)';

  @override
  String get notifAlertChannelWhy => 'आराम ख़त्म होते ही बैनर दिखाता है';

  @override
  String get restOverTitle => 'आराम ख़त्म';

  @override
  String get restOverBody => 'चलो, अगला सेट इंतज़ार कर रहा है।';

  @override
  String get allTimeSessions => 'सेशन';

  @override
  String get allTimeTime => 'समय';

  @override
  String get allTimeSets => 'सेट';

  @override
  String get consistency => 'निरंतरता';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेशन दर्ज',
      one: '$n सेशन दर्ज',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '$n दिन की स्ट्रीक';
  }

  @override
  String get bodyweight => 'शरीर का वज़न';

  @override
  String get logBodyweight => 'वज़न दर्ज करें';

  @override
  String get trackWeight => 'समय के साथ अपना वज़न देखो';

  @override
  String get muscleMap => 'मसल मैप';

  @override
  String get bodyMap => 'शरीर का नक्शा';

  @override
  String get days7 => '7दि';

  @override
  String get days30 => '30दि';

  @override
  String get days90 => '90दि';

  @override
  String get days365 => '1व';

  @override
  String get daysAll => 'सब';

  @override
  String get weeklyAvgTitle => 'साप्ताहिक औसत';

  @override
  String weekOfDate(String date) {
    return '$date का हफ़्ता';
  }

  @override
  String weightChangeRange(String change) {
    return 'इस अवधि में $change';
  }

  @override
  String get heatLow => 'अछूता';

  @override
  String get heatHigh => 'पूरा वॉल्यूम';

  @override
  String get muscleMapEmpty =>
      'एक सेशन दर्ज करो और तुम्हारा शरीर यहाँ चमकने लगेगा।';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => 'मांसपेशी पर टैप करके देखो उसे क्या मिला।';

  @override
  String muscleMapBehind(String names) {
    return 'पीछे रह गई: $names';
  }

  @override
  String ofTarget(int pct) {
    return 'लक्ष्य का $pct%';
  }

  @override
  String get muscleSplit => 'मसल स्प्लिट';

  @override
  String get personalRecords => 'पर्सनल रिकॉर्ड';

  @override
  String get strength1rm => 'ताक़त · अनुमानित 1RM';

  @override
  String get strengthEmpty =>
      'किसी एक्सरसाइज़ को दो बार दर्ज करो और उसकी ताक़त का ग्राफ़ यहाँ दिखेगा।';

  @override
  String oneRmEst(String w) {
    return 'अनुमानित 1RM $w';
  }

  @override
  String get restDayShort => 'आराम का दिन';

  @override
  String get restDay => 'आराम का दिन, कुछ दर्ज नहीं।';

  @override
  String get delete => 'हटाएँ';

  @override
  String get deleteEntry => 'यह एंट्री हटाएँ?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" इस दिन से, और तुम्हारे रिकॉर्ड व ग्राफ़ से हट जाएगा।';
  }

  @override
  String get bodyweightHistory => 'इतिहास';

  @override
  String get exercisesCaps => 'एक्सरसाइज़';

  @override
  String get timeCaps => 'समय';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'लाइब्रेरी में $n एक्सरसाइज़',
      one: 'लाइब्रेरी में $n एक्सरसाइज़',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'एक्सरसाइज़ खोजें';

  @override
  String get muscleFilter => 'मांसपेशी';

  @override
  String get levelFilter => 'स्तर';

  @override
  String get kindLabel => 'प्रकार';

  @override
  String get kindStrength => 'स्ट्रेंथ';

  @override
  String get kindCalisthenics => 'कैलिस्थेनिक्स';

  @override
  String get kindCardio => 'कार्डियो';

  @override
  String get kindStretch => 'स्ट्रेचिंग';

  @override
  String get newExercise => 'नई एक्सरसाइज़';

  @override
  String get exerciseName => 'एक्सरसाइज़ का नाम';

  @override
  String get equipmentLabel => 'उपकरण';

  @override
  String get addExercise => 'एक्सरसाइज़ जोड़ें';

  @override
  String get advanced => 'एडवांस्ड';

  @override
  String get demoMedia => 'डेमो';

  @override
  String get addMedia => 'मीडिया जोड़ें';

  @override
  String get mediaHint => 'इमेज, GIF या वीडियो';

  @override
  String get changeMedia => 'बदलें';

  @override
  String get videoSelected => 'वीडियो चुना गया';

  @override
  String get favouritesOnly => 'पसंदीदा';

  @override
  String get noFavouritesYet => 'अभी कोई पसंदीदा नहीं';

  @override
  String get noFavouritesHint =>
      'किसी एक्सरसाइज़ के स्टार पर टैप करके उसे यहाँ रखो।';

  @override
  String get clearFilters => 'फ़िल्टर हटाएँ';

  @override
  String get quickAddAmount => 'तुमने कितना खाया';

  @override
  String get homeCardsTitle => 'होम कार्ड';

  @override
  String get homeCardsHint => 'जो चालू करोगे वह होम पर दिखेगा';

  @override
  String get homeCardFocus => 'आज';

  @override
  String get homeCardSteps => 'क़दम';

  @override
  String get homeCardWeek => 'इस हफ़्ते';

  @override
  String get homeCardRoutines => 'रूटीन';

  @override
  String get homeCardRecommended => 'सुझाव';

  @override
  String get textSizeSetting => 'टेक्स्ट का आकार';

  @override
  String get textSizeSmall => 'छोटा';

  @override
  String get textSizeNormal => 'सामान्य';

  @override
  String get textSizeLarge => 'बड़ा';

  @override
  String get textSizeHint => 'फ़ोन के टेक्स्ट आकार के ऊपर';

  @override
  String get calmMotionSetting => 'मोशन कम करें';

  @override
  String get calmMotionHint => 'स्क्रीन बिना स्लाइड हुए दिखती हैं';

  @override
  String get dishArchive => 'आर्काइव करें';

  @override
  String get dishUnarchive => 'वापस लाएँ';

  @override
  String get dishArchivedToast => 'डिश आर्काइव की गई';

  @override
  String get filterShowLabel => 'दिखाएँ';

  @override
  String get noExercisesFound => 'कोई एक्सरसाइज़ नहीं मिली';

  @override
  String get noExercisesHint => 'कुछ और खोजो या फ़िल्टर हटाओ।';

  @override
  String get personalRecord => 'पर्सनल रिकॉर्ड';

  @override
  String get history => 'इतिहास';

  @override
  String get noHistory =>
      'अभी कोई सेशन दर्ज नहीं। इतिहास बनाने के लिए यह एक्सरसाइज़ करो।';

  @override
  String get notes => 'नोट्स';

  @override
  String get notePlaceholder => 'टिप्स, सेटअप, कैसा लगा…';

  @override
  String notHere(String gear, String place) {
    return '$place में $gear नहीं है';
  }

  @override
  String get notHereWhy => 'इसे किसी ऐसी चीज़ से बदलो जो आज सच में कर सको।';

  @override
  String get altHere => 'यहाँ तुम क्या कर सकते हो';

  @override
  String get places => 'मेरी जगहें';

  @override
  String get placesHint =>
      'बताओ हर जगह तुम्हारे पास क्या है, और लाइब्रेरी सिर्फ़ वही दिखाएगी जो तुम वहाँ सच में कर सकते हो।';

  @override
  String get placeAll => 'कहीं भी';

  @override
  String get placeNew => 'नई जगह';

  @override
  String get placeNamePlaceholder => 'घर, जिम, पार्क…';

  @override
  String get placeGearLabel => 'वहाँ क्या है';

  @override
  String placeExercises(int n) {
    return 'यहाँ $n एक्सरसाइज़';
  }

  @override
  String get placeEmptyTitle => 'जहाँ भी हो, वहीं ट्रेनिंग करो';

  @override
  String get placeEmptyBody =>
      'जगह यानी वहाँ मौजूद सामान की सूची। शुरू करने के लिए एक चुनो और बाद में बदलो।';

  @override
  String get placeDeleteTitle => 'जगह हटाएँ';

  @override
  String get placeDeleteBody =>
      'सिर्फ़ जगह हटेगी। तुम्हारी एक्सरसाइज़ और सेशन बने रहेंगे।';

  @override
  String get placeGym => 'जिम';

  @override
  String get placeHome => 'घर';

  @override
  String get placeOutdoors => 'बाहर';

  @override
  String get placeFilterLabel => 'जगह';

  @override
  String get noGearOnly => 'बिना सामान';

  @override
  String placeActive(String name) {
    return '$name में ट्रेनिंग';
  }

  @override
  String get journal => 'डायरी';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नोट',
      one: '1 नोट',
      zero: 'कोई नोट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'नोट';

  @override
  String get noteKindPlan => 'प्लान';

  @override
  String get noteKindDone => 'जीत';

  @override
  String get noteKindPain => 'तकलीफ़';

  @override
  String get noteFilterAll => 'सब';

  @override
  String get newNote => 'नया नोट';

  @override
  String get editNote => 'नोट बदलें';

  @override
  String get addNote => 'नोट जोड़ें';

  @override
  String get noteEmptyTitle => 'अभी कुछ लिखा नहीं';

  @override
  String get noteEmptyBody =>
      'टिप्स, अगली बार के प्लान, सेशन कैसा लगा। चाहो तो फ़ोटो या वीडियो के साथ।';

  @override
  String get noteNoneForExercise => 'इस एक्सरसाइज़ पर अभी कोई नोट नहीं।';

  @override
  String get noteKindLabel => 'प्रकार';

  @override
  String get noteTextLabel => 'नोट';

  @override
  String get noteDateLabel => 'तारीख़';

  @override
  String get noteExerciseLabel => 'एक्सरसाइज़';

  @override
  String get noteMediaLabel => 'फ़ोटो और वीडियो';

  @override
  String get noteGeneral => 'कोई एक्सरसाइज़ नहीं';

  @override
  String get noteAttach => 'जोड़ें';

  @override
  String get noteRemoveMedia => 'अटैचमेंट हटाएँ';

  @override
  String get deleteNoteTitle => 'नोट हटाएँ';

  @override
  String get deleteNoteBody =>
      'नोट और उससे जुड़ी हर चीज़ हमेशा के लिए चली जाएगी।';

  @override
  String get noteToday => 'आज';

  @override
  String get noteYesterday => 'कल';

  @override
  String get noteAllNotes => 'सभी नोट';

  @override
  String get noteCalendar => 'कैलेंडर';

  @override
  String get noteNoneOnDay => 'इस दिन कुछ नहीं लिखा';

  @override
  String get noteAddOnDay => 'इस दिन का नोट';

  @override
  String get notePrevMonth => 'पिछला महीना';

  @override
  String get noteNextMonth => 'अगला महीना';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'इस महीने $n नोट',
      one: 'इस महीने 1 नोट',
      zero: 'इस महीने कोई नोट नहीं',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'माप';

  @override
  String get measuresHint =>
      'गर्दन से पिंडली तक: सिर्फ़ बार नहीं, शरीर बदलते देखो।';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n माप',
      one: '1 माप',
      zero: 'कुछ दर्ज नहीं',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'अभी दर्ज नहीं';

  @override
  String get measureHistory => 'इतिहास';

  @override
  String get measureNeck => 'गर्दन';

  @override
  String get measureShoulders => 'कंधे';

  @override
  String get measureChest => 'छाती';

  @override
  String get measureArm => 'बाँह';

  @override
  String get measureForearm => 'अग्रबाहु';

  @override
  String get measureWaist => 'कमर';

  @override
  String get measureHips => 'कूल्हे';

  @override
  String get measureThigh => 'जांघ';

  @override
  String get measureCalf => 'पिंडली';

  @override
  String get measureBodyfat => 'बॉडी फ़ैट';

  @override
  String get timeline => 'टाइमलाइन';

  @override
  String get hidePhotos => 'फ़ोटो छुपाएँ';

  @override
  String get showPhotos => 'फ़ोटो दिखाएँ';

  @override
  String get timelineHint =>
      'वही पोज़, वही जगह, वही रोशनी। एक साल बाद तुम्हें यक़ीन नहीं होगा।';

  @override
  String get timelineEmptyTitle => 'तुम्हारी पहली फ़ोटो से गिनती शुरू होती है';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n फ़ोटो',
      one: '1 फ़ोटो',
      zero: 'कोई फ़ोटो नहीं',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'सामने';

  @override
  String get poseSide => 'बगल';

  @override
  String get poseBack => 'पीछे';

  @override
  String get photoEvery => 'याद दिलाएँ';

  @override
  String photoEveryDays(int n) {
    return 'हर $n दिन';
  }

  @override
  String get photoEveryOff => 'कभी नहीं';

  @override
  String get timelineEvery => 'हर इतने में समूह';

  @override
  String get custom => 'कस्टम';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'अगली फ़ोटो $n दिन में',
      one: 'अगली फ़ोटो कल',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'फ़ोटो का समय: आज ले लो';

  @override
  String get addTodayPhotos => 'आज की फ़ोटो जोड़ें';

  @override
  String posePhoto(String pose) {
    return '$pose फ़ोटो';
  }

  @override
  String get compare => 'तुलना';

  @override
  String get compareNeedTwo => 'तुम्हारी अगली फ़ोटो यहाँ पहले और बाद दिखाएगी।';

  @override
  String dayNumber(int n) {
    return 'दिन $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन का अंतर',
      one: '1 दिन का अंतर',
      zero: 'एक ही दिन',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'यह दिन हटाएँ';

  @override
  String get deleteDayBody => 'इसकी फ़ोटो भी हमेशा के लिए चली जाएँगी।';

  @override
  String get timelinePhotos => 'फ़ोटो';

  @override
  String get timelineBody => 'मसल मैप';

  @override
  String get timelineBodyEmpty =>
      'एक सेशन दर्ज करो और तुम्हारा मसल मैप यहाँ भरने लगेगा, फ़ोटो की ज़रूरत नहीं।';

  @override
  String get timelineBodyHint =>
      'तुम्हारे अपने सेट से बना, कुछ अपलोड नहीं होता।';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेशन',
      one: '1 सेशन',
      zero: 'कोई सेशन नहीं',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'प्रगति फ़ोटो';

  @override
  String get notifPhotoChannelWhy =>
      'अगली प्रगति फ़ोटो का समय होने पर याद दिलाता है।';

  @override
  String get notifPhotoTitle => 'प्रगति फ़ोटो का समय';

  @override
  String notifPhotoBody(int n) {
    return 'पिछली के बाद $n दिन हो गए। वही पोज़, वही रोशनी।';
  }

  @override
  String get share => 'शेयर करें';

  @override
  String get sharePick => 'क्या दिखाना चाहते हो?';

  @override
  String get shareStreak => 'स्ट्रीक और निरंतरता';

  @override
  String get shareBody => 'जिन मांसपेशियों पर काम हुआ';

  @override
  String get shareCompare => 'पहले और बाद';

  @override
  String get shareHint =>
      'कार्ड तुम्हारे फ़ोन पर बनता है। जब तक तुम जगह न चुनो, कुछ बाहर नहीं जाता।';

  @override
  String get shareFailed => 'कार्ड नहीं बन पाया';

  @override
  String get shareWeekOf => 'पिछले 7 दिन';

  @override
  String get shareStreakLabel => 'दिन की स्ट्रीक';

  @override
  String get shareSessionsLabel => 'सेशन';

  @override
  String get shareVolumeLabel => 'वॉल्यूम';

  @override
  String get restForExercise => 'इस एक्सरसाइज़ का आराम';

  @override
  String get restUsingDefault => 'तुम्हारा डिफ़ॉल्ट';

  @override
  String get restCustom => 'सिर्फ़ इसके लिए';

  @override
  String get setType => 'सेट का प्रकार';

  @override
  String get setTypeNormal => 'वर्किंग';

  @override
  String get setTypeWarmup => 'वार्म-अप';

  @override
  String get setTypeDrop => 'ड्रॉप सेट';

  @override
  String get setTypeFailure => 'फ़ेलियर तक';

  @override
  String get addWarmup => 'वार्म-अप';

  @override
  String platesPerSide(String plates) {
    return 'हर तरफ़: $plates';
  }

  @override
  String get howTo => 'कैसे करें';

  @override
  String get similar => 'मिलती-जुलती';

  @override
  String get primaryLabel => 'मुख्य';

  @override
  String get secondaryLabel => 'सहायक';

  @override
  String get none => 'कोई नहीं';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेट',
      one: '$n सेट',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v वॉल्यूम';
  }

  @override
  String get weeklyPlan => 'साप्ताहिक प्लान';

  @override
  String get yourRoutines => 'तुम्हारे रूटीन';

  @override
  String get noRoutines =>
      'अभी कोई रूटीन नहीं। एक बनाओ और अपनी एक्सरसाइज़ जोड़ो।';

  @override
  String get newRoutine => 'नया रूटीन';

  @override
  String get routineName => 'रूटीन का नाम';

  @override
  String get schedule => 'शेड्यूल';

  @override
  String get addFromList => 'नीचे की सूची से एक्सरसाइज़ जोड़ो।';

  @override
  String get addExercises => 'एक्सरसाइज़ जोड़ें';

  @override
  String get deleteRoutine => 'यह रूटीन हटाएँ?';

  @override
  String exercisesWithCount(int n) {
    return 'एक्सरसाइज़ · $n';
  }

  @override
  String setDay(String day) {
    return '$day तय करें';
  }

  @override
  String get newRoutineName => 'नया रूटीन';

  @override
  String get dragToReorder =>
      'क्रम बदलने के लिए डॉट वाले हैंडल को खींचो, इसी क्रम में तुम ट्रेनिंग करोगे।';

  @override
  String reorderHandle(String name) {
    return '$name का क्रम बदलें';
  }

  @override
  String get removeFromRoutine => 'रूटीन से हटाएँ';

  @override
  String get dropExercise => 'यह एक्सरसाइज़ हटाएँ?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" इस वर्कआउट से हट जाएगी। जो दर्ज है वह नहीं खोएगा।';
  }

  @override
  String get drop => 'हटाएँ';

  @override
  String get resetData => 'मेरा सारा डेटा हटाएँ';

  @override
  String get resetTitle => 'सब कुछ हटाएँ?';

  @override
  String get resetBody =>
      'सेशन, रिकॉर्ड, रूटीन, नोट्स और प्रोफ़ाइल। यह वापस नहीं होगा: अगर बाद में चाहिए हो सकता है तो पहले बैकअप एक्सपोर्ट कर लो।';

  @override
  String get resetConfirm => 'सब हटाएँ';

  @override
  String get resetDone => 'सारा डेटा हटा दिया गया';

  @override
  String get support => 'सपोर्ट';

  @override
  String get reportBug => 'बग की रिपोर्ट करें';

  @override
  String get requestFeature => 'फ़ीचर माँगें';

  @override
  String get starOnGithub => 'GitHub पर स्टार दें';

  @override
  String get buyCoffee => 'मुझे कॉफ़ी पिलाओ';

  @override
  String get cantOpenLink => 'लिंक नहीं खुल पाया';

  @override
  String get theme => 'थीम';

  @override
  String get darkTheme => 'डार्क';

  @override
  String get lightTheme => 'लाइट';

  @override
  String get amoledTheme => 'AMOLED ब्लैक';

  @override
  String get editDuration => 'वर्कआउट की अवधि';

  @override
  String get sessionName => 'वर्कआउट का नाम';

  @override
  String get nameWorkout => 'नाम दो';

  @override
  String get sessionNameHint => 'जैसे लेग्स, पुश, फ़ुल बॉडी';

  @override
  String get secondaryPickHint =>
      'उन बाकी मांसपेशियों पर टैप करो जिन पर यह एक्सरसाइज़ काम करती है।';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get unitsLabel => 'इकाइयाँ';

  @override
  String get restTimer => 'आराम टाइमर';

  @override
  String get alarmBlockedTitle => 'नोटिफ़िकेशन बंद हैं';

  @override
  String get alarmBlockedBody =>
      'स्क्रीन लॉक होने पर आराम का अलार्म नहीं बजेगा';

  @override
  String get alarmBlockedAction => 'चालू करें';

  @override
  String get alarmSound => 'अलार्म की आवाज़';

  @override
  String get alarmDefaultName => 'डिफ़ॉल्ट';

  @override
  String get alarmSoundHint => 'अपनी आवाज़ लगाओ, 15 सेकंड तक';

  @override
  String get alarmChoose => 'आवाज़ चुनो…';

  @override
  String get alarmPreview => 'मौजूदा आवाज़ चलाएँ';

  @override
  String get alarmReset => 'डिफ़ॉल्ट पर लौटें';

  @override
  String get alarmTooLong => 'वह आवाज़ 15 सेकंड से लंबी है';

  @override
  String get alarmInvalid => 'वह ऑडियो फ़ाइल नहीं पढ़ी जा सकी';

  @override
  String alarmChanged(String name) {
    return 'अलार्म की आवाज़ \"$name\" पर सेट';
  }

  @override
  String get alarmChangedDefault => 'डिफ़ॉल्ट आवाज़ पर वापस';

  @override
  String get addActivityWidget => 'एक्टिविटी विजेट जोड़ें';

  @override
  String get addStatsWidget => 'आँकड़ों का विजेट जोड़ें';

  @override
  String get pinUnsupported => 'इसे अपने लॉन्चर के विजेट मेन्यू से जोड़ो';

  @override
  String get background => 'बैकग्राउंड';

  @override
  String get bgNone => 'कोई नहीं';

  @override
  String get bgDots => 'बिंदु';

  @override
  String get bgGrid => 'ग्रिड';

  @override
  String get exportCsv => 'वर्कआउट एक्सपोर्ट करें (CSV)';

  @override
  String get exportBackup => 'बैकअप एक्सपोर्ट करें (ZIP)';

  @override
  String get importBackup => 'बैकअप इंपोर्ट करें';

  @override
  String get importHint =>
      'GymMane से एक्सपोर्ट किया गया .zip (या पुराना .json) बैकअप चुनो। इससे तुम्हारा मौजूदा डेटा, मीडिया समेत, बदल जाएगा।';

  @override
  String get import => 'इंपोर्ट करें';

  @override
  String get chooseFile => 'फ़ाइल चुनें';

  @override
  String get importFromApp => 'दूसरे ऐप से इंपोर्ट करें';

  @override
  String get importUnknownFormat =>
      'उस फ़ाइल में तारीख़, एक्सरसाइज़, रेप्स और वज़न के कॉलम चाहिए';

  @override
  String get importZipNoWeights => 'उस zip में वज़न की कोई फ़ाइल नहीं है';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वज़न इंपोर्ट हुए',
      one: '$n वज़न इंपोर्ट हुआ',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'वह फ़ाइल नहीं पढ़ी जा सकी';

  @override
  String get importUnitTitle => 'उस फ़ाइल में कौन-सी इकाई है?';

  @override
  String get importUnitBody =>
      'यह एक्सपोर्ट नहीं बताता कि वज़न किस इकाई में हैं।';

  @override
  String get importNothing => 'इंपोर्ट करने को कुछ नया नहीं';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n सेशन इंपोर्ट हुए',
      one: '$n सेशन इंपोर्ट हुआ',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'GymMane के बारे में';

  @override
  String get yourProfile => 'तुम्हारी प्रोफ़ाइल';

  @override
  String get autofills => 'कैलकुलेटर अपने-आप भरता है';

  @override
  String get onbUnitsWhy =>
      'वज़न, माप और दूरी के लिए। सेटिंग्स में कभी भी बदल सकते हो।';

  @override
  String get nameLabel => 'नाम';

  @override
  String get sexLabel => 'लिंग';

  @override
  String get macroProtein => 'प्रोटीन';

  @override
  String get macroCarbs => 'कार्ब्स';

  @override
  String get macroFat => 'फ़ैट';

  @override
  String get male => 'पुरुष';

  @override
  String get female => 'महिला';

  @override
  String get ageLabel => 'उम्र';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'लंबाई';

  @override
  String get weightLabel => 'वज़न';

  @override
  String get weeklyGoal => 'साप्ताहिक लक्ष्य';

  @override
  String get activityLabel => 'एक्टिविटी';

  @override
  String get addPhoto => 'फ़ोटो जोड़ें';

  @override
  String get removePhoto => 'फ़ोटो हटाएँ';

  @override
  String get takePhoto => 'फ़ोटो लें';

  @override
  String get chooseGallery => 'गैलरी से चुनें';

  @override
  String get backupImported => 'बैकअप इंपोर्ट हुआ';

  @override
  String get backupFailed => 'वह बैकअप नहीं पढ़ा जा सका';

  @override
  String get nothingToExport =>
      'अभी एक्सपोर्ट करने को कुछ नहीं: पहले एक सेशन दर्ज करो';

  @override
  String calculatorsCount(int n) {
    return 'तुम्हारी ट्रेनिंग के लिए $n कैलकुलेटर';
  }

  @override
  String get result => 'नतीजा';

  @override
  String get weightLifted => 'उठाया गया वज़न';

  @override
  String get repsPerformed => 'किए गए रेप्स';

  @override
  String get neck => 'गर्दन';

  @override
  String get waist => 'कमर';

  @override
  String get hip => 'कूल्हा (महिलाओं के लिए)';

  @override
  String get targetWeight => 'लक्ष्य वज़न';

  @override
  String get workingWeight => 'वर्किंग वज़न';

  @override
  String get activityLevel => 'एक्टिविटी स्तर';

  @override
  String get barWeight => 'बार का वज़न';

  @override
  String get perSide => 'हर तरफ़';

  @override
  String get justTheBar => 'सिर्फ़ बार।';

  @override
  String perSideCount(int n) {
    return '× $n हर तरफ़';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => 'कैलोरी';

  @override
  String get toolNameBf => 'बॉडी फ़ैट';

  @override
  String get toolNamePlate => 'प्लेट्स';

  @override
  String get toolNameWarmup => 'वार्म-अप';

  @override
  String get toolTitleRm => '1RM कैलकुलेटर';

  @override
  String get toolTitleBmi => 'BMI कैलकुलेटर';

  @override
  String get toolTitleCal => 'कैलोरी और मैक्रोज़';

  @override
  String get toolTitleBf => 'बॉडी फ़ैट %';

  @override
  String get toolTitlePlate => 'प्लेट कैलकुलेटर';

  @override
  String get toolTitleWarmup => 'वार्म-अप सेट';

  @override
  String get toolHintRm => 'अनुमानित 1-रेप मैक्स (Epley फ़ॉर्मूला)';

  @override
  String get toolHintCal => 'अनुमानित रोज़ का मेंटेनेंस';

  @override
  String get toolHintBf => 'US Navy तरीक़े से अनुमान';

  @override
  String get toolHintPlate => 'बारबेल का कुल वज़न';

  @override
  String get toolHintWarmup => 'वर्किंग वज़न का लक्ष्य';

  @override
  String get toolDescRm => 'अनुमानित वन-रेप मैक्स';

  @override
  String get toolDescBmi => 'बॉडी मास इंडेक्स';

  @override
  String get toolDescCal => 'कैलोरी और मैक्रोज़';

  @override
  String get toolDescBf => 'बॉडी फ़ैट प्रतिशत';

  @override
  String get toolDescPlate => 'बारबेल प्लेट कैलकुलेटर';

  @override
  String get toolDescWarmup => 'धीरे-धीरे बढ़ते सेट';

  @override
  String get bmiUnderweight => 'कम वज़न';

  @override
  String get bmiNormal => 'सामान्य';

  @override
  String get bmiOverweight => 'ज़्यादा वज़न';

  @override
  String get bmiObese => 'मोटापा';

  @override
  String get actSedentary => 'बैठे रहने वाला';

  @override
  String get actLight => 'हल्का';

  @override
  String get actActive => 'सक्रिय';

  @override
  String get actModerate => 'मध्यम';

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
  String get muscleChest => 'छाती';

  @override
  String get muscleBack => 'पीठ';

  @override
  String get muscleLowerBack => 'निचली पीठ';

  @override
  String get muscleShoulders => 'कंधे';

  @override
  String get muscleBiceps => 'बाइसेप्स';

  @override
  String get muscleTriceps => 'ट्राइसेप्स';

  @override
  String get muscleForearm => 'अग्रबाहु';

  @override
  String get muscleTrapezius => 'ट्रैपेज़ियस';

  @override
  String get muscleAbdomen => 'पेट';

  @override
  String get muscleObliques => 'ऑब्लिक्स';

  @override
  String get muscleQuads => 'क्वाड्स';

  @override
  String get muscleHamstrings => 'हैमस्ट्रिंग';

  @override
  String get muscleGlutes => 'ग्लूट्स';

  @override
  String get muscleCalves => 'पिंडलियाँ';

  @override
  String get mgChest => 'छाती';

  @override
  String get mgBack => 'पीठ';

  @override
  String get mgLegs => 'पैर';

  @override
  String get mgShoulders => 'कंधे';

  @override
  String get mgArms => 'बाँहें';

  @override
  String get mgCore => 'कोर';

  @override
  String get equipBarbell => 'बारबेल';

  @override
  String get equipDumbbell => 'डम्बल';

  @override
  String get equipCable => 'केबल';

  @override
  String get equipMachine => 'मशीन';

  @override
  String get equipBodyweight => 'बॉडीवेट';

  @override
  String get equipWeighted => 'वज़न के साथ';

  @override
  String get equipBand => 'बैंड';

  @override
  String get equipKettlebell => 'केटलबेल';

  @override
  String get equipRings => 'रिंग्स';

  @override
  String get equipOther => 'अन्य';

  @override
  String get diffBeginner => 'शुरुआती';

  @override
  String get diffAdvanced => 'एडवांस्ड';

  @override
  String get diffIntermediate => 'मध्यम';

  @override
  String get about => 'बारे में';

  @override
  String version(String v) {
    return 'वर्ज़न $v';
  }

  @override
  String get freeForever => 'हमेशा मुफ़्त';

  @override
  String get freeForeverWhy =>
      'न सब्सक्रिप्शन, न विज्ञापन, कुछ भी पेवॉल के पीछे बंद नहीं।';

  @override
  String get fullyOffline => 'पूरी तरह ऑफ़लाइन';

  @override
  String get fullyOfflineWhy =>
      'न अकाउंट, न सर्वर। तुम्हारी ट्रेनिंग कभी इस फ़ोन से बाहर नहीं जाती।';

  @override
  String get yoursToTake => 'तुम्हारा डेटा तुम्हारा है';

  @override
  String get yoursToTakeWhy =>
      'जब चाहो CSV में एक्सपोर्ट करो, और एक टैप में सब हटा दो।';

  @override
  String get whatsInside => 'अंदर क्या है';

  @override
  String exercisesInside(int n) {
    return '$n एक्सरसाइज़';
  }

  @override
  String get exercisesInsideWhy =>
      'हर एक के साथ एनिमेशन और क़दम-दर-क़दम निर्देश।';

  @override
  String get calculatorsInside => '12 कैलकुलेटर';

  @override
  String get calculatorsInsideWhy =>
      '1RM, प्लेट्स, BMI, कैलोरी, बॉडी फ़ैट, FFMI, वार्म-अप, RPE लोड, और DOTS व Wilks स्ट्रेंथ स्कोर, सब प्रकाशित फ़ॉर्मूलों के साथ।';

  @override
  String get mathInside => 'ईमानदार हिसाब';

  @override
  String get mathInsideWhy =>
      'वॉल्यूम, रिकॉर्ड और स्ट्रीक तुम्हारे अपने सेट से आते हैं। यहाँ कुछ भी सिर्फ़ सजावट नहीं।';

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
  String get streakCaps => 'स्ट्रीक';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'दिन',
      one: 'दिन',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'रीसेट';

  @override
  String get welcomeKicker => 'स्वागत है';

  @override
  String get welcomeBlurb =>
      'सब कुछ तुम्हारे फ़ोन पर रहता है। न अकाउंट, न इंटरनेट, न कोई पैसा।';

  @override
  String get welcomeStart => 'शुरू करें';

  @override
  String onbStep(int i, int n) {
    return 'चरण $i / $n';
  }

  @override
  String get onbNameTitle => 'तुम्हें क्या बुलाएँ?';

  @override
  String get onbNameHint => 'तुम्हारा नाम';

  @override
  String get onbPhotoAdd => 'फ़ोटो जोड़ें';

  @override
  String get onbPhotoChange => 'फ़ोटो बदलें';

  @override
  String get onbPhotoTitle => 'अपनी प्रोफ़ाइल को चेहरा दो';

  @override
  String get onbPhotoWhy =>
      'वैकल्पिक। यह तुम्हारे फ़ोन पर रहती है और प्रोफ़ाइल से कभी भी बदल सकते हो।';

  @override
  String get onbPhotoLater => 'बाद में';

  @override
  String get onbNameWhy =>
      'सिर्फ़ तुम्हें नमस्ते कहने के लिए। यह फ़ोन से कभी बाहर नहीं जाता।';

  @override
  String get onbBodyTitle => 'कुछ आँकड़े';

  @override
  String get onbBodyWhy =>
      'ये कैलकुलेटर में काम आते हैं। सेटिंग्स में कभी भी बदल सकते हो।';

  @override
  String get onbGoalTitle => 'कितनी बार ट्रेनिंग करते हो?';

  @override
  String get onbGoalWhy =>
      'तुम्हारे साप्ताहिक लक्ष्य की रिंग तय करता है। ईमानदार रहो, महत्वाकांक्षी नहीं।';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'हफ़्ते में $n सेशन',
      one: 'हफ़्ते में $n सेशन',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'किलो या पाउंड?';

  @override
  String get next => 'आगे';

  @override
  String get back => 'वापस';

  @override
  String get skip2 => 'छोड़ें';

  @override
  String get madeWithLoveBy => 'प्यार से बनाया';

  @override
  String get sourceCode => 'सोर्स कोड';

  @override
  String get suggested => 'सुझाए गए';

  @override
  String get results => 'नतीजे';

  @override
  String get noMatches => 'इस खोज से कोई एक्सरसाइज़ मेल नहीं खाती।';

  @override
  String get tapToEdit =>
      'एंट्री ठीक करने के लिए पेंसिल पर, हटाने के लिए डिब्बे पर टैप करो।';

  @override
  String get editEntry => 'बदलें';

  @override
  String get editEntryHint => 'किसी भी सेट के रेप्स या वज़न ठीक करो।';

  @override
  String get removeSet => 'सेट हटाएँ';

  @override
  String get continueWorkout => 'जारी रखें';

  @override
  String get continueWorkoutBody =>
      'वर्कआउट फिर से जारी हो जाएगा, पहले से टिक किए सेट के साथ। दोबारा ख़त्म करने पर यह अपने मूल दिन पर सेव होगा।';

  @override
  String get addBodyWidget => 'मसल मैप विजेट जोड़ें';

  @override
  String get repsOnly => 'सिर्फ़ रेप्स';

  @override
  String get repsOnlyHint => 'इस एक्सरसाइज़ को बिना वज़न दर्ज करो।';

  @override
  String get eachSide => 'हर तरफ़';

  @override
  String get eachSideHint =>
      'टाइमर हर तरफ़ एक बार चलता है और दोनों के बाद आराम शुरू होता है।';

  @override
  String get useDefaultArt => 'डिफ़ॉल्ट चित्र पर लौटें';

  @override
  String daysShort(int n) {
    return '$nदि';
  }

  @override
  String get focusCard => 'आज का फ़ोकस';

  @override
  String get autoAdvance => 'अपने-आप आगे बढ़ें';

  @override
  String get keepScreenOn => 'ट्रेनिंग के दौरान स्क्रीन चालू रखें';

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
  String get lockWorkout => 'स्क्रीन लॉक करें';

  @override
  String get unlockWorkout => 'अनलॉक करें';

  @override
  String get holdToUnlock => 'अनलॉक करने के लिए दबाकर रखें';

  @override
  String get liveChannel => 'चल रहा वर्कआउट';

  @override
  String get liveChannelWhy =>
      'ट्रेनिंग के दौरान मौजूदा एक्सरसाइज़, सेट और आराम टाइमर दिखाता है';

  @override
  String liveSet(int n, int total) {
    return 'सेट $n / $total';
  }

  @override
  String get liveResting => 'आराम';

  @override
  String get liveAllDone => 'सभी सेट पूरे';

  @override
  String get autoAdvanceHint => 'आख़िरी सेट के बाद आगे बढ़ता है';

  @override
  String get placePlates => 'प्लेट्स और बार';

  @override
  String get platesAll => 'सब उपलब्ध';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n साइज़',
      one: '$n साइज़',
    );
    return '$_temp0';
  }

  @override
  String get platePairs => 'जोड़ी';

  @override
  String plateAchievable(String w) {
    return 'सबसे क़रीब जो लगा सकते हो: $w';
  }

  @override
  String get autoWarmup => 'वार्म-अप सेट से शुरू करें';

  @override
  String get autoWarmupHint => 'वर्कआउट खुलते ही बढ़ते सेट जोड़ देता है।';

  @override
  String get trainReminder => 'ट्रेनिंग रिमाइंडर';

  @override
  String get trainReminderHint =>
      'इस समय एक याद, सिर्फ़ उन दिनों जब तुम्हारा रूटीन तय है।';

  @override
  String get reminderExactTime => 'सटीक समय';

  @override
  String get toastSoundSetting => 'सूचना की आवाज़';

  @override
  String get toastSoundHint => 'हर सूचना के साथ एक हल्की घंटी';

  @override
  String get notifTrainChannel => 'ट्रेनिंग रिमाइंडर';

  @override
  String get notifTrainChannelWhy => 'तय किए दिनों पर ट्रेनिंग की याद।';

  @override
  String get notifTrainTitle => 'ट्रेनिंग का समय';

  @override
  String get notifTrainBody => 'तुम्हारा रूटीन इंतज़ार कर रहा है।';

  @override
  String get planIntro =>
      'सिर्फ़ इस सूची की एक्सरसाइज़ से मेरे लिए एक ट्रेनिंग रूटीन बनाओ।';

  @override
  String get planFormat => 'सिर्फ़ JSON में जवाब दो, इस रूप में:';

  @override
  String get planNothing =>
      'उस फ़ाइल की कोई एक्सरसाइज़ तुम्हारी लाइब्रेरी से मेल नहीं खाती';

  @override
  String get planFailed => 'वह फ़ाइल ऐसा रूटीन नहीं जिसे हम पढ़ सकें';

  @override
  String get routineGroup => 'समूह';

  @override
  String get newGroup => 'नया समूह';

  @override
  String get noGroup => 'कोई समूह नहीं';

  @override
  String get groupNameHint => 'पुश / पुल / लेग्स, 5×5…';

  @override
  String get filters => 'फ़िल्टर';

  @override
  String get setsPlannedHint =>
      'हर एक के कितने सेट चाहिए, चुनो। वर्कआउट उन्हें तैयार रखकर खुलेगा।';

  @override
  String get nextTime => 'अगली बार';

  @override
  String get nextHold => 'वही वज़न जब तक हर रेप पूरा न हो';

  @override
  String get bgPhoto => 'तुम्हारी फ़ोटो';

  @override
  String get bgPhotoPick => 'फ़ोटो चुनें';

  @override
  String get bgPhotoChange => 'फ़ोटो बदलें';

  @override
  String get bgPhotoRemove => 'फ़ोटो हटाएँ';

  @override
  String get bgDim => 'कितना गहरा';

  @override
  String get dimSoft => 'हल्का';

  @override
  String get dimMedium => 'मध्यम';

  @override
  String get dimStrong => 'गहरा';

  @override
  String get bgPhotoHint =>
      'यह सबके पीछे रहती है, धुंधली ताकि ऐप पढ़ने लायक़ रहे।';

  @override
  String get reminderSmart => 'स्मार्ट';

  @override
  String get reminderFixed => 'तय समय';

  @override
  String get reminderSmartHint =>
      'उन दिनों और समय का इस्तेमाल करता है जब तुम सच में ट्रेनिंग करते हो, और जिस दिन ट्रेनिंग हो चुकी हो उस दिन चुप रहता है।';

  @override
  String get reminderSmartEmpty =>
      'कुछ और सेशन दर्ज करो और यह तुम्हारे दिन सीख लेगा।';

  @override
  String habitFocus(String day) {
    return 'जो तुम आमतौर पर $day को ट्रेन करते हो';
  }

  @override
  String get duplicateRoutine => 'रूटीन की कॉपी बनाएँ';

  @override
  String copySuffix(String name) {
    return '$name (कॉपी)';
  }

  @override
  String get saveAsRoutine => 'रूटीन के रूप में सेव करें';

  @override
  String get savedAsRoutine => 'रूटीन के रूप में सेव हुआ';

  @override
  String get templates => 'तैयार प्लान';

  @override
  String get templatesHint =>
      'क्लासिक प्रोग्राम, तुम्हारी अपनी लाइब्रेरी से बने। बाद में कुछ भी बदल सकते हो।';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रूटीन जोड़े गए',
      one: '$n रूटीन जोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'हफ़्ते में तीन फ़ुल-बॉडी दिन। शुरुआत के लिए यही।';

  @override
  String get tplPpl => 'पुश, पुल और लेग्स। हफ़्ते में तीन या छह दिन।';

  @override
  String get tplArnold =>
      'छाती और पीठ, कंधे और बाँहें, पैर। क्लासिक छह दिन का स्प्लिट।';

  @override
  String get tplUpperlower => 'ऊपरी और निचला शरीर, हफ़्ते में चार दिन।';

  @override
  String get tplStronglifts => 'दो वर्कआउट, पाँच के पाँच सेट, बारी-बारी से।';

  @override
  String get tplStartingstrength =>
      'हर सेशन में स्क्वाट, दो वर्कआउट बारी-बारी से।';

  @override
  String get tplHome => 'सिर्फ़ लटकने के लिए एक बार और फ़र्श।';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन',
      one: '$n दिन',
    );
    return '$_temp0';
  }

  @override
  String get logRpe => 'मेहनत दर्ज करें (RPE)';

  @override
  String get rpeHint => '10 यानी कुछ बाक़ी नहीं, 8 यानी दो रेप बचे थे।';

  @override
  String get superset => 'सुपरसेट';

  @override
  String get supersetLink => 'अगली से जोड़ें';

  @override
  String get supersetUnlink => 'अगली से अलग करें';

  @override
  String get supersetHint => 'जुड़ी एक्सरसाइज़ के बीच आराम नहीं, सीधे अगली पर।';

  @override
  String get jumpSet => 'जंप सेट';

  @override
  String get jumpSetHint =>
      'हर जुड़ी हुई एक्सरसाइज़ के बाद भी आराम करें, फिर अगली पर जाएँ।';

  @override
  String get jumpSetLink => 'जंप सेट बनाएँ';

  @override
  String get aiRoutine => 'AI के साथ रूटीन';

  @override
  String get aiIntro =>
      'GymMane कभी किसी AI से बात नहीं करता। तुम अपनी एक्सरसाइज़ सूची निकालते हो, जिस असिस्टेंट को पहले से इस्तेमाल करते हो उसमें पेस्ट करते हो, और उसका जवाब वापस लाते हो। फ़ोन से अपने-आप कुछ बाहर नहीं जाता।';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नाम तुम्हारी लाइब्रेरी में नहीं थे',
      one: '1 नाम तुम्हारी लाइब्रेरी में नहीं था',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv =>
      'तारीख़, एक्सरसाइज़, रेप्स और वज़न वाली कोई भी CSV';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'कोई और ऐप चाहिए? माँग लो';

  @override
  String get awardFirstStepName => 'पहला क़दम';

  @override
  String get awardFirstStepLine => 'GymMane में स्वागत है। यह हमारी तरफ़ से।';

  @override
  String get awardFirstWorkoutName => 'पहला वर्कआउट';

  @override
  String get awardFirstWorkoutLine =>
      'पहला दर्ज हो गया। वही सबसे मुश्किल होता है।';

  @override
  String get awardFirstRoutineName => 'पहला रूटीन';

  @override
  String get awardFirstRoutineLine =>
      'अब तुम्हारे पास लौटने के लिए एक प्लान है।';

  @override
  String get awardFirstRecordName => 'पहला रिकॉर्ड';

  @override
  String get awardFirstRecordLine =>
      'तुमने किसी एक्सरसाइज़ में अपना सबसे अच्छा लिफ़्ट तोड़ा।';

  @override
  String get awardStreak3Name => 'लगातार तीन';

  @override
  String get awardStreak3Line => 'लगातार तीन दिन। ऐसे ही शुरुआत होती है।';

  @override
  String get awardTonne1Name => 'एक टन';

  @override
  String get awardTonne1Line => 'तुम्हारे सेट में मिलाकर एक हज़ार किलो उठाया।';

  @override
  String get awardSets100Name => 'सौ सेट';

  @override
  String get awardSets100Line => 'सौ सेट पूरे, एक-एक करके।';

  @override
  String get awardHours10Name => 'दस घंटे';

  @override
  String get awardHours10Line => 'घड़ी पर दस घंटे की ट्रेनिंग।';

  @override
  String get awardWorkouts50Name => 'पचास वर्कआउट';

  @override
  String get awardWorkouts50Line => 'पचास सेशन पीछे छोड़ दिए।';

  @override
  String get awardHours50Name => 'पचास घंटे';

  @override
  String get awardHours50Line => 'जिम के अंदर पचास घंटे।';

  @override
  String get awardsTitle => 'मेडल';

  @override
  String get yearTitle => 'तुम्हारा साल';

  @override
  String get yearBestMonth => 'सबसे अच्छा महीना';

  @override
  String get yearMonths => 'महीने';

  @override
  String get awardSpinHint => 'मेडल घुमाने के लिए खींचो';

  @override
  String get awardUnlocked => 'नई उपलब्धि मिली';

  @override
  String get awardNice => 'शानदार!';

  @override
  String get awardSaveImage => 'इमेज सेव करें';

  @override
  String get awardSaved => 'गैलरी में सेव हुआ';

  @override
  String get awardStreak7Name => 'सात दिन';

  @override
  String get awardStreak7Line => 'एक भी दिन छोड़े बिना पूरा हफ़्ता।';

  @override
  String get awardStreak30Name => 'तीस दिन';

  @override
  String get awardStreak30Line => 'लगातार एक महीना। अब यह आदत है।';

  @override
  String get awardWorkouts100Name => 'सौ वर्कआउट';

  @override
  String get awardWorkouts100Line => 'सौ सेशन दर्ज, शुरू से आख़िर तक।';

  @override
  String get awardTonnes100Name => 'सौ टन';

  @override
  String get awardTonnes100Line =>
      'तुमने जो कुछ उठाया, सब मिलाकर 1,00,000 किलो।';

  @override
  String get awardSets1000Name => 'हज़ार सेट';

  @override
  String get awardSets1000Line => 'एक-एक सेट करके, पूरे हज़ार।';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get editProfile => 'प्रोफ़ाइल बदलें';

  @override
  String get pickBadge => 'बैज';

  @override
  String get statWorkouts => 'वर्कआउट';

  @override
  String get statTrained => 'ट्रेनिंग';

  @override
  String get statSets => 'सेट';

  @override
  String get statLifted => 'उठाया';

  @override
  String get statStreak => 'स्ट्रीक';

  @override
  String get statDays => 'दिन';

  @override
  String get unitHours => 'घं';

  @override
  String get unitDays => 'दिन';

  @override
  String get snapshots => 'फ़ोटो';

  @override
  String get snapNow => 'एक लो';

  @override
  String get addCover => 'कवर जोड़ें';

  @override
  String get addTodayWidget => 'आज हुआ या नहीं';

  @override
  String get photosCard => 'तुम्हारी फ़ोटो';

  @override
  String get handleLabel => 'यूज़रनेम';

  @override
  String get setupTitle => 'ये भरो और बाक़ी पेज अपने-आप भर जाएगा';

  @override
  String get setupHint =>
      'यहाँ का हर आँकड़ा तुम्हारी दर्ज की गई चीज़ों से आता है। कुछ भी कहीं नहीं भेजा जाता।';

  @override
  String get setupWorkout => 'अपना पहला वर्कआउट दर्ज करो';

  @override
  String get setupWeight => 'अपना वज़न लिखो';

  @override
  String get setupMeasures => 'अपने माप लो';

  @override
  String get setupPhoto => 'अपनी पहली प्रगति फ़ोटो लो';

  @override
  String get progressTitle => 'प्रगति';

  @override
  String get tileVolume30 => 'वॉल्यूम · 30दि';

  @override
  String get tileAddWeight => 'अपना जोड़ो';

  @override
  String get heatToneTitle => 'हीट का रंग';

  @override
  String get heatToneHint => 'सिर्फ़ ग्रिड और शरीर का रंग बदलता है।';

  @override
  String get thisWeekTitle => 'इस हफ़्ते';

  @override
  String get momentsEmptyTitle => 'अभी यहाँ कुछ नहीं';

  @override
  String get deletePhotoTitle => 'यह फ़ोटो हटाएँ?';

  @override
  String get deletePhotoBody => 'यह हमेशा के लिए चली जाएगी।';

  @override
  String get awardsEarned => 'मिले';

  @override
  String get awardsLocked => 'बंद';

  @override
  String get awardStreak100Name => 'सौ दिन';

  @override
  String get awardWorkouts10Name => 'दस वर्कआउट';

  @override
  String get awardWorkouts10Line => 'पहले दस ही तय करते हैं।';

  @override
  String get awardWorkouts365Name => 'तीन सौ पैंसठ';

  @override
  String get awardWorkouts365Line =>
      'साल के हर दिन के बराबर एक वर्कआउट, एक-एक करके दर्ज।';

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
  String get awardTonnes10Name => 'दस टन';

  @override
  String get awardTonnes10Line => 'दस हज़ार किलो तुम्हारे हाथों से गुज़रा।';

  @override
  String get awardHours100Name => 'सौ घंटे';

  @override
  String get awardHours100Line => 'बार के नीचे सौ घंटे, हाथ में स्टॉपवॉच।';

  @override
  String awardWonOn(String date) {
    return '$date को मिला';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'सोना',
      'blue': 'नीला',
      'green': 'हरा',
      'other': 'बैज',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '$date से';
  }

  @override
  String levelShort(int n) {
    return 'लेवल $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'लेवल $next तक $n वर्कआउट',
      one: 'लेवल $next तक 1 वर्कआउट',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n सेमी';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'अंगार',
      'green': 'हरा',
      'blue': 'नीला',
      'mono': 'स्लेटी',
      'other': 'रंग',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n सेट';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return 'इस हफ़्ते $goal में से $n';
  }

  @override
  String momentCount(int n) {
    return '$n फ़ोटो';
  }

  @override
  String photosSelected(int n) {
    return '$n चुनी गईं';
  }

  @override
  String deletePhotosTitle(int n) {
    return '$n फ़ोटो हटाएँ?';
  }

  @override
  String get momentsEmptyHint =>
      'जिम, व्हाइटबोर्ड, प्लेटों की सेटिंग, कुछ भी जो याद रखना हो, उसकी फ़ोटो लो। ये फ़ोन पर रहती हैं और सिर्फ़ तुम देखते हो।';

  @override
  String get awardStreak100Line =>
      'लगातार सौ दिन। अब यह मोटिवेशन नहीं, यह तुम हो।';

  @override
  String get coverLabel => 'कवर';

  @override
  String get removeCover => 'कवर हटाएँ';

  @override
  String get startTitle => 'वर्कआउट शुरू करें';

  @override
  String get logTitle => 'वर्कआउट दर्ज करें';

  @override
  String get logHint => 'कोई टाइमर नहीं, बस जो किया वह भरो।';

  @override
  String get orStartFrom => 'या यहाँ से शुरू करो';

  @override
  String get pickExercisesOption => 'एक्सरसाइज़ चुनो';

  @override
  String get chooseFocusOption => 'फ़ोकस चुनो';

  @override
  String get plannedRoutine => 'तय';

  @override
  String get logWorkoutAction => 'वर्कआउट दर्ज करें';

  @override
  String get logging => 'दर्ज हो रहा है';

  @override
  String get placesLabel => 'मेरी जगहें';

  @override
  String get undo => 'वापस लें';

  @override
  String get deleteSet => 'सेट हटाएँ';

  @override
  String get setDeleted => 'सेट हटाया गया';

  @override
  String get removeWarmup => 'वार्म-अप हटाएँ';

  @override
  String get addWeightAction => 'वज़न जोड़ें';

  @override
  String get workoutOverview => 'यह वर्कआउट';

  @override
  String get allExercisesShort => 'सब';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total सेट';
  }

  @override
  String get nowLabel => 'अभी';

  @override
  String get deleteWorkout => 'वर्कआउट हटाएँ';

  @override
  String get deleteWorkoutBody =>
      'यह वर्कआउट और इसके सभी सेट तुम्हारे इतिहास से हट जाएँगे।';

  @override
  String get themeAuto => 'ऑटो';

  @override
  String get themeAutoHint => 'फ़ोन के हिसाब से';

  @override
  String get demoSizeTitle => 'ट्रेनिंग के दौरान एक्सरसाइज़ डेमो';

  @override
  String get demoLarge => 'बड़ा';

  @override
  String get demoSmall => 'छोटा';

  @override
  String get demoOff => 'छुपा';

  @override
  String get demoLoopTitle => 'डेमो एनिमेशन';

  @override
  String get demoLoopAlways => 'लूप';

  @override
  String get demoLoopShort => '10 सेकंड';

  @override
  String get demoLoopHint =>
      'लगभग 10 सेकंड चलता है और शुरुआती पोज़ पर रुकता है। फिर देखने के लिए डेमो पर टैप करो।';

  @override
  String get alarmStyleTitle => 'जब आराम ख़त्म हो';

  @override
  String get alarmStyleLoud => 'हमेशा बजे';

  @override
  String get alarmStyleQuiet => 'साइलेंट मोड माने';

  @override
  String get alarmStyleVibrate => 'सिर्फ़ वाइब्रेट';

  @override
  String get alarmStyleHint =>
      'हमेशा बजे अलार्म वॉल्यूम इस्तेमाल करता है, साइलेंट पर भी। साइलेंट मोड माने नोटिफ़िकेशन वॉल्यूम इस्तेमाल करता है और फ़ोन म्यूट हो तो सिर्फ़ वाइब्रेट करता है।';

  @override
  String get suggestedPicks => 'तुम्हारे लिए सुझाव';

  @override
  String get moreOptions => 'और विकल्प';

  @override
  String get suggestInWorkouts => 'क्विक वर्कआउट में सुझाएँ';

  @override
  String get suggestInWorkoutsHint =>
      'बंद करने पर यह तुम्हारे लिए किए चुनावों में नहीं आएगी। हाथ से फिर भी जोड़ सकते हो।';

  @override
  String get onbPlaceTitle => 'तुम कहाँ ट्रेनिंग करते हो?';

  @override
  String get onbPlaceWhy =>
      'हर वह जगह चुनो जहाँ ट्रेनिंग करते हो। हम हर जगह सिर्फ़ वही सुझाएँगे जो वहाँ कर सकते हो।';

  @override
  String get onbPlaceGear => 'वहाँ क्या-क्या है?';

  @override
  String distanceCol(String unit) {
    return 'दूरी ($unit)';
  }

  @override
  String get timeCol => 'समय';

  @override
  String get timePerSideCol => 'समय / तरफ़';

  @override
  String get timeMinutesTitle => 'समय (मिनट)';

  @override
  String get timeSecondsTitle => 'समय (सेकंड)';

  @override
  String distanceTitle(String unit) {
    return 'दूरी ($unit)';
  }

  @override
  String get holdLabel => 'होल्ड';

  @override
  String get stopLabel => 'रोकें';

  @override
  String startHold(String time) {
    return 'शुरू करें · $time';
  }

  @override
  String get exerciseTypeLabel => 'किस हिसाब से दर्ज करें';

  @override
  String get typeReps => 'रेप्स और वज़न';

  @override
  String get typeTime => 'समय';

  @override
  String get typeCardio => 'दूरी और समय';

  @override
  String get exerciseTypeHint =>
      'दौड़ या तैराकी जैसा कार्डियो दूरी और समय दर्ज करता है। प्लैंक जैसे होल्ड समय दर्ज करते हैं।';

  @override
  String get howToLabel => 'कैसे करें (वैकल्पिक)';

  @override
  String get howToHint => 'हर लाइन में एक क़दम';

  @override
  String get editExercise => 'एक्सरसाइज़ बदलें';

  @override
  String get saveChanges => 'बदलाव सेव करें';

  @override
  String get noStepsYet =>
      'अभी कोई क़दम नहीं। अपने लिखो ताकि याद रहे तुम इसे कैसे करते हो।';

  @override
  String get addSteps => 'क़दम लिखो';

  @override
  String get setTypeRestPause => 'रेस्ट-पॉज़';

  @override
  String get setTypeNormalInfo =>
      'सामान्य सेट। यह तुम्हारे वॉल्यूम और रिकॉर्ड में गिना जाता है।';

  @override
  String get setTypeWarmupInfo =>
      'तैयार होने के लिए हल्के सेट। ये वॉल्यूम या रिकॉर्ड में नहीं गिने जाते।';

  @override
  String get setTypeDropInfo =>
      'सेट के तुरंत बाद वज़न घटाओ और बिना आराम के जारी रखो।';

  @override
  String get setTypeFailureInfo =>
      'तब तक करो जब तक एक और साफ़ रेप न हो सके। जितने रेप सच में किए वही दर्ज करो।';

  @override
  String get setTypeRestPauseInfo =>
      'सेट के बाद 10 से 20 सेकंड आराम करो, फिर कुछ और रेप निकालो।';

  @override
  String get planFormatNotes =>
      'एक्सरसाइज़ के नाम ठीक वैसे ही लिखो जैसे सूची में हैं। \"sets\", \"reps\" (एक संख्या या \"8-12\" जैसी रेंज), \"weight\" (दी गई इकाई में), सेकंड में \"rest\" और \"days\" वैकल्पिक हैं। सूची में कार्डियो या समय वाली एक्सरसाइज़ के लिए \"reps\" की जगह \"time\" (सेकंड में, या \"30:00\" जैसा) और \"distance\" (किमी में) इस्तेमाल करो; हर सेट को अलग मान देने के लिए उन्हें \"plan\" में लिखो, हर सेट की एक एंट्री, उसके अपने \"reps\" और \"weight\" के साथ (वार्म-अप सेट के लिए \"type\": \"warmup\" जोड़ो)। \"superset\": true एक्सरसाइज़ को अगली से जोड़ता है। कई हफ़्तों के लिए रूटीन को \"weeks\" के अंदर समूह में रखो, दूसरे उदाहरण की तरह।';

  @override
  String get planSets => 'सेट तय करें';

  @override
  String get planSetsHint =>
      'हर सेट का प्रकार, रेप्स और वज़न चुनो। पिछले सेशन से शुरू करने के लिए वज़न को ऑटो पर छोड़ दो।';

  @override
  String get planHintReps =>
      'हर सेट का प्रकार और रेप्स चुनो। ऑटो पिछले सेशन से शुरू होता है।';

  @override
  String get planHintTime =>
      'हर सेट का प्रकार और समय चुनो। ऑटो पिछले सेशन से शुरू होता है।';

  @override
  String get planHintTimeWeight =>
      'हर सेट का प्रकार, समय और वज़न चुनो। ऑटो पिछले सेशन से शुरू होता है।';

  @override
  String get planHintCardio =>
      'हर सेट की दूरी और समय चुनो। ऑटो पिछले सेशन से शुरू होता है।';

  @override
  String get timeOnly => 'सिर्फ़ समय';

  @override
  String get autoValue => 'ऑटो';

  @override
  String get clearPlan => 'प्लान हटाएँ';

  @override
  String get shareRoutine => 'रूटीन शेयर करें';

  @override
  String get shareWeek => 'मेरा हफ़्ता शेयर करें';

  @override
  String get shareWeekHint => 'तुम्हारे सभी रूटीन और हर एक का दिन।';

  @override
  String shareMessage(String name) {
    return '$name: इसे जोड़ने के लिए फ़ाइल को GymMane से खोलो।';
  }

  @override
  String get importRoutines => 'रूटीन इंपोर्ट करें';

  @override
  String get importPasteHint =>
      'यहाँ रूटीन पेस्ट करो: GymMane से शेयर किया हुआ, AI का जवाब, JSON या CSV।';

  @override
  String get pasteAction => 'पेस्ट करें';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रूटीन',
      one: '1 रूटीन',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'इसका साप्ताहिक शेड्यूल भी इस्तेमाल करें';

  @override
  String get useTheirScheduleHint =>
      'इसके लाए दिन उन दिनों के तुम्हारे प्लान की जगह ले लेंगे।';

  @override
  String get addToMyRoutines => 'मेरे रूटीन में जोड़ें';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रूटीन जोड़े गए',
      one: '1 रूटीन जोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'यहाँ GymMane के इंपोर्ट करने लायक़ कुछ नहीं';

  @override
  String get aiStepCopy =>
      'अनुरोध कॉपी करो। इसमें तुम्हारी एक्सरसाइज़ सूची और वह फ़ॉर्मेट है जिसे GymMane पढ़ता है।';

  @override
  String get aiStepAsk =>
      'इसे किसी भी AI में पेस्ट करो और बताओ क्या चाहिए: हफ़्ते में कितने दिन, लक्ष्य, कितने हफ़्ते।';

  @override
  String get aiStepPaste =>
      'उसका जवाब नीचे पेस्ट करो और इंपोर्ट करो। फ़ाइल की ज़रूरत नहीं।';

  @override
  String get copyForAi => 'AI के लिए कॉपी करें';

  @override
  String get copiedDone => 'कॉपी हुआ';

  @override
  String get aiPasteHint => 'AI का जवाब यहाँ पेस्ट करो';

  @override
  String get importAction => 'इंपोर्ट करें';

  @override
  String get showFormat => 'फ़ॉर्मेट देखें';

  @override
  String get shareAsFile => 'फ़ाइल के रूप में शेयर करें';

  @override
  String get recoveryTab => 'रिकवरी';

  @override
  String recoveryOverall(int pct) {
    return 'शरीर $pct% रिकवर';
  }

  @override
  String get recoveryAllFresh =>
      'सब रिकवर हो चुका है। कुछ भी ट्रेन करने के लिए अच्छा दिन।';

  @override
  String recoveryStill(String muscles) {
    return 'अभी रिकवर हो रहे हैं: $muscles';
  }

  @override
  String get recoveryTired => 'थकी हुई';

  @override
  String get recoveryFresh => 'ताज़ा';

  @override
  String get recoveryHint =>
      'मांसपेशी पर टैप करके देखो वह कितनी रिकवर हुई। हाल के सेट ज़्यादा मायने रखते हैं, और भारी वाले (RPE से) और भी ज़्यादा।';

  @override
  String recoveryPct(int pct) {
    return '$pct% रिकवर';
  }

  @override
  String readyInHours(int h) {
    return '~$h घं में तैयार';
  }

  @override
  String get tplAbcd =>
      'चार दिन: छाती और ट्राइसेप्स, पीठ और बाइसेप्स, पैर, कंधे और पेट।';

  @override
  String get tplAbcde =>
      'पाँच दिन, हर दिन एक मसल ग्रुप: छाती, पीठ, पैर, कंधे, बाँहें।';

  @override
  String get elapsedCaps => 'बीता';

  @override
  String get tapToChange => 'बदलने के लिए टैप करो';

  @override
  String get swipeToSkipHint =>
      'आराम छोड़ने के लिए टाइमर को बगल में स्वाइप करो।';

  @override
  String get screenLocked => 'स्क्रीन लॉक है';

  @override
  String get lockedHint => 'अनलॉक करने के लिए ऊपर के फ़िंगरप्रिंट को दबाकर रखो';

  @override
  String get liveDoneSet => 'सेट पूरा';

  @override
  String get liveSkipRest => 'आराम छोड़ें';

  @override
  String get livePause => 'रोकें';

  @override
  String get liveResume => 'जारी रखें';

  @override
  String get liveNext => 'अगला';

  @override
  String liveUpNext(String name) {
    return 'अगला: $name';
  }

  @override
  String get stickerOpen => 'फ़ोटो पर शेयर करें';

  @override
  String get stickerNoPhoto => 'बिना फ़ोटो';

  @override
  String get stickerWorkout => 'वर्कआउट';

  @override
  String get stickerStreak => 'स्ट्रीक';

  @override
  String get stickerDate => 'तारीख़';

  @override
  String get stickerHint =>
      'हिलाने के लिए खींचो, आकार बदलने या घुमाने के लिए पिंच करो';

  @override
  String get stickerSaved => 'गैलरी में सेव हुआ';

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
  String get stickerWeek => 'इस हफ़्ते';

  @override
  String get getReady => 'तैयार हो जाओ';

  @override
  String sideOfTwo(String n) {
    return 'तरफ़ $n / 2';
  }

  @override
  String get switchSides => 'तरफ़ बदलो';

  @override
  String get stickerGallery => 'गैलरी';

  @override
  String get stickerCamera => 'कैमरा';

  @override
  String get shareIntroTitle => 'यह रूटीन शेयर करें';

  @override
  String get shareIntroBody =>
      'इसे अपने पार्टनर, दोस्त या परिवार को भेजो। उन्हें एक छोटी फ़ाइल मिलेगी जो GymMane में खुलती है और एक टैप में जुड़ जाती है, सेट और वज़न के साथ।';

  @override
  String get removedFromRoutine => 'रूटीन से हटाया गया';

  @override
  String get radarTitle => 'पिछले 30 दिन';

  @override
  String get radarHint => 'देखो किन हिस्सों पर और काम चाहिए';

  @override
  String get radarEmpty => 'अपना संतुलन देखने के लिए कुछ दिन ट्रेनिंग करो';

  @override
  String get radarBalanced => 'अब तक अच्छा संतुलन';

  @override
  String radarFocus(String list) {
    return 'और चाहिए: $list';
  }

  @override
  String get countdownReady => 'तैयार हो जाओ';

  @override
  String get countdownSkip => 'अभी शुरू करने के लिए टैप करो';

  @override
  String get countdownSetting => 'शुरू करने से पहले उल्टी गिनती';

  @override
  String get effortSetting => 'हर सेट की मेहनत दर्ज करें';

  @override
  String get effortHint =>
      'RPE: 10 यानी कुछ बाक़ी नहीं, 8 यानी दो रेप बचे थे। RIR बचे हुए रेप गिनता है। जिस सेट में यह हो, अनुमानित 1RM RPE चार्ट इस्तेमाल करता है।';

  @override
  String get rirHint => '0 यानी कुछ बाक़ी नहीं, 2 यानी दो रेप बचे थे।';

  @override
  String get addWeekWidget => 'हफ़्ते का विजेट जोड़ें';

  @override
  String get gamificationSetting => 'मेडल और लेवल';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रेप्स',
      one: '$n रेप',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'सबसे अच्छा सेट';

  @override
  String get weekStartSetting => 'हफ़्ता शुरू होता है';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'रोकें और बाहर जाएँ';

  @override
  String get saveToRoutine => 'बदलाव रूटीन में सेव करें';

  @override
  String get routineUpdated => 'रूटीन अपडेट हुआ';

  @override
  String saveChangesTitle(String name) {
    return '$name में बदलाव सेव करें?';
  }

  @override
  String get saveChangesBody =>
      'अगली बार शुरू करने पर रूटीन में ये बदलाव होंगे।';

  @override
  String get routineOrderChanged => 'एक्सरसाइज़ का नया क्रम';

  @override
  String get mineOnly => 'तुम्हारी बनाई';

  @override
  String createNamed(String name) {
    return 'यहाँ नहीं? “$name” बनाओ';
  }

  @override
  String get orStartWith => 'या इससे शुरू करो';

  @override
  String get warmupFocus => 'वार्म-अप';

  @override
  String get warmupFocusHint => 'मोबिलिटी और एक्टिवेशन, सामान के साथ या बिना';

  @override
  String get cardioFocus => 'कार्डियो';

  @override
  String get cardioFocusHint =>
      'दौड़, साइकिल, रोइंग या रस्सी कूद, दूरी और समय से';

  @override
  String get homeRecommended => 'होम पर सुझाव';

  @override
  String get homeRoutines => 'होम पर रूटीन';

  @override
  String get homeRoutinesHint => 'हाल में किए गए पहले';

  @override
  String get homeWeekStats => 'होम पर इस हफ़्ते';

  @override
  String get homeWeekStatsHint => 'हफ़्ते का वॉल्यूम, सेट और PR';

  @override
  String get stepsSetting => 'Health Connect से क़दम';

  @override
  String get stepsSettingHint => 'होम पर आज के क़दम';

  @override
  String get stepsToday => 'आज के क़दम';

  @override
  String stepsOfGoal(String goal) {
    return '$goal में से';
  }

  @override
  String stepsTodayCount(String count) {
    return 'आज $count क़दम';
  }

  @override
  String get stepsGoal => 'रोज़ के क़दमों का लक्ष्य';

  @override
  String get stepsNoAccess => 'तुम्हारे क़दमों तक पहुँच नहीं';

  @override
  String get stepsGrant => 'Health Connect में अनुमति देने के लिए टैप करो';

  @override
  String get stepsInfoRead =>
      'यह सिर्फ़ तुम्हारे क़दमों की गिनती पढ़ता है। कभी कुछ और नहीं पढ़ता और न Health Connect में लिखता है।';

  @override
  String get stepsInfoLocal =>
      'तुम्हारे क़दम तुम्हारे फ़ोन पर रहते हैं। GymMane कभी इंटरनेट से नहीं जुड़ता।';

  @override
  String get stepsInfoOff => 'सेटिंग्स या Health Connect में कभी भी बंद करो।';

  @override
  String get stepsManage => 'अनुमति प्रबंधित करें';

  @override
  String get routineDoneToday => 'आज के लिए पूरा · शाबाश';

  @override
  String get trainAgain => 'फिर से ट्रेनिंग करें';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन पहले',
      one: 'कल किया',
      zero: 'आज किया',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'आर्काइव';

  @override
  String get archiveExercise => 'एक्सरसाइज़ आर्काइव करें';

  @override
  String get restoreExercise => 'वापस लाएँ';

  @override
  String get archivedToast => 'एक्सरसाइज़ आर्काइव हुई';

  @override
  String get archivedToastHint => 'इसे एक्सरसाइज़ › आर्काइव में ढूँढो';

  @override
  String get archivedBanner =>
      'आर्काइव। यह सूचियों और सुझावों से बाहर रहती है; तुम्हारा इतिहास सुरक्षित है।';

  @override
  String get videoMarksHint =>
      'किसी क़दम पर रोको और पिन पर टैप करो, अगली बार सीधे वहाँ जाने के लिए।';

  @override
  String get videoMarkHere => 'यह क़दम यहाँ चिह्नित करें';

  @override
  String get sectionGeneral => 'सामान्य';

  @override
  String get sectionTraining => 'ट्रेनिंग';

  @override
  String get sectionAlerts => 'रिमाइंडर और अलार्म';

  @override
  String get sectionHome => 'होम';

  @override
  String get sectionWidgets => 'विजेट';

  @override
  String get sectionData => 'डेटा और बैकअप';

  @override
  String get multiPlanSetting => 'एक दिन में कई रूटीन';

  @override
  String get multiPlanHint =>
      'इस दिन के हर रूटीन पर टैप करो। वे उसी क्रम में चलेंगे जिसमें जोड़ोगे।';

  @override
  String routineOfDay(int n, int total) {
    return 'आज $total में से $n';
  }

  @override
  String get nextToday => 'आज अगला';

  @override
  String get planAboutMe => 'मेरे बारे में:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age साल, लंबाई $height, $weight।';
  }

  @override
  String planDays(int n) {
    return 'मुझे हफ़्ते में $n दिन ट्रेनिंग करनी है।';
  }

  @override
  String get planNoHistory =>
      'अभी कोई वर्कआउट दर्ज नहीं: मुझे शुरुआती मानो और वॉल्यूम व वज़न सावधानी से रखो।';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'पिछले 30 दिनों में $n वर्कआउट दर्ज।',
      one: 'पिछले 30 दिनों में 1 वर्कआउट दर्ज।',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'हाल के सबसे अच्छे सेट';

  @override
  String get planAskFirst =>
      'अगर तुम्हें मेरा लक्ष्य (ताक़त, मसल, फ़ैट कम करना या सामान्य फ़िटनेस) या हर सेशन कितना लंबा हो सकता है यह नहीं पता, तो पहले एक छोटे संदेश में पूछ लो। जवाब मिलने के बाद सिर्फ़ JSON में जवाब दो।';

  @override
  String get backToTop => 'ऊपर जाएँ';

  @override
  String get deleteExerciseTitle => 'यह एक्सरसाइज़ हटाएँ?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" तुम्हारी लाइब्रेरी और रूटीन से हट जाएगी। तुम्हारे पुराने सेट बने रहेंगे।';
  }

  @override
  String get exportForStravaHint =>
      'इसे ब्राउज़र में strava.com/upload/select पर अपलोड करो (Strava ऐप फ़ाइल इंपोर्ट नहीं कर सकता)। यह तुम्हारे सेट के साथ Weight Training के रूप में दिखेगा।';

  @override
  String get manualStartTime => 'शुरू होने का समय';

  @override
  String get manualDuration => 'अवधि';

  @override
  String get manualDurationUnset => 'अवधि जोड़ें';

  @override
  String get stravaRow => 'Strava पर एक्सपोर्ट करें';

  @override
  String get stravaBeta => 'बीटा';

  @override
  String get stravaIntro =>
      'Strava पर ले जाने के लिए एक वर्कआउट चुनो। तुम्हें एक .fit फ़ाइल मिलेगी: इसे ब्राउज़र में strava.com/upload/select पर अपलोड करो और यह तुम्हारे सेट के साथ Weight Training के रूप में दिखेगा।';

  @override
  String get stravaEmpty => 'अभी एक्सपोर्ट करने को कोई वर्कआउट नहीं।';

  @override
  String get tapToPause => 'रोकने के लिए टैप करो';

  @override
  String get holdPausedHint => 'रुका · जारी रखने के लिए टैप करो';

  @override
  String get finishHoldNow => 'सेट अभी ख़त्म करें';

  @override
  String get barWeightExercise => 'बार या स्लेज का वज़न';

  @override
  String get barWeightHint => 'प्लेट कैलकुलेटर इस्तेमाल करता है';

  @override
  String get barWeightCustom => 'तुम्हारा · रीसेट के लिए टैप करो';

  @override
  String get groupRename => 'समूह का नाम बदलें';

  @override
  String get groupUngroup => 'समूह हटाएँ, रूटीन रखें';

  @override
  String get groupDeleteAll => 'समूह और रूटीन हटाएँ';

  @override
  String groupDeleteTitle(String name) {
    return '“$name” हटाएँ?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count हट जाएँगे। तुम्हारा वर्कआउट इतिहास बना रहेगा।';
  }

  @override
  String get tplRr =>
      'r/bodyweightfitness का क्लासिक: हफ़्ते में तीन दिन फ़ुल बॉडी। आसान लगे तो एक क़दम ऊपर।';

  @override
  String get levelUpKicker => 'अगला क़दम';

  @override
  String levelUpBody(int reps, String name) {
    return '$name पर लगातार दो वर्कआउट में 3×$reps। अगले क़दम के लिए तैयार?';
  }

  @override
  String levelUpSwap(String routine) {
    return '$routine में बदलें';
  }

  @override
  String get levelUpSee => 'देखो कैसे करते हैं';

  @override
  String get levelUpLater => 'अभी नहीं';

  @override
  String get levelUpStay => 'यही रखें';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name अब $routine में है';
  }

  @override
  String get levelUpStayed => 'इसके लिए अब और लेवल-अप सुझाव नहीं';

  @override
  String get levelHintsSetting => 'अगला क़दम सुझाएँ';

  @override
  String get heatmapLabelsSetting => 'एक्टिविटी मैप पर दिन और महीने';

  @override
  String get rmPercent => 'प्रतिशत';

  @override
  String rmAtPercent(String pct) {
    return 'तुम्हारे मैक्स का $pct';
  }

  @override
  String get copyWorkout => 'टेक्स्ट के रूप में कॉपी करें';

  @override
  String get goalSet => 'लक्ष्य तय करें';

  @override
  String get goalTargetReps => 'लक्ष्य रेप्स';

  @override
  String goalToGo(String value) {
    return '$value बाक़ी';
  }

  @override
  String get goalReached => 'लक्ष्य पूरा';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन बाक़ी',
      one: '1 दिन बाक़ी',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'तारीख़ निकल गई';

  @override
  String get goalDeadline => 'समय सीमा';

  @override
  String get goalNoDeadline => 'कोई समय सीमा नहीं';

  @override
  String get goalRemove => 'लक्ष्य हटाएँ';

  @override
  String get exerciseNameMissing => 'इसका नाम दो';

  @override
  String get aliasesLabel => 'दूसरे नाम (वैकल्पिक)';

  @override
  String get aliasesHint => 'दूसरे नाम, कॉमा से अलग';

  @override
  String alsoCalled(String names) {
    return 'यह भी: $names';
  }

  @override
  String get addToRoutine => 'रूटीन में जोड़ें';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रूटीन में',
      one: '1 रूटीन में',
      zero: 'अभी किसी रूटीन में नहीं',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'पहले से इसमें है';

  @override
  String get restInRoutine => 'इस रूटीन में आराम';

  @override
  String get restInRoutineHint => 'एक्सरसाइज़ जैसा ही';

  @override
  String get restInRoutineReset => 'सिर्फ़ यहाँ · वापस लेने के लिए टैप करो';

  @override
  String get swapExercise => 'एक्सरसाइज़ बदलें';

  @override
  String get swapShort => 'बदलें';

  @override
  String swapHint(String name) {
    return '$name की जगह, सिर्फ़ आज के लिए। ख़त्म करने पर इसे रूटीन में रख सकते हो।';
  }

  @override
  String get swapKeepsDone =>
      'जो सेट कर चुके वे दर्ज रहेंगे; नई एक्सरसाइज़ बाक़ी संभालेगी।';

  @override
  String swapSameMuscle(String muscle) {
    return 'वही मांसपेशी · $muscle';
  }

  @override
  String get swapDoneBefore => 'पहले की है';

  @override
  String get multiPlanSettingHint => 'एक ही दिन में एक से ज़्यादा रूटीन';

  @override
  String get levelHintsHint => 'कठिन वर्ज़न सुझाता है';

  @override
  String get focusCardHint => 'आज का रूटीन, होम में सबसे ऊपर';

  @override
  String get gamificationHint => 'मेडल, लेवल और जश्न';

  @override
  String get exerciseSettings => 'इस एक्सरसाइज़ की सेटिंग्स';

  @override
  String get exerciseSettingsHint => 'आराम, प्रगति, वार्म-अप और भी बहुत कुछ';

  @override
  String get appIcon => 'ऐप आइकन';

  @override
  String get appIconHint => 'होम स्क्रीन पर GymMane कैसा दिखता है';

  @override
  String get appIconColors => 'रंग';

  @override
  String get appIconDesigns => 'डिज़ाइन';

  @override
  String get appIconNote =>
      'होम स्क्रीन पर बदलाव दिखने में कुछ सेकंड लग सकते हैं।';

  @override
  String get appIconDefault => 'मूल';

  @override
  String get appIconLight => 'हल्का';

  @override
  String get appIconSand => 'रेत';

  @override
  String get appIconGraphite => 'ग्रेफ़ाइट';

  @override
  String get appIconSage => 'सेज';

  @override
  String get appIconNight => 'रात';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'पदक';

  @override
  String get appIconGlass => 'काँच';

  @override
  String get appIconStopwatch => 'स्टॉपवॉच';

  @override
  String get appIconMarble => 'संगमरमर';

  @override
  String get nfcRow => 'NFC स्टिकर';

  @override
  String get nfcRowHint => 'फ़ोन पास लाएँ और आज का वर्कआउट देखें';

  @override
  String get nfcTitle => 'NFC स्टिकर';

  @override
  String get nfcSubtitle => 'पूरे हफ़्ते के लिए एक स्टिकर';

  @override
  String get nfcPoint1 => 'आज का वर्कआउट, तैयार';

  @override
  String get nfcPoint1Body =>
      'फ़ोन पास लाएँ और आज का रूटीन उसकी एक्सरसाइज़ के साथ खुल जाता है। तैयार होने पर इसे खुद शुरू करें।';

  @override
  String get nfcPoint2 => 'आराम के दिन यह बता देता है';

  @override
  String get nfcPoint2Body =>
      'अगर आज आराम का दिन है तो दिख जाएगा, और चाहें तो फिर भी ट्रेनिंग कर सकते हैं।';

  @override
  String get nfcPoint3 => 'एक बार लिखना काफ़ी है';

  @override
  String get nfcPoint3Body =>
      'जब चाहें प्लान बदलें: स्टिकर हमेशा उस दिन का तय वर्कआउट खोलता है।';

  @override
  String get nfcUse => 'स्टिकर इस्तेमाल करें';

  @override
  String get nfcUseHint => 'बंद होने पर स्टिकर पास लाने से कुछ नहीं होता';

  @override
  String get nfcWrite => 'स्टिकर लिखें';

  @override
  String get nfcOn => 'चालू';

  @override
  String get nfcOff => 'बंद';

  @override
  String get todayRestBody =>
      'आराम भी प्लान का हिस्सा है। रिकवरी के दौरान मांसपेशियाँ बढ़ती हैं।';

  @override
  String get todayNotNow => 'अभी नहीं';

  @override
  String get nfcWaitTitle => 'स्टिकर को फ़ोन के पास लाएँ';

  @override
  String get nfcWaitBody =>
      'इसे फ़ोन के पीछे, कैमरे के पास, वाइब्रेट होने तक लगाए रखें।';

  @override
  String get nfcTip =>
      'कोई भी NTAG213, 215 या 216 स्टिकर चलेगा। ये सबसे आम हैं और बहुत सस्ते हैं।';

  @override
  String get nfcDoneTitle => 'स्टिकर तैयार है';

  @override
  String get nfcDoneBody =>
      'इसे ऐसी जगह चिपकाएँ जहाँ पहुँचते ही नज़र आए: जिम बैग, बोतल या लॉकर।';

  @override
  String get nfcOffTitle => 'NFC बंद है';

  @override
  String get nfcOffBody =>
      'स्टिकर लिखने के लिए फ़ोन की सेटिंग में NFC चालू करें।';

  @override
  String get nfcOpenSettings => 'सेटिंग खोलें';

  @override
  String get nfcFailTitle => 'लिखा नहीं जा सका';

  @override
  String get nfcErrLocked => 'यह स्टिकर लॉक है, इस पर लिखा नहीं जा सकता।';

  @override
  String get nfcErrSmall =>
      'यह इस स्टिकर में नहीं आता। NTAG213 या बड़ा इस्तेमाल करें।';

  @override
  String get nfcErrLost =>
      'पूरा होने से पहले स्टिकर हिल गया। इसे स्थिर रखें और फिर से कोशिश करें।';

  @override
  String get nfcErrUnsupported =>
      'यह स्टिकर समर्थित नहीं है। NTAG213, 215 या 216 इस्तेमाल करें।';

  @override
  String get nfcRetry => 'फिर से कोशिश करें';

  @override
  String get raceTitle => 'पिछले सेशन के मुक़ाबले';

  @override
  String raceSince(String date) {
    return '$date की तुलना में';
  }

  @override
  String get raceAhead => 'आगे चल रहे हैं';

  @override
  String get raceBehind => 'अभी पीछा जारी है';

  @override
  String get raceEven => 'बराबरी पर';

  @override
  String get raceToday => 'आज';

  @override
  String get raceThen => 'तब';

  @override
  String get raceHint =>
      'सिर्फ़ एक जैसे सेट की तुलना होती है: 2 कर लिए हों तो उस दिन के पहले 2 से।';

  @override
  String get placeActiveNow => 'तुम यहाँ हो';

  @override
  String get placeTapToUse => 'यहाँ ट्रेनिंग के लिए टैप करो';

  @override
  String get intervalDays => 'दिन';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target दिन';
  }

  @override
  String get toolNameRpe => 'RPE लोड';

  @override
  String get toolTitleRpe => 'RPE के हिसाब से लोड';

  @override
  String get toolDescRpe => 'चाही गई मेहनत के लिए वज़न';

  @override
  String get toolNameDots => 'ताक़त का स्तर';

  @override
  String get toolTitleDots => 'ताक़त का स्तर (DOTS)';

  @override
  String get toolDescDots => 'तुम्हारे वज़न के हिसाब से तुम्हारी ताक़त';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'RPE $rpe पर $reps रेप्स के लिए';
  }

  @override
  String get rpeYourSet => 'अभी किया गया सेट';

  @override
  String get rpeGoal => 'जो करना चाहते हो';

  @override
  String rpeOneRmLine(String value) {
    return 'अनुमानित 1RM: $value';
  }

  @override
  String get rpeExplain =>
      'RPE 10 यानी एक और नहीं हो सकता था; 8 यानी दो बचे थे।';

  @override
  String get dotsBestLifts => 'तुम्हारे सबसे अच्छे लिफ़्ट';

  @override
  String get dotsSquat => 'स्क्वाट';

  @override
  String get dotsBench => 'बेंच प्रेस';

  @override
  String get dotsDeadlift => 'डेडलिफ़्ट';

  @override
  String dotsTotalLine(String value) {
    return 'कुल: $value';
  }

  @override
  String get dotsExplain =>
      'तुम्हारी ताक़त की तुलना किसी से भी करता है, चाहे उसका वज़न कुछ भी हो। अपना सबसे अच्छा सिंगल रेप या अनुमानित 1RM इस्तेमाल करो।';

  @override
  String get dotsLevel0 => 'शुरुआती';

  @override
  String get dotsLevel1 => 'मध्यम';

  @override
  String get dotsLevel2 => 'एडवांस्ड';

  @override
  String get dotsLevel3 => 'बहुत एडवांस्ड';

  @override
  String get dotsLevel4 => 'एलीट';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks स्कोर';

  @override
  String get toolDescWilks => 'क्लासिक पावरलिफ़्टिंग स्कोर';

  @override
  String get wilksExplain =>
      'क्लासिक पावरलिफ़्टिंग फ़ॉर्मूला। 2020 में DOTS ने इसकी जगह ली, पर कई प्रतियोगिताएँ और रैंकिंग अब भी इसे इस्तेमाल करती हैं।';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'फ़ैट-फ़्री मास इंडेक्स';

  @override
  String get toolDescFfmi => 'तुम्हारी लंबाई के हिसाब से कितनी मसल';

  @override
  String get ffmiBodyFat => 'बॉडी फ़ैट';

  @override
  String ffmiLeanLine(String value) {
    return 'लीन मास: $value';
  }

  @override
  String get ffmiExplain =>
      'BMI जैसा, पर फ़ैट के बिना: यह सिर्फ़ लीन मास गिनता है। लंबाई के हिसाब से समायोजित ताकि लंबे और छोटे लोगों की तुलना बराबरी से हो।';

  @override
  String get ffmiLevel0 => 'औसत से कम';

  @override
  String get ffmiLevel1 => 'औसत';

  @override
  String get ffmiLevel2 => 'औसत से ऊपर';

  @override
  String get ffmiLevel3 => 'बहुत बढ़िया';

  @override
  String get ffmiLevel4 => 'असाधारण';

  @override
  String get rpeEffortLabel => 'मेहनत (RPE)';

  @override
  String get restRowHint => 'सेट के बीच, जब तक एक्सरसाइज़ का अपना न हो';

  @override
  String get effortRowHint => 'हर सेट पर RPE या RIR दर्ज करो';

  @override
  String get countdownHint => 'पहले सेट से पहले 3, 2, 1';

  @override
  String get keepScreenOnHint => 'ट्रेनिंग के दौरान स्क्रीन चालू रहती है';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing =>
      'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'वर्कआउट के दौरान एक्सरसाइज़ का चित्र';

  @override
  String get demoLoopRowHint => 'एनिमेशन दोहराए या रुके';

  @override
  String get trainReminderRowHint => 'ट्रेनिंग वाले दिनों पर याद';

  @override
  String get alarmSoundRowHint => 'आराम ख़त्म होने पर क्या बजे';

  @override
  String get alarmStyleRowHint => 'साइलेंट मोड में बजे या नहीं';

  @override
  String get recommendedRowHint => 'होम पर सुझाई गई एक्सरसाइज़';

  @override
  String get weightStepSetting => 'वज़न का क़दम';

  @override
  String get weightStepHint => '− और + बटन कितना जोड़ते हैं';

  @override
  String get prBestWorkout => 'सबसे अच्छा वर्कआउट';

  @override
  String get mergeExercise => 'मिलाएँ';

  @override
  String mergeExerciseInto(String name) {
    return '$name को इसमें मिलाएँ…';
  }

  @override
  String get mergeExerciseTitle => 'एक्सरसाइज़ मिलाएँ?';

  @override
  String mergeExerciseBody(String from, String to) {
    return '\"$from\" का पूरा इतिहास \"$to\" में चला जाएगा। \"$from\" तुम्हारी लाइब्रेरी में बनी रहेगी। यह वापस नहीं होगा।';
  }

  @override
  String get mergedToast => 'इतिहास मिला दिया';

  @override
  String get nutrition => 'न्यूट्रिशन';

  @override
  String get nutritionHomeEmpty => 'पानी, प्रोटीन और कैलोरी';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein ग्रा प्रोटीन';
  }

  @override
  String get nutritionToday => 'आज';

  @override
  String get nutritionYesterday => 'कल';

  @override
  String get nutritionGoals => 'रोज़ के लक्ष्य';

  @override
  String get kcalLabel => 'कैलोरी';

  @override
  String get kcalOver => 'ज़्यादा';

  @override
  String get waterLabel => 'पानी';

  @override
  String get waterDone => 'लक्ष्य पूरा';

  @override
  String get waterCustom => 'दूसरी मात्रा';

  @override
  String get glassSize => 'गिलास का आकार';

  @override
  String get supplementsLabel => 'सप्लीमेंट';

  @override
  String get supplementsEmpty =>
      'जोड़ने के लिए किसी पर टैप करो, या अपने लिए + पर।';

  @override
  String get addSupplement => 'नया सप्लीमेंट';

  @override
  String get supplementNameHint => 'क्रिएटिन, विटामिन D…';

  @override
  String removeSupplementTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get removeSupplementBody =>
      'जिन दिनों इसे लिया चिह्नित किया, वे भी हट जाएँगे।';

  @override
  String get suppCreatine => 'क्रिएटिन';

  @override
  String get suppVitaminD => 'विटामिन D';

  @override
  String get suppOmega3 => 'ओमेगा-3';

  @override
  String get suppMagnesium => 'मैग्नीशियम';

  @override
  String get suppMultivitamin => 'मल्टीविटामिन';

  @override
  String get suppCaffeine => 'कैफ़ीन';

  @override
  String get myFoods => 'मेरा खाना';

  @override
  String get newFood => 'नया खाना';

  @override
  String get editFood => 'खाना बदलें';

  @override
  String get foodNameHint => 'व्हे प्रोटीन, ओट्स, ब्रेड…';

  @override
  String get servingLabel => 'सर्विंग';

  @override
  String get servingHint => '1 स्कूप · 30 ग्रा';

  @override
  String get perServing => 'प्रति सर्विंग';

  @override
  String get servingsLabel => 'सर्विंग';

  @override
  String get foodPhotoHint => 'सादे बैकग्राउंड पर यह स्टिकर बन जाती है।';

  @override
  String get cutoutWorking => 'काटा जा रहा है…';

  @override
  String get cutoutTry => 'बैकग्राउंड हटाएँ';

  @override
  String get cutoutKeep => 'पूरी फ़ोटो';

  @override
  String deleteFoodTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get deleteFoodBody =>
      'यह तुम्हारे खानों से हट जाएगा। जो पहले दर्ज किया वह बना रहेगा।';

  @override
  String get mealBreakfast => 'नाश्ता';

  @override
  String get mealLunch => 'दोपहर का खाना';

  @override
  String get mealDinner => 'रात का खाना';

  @override
  String get mealSnacks => 'स्नैक्स';

  @override
  String get nothingLogged => 'अभी कुछ दर्ज नहीं।';

  @override
  String addToMeal(String meal) {
    return '$meal में जोड़ें';
  }

  @override
  String get quickAdd => 'जल्दी जोड़ें';

  @override
  String get quickAddHint => 'सिर्फ़ आँकड़े, खाना सेव किए बिना।';

  @override
  String get quickAddName => 'क्या था? (वैकल्पिक)';

  @override
  String get logFood => 'जोड़ें';

  @override
  String loggedToast(String meal) {
    return '$meal में जोड़ा गया';
  }

  @override
  String get entryRemoved => 'हटाया गया';

  @override
  String get goalsFromProfile => 'मेरी प्रोफ़ाइल से गणना करें';

  @override
  String get goalsFromProfileHint =>
      'तुम्हारी प्रोफ़ाइल से कैलोरी, और शरीर के हर किलो पर 1.8 ग्रा प्रोटीन व 35 मिली पानी।';

  @override
  String get kcalEaten => 'खाया';

  @override
  String get kcalRemaining => 'बाक़ी';

  @override
  String waterTapHint(String amount) {
    return 'गिलास पर टैप करो: + $amount';
  }

  @override
  String get shakeEmpty => 'अपना शेक चुनने के लिए टैप करो';

  @override
  String shakeTapHint(String name) {
    return 'टैप करो: + $name';
  }

  @override
  String get shakePick => 'तुम्हारा शेक';

  @override
  String get shakePickHint => 'शेकर पर टैप करो और यह एक बार में दर्ज हो जाएगा।';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'C';

  @override
  String get fatLetter => 'F';

  @override
  String get addBurnedLabel => 'जली कैलोरी जोड़ें';

  @override
  String get addBurnedHint =>
      'तुम्हारा लक्ष्य पहले से तुम्हारी सामान्य एक्टिविटी गिनता है। इसे तभी चालू करो जब तुमने ख़ुद को बैठे रहने वाला चुना हो: यह आराम के ऊपर हर वर्कआउट में जली कैलोरी जोड़ता है।';

  @override
  String get amountLabel => 'मात्रा';

  @override
  String amountIn(String unit) {
    return 'मात्रा ($unit)';
  }

  @override
  String get bodyweightLabel => 'शरीर का वज़न';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने कॉपी हुए',
      one: '1 खाना कॉपी हुआ',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'जो पहले दर्ज किया वह वैसा ही रहेगा।';

  @override
  String get fiberLabel => 'फ़ाइबर';

  @override
  String get sugarLabel => 'चीनी';

  @override
  String get sodiumLabel => 'सोडियम';

  @override
  String get foodDatabase => 'खाने का डेटाबेस';

  @override
  String get kcalBurned => 'जली';

  @override
  String get mealOptions => 'भोजन के विकल्प';

  @override
  String get moreNutrients => 'फ़ाइबर, चीनी और सोडियम';

  @override
  String ofGoal(int goal, String unit) {
    return '$goal $unit में से';
  }

  @override
  String per100(String unit) {
    return 'प्रति 100 $unit';
  }

  @override
  String get perServingShort => 'प्रति सर्विंग';

  @override
  String get foodCategory => 'श्रेणी';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नग',
      one: '1 नग',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्लाइस',
      one: '1 स्लाइस',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count स्कूप',
      one: '1 स्कूप',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बड़े चम्मच',
      one: '1 बड़ा चम्मच',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count छोटे चम्मच',
      one: '1 छोटा चम्मच',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कप',
      one: '1 कप',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गिलास',
      one: '1 गिलास',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'हाल के';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने',
      one: '1 खाना',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'नाम बदलें';

  @override
  String get repeatFrom => 'यहाँ से दोहराएँ';

  @override
  String get repeatNone => 'दूसरे दिनों में इस भोजन के लिए अभी कुछ दर्ज नहीं।';

  @override
  String get restDayGoals => 'आराम के दिनों के लिए अलग लक्ष्य';

  @override
  String get trainingDays => 'ट्रेनिंग के दिन';

  @override
  String get restDays => 'आराम के दिन';

  @override
  String get trainingDay => 'ट्रेनिंग का दिन';

  @override
  String get saveAsMeal => 'भोजन के रूप में सेव करें';

  @override
  String get savedMealNameHint => 'जैसे रोज़ का नाश्ता';

  @override
  String get savedMealToast => 'भोजन सेव हुआ';

  @override
  String get savedMeals => 'सेव किए भोजन';

  @override
  String get searchFoodsHint => 'खाना खोजें';

  @override
  String get searchFoodsEmpty =>
      'फ़ोटो के साथ 500 से ज़्यादा खाने खोजो, या अपना जोड़ो।';

  @override
  String searchFoodsNone(String query) {
    return '\"$query\" के लिए कुछ नहीं मिला। इसे अपने खाने के रूप में बनाओ।';
  }

  @override
  String get servingWeight => 'ग्राम';

  @override
  String get weekAverage => 'इस हफ़्ते';

  @override
  String get weekAvgEnergy => 'रोज़ का औसत';

  @override
  String get weekAvgProtein => 'रोज़ का प्रोटीन';

  @override
  String get weekEnergyOnTarget => 'कैलोरी लक्ष्य पर';

  @override
  String get weekProteinOnTarget => 'प्रोटीन लक्ष्य पर';

  @override
  String weekProteinAvg(int grams) {
    return 'रोज़ $grams ग्रा प्रोटीन';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days में से $met दिन लक्ष्य पर';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन दर्ज',
      one: '1 दिन दर्ज',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'अभी कुछ दर्ज नहीं';

  @override
  String get weekOnTargetHint =>
      'लक्ष्य पर: कैलोरी लक्ष्य के 10% के भीतर और कम से कम 90% प्रोटीन।';

  @override
  String get weightGoalLabel => 'लक्ष्य वज़न';

  @override
  String weightGoalTitle(String unit) {
    return 'लक्ष्य वज़न ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'लक्ष्य $weight';
  }

  @override
  String get weightGoalNone => 'लक्ष्य तय करने के लिए दबाकर रखो';

  @override
  String get weightGoalReached => 'लक्ष्य पूरा';

  @override
  String weightToLose(String weight) {
    return '$weight घटाना बाक़ी';
  }

  @override
  String weightToGain(String weight) {
    return '$weight बढ़ाना बाक़ी';
  }

  @override
  String get aminoHis => 'हिस्टिडीन';

  @override
  String get aminoIle => 'आइसोल्यूसीन';

  @override
  String get aminoLeu => 'ल्यूसीन';

  @override
  String get aminoLys => 'लाइसीन';

  @override
  String get aminoSaa => 'मेथियोनीन';

  @override
  String get aminoAaa => 'फ़ेनिलएलानीन';

  @override
  String get aminoThr => 'थ्रियोनीन';

  @override
  String get aminoTrp => 'ट्रिप्टोफ़ैन';

  @override
  String get aminoVal => 'वैलीन';

  @override
  String get animalProtein => 'पशु प्रोटीन';

  @override
  String get proteinQuality => 'प्रोटीन की गुणवत्ता';

  @override
  String get qualityComplete => 'पूरा';

  @override
  String get qualityAlmost => 'लगभग पूरा';

  @override
  String get qualityIncomplete => 'अधूरा';

  @override
  String get qualityNoData => 'अभी डेटा नहीं';

  @override
  String get qualityNoDataHint =>
      'अपने अमीनो एसिड देखने के लिए डेटाबेस से खाना दर्ज करो।';

  @override
  String get qualityAllCovered => 'सभी नौ ज़रूरी अमीनो एसिड पूरे हैं।';

  @override
  String qualityLimiting(String amino) {
    return '$amino कम है। इससे भरपूर खाने के साथ लो।';
  }

  @override
  String qualityCoverage(int pct) {
    return 'तुम्हारे $pct% प्रोटीन पर आधारित: तुम्हारे अपने खानों में अमीनो एसिड का डेटा नहीं है।';
  }

  @override
  String get fatTypes => 'फ़ैट के प्रकार';

  @override
  String get fatSaturated => 'सैचुरेटेड';

  @override
  String get fatMono => 'मोनो';

  @override
  String get fatPoly => 'पॉली';

  @override
  String satLimitLine(String grams, int limit) {
    return 'सैचुरेटेड $grams ग्रा, अधिकतम $limit ग्रा (कैलोरी का 10%)';
  }

  @override
  String get sugarSodium => 'चीनी और सोडियम';

  @override
  String get shakeCard => 'प्रोटीन शेक';

  @override
  String get mealOther => 'भोजन';

  @override
  String get mealAdd => 'भोजन जोड़ें';

  @override
  String get mealAddHint => 'जैसे प्री-वर्कआउट';

  @override
  String get mealsOfDay => 'दिन के भोजन';

  @override
  String get mealsHint =>
      'जितने चाहो बनाओ। किसी को हटाने पर उसमें दर्ज चीज़ें ऊपर वाले में चली जाती हैं।';

  @override
  String get trackersTitle => 'अपने हिसाब से बनाएँ';

  @override
  String get trackersHint => 'सिर्फ़ वही दिखाओ जो ट्रैक करना चाहते हो।';

  @override
  String get trackersDaily => 'रोज़ का सारांश';

  @override
  String get trackersDetail => 'विस्तार से';

  @override
  String get trackersCards => 'कार्ड';

  @override
  String get prepTitle => 'मील प्रेप';

  @override
  String get prepNewShort => 'नया बैच';

  @override
  String get prepNew => 'नया बैच';

  @override
  String get prepEdit => 'बैच बदलें';

  @override
  String get prepHint => 'पूरा बर्तन एक बार दर्ज करो, फिर थोड़ा-थोड़ा खाओ।';

  @override
  String get prepEmpty =>
      'एक बड़ा बैच बनाया? उसे एक बार दर्ज करो और फिर बस बताओ कि बचे हुए में से कितना खाया।';

  @override
  String get prepNameHint => 'जैसे चिकन और चावल';

  @override
  String get prepDefaultName => 'बैच';

  @override
  String get prepIngredients => 'सामग्री';

  @override
  String get prepAddIngredient => 'सामग्री जोड़ें';

  @override
  String get prepCookedWeight => 'पका हुआ वज़न';

  @override
  String prepCookedHint(String grams) {
    return 'सटीक आँकड़ों के लिए पकने के बाद बर्तन तौलो। ख़ाली छोड़ने पर कच्चा कुल ($grams ग्रा) इस्तेमाल होगा।';
  }

  @override
  String get prepNeedWeight =>
      'पका हुआ वज़न जोड़ो: कुछ सामग्रियों के ग्राम नहीं हैं।';

  @override
  String prepLeftOf(String left, String total) {
    return '$total में से $left बचा';
  }

  @override
  String get prepOfWhatsLeft => 'बचे हुए का %';

  @override
  String get prepAll => 'सब';

  @override
  String prepLogAmount(String grams) {
    return '$grams दर्ज करें';
  }

  @override
  String get prepWeighLeft => 'बचा हुआ तौलें';

  @override
  String get prepFinished => 'यह बैच ख़त्म हो गया।';

  @override
  String get approxValues => 'लगभग';

  @override
  String get editValues => 'मान बदलें';

  @override
  String get editValuesHint =>
      'सिर्फ़ यह एंट्री बदलती है। आगे के लिए खाना ठीक करना हो तो मेरा खाना से बदलो।';

  @override
  String get editLibraryHint =>
      'तुम्हारे अपने खाने के रूप में सेव, उसी फ़ोटो के साथ';

  @override
  String per100Line(String energy, String unit) {
    return 'प्रति 100 $unit $energy';
  }

  @override
  String get rawLabel => 'कच्चा';

  @override
  String get cookedLabel => 'पका हुआ';

  @override
  String get rawHint => 'पकाने से पहले का वज़न';

  @override
  String cookedHint(String factor) {
    return 'पकने के बाद का वज़न (कच्चे वज़न का ×$factor)';
  }

  @override
  String get servingsUnit => 'सर्विंग';

  @override
  String logAmount(String energy) {
    return 'दर्ज करें · $energy';
  }

  @override
  String get catFruit => 'फल';

  @override
  String get catVeg => 'सब्ज़ियाँ';

  @override
  String get catMeat => 'मांस';

  @override
  String get catFish => 'मछली';

  @override
  String get catEgg => 'अंडे';

  @override
  String get catDairy => 'डेयरी';

  @override
  String get catGrain => 'अनाज';

  @override
  String get catBakery => 'बेकरी';

  @override
  String get catLegume => 'दालें';

  @override
  String get catNut => 'मेवे';

  @override
  String get catOil => 'तेल';

  @override
  String get catPantry => 'रसोई का सामान';

  @override
  String get catDrink => 'पेय';

  @override
  String get catSauce => 'सॉस';

  @override
  String get catSpice => 'मसाले';

  @override
  String get searchFoodsPrompt => 'तुमने क्या खाया?';

  @override
  String get shelfEmpty =>
      'कोई खाना खोजो या अपने खाने की फ़ोटो लो: जो सबसे ज़्यादा दर्ज करोगे वे यहाँ दिखेंगे।';

  @override
  String get repeatEntry => 'फिर से दर्ज करें';

  @override
  String get notifSuppChannel => 'सप्लीमेंट';

  @override
  String get notifSuppChannelWhy => 'सप्लीमेंट लेने की रोज़ की याद';

  @override
  String get energySplit => 'कैलोरी कहाँ से आती है';

  @override
  String get typicalServing => 'आम सर्विंग';

  @override
  String cookedYieldLine(String factor) {
    return 'कच्चे वज़न का $factor× होता है';
  }

  @override
  String get readyDishes => 'डिश';

  @override
  String weightLastLine(String weight) {
    return 'आख़िरी वज़न $weight';
  }

  @override
  String get proteinAnimalShort => 'पशु';

  @override
  String get proteinPlantShort => 'पौधा';

  @override
  String kcalFromMacros(String value) {
    return 'ये मैक्रोज़ लगभग $value होते हैं';
  }

  @override
  String get useValue => 'इस्तेमाल करें';

  @override
  String get suppRowHint => 'चिह्नित करने के लिए टैप · विवरण के लिए दबाकर रखो';

  @override
  String get suppPhoto => 'फ़ोटो';

  @override
  String get suppDose => 'ख़ुराक';

  @override
  String get suppDoseHint => '5 ग्रा, 2 कैप्सूल…';

  @override
  String get suppRemind => 'याद दिलाएँ';

  @override
  String mealPlanDefault(int n) {
    return 'प्लान $n';
  }

  @override
  String get mealPlansTitle => 'भोजन प्लान';

  @override
  String get mealPlanNew => 'नया प्लान';

  @override
  String fromPlan(String name) {
    return '$name से';
  }

  @override
  String get logPlan => 'दर्ज करें';

  @override
  String get planFromDay => 'यह दिन कॉपी करें';

  @override
  String get planNewHint =>
      'अपने दिन रूटीन की तरह प्लान करो, फिर एक टैप में पूरा भोजन दर्ज करो।';

  @override
  String get planLogDay => 'ख़ाली भोजन दर्ज करें';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n खाने दर्ज हुए',
      one: '1 खाना दर्ज हुआ',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'कोई प्लान नहीं';

  @override
  String get planWeekHint => 'किसी दिन को प्लान देने के लिए उस पर टैप करो।';

  @override
  String get planDuplicate => 'कॉपी बनाएँ';

  @override
  String planDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get planDeleteBody => 'तुम्हारे दर्ज दिन वैसे ही रहेंगे।';

  @override
  String get sectionBeta => 'बीटा';

  @override
  String get nutritionBeta => 'न्यूट्रिशन';

  @override
  String get nutritionBetaHint => 'भोजन, पानी और सप्लीमेंट';

  @override
  String get nutritionAboutTitle => 'न्यूट्रिशन के बारे में';

  @override
  String get nutritionAboutSub => 'यह क्या है, और यह कभी क्या नहीं बनेगा।';

  @override
  String get nutritionAboutWhatTitle => 'तुम्हारी ट्रेनिंग का हिस्सा';

  @override
  String get nutritionAboutWhat =>
      'वर्कआउट के ठीक बगल में भोजन, पानी, प्रोटीन और सप्लीमेंट दर्ज करने का आसान तरीक़ा। GymMane पहले जिम ऐप है: न्यूट्रिशन इसलिए है कि सब एक जगह रहे, किसी डाइट ऐप की जगह लेने के लिए नहीं।';

  @override
  String get nutritionAboutScanTitle => 'स्कैनिंग कभी नहीं';

  @override
  String get nutritionAboutScan =>
      'बारकोड स्कैन करके हर जानकारी अपने-आप भर जाए तो आसान होता। पर उसके लिए इंटरनेट और एक बहुत बड़ा ऑनलाइन फ़ूड डेटाबेस चाहिए, और तुम क्या खाते हो वह किसी और के सर्वर पर पहुँच जाता है। वह डेटा बताता है कि तुम कब खाते हो, क्या खाते हो और अपने शरीर का कैसे ख़याल रखते हो, और इसका इस्तेमाल विज्ञापनों के लिए हो सकता है या बड़ी कंपनियों को दिया जा सकता है। इसीलिए स्कैनर नहीं है, और कभी नहीं होगा।';

  @override
  String get nutritionAboutLocalTitle => 'सब कुछ तुम्हारे फ़ोन पर';

  @override
  String get nutritionAboutLocal =>
      'फ़ोटो के साथ 500 से ज़्यादा खाने ऐप के अंदर ही आते हैं। तुम अपने खाने जोड़ सकते हो, उनकी फ़ोटो बदल सकते हो और मान बदल सकते हो। बाक़ी GymMane की तरह, सब तुम्हारे फ़ोन पर रहता है।';

  @override
  String get nutritionAboutBetaTitle => 'अभी बीटा में';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'अगर कुछ कमी लगे तो GitHub पर सुझाओ। बस स्कैनिंग या बड़ा फ़ूड डेटाबेस नहीं: तुम्हारी प्राइवेसी के अलावा, इससे ऐप बहुत भारी हो जाएगा। न्यूट्रिशन नहीं चाहिए? सेटिंग्स में बंद करो, तुम्हारा डेटा बना रहेगा।';

  @override
  String get nutritionAboutSuggest => 'आइडिया सुझाएँ';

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
  String get nutritionAboutOk => 'ठीक है';

  @override
  String get planShare => 'शेयर करें';

  @override
  String get planImport => 'प्लान इंपोर्ट करें';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n प्लान इंपोर्ट हुए',
      one: '1 प्लान इंपोर्ट हुआ',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'उस फ़ाइल में कोई भोजन प्लान नहीं है।';

  @override
  String get planMoveUp => 'ऊपर ले जाएँ';

  @override
  String get planMoveDown => 'नीचे ले जाएँ';

  @override
  String get cutoutEdit => 'कटआउट सुधारें';

  @override
  String get cutoutEditHint =>
      'मिटाने या वापस लाने के लिए खींचो। किसी हिस्से को पूरा हटाने या वापस लाने के लिए उस पर टैप करो। ज़ूम के लिए पिंच करो।';

  @override
  String get cutoutErase => 'मिटाएँ';

  @override
  String get cutoutRestore => 'वापस लाएँ';

  @override
  String get cutoutReset => 'ऑटोमैटिक पर लौटें';

  @override
  String get cutoutByHand => 'हाथ से काटें';

  @override
  String notifSuppTitleFor(String names) {
    return 'लेने का समय: $names';
  }

  @override
  String get notifSuppTap => 'लेने के बाद GymMane में टिक कर दो।';

  @override
  String get suppNoneToday => 'आज कुछ लेना नहीं है।';

  @override
  String get suppOtherDays => 'दूसरे दिन';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'हर $n दिन',
      one: 'हर दिन',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'हर दिन';

  @override
  String suppFromDate(String date) {
    return '$date से';
  }

  @override
  String suppUntilDate(String date) {
    return '$date तक';
  }

  @override
  String get suppSomeDays => 'कुछ दिन';

  @override
  String get suppEveryShort => 'हर X दिन';

  @override
  String get suppWhen => 'कब';

  @override
  String get suppEveryLead => 'हर';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'दिन');
    return '$_temp0';
  }

  @override
  String get suppStarts => 'शुरू';

  @override
  String get suppEnds => 'ख़त्म';

  @override
  String get suppTomorrow => 'कल';

  @override
  String get suppPickDate => 'तारीख़ चुनें';

  @override
  String get suppNever => 'कभी नहीं';

  @override
  String get suppOneWeek => '1 हफ़्ते में';

  @override
  String get suppOneMonth => '1 महीने में';

  @override
  String get planPickHint => 'इस दिन का प्लान चुनो, या नया बनाओ।';

  @override
  String planSetForDay(String day) {
    return '$day के लिए प्लान तय';
  }

  @override
  String get planSaved => 'प्लान सेव हुआ';

  @override
  String get planDiscardTitle => 'बदलाव छोड़ दें?';

  @override
  String get planDiscardBody => 'जो बदला वह सेव नहीं होगा।';

  @override
  String get planDiscard => 'छोड़ दें';

  @override
  String get planEdit => 'प्लान बदलें';

  @override
  String get planNameHint => 'प्लान का नाम';

  @override
  String get planDaysQuestion => 'कौन-से दिन?';

  @override
  String get planDaysHint =>
      'उन दिनों यह न्यूट्रिशन में दिखेगा ताकि एक टैप में दर्ज कर सको।';

  @override
  String get planDaysNone =>
      'कम से कम एक दिन चुनो, नहीं तो यह कहीं नहीं दिखेगा।';

  @override
  String get planNothingToLog => 'वे भोजन पहले से दर्ज हैं';

  @override
  String get planSave => 'प्लान सेव करें';

  @override
  String get planToday => 'आज का प्लान';

  @override
  String get planLogRest => 'बाक़ी दर्ज करें';

  @override
  String get dishNew => 'अपनी डिश बनाएँ';

  @override
  String get dishNewHint =>
      'सामग्री और मात्रा चुनो, सेव करो और एक टैप में दर्ज करो।';

  @override
  String get dishEdit => 'डिश बदलें';

  @override
  String get dishNameHint => 'जैसे माँ की दाल';

  @override
  String get dishIngredients => 'सामग्री';

  @override
  String get dishEmptyHint =>
      'इसमें जो जाता है उसे उस मात्रा में जोड़ो जितना आमतौर पर खाते हो।';

  @override
  String get dishSave => 'डिश सेव करें';

  @override
  String get dishNeedsName => 'इसका नाम दो';

  @override
  String get dishNeedsItems => 'कम से कम एक सामग्री जोड़ो';

  @override
  String get suppHistory => 'पिछले 14 दिन';

  @override
  String suppTakenOf(int n, int total) {
    return '$total में से $n लिए';
  }

  @override
  String get suppNoReminder => 'कोई याद नहीं';

  @override
  String get suppMarkTaken => 'लिया हुआ चिह्नित करें';

  @override
  String get suppUnmark => 'चिह्न हटाएँ';

  @override
  String get suppEdit => 'बदलें';

  @override
  String get mealMoveTo => 'यहाँ ले जाएँ';

  @override
  String get mealClear => 'भोजन ख़ाली करें';

  @override
  String get mealCleared => 'भोजन ख़ाली हुआ';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाने ले जाए गए',
      one: '1 खाना ले जाया गया',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'पूरा दिन दोहराएँ';

  @override
  String createFoodNamed(String name) {
    return '“$name” बनाएँ';
  }

  @override
  String get entryDay => 'दिन';

  @override
  String get movedToDay => 'ले जाया गया';

  @override
  String get favFoodsHint => 'किसी खाने पर ☆ टैप करो';

  @override
  String get favFoodsEmpty =>
      'किसी भी खाने के स्टार पर टैप करो ताकि वह यहाँ एक टैप की दूरी पर रहे।';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भोजन',
      one: '1 भोजन',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty =>
      'किसी भोजन को उसके ••• मेन्यू से सेव करो, या अपनी डिश बनाओ।';

  @override
  String get sugarLimitLabel => 'चीनी की सीमा';

  @override
  String get sodiumLimitLabel => 'सोडियम की सीमा';

  @override
  String get waterOptions => 'पानी के विकल्प';

  @override
  String get waterNone => 'अभी पानी दर्ज नहीं।';

  @override
  String get waterDailyGoal => 'रोज़ का पानी';

  @override
  String get trackersScreen => 'स्क्रीन';

  @override
  String get vesselMotion => 'हिलता पानी और शेक';

  @override
  String get vesselMotionHint =>
      'स्क्रीन धीमी लगे तो बंद करो: गिलास फिर भी भरते हैं, बस हिलना बंद हो जाता है।';

  @override
  String get planFixedWeek => 'तय हफ़्ता';

  @override
  String get planRotation => 'रोटेशन';

  @override
  String get rotationTitle => 'रोटेशन';

  @override
  String get rotationHint =>
      'अगला वही है जो तुम्हारे पिछले वर्कआउट के बाद आता है, दिन चाहे कोई भी हो।';

  @override
  String get rotationEmpty =>
      'अपने रूटीन उसी क्रम में जोड़ो जिसमें करोगे: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return 'इस राउंड में $total में से $done पूरे';
  }

  @override
  String get rotationNext => 'अगला';

  @override
  String get rotationAdd => 'रूटीन जोड़ें';

  @override
  String get rotationPickHint => 'जिस क्रम में टैप करोगे, उसी क्रम में जाएँगे।';

  @override
  String get rotationSkip => 'अगले पर जाएँ';

  @override
  String get rotationRestart => 'नया राउंड शुरू करें';

  @override
  String get rotationMakeNext => 'इसे अगला बनाएँ';

  @override
  String get rotationRemove => 'रोटेशन से हटाएँ';

  @override
  String rotationPlace(int n, int total) {
    return 'रोटेशन में $total में से $n';
  }

  @override
  String get moveToDay => 'दूसरे दिन ले जाएँ';

  @override
  String get moveToDayHint =>
      'सिर्फ़ इस बार; तुम्हारा साप्ताहिक प्लान वैसा ही रहेगा।';

  @override
  String get movedToast => 'वर्कआउट ले जाया गया';

  @override
  String get backToPlan => 'साप्ताहिक प्लान पर लौटें';

  @override
  String get tomorrow => 'कल';

  @override
  String get untrainedTab => 'बिना ट्रेनिंग';

  @override
  String get untrainedRecent => 'हाल में';

  @override
  String get untrainedLong => 'काफ़ी पहले';

  @override
  String untrainedWaiting(String list) {
    return 'सबसे लंबे इंतज़ार में: $list';
  }

  @override
  String get untrainedAllRecent => 'इस हफ़्ते हर मांसपेशी पर काम हुआ। बढ़िया।';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन पहले',
      one: 'कल ट्रेन किया',
      zero: 'आज ट्रेन किया',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'अभी ट्रेन नहीं किया';

  @override
  String get layoutSetting => 'वर्कआउट लेआउट';

  @override
  String get layoutCards => 'कार्ड';

  @override
  String get layoutList => 'सूची';

  @override
  String get layoutHint =>
      'कार्ड एक बार में एक एक्सरसाइज़ दिखाते हैं। सूची पूरा वर्कआउट एक स्क्रीन पर, सेट दर सेट दिखाती है।';

  @override
  String get layoutRowHint =>
      'एक बार में एक एक्सरसाइज़, या पूरा वर्कआउट सूची में';

  @override
  String get previousCol => 'पिछला';

  @override
  String get usePrevious => 'पिछली बार के आँकड़े इस्तेमाल करें';

  @override
  String get skipShort => 'छोड़ें';

  @override
  String get moveUp => 'ऊपर ले जाएँ';

  @override
  String get moveDown => 'नीचे ले जाएँ';

  @override
  String get widgetNutritionOff =>
      'इस विजेट के लिए सेटिंग्स › बीटा में न्यूट्रिशन चालू करो।';

  @override
  String get widgetNutritionOffHome =>
      'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'अपना शेक चुनो';

  @override
  String get heatRangeSetting => 'एक्टिविटी कैलेंडर';

  @override
  String get heatRangeWeeks => '12 हफ़्ते';

  @override
  String get heatRangeYear => '12 महीने';

  @override
  String get heatRangeHint =>
      '12 महीने पूरा साल दिखाता है। पीछे जाने के लिए बगल में स्वाइप करो, पहले वर्कआउट तक।';

  @override
  String get pdfPlan => 'प्लान PDF में';

  @override
  String get pdfPlanHint =>
      'तुम्हारे हफ़्ते और हर रूटीन वाला साफ़ पेज, प्रिंट या भेजने के लिए तैयार।';

  @override
  String get pdfExport => 'PDF में एक्सपोर्ट करें';

  @override
  String get pdfFooter => 'मुफ़्त, ओपन सोर्स और ऑफ़लाइन';

  @override
  String get shakeTag => 'यह एक शेक है';

  @override
  String get shakeTagHint => 'यह तुम्हारा शेक में दिखता है';

  @override
  String get shakeNone => 'अपने शेक चिह्नित करो और यहाँ सिर्फ़ वही दिखेंगे।';

  @override
  String get shakeMarkLabel => 'शेक के रूप में चिह्नित करें';

  @override
  String get shakeNew => 'नया शेक';

  @override
  String get shakeUntag => 'शेक नहीं';

  @override
  String get pdfKicker => 'ट्रेनिंग प्लान';

  @override
  String get pdfStatDays => 'दिन / हफ़्ता';

  @override
  String get pdfStatMinutes => 'मिनट / वर्कआउट';

  @override
  String pdfMinutes(int n) {
    return '≈ $n मिनट';
  }

  @override
  String get workoutNotesTitle => 'एक्सरसाइज़ नोट्स';

  @override
  String get workoutNoteEvery => 'हर बार';

  @override
  String get workoutNoteNext => 'अगली बार';

  @override
  String get workoutNoteEveryHint =>
      'हर बार यह एक्सरसाइज़ करने पर दिखता है। सीट या पुली की सेटिंग के लिए अच्छा।';

  @override
  String get workoutNoteNextHint =>
      'सिर्फ़ अगली बार दिखता है, फिर चला जाता है।';

  @override
  String workoutNoteFromLast(String date) {
    return 'पिछली बार से · $date';
  }

  @override
  String get workoutNoteHint => 'सीट छेद 2 में, पुली 19 पर…';

  @override
  String get notePinWorkout => 'वर्कआउट के दौरान दिखाएँ';

  @override
  String get assistedSetting => 'असिस्टेड मशीन';

  @override
  String get assistedSettingHint =>
      'वज़न तुम्हारी मदद करता है, तो कम बेहतर: तुम्हारे रिकॉर्ड और सुझाव नीचे जाते हैं।';

  @override
  String get assistedRecordHint => 'सबसे कम मदद';

  @override
  String get trainAgainLabel => 'अभी ट्रेनिंग नहीं हुई? फिर याद दिलाओ';

  @override
  String get trainAgainOff => 'नहीं';

  @override
  String trainAgainAfter(int n) {
    return '+$n घं';
  }

  @override
  String get trainAgainHint =>
      'सिर्फ़ एक बार, और तभी जब उस दिन कोई वर्कआउट दर्ज न हो।';

  @override
  String get notifTrainAgainBody => 'आज ट्रेनिंग के लिए अभी भी समय है।';

  @override
  String nextDeload(int n) {
    return 'हल्का: लगातार $n वर्कआउट हर रेप के बिना';
  }

  @override
  String get historyTitle => 'इतिहास';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वर्कआउट',
      one: '1 वर्कआउट',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'इस महीने कोई वर्कआउट नहीं';

  @override
  String get historyEmptyHint =>
      'दूसरे महीने देखने के लिए बगल में स्वाइप करो या तीर इस्तेमाल करो।';

  @override
  String historyMore(int n) {
    return '+$n और';
  }

  @override
  String get stopwatch => 'स्टॉपवॉच';

  @override
  String get proteinSource => 'प्रोटीन का स्रोत';

  @override
  String get proteinMixedShort => 'मिश्रित';

  @override
  String get kcalActive => 'सक्रिय';

  @override
  String get kcalEstimated => 'अनुमानित';

  @override
  String get kcalYours => 'तुम्हारा मान';

  @override
  String kcalTotalRest(String value) {
    return 'कुल $value, आराम में जली कैलोरी समेत';
  }

  @override
  String get inclineLabel => 'ढलान';

  @override
  String get kcalUseOwn => 'मेरा मान इस्तेमाल करें';

  @override
  String get kcalBackToEstimate => 'अनुमान पर लौटें';

  @override
  String get kcalNeedsData => 'कैलोरी का अनुमान लगाने के लिए दूरी और समय जोड़ो';

  @override
  String get kcalHowEstimated =>
      'दूरी, समय, ढलान और तुम्हारे वज़न से अनुमानित (ACSM फ़ॉर्मूला)।';

  @override
  String get kcalOwnTitle => 'सक्रिय कैलोरी';

  @override
  String get planMine => 'मेरा प्लान';

  @override
  String get planNew => 'नया प्लान';

  @override
  String get planSaveWeek => 'यह हफ़्ता सेव करें';

  @override
  String get planSaveWeekHint =>
      'मौजूदा हफ़्ते को ऐसे प्लान के रूप में रखो जिस पर लौट सको';

  @override
  String get planEmptyWeek => 'ख़ाली हफ़्ता शुरू करें';

  @override
  String get planEmptyWeekHint =>
      'तुम्हारा मौजूदा हफ़्ता प्लान के रूप में सेव रहेगा';

  @override
  String get planName => 'प्लान का नाम';

  @override
  String get planRename => 'नाम बदलें';

  @override
  String get planDelete => 'प्लान हटाएँ';

  @override
  String get plansHint => 'हफ़्ते के बदलाव चुने गए प्लान में सेव होते हैं';

  @override
  String get progression => 'प्रोग्रेशन';

  @override
  String get progManual => 'मैनुअल';

  @override
  String get progManualHint => 'कोई सुझाव नहीं: हर वज़न तुम चुनते हो।';

  @override
  String get progLinear => 'लीनियर';

  @override
  String get progLinearHint => 'हर रेप पूरा करो और वज़न बढ़ जाता है।';

  @override
  String get progDouble => 'डबल प्रोग्रेशन';

  @override
  String get progDoubleHint => 'रेंज के ऊपर तक रेप्स बढ़ाओ, फिर वज़न।';

  @override
  String get progVolume => 'रेप्स, सेट और वज़न';

  @override
  String get progVolumeHint => 'ऊपर तक रेप्स, फिर एक और सेट, फिर ज़्यादा वज़न।';

  @override
  String get progAmrap => 'आख़िरी सेट पूरी ताक़त से';

  @override
  String get progAmrapHint =>
      'आख़िरी सेट: जितने हो सकें उतने रेप्स। लक्ष्य से दोगुने हुए तो दो बार बढ़ेगा।';

  @override
  String get progStep => 'वज़न की छलाँग';

  @override
  String get progRange => 'रेप रेंज';

  @override
  String get progSets => 'सेट';

  @override
  String get progDeload => 'इसके बाद हल्का';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n चूक',
      one: '1 चूक',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'इतना हल्का करें';

  @override
  String get progApply => 'अगला वर्कआउट भरें';

  @override
  String get progApplyHint =>
      'बंद होने पर यह सिर्फ़ सुझाव के रूप में दिखता है।';

  @override
  String get nextMoreReps => 'वही वज़न, एक रेप और';

  @override
  String get nextAddSet => 'एक सेट और';

  @override
  String get nextAmrap => 'आख़िरी सेट: जितने हो सकें';

  @override
  String fillDay(String amount) {
    return 'अपना दिन पूरा करो · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return 'तुम्हारे पास $kcal बचेंगी';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'तुम्हारे पास $kcal और $grams ग्रा प्रोटीन बचेगा';
  }

  @override
  String leftAfterOver(String kcal) {
    return 'लक्ष्य से $kcal ज़्यादा';
  }

  @override
  String perDayUnit(String unit) {
    return 'रोज़ $unit';
  }

  @override
  String get byZone => 'हिस्से के हिसाब से';

  @override
  String get importAlreadyHave =>
      'ये रूटीन पहले से तुम्हारे पास हैं। इन्हें कॉपी के रूप में फिर से जोड़ सकते हो।';

  @override
  String get importAsCopy => 'कॉपी के रूप में जोड़ें';

  @override
  String get routineExerciseNote => 'रूटीन नोट';

  @override
  String get importRoutineNotes => 'रूटीन के छूटे हुए नोट जोड़ें';

  @override
  String get routineNotesAdded => 'रूटीन नोट जोड़ दिए गए';

  @override
  String get importOwned => 'पहले से तुम्हारा';

  @override
  String get setDuplicated => 'सेट की कॉपी बनी';

  @override
  String get setTypeCluster => 'क्लस्टर';

  @override
  String get setTypeClusterInfo =>
      'एक सेट छोटे-छोटे हिस्सों में, बीच में 15–30 सेकंड। कुल रेप्स दर्ज करो।';

  @override
  String timesBodyweight(String value) {
    return 'तुम्हारे वज़न का $value×';
  }

  @override
  String get archiveRoutine => 'रूटीन आर्काइव करें';

  @override
  String get routineArchived => 'रूटीन आर्काइव हुआ';

  @override
  String get archivedRoutines => 'आर्काइव';

  @override
  String get autoBackup => 'ऑटो बैकअप';

  @override
  String get autoBackupHint =>
      'तुम्हारे सारे डेटा वाली एक ZIP तुम्हारे चुने फ़ोल्डर में सेव करता है। फ़ोन के बाहर कॉपी रखने के लिए Nextcloud, Syncthing या कोई भी सिंक ऐप उस फ़ोल्डर पर लगाओ।';

  @override
  String get autoBackupFolder => 'फ़ोल्डर चुनें';

  @override
  String get autoBackupNoFolder => 'अभी कोई फ़ोल्डर नहीं';

  @override
  String get autoBackupOff => 'बंद';

  @override
  String get autoBackupWorkout => 'हर वर्कआउट के बाद';

  @override
  String get autoBackupDaily => 'दिन में एक बार';

  @override
  String get autoBackupWeekly => 'हफ़्ते में एक बार';

  @override
  String get autoBackupOnLeave => 'ऐप से बाहर जाने पर';

  @override
  String get autoBackupKeep => 'रखी जाने वाली कॉपी';

  @override
  String get autoBackupNow => 'अभी बैकअप लें';

  @override
  String autoBackupLast(String when) {
    return 'आख़िरी बैकअप $when';
  }

  @override
  String get autoBackupNever => 'अभी कोई बैकअप नहीं';

  @override
  String get autoBackupLost =>
      'आख़िरी बैकअप सेव नहीं हो सका। फ़ोल्डर फिर से चुनो।';

  @override
  String get autoBackupSaved => 'बैकअप सेव हुआ';

  @override
  String get prepPortions => 'हिस्से';

  @override
  String get rotationAddRest => 'आराम का दिन जोड़ें';

  @override
  String get rotationRestHint => 'अगले दिन अपने-आप आगे बढ़ता है';

  @override
  String get rotationRestToday => 'आज';

  @override
  String get rotationSkipRest => 'यह आराम का दिन छोड़ें';

  @override
  String rotationRestUpNext(String name) {
    return 'अगला: $name';
  }

  @override
  String get trainAnyway => 'फिर भी ट्रेनिंग करें';

  @override
  String get healthTitle => 'सेहत';

  @override
  String get healthSetting => 'सेहत का डेटा';

  @override
  String get healthSettingHint => 'प्रगति में Health Connect का डेटा';

  @override
  String get healthPickTitle => 'सेहत का डेटा';

  @override
  String get healthPickHint =>
      'चुनो Health Connect से क्या लाना है। Android हर एक के लिए एक बार पूछता है। यह सिर्फ़ पढ़ा जाता है, और कभी फ़ोन से बाहर नहीं जाता।';

  @override
  String get healthGroupHeart => 'दिल';

  @override
  String get healthGroupVitals => 'वाइटल्स';

  @override
  String get healthGroupActivity => 'एक्टिविटी';

  @override
  String get healthRestingHr => 'आराम की धड़कन';

  @override
  String get healthHeartRate => 'औसत धड़कन';

  @override
  String get healthHrv => 'धड़कन में बदलाव (HRV)';

  @override
  String get healthSpo2 => 'ख़ून में ऑक्सीजन';

  @override
  String get healthRespiration => 'साँस की दर';

  @override
  String get healthBloodPressure => 'ब्लड प्रेशर';

  @override
  String get healthTemperature => 'शरीर का तापमान';

  @override
  String get healthSleep => 'नींद';

  @override
  String get healthDistance => 'दूरी';

  @override
  String get healthFloors => 'चढ़ी मंज़िलें';

  @override
  String get healthElevation => 'चढ़ी ऊँचाई';

  @override
  String get healthActiveKcal => 'सक्रिय कैलोरी';

  @override
  String get healthNoData => 'अभी डेटा नहीं';

  @override
  String get healthReadFailed => 'पढ़ा नहीं जा सका';

  @override
  String get healthAllow => 'अनुमति के लिए टैप करो';

  @override
  String get healthLast7 => 'पिछले 7 दिन';

  @override
  String get healthAvg30 => '30 दिन का औसत';

  @override
  String get healthLow => 'सबसे कम';

  @override
  String get healthHigh => 'सबसे ज़्यादा';

  @override
  String get healthFrom => 'Health Connect से · पिछले 30 दिन';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => 'साँस/मिनट';

  @override
  String get weekTab => 'हफ़्ता';

  @override
  String get muscleSetsList => 'हर मांसपेशी के सेट';

  @override
  String get fatTrans => 'ट्रांस';

  @override
  String get fatTypesHint =>
      'वैकल्पिक। जो लेबल पर न लिखा हो उसे ख़ाली छोड़ दो।';

  @override
  String get sessionPhotos => 'वर्कआउट की फ़ोटो';

  @override
  String get sessionPhotosAdd => 'फ़ोटो जोड़ें';

  @override
  String get sessionPhotosHint => 'ये तुम्हारी फ़ोटो में भी रखी जाती हैं।';

  @override
  String get ladderTitle => 'प्रोग्रेशन';

  @override
  String get ladderHint =>
      'क़दमों को सबसे आसान से सबसे कठिन क्रम में रखो। जब लगातार दो सेशन में 8 के 3 सेट करोगे (धीमे वालों में 5), GymMane अगला क़दम सुझाएगा।';

  @override
  String get ladderBuiltIn =>
      'ऐप के प्रोग्रेशन से शुरू होता है। क़दम जोड़ो, हटाओ या क्रम बदलो और यह इस रूटीन का अपना बन जाता है।';

  @override
  String get ladderNone => 'अभी कोई नहीं। बनाने के लिए टैप करो।';

  @override
  String ladderStep(int n, int total) {
    return 'क़दम $n / $total';
  }

  @override
  String get ladderAdd => 'क़दम जोड़ें';

  @override
  String get ladderInRoutine => 'रूटीन में';

  @override
  String get ladderClear => 'ऐप का प्रोग्रेशन इस्तेमाल करें';

  @override
  String get ladderPick => 'क़दम चुनें';

  @override
  String get periodWeek => 'इस हफ़्ते';

  @override
  String get periodMonth => 'इस महीने';

  @override
  String get periodYear => 'इस साल';

  @override
  String get periodAll => 'अब तक';

  @override
  String get settingsSearch => 'सेटिंग्स खोजें';

  @override
  String get settingsNoResults => 'इस नाम की कोई सेटिंग नहीं';

  @override
  String get settingsGroupApp => 'तुम्हारा ऐप';

  @override
  String get settingsGroupHome => 'होम और अतिरिक्त';

  @override
  String get settingsGroupData => 'डेटा और मदद';

  @override
  String get healthAllowAll => 'सब चालू करें';

  @override
  String get healthSeeAll => 'सब देखें';

  @override
  String get healthPinTitle => 'कार्ड पर';

  @override
  String get healthPinHint => 'प्रगति कार्ड के लिए 3 तक चुनो।';

  @override
  String get blurSetting => 'ब्लर इफ़ेक्ट';

  @override
  String get blurSettingHint => 'फ़ोन धीमा लगे तो बंद करो';

  @override
  String get lowEndTitle => 'तुम्हारे फ़ोन में मेमोरी कम है';

  @override
  String get lowEndBody =>
      'ब्लर बंद करने से इस पर सब कुछ ज़्यादा स्मूद चलता है। इसे सेटिंग्स → सामान्य में वापस ला सकते हो।';

  @override
  String get lowEndOff => 'ब्लर बंद करें';

  @override
  String get lowEndKeep => 'रहने दें';

  @override
  String get momentsThisMonth => 'इस महीने';

  @override
  String get momentsDays => 'फ़ोटो वाले दिन';

  @override
  String get awardsPick => 'अपनी प्रोफ़ाइल के लिए चुनो';

  @override
  String get awardsPickHint => 'जिन्हें प्रोफ़ाइल पर चाहते हो उन पर टैप करो';

  @override
  String get gymPassPicture => 'कोड की तस्वीर सेव करें';

  @override
  String get gymPassPictureHint =>
      'उन कोड के लिए जिन्हें ऐप नहीं पढ़ पाता: यह तुम्हारी फ़ोटो पूरी ब्राइटनेस पर दिखाता है';

  @override
  String get gymPassPictureFormat => 'फ़ोटो';

  @override
  String get gymPassUsePicture => 'फ़ोटो सेव करें';

  @override
  String get gymPassChangePicture => 'फ़ोटो बदलें';

  @override
  String get cropTitle => 'कोड क्रॉप करें';

  @override
  String get cropHint => 'कोनों को खींचो ताकि अंदर सिर्फ़ कोड रहे';

  @override
  String get rotatePhoto => 'घुमाएँ';

  @override
  String get cardioNoSets =>
      'कार्डियो हर मांसपेशी के साप्ताहिक सेट में नहीं जुड़ता';

  @override
  String get countsAsWater => 'पानी में गिना जाता है';

  @override
  String get countsAsWaterHint =>
      'पानी से बने शेक के लिए: इसे दर्ज करने से तुम्हारा पानी भी बढ़ता है';

  @override
  String get waterPerServing => 'प्रति सर्विंग पानी';

  @override
  String get estOneRm => 'अनु. 1RM';

  @override
  String get newInWorkout => 'इस वर्कआउट में नया';

  @override
  String newInWorkoutHint(String routine) {
    return 'अभी किए सेट के साथ इसे $routine में जोड़ो। बाक़ी रूटीन वैसा ही रहेगा।';
  }

  @override
  String get addedToRoutine => 'जोड़ा गया';

  @override
  String get addShort => 'जोड़ें';

  @override
  String get allTimeLifted => 'उठाया';

  @override
  String get pctBodyweight => '% शरीर का वज़न';

  @override
  String get ofBodyweight => 'तुम्हारे वज़न का';

  @override
  String get recoveryStateMid => 'रिकवर हो रही है';

  @override
  String get recoveryStateReady => 'तैयार';

  @override
  String recoveringIn(String time) {
    return '$time में रिकवर';
  }

  @override
  String readyIn(String time) {
    return '$time में तैयार';
  }

  @override
  String get recoveryReadyNow => 'फिर से ट्रेनिंग के लिए तैयार';

  @override
  String get restAfterThisSet => 'इस सेट के बाद आराम';

  @override
  String restUsual(String time) {
    return 'आमतौर पर: $time';
  }

  @override
  String get restJustToday => 'सिर्फ़ इस सेट के लिए, आज';

  @override
  String get restUseUsual => 'सामान्य आराम पर लौटें';

  @override
  String get restChange => 'बदलें';

  @override
  String get noRestTimer => 'टाइमर नहीं';

  @override
  String get sessionMuscles => 'इस वर्कआउट की मांसपेशियाँ';

  @override
  String get sessionMusclesHint =>
      'हल्की यानी अभी बाक़ी, चमकीली यानी हो गई। हर मांसपेशी के सेट, सहायक वाली आधी गिनी जाती हैं।';

  @override
  String get miniBodySetting => 'रूटीन पर छोटा बॉडी मैप';

  @override
  String get miniBodySettingHint => 'हर रूटीन किन मांसपेशियों पर काम करता है';

  @override
  String get balanceTitle => 'ताक़त का संतुलन';

  @override
  String get balanceWhy => 'यह कैसे काम करता है';

  @override
  String get balanceGood => 'तुम्हारे मुख्य लिफ़्ट संतुलन में हैं';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift पीछे है: बराबर होने के लिए लगभग $gap';
  }

  @override
  String get balanceHint =>
      'पिछले 4 महीनों के अनुमानित 1RM की तुलना क्लासिक अनुपात से करता है: स्क्वाट 100%, डेडलिफ़्ट 120%, बेंच 75%, रो 52%, ओवरहेड प्रेस 45%। जो लिफ़्ट बाक़ियों से बहुत नीचे हो, वह आमतौर पर कमज़ोर कड़ी होती है जिस पर और काम चाहिए।';

  @override
  String get balanceEven => 'संतुलन में';

  @override
  String get balanceBehindShort => 'पीछे';

  @override
  String get balanceAheadShort => 'आगे';

  @override
  String get holdProgress => 'समय से प्रगति';

  @override
  String get holdProgressHint => 'हर सेट होल्ड करने पर सेकंड जोड़ता है';

  @override
  String holdProgressOn(int s) {
    return 'हर सेट होल्ड करने पर हर बार +$s सेकंड';
  }

  @override
  String get paceTitle => 'साप्ताहिक रफ़्तार';

  @override
  String get paceOn => 'रफ़्तार सही';

  @override
  String get paceTooFast => 'तुम्हारी तय रेंज से तेज़';

  @override
  String get paceTooSlow => 'तुम्हारी तय रेंज से धीमी';

  @override
  String get paceWrongWay => 'उल्टी दिशा में';

  @override
  String get paceDrifting => 'बनाए रखने की सीमा से ज़्यादा बदल रहा है';

  @override
  String get paceSetAim => 'अपना लक्ष्य तय करने के लिए टैप करो';

  @override
  String get paceBasis =>
      'पिछले 3 हफ़्तों के वज़न का रुझान, ताकि एक नमकीन डिनर इसे धोखा न दे सके।';

  @override
  String get paceAimTitle => 'तुम्हारा लक्ष्य क्या है?';

  @override
  String get paceAimHint =>
      'कार्ड बताता है कि तुम्हारी साप्ताहिक रफ़्तार उससे मेल खाती है या नहीं';

  @override
  String get paceLose => 'घटाना';

  @override
  String get paceHold => 'बनाए रखना';

  @override
  String get paceGain => 'बढ़ाना';

  @override
  String get paceAuto => 'ऑटोमैटिक';

  @override
  String get paceLoseRange => 'हफ़्ते में वज़न का 0.5 से 1%';

  @override
  String get paceHoldRange => 'हफ़्ते में 0.25% के भीतर';

  @override
  String get paceGainRange => 'हफ़्ते में वज़न का 0.25 से 0.5%';

  @override
  String get paceAutoHint => 'तुम्हारे लक्ष्य वज़न से';

  @override
  String get weekShort => 'हफ़्ता';

  @override
  String get weightStack => 'वेट स्टैक';

  @override
  String get weightStackHint =>
      'इस मशीन में सच में मौजूद वज़न। + और − बटन, प्रोग्रेशन और डीलोड सिर्फ़ इन्हीं पर आते हैं।';

  @override
  String get weightStackOff => 'बंद: सामान्य वज़न के क़दम';

  @override
  String get stackFrom => 'से';

  @override
  String get stackTo => 'तक';

  @override
  String get stackEvery => 'हर';

  @override
  String get stackFill => 'स्टैक भरें';

  @override
  String get stackTapToFix =>
      'कोई अजीब वज़न ठीक करने या हटाने के लिए उस पर टैप करो।';

  @override
  String get stackAddWeight => 'वज़न जोड़ें';

  @override
  String get stackEditWeight => 'पिन पर वज़न';

  @override
  String get stackClear => 'स्टैक हटाएँ';

  @override
  String stackCount(int n) {
    return '$n वज़न';
  }

  @override
  String get healthLinksTitle => 'तुम्हारे वर्कआउट के साथ';

  @override
  String get healthLinkHeart => 'घड़ी से धड़कन';

  @override
  String get healthLinkHeartHint =>
      'हर वर्कआउट की औसत और सबसे ऊँची धड़कन, जिस भी घड़ी ने रिकॉर्ड की';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'दूसरे ऐप्स से वज़न';

  @override
  String get healthLinkWeightHint =>
      'पिछले 30 दिनों के तुम्हारे स्केल के वज़न। तुम्हारा टाइप किया हुआ कभी नहीं बदलता।';

  @override
  String get healthLinkDenied => 'Health Connect ने अनुमति नहीं दी';

  @override
  String get healthOpenSettings => 'खोलें';

  @override
  String hrMaxShort(int bpm) {
    return 'अधिकतम $bpm';
  }

  @override
  String get setNote => 'इस सेट का नोट';

  @override
  String get setNoteHint => 'ग्रिप, दर्द, कोई काम की टिप…';

  @override
  String setNoteLast(String note) {
    return 'पिछली बार: $note';
  }

  @override
  String get lastTimeNotes => 'पिछली बार';

  @override
  String setNoteLine(int n, String note) {
    return 'सेट $n · $note';
  }

  @override
  String get newMeasure => 'नया माप';

  @override
  String get newMeasureHint =>
      'जो भी ट्रैक करना हो: कलाई, आराम की नब्ज़, शरीर का पानी…';

  @override
  String get measureKindLength => 'लंबाई';

  @override
  String get measureKindLengthHint => 'सेमी या इंच में, बाक़ियों की तरह';

  @override
  String get measureKindOther => 'अन्य';

  @override
  String get measureKindOtherHint => 'अपनी इकाई के साथ';

  @override
  String get measureUnit => 'इकाई';

  @override
  String get measureUnitHint => 'मिमी, bpm, किलो…';

  @override
  String get measureNameHint => 'कलाई, आराम की नब्ज़…';

  @override
  String get measureRename => 'नाम बदलें';

  @override
  String measureDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get measureDeleteBody => 'इसके लिए दर्ज हर मान भी हट जाएगा।';

  @override
  String get measureDelete => 'यह माप हटाएँ';

  @override
  String get measureEvery => 'मापने की याद दिलाएँ';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन में',
      one: 'कल',
      zero: 'आज',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'मापने का समय';

  @override
  String get notifMeasureChannel => 'शरीर के माप';

  @override
  String get notifMeasureChannelWhy =>
      'फिर से मापने का समय होने पर याद दिलाता है।';

  @override
  String get notifMeasureTitle => 'मापने का समय';

  @override
  String notifMeasureBody(int n) {
    return 'पिछली बार से $n दिन। वही जगह, दिन का वही समय।';
  }

  @override
  String get healthLinkWrite => 'अपने वर्कआउट सेव करें';

  @override
  String get healthLinkWriteHint =>
      'हर पूरा वर्कआउट अपने समय और प्रकार के साथ Health Connect में जाता है, ताकि दूसरे ऐप भी उसे गिनें। पिछले 30 दिन भी भेजता है।';

  @override
  String get healthWorkoutTitle => 'वर्कआउट';

  @override
  String get circuits => 'समय वाले सर्किट';

  @override
  String get circuitsHint => 'घड़ी के हिसाब से काम और आराम, राउंड दर राउंड';

  @override
  String get newCircuit => 'नया सर्किट';

  @override
  String get editCircuit => 'सर्किट बदलें';

  @override
  String get circuitDefaultName => 'सर्किट';

  @override
  String get circuitNameHint => 'नाम, जैसे कोर फ़िनिशर';

  @override
  String get circuitRounds => 'राउंड';

  @override
  String get circuitRoundRest => 'राउंड के बीच आराम';

  @override
  String get circuitWork => 'काम';

  @override
  String get circuitRest => 'आराम';

  @override
  String get circuitAdd => 'एक्सरसाइज़ जोड़ें';

  @override
  String get circuitEmpty =>
      'एक्सरसाइज़ उसी क्रम में जोड़ो जिसमें करोगे। एक को दो बार रख सकते हो, जैसे हर तरफ़ के लिए साइड प्लैंक।';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps एक्सरसाइज़',
      one: '1 एक्सरसाइज़',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds राउंड',
      one: '1 राउंड',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'शुरू करें';

  @override
  String get circuitGetReady => 'तैयार हो जाओ';

  @override
  String circuitRoundOf(int n, int total) {
    return 'राउंड $n / $total';
  }

  @override
  String circuitNext(String name) {
    return 'अगला: $name';
  }

  @override
  String get circuitFinishLine => 'बस यह आख़िरी, फिर ख़त्म';

  @override
  String get circuitDone => 'सर्किट पूरा';

  @override
  String circuitDoneBody(String time) {
    return '$time · इतिहास में सेव';
  }

  @override
  String get circuitStopTitle => 'सर्किट रोकें?';

  @override
  String get circuitStopBody => 'अब तक जो किया वह इतिहास में सेव हो जाएगा।';

  @override
  String get circuitStop => 'रोकें';

  @override
  String get circuitKeepGoing => 'जारी रखें';

  @override
  String circuitDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get circuitDeleteBody => 'इससे किए गए वर्कआउट इतिहास में बने रहेंगे।';

  @override
  String get circuitPickExercise => 'एक्सरसाइज़ चुनें';

  @override
  String get circuitNoSteps => 'कम से कम एक एक्सरसाइज़ जोड़ो';

  @override
  String get circuitPrevious => 'पिछला';

  @override
  String get circuitUpNext => 'अगला';

  @override
  String get foodGroupNew => 'नई श्रेणी';

  @override
  String get foodGroupHint => 'रेडी मील, फ़्रोज़न…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n खाने',
      one: '1 खाना',
      zero: 'अभी कोई खाना नहीं',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get foodGroupDeleteBody =>
      'तुम्हारे खाने बने रहेंगे, बस इस श्रेणी के बिना।';

  @override
  String onbHello(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String get onbPlaceHero => 'एक्सरसाइज़ जो तुम कर सकते हो';

  @override
  String get settingsRests => 'आराम';

  @override
  String get settingsDuring => 'ट्रेनिंग के दौरान';

  @override
  String get settingsLook => 'कैसा दिखता है';

  @override
  String get importCardTitle => 'अपने वर्कआउट यहाँ लाओ';

  @override
  String get importCardBody => 'Hevy, Strong, FitNotes और दूसरों से';

  @override
  String get checkInTitle => 'आज कैसा महसूस हुआ?';

  @override
  String get checkInSleep => 'नींद';

  @override
  String get checkInEnergy => 'ऊर्जा';

  @override
  String get checkInSkip => 'वैकल्पिक';

  @override
  String get checkInLevel1 => 'बहुत बुरा';

  @override
  String get checkInLevel2 => 'ख़राब';

  @override
  String get checkInLevel3 => 'ठीक-ठाक';

  @override
  String get checkInLevel4 => 'अच्छा';

  @override
  String get checkInLevel5 => 'बहुत बढ़िया';

  @override
  String get checkInSetting => 'नींद और ऊर्जा';

  @override
  String get checkInSettingHint => 'वर्कआउट ख़त्म करने पर पूछता है';

  @override
  String get readinessTitle => 'नींद और ऊर्जा';

  @override
  String get readinessWaiting => 'अपने वर्कआउट को रेट करते रहो';

  @override
  String get readinessWaitingHint =>
      'कुछ अच्छे और बुरे दिनों के बाद दिखेगा कि ये तुम्हारे लिफ़्ट को कैसे बदलते हैं।';

  @override
  String readinessSleepLess(int n) {
    return 'कम नींद वाले दिनों में तुम $n% कम उठाते हो';
  }

  @override
  String readinessSleepMore(int n) {
    return 'मज़ेदार: कम नींद वाले दिनों में तुम $n% ज़्यादा उठाते हो';
  }

  @override
  String get readinessSleepNone =>
      'नींद से तुम्हारे लिफ़्ट में मुश्किल से फ़र्क़ पड़ता है';

  @override
  String readinessEnergyLess(int n) {
    return 'कम ऊर्जा वाले दिनों में तुम $n% कम उठाते हो';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'कम ऊर्जा वाले दिनों में भी तुम $n% ज़्यादा उठाते हो';
  }

  @override
  String get readinessEnergyNone =>
      'ऊर्जा से तुम्हारे लिफ़्ट में मुश्किल से फ़र्क़ पड़ता है';

  @override
  String get readinessHint =>
      'हर अनुमानित 1RM की तुलना पिछले 90 दिनों के तुम्हारे सबसे अच्छे से करता है।';

  @override
  String get readinessLast30 => 'पिछले 30 दिनों का औसत';

  @override
  String get kindSport => 'खेल';

  @override
  String get clearWorkouts => 'सिर्फ़ वर्कआउट हटाएँ';

  @override
  String get clearWorkoutsNone => 'हटाने को कोई वर्कआउट नहीं';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वर्कआउट हटाएँ?',
      one: '1 वर्कआउट हटाएँ?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'तुम्हारा इतिहास, रिकॉर्ड और मेडल चले जाएँगे। रूटीन, एक्सरसाइज़, फ़ोटो, माप, न्यूट्रिशन और सेटिंग्स बनी रहेंगी। अगर वापस चाहिए हो सकते हैं तो पहले बैकअप एक्सपोर्ट करो।';

  @override
  String get clearWorkoutsConfirm => 'वर्कआउट हटाएँ';

  @override
  String get clearWorkoutsDone => 'वर्कआउट हटाए गए';

  @override
  String get reportTitle => 'रिपोर्ट';

  @override
  String get reportHint => 'तारीख़ें चुनो और PDF या CSV के रूप में शेयर करो';

  @override
  String get reportCustom => 'अन्य';

  @override
  String get reportPickRange => 'तारीख़ें चुनें';

  @override
  String get reportEmpty => 'इन तारीख़ों के बीच कुछ दर्ज नहीं।';

  @override
  String get reportKicker => 'ट्रेनिंग रिपोर्ट';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'वर्कआउट';

  @override
  String get reportPerWeek => 'प्रति हफ़्ता';

  @override
  String get reportHours => 'घंटे';

  @override
  String get reportVsPrev =>
      'प्रतिशत की तुलना ठीक पहले के उतने ही दिनों से होती है।';

  @override
  String get reportRecords => 'नए रिकॉर्ड';

  @override
  String get reportLifts => 'एक्सरसाइज़';

  @override
  String get reportSessionsCol => 'दिन';

  @override
  String get reportBestCol => 'बेस्ट 1RM';

  @override
  String get reportChangeCol => 'बदलाव';

  @override
  String get reportBestHint =>
      'बेस्ट 1RM तुम्हारे सेट से अनुमानित है। बदलाव इस रिपोर्ट में एक्सरसाइज़ के पहले और आख़िरी दिन की तुलना करता है।';

  @override
  String get reportMuscles => 'हर मांसपेशी के सेट';

  @override
  String get reportBody => 'शरीर और रिकवरी';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'न्यूट्रिशन · $n दिनों का औसत',
      one: 'न्यूट्रिशन · 1 दिन का औसत',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n नए रिकॉर्ड',
      one: '1 नया रिकॉर्ड',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n एक्सरसाइज़',
      one: '1 एक्सरसाइज़',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return 'रोज़ $kcal और $protein ग्रा प्रोटीन · $days दिन दर्ज';
  }

  @override
  String get reportShareCsv => 'CSV एक्सपोर्ट करें';

  @override
  String get reportChooseCsv => 'चुनें कि कौन-सी CSV फ़ाइलें शेयर करनी हैं।';

  @override
  String get reportWeighIns => 'वज़न की एंट्री';

  @override
  String get reportSessionDetails => 'सेशन का विवरण';

  @override
  String get reportShareCsvBoth => 'CSV एक्सपोर्ट करें (वर्कआउट और न्यूट्रिशन)';

  @override
  String fastMinutes(int n) {
    return '$n मिनट';
  }

  @override
  String fastHours(int n) {
    return '$n घं';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h घं $m मिनट';
  }

  @override
  String get fastTracker => 'इंटरमिटेंट फ़ास्टिंग';

  @override
  String fastTitle(int fast, int eat) {
    return 'फ़ास्टिंग $fast:$eat';
  }

  @override
  String get fastOptions => 'फ़ास्टिंग के विकल्प';

  @override
  String get fastWindowOpen => 'खाने का समय खुला है';

  @override
  String get fastLeft => 'बाक़ी';

  @override
  String get fastDoneLabel => 'लक्ष्य पूरा';

  @override
  String get fastIdle => 'आख़िरी भोजन के बाद शुरू करो';

  @override
  String fastLast(String time) {
    return 'पिछली फ़ास्टिंग: $time';
  }

  @override
  String fastStreak(int n) {
    return 'लगातार $n';
  }

  @override
  String fastReached(String time) {
    return 'लक्ष्य से $time ज़्यादा';
  }

  @override
  String fastEndsAt(String time) {
    return '$time पर ख़त्म';
  }

  @override
  String fastSince(String time) {
    return '$time से';
  }

  @override
  String get fastStartedAt => 'फ़ास्टिंग कब शुरू की?';

  @override
  String get fastStart => 'फ़ास्टिंग शुरू करें';

  @override
  String fastFromMeal(String time) {
    return '$time से';
  }

  @override
  String get fastEnd => 'फ़ास्टिंग ख़त्म करें';

  @override
  String get fastCancel => 'यह फ़ास्टिंग रद्द करें';

  @override
  String get fastPlan => 'फ़ास्टिंग प्लान';

  @override
  String get fastPlanHint => 'फ़ास्टिंग के घंटे : खाने के घंटे';

  @override
  String get fastThisWeek => 'पिछले 7 दिन';

  @override
  String get fastCount => 'फ़ास्टिंग';

  @override
  String get fastReachedCount => 'पूरी';

  @override
  String get fastAverage => 'औसत';

  @override
  String get fastHistory => 'हाल की फ़ास्टिंग';

  @override
  String get notifFastLiveChannel => 'फ़ास्टिंग जारी';

  @override
  String get notifFastLiveChannelWhy =>
      'फ़ास्टिंग के दौरान एक शांत उल्टी गिनती।';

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
  String get notifFastChannel => 'फ़ास्टिंग';

  @override
  String get notifFastChannelWhy => 'फ़ास्टिंग पूरी होने पर बताता है।';

  @override
  String get notifFastLiveTitle => 'फ़ास्टिंग';

  @override
  String notifFastLiveBody(String time) {
    return 'खाने का समय $time पर खुलेगा';
  }

  @override
  String get notifFastDoneTitle => 'फ़ास्टिंग पूरी';

  @override
  String notifFastDoneBody(int n) {
    return '$n घंटे। खाने का समय खुला है।';
  }

  @override
  String get newExerciseHint =>
      'सिर्फ़ नाम ज़रूरी है। बाक़ी मदद करता है, पर बाद में जोड़ सकते हो।';

  @override
  String get supportThanksTitle => 'यहाँ होने के लिए शुक्रिया 🤍';

  @override
  String get supportThanksBody =>
      'GymMane मुफ़्त है और हमेशा रहेगा, बिना विज्ञापन और बिना कुछ छुपाए।\n\nअगर यह तुम्हारी ट्रेनिंग में मदद करता है, तो मुझे एक कॉफ़ी पिलाना मेरा दिन बना देगा ☕\nऔर अगर नहीं कर सकते, तो कोई बात नहीं: GitHub पर एक स्टार भी बहुत है ⭐';

  @override
  String get perfSetting => 'परफ़ॉर्मेंस';

  @override
  String get perfSheetHint =>
      'GymMane तुम्हारे फ़ोन का कितना इस्तेमाल करे। नीचे हर हिस्सा बदल सकते हो।';

  @override
  String get perfLite => 'सेवर';

  @override
  String get perfLiteHint =>
      'ब्लर नहीं और शांत मोशन। उन फ़ोन के लिए जो मुश्किल से चलते हैं।';

  @override
  String get perfBalanced => 'संतुलित';

  @override
  String get perfBalancedHint => 'बैटरी ख़त्म किए बिना ब्लर और एनिमेशन।';

  @override
  String get perfMax => 'अधिकतम';

  @override
  String perfMaxHint(int hz) {
    return 'बारीक ब्लर और $hz Hz स्क्रीन। हाई-एंड फ़ोन के लिए।';
  }

  @override
  String get perfMaxHintNoHz => 'हर जगह बारीक ब्लर। हाई-एंड फ़ोन के लिए।';

  @override
  String get perfCustom => 'कस्टम';

  @override
  String get perfTweak => 'बारीक समायोजन';

  @override
  String get perfFine => 'बारीक ब्लर';

  @override
  String get perfFineHint => 'पैनलों के पीछे नरम किनारे और साफ़ बैकग्राउंड';

  @override
  String perfHz(int hz) {
    return '$hz Hz स्क्रीन';
  }

  @override
  String get perfHzHint =>
      'सब कुछ ज़्यादा स्मूद स्क्रॉल होता है, थोड़ी ज़्यादा बैटरी में';

  @override
  String get lowEndLiteBody =>
      'सेवर मोड (ब्लर नहीं, शांत मोशन) इस पर ज़्यादा स्मूद चलेगा। इसे सेटिंग्स → सामान्य → परफ़ॉर्मेंस में बदल सकते हो।';

  @override
  String get lowEndLiteOn => 'सेवर चालू करें';

  @override
  String get dayOffHint => 'तुम्हारी स्ट्रीक और याद इस दिन को नहीं छेड़ेंगे';

  @override
  String get dayOffTrained => 'ट्रेनिंग की, बस दर्ज नहीं की';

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
  String get dayOffSick => 'बीमारी';

  @override
  String get dayOffTravel => 'यात्रा';

  @override
  String get dayOffInjury => 'चोट';

  @override
  String get dayOffRest => 'आराम';

  @override
  String get altsTitle => 'विकल्प';

  @override
  String get altsHint => 'अगर मशीन किसी के पास हो';

  @override
  String altsPickHint(int count) {
    return '$count तक चुनो। मशीन व्यस्त हो तो एक टैप में बदलो।';
  }

  @override
  String get placeDumbbells => 'डम्बल';

  @override
  String get dumbbellsHint =>
      'एक डम्बल का वज़न। प्रोग्रेशन और + व − बटन यहाँ सिर्फ़ इन्हीं पर आएँगे।';

  @override
  String get dumbbellOther => 'दूसरा वज़न';

  @override
  String get tuneTitle => 'आज का वॉल्यूम';

  @override
  String get tuneHint =>
      'बताओ हर मांसपेशी को कैसा लगा, और अगली बार के सेट उसी हिसाब से ठीक हो जाएँगे।';

  @override
  String get tuneLess => 'बहुत कम';

  @override
  String get tuneRight => 'ठीक';

  @override
  String get tuneMore => 'बहुत ज़्यादा';

  @override
  String tuneNext(String sets, String name) {
    return 'अगली बार: $name के $sets';
  }

  @override
  String get tuneSame => 'अगली बार भी वैसा ही';

  @override
  String get tuneSetting => 'हर मांसपेशी के सेट ठीक करें';

  @override
  String get tuneSettingHint =>
      'रूटीन के बाद हर मांसपेशी को रेट करो और सेट अपने-आप ठीक होंगे';

  @override
  String insightLoad(int pct) {
    return 'तुम्हारे सामान्य हफ़्ते से $pct % ज़्यादा सेट। रिकवरी पर ध्यान दो।';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days दिन से नहीं छुई गई।';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'तुम खींचने से ज़्यादा धकेलते हो: चार हफ़्तों में $a सेट बनाम $b।';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'तुम धकेलने से ज़्यादा खींचते हो: चार हफ़्तों में $a सेट बनाम $b।';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: पिछले महीने से $pct % ज़्यादा ताक़तवर।';
  }

  @override
  String recapPull(String month) {
    return 'अपना $month देखने के लिए खींचते रहो';
  }

  @override
  String get recapRelease => 'छोड़ दो';

  @override
  String recapHi(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String recapReady(String month) {
    return 'देखें $month में तुमने क्या किया?';
  }

  @override
  String get recapGo => 'चलो';

  @override
  String recapEmpty(String month) {
    return '$month में अभी कोई वर्कआउट नहीं। तुम्हारा पहला इसे खोलेगा।';
  }

  @override
  String get recapClose => 'बंद करें';

  @override
  String get recapShare => 'शेयर करें';

  @override
  String get recapWorkoutsKicker => 'इस महीने तुमने ट्रेनिंग की';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'वर्कआउट',
      one: 'वर्कआउट',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n अलग-अलग दिनों में',
      one: 'एक दिन में',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'बार के नीचे बिताया समय';

  @override
  String recapLongest(String time, String date) {
    return 'सबसे लंबा सेशन: $time, $date को';
  }

  @override
  String get recapVolumeKicker => 'तुमने उठाया';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'जैसे $count कारें उठाना',
      one: 'जैसे एक कार उठाना',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'सबसे ज़्यादा: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'महीने की मांसपेशी';

  @override
  String get recapRecordsKicker => 'नए रिकॉर्ड';

  @override
  String recapNoRecords(int n) {
    return 'इस बार कोई रिकॉर्ड नहीं, पर $n सेट खाते में गए।';
  }

  @override
  String get recapHabitKicker => 'तुम्हारा समय';

  @override
  String recapHabitStart(String time) {
    return 'तुम आमतौर पर $time बजे शुरू करते हो';
  }

  @override
  String get recapShareKicker => 'तुम्हारा महीना, शेयर के लिए तैयार';

  @override
  String get recapTickWorkouts => 'वर्कआउट';

  @override
  String get recapTickTime => 'समय';

  @override
  String get recapTickVolume => 'लोड';

  @override
  String get recapTickRecords => 'रिकॉर्ड';

  @override
  String recapAvg(int n) {
    return 'हर वर्कआउट औसतन $n मिनट';
  }

  @override
  String get recapLiftKicker => 'महीने की एक्सरसाइज़';

  @override
  String get recapBest => 'सबसे अच्छा';

  @override
  String get recapTimes => 'दिन';

  @override
  String get recapDaysLabel => 'दिन';

  @override
  String get recapAvgLabel => 'औसत';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days दिनों में $workouts वर्कआउट';
  }

  @override
  String get recapFavLabel => 'तुम्हारा दिन';

  @override
  String get recapWatermark => 'मुफ़्त जिम लॉग';

  @override
  String get recapTickSteps => 'क़दम';

  @override
  String get recapTickFood => 'खाना';

  @override
  String get recapCardioKicker => 'कार्डियो';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वर्कआउट',
      one: 'एक वर्कआउट',
    );
    return '$_temp0 में $minutes मिनट';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n कार्डियो वर्कआउट',
      one: 'एक कार्डियो वर्कआउट',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'तुम्हारा पसंदीदा: $name';
  }

  @override
  String get recapStepsKicker => 'तुम चले';

  @override
  String get recapStepsWord => 'क़दम';

  @override
  String recapStepsAvg(String value) {
    return 'रोज़ औसतन $value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'सबसे अच्छा दिन: $value, $date';
  }

  @override
  String get recapFoodKicker => 'तुम्हारी थाली में';

  @override
  String get recapLiftRest => 'ठीक उसके पीछे';

  @override
  String recapSameAs(String month) {
    return '$month जैसा ही';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$month से $value ज़्यादा';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$month से $value कम';
  }

  @override
  String get recapTickMedals => 'मेडल';

  @override
  String get recapTickSleep => 'नींद';

  @override
  String get recapMedalsKicker => 'जीते हुए मेडल';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'और $n',
      one: 'और एक',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'तुम सोए';

  @override
  String get recapSleepAvg => 'रात में औसतन';

  @override
  String recapSleepBest(String value, String date) {
    return 'सबसे अच्छी रात: $value, $date';
  }

  @override
  String get recapCardSummary => 'सारांश';

  @override
  String get recapCardCalendar => 'कैलेंडर';

  @override
  String get recapCardLift => 'एक्सरसाइज़';

  @override
  String get recapPeakKicker => 'तुम्हारा सबसे कठिन सेशन';

  @override
  String get recapTickPeak => 'सेशन';

  @override
  String get recapFreshKicker => 'इस महीने पहली बार';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'नई एक्सरसाइज़',
      one: 'नई एक्सरसाइज़',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'नई';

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
    return 'लगातार $n दिन, तुम्हारी सबसे लंबी स्ट्रीक';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वर्कआउट',
      one: '1 वर्कआउट',
    );
    return 'एक साल पहले: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'इस महीने छूट गई: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'रोज़ प्रोटीन · लक्ष्य $goal ग्रा';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'तुम्हारी थाली में $n दिन',
      one: 'तुम्हारी थाली में 1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'प्रोटीन · ग्रा/दिन';

  @override
  String get recapFoodGoalDays => 'लक्ष्य पूरा';

  @override
  String get recapFoodWaterLabel => 'पानी/दिन';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'महीने का तुम्हारा खाना';

  @override
  String get onbSpeedTitle => 'इसे स्मूद चलाओ';

  @override
  String get onbSpeedWhy =>
      'लगता है तुम्हारा फ़ोन ज़ोर लगा रहा है। इन्हें बंद करो और सब बेहतर चलेगा: आज़माओ और प्रीव्यू देखो।';

  @override
  String get onbSpeedMotion => 'एनिमेशन';

  @override
  String get onbSpeedBlurHint => 'पैनलों और पट्टियों के पीछे धुंधला काँच';

  @override
  String get onbSpeedMotionHint => 'स्लाइड होकर आती स्क्रीन और पैनल';

  @override
  String get onbSpeedLater =>
      'इसे सेटिंग्स › सामान्य › परफ़ॉर्मेंस में कभी भी बदल सकते हो।';

  @override
  String get notifSoundSetting => 'नोटिफ़िकेशन की आवाज़ें';

  @override
  String get notifSoundRowHint => 'हर तरह की याद की आवाज़';

  @override
  String get notifSoundHint =>
      'हर तरह की याद के लिए एक आवाज़ चुनो। फ़ोन से तुम्हारे फ़ोन की आवाज़ें खोलता है, और ज़्यादातर फ़ोन में वहाँ अपना गाना भी जोड़ सकते हो।';

  @override
  String get notifSoundTrain => 'वर्कआउट';

  @override
  String get notifSoundFood => 'खाना, सप्लीमेंट और फ़ास्टिंग';

  @override
  String get notifSoundOther => 'फ़ोटो और माप';

  @override
  String get notifSoundNormal => 'सामान्य';

  @override
  String get notifSoundPhone => 'फ़ोन से';

  @override
  String get notifSoundSilent => 'साइलेंट';

  @override
  String get notifSoundPhoneHint =>
      'सुनने के लिए किसी पर टैप करो। तुरंत सेव हो जाता है।';

  @override
  String get notifSoundMore => 'दूसरी फ़ाइल…';

  @override
  String get notifSoundChange => 'बदलें';

  @override
  String get workoutNoteAdd => 'पिन किया नोट: सीट, ग्रिप, मशीन…';

  @override
  String get autoProgressSetting => 'ऑटो प्रोग्रेशन';

  @override
  String get autoProgressRowHint => 'अगली बार के लिए क्या सुझाता है';

  @override
  String get autoProgressOff => 'बंद';

  @override
  String get autoProgressWeight => 'वज़न बढ़ाएँ';

  @override
  String get autoProgressReps => 'रेप्स बढ़ाएँ';

  @override
  String get autoProgressHint =>
      'वर्कआउट शुरू करने पर GymMane हर एक्सरसाइज़ का अगला क़दम भर देता है। रेप्स बढ़ाएँ से हर सेट में 12 तक एक रेप जुड़ता है, फिर वज़न बढ़ता है और तुम फिर से 8 से शुरू करते हो। हर एक्सरसाइज़ को उसके पेज पर अब भी ठीक कर सकते हो।';

  @override
  String get noteFolders => 'फ़ोल्डर';

  @override
  String get noteFolderNew => 'नया फ़ोल्डर';

  @override
  String get noteFolderEdit => 'फ़ोल्डर बदलें';

  @override
  String get noteFolderName => 'फ़ोल्डर का नाम';

  @override
  String get noteFolderLabel => 'फ़ोल्डर';

  @override
  String get noteFolderNone => 'कोई फ़ोल्डर नहीं';

  @override
  String get noteFolderDelete => 'फ़ोल्डर हटाएँ?';

  @override
  String get noteFolderDeleteBody =>
      'नोट बने रहेंगे: बस फ़ोल्डर से बाहर हो जाएँगे।';

  @override
  String get foodArchivedToast => 'खाना आर्काइव हुआ';

  @override
  String get planArchivedToast => 'प्लान आर्काइव हुआ';

  @override
  String get suppArchivedToast => 'सप्लीमेंट आर्काइव हुआ';

  @override
  String get voiceSetting => 'वर्कआउट वॉइस';

  @override
  String get voiceSettingHint =>
      'फ़ोन की आवाज़ में अगला सेट बताता है और आराम के अंत की उल्टी गिनती करता है';

  @override
  String get voiceHello => 'वॉइस चालू';

  @override
  String voiceRest(String time) {
    return 'आराम $time।';
  }

  @override
  String voiceNext(String name, String load) {
    return 'अगला: $name, $load।';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight के साथ $reps रेप्स';
  }

  @override
  String voiceReps(int reps) {
    return '$reps रेप्स';
  }

  @override
  String get voiceGo => 'चलो!';

  @override
  String get deloadSetting => 'डीलोड हफ़्ता';

  @override
  String get deloadOff => 'कभी नहीं';

  @override
  String deloadEvery(int weeks) {
    return 'हर $weeks हफ़्ते';
  }

  @override
  String get deloadHint =>
      'हर कुछ हफ़्तों में रिकवरी के लिए एक आसान हफ़्ता: आधे सेट और 10 % कम वज़न। वह हफ़्ता प्रोग्रेशन में नहीं गिना जाता।';

  @override
  String get deloadRowHint => 'हर कुछ हफ़्तों में एक हल्का हफ़्ता';

  @override
  String get deloadNow => 'डीलोड हफ़्ता';

  @override
  String get deloadNowHint => 'आज आधे सेट और 10 % कम वज़न';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks हफ़्ते में',
      one: 'अगले हफ़्ते',
      zero: 'इस हफ़्ते',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'हमेशा की तरह ट्रेनिंग';

  @override
  String get voiceSheetTitle => 'वॉइस कैसे काम करती है';

  @override
  String get voicePointRest =>
      'सेट टिक करने पर यह आराम का समय और आगे क्या है बताती है।';

  @override
  String get voicePointCount =>
      'आराम के अंत में 3, 2, 1 गिनती है और तुम्हें वापस बुलाती है।';

  @override
  String get voicePointPhone =>
      'यह तुम्हारे फ़ोन की आवाज़ इस्तेमाल करती है और तुम्हारे संगीत के ऊपर चलती है।';

  @override
  String get voiceTry => 'वॉइस आज़माएँ';

  @override
  String get voiceNoEngine => 'तुम्हारे फ़ोन में कोई वॉइस इंजन चालू नहीं है।';

  @override
  String get voiceNoLang =>
      'तुम्हारी भाषा की आवाज़ नहीं है। इसे फ़ोन की वॉइस सेटिंग्स में डाउनलोड करो।';

  @override
  String get voiceOpenSettings => 'वॉइस सेटिंग्स';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट',
      one: '1 मिनट',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सेकंड',
      one: '1 सेकंड',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'और';

  @override
  String get repRecordsTitle => 'रेप्स के हिसाब से सबसे अच्छा वज़न';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'कैप्सूल',
      one: 'कैप्सूल',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'गोलियाँ',
      one: 'गोली',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'स्कूप',
      one: 'स्कूप',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'बूँदें',
      one: 'बूँद',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'सर्विंग',
      one: 'सर्विंग',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => 'बचा';

  @override
  String get suppLeftHint => 'वैकल्पिक';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिनों के लिए बचा',
      one: '1 दिन के लिए बचा',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'ख़त्म';

  @override
  String get lightSession => 'हल्का सेशन';

  @override
  String get lightSessionHint =>
      'इतिहास और आँकड़ों में सेव होता है, पर तुम्हारे अगले लक्ष्य नहीं बदलता।';

  @override
  String get lightSessionNote => 'प्रोग्रेशन में नहीं गिना जाता';

  @override
  String get lightSessionOff => 'बंद करें';

  @override
  String get eachSideRepsHint =>
      'बाएँ और दाएँ के रेप्स अलग दर्ज करो। प्रोग्रेशन कमज़ोर तरफ़ के हिसाब से चलता है।';

  @override
  String get repsLeftCol => 'रेप्स बा';

  @override
  String get repsRightCol => 'रेप्स दा';

  @override
  String get repsLeftTitle => 'बाएँ रेप्स';

  @override
  String get repsRightTitle => 'दाएँ रेप्स';

  @override
  String sidesReps(int l, int r) {
    return 'बा$l दा$r';
  }

  @override
  String get progSchemeTitle => 'वज़न प्रोग्रेशन';

  @override
  String get groupMoveUp => 'समूह ऊपर ले जाएँ';

  @override
  String get groupMoveDown => 'समूह नीचे ले जाएँ';

  @override
  String get mealAiRow => 'AI से पूछें';

  @override
  String get mealAiRowHint => 'अनुरोध कॉपी करो, जवाब पेस्ट करो';

  @override
  String get mealAiTitle => 'AI के साथ भोजन';

  @override
  String get mealAiSubtitle =>
      'किसी भी चैटबॉट के साथ चलता है। ऐप ऑफ़लाइन रहता है।';

  @override
  String get mealAiStepAsk => 'पूछें';

  @override
  String get mealAiStepPaste => 'पेस्ट करें';

  @override
  String get mealAiWholeDay => 'पूरा दिन';

  @override
  String get mealAiTarget => 'लक्ष्य';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'आज तुम्हारे पास $kcal और $protein ग्रा प्रोटीन बचा है';
  }

  @override
  String get mealAiStyle => 'तुम्हारा स्वाद';

  @override
  String get mealAiTagProtein => 'हाई प्रोटीन';

  @override
  String get mealAiTagVeggie => 'शाकाहारी';

  @override
  String get mealAiTagVegan => 'वीगन';

  @override
  String get mealAiTagNoGluten => 'ग्लूटेन फ़्री';

  @override
  String get mealAiTagNoLactose => 'लैक्टोज़ फ़्री';

  @override
  String get mealAiTagQuick => 'जल्दी';

  @override
  String get mealAiTagNoCook => 'बिना पकाए';

  @override
  String get mealAiTagCheap => 'बजट';

  @override
  String get mealAiNotesHint => 'घर पर है… मुझे पसंद नहीं… एलर्जी…';

  @override
  String get mealAiOptions => 'विकल्प';

  @override
  String get mealAiCopy => 'अनुरोध कॉपी करें';

  @override
  String get mealAiCopied => 'अनुरोध कॉपी हुआ';

  @override
  String get mealAiCopiedHint =>
      'इसे अपने AI में पेस्ट करो और जवाब लेकर यहाँ लौटो';

  @override
  String get mealAiShowText => 'अनुरोध देखें';

  @override
  String get mealAiHideText => 'अनुरोध छुपाएँ';

  @override
  String get mealAiPasteHint => 'AI का जवाब यहाँ पेस्ट करो';

  @override
  String get mealAiReview => 'जवाब जाँचें';

  @override
  String get mealAiUnreadable => 'उस टेक्स्ट में कोई खाना नहीं मिला';

  @override
  String get mealAiUnreadableHint =>
      'AI से कहो कि सिर्फ़ JSON भेजे, एक कोड ब्लॉक में, अनुरोध के फ़ॉर्मेट में।';

  @override
  String get mealAiCopyFix => 'वह वाक्य कॉपी करें';

  @override
  String mealAiOption(int n) {
    return 'विकल्प $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return '$meal में जोड़ें';
  }

  @override
  String get mealAiAddDay => 'आज में जोड़ें';

  @override
  String get mealAiAddPick => 'जोड़ें';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n खाने जोड़े गए',
      one: '1 खाना जोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'रेसिपी के रूप में सेव करें';

  @override
  String get mealAiSavePlan => 'प्लान के रूप में सेव करें';

  @override
  String get mealAiRecipeSaved => 'रेसिपी सेव हुई';

  @override
  String get mealAiPlanSaved => 'प्लान सेव हुआ';

  @override
  String get mealAiFlagEstimated => 'AI का अनुमान';

  @override
  String get mealAiFlagAdjusted => 'कैलोरी मैक्रोज़ के हिसाब से ठीक की गई';

  @override
  String get mealAiFlagDoubtful => 'हिसाब नहीं बैठता, जाँच लो';

  @override
  String get mealAiFlagNoValues => 'पोषण मान नहीं';

  @override
  String get mealAiFlagNoAmount => 'मात्रा नहीं दी';

  @override
  String get mealAiTruncated => 'जवाब अधूरा लगता है। पूरे खाने रख लिए गए।';

  @override
  String get mealAiAmount => 'मात्रा';

  @override
  String mealAiTargetLine(String kcal) {
    return 'लक्ष्य $kcal';
  }

  @override
  String get mealAiNothingChosen => 'कम से कम एक खाना चालू करो';

  @override
  String get cholesterolLabel => 'कोलेस्ट्रॉल';

  @override
  String get mealAiFlagMatched => 'तुम्हारे सेव किए खाने जैसा';

  @override
  String get mealAiNotSame => 'वैसा नहीं';

  @override
  String get homeOrderRow => 'हिस्सों का क्रम';

  @override
  String get homeOrderHint => 'होम का क्रम बदलने के लिए दबाकर रखो और खींचो।';

  @override
  String get homeOrderFolders => 'शॉर्टकट';

  @override
  String get equipNew => 'नया';

  @override
  String get equipNewTitle => 'नया उपकरण';

  @override
  String get equipNewHint => 'जैसे वेट बेल्ट';

  @override
  String get homeOrderWeekdays => 'हफ़्ते के टिक';

  @override
  String get repsMaxTitle => 'रेप्स तक';

  @override
  String get repsRangeHint =>
      '8-12 जैसी रेंज तय करने के लिए रेप्स को देर तक दबाओ।';

  @override
  String get repsRangeClear => 'रेंज हटाएँ';

  @override
  String get noteLinksLabel => 'लिंक';

  @override
  String get noteLinkAdd => 'लिंक जोड़ें';

  @override
  String get noteLinkEdit => 'लिंक बदलें';

  @override
  String get noteLinkNameHint => 'नाम';

  @override
  String get noteLinkUrlHint => 'वेब पता';

  @override
  String get noteLinkInvalid => 'वह पता सही नहीं लगता';

  @override
  String get changeRest => 'एक्सरसाइज़ के बीच आराम';

  @override
  String get changeRestHint => 'आख़िरी सेट के बाद, अगली एक्सरसाइज़ से पहले';

  @override
  String get notifSuppTake => 'ले लिया';

  @override
  String get sideRest => 'दोनों तरफ़ के बीच आराम';

  @override
  String get sideRestHint =>
      'हर तरफ़ वाली एक्सरसाइज़: पहला ✓ एक तरफ़ ख़त्म करता है';

  @override
  String get gfxCompat => 'संगत ग्राफ़िक्स';

  @override
  String get gfxCompatHint =>
      'उन फ़ोन के लिए जिनमें अक्षर टूटे दिखते हैं। ब्लर रहता है, कुछ इफ़ेक्ट आसान हो जाते हैं';

  @override
  String get gfxRestartTitle => 'GymMane रीस्टार्ट करें?';

  @override
  String get gfxRestartBody =>
      'स्क्रीन बनाने का तरीक़ा बदलने के लिए यह बंद होकर फिर खुलेगा। तुम्हारा सेव किया कुछ नहीं खोएगा।';

  @override
  String get gfxRestart => 'रीस्टार्ट करें';

  @override
  String get webSynced => 'दूसरे डिवाइस के बदलावों से अपडेट हुआ';

  @override
  String get webSyncedPhone => 'तुम्हारे फ़ोन के बदलाव आ गए';

  @override
  String get webWelcomeBlurb =>
      'सब कुछ तुम्हारे अपने सर्वर पर रहता है। न अकाउंट, न क्लाउड, न कोई पैसा।';

  @override
  String get webOwnServer => 'तुम्हारा सर्वर, तुम्हारे नियम';

  @override
  String get webOwnServerWhy =>
      'न अकाउंट, न किसी और का क्लाउड। तुम्हारा डेटा वहीं रहता है जहाँ तुम इसे चलाते हो।';

  @override
  String get webServerSaved => 'तुम्हारे सर्वर पर सेव';

  @override
  String get webServerOffline => 'तुम्हारे सर्वर तक नहीं पहुँच पा रहे';

  @override
  String get webServerLocal => 'इस ब्राउज़र में सेव';

  @override
  String get webServerTitle => 'तुम्हारा सर्वर';

  @override
  String webPhoneLast(String date) {
    return 'फ़ोन की आख़िरी कॉपी: $date';
  }

  @override
  String get webPhoneNone => 'अभी फ़ोन से कोई कॉपी नहीं';

  @override
  String get webPhoneScan => 'फ़ोन से लाएँ';

  @override
  String get webPhoneExport => 'फ़ोन पर भेजें';

  @override
  String get webPhoneExportDone =>
      'साझा फ़ोल्डर में रख दिया। सिंक होने पर तुम्हारा फ़ोन इसे ले लेगा';

  @override
  String get webPhoneImported => 'तुम्हारे फ़ोन के बदलाव आ गए';

  @override
  String get webPhoneNothing => 'फ़ोन से कुछ नया नहीं';

  @override
  String get webPhoneHow =>
      'फ़ोन पर ऑटो बैकअप ऐसे फ़ोल्डर में चालू करो जिसे Syncthing से सिंक करते हो। सर्वर और फ़ोन एक-दूसरे के बदलाव अपने-आप ले लेते हैं, और मिलाने पर कभी कुछ नहीं हटता।';

  @override
  String get webPhoneGuide => 'इसे कैसे सेट करें';

  @override
  String get webSignOut => 'साइन आउट';

  @override
  String get wearSyncTitle => 'फ़ोन';

  @override
  String get wearSyncNever => 'अभी सिंक नहीं हुआ';

  @override
  String wearSyncLast(String when) {
    return '$when को सिंक हुआ';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n वर्कआउट फ़ोन पर जाने का इंतज़ार कर रहे हैं',
      one: '1 वर्कआउट फ़ोन पर जाने का इंतज़ार कर रहा है',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'अभी सिंक करें';

  @override
  String get wearSyncHow =>
      'फ़ोन पर सेटिंग्स › Wear OS घड़ी चालू करें और दोनों पर GymMane खोलें।';

  @override
  String get routinesOrder => 'रूटीन का क्रम बदलें';

  @override
  String get routinesOrderHint => 'दिखने का क्रम बदलने के लिए खींचें।';

  @override
  String get webPhoneOff => 'इस सर्वर पर फ़ोन सिंक बंद है';

  @override
  String get toolGroupBody => 'शरीर';

  @override
  String get toolNameProtein => 'प्रोटीन';

  @override
  String get toolTitleProtein => 'रोज़ का प्रोटीन';

  @override
  String get toolDescProtein => 'रोज़ कितना प्रोटीन';

  @override
  String get toolHintProtein => 'रोज़ के ग्राम, भोजन में बाँटकर';

  @override
  String get proteinGoalLabel => 'लक्ष्य';

  @override
  String get proteinExplain =>
      'ट्रेनिंग करने वालों के लिए ज़्यादातर अध्ययन जिस रेंज पर सहमत हैं, उस पर आधारित: वज़न घटाते समय ज़्यादा, ताकि मसल बनी रहे। इससे ऊपर जाना सुरक्षित है, बस फ़ायदा थोड़ा ही बढ़ता है।';

  @override
  String get toolNameWater => 'पानी';

  @override
  String get toolTitleWater => 'रोज़ का पानी';

  @override
  String get toolDescWater => 'रोज़ कितना पीना है';

  @override
  String get toolHintWater => 'रोज़ के लीटर, खाने समेत';

  @override
  String get waterTrainingLabel => 'रोज़ की ट्रेनिंग';

  @override
  String get waterExplain =>
      'शरीर के हर किलो पर लगभग 35 मिली, और ट्रेनिंग के हर मिनट के लिए थोड़ा ज़्यादा। गर्म दिनों में ज़्यादा पियो।';

  @override
  String get autoBackupSync => 'अभी सिंक करें';

  @override
  String get autoBackupMerged => 'तुम्हारे दूसरे डिवाइस के बदलाव आ गए';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint =>
      'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'साझा फ़ोल्डर';

  @override
  String get webPhoneFolderHow =>
      'सर्वर इंस्टॉल करते समय चुना जाता है। बदलने के लिए सर्वर की .env फ़ाइल में GYMMANE_SYNC सेट करो और उसे रीस्टार्ट करो।';

  @override
  String get webPhoneOffHow =>
      'चालू करने के लिए सर्वर की .env फ़ाइल से GYMMANE_SYNC=off हटाओ और उसे रीस्टार्ट करो।';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n फ़ोन सिंक हुए',
      one: '1 फ़ोन सिंक हुआ',
      zero: 'अभी किसी फ़ोन ने सिंक नहीं किया',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'फ़ोल्डर नहीं पढ़ा जा सका: $error';
  }

  @override
  String get duplicateExercise => 'डुप्लिकेट करें';

  @override
  String exerciseCopyName(String name) {
    return '$name (कॉपी)';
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
  String get keepCounting => 'गिनती जारी रखें';

  @override
  String get keepCountingHint => 'आपके समय पर बजता है और रोकने तक चलता रहता है';

  @override
  String get holdOvertime => 'अतिरिक्त समय';

  @override
  String get pairSetting => 'डंबल की जोड़ी';

  @override
  String get pairSettingHint => 'एक का वज़न लिखें। वॉल्यूम दोनों को गिनता है।';

  @override
  String get helpCommon => 'आम सवाल';

  @override
  String get helpQuestions => 'सवाल';

  @override
  String get helpNoResults => 'कुछ नहीं मिला। कोई और शब्द आज़माएँ';

  @override
  String get helpLbQ =>
      'क्या मैं सिर्फ़ एक एक्सरसाइज़ के लिए lb इस्तेमाल कर सकता हूँ?';

  @override
  String helpLbA(String option) {
    return 'हाँ। वर्कआउट के दौरान एक्सरसाइज़ का ⋯ मेन्यू खोलें और “$option” चुनें।';
  }

  @override
  String get helpSupersetQ => 'सुपरसेट कैसे बनाएँ?';

  @override
  String get helpSupersetA =>
      'रूटीन एडिटर में दो एक्सरसाइज़ के बीच के लिंक पर टैप करके उन्हें जोड़ें।';

  @override
  String get helpRangeQ => '8-12 जैसी रेप रेंज कैसे सेट करें?';

  @override
  String get helpRangeA => 'रूटीन एडिटर में रेप्स को देर तक दबाएँ।';

  @override
  String get helpRestQ => 'क्या हर एक्सरसाइज़ का अपना आराम हो सकता है?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'हाँ: एक्सरसाइज़ खोलें › $settings › $rest। आपका डिफ़ॉल्ट आराम सेटिंग्स › $section में है।';
  }

  @override
  String get helpSidesQ => 'बायाँ और दायाँ अलग-अलग कैसे लिखें?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'एक्सरसाइज़ खोलें › $settings › $sides।';
  }

  @override
  String get helpPairQ => 'डंबल: एक लिखूँ या दोनों?';

  @override
  String helpPairA(String pair) {
    return 'एक। एक्सरसाइज़ की सेटिंग्स में “$pair” चालू करें, वॉल्यूम दोनों को गिनेगा।';
  }

  @override
  String get helpKeepQ => 'क्या समय वाला सेट समय से आगे चल सकता है?';

  @override
  String helpKeepA(String keep) {
    return 'हाँ: एक्सरसाइज़ की सेटिंग्स में “$keep” चालू करें। आपके समय पर बजता है और रोकने तक गिनता रहता है।';
  }

  @override
  String get helpDayOffQ => 'आराम, बीमारी या सफ़र का दिन कैसे चिह्नित करें?';

  @override
  String get helpDayOffA =>
      'होम पर अपने हफ़्ते में उस दिन को देर तक दबाएँ। स्ट्रीक और रिमाइंडर उसे नहीं छूते।';

  @override
  String get helpImportQ =>
      'क्या मैं Hevy, Strong या किसी और ऐप से वर्कआउट ला सकता हूँ?';

  @override
  String helpImportA(String section, String row) {
    return 'हाँ: सेटिंग्स › $section › $row। यह FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur और Lyfta भी पढ़ता है।';
  }

  @override
  String get helpPhoneQ => 'अपना डेटा नए फ़ोन पर कैसे ले जाएँ?';

  @override
  String helpPhoneA(String section, String import) {
    return 'सेटिंग्स › $section में एक कॉपी एक्सपोर्ट करें और नए फ़ोन पर “$import” से खोलें।';
  }

  @override
  String get helpSlowQ => 'मेरे फ़ोन पर ऐप धीमा है';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'सेटिंग्स › $section › $perf › $lite। यह ब्लर बंद करता है, जो सबसे भारी हिस्सा है।';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or turn on Settings › $section › $row so only your weekly goal counts.';
  }

  @override
  String get helpPlatesQ => 'बार पर कितनी प्लेटें लगेंगी?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'टूल्स में “$tool” इस्तेमाल करें। आपके जिम की प्लेटें और बार “$places” में सेट होते हैं।';
  }

  @override
  String get helpRaceQ => 'पिछले वर्कआउट से तुलना कैसे करें?';

  @override
  String helpRaceA(String race) {
    return 'वर्कआउट के दौरान ऊपर वाली पिल पर टैप करें: “$race”।';
  }

  @override
  String get helpFastQ => 'मैं अपना उपवास ख़त्म करना भूल गया';

  @override
  String helpFastA(String adjust) {
    return 'उसे ख़त्म करें और सूचना पर “$adjust” टैप करें, या समय बदलने के लिए उपवास शीट में उस उपवास पर टैप करें।';
  }

  @override
  String get helpGo => 'दिखाएँ';

  @override
  String get helpHomeOrderQ => 'क्या मैं होम का क्रम बदल सकता हूँ?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'हाँ: सेटिंग्स › $section › “$row”। सेक्शन दबाकर खींचें, या जो इस्तेमाल नहीं करते उन्हें बंद करें।';
  }

  @override
  String get helpCustomQ => 'क्या मैं अपनी एक्सरसाइज़ बना सकता हूँ?';

  @override
  String helpCustomA(String button) {
    return 'हाँ: एक्सरसाइज़ में “$button” टैप करें। नाम, मांसपेशियाँ और उपकरण चुनें, और यह बाकी की तरह काम करती है।';
  }

  @override
  String get helpWarmupQ => 'क्या ऐप मेरे लिए वार्म-अप सेट जोड़ सकता है?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'हाँ: एक्सरसाइज़ खोलें › $settings › “$warm”। हाथ से गिनने के लिए टूल्स में “$tool” इस्तेमाल करें।';
  }

  @override
  String get helpPassQ => 'क्या मैं जिम कार्ड ऐप में रख सकता हूँ?';

  @override
  String helpPassA(String row, String section) {
    return 'हाँ: सेटिंग्स › $section में “$row”। यह दरवाज़े पर स्कैन के लिए बारकोड या QR कोड दिखाता है।';
  }

  @override
  String get helpStepsQ => 'मुझे अपने कदम क्यों नहीं दिखते?';

  @override
  String helpStepsA(String row, String section) {
    return 'कदम Health Connect से पढ़े जाते हैं, जो Android 14 और बाद के साथ आता है। पुराने फ़ोन पर यह उपलब्ध नहीं है। अगर आपके पास है, तो सेटिंग्स › $section में “$row” चालू करें।';
  }

  @override
  String get helpNfcQ => 'क्या मैं फ़ोन छूकर वर्कआउट शुरू कर सकता हूँ?';

  @override
  String helpNfcA(String row, String section) {
    return 'हाँ, NFC स्टिकर से: सेटिंग्स › $section में “$row”। इसे जिम में चिपकाएँ और छूने पर आज का वर्कआउट खुलता है।';
  }

  @override
  String get helpCleanQ => 'पोषण स्क्रीन को साफ़ कैसे करें?';

  @override
  String helpCleanA(String button) {
    return 'पोषण में ऊपर स्लाइडर वाला बटन (“$button”) टैप करें और जो ट्रैक नहीं करते उसे बंद करें।';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return '$muscles पर भी काम करता है';
  }

  @override
  String get wearSyncAllow => 'ब्लूटूथ की अनुमति दें';

  @override
  String get wearSyncSearching => 'फ़ोन ढूँढ रहे हैं…';

  @override
  String get wearSyncNotFound => 'फ़ोन नहीं मिला';

  @override
  String get wearSyncBluetoothOff => 'ब्लूटूथ बंद है';

  @override
  String get watchRow => 'Wear OS घड़ी';

  @override
  String get watchTitle => 'Wear OS घड़ी';

  @override
  String get watchSubtitle => 'रूटीन कलाई पर, वर्कआउट वापस फ़ोन पर';

  @override
  String get watchPoint1 => 'घड़ी पर GymMane इंस्टॉल करें';

  @override
  String get watchPoint1Body =>
      'यह वही ऐप है जो फ़ोन पर है। इंस्टॉल गाइड देखने के लिए टैप करें।';

  @override
  String get watchPoint2 => 'दोनों पर GymMane खोलें';

  @override
  String get watchPoint2Body =>
      'ये उसी ब्लूटूथ से अपने-आप सिंक होते हैं जो फ़ोन और घड़ी को पहले से जोड़ता है। बिना इंटरनेट।';

  @override
  String get watchPoint3 => 'घड़ी के साथ वर्कआउट करें';

  @override
  String get watchPoint3Body =>
      'घड़ी पर जो करें वह अगली बार दोनों खुले होने पर फ़ोन पर पहुँच जाता है।';

  @override
  String get watchUse => 'घड़ी से सिंक करें';

  @override
  String get watchUseHint =>
      'सिर्फ़ अगर आपके पास घड़ी है। ब्लूटूथ की अनुमति माँगता है';

  @override
  String get watchTurnOnBluetooth => 'ब्लूटूथ चालू करें';

  @override
  String get watchSyncNow => 'अभी सिंक करें';

  @override
  String get watchSearching => 'घड़ी ढूँढ रहे हैं…';

  @override
  String get watchSearchingHint =>
      'अगर अभी नहीं खुला है तो घड़ी पर GymMane खोलें।';

  @override
  String get watchBluetoothOff => 'ब्लूटूथ बंद है।';

  @override
  String get watchNotFound =>
      'घड़ी नहीं मिली। उस पर GymMane खोलें और फिर से कोशिश करें।';

  @override
  String get watchNever => 'अभी सिंक नहीं हुआ।';

  @override
  String watchLast(String when) {
    return '$when को सिंक हुआ।';
  }

  @override
  String watchLastWith(String name, String when) {
    return '$name के साथ $when को सिंक हुआ।';
  }

  @override
  String get watchTip =>
      'बीटा: अभी हर घड़ी पर नहीं परखा गया। काम न करे तो GitHub पर बताएँ।';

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
  String get qsRow => 'क्विक सेटिंग्स टाइलें';

  @override
  String get qsRowHint => 'आज की वर्कआउट या जिम पास, ऊपर वाले पैनल से';

  @override
  String get qsTitle => 'क्विक सेटिंग्स टाइलें';

  @override
  String get qsSubtitle =>
      'क्विक सेटिंग्स नीचे खींचें और ऐप ढूँढे बिना एक टैप में पहुँचें';

  @override
  String get qsToday => 'आज की वर्कआउट';

  @override
  String get qsTodayHint => 'NFC स्टिकर की तरह: आज जो तय है वह खुलता है';

  @override
  String get qsPass => 'जिम पास';

  @override
  String qsPassHint(String name) {
    return 'दरवाज़े पर स्कैन करने के लिए $name खुलता है';
  }

  @override
  String get qsPassNone => 'पहले अपना जिम पास जोड़ें';

  @override
  String get qsRest => 'आराम का दिन';

  @override
  String get qsAdd => 'जोड़ें';

  @override
  String get qsAdded => 'जोड़ा गया';

  @override
  String get qsManual =>
      'क्विक सेटिंग्स नीचे खींचें, पेंसिल पर टैप करें और GymMane की टाइल अपनी टाइलों में खींचें।';

  @override
  String get qsPassUse => 'क्विक सेटिंग्स से खोलें';

  @override
  String get qsPassUseHint => 'क्विक सेटिंग्स की टाइल यह पास खोलती है';

  @override
  String get measureAbdomen => 'पेट';

  @override
  String get bfNeckBelow => 'गर्दन (टेंटुए के नीचे)';

  @override
  String get bfAbdomen => 'पेट (नाभि की ऊँचाई पर)';

  @override
  String get bfWaistNarrow => 'कमर (सबसे पतली जगह)';

  @override
  String get bfHipWide => 'कूल्हे (सबसे चौड़ी जगह)';

  @override
  String get measureBp => 'ब्लड प्रेशर';

  @override
  String get measureLeft => 'बायाँ';

  @override
  String get measureRight => 'दायाँ';

  @override
  String get measureLeftShort => 'बा';

  @override
  String get measureRightShort => 'दा';

  @override
  String get measureOneValue => 'एक मान';

  @override
  String get measureNoteHint => 'नोट (वैकल्पिक)';

  @override
  String get bpHigh => 'सिस्टोलिक';

  @override
  String get bpLow => 'डायस्टोलिक';

  @override
  String get bpPulse => 'नब्ज़';

  @override
  String get bpPulseAdd => '+ नब्ज़';

  @override
  String get autoHold => 'टाइम वाले सेट जोड़ें';

  @override
  String get autoHoldHint =>
      'आराम के बाद अगला टाइम वाला सेट अपने आप शुरू होता है';

  @override
  String get recoveryTitle => 'रिकवरी';

  @override
  String get recoverySettingHint => 'सॉना, ठंड और साँस, वेट ट्रेनिंग से अलग';

  @override
  String get recoveryKindSauna => 'सॉना';

  @override
  String get recoveryKindCold => 'ठंडा स्नान';

  @override
  String get recoveryKindContrast => 'गर्म-ठंडा';

  @override
  String get recoveryKindBreath => 'साँस';

  @override
  String get recoveryDescSauna => 'समय, गर्मी और राउंड';

  @override
  String get recoveryDescCold => 'बर्फ़ स्नान या ठंडा शावर';

  @override
  String get recoveryDescContrast => 'गर्म और ठंडा, राउंड दर राउंड';

  @override
  String get recoveryDescBreath => 'गाइड के साथ, सब कुछ धीमा करने के लिए';

  @override
  String get recoveryThisWeek => 'इस हफ़्ते';

  @override
  String get recoveryHeat => 'गर्मी';

  @override
  String get recoveryCold => 'ठंड';

  @override
  String get recoveryLog => 'दर्ज करें';

  @override
  String get recoveryRecent => 'हाल के';

  @override
  String get recoveryEmpty =>
      'अभी कुछ नहीं। सॉना, ठंडा स्नान या कुछ मिनट की साँस दर्ज करें: यह आपके वर्कआउट से अलग रहता है।';

  @override
  String get recoveryMinutes => 'मिनट';

  @override
  String get recoveryTemp => 'तापमान';

  @override
  String get recoveryRounds => 'राउंड';

  @override
  String get recoveryAdd => 'जोड़ें';

  @override
  String get recoveryNoteHint => 'कैसा लगा? (वैकल्पिक)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'समय नापें';

  @override
  String get recoveryTimerStop => 'रोकें';

  @override
  String get recoveryDeleteTitle => 'यह एंट्री हटाएँ?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n राउंड',
      one: '1 राउंड',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return 'इस हफ़्ते $min मिनट';
  }

  @override
  String get breathIn => 'साँस लें';

  @override
  String get breathHold => 'रोकें';

  @override
  String get breathOut => 'साँस छोड़ें';

  @override
  String get breathRest => 'विराम';

  @override
  String get breathBox => 'बॉक्स';

  @override
  String get breathRelax => 'आराम';

  @override
  String get breathEven => 'बराबर';

  @override
  String get breathStart => 'शुरू करें';

  @override
  String get breathAgain => 'फिर से';

  @override
  String get breathDone => 'हो गया';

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
  String get recoveryGoal => 'लक्ष्य';

  @override
  String get recoveryRest => 'आराम';

  @override
  String get recoveryStart => 'टाइमर शुरू करें';

  @override
  String get recoveryJustLog => 'टाइमर के बिना दर्ज करें';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'राउंड $n / $total';
  }

  @override
  String get recoveryPause => 'रोकें';

  @override
  String get recoveryResume => 'जारी रखें';

  @override
  String get recoveryNext => 'अगला';

  @override
  String get recoveryFinish => 'ख़त्म करें';

  @override
  String get recoveryOvertime => 'अतिरिक्त';

  @override
  String get recoveryFeel => 'कैसा लगा?';

  @override
  String get recoveryFeelLow => 'बदतर';

  @override
  String get recoveryFeelHigh => 'बेहतर';

  @override
  String get recoveryGoalHeat => 'गर्मी का लक्ष्य (हफ़्ते में मिनट)';

  @override
  String get recoveryGoalCold => 'ठंड का लक्ष्य (हफ़्ते में मिनट)';

  @override
  String recoveryOfGoal(int min) {
    return 'इस हफ़्ते $min मिनट में से';
  }

  @override
  String recoveryBestCold(String time) {
    return 'सबसे लंबी ठंड: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'सबसे लंबा रोकना: $time';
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
  String get recoveryMobility => 'मोबिलिटी और स्ट्रेचिंग';

  @override
  String get recoveryMobilityHint => 'लाइब्रेरी में स्ट्रेच खोलें';

  @override
  String get recoveryTipTitle => 'शुरू करने से पहले';

  @override
  String get recoveryTipBody =>
      'पानी पिएँ, चक्कर आए तो बाहर निकलें और तेज़ ठंड कभी अकेले न करें। दिल या ब्लड प्रेशर की समस्या हो तो पहले डॉक्टर से पूछें।';

  @override
  String get recoveryTipOk => 'समझ गया';

  @override
  String get breathRetention => 'साँस रोकना';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths गहरी साँसें, फिर साँस छोड़ें और जब तक आराम रहे रोकें। $rounds राउंड।';
  }

  @override
  String get breathRetentionSafe =>
      'बैठकर या लेटकर, कभी पानी में या गाड़ी चलाते समय नहीं।';

  @override
  String get breathFast => 'गहरी साँस लें';

  @override
  String get breathHoldOut => 'साँस छोड़ें और रोकें';

  @override
  String get breathRelease => 'साँस लें';

  @override
  String get breathRecover => 'साँस लें और रोकें';

  @override
  String get bodyLoadSetting => 'अपना शरीर का वज़न गिनें';

  @override
  String get bodyLoadSettingHint =>
      'वॉल्यूम उस दिन के आपके वज़न और जोड़े गए वज़न का इस्तेमाल करता है (असिस्टेड में मदद घटाकर)। रिकॉर्ड अब भी जोड़ा गया वज़न ही लेते हैं।';

  @override
  String get lengthUnitsLabel => 'शरीर के माप';

  @override
  String get workoutFullView => 'पूरा दृश्य';

  @override
  String routineRepeatTag(int n, int total) {
    return 'ब्लॉक $n / $total';
  }

  @override
  String get routineAddAgain => 'फिर से जोड़ें';

  @override
  String get routineAddAgainHint =>
      'इस वर्कआउट में बाद में फिर से करें, अपने सेट के साथ';

  @override
  String get routineAddedAgain => 'अंत में फिर से जोड़ा गया';

  @override
  String get routineAddedAgainHint => 'इसे वहाँ खींचें जहाँ आप करते हैं';

  @override
  String get restGlowSetting => 'आराम के अंत में रोशनी';

  @override
  String get restGlowHint =>
      'आराम ख़त्म होने पर स्क्रीन के किनारे चमकते हैं, ताकि बीप न सुनें तब भी पता चल जाए';

  @override
  String bodyweightRatio(String x) {
    return 'आपका अनुमानित 1RM आपके वज़न का $x× है';
  }

  @override
  String get healthAddReading => 'रीडिंग जोड़ें';

  @override
  String get healthFromYours =>
      'Health Connect और आपकी अपनी रीडिंग से · पिछले 30 दिन';

  @override
  String get reportKindSummary => 'सारांश';

  @override
  String get reportKindSummaryHint => 'एक नज़र में अवधि: कुल, रिकॉर्ड और औसत';

  @override
  String get reportKindTraining => 'ट्रेनिंग';

  @override
  String get reportKindTrainingHint =>
      'आपके कोच के लिए: हर वर्कआउट उसके सेट, RPE और नोट्स के साथ';

  @override
  String get reportKindNutrition => 'पोषण';

  @override
  String get reportKindNutritionHint =>
      'आपके न्यूट्रिशनिस्ट के लिए: लक्ष्य, रोज़ का कुल और हर भोजन';

  @override
  String get reportKindFull => 'सब कुछ';

  @override
  String get reportKindFullHint => 'ट्रेनिंग, पोषण, शरीर और सेहत, दिन-ब-दिन';

  @override
  String get reportKindFullNoFoodHint => 'ट्रेनिंग, शरीर और सेहत, दिन-ब-दिन';

  @override
  String get reportKickerTraining => 'विस्तृत ट्रेनिंग रिपोर्ट';

  @override
  String get reportKickerNutrition => 'पोषण रिपोर्ट';

  @override
  String get reportKickerFull => 'पूरी रिपोर्ट';

  @override
  String get reportWorkoutLog => 'वर्कआउट लॉग';

  @override
  String get reportFoodLog => 'भोजन लॉग';

  @override
  String get reportDayByDay => 'दिन-ब-दिन';

  @override
  String get reportGoalsLabel => 'रोज़ का लक्ष्य';

  @override
  String get reportGoalsRest => 'आराम के दिनों का लक्ष्य';

  @override
  String get reportKcalOnTarget => 'कैलोरी लक्ष्य के 10 % के भीतर दिन';

  @override
  String get reportProteinMet => 'प्रोटीन लक्ष्य पूरा करने वाले दिन';

  @override
  String get reportDailyTotals => 'रोज़ का कुल';

  @override
  String get reportDateCol => 'तारीख़';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n रीडिंग',
      one: '1 रीडिंग',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'सेहत · रोज़ का औसत';

  @override
  String get reportBodyHealth => 'शरीर और सेहत';

  @override
  String get reportCopyMarkdown => 'Markdown के रूप में कॉपी करें';

  @override
  String reportDetailCap(int n) {
    return 'विस्तृत रिपोर्ट $n दिनों तक की होती है, आपके चुने आख़िरी दिन तक।';
  }

  @override
  String get nutritionCopyDay => 'दिन कॉपी करें';

  @override
  String get nutritionCopyFood => 'सिर्फ़ खाना';

  @override
  String get nutritionCopyFoodHint => 'भोजन, खाद्य पदार्थ, कैलोरी और मैक्रो';

  @override
  String get nutritionCopyAll => 'पूरा दिन';

  @override
  String get nutritionCopyAllHint => 'आपका वर्कआउट, वज़न और सेहत का डेटा भी';

  @override
  String get routineGroupHint =>
      'ग्रुप आपके रूटीन व्यवस्थित करने का फ़ोल्डर है। एक्सरसाइज़ रूटीन में ही रहती हैं।';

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
  String get trendFullView => 'पूरा दृश्य';

  @override
  String get trendTop => 'सबसे भारी सेट';

  @override
  String get trendTopAssisted => 'सबसे कम मदद';

  @override
  String get trendReps => 'सबसे ज़्यादा रेप्स';

  @override
  String get trendVolume => 'वॉल्यूम';

  @override
  String get trendTotalReps => 'कुल रेप्स';

  @override
  String get trendSlope => 'रुझान';

  @override
  String get trendFlat => 'स्थिर';

  @override
  String trendUpMonth(String v) {
    return 'हर महीने लगभग $v बढ़त';
  }

  @override
  String trendDownMonth(String v) {
    return 'हर महीने लगभग $v गिरावट';
  }

  @override
  String trendUpWeek(String v) {
    return 'हर हफ़्ते लगभग $v बढ़त';
  }

  @override
  String trendDownWeek(String v) {
    return 'हर हफ़्ते लगभग $v गिरावट';
  }

  @override
  String get trendFlatLine => 'इस अवधि में स्थिर';

  @override
  String trendPerMonth(String v) {
    return '$v/माह';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/हफ़्ता';
  }

  @override
  String get trendLineHint =>
      'डैश वाली लाइन आपका रुझान है। हर दिन देखने के लिए चार्ट पर उँगली फेरें।';

  @override
  String get trendNeedMore =>
      'रुझान देखने के लिए इस अवधि में कुछ बार और दर्ज करें।';

  @override
  String get muscleGoalsHint =>
      'हर मांसपेशी के लिए आप कितने कठिन सेट चाहते हैं। सबके लिए एक स्तर चुनें, फिर किसी भी मांसपेशी को अलग से बदलें।';

  @override
  String get muscleGoalsAll => 'सभी मांसपेशियाँ';

  @override
  String get muscleLevelKeep => 'बनाए रखें';

  @override
  String get muscleLevelLight => 'हल्का';

  @override
  String get muscleLevelStandard => 'मानक';

  @override
  String get muscleLevelHigh => 'ज़्यादा';

  @override
  String get muscleLevelMax => 'बहुत ज़्यादा';

  @override
  String get muscleGoalsWeek => 'प्रति हफ़्ता';

  @override
  String get muscleGoalsMonth => 'प्रति माह';

  @override
  String get muscleGoalOff => 'इसकी ट्रेनिंग नहीं करता';

  @override
  String get muscleGoalReset => 'सबके जैसा';

  @override
  String get muscleGoalsEdit => 'लक्ष्य';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$goal में से $done';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$total में से $n मांसपेशियाँ लक्ष्य पर';
  }

  @override
  String get addMusclesWidget => 'प्रति मांसपेशी सेट विजेट जोड़ें';

  @override
  String get widgetHintMuscles =>
      'इस हफ़्ते हर मांसपेशी के आपके सेट, सूची के रूप में';

  @override
  String get bodyShareSetting => 'शरीर के वज़न का हिस्सा';

  @override
  String get bodyShareHint =>
      'आप अपने वज़न का कितना हिस्सा उठाते हैं। पुश-अप लगभग 65 %, पुल-अप और स्क्वैट 100 %।';

  @override
  String bodyShareCustom(int percent) {
    return 'आपका अपना मान · $percent % पर लौटने के लिए टैप करें';
  }

  @override
  String get recoveryAdjust => 'समायोजित करें';

  @override
  String get recoverySpeedTitle => 'आपकी रिकवरी';

  @override
  String get recoverySpeedHint =>
      'अगर मैप कहे कि मांसपेशी तैयार है पर अब भी दर्द है, तो धीमी चुनें।';

  @override
  String get recoverySpeedLabel => 'आप कितनी जल्दी रिकवर होते हैं';

  @override
  String get recoverySpeedFast => 'तेज़';

  @override
  String get recoverySpeedNormal => 'सामान्य';

  @override
  String get recoverySpeedSlow => 'धीमी';

  @override
  String get recoveryHowItWorks =>
      'यह हर सेट को उसके रेप्स, आपके लिए वह कितना भारी था (उस एक्सरसाइज़ में आपके बेस्ट की तुलना में) और दर्ज की गई मेहनत के साथ गिनता है: फ़ेलियर तक का सेट 3 रेप्स बाकी रखने वाले सेट से ज़्यादा थकाता है, और लंबा सेशन उतरने में ज़्यादा समय लेता है।';

  @override
  String get trendChange => 'इस अवधि में बदलाव';

  @override
  String get trendCount => 'एंट्री';

  @override
  String get trendLow => 'सबसे कम';

  @override
  String get dayTapHint =>
      'ठीक करने के लिए किसी एक्सरसाइज़ या समय पर टैप करें।';

  @override
  String get forgotEndTitle => 'ख़त्म करना भूल गए?';

  @override
  String forgotEndBody(String time) {
    return 'आपका आख़िरी सेट $time पर था। अगर आप वहीं रुके थे, तो वर्कआउट उसी समय ख़त्म करें ताकि अवधि सही रहे।';
  }

  @override
  String forgotEndAction(String time) {
    return '$time पर ख़त्म करें';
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
  String get periodTracking => 'मासिक चक्र ट्रैकिंग';

  @override
  String get periodTrackingHint =>
      'चक्र दर्ज करना वैकल्पिक है; चालू न करने पर यह आपको परेशान नहीं करेगा।';

  @override
  String get periodSlowDownHint =>
      'ज़रूरत हो तो हल्का वर्कआउट करने पर विचार करें।';

  @override
  String get periodLogTitle => 'मासिक धर्म लॉग';

  @override
  String get periodEstimateDisclaimer =>
      'ये सिर्फ़ कैलेंडर के अनुमान हैं। ये गर्भनिरोध का तरीका या चिकित्सा सलाह नहीं हैं।';

  @override
  String get periodCalendarIntro =>
      'माहवारी और वैकल्पिक दैनिक विवरण दर्ज करने के लिए दिन चुनें।';

  @override
  String get periodLegendLogged => 'दर्ज माहवारी';

  @override
  String get periodLegendProjected => 'अनुमानित माहवारी';

  @override
  String get periodLegendFertile => 'अनुमानित उर्वरता अवधि';

  @override
  String get periodLegendDetails => 'दिन का विवरण दर्ज है';

  @override
  String get periodShowPeriodForecast => 'अनुमानित माहवारी दिखाएँ';

  @override
  String get periodShowFertilityForecast => 'अनुमानित उर्वरता अवधि दिखाएँ';

  @override
  String get periodForecastNeedsHistory =>
      'अभी कोई व्यक्तिगत अनुमान नहीं है। कम से कम दो चक्रों की शुरुआत और दो पूर्ण माहवारी दर्ज करें।';

  @override
  String get periodNextExpected => 'अगली अनुमानित माहवारी';

  @override
  String get periodEstimatedPhase => 'इस दिन का अनुमानित चरण';

  @override
  String get periodLearnPhases => 'चक्र के चरण जानें';

  @override
  String get periodPhasesTitle => 'चक्र के चरण';

  @override
  String get periodPhasesIntro =>
      'यह केवल सामान्य जानकारी है। लोगों और चक्रों के अनुसार चरणों का समय बदलता है।';

  @override
  String get periodPhaseMenstrual => 'मासिक धर्म चरण';

  @override
  String get periodPhaseFollicular => 'फॉलिक्युलर चरण';

  @override
  String get periodPhaseOvulatory => 'ओव्यूलेशन चरण';

  @override
  String get periodPhaseLuteal => 'ल्यूटियल चरण';

  @override
  String get periodPhaseMenstrualInfo =>
      'मासिक रक्तस्राव के दौरान गर्भाशय की परत झड़ती है।';

  @override
  String get periodPhaseFollicularInfo =>
      'फॉलिकल विकसित होते हैं और गर्भाशय की परत फिर से बन सकती है।';

  @override
  String get periodPhaseOvulatoryInfo =>
      'इस चरण के आसपास ओव्यूलेशन हो सकता है; कैलेंडर का अनुमान इसकी पुष्टि नहीं कर सकता।';

  @override
  String get periodPhaseLutealInfo =>
      'यह चरण ओव्यूलेशन के बाद आता है; इसकी अवधि और लक्षण अलग-अलग हो सकते हैं।';

  @override
  String get periodPhaseCaveat =>
      'ये विवरण शैक्षिक हैं, निदान या उर्वरता तय करने का तरीका नहीं। स्वास्थ्य संबंधी चिंता पर योग्य चिकित्सक से बात करें।';

  @override
  String get periodSelectedDay => 'चुना हुआ दिन';

  @override
  String get periodEndOnSelectedDay =>
      'इस दिन माहवारी समाप्त हुई के रूप में दर्ज करें';

  @override
  String get periodStartOnSelectedDay =>
      'इस दिन माहवारी शुरू हुई के रूप में दर्ज करें';

  @override
  String get periodAlreadyRecorded => 'यह दिन पहले से दर्ज माहवारी के भीतर है।';

  @override
  String get periodDailyDetailsTitle => 'दैनिक विवरण';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => 'Health Connect से';

  @override
  String get periodFlow => 'रक्तस्राव';

  @override
  String get periodFlowIntensity => 'रक्तस्राव की तीव्रता';

  @override
  String get periodFlowSpotting => 'धब्बे';

  @override
  String get periodFlowLight => 'हल्का';

  @override
  String get periodFlowMedium => 'मध्यम';

  @override
  String get periodFlowHeavy => 'अधिक';

  @override
  String get periodClots => 'थक्के दिखे';

  @override
  String get periodClotsNone => 'कोई नहीं';

  @override
  String get periodClotsSmall => 'छोटे';

  @override
  String get periodClotsMedium => 'मध्यम';

  @override
  String get periodClotsLarge => 'बड़े';

  @override
  String get periodPainLevel => 'दर्द या ऐंठन (0–10)';

  @override
  String get periodNone => 'कुछ नहीं';

  @override
  String get periodSymptoms => 'लक्षण';

  @override
  String get periodCervicalMucus => 'गर्भाशय ग्रीवा का म्यूकस';

  @override
  String get periodMucusDry => 'सूखा';

  @override
  String get periodMucusSticky => 'चिपचिपा';

  @override
  String get periodMucusCreamy => 'क्रीमी';

  @override
  String get periodMucusWatery => 'पानी जैसा';

  @override
  String get periodMucusEggWhite => 'अंडे की सफेदी जैसा';

  @override
  String get periodProduct => 'माहवारी उत्पाद';

  @override
  String get periodProductPad => 'पैड';

  @override
  String get periodProductTampon => 'टैम्पॉन';

  @override
  String get periodProductCup => 'मासिक कप';

  @override
  String get periodProductDisc => 'मासिक डिस्क';

  @override
  String get periodProductOther => 'अन्य';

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
  String get periodCheckProduct => 'उत्पाद जाँचें';

  @override
  String get periodChangeProduct => 'बदलें / खाली करें';

  @override
  String get periodProductChecked => 'जाँचा गया';

  @override
  String get periodProductChanged => 'बदला या खाली किया गया';

  @override
  String get periodPrivateNotes => 'नोट्स';

  @override
  String get periodHealthConnectHint =>
      'चालू होने पर समर्थित रक्तस्राव और गर्भाशय ग्रीवा म्यूकस रिकॉर्ड Health Connect के साथ सिंक हो सकते हैं। नोट्स और अन्य विवरण Jesselicious में ही रहते हैं।';

  @override
  String get periodOptional => 'वैकल्पिक';

  @override
  String get periodNotRecorded => 'दर्ज नहीं';

  @override
  String get periodDaySaved => 'दैनिक विवरण सहेजे गए।';

  @override
  String get periodCycleDetails => 'चक्र विवरण';

  @override
  String get periodCycleNotes => 'चक्र नोट्स';

  @override
  String get periodCycleLength => 'चक्र की अवधि';

  @override
  String periodDays(int days) {
    return '$days दिन';
  }

  @override
  String get periodCycleRecord => 'माहवारी रिकॉर्ड';

  @override
  String get periodStarted => 'शुरू';

  @override
  String get periodEnded => 'समाप्त';

  @override
  String get periodEditCycle => 'चक्र विवरण संपादित करें';

  @override
  String get periodSymptomCramps => 'ऐंठन';

  @override
  String get periodSymptomBloating => 'पेट फूलना';

  @override
  String get periodSymptomHeadache => 'सिरदर्द';

  @override
  String get periodSymptomFatigue => 'थकान';

  @override
  String get periodSymptomLowMood => 'उदास मन';

  @override
  String get periodSymptomNausea => 'मतली';

  @override
  String get periodSymptomBackPain => 'पीठ दर्द';

  @override
  String get periodSymptomBreastTenderness => 'स्तनों में संवेदनशीलता';

  @override
  String get periodSymptomDiarrhea => 'दस्त';

  @override
  String get periodSymptomCravings => 'खाने की तीव्र इच्छा';

  @override
  String get periodSymptomInsomnia => 'नींद में कठिनाई';

  @override
  String get periodSymptomDizziness => 'चक्कर';

  @override
  String get healthLinkReadPeriods => 'माहवारी रिकॉर्ड पढ़ें';

  @override
  String get healthLinkReadPeriodsHint =>
      'अपने अन्य स्वास्थ्य ऐप्स में दर्ज माहवारी आयात करें।';

  @override
  String get healthLinkWritePeriods =>
      'Health Connect के साथ माहवारी साझा करें';

  @override
  String get healthLinkWritePeriodsHint =>
      'Jesselicious के माहवारी रिकॉर्ड Health Connect को भेजें।';

  @override
  String get periodHealthPermissionDenied =>
      'Health Connect की अनुमति नहीं दी गई।';

  @override
  String get healthPeriodSources => 'Jesselicious लॉग · Health Connect';

  @override
  String get periodMarkOngoing => 'जारी मासिक धर्म के रूप में चिह्नित करें';

  @override
  String get periodAverageCycle => 'औसत चक्र अवधि';

  @override
  String get periodOptionalDetails => 'वैकल्पिक जानकारी';

  @override
  String get periodOngoing => 'जारी';

  @override
  String get periodAddEntry => 'नई एंट्री जोड़ें';

  @override
  String get periodAlreadyStarted =>
      'इस दिन माहवारी शुरू होने का रिकॉर्ड पहले से है।';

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
