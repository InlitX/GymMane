// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get languageName => 'Türkçe';

  @override
  String vsLastMonthLabel(String pct) {
    return 'Geçen aya göre %$pct';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Seviye $level · $streak';
  }

  @override
  String get save => 'KAYDET';

  @override
  String get cancel => 'İptal';

  @override
  String get cancelCaps => 'İPTAL';

  @override
  String get deleteCaps => 'SİL';

  @override
  String get done => 'TAMAM';

  @override
  String get set => 'Ayarla';

  @override
  String get home => 'ANA SAYFA';

  @override
  String get progress => 'İLERLEME';

  @override
  String get exercises => 'EGZERSİZLER';

  @override
  String get settings => 'AYARLAR';

  @override
  String get today => 'BUGÜN';

  @override
  String get thisWeek => 'BU HAFTA';

  @override
  String get recommended => 'ÖNERİLEN';

  @override
  String get goal => 'HEDEF';

  @override
  String get volume => 'HACİM';

  @override
  String get setsToday => 'BUGÜNKÜ SETLER';

  @override
  String get prs => 'REKORLAR';

  @override
  String get todaysFocus => 'BUGÜNÜN ODAĞI';

  @override
  String get todaysRoutine => 'BUGÜNÜN PROGRAMI';

  @override
  String get startWorkout => 'ANTRENMANA BAŞLA';

  @override
  String get routines => 'PROGRAMLAR';

  @override
  String get tools => 'ARAÇLAR';

  @override
  String get firstSessionHint => 'Kaslarını seç ve ilk antrenmanını kaydet';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n egzersiz',
      one: '$n egzersiz',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => 'İTİŞ GÜNÜ';

  @override
  String get pullDay => 'ÇEKİŞ GÜNÜ';

  @override
  String get legDay => 'BACAK';

  @override
  String get pushFocus => 'Göğüs · Omuz · Triseps';

  @override
  String get pullFocus => 'Sırt · Biseps · Trapez';

  @override
  String get legFocus => 'Ön bacak · Arka bacak · Kalça';

  @override
  String get train => 'ANTRENMAN';

  @override
  String get step1 => '2 ADIMDAN 1.';

  @override
  String get step2 => '2 ADIMDAN 2.';

  @override
  String get chooseFocus => 'ODAĞINI SEÇ';

  @override
  String get buildSession => 'ANTRENMANINI OLUŞTUR';

  @override
  String get tapMuscles => 'Çalıştırmak istediğin kaslara dokun, ön ve arka.';

  @override
  String get continueBtn => 'DEVAM';

  @override
  String get nothingForFocus => 'Bu odak için egzersiz yok';

  @override
  String get goBackPick =>
      'Geri dön ve kütüphanende egzersizi olan bir kas seç.';

  @override
  String pickedHint(int n) {
    return 'Senin için bir antrenman hazırladık, $n egzersizden birini eklemek veya çıkarmak için dokun.';
  }

  @override
  String get pickAnExercise => 'EGZERSİZ SEÇ';

  @override
  String get searchAllExercises => 'Egzersiz ara…';

  @override
  String get noExercisesMatch => 'Eşleşen egzersiz yok';

  @override
  String get createItInstead => 'Bunun yerine kendi egzersizini oluştur';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n EGZERSİZ',
      one: '$n EGZERSİZ',
    );
    return 'BAŞLA · $_temp0';
  }

  @override
  String get inProgress => 'DEVAM EDİYOR';

  @override
  String get paused => 'DURAKLATILDI';

  @override
  String get last => 'SON';

  @override
  String get rest => 'DİNLENME';

  @override
  String get skip => 'ATLA';

  @override
  String get addSet => '+ SET EKLE';

  @override
  String get finishSession => 'ANTRENMANI BİTİR';

  @override
  String get setDone => 'SET TAMAM';

  @override
  String get nextExercise => 'SONRAKİ EGZERSİZ';

  @override
  String get dropExerciseAction => 'Egzersizi çıkar';

  @override
  String get restOff => 'Kapalı';

  @override
  String get miniRest => 'Rest-pause ve cluster dinlenmesi';

  @override
  String get miniRestHint => 'Rest-pause veya cluster setlerinden önce';

  @override
  String get gymPass => 'Spor salonu kartı';

  @override
  String get gymPassEmpty =>
      'Salonunun kodunu burada sakla, kartı çıkarmadan gir';

  @override
  String get gymPassAdd => 'Kart ekle';

  @override
  String get gymPassScan => 'Kodun fotoğrafını çek';

  @override
  String get gymPassScanHint => 'Telefonunun kamerasıyla';

  @override
  String get gymPassPhoto => 'Bir fotoğraftan veya ekran görüntüsünden';

  @override
  String get gymPassPhotoHint =>
      'Örneğin salonunun uygulamasından bir ekran görüntüsü';

  @override
  String get gymPassType => 'Numarayı yaz';

  @override
  String get gymPassTypeHint => 'Barkodlar için: altında yazan numara';

  @override
  String get gymPassNotFound =>
      'Bu görselde QR kod yok. Daha net bir tane dene ya da numarayı yaz.';

  @override
  String get gymPassName => 'Salon adı';

  @override
  String get gymPassDefaultName => 'Salonum';

  @override
  String get gymPassCode => 'Kod';

  @override
  String get gymPassFormat => 'Kod türü';

  @override
  String get gymPassInvalid => 'Bu numara bu kod türüne uymuyor';

  @override
  String get gymPassShowHint => 'Okuyucuya tut. Parlaklık kendiliğinden artar.';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => 'Kart silindi';

  @override
  String get gymPassEdit => 'Kartı düzenle';

  @override
  String get gymPassShow => 'Girişte göster';

  @override
  String get gymPassPrivate =>
      'Sadece telefonunda kalır. Hiçbir şey yüklenmez.';

  @override
  String get gymPassColor => 'Renk';

  @override
  String get gymPassRescan => 'Kodu yeniden oku';

  @override
  String get gymPassReading => 'Kod okunuyor…';

  @override
  String get gymPassSettingHint => 'Spor salonu kartın profilinde';

  @override
  String get gymPassMember => 'Üye';

  @override
  String get widgetHintActivity => 'Antrenman günlerinin haritası';

  @override
  String get widgetHintStats => 'Bu haftanın serisi, hacmi ve antrenmanları';

  @override
  String get widgetHintBody => 'Çalıştırdığın kaslar';

  @override
  String get widgetHintToday => 'Bir bakışta: bugün antrenman yaptın mı?';

  @override
  String get widgetHintWeek => 'Haftalık planın, gün gün';

  @override
  String get supportHintBug => 'Neyin bozulduğunu GitHub\'da anlat';

  @override
  String get supportHintFeature => 'Uygulama için bir fikir öner';

  @override
  String get supportHintStar => 'Daha çok kişinin bulmasına yardım eder';

  @override
  String get supportHintCoffee =>
      'Geliştirmeyi destekler. Ücretsiz ve reklamsız';

  @override
  String get bodyweightNoteHint =>
      'Not ekle: nasıl hissediyorsun, neyi deniyorsun… (isteğe bağlı)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Bu egzersizde $unit kullan';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'TEKRAR';

  @override
  String weightCol(String unit) {
    return 'AĞIRLIK ($unit)';
  }

  @override
  String get repsTitle => 'TEKRAR';

  @override
  String weightTitle(String unit) {
    return 'AĞIRLIK ($unit)';
  }

  @override
  String get sessionComplete => 'ANTRENMAN KAYDEDİLDİ';

  @override
  String get finishHeadlinePr => 'Yeni kişisel rekor';

  @override
  String get finishHeadlineGoal => 'Haftalık hedefe ulaşıldı';

  @override
  String get finishHeadlineStreak => 'Seri devam ediyor';

  @override
  String get finishHeadlineDefault => 'Bir antrenman daha tamam';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs egzersizde',
      one: 'bir egzersizde',
    );
    return '$_temp0 her zamankinden daha fazla kaldırdın. Artık kayıtlarda.';
  }

  @override
  String get finishBodyGoal =>
      'Bu hafta planladığın antrenman sayısına ulaştın.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak gün üst üste. En zor kısmı bırakmamak.';
  }

  @override
  String get finishBodyDefault =>
      'Kaydedildi ve hesaba katıldı. İlerlemenin sırrı istikrar.';

  @override
  String get vsLastTime => 'SON SEFERE GÖRE';

  @override
  String get firstTime => 'İlk kayıt';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yeni rekor',
      one: '$n yeni rekor',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'SÜRE';

  @override
  String get setsCaps => 'SETLER';

  @override
  String exerciseXofY(int i, int n) {
    return 'EGZERSİZ $i / $n';
  }

  @override
  String get decrease => 'Azalt';

  @override
  String get increase => 'Artır';

  @override
  String markSet(int n) {
    return 'Set $n tamamlandı olarak işaretle';
  }

  @override
  String get pauseWorkout => 'Antrenmanı duraklat';

  @override
  String get resumeWorkout => 'Antrenmana devam et';

  @override
  String get discardTitle => 'Antrenman silinsin mi?';

  @override
  String get discardBody => 'Bu antrenmandaki setlerin kaybolacak.';

  @override
  String get keepTraining => 'Antrenmana devam et';

  @override
  String get discard => 'Sil';

  @override
  String get notifRestChannel => 'Dinlenme zamanlayıcısı';

  @override
  String get notifRestChannelWhy =>
      'Setler arasındaki dinlenme süren bittiğinde haber verir';

  @override
  String get notifAlertChannel => 'Dinlenme zamanlayıcısı (uyarı)';

  @override
  String get notifAlertChannelWhy =>
      'Dinlenmen biter bitmez bir bildirim gösterir';

  @override
  String get restOverTitle => 'Dinlenme bitti';

  @override
  String get restOverBody => 'Devam, sıradaki set seni bekliyor.';

  @override
  String get allTimeSessions => 'ANTRENMANLAR';

  @override
  String get allTimeTime => 'SÜRE';

  @override
  String get allTimeSets => 'SETLER';

  @override
  String get consistency => 'İSTİKRAR';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n antrenman kaydedildi',
      one: '$n antrenman kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '$n günlük seri';
  }

  @override
  String get bodyweight => 'VÜCUT AĞIRLIĞI';

  @override
  String get logBodyweight => 'KİLOYU KAYDET';

  @override
  String get trackWeight => 'Kilonun zaman içindeki değişimini takip et';

  @override
  String get muscleMap => 'KAS HARİTASI';

  @override
  String get bodyMap => 'Vücut haritası';

  @override
  String get days7 => '7 G';

  @override
  String get days30 => '30 G';

  @override
  String get days90 => '90 G';

  @override
  String get days365 => '1 Y';

  @override
  String get daysAll => 'Tümü';

  @override
  String get weeklyAvgTitle => 'Haftalık ortalama';

  @override
  String weekOfDate(String date) {
    return '$date haftası';
  }

  @override
  String weightChangeRange(String change) {
    return 'Bu dönemde $change';
  }

  @override
  String get heatLow => 'Çalıştırılmadı';

  @override
  String get heatHigh => 'Maksimum hacim';

  @override
  String get muscleMapEmpty =>
      'Bir antrenman kaydet, vücudun burada renklenmeye başlasın.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint =>
      'Ne kadar çalıştığını görmek için bir kasa dokun.';

  @override
  String muscleMapBehind(String names) {
    return 'Geride: $names';
  }

  @override
  String ofTarget(int pct) {
    return 'Hedefin %$pct\'si';
  }

  @override
  String get muscleSplit => 'KAS DAĞILIMI';

  @override
  String get personalRecords => 'KİŞİSEL REKORLAR';

  @override
  String get strength1rm => 'GÜÇ · TAH. 1RM';

  @override
  String get strengthEmpty =>
      'Bir egzersizi iki kez kaydet, güç eğrisi burada görünsün.';

  @override
  String oneRmEst(String w) {
    return 'Tah. 1RM: $w';
  }

  @override
  String get restDayShort => 'Dinlenme günü';

  @override
  String get restDay => 'Dinlenme günü, kayıt yok.';

  @override
  String get delete => 'Sil';

  @override
  String get deleteEntry => 'Bu kayıt silinsin mi?';

  @override
  String deleteEntryBody(String name) {
    return '“$name” bu günden, rekorlarından ve grafiklerinden kaldırılacak.';
  }

  @override
  String get bodyweightHistory => 'GEÇMİŞ';

  @override
  String get exercisesCaps => 'EGZERSİZLER';

  @override
  String get timeCaps => 'SÜRE';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Kütüphanende $n egzersiz',
      one: 'Kütüphanende $n egzersiz',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Egzersiz ara';

  @override
  String get muscleFilter => 'KAS';

  @override
  String get levelFilter => 'SEVİYE';

  @override
  String get kindLabel => 'TÜR';

  @override
  String get kindStrength => 'Kuvvet';

  @override
  String get kindCalisthenics => 'Kalistenik';

  @override
  String get kindCardio => 'Kardiyo';

  @override
  String get kindStretch => 'Esneme';

  @override
  String get newExercise => 'YENİ EGZERSİZ';

  @override
  String get exerciseName => 'Egzersiz adı';

  @override
  String get equipmentLabel => 'EKİPMAN';

  @override
  String get addExercise => 'EGZERSİZ EKLE';

  @override
  String get advanced => 'İLERİ';

  @override
  String get demoMedia => 'DEMO';

  @override
  String get addMedia => 'Medya ekle';

  @override
  String get mediaHint => 'Görsel, GIF veya video';

  @override
  String get changeMedia => 'Değiştir';

  @override
  String get videoSelected => 'Video seçildi';

  @override
  String get favouritesOnly => 'Favoriler';

  @override
  String get noFavouritesYet => 'Henüz favori yok';

  @override
  String get noFavouritesHint =>
      'Burada tutmak için egzersizin yıldızına dokun.';

  @override
  String get clearFilters => 'Filtreleri temizle';

  @override
  String get quickAddAmount => 'Ne kadar yediğin';

  @override
  String get homeCardsTitle => 'Ana sayfa kartları';

  @override
  String get homeCardsHint => 'Açtığın şeyler ana sayfada görünür';

  @override
  String get homeCardFocus => 'Bugün';

  @override
  String get homeCardSteps => 'Adımlar';

  @override
  String get homeCardWeek => 'Bu hafta';

  @override
  String get homeCardRoutines => 'Rutinler';

  @override
  String get homeCardRecommended => 'Önerilenler';

  @override
  String get textSizeSetting => 'Metin boyutu';

  @override
  String get textSizeSmall => 'Küçük';

  @override
  String get textSizeNormal => 'Normal';

  @override
  String get textSizeLarge => 'Büyük';

  @override
  String get textSizeHint => 'Telefonunun metin boyutuna ek olarak';

  @override
  String get calmMotionSetting => 'Animasyonları azalt';

  @override
  String get calmMotionHint => 'Ekranlar kaymadan açılır';

  @override
  String get dishArchive => 'Arşivle';

  @override
  String get dishUnarchive => 'Geri yükle';

  @override
  String get dishArchivedToast => 'Yemek arşivlendi';

  @override
  String get filterShowLabel => 'Göster';

  @override
  String get noExercisesFound => 'Egzersiz bulunamadı';

  @override
  String get noExercisesHint =>
      'Farklı bir arama dene veya filtreleri temizle.';

  @override
  String get personalRecord => 'KİŞİSEL REKOR';

  @override
  String get history => 'GEÇMİŞ';

  @override
  String get noHistory =>
      'Henüz antrenman kaydı yok. Geçmiş oluşturmak için bu egzersizi yap.';

  @override
  String get notes => 'NOTLAR';

  @override
  String get notePlaceholder => 'İpuçları, kurulum, nasıl hissettirdi…';

  @override
  String notHere(String gear, String place) {
    return '$place konumunda $gear yok';
  }

  @override
  String get notHereWhy =>
      'Bugün gerçekten kullanabileceğin bir şeyle değiştir.';

  @override
  String get altHere => 'BURADA YAPABİLECEKLERİN';

  @override
  String get places => 'YERLERİM';

  @override
  String get placesHint =>
      'Her yerde hangi ekipmanların bulunduğunu belirt; kütüphanede yalnızca orada yapabileceğin egzersizler gösterilir.';

  @override
  String get placeAll => 'Her yerde';

  @override
  String get placeNew => 'Yeni yer';

  @override
  String get placeNamePlaceholder => 'Ev, spor salonu, park…';

  @override
  String get placeGearLabel => 'MEVCUT EKİPMAN';

  @override
  String placeExercises(int n) {
    return 'Burada $n egzersiz';
  }

  @override
  String get placeEmptyTitle => 'Nerede olursan ol antrenman yap';

  @override
  String get placeEmptyBody =>
      'Bir yer, orada bulunan ekipmanların listesidir. Başlamak için birini seç; daha sonra düzenleyebilirsin.';

  @override
  String get placeDeleteTitle => 'Yeri sil';

  @override
  String get placeDeleteBody =>
      'Yalnızca yer silinir. Egzersizlerin ve antrenmanların kalır.';

  @override
  String get placeGym => 'Spor salonu';

  @override
  String get placeHome => 'Ev';

  @override
  String get placeOutdoors => 'Açık hava';

  @override
  String get placeFilterLabel => 'YER';

  @override
  String get noGearOnly => 'Ekipmansız';

  @override
  String placeActive(String name) {
    return '$name konumunda antrenman';
  }

  @override
  String get journal => 'GÜNLÜK';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n not',
      one: '1 not',
      zero: 'Not yok',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Not';

  @override
  String get noteKindPlan => 'Plan';

  @override
  String get noteKindDone => 'Başarı';

  @override
  String get noteKindPain => 'Rahatsızlık';

  @override
  String get noteFilterAll => 'Tümü';

  @override
  String get newNote => 'Yeni not';

  @override
  String get editNote => 'Notu düzenle';

  @override
  String get addNote => 'NOT EKLE';

  @override
  String get noteEmptyTitle => 'Henüz hiçbir şey yazılmadı';

  @override
  String get noteEmptyBody =>
      'İpuçları, bir sonraki plan, antrenmanın nasıl hissettirdiği. Istersen fotoğraf veya video ile.';

  @override
  String get noteNoneForExercise => 'Bu egzersiz için henüz not yok.';

  @override
  String get noteKindLabel => 'TÜR';

  @override
  String get noteTextLabel => 'NOT';

  @override
  String get noteDateLabel => 'TARİH';

  @override
  String get noteExerciseLabel => 'EGZERSİZ';

  @override
  String get noteMediaLabel => 'FOTOĞRAF VE VİDEO';

  @override
  String get noteGeneral => 'Egzersiz yok';

  @override
  String get noteAttach => 'Ekle';

  @override
  String get noteRemoveMedia => 'Eki kaldır';

  @override
  String get deleteNoteTitle => 'Notu sil';

  @override
  String get deleteNoteBody => 'Not ve tüm ekleri kalıcı olarak silinir.';

  @override
  String get noteToday => 'Bugün';

  @override
  String get noteYesterday => 'Dün';

  @override
  String get noteAllNotes => 'Tüm notlar';

  @override
  String get noteCalendar => 'Takvim';

  @override
  String get noteNoneOnDay => 'Bu gün hiçbir şey yazılmadı';

  @override
  String get noteAddOnDay => 'Bu güne not ekle';

  @override
  String get notePrevMonth => 'Önceki ay';

  @override
  String get noteNextMonth => 'Sonraki ay';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bu ay $n not',
      one: 'Bu ay 1 not',
      zero: 'Bu ay not yok',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'ÖLÇÜLER';

  @override
  String get measuresHint =>
      'Boyundan baldıra: yalnızca barı değil, vücudundaki değişimi de izle.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ölçüm',
      one: '1 ölçüm',
      zero: 'Ölçüm yok',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Henüz ölçülmedi';

  @override
  String get measureHistory => 'GEÇMİŞ';

  @override
  String get measureNeck => 'Boyun';

  @override
  String get measureShoulders => 'Omuzlar';

  @override
  String get measureChest => 'Göğüs';

  @override
  String get measureArm => 'Kol';

  @override
  String get measureForearm => 'Ön kol';

  @override
  String get measureWaist => 'Bel';

  @override
  String get measureHips => 'Kalça';

  @override
  String get measureThigh => 'Uyluk';

  @override
  String get measureCalf => 'Baldır';

  @override
  String get measureBodyfat => 'Vücut yağı';

  @override
  String get timeline => 'ZAMAN ÇİZELGESİ';

  @override
  String get hidePhotos => 'Fotoğrafları gizle';

  @override
  String get showPhotos => 'Fotoğrafları göster';

  @override
  String get timelineHint =>
      'Aynı poz, aynı yer, aynı ışık. Bir yıl sonra inanamayacaksın.';

  @override
  String get timelineEmptyTitle => 'İlk fotoğrafın takibi başlatır';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fotoğraf',
      one: '1 fotoğraf',
      zero: 'Fotoğraf yok',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Ön';

  @override
  String get poseSide => 'Yan';

  @override
  String get poseBack => 'Arka';

  @override
  String get photoEvery => 'HATIRLAT';

  @override
  String photoEveryDays(int n) {
    return 'Her $n günde';
  }

  @override
  String get photoEveryOff => 'Asla';

  @override
  String get timelineEvery => 'ŞU ARALIKLA GRUPLA';

  @override
  String get custom => 'Özel';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sonraki fotoğraf $n gün sonra',
      one: 'Sonraki fotoğraf yarın',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Fotoğraf zamanı: bugün çek';

  @override
  String get addTodayPhotos => 'BUGÜNÜN FOTOĞRAFLARINI EKLE';

  @override
  String posePhoto(String pose) {
    return '$pose fotoğrafı';
  }

  @override
  String get compare => 'KARŞILAŞTIR';

  @override
  String get compareNeedTwo =>
      'Aynı pozu iki farklı günde çek, burada karşılaştırabilirsin.';

  @override
  String dayNumber(int n) {
    return 'Gün $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün arayla',
      one: '1 gün arayla',
      zero: 'Aynı gün',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Bu günü sil';

  @override
  String get deleteDayBody => 'Bu günün fotoğrafları da kalıcı olarak silinir.';

  @override
  String get timelinePhotos => 'Fotoğraflar';

  @override
  String get timelineBody => 'Kas haritası';

  @override
  String get timelineBodyEmpty =>
      'Bir antrenman kaydet, kas haritan burada dolmaya başlasın, fotoğrafa gerek yok.';

  @override
  String get timelineBodyHint =>
      'Kendi setlerinden oluşturulur, internete hiçbir şey yüklenmez.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n antrenman',
      one: '1 antrenman',
      zero: 'Antrenman yok',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'İlerleme fotoğrafları';

  @override
  String get notifPhotoChannelWhy =>
      'Bir sonraki ilerleme fotoğrafının zamanı geldiğinde hatırlatır.';

  @override
  String get notifPhotoTitle => 'İlerleme fotoğrafı zamanı';

  @override
  String notifPhotoBody(int n) {
    return 'Sonuncudan beri $n gün. Aynı poz, aynı ışık.';
  }

  @override
  String get share => 'PAYLAŞ';

  @override
  String get sharePick => 'Ne göstermek istiyorsun?';

  @override
  String get shareStreak => 'Seri ve istikrar';

  @override
  String get shareBody => 'Çalıştırılan kaslar';

  @override
  String get shareCompare => 'Önce / sonra';

  @override
  String get shareHint =>
      'Kart telefonunda oluşturulur. Nereye göndereceğini seçene kadar hiçbir şey dışarı çıkmaz.';

  @override
  String get shareFailed => 'Kart oluşturulamadı';

  @override
  String get shareWeekOf => 'SON 7 GÜN';

  @override
  String get shareStreakLabel => 'GÜN ÜST ÜSTE';

  @override
  String get shareSessionsLabel => 'ANTRENMANLAR';

  @override
  String get shareVolumeLabel => 'HACİM';

  @override
  String get restForExercise => 'BU EGZERSİZ İÇİN DİNLENME';

  @override
  String get restUsingDefault => 'Varsayılan süre kullanılıyor';

  @override
  String get restCustom => 'Sadece bunun için';

  @override
  String get setType => 'SET TÜRÜ';

  @override
  String get setTypeNormal => 'Çalışma';

  @override
  String get setTypeWarmup => 'Isınma';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeFailure => 'Tükenişe kadar';

  @override
  String get addWarmup => 'ISINMA';

  @override
  String platesPerSide(String plates) {
    return 'Her taraf: $plates';
  }

  @override
  String get howTo => 'NASIL YAPILIR';

  @override
  String get similar => 'BENZER';

  @override
  String get primaryLabel => 'BİRİNCİL';

  @override
  String get secondaryLabel => 'İKİNCİL';

  @override
  String get none => 'Yok';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n set',
      one: '$n set',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v hacim';
  }

  @override
  String get weeklyPlan => 'HAFTALIK PLAN';

  @override
  String get yourRoutines => 'PROGRAMLARIN';

  @override
  String get noRoutines =>
      'Henüz program yok. Bir tane oluştur ve egzersizlerini ekle.';

  @override
  String get newRoutine => 'YENİ PROGRAM';

  @override
  String get routineName => 'Program adı';

  @override
  String get schedule => 'TAKVİM';

  @override
  String get addFromList => 'Aşağıdaki listeden egzersiz ekle.';

  @override
  String get addExercises => 'Egzersiz ekle';

  @override
  String get deleteRoutine => 'Bu program silinsin mi?';

  @override
  String exercisesWithCount(int n) {
    return 'EGZERSİZLER · $n';
  }

  @override
  String setDay(String day) {
    return '$day AYARLA';
  }

  @override
  String get newRoutineName => 'Yeni program';

  @override
  String get dragToReorder =>
      'Sıralamak için noktalı tutamacı sürükle, antrenman sırası budur.';

  @override
  String reorderHandle(String name) {
    return '$name yeniden sırala';
  }

  @override
  String get removeFromRoutine => 'Programdan kaldır';

  @override
  String get dropExercise => 'Bu egzersiz çıkarılsın mı?';

  @override
  String dropExerciseBody(String name) {
    return '“$name” bu antrenmandan çıkarılacak. Kaydedilen hiçbir şey kaybolmaz.';
  }

  @override
  String get drop => 'Çıkar';

  @override
  String get resetData => 'Tüm verilerimi sil';

  @override
  String get resetTitle => 'Her şey silinsin mi?';

  @override
  String get resetBody =>
      'Antrenmanlar, rekorlar, programlar, notlar ve profil silinecek. Bu işlem geri alınamaz: gerekebilecekse önce bir yedek dışa aktar.';

  @override
  String get resetConfirm => 'Her şeyi sil';

  @override
  String get resetDone => 'Tüm veriler silindi';

  @override
  String get support => 'DESTEK';

  @override
  String get reportBug => 'Hata bildir';

  @override
  String get requestFeature => 'Özellik öner';

  @override
  String get starOnGithub => 'GitHub\'da yıldızla';

  @override
  String get buyCoffee => 'Bana kahve ısmarla';

  @override
  String get cantOpenLink => 'Bağlantı açılamadı';

  @override
  String get theme => 'Tema';

  @override
  String get darkTheme => 'Koyu';

  @override
  String get lightTheme => 'Açık';

  @override
  String get amoledTheme => 'AMOLED siyah';

  @override
  String get editDuration => 'Antrenman süresi';

  @override
  String get sessionName => 'Antrenman adı';

  @override
  String get nameWorkout => 'Ad ver';

  @override
  String get sessionNameHint => 'örn. Bacak, İtiş, Tüm vücut';

  @override
  String get secondaryPickHint =>
      'Bu hareketin çalıştırdığı diğer kaslara dokun.';

  @override
  String get languageLabel => 'Dil';

  @override
  String get unitsLabel => 'Birimler';

  @override
  String get restTimer => 'Dinlenme zamanlayıcısı';

  @override
  String get alarmBlockedTitle => 'Bildirimler kapalı';

  @override
  String get alarmBlockedBody => 'Ekran kilitliyken dinlenme alarmı çalmaz';

  @override
  String get alarmBlockedAction => 'AÇ';

  @override
  String get alarmSound => 'Alarm sesi';

  @override
  String get alarmDefaultName => 'Varsayılan';

  @override
  String get alarmSoundHint => 'Kendi sesini kullan, en fazla 15 saniye';

  @override
  String get alarmChoose => 'Ses seç…';

  @override
  String get alarmPreview => 'Geçerli sesi çal';

  @override
  String get alarmReset => 'Varsayılana sıfırla';

  @override
  String get alarmTooLong => 'Bu ses 15 saniyeden uzun';

  @override
  String get alarmInvalid => 'Bu ses dosyası okunamadı';

  @override
  String alarmChanged(String name) {
    return 'Alarm sesi “$name” olarak ayarlandı';
  }

  @override
  String get alarmChangedDefault => 'Varsayılan sese dönüldü';

  @override
  String get addActivityWidget => 'Etkinlik widget\'ı ekle';

  @override
  String get addStatsWidget => 'İstatistik widget\'ı ekle';

  @override
  String get pinUnsupported => 'Başlatıcının widget menüsünden ekle';

  @override
  String get background => 'Arka plan';

  @override
  String get bgNone => 'Yok';

  @override
  String get bgDots => 'Noktalar';

  @override
  String get bgGrid => 'Izgara';

  @override
  String get exportCsv => 'Antrenmanları dışa aktar (CSV)';

  @override
  String get exportBackup => 'Yedeği dışa aktar (ZIP)';

  @override
  String get importBackup => 'Yedeği içe aktar';

  @override
  String get importHint =>
      'GymMane\'den dışa aktarılmış bir .zip (veya eski .json) yedeği seç. Medya dâhil mevcut verilerinin üzerine yazılacak.';

  @override
  String get import => 'İçe aktar';

  @override
  String get chooseFile => 'Dosya seç';

  @override
  String get importFromApp => 'Başka bir uygulamadan içe aktar';

  @override
  String get importUnknownFormat =>
      'Bu dosya tarih, egzersiz, tekrar ve ağırlık sütunlarını içermeli';

  @override
  String get importZipNoWeights => 'Bu zip içinde ağırlık dosyası yok';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kilo kaydı içe aktarıldı',
      one: '$n kilo kaydı içe aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Bu dosya okunamadı';

  @override
  String get importUnitTitle => 'Bu dosya hangi birimi kullanıyor?';

  @override
  String get importUnitBody => 'Bu dışa aktarma ağırlık birimini belirtmiyor.';

  @override
  String get importNothing => 'İçe aktarılacak yeni bir şey yok';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n antrenman içe aktarıldı',
      one: '$n antrenman içe aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'GymMane hakkında';

  @override
  String get yourProfile => 'PROFİLİN';

  @override
  String get autofills => 'Hesaplayıcılardaki bilgileri otomatik doldurur';

  @override
  String get onbUnitsWhy =>
      'Ağırlıklar, ölçüler ve mesafeler için. Ayarlar\'dan istediğin zaman değiştirebilirsin.';

  @override
  String get nameLabel => 'AD';

  @override
  String get sexLabel => 'CİNSİYET';

  @override
  String get macroProtein => 'PROTEİN';

  @override
  String get macroCarbs => 'KARBONHİDRAT';

  @override
  String get macroFat => 'YAĞ';

  @override
  String get male => 'Erkek';

  @override
  String get female => 'Kadın';

  @override
  String get ageLabel => 'YAŞ';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'BOY';

  @override
  String get weightLabel => 'KİLO';

  @override
  String get weeklyGoal => 'HAFTALIK HEDEF';

  @override
  String get activityLabel => 'AKTİVİTE';

  @override
  String get addPhoto => 'Fotoğraf ekle';

  @override
  String get removePhoto => 'Fotoğrafı kaldır';

  @override
  String get takePhoto => 'Fotoğraf çek';

  @override
  String get chooseGallery => 'Galeriden seç';

  @override
  String get backupImported => 'Yedek içe aktarıldı';

  @override
  String get backupFailed => 'Bu yedek okunamadı';

  @override
  String get nothingToExport =>
      'Henüz dışa aktarılacak bir şey yok: önce bir antrenman kaydet';

  @override
  String calculatorsCount(int n) {
    return 'Antrenmanın için $n hesaplayıcı';
  }

  @override
  String get result => 'SONUÇ';

  @override
  String get weightLifted => 'KALDIRILAN AĞIRLIK';

  @override
  String get repsPerformed => 'YAPILAN TEKRAR';

  @override
  String get neck => 'BOYUN';

  @override
  String get waist => 'BEL';

  @override
  String get hip => 'KALÇA (kadınlar)';

  @override
  String get targetWeight => 'HEDEF AĞIRLIK';

  @override
  String get workingWeight => 'ÇALIŞMA AĞIRLIĞI';

  @override
  String get activityLevel => 'AKTİVİTE SEVİYESİ';

  @override
  String get barWeight => 'BAR AĞIRLIĞI';

  @override
  String get perSide => 'HER TARAF';

  @override
  String get justTheBar => 'Sadece bar.';

  @override
  String perSideCount(int n) {
    return 'Her taraf × $n';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'VKİ';

  @override
  String get toolNameCal => 'Kalori';

  @override
  String get toolNameBf => 'Vücut yağı';

  @override
  String get toolNamePlate => 'Plakalar';

  @override
  String get toolNameWarmup => 'Isınma';

  @override
  String get toolTitleRm => '1RM hesaplayıcı';

  @override
  String get toolTitleBmi => 'VKİ hesaplayıcı';

  @override
  String get toolTitleCal => 'Kalori ve makrolar';

  @override
  String get toolTitleBf => 'Vücut yağı %';

  @override
  String get toolTitlePlate => 'Plaka hesaplayıcı';

  @override
  String get toolTitleWarmup => 'Isınma setleri';

  @override
  String get toolHintRm => 'Tahmini 1 tekrar maksimumu (Epley formülü)';

  @override
  String get toolHintCal => 'Tahmini günlük kilo koruma kalorisi';

  @override
  String get toolHintBf => 'ABD Donanması yöntemine göre tahmin';

  @override
  String get toolHintPlate => 'Toplam bar ağırlığı';

  @override
  String get toolHintWarmup => 'Hedef çalışma ağırlığı';

  @override
  String get toolDescRm => 'Tahmini tek tekrar maksimumu';

  @override
  String get toolDescBmi => 'Vücut kitle indeksi';

  @override
  String get toolDescCal => 'Kalori ve makrolar';

  @override
  String get toolDescBf => 'Vücut yağ oranı';

  @override
  String get toolDescPlate => 'Bar plakası hesaplayıcı';

  @override
  String get toolDescWarmup => 'Kademeli ısınma setleri';

  @override
  String get bmiUnderweight => 'Düşük kilo';

  @override
  String get bmiNormal => 'Normal kilo';

  @override
  String get bmiOverweight => 'Fazla kilo';

  @override
  String get bmiObese => 'Obez';

  @override
  String get actSedentary => 'Hareketsiz';

  @override
  String get actLight => 'Hafif';

  @override
  String get actActive => 'Aktif';

  @override
  String get actModerate => 'Orta';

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
  String get muscleChest => 'Göğüs';

  @override
  String get muscleBack => 'Sırt';

  @override
  String get muscleLowerBack => 'Bel';

  @override
  String get muscleShoulders => 'Omuzlar';

  @override
  String get muscleBiceps => 'Biseps';

  @override
  String get muscleTriceps => 'Triseps';

  @override
  String get muscleForearm => 'Ön kol';

  @override
  String get muscleTrapezius => 'Trapez';

  @override
  String get muscleAbdomen => 'Karın';

  @override
  String get muscleObliques => 'Yan karın';

  @override
  String get muscleQuads => 'Ön bacak';

  @override
  String get muscleHamstrings => 'Arka bacak';

  @override
  String get muscleGlutes => 'Kalça';

  @override
  String get muscleCalves => 'Baldır';

  @override
  String get mgChest => 'Göğüs';

  @override
  String get mgBack => 'Sırt';

  @override
  String get mgLegs => 'Bacaklar';

  @override
  String get mgShoulders => 'Omuzlar';

  @override
  String get mgArms => 'Kollar';

  @override
  String get mgCore => 'Merkez bölge';

  @override
  String get equipBarbell => 'Bar';

  @override
  String get equipDumbbell => 'Dambıl';

  @override
  String get equipCable => 'Kablo';

  @override
  String get equipMachine => 'Makine';

  @override
  String get equipBodyweight => 'Vücut ağırlığı';

  @override
  String get equipWeighted => 'Ağırlıklı';

  @override
  String get equipBand => 'Direnç bandı';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Halkalar';

  @override
  String get equipOther => 'Diğer';

  @override
  String get diffBeginner => 'Başlangıç';

  @override
  String get diffAdvanced => 'İleri';

  @override
  String get diffIntermediate => 'Orta seviye';

  @override
  String get about => 'HAKKINDA';

  @override
  String version(String v) {
    return 'Sürüm $v';
  }

  @override
  String get freeForever => 'Sonsuza kadar ücretsiz';

  @override
  String get freeForeverWhy => 'Abonelik yok, reklam yok, ücret duvarı yok.';

  @override
  String get fullyOffline => '%100 çevrimdışı';

  @override
  String get fullyOfflineWhy =>
      'Hesap yok, sunucu yok. Antrenman verilerin bu telefondan asla çıkmaz.';

  @override
  String get yoursToTake => 'Verilerin sana ait';

  @override
  String get yoursToTakeWhy =>
      'İstediğin zaman CSV olarak dışa aktar ve her şeyi tek dokunuşla sil.';

  @override
  String get whatsInside => 'İÇERİK';

  @override
  String exercisesInside(int n) {
    return '$n egzersiz';
  }

  @override
  String get exercisesInsideWhy =>
      'Her birinde animasyon ve adım adım talimat var.';

  @override
  String get calculatorsInside => '12 hesaplayıcı';

  @override
  String get calculatorsInsideWhy =>
      '1RM, plakalar, VKİ, kalori, vücut yağı, FFMI, ısınma, RPE\'ye göre ağırlık ve DOTS ile Wilks güç puanları, hepsi yayımlanmış formüllere dayanır.';

  @override
  String get mathInside => 'Şeffaf hesaplamalar';

  @override
  String get mathInsideWhy =>
      'Hacim, rekorlar ve seriler kendi setlerinden hesaplanır. Buradaki hiçbir şey göstermelik değil.';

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
  String get streakCaps => 'SERİ';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'gün',
      one: 'gün',
    );
    return '$_temp0';
  }

  @override
  String get reset => 'SIFIRLA';

  @override
  String get welcomeKicker => 'HOŞ GELDİN';

  @override
  String get welcomeBlurb =>
      'Her şey telefonunda kalır. Hesap yok, internet yok, ödeme yok.';

  @override
  String get welcomeStart => 'BAŞLA';

  @override
  String onbStep(int i, int n) {
    return 'ADIM $i / $n';
  }

  @override
  String get onbNameTitle => 'Sana nasıl hitap edelim?';

  @override
  String get onbNameHint => 'Adın';

  @override
  String get onbPhotoAdd => 'Fotoğraf ekle';

  @override
  String get onbPhotoChange => 'Fotoğrafı değiştir';

  @override
  String get onbPhotoTitle => 'Profiline bir yüz ekle';

  @override
  String get onbPhotoWhy =>
      'İsteğe bağlı. Telefonunda kalır ve profilinden istediğin zaman değiştirebilirsin.';

  @override
  String get onbPhotoLater => 'SONRA';

  @override
  String get onbNameWhy =>
      'Yalnızca sana hitap etmek için kullanılır. Telefonundan asla çıkmaz.';

  @override
  String get onbBodyTitle => 'Birkaç bilgi';

  @override
  String get onbBodyWhy =>
      'Hesaplayıcılarda kullanılır. Ayarlar\'dan istediğin zaman değiştirebilirsin.';

  @override
  String get onbGoalTitle => 'Ne sıklıkla antrenman yapıyorsun?';

  @override
  String get onbGoalWhy =>
      'Haftalık hedef halkasını belirler. İddialı değil, gerçekçi ol.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Haftada $n antrenman',
      one: 'Haftada $n antrenman',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Kilo mu pound mu?';

  @override
  String get next => 'İLERİ';

  @override
  String get back => 'GERİ';

  @override
  String get skip2 => 'Atla';

  @override
  String get madeWithLoveBy => 'SEVGİYLE GELİŞTİREN';

  @override
  String get sourceCode => 'KAYNAK KODU';

  @override
  String get suggested => 'ÖNERİLEN';

  @override
  String get results => 'SONUÇLAR';

  @override
  String get noMatches => 'Bu aramayla eşleşen egzersiz yok.';

  @override
  String get tapToEdit =>
      'Bir kaydı düzeltmek için kaleme, silmek için çöp kutusuna dokun.';

  @override
  String get editEntry => 'Düzenle';

  @override
  String get editEntryHint =>
      'Herhangi bir setin tekrarını veya ağırlığını düzelt.';

  @override
  String get removeSet => 'Seti sil';

  @override
  String get continueWorkout => 'DEVAM ET';

  @override
  String get continueWorkoutBody =>
      'Antrenman yeniden devam ediyor durumuna alınır ve tamamlanan setler korunur. Tekrar bitirdiğinde ilk tarihine kaydedilir.';

  @override
  String get addBodyWidget => 'Kas haritası widget\'ı ekle';

  @override
  String get repsOnly => 'Sadece tekrar';

  @override
  String get repsOnlyHint => 'Bu egzersizi ağırlıksız kaydet.';

  @override
  String get eachSide => 'Her taraf';

  @override
  String get eachSideHint =>
      'Süre her taraf için bir kez işler, dinlenme ikisinden sonra başlar.';

  @override
  String get useDefaultArt => 'Varsayılan görsele dön';

  @override
  String daysShort(int n) {
    return '$n g';
  }

  @override
  String get focusCard => 'Bugünün odağı';

  @override
  String get autoAdvance => 'Otomatik sonraki egzersize geç';

  @override
  String get keepScreenOn => 'Antrenman sırasında ekranı açık tut';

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
  String get lockWorkout => 'Ekranı kilitle';

  @override
  String get unlockWorkout => 'Kilidi aç';

  @override
  String get holdToUnlock => 'Açmak için basılı tut';

  @override
  String get liveChannel => 'Devam eden antrenman';

  @override
  String get liveChannelWhy =>
      'Antrenman sırasında mevcut egzersizi, seti ve dinlenme sayacını gösterir';

  @override
  String liveSet(int n, int total) {
    return 'Set $n / $total';
  }

  @override
  String get liveResting => 'Dinlenme';

  @override
  String get liveAllDone => 'Tüm setler bitti';

  @override
  String get autoAdvanceHint => 'Son setten sonra sonrakine geçer';

  @override
  String get placePlates => 'Plakalar ve bar';

  @override
  String get platesAll => 'Hepsi mevcut';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plaka ağırlığı',
      one: '$n plaka ağırlığı',
    );
    return '$_temp0';
  }

  @override
  String get platePairs => 'ÇİFTLER';

  @override
  String plateAchievable(String w) {
    return 'Yükleyebileceğin en yakın ağırlık: $w';
  }

  @override
  String get autoWarmup => 'Isınma setleriyle başla';

  @override
  String get autoWarmupHint =>
      'Antrenman açıldığında kademeli ısınma setleri ekler.';

  @override
  String get trainReminder => 'Antrenman hatırlatıcısı';

  @override
  String get trainReminderHint =>
      'Yalnızca programının olduğu günlerde bu saatte hatırlatır.';

  @override
  String get reminderExactTime => 'Tam saat';

  @override
  String get toastSoundSetting => 'Bildirim sesi';

  @override
  String get toastSoundHint => 'Her bildirimde yumuşak bir ses';

  @override
  String get notifTrainChannel => 'Antrenman hatırlatıcısı';

  @override
  String get notifTrainChannelWhy =>
      'Planladığın günlerde antrenman yapman için hatırlatma.';

  @override
  String get notifTrainTitle => 'Antrenman zamanı';

  @override
  String get notifTrainBody => 'Programın seni bekliyor.';

  @override
  String get planIntro =>
      'Yalnızca bu listedeki egzersizleri kullanarak bana bir antrenman programı oluştur.';

  @override
  String get planFormat => 'Yalnızca şu biçimde JSON olarak yanıt ver:';

  @override
  String get planNothing =>
      'Bu dosyadaki hiçbir egzersiz kütüphanenle eşleşmedi';

  @override
  String get planFailed =>
      'Bu dosya GymMane\'in okuyabileceği bir program içermiyor';

  @override
  String get routineGroup => 'Grup';

  @override
  String get newGroup => 'Yeni grup';

  @override
  String get noGroup => 'Grup yok';

  @override
  String get groupNameHint => 'İtiş / Çekiş / Bacak, 5×5…';

  @override
  String get filters => 'Filtreler';

  @override
  String get setsPlannedHint =>
      'Her egzersiz için istediğin set sayısını seç. Antrenman, setler hazır biçimde açılır.';

  @override
  String get nextTime => 'BİR DAHAKİ SEFER';

  @override
  String get nextHold => 'tüm tekrarları tamamlayana kadar aynı ağırlığı koru';

  @override
  String get bgPhoto => 'Fotoğrafın';

  @override
  String get bgPhotoPick => 'Fotoğraf seç';

  @override
  String get bgPhotoChange => 'Fotoğrafı değiştir';

  @override
  String get bgPhotoRemove => 'Fotoğrafı kaldır';

  @override
  String get bgDim => 'KARARTMA';

  @override
  String get dimSoft => 'Hafif';

  @override
  String get dimMedium => 'Orta';

  @override
  String get dimStrong => 'Güçlü';

  @override
  String get bgPhotoHint =>
      'Tüm arayüzün arkasında, uygulama okunabilir kalsın diye karartılmış olarak görünür.';

  @override
  String get reminderSmart => 'Akıllı';

  @override
  String get reminderFixed => 'Sabit saat';

  @override
  String get reminderSmartHint =>
      'Gerçekte antrenman yaptığın gün ve saatleri kullanır; o gün zaten antrenman yaptıysan sessiz kalır.';

  @override
  String get reminderSmartEmpty =>
      'Alışkanlıklarını öğrenmesi için birkaç antrenman daha kaydet.';

  @override
  String habitFocus(String day) {
    return '$day günü genellikle çalıştırdığın kaslar';
  }

  @override
  String get duplicateRoutine => 'Programı çoğalt';

  @override
  String copySuffix(String name) {
    return '$name (kopya)';
  }

  @override
  String get saveAsRoutine => 'PROGRAM OLARAK KAYDET';

  @override
  String get savedAsRoutine => 'Program olarak kaydedildi';

  @override
  String get templates => 'Hazır programlar';

  @override
  String get templatesHint =>
      'Kendi kütüphanendeki egzersizlerle oluşturulan klasik programlar. Daha sonra her şeyi değiştirebilirsin.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n program eklendi',
      one: '$n program eklendi',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody =>
      'Haftada üç tam vücut antrenmanı. Başlangıç için ideal.';

  @override
  String get tplPpl => 'İtiş, çekiş ve bacak. Haftada üç veya altı gün.';

  @override
  String get tplArnold =>
      'Göğüs ve sırt, omuz ve kollar, bacaklar. Klasik altı günlük split.';

  @override
  String get tplUpperlower => 'Üst ve alt vücut, haftada dört gün.';

  @override
  String get tplStronglifts =>
      'Dönüşümlü iki antrenman; beş tekrardan beş set.';

  @override
  String get tplStartingstrength =>
      'Her antrenmanda squat yapılan, dönüşümlü iki antrenman.';

  @override
  String get tplHome => 'Barfiks demiri ve zemin dışında hiçbir şey yok.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün',
      one: '$n gün',
    );
    return '$_temp0';
  }

  @override
  String get logRpe => 'Eforu kaydet (RPE)';

  @override
  String get rpeHint =>
      '10 = artık tekrar yok; 8 = yaklaşık iki tekrar yedekte.';

  @override
  String get superset => 'Süperset';

  @override
  String get supersetLink => 'Sonrakiyle eşleştir';

  @override
  String get supersetUnlink => 'Sonrakinden ayır';

  @override
  String get supersetHint =>
      'Bağlı egzersizler arasında dinlenme yok, doğrudan sonrakine geçersin.';

  @override
  String get jumpSet => 'Atlamalı set';

  @override
  String get jumpSetHint =>
      'Bağlı her egzersizden sonra da dinlen, sonra sıradakine geç.';

  @override
  String get jumpSetLink => 'Atlamalı set yap';

  @override
  String get aiRoutine => 'Yapay zekâ ile program';

  @override
  String get aiIntro =>
      'GymMane hiçbir zaman doğrudan bir yapay zekâyla iletişim kurmaz. Egzersiz listesini dışa aktarır, kullandığın asistana yapıştırır ve yanıtını yeniden içe aktarırsın. Hiçbir şey kendiliğinden telefondan çıkmaz.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ad kütüphanende yoktu',
      one: '1 ad kütüphanende yoktu',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv =>
      'Tarih, egzersiz, tekrar ve ağırlık içeren başka herhangi bir CSV';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp =>
      'Başka bir uygulamaya mı ihtiyacın var? Eklenmesini iste';

  @override
  String get awardFirstStepName => 'İlk adım';

  @override
  String get awardFirstStepLine => 'GymMane\'e hoş geldin. Bu bizden.';

  @override
  String get awardFirstWorkoutName => 'İlk antrenman';

  @override
  String get awardFirstWorkoutLine => 'İlki kaydedildi. En zoru buydu.';

  @override
  String get awardFirstRoutineName => 'İlk program';

  @override
  String get awardFirstRoutineLine =>
      'Artık geri dönebileceğin bir planın var.';

  @override
  String get awardFirstRecordName => 'İlk rekor';

  @override
  String get awardFirstRecordLine => 'Bir egzersizde en iyi sonucunu geçtin.';

  @override
  String get awardStreak3Name => 'Üç üst üste';

  @override
  String get awardStreak3Line => 'Üç gün üst üste. İşte böyle başlar.';

  @override
  String get awardTonne1Name => 'Bir ton';

  @override
  String get awardTonne1Line => 'Setlerinde toplam bin kilo kaldırdın.';

  @override
  String get awardSets100Name => 'Yüz set';

  @override
  String get awardSets100Line => 'Yüz set tamamlandı, teker teker.';

  @override
  String get awardHours10Name => 'On saat';

  @override
  String get awardHours10Line => 'Toplam on saat antrenman.';

  @override
  String get awardWorkouts50Name => 'Elli antrenman';

  @override
  String get awardWorkouts50Line => 'Elli antrenman geride kaldı.';

  @override
  String get awardHours50Name => 'Elli saat';

  @override
  String get awardHours50Line => 'Elli saat antrenman yaptın.';

  @override
  String get awardsTitle => 'Madalyalar';

  @override
  String get yearTitle => 'Yılın';

  @override
  String get yearBestMonth => 'En iyi ay';

  @override
  String get yearMonths => 'ay';

  @override
  String get awardSpinHint => 'Madalyayı döndürmek için kaydır';

  @override
  String get awardUnlocked => 'Yeni başarı açıldı';

  @override
  String get awardNice => 'Harika!';

  @override
  String get awardSaveImage => 'Görseli kaydet';

  @override
  String get awardSaved => 'Galeriye kaydedildi';

  @override
  String get awardStreak7Name => 'Yedi gün';

  @override
  String get awardStreak7Line => 'Bir gün bile kaçırmadan tam bir hafta.';

  @override
  String get awardStreak30Name => 'Otuz gün';

  @override
  String get awardStreak30Line => 'Bir ay üst üste. Artık bir alışkanlık.';

  @override
  String get awardWorkouts100Name => 'Yüz antrenman';

  @override
  String get awardWorkouts100Line => 'Baştan sona yüz antrenman kaydedildi.';

  @override
  String get awardTonnes100Name => 'Yüz ton';

  @override
  String get awardTonnes100Line =>
      'Kaldırdığın her şey toplam 100.000 kg\'a ulaştı.';

  @override
  String get awardSets1000Name => 'Bin set';

  @override
  String get awardSets1000Line => 'Her seferinde bir set; toplamda bin set.';

  @override
  String get profile => 'Profil';

  @override
  String get editProfile => 'Profili düzenle';

  @override
  String get pickBadge => 'Rozet';

  @override
  String get statWorkouts => 'Antrenmanlar';

  @override
  String get statTrained => 'Antrenman süresi';

  @override
  String get statSets => 'Setler';

  @override
  String get statLifted => 'Kaldırıldı';

  @override
  String get statStreak => 'Seri';

  @override
  String get statDays => 'gün';

  @override
  String get unitHours => 'sa';

  @override
  String get unitDays => 'gün';

  @override
  String get snapshots => 'Fotoğraflar';

  @override
  String get snapNow => 'Şimdi çek';

  @override
  String get addCover => 'Kapak ekle';

  @override
  String get addTodayWidget => 'Bugünkü antrenman durumu';

  @override
  String get photosCard => 'Fotoğrafların';

  @override
  String get handleLabel => 'Kullanıcı adı';

  @override
  String get setupTitle =>
      'Bu bilgileri doldur, sayfanın geri kalanı otomatik dolsun';

  @override
  String get setupHint =>
      'Buradaki her sayı kaydettiklerinden gelir. Hiçbir şey hiçbir yere gönderilmez.';

  @override
  String get setupWorkout => 'İlk antrenmanını kaydet';

  @override
  String get setupWeight => 'Vücut ağırlığını kaydet';

  @override
  String get setupMeasures => 'Vücut ölçülerini al';

  @override
  String get setupPhoto => 'İlk ilerleme fotoğrafını çek';

  @override
  String get progressTitle => 'İlerleme';

  @override
  String get tileVolume30 => 'Hacim · 30 g';

  @override
  String get tileAddWeight => 'Kilonu ekle';

  @override
  String get heatToneTitle => 'Isı haritası rengi';

  @override
  String get heatToneHint =>
      'Yalnızca ızgaranın ve vücudun rengini değiştirir.';

  @override
  String get thisWeekTitle => 'Bu hafta';

  @override
  String get momentsEmptyTitle => 'Burada henüz bir şey yok';

  @override
  String get deletePhotoTitle => 'Bu fotoğraf silinsin mi?';

  @override
  String get deletePhotoBody => 'Kalıcı olarak silinecek.';

  @override
  String get awardsEarned => 'Kazanılan';

  @override
  String get awardsLocked => 'Kilitli';

  @override
  String get awardStreak100Name => 'Yüz gün';

  @override
  String get awardWorkouts10Name => 'On antrenman';

  @override
  String get awardWorkouts10Line => 'Farkı yaratan ilk on tanedir.';

  @override
  String get awardWorkouts365Name => 'Üç yüz altmış beş';

  @override
  String get awardWorkouts365Line =>
      'Bir yılın her günü için bir antrenman, teker teker kaydedildi.';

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
  String get awardTonnes10Name => 'On ton';

  @override
  String get awardTonnes10Line => 'On bin kilo ellerinden geçti.';

  @override
  String get awardHours100Name => 'Yüz saat';

  @override
  String get awardHours100Line =>
      'Barın altında, kronometre çalışırken yüz saat.';

  @override
  String awardWonOn(String date) {
    return '$date tarihinde kazanıldı';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Altın',
      'blue': 'Mavi',
      'green': 'Yeşil',
      'other': 'Rozet',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '$date tarihinden beri';
  }

  @override
  String levelShort(int n) {
    return 'Seviye $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Seviye $next için $n antrenman',
      one: 'Seviye $next için 1 antrenman',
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
      'ember': 'Kor',
      'green': 'Yeşil',
      'blue': 'Mavi',
      'mono': 'Gri',
      'other': 'Renk',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n set';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return 'Bu hafta $n / $goal';
  }

  @override
  String momentCount(int n) {
    return '$n fotoğraf';
  }

  @override
  String photosSelected(int n) {
    return '$n seçildi';
  }

  @override
  String deletePhotosTitle(int n) {
    return '$n fotoğraf silinsin mi?';
  }

  @override
  String get momentsEmptyHint =>
      'Spor salonunun, tahtanın, yüklü bir barın fotoğrafını çek. Hatırlamak istediğin her şey olabilir. Telefonda kalır ve yalnızca sen görürsün.';

  @override
  String get awardStreak100Line =>
      'Yüz gün üst üste. Bu artık motivasyon değil, alışkanlık.';

  @override
  String get coverLabel => 'KAPAK';

  @override
  String get removeCover => 'Kapağı kaldır';

  @override
  String get startTitle => 'Antrenmana başla';

  @override
  String get logTitle => 'Antrenmanı kaydet';

  @override
  String get logHint => 'Zamanlayıcı olmadan, sadece ne yaptığını gir.';

  @override
  String get orStartFrom => 'Veya şununla başla';

  @override
  String get pickExercisesOption => 'Egzersiz seç';

  @override
  String get chooseFocusOption => 'Odak seç';

  @override
  String get plannedRoutine => 'PLANLI';

  @override
  String get logWorkoutAction => 'ANTRENMANI KAYDET';

  @override
  String get logging => 'KAYIT';

  @override
  String get placesLabel => 'Yerlerim';

  @override
  String get undo => 'Geri al';

  @override
  String get deleteSet => 'Seti sil';

  @override
  String get setDeleted => 'Set silindi';

  @override
  String get removeWarmup => 'Isınmayı kaldır';

  @override
  String get addWeightAction => 'Ağırlık ekle';

  @override
  String get workoutOverview => 'Bu antrenman';

  @override
  String get allExercisesShort => 'Tümü';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total set';
  }

  @override
  String get nowLabel => 'Şimdi';

  @override
  String get deleteWorkout => 'Antrenmanı sil';

  @override
  String get deleteWorkoutBody =>
      'Bu antrenman ve tüm setleri geçmişinden silinecek.';

  @override
  String get themeAuto => 'Otomatik';

  @override
  String get themeAutoHint => 'Telefonu takip eder';

  @override
  String get demoSizeTitle => 'Antrenmanda egzersiz demosu';

  @override
  String get demoLarge => 'Büyük';

  @override
  String get demoSmall => 'Küçük';

  @override
  String get demoOff => 'Gizli';

  @override
  String get demoLoopTitle => 'Demo animasyonu';

  @override
  String get demoLoopAlways => 'Döngü';

  @override
  String get demoLoopShort => '10 saniye';

  @override
  String get demoLoopHint =>
      'Yaklaşık 10 saniye oynar ve başlangıç duruşunda durur. Tekrar izlemek için demoya dokun.';

  @override
  String get alarmStyleTitle => 'Dinlenme bitince';

  @override
  String get alarmStyleLoud => 'Her zaman çal';

  @override
  String get alarmStyleQuiet => 'Sessiz modu izle';

  @override
  String get alarmStyleVibrate => 'Sadece titret';

  @override
  String get alarmStyleHint =>
      '\"Her zaman çal\" sessizde bile alarm sesini kullanır. \"Sessiz modu izle\" bildirim sesini kullanır ve telefon sessizdeyken sadece titrer.';

  @override
  String get suggestedPicks => 'Senin için önerilenler';

  @override
  String get moreOptions => 'Daha fazla seçenek';

  @override
  String get suggestInWorkouts => 'Hızlı antrenmanlarda öner';

  @override
  String get suggestInWorkoutsHint =>
      'Kapalıyken önerilerde çıkmaz. Yine de elle ekleyebilirsin.';

  @override
  String get onbPlaceTitle => 'Nerede antrenman yapıyorsun?';

  @override
  String get onbPlaceWhy =>
      'Antrenman yaptığın tüm yerleri seç. Her birinde yapabileceklerini önereceğiz.';

  @override
  String get onbPlaceGear => 'Orada neyin var?';

  @override
  String distanceCol(String unit) {
    return 'MESAFE ($unit)';
  }

  @override
  String get timeCol => 'SÜRE';

  @override
  String get timePerSideCol => 'SÜRE / TARAF';

  @override
  String get timeMinutesTitle => 'Süre (dakika)';

  @override
  String get timeSecondsTitle => 'Süre (saniye)';

  @override
  String distanceTitle(String unit) {
    return 'Mesafe ($unit)';
  }

  @override
  String get holdLabel => 'Tut';

  @override
  String get stopLabel => 'Durdur';

  @override
  String startHold(String time) {
    return 'Başla · $time';
  }

  @override
  String get exerciseTypeLabel => 'Kayıt türü';

  @override
  String get typeReps => 'Tekrar ve ağırlık';

  @override
  String get typeTime => 'Süre';

  @override
  String get typeCardio => 'Mesafe ve süre';

  @override
  String get exerciseTypeHint =>
      'Koşu veya yüzme gibi kardiyo mesafe ve süre kaydeder. Plank gibi duruşlar süre kaydeder.';

  @override
  String get howToLabel => 'Nasıl yapılır (isteğe bağlı)';

  @override
  String get howToHint => 'Her satıra bir adım';

  @override
  String get editExercise => 'Egzersizi düzenle';

  @override
  String get saveChanges => 'Değişiklikleri kaydet';

  @override
  String get noStepsYet =>
      'Henüz adım yok. Nasıl yaptığını hatırlamak için kendi adımlarını yaz.';

  @override
  String get addSteps => 'Adımları yaz';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo =>
      'Normal bir set. Hacmine ve rekorlarına sayılır.';

  @override
  String get setTypeWarmupInfo =>
      'Isınmak için hafif setler. Hacme ve rekorlara sayılmaz.';

  @override
  String get setTypeDropInfo =>
      'Setin hemen ardından ağırlığı düşür ve dinlenmeden devam et.';

  @override
  String get setTypeFailureInfo =>
      'Temiz bir tekrar daha yapamayana kadar devam et. Gerçekten yaptığın tekrarları kaydet.';

  @override
  String get setTypeRestPauseInfo =>
      'Setten sonra 10-20 saniye dinlen, sonra birkaç tekrar daha çıkar.';

  @override
  String get planFormatNotes =>
      'Egzersiz adlarını tam listede göründüğü gibi kullan. \"sets\", \"reps\", \"weight\" (belirtilen birimde), saniye cinsinden \"rest\" ve \"days\" isteğe bağlıdır. \"superset\": true bir egzersizi sonrakine bağlar. Birkaç hafta için programları ikinci örnekteki gibi \"weeks\" içinde grupla.';

  @override
  String get planSets => 'Setleri planla';

  @override
  String get planSetsHint =>
      'Her setin türünü, tekrarını ve ağırlığını seç. Son antrenmanından başlamak için ağırlığı Otomatik bırak.';

  @override
  String get planHintReps =>
      'Her setin türünü ve tekrarını seç. Otomatik, son seansından başlar.';

  @override
  String get planHintTime =>
      'Her setin türünü ve süresini seç. Otomatik, son seansından başlar.';

  @override
  String get planHintTimeWeight =>
      'Her setin türünü, süresini ve ağırlığını seç. Otomatik, son seansından başlar.';

  @override
  String get planHintCardio =>
      'Her setin mesafesini ve süresini seç. Otomatik, son seansından başlar.';

  @override
  String get timeOnly => 'Yalnızca süre';

  @override
  String get autoValue => 'Otomatik';

  @override
  String get clearPlan => 'Planı temizle';

  @override
  String get shareRoutine => 'Programı paylaş';

  @override
  String get shareWeek => 'Haftamı paylaş';

  @override
  String get shareWeekHint =>
      'Tüm programların ve her birinin planlandığı gün.';

  @override
  String shareMessage(String name) {
    return '$name: eklemek için dosyayı GymMane ile aç.';
  }

  @override
  String get importRoutines => 'Programları içe aktar';

  @override
  String get importPasteHint =>
      'Buraya bir program yapıştır: GymMane\'den paylaşılan bir program, yapay zekâ yanıtı, JSON veya CSV olabilir.';

  @override
  String get pasteAction => 'Yapıştır';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n program',
      one: '1 program',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Haftalık planını da kullan';

  @override
  String get useTheirScheduleHint =>
      'Getirdiği günler, o günlerde planladıklarının yerine geçer.';

  @override
  String get addToMyRoutines => 'Programlarıma ekle';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n program eklendi',
      one: '1 program eklendi',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport =>
      'Burada GymMane\'in içe aktarabileceği bir şey yok';

  @override
  String get aiStepCopy =>
      'İsteği kopyala. Egzersiz listeni ve GymMane\'in okuduğu biçimi içerir.';

  @override
  String get aiStepAsk =>
      'Herhangi bir yapay zekâya yapıştır ve ne istediğini söyle: haftada kaç gün, hedef, kaç hafta.';

  @override
  String get aiStepPaste =>
      'Yanıtını aşağıya yapıştır ve içe aktar. Dosya gerekmez.';

  @override
  String get copyForAi => 'Yapay zekâ için kopyala';

  @override
  String get copiedDone => 'Kopyalandı';

  @override
  String get aiPasteHint => 'Yapay zekânın yanıtını buraya yapıştır';

  @override
  String get importAction => 'İçe aktar';

  @override
  String get showFormat => 'Biçimi gör';

  @override
  String get shareAsFile => 'Dosya olarak paylaş';

  @override
  String get recoveryTab => 'Toparlanma';

  @override
  String recoveryOverall(int pct) {
    return 'Vücut %$pct toparlandı';
  }

  @override
  String get recoveryAllFresh =>
      'Her şey toparlandı. Her şeyi çalışmak için iyi bir gün.';

  @override
  String recoveryStill(String muscles) {
    return 'Hâlâ toparlanıyor: $muscles';
  }

  @override
  String get recoveryTired => 'Yorgun';

  @override
  String get recoveryFresh => 'Dinç';

  @override
  String get recoveryHint =>
      'Ne kadar toparlandığını görmek için bir kasa dokun. Yakın zamanda yapılan setler daha çok, daha zor olanlar (RPE\'ye göre) daha da fazla hesaba katılır.';

  @override
  String recoveryPct(int pct) {
    return '%$pct toparlandı';
  }

  @override
  String readyInHours(int h) {
    return '~$h sa içinde hazır';
  }

  @override
  String get tplAbcd =>
      'Dört gün: göğüs ve arka kol, sırt ve ön kol, bacak, omuz ve karın.';

  @override
  String get tplAbcde =>
      'Beş gün, her gün bir kas grubu: göğüs, sırt, bacak, omuz, kol.';

  @override
  String get elapsedCaps => 'GEÇEN SÜRE';

  @override
  String get tapToChange => 'Değiştirmek için dokun';

  @override
  String get swipeToSkipHint =>
      'Dinlenmeyi geçmek için zamanlayıcıyı yana kaydır.';

  @override
  String get screenLocked => 'Ekran kilitli';

  @override
  String get lockedHint => 'Kilidi açmak için üstteki parmak izine basılı tut';

  @override
  String get liveDoneSet => 'Set tamam';

  @override
  String get liveSkipRest => 'Dinlenmeyi geç';

  @override
  String get livePause => 'Duraklat';

  @override
  String get liveResume => 'Devam et';

  @override
  String get liveNext => 'Sonraki';

  @override
  String liveUpNext(String name) {
    return 'Sırada: $name';
  }

  @override
  String get stickerOpen => 'Bir fotoğrafta paylaş';

  @override
  String get stickerNoPhoto => 'Fotoğrafsız';

  @override
  String get stickerWorkout => 'Antrenman';

  @override
  String get stickerStreak => 'Seri';

  @override
  String get stickerDate => 'Tarih';

  @override
  String get stickerHint =>
      'Taşımak için sürükle, boyutunu değiştirmek veya döndürmek için iki parmakla sıkıştır';

  @override
  String get stickerSaved => 'Galeriye kaydedildi';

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
  String get stickerWeek => 'Bu hafta';

  @override
  String get getReady => 'Hazırlan';

  @override
  String sideOfTwo(String n) {
    return 'Taraf $n/2';
  }

  @override
  String get switchSides => 'Taraf değiştir';

  @override
  String get stickerGallery => 'Galeri';

  @override
  String get stickerCamera => 'Kamera';

  @override
  String get shareIntroTitle => 'Bu programı paylaş';

  @override
  String get shareIntroBody =>
      'Partnerine, bir arkadaşına ya da ailene gönder. GymMane ile açılan küçük dosyayı, setleri ve ağırlıklarıyla birlikte tek dokunuşla ekleyebilirler.';

  @override
  String get removedFromRoutine => 'Programdan çıkarıldı';

  @override
  String get radarTitle => 'Son 30 gün';

  @override
  String get radarHint =>
      'Hangi bölgelerin daha fazla çalışmaya ihtiyacı olduğunu gör';

  @override
  String get radarEmpty => 'Dengeni görmek için birkaç gün çalış';

  @override
  String get radarBalanced => 'Şimdilik dengeli';

  @override
  String radarFocus(String list) {
    return 'Daha fazlası gerek: $list';
  }

  @override
  String get countdownReady => 'Hazırlan';

  @override
  String get countdownSkip => 'Hemen başlamak için dokun';

  @override
  String get countdownSetting => 'Başlamadan önce geri sayım';

  @override
  String get effortSetting => 'Eforu kaydet';

  @override
  String get effortHint =>
      'RPE: 10 bir tekrar daha yapamamak, 8 iki tekrar daha yapabilmek demek. RIR kalan tekrarları sayar. Sette varsa tahmini 1RM, RPE tablosunu kullanır.';

  @override
  String get rirHint =>
      '0 bir tekrar daha yapamamak, 2 iki tekrar daha yapabilmek demek.';

  @override
  String get addWeekWidget => 'Hafta widget\'ı ekle';

  @override
  String get gamificationSetting => 'Madalyalar ve seviyeler';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tekrar',
      one: '$n tekrar',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => 'En iyi set';

  @override
  String get weekStartSetting => 'Hafta başlangıcı';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'Duraklat ve çık';

  @override
  String get saveToRoutine => 'DEĞİŞİKLİKLERİ PROGRAMA KAYDET';

  @override
  String get routineUpdated => 'Program güncellendi';

  @override
  String saveChangesTitle(String name) {
    return 'Değişiklikler $name programına kaydedilsin mi?';
  }

  @override
  String get saveChangesBody =>
      'Bir dahaki sefere başlattığında program bu değişiklikleri içerecek.';

  @override
  String get routineOrderChanged => 'Yeni egzersiz sırası';

  @override
  String get mineOnly => 'Senin oluşturdukların';

  @override
  String createNamed(String name) {
    return 'Yok mu? “$name” oluştur';
  }

  @override
  String get orStartWith => 'Ya da şununla başla';

  @override
  String get warmupFocus => 'Isınma';

  @override
  String get warmupFocusHint =>
      'Ekipmanlı ya da ekipmansız mobilite ve aktivasyon';

  @override
  String get cardioFocus => 'Kardiyo';

  @override
  String get cardioFocusHint =>
      'Koşu, bisiklet, kürek ya da ip, mesafe ve süreyle';

  @override
  String get homeRecommended => 'Ana ekranda öneriler';

  @override
  String get homeRoutines => 'Ana ekranda programlar';

  @override
  String get homeRoutinesHint => 'Son yapılan önce';

  @override
  String get homeWeekStats => 'Ana ekranda bu hafta';

  @override
  String get homeWeekStatsHint => 'Haftanın hacmi, setleri ve rekorları';

  @override
  String get stepsSetting => 'Health Connect adımları';

  @override
  String get stepsSettingHint => 'Bugünkü adımlar Ana sayfada';

  @override
  String get stepsToday => 'Bugünkü adımlar';

  @override
  String stepsOfGoal(String goal) {
    return '/ $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return 'Bugün $count adım';
  }

  @override
  String get stepsGoal => 'Günlük adım hedefi';

  @override
  String get stepsNoAccess => 'Adımlarına erişim yok';

  @override
  String get stepsGrant => 'Health Connect\'te izin vermek için dokun';

  @override
  String get stepsInfoRead =>
      'Yalnızca adım sayını okur. Başka hiçbir şey okumaz ve Health Connect\'e yazmaz.';

  @override
  String get stepsInfoLocal =>
      'Adımların telefonunda kalır. GymMane asla internete bağlanmaz.';

  @override
  String get stepsInfoOff =>
      'İstediğin zaman Ayarlar\'dan veya Health Connect\'ten kapatabilirsin.';

  @override
  String get stepsManage => 'İzni yönet';

  @override
  String get routineDoneToday => 'Bugünlük bitti · harika iş';

  @override
  String get trainAgain => 'Tekrar antrenman yap';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün önce',
      one: 'Dün yapıldı',
      zero: 'Bugün yapıldı',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Arşivlenenler';

  @override
  String get archiveExercise => 'Egzersizi arşivle';

  @override
  String get restoreExercise => 'Geri al';

  @override
  String get archivedToast => 'Egzersiz arşivlendi';

  @override
  String get archivedToastHint => 'Egzersizler › Arşivlenenler altında';

  @override
  String get archivedBanner =>
      'Arşivlendi. Listelerde ve önerilerde çıkmaz; geçmişin korunur.';

  @override
  String get videoMarksHint =>
      'Bir adımda duraklat ve bir dahaki sefere oraya atlamak için raptiyeye dokun.';

  @override
  String get videoMarkHere => 'Bu adımı burada işaretle';

  @override
  String get sectionGeneral => 'Genel';

  @override
  String get sectionTraining => 'Antrenman';

  @override
  String get sectionAlerts => 'Hatırlatıcılar ve alarm';

  @override
  String get sectionHome => 'Ana sayfa';

  @override
  String get sectionWidgets => 'Widget’lar';

  @override
  String get sectionData => 'Veriler ve yedek';

  @override
  String get multiPlanSetting => 'Günde birden fazla program';

  @override
  String get multiPlanHint =>
      'Bu günün her programına dokun. Eklediğin sırayla gelirler.';

  @override
  String routineOfDay(int n, int total) {
    return 'Bugün $n/$total';
  }

  @override
  String get nextToday => 'Bugün sıradaki';

  @override
  String get planAboutMe => 'Hakkımda:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age yaşında, boy $height, kilo $weight.';
  }

  @override
  String planDays(int n) {
    return 'Haftada $n gün antrenman yapmak istiyorum.';
  }

  @override
  String get planNoHistory =>
      'Henüz kayıtlı antrenmanım yok: beni yeni başlayan olarak düşün, hacim ve ağırlıklarda temkinli ol.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Son 30 günde $n antrenman.',
      one: 'Son 30 günde 1 antrenman.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Son en iyi setler';

  @override
  String get planAskFirst =>
      'Hedefimi (güç, kas, yağ yakımı ya da genel form) veya bir seansın ne kadar sürebileceğini bilmiyorsan önce bana kısa bir mesajla sor. Sonra yalnızca JSON ile cevap ver.';

  @override
  String get backToTop => 'Başa dön';

  @override
  String get deleteExerciseTitle => 'Bu egzersiz silinsin mi?';

  @override
  String deleteExerciseBody(String name) {
    return '\"$name\" kütüphanenden ve programlarından kaldırılacak. Önceki setlerin korunur.';
  }

  @override
  String get exportForStravaHint =>
      'Tarayıcıdan strava.com/upload/select adresine yükle (Strava uygulaması dosya içe aktaramaz). Setlerinle birlikte ağırlık antrenmanı olarak görünür.';

  @override
  String get manualStartTime => 'Başlangıç saati';

  @override
  String get manualDuration => 'Süre';

  @override
  String get manualDurationUnset => 'Süre ekle';

  @override
  String get stravaRow => 'Strava’ya aktar';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Strava’ya götürmek için bir antrenman seç. Bir .fit dosyası alırsın: tarayıcıdan strava.com/upload/select adresine yükle, setlerinle birlikte ağırlık antrenmanı olarak görünür.';

  @override
  String get stravaEmpty => 'Henüz dışa aktarılacak antrenman yok.';

  @override
  String get tapToPause => 'Duraklatmak için dokun';

  @override
  String get holdPausedHint => 'Duraklatıldı · devam için dokun';

  @override
  String get finishHoldNow => 'Seti şimdi bitir';

  @override
  String get barWeightExercise => 'Bar ya da kızak ağırlığı';

  @override
  String get barWeightHint => 'Plaka hesaplayıcı bunu kullanır';

  @override
  String get barWeightCustom => 'Kendi değerin · sıfırlamak için dokun';

  @override
  String get groupRename => 'Grubu yeniden adlandır';

  @override
  String get groupUngroup => 'Grubu kaldır, rutinleri koru';

  @override
  String get groupDeleteAll => 'Grubu ve rutinleri sil';

  @override
  String groupDeleteTitle(String name) {
    return '“$name” silinsin mi?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count silinecek. Antrenman geçmişin korunur.';
  }

  @override
  String get tplRr =>
      'r/bodyweightfitness klasiği: haftada üç gün tüm vücut. Kolaylaşınca bir sonraki aşamaya geç.';

  @override
  String get levelUpKicker => 'SONRAKİ ADIM';

  @override
  String levelUpBody(int reps, String name) {
    return '$name hareketinde üst üste iki antrenmanda 3×$reps. Sonraki adıma hazır mısın?';
  }

  @override
  String levelUpSwap(String routine) {
    return '$routine içinde değiştir';
  }

  @override
  String get levelUpSee => 'Nasıl yapıldığını gör';

  @override
  String get levelUpLater => 'Şimdi değil';

  @override
  String get levelUpStay => 'Bununla devam';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name artık $routine içinde';
  }

  @override
  String get levelUpStayed => 'Bu hareket için artık seviye önerisi yok';

  @override
  String get levelHintsSetting => 'Sonraki adımı öner';

  @override
  String get heatmapLabelsSetting => 'Aktivite haritasında gün ve aylar';

  @override
  String get rmPercent => 'YÜZDE';

  @override
  String rmAtPercent(String pct) {
    return 'Maksimumunun $pct kadarı';
  }

  @override
  String get copyWorkout => 'Metin olarak kopyala';

  @override
  String get goalSet => 'Hedef belirle';

  @override
  String get goalTargetReps => 'HEDEF TEKRAR';

  @override
  String goalToGo(String value) {
    return '$value kaldı';
  }

  @override
  String get goalReached => 'Hedefe ulaşıldı';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün kaldı',
      one: '1 gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Tarih geçti';

  @override
  String get goalDeadline => 'SON TARİH';

  @override
  String get goalNoDeadline => 'Tarih yok';

  @override
  String get goalRemove => 'Hedefi kaldır';

  @override
  String get exerciseNameMissing => 'Bir ad ver';

  @override
  String get aliasesLabel => 'Diğer adları (isteğe bağlı)';

  @override
  String get aliasesHint => 'Diğer adlar, virgülle ayrılmış';

  @override
  String alsoCalled(String names) {
    return 'Diğer adı: $names';
  }

  @override
  String get addToRoutine => 'Programa ekle';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n programda',
      one: '1 programda',
      zero: 'Henüz hiçbir programda yok',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Zaten içinde';

  @override
  String get restInRoutine => 'Bu programda dinlenme';

  @override
  String get restInRoutineHint => 'Egzersizdekiyle aynı';

  @override
  String get restInRoutineReset => 'Yalnızca burada · geri almak için dokun';

  @override
  String get swapExercise => 'Egzersizi değiştir';

  @override
  String get swapShort => 'Değiştir';

  @override
  String swapHint(String name) {
    return 'Sadece bugün $name yerine. Bitirince programda tutabilirsin.';
  }

  @override
  String get swapKeepsDone =>
      'Yaptığın setler kalır; yenisi kalanlarla devam eder.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Aynı kas · $muscle';
  }

  @override
  String get swapDoneBefore => 'Daha önce yaptın';

  @override
  String get multiPlanSettingHint =>
      'Haftanın aynı gününde birden fazla program';

  @override
  String get levelHintsHint => 'Daha zor versiyonu önerir';

  @override
  String get focusCardHint => 'Bugünün programı, Ana sayfanın en üstünde';

  @override
  String get gamificationHint => 'Madalyalar, seviye ve kutlama';

  @override
  String get exerciseSettings => 'Bu egzersizin ayarları';

  @override
  String get exerciseSettingsHint =>
      'Dinlenme, ilerleme, ısınma ve daha fazlası';

  @override
  String get appIcon => 'Uygulama simgesi';

  @override
  String get appIconHint => 'GymMane ana ekranında nasıl görünür';

  @override
  String get appIconColors => 'Renkler';

  @override
  String get appIconDesigns => 'Tasarımlar';

  @override
  String get appIconNote =>
      'Ana ekranın değişikliği göstermesi birkaç saniye sürebilir.';

  @override
  String get appIconDefault => 'Orijinal';

  @override
  String get appIconLight => 'Açık';

  @override
  String get appIconSand => 'Kum';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconSage => 'Adaçayı';

  @override
  String get appIconNight => 'Gece';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Madalya';

  @override
  String get appIconGlass => 'Cam';

  @override
  String get appIconStopwatch => 'Kronometre';

  @override
  String get appIconMarble => 'Mermer';

  @override
  String get nfcRow => 'NFC etiketi';

  @override
  String get nfcRowHint => 'Telefonu yaklaştır, bugünün antrenmanını gör';

  @override
  String get nfcTitle => 'NFC etiketi';

  @override
  String get nfcSubtitle => 'Haftanın her günü için tek etiket';

  @override
  String get nfcPoint1 => 'Bugünün antrenmanı hazır';

  @override
  String get nfcPoint1Body =>
      'Telefonu yaklaştır, bugünün rutini egzersizleriyle açılsın. Hazır olunca sen başlatırsın.';

  @override
  String get nfcPoint2 => 'Dinlenme günlerinde söyler';

  @override
  String get nfcPoint2Body =>
      'Bugün dinlenme günüyse görürsün, istersen yine de antrenman yapabilirsin.';

  @override
  String get nfcPoint3 => 'Bir kez yazılır';

  @override
  String get nfcPoint3Body =>
      'Planını istediğin zaman değiştir: etiket her zaman o gün planlananı açar.';

  @override
  String get nfcUse => 'Etiketi kullan';

  @override
  String get nfcUseHint => 'Kapalıyken etikete dokunmak hiçbir şey yapmaz';

  @override
  String get nfcWrite => 'Etiket yaz';

  @override
  String get nfcOn => 'Açık';

  @override
  String get nfcOff => 'Kapalı';

  @override
  String get todayRestBody =>
      'Dinlenmek de planın bir parçası. Kasların sen toparlanırken büyür.';

  @override
  String get todayNotNow => 'Şimdi değil';

  @override
  String get nfcWaitTitle => 'Etiketi telefona yaklaştır';

  @override
  String get nfcWaitBody =>
      'Telefonun arkasına, kameranın yakınına, titreyene kadar tut.';

  @override
  String get nfcTip =>
      'Her NTAG213, 215 ya da 216 etiket olur. En yaygın olanlar bunlar ve çok ucuzlar.';

  @override
  String get nfcDoneTitle => 'Etiket hazır';

  @override
  String get nfcDoneBody =>
      'Geldiğinde göreceğin bir yere yapıştır: spor çantan, matara ya da dolabın.';

  @override
  String get nfcOffTitle => 'NFC kapalı';

  @override
  String get nfcOffBody =>
      'Etiketi yazmak için telefon ayarlarından NFC\'yi aç.';

  @override
  String get nfcOpenSettings => 'Ayarları aç';

  @override
  String get nfcFailTitle => 'Yazılamadı';

  @override
  String get nfcErrLocked => 'Bu etiket kilitli, üzerine yazılamaz.';

  @override
  String get nfcErrSmall =>
      'Bu etikete sığmıyor. NTAG213 ya da daha büyüğünü kullan.';

  @override
  String get nfcErrLost =>
      'Etiket bitmeden kıpırdadı. Sabit tut ve tekrar dene.';

  @override
  String get nfcErrUnsupported =>
      'Bu etiket desteklenmiyor. NTAG213, 215 ya da 216 kullan.';

  @override
  String get nfcRetry => 'Tekrar dene';

  @override
  String get raceTitle => 'Son antrenmanına karşı';

  @override
  String raceSince(String date) {
    return '$date ile karşılaştırıldı';
  }

  @override
  String get raceAhead => 'Öndesin';

  @override
  String get raceBehind => 'Hâlâ yetişiyorsun';

  @override
  String get raceEven => 'Başa baş';

  @override
  String get raceToday => 'Bugün';

  @override
  String get raceThen => 'O gün';

  @override
  String get raceHint =>
      'Sadece aynı setler karşılaştırılır: 2 set yaptıysan, o günkü ilk 2 setinle.';

  @override
  String get placeActiveNow => 'Buradasın';

  @override
  String get placeTapToUse => 'burada çalışmak için dokun';

  @override
  String get intervalDays => 'gün';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target gün';
  }

  @override
  String get toolNameRpe => 'RPE’ye göre ağırlık';

  @override
  String get toolTitleRpe => 'RPE’ye göre ağırlık';

  @override
  String get toolDescRpe => 'İstediğin efor için hangi ağırlık';

  @override
  String get toolNameDots => 'Güç seviyesi';

  @override
  String get toolTitleDots => 'Güç seviyesi (DOTS)';

  @override
  String get toolDescDots => 'Kilona göre gücün';

  @override
  String rpeResultHint(int reps, String rpe) {
    return '$reps tekrar, RPE $rpe için';
  }

  @override
  String get rpeYourSet => 'Az önce yaptığın bir set';

  @override
  String get rpeGoal => 'Ne yapmak istiyorsun';

  @override
  String rpeOneRmLine(String value) {
    return 'Tahmini 1RM: $value';
  }

  @override
  String get rpeExplain =>
      'RPE 10 bir tekrar daha yapamamak; 8 iki tekrar kalmış demek.';

  @override
  String get dotsBestLifts => 'En iyi kaldırışların';

  @override
  String get dotsSquat => 'SQUAT';

  @override
  String get dotsBench => 'BENCH PRESS';

  @override
  String get dotsDeadlift => 'DEADLIFT';

  @override
  String dotsTotalLine(String value) {
    return 'Toplam: $value';
  }

  @override
  String get dotsExplain =>
      'Gücünü, kilosu ne olursa olsun herkesinkiyle karşılaştırır. En iyi tek tekrarını ya da tahmini 1RM’ini kullan.';

  @override
  String get dotsLevel0 => 'Başlangıç';

  @override
  String get dotsLevel1 => 'Orta';

  @override
  String get dotsLevel2 => 'İleri';

  @override
  String get dotsLevel3 => 'Çok ileri';

  @override
  String get dotsLevel4 => 'Elit';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks puanı';

  @override
  String get toolDescWilks => 'Powerlifting’in klasik puanı';

  @override
  String get wilksExplain =>
      'Powerlifting’in klasik formülü. 2020’de yerini DOTS aldı ama birçok yarışma ve sıralama hâlâ kullanıyor.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Yağsız kütle indeksi';

  @override
  String get toolDescFfmi => 'Boyuna göre ne kadar kasın var';

  @override
  String get ffmiBodyFat => 'VÜCUT YAĞI';

  @override
  String ffmiLeanLine(String value) {
    return 'Yağsız kütle: $value';
  }

  @override
  String get ffmiExplain =>
      'VKİ gibi ama yağ olmadan: yalnızca yağsız kütleni sayar. Boyuna göre düzeltilir, böylece uzun ve kısa boylular adilce karşılaştırılır.';

  @override
  String get ffmiLevel0 => 'Ortalamanın altında';

  @override
  String get ffmiLevel1 => 'Ortalama';

  @override
  String get ffmiLevel2 => 'Ortalamanın üstünde';

  @override
  String get ffmiLevel3 => 'Mükemmel';

  @override
  String get ffmiLevel4 => 'Olağanüstü';

  @override
  String get rpeEffortLabel => 'Efor (RPE)';

  @override
  String get restRowHint => 'Setler arası, egzersizin kendi süresi yoksa';

  @override
  String get effortRowHint => 'Her sette RPE veya RIR kaydet';

  @override
  String get countdownHint => 'İlk setten önce 3, 2, 1';

  @override
  String get keepScreenOnHint => 'Antrenman sırasında ekran kapanmaz';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing =>
      'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'Antrenman sırasında egzersiz çizimi';

  @override
  String get demoLoopRowHint => 'Animasyon tekrar mı eder, durur mu';

  @override
  String get trainReminderRowHint => 'Antrenman günlerinde bir hatırlatma';

  @override
  String get alarmSoundRowHint => 'Dinlenme bitince çalan ses';

  @override
  String get alarmStyleRowHint => 'Sessiz modda çalıp çalmayacağı';

  @override
  String get recommendedRowHint => 'Ana sayfada önerdiğimiz egzersizler';

  @override
  String get weightStepSetting => 'Ağırlık adımı';

  @override
  String get weightStepHint => '− ve + düğmelerinin eklediği miktar';

  @override
  String get prBestWorkout => 'En iyi antrenman';

  @override
  String get mergeExercise => 'Birleştir';

  @override
  String mergeExerciseInto(String name) {
    return '$name şununla birleştir…';
  }

  @override
  String get mergeExerciseTitle => 'Egzersizler birleştirilsin mi?';

  @override
  String mergeExerciseBody(String from, String to) {
    return '“$from” geçmişinin tamamı “$to” egzersizine taşınır. “$from” kitaplığında kalır. Bu geri alınamaz.';
  }

  @override
  String get mergedToast => 'Geçmiş birleştirildi';

  @override
  String get nutrition => 'Beslenme';

  @override
  String get nutritionHomeEmpty => 'Su, protein ve kalori';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g protein';
  }

  @override
  String get nutritionToday => 'Bugün';

  @override
  String get nutritionYesterday => 'Dün';

  @override
  String get nutritionGoals => 'Günlük hedefler';

  @override
  String get kcalLabel => 'KALORİ';

  @override
  String get kcalOver => 'fazla';

  @override
  String get waterLabel => 'SU';

  @override
  String get waterDone => 'Hedefe ulaşıldı';

  @override
  String get waterCustom => 'Başka miktar';

  @override
  String get glassSize => 'Bardak boyutu';

  @override
  String get supplementsLabel => 'TAKVİYELER';

  @override
  String get supplementsEmpty =>
      'Eklemek için birine dokun ya da kendin için +.';

  @override
  String get addSupplement => 'Yeni takviye';

  @override
  String get supplementNameHint => 'Kreatin, D vitamini…';

  @override
  String removeSupplementTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get removeSupplementBody => 'İşaretlediğin günler de onunla gider.';

  @override
  String get suppCreatine => 'Kreatin';

  @override
  String get suppVitaminD => 'D vitamini';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => 'Magnezyum';

  @override
  String get suppMultivitamin => 'Multivitamin';

  @override
  String get suppCaffeine => 'Kafein';

  @override
  String get myFoods => 'Yiyeceklerim';

  @override
  String get newFood => 'Yeni yiyecek';

  @override
  String get editFood => 'Yiyeceği düzenle';

  @override
  String get foodNameHint => 'Whey, yulaf, ekmek…';

  @override
  String get servingLabel => 'PORSİYON';

  @override
  String get servingHint => '1 ölçek · 30 g';

  @override
  String get perServing => 'PORSİYON BAŞINA';

  @override
  String get servingsLabel => 'Porsiyon';

  @override
  String get foodPhotoHint => 'Düz bir zeminde çıkartmaya dönüşür.';

  @override
  String get cutoutWorking => 'Kesiliyor…';

  @override
  String get cutoutTry => 'Kes';

  @override
  String get cutoutKeep => 'Fotoğrafın tamamı';

  @override
  String deleteFoodTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get deleteFoodBody => 'Yiyeceklerinden çıkar. Kaydettiklerin kalır.';

  @override
  String get mealBreakfast => 'Kahvaltı';

  @override
  String get mealLunch => 'Öğle yemeği';

  @override
  String get mealDinner => 'Akşam yemeği';

  @override
  String get mealSnacks => 'Ara öğün';

  @override
  String get nothingLogged => 'Henüz bir şey kaydedilmedi.';

  @override
  String addToMeal(String meal) {
    return 'Ekle: $meal';
  }

  @override
  String get quickAdd => 'Hızlı ekle';

  @override
  String get quickAddHint => 'Sadece sayılar, yiyecek kaydetmeden.';

  @override
  String get quickAddName => 'Neydi? (isteğe bağlı)';

  @override
  String get logFood => 'Ekle';

  @override
  String loggedToast(String meal) {
    return 'Eklendi: $meal';
  }

  @override
  String get entryRemoved => 'Silindi';

  @override
  String get goalsFromProfile => 'Profilimden hesapla';

  @override
  String get goalsFromProfileHint =>
      'Profilindeki kalori, kilogram başına 1,8 g protein ve 35 ml su.';

  @override
  String get kcalEaten => 'Yenen';

  @override
  String get kcalRemaining => 'Kalan';

  @override
  String waterTapHint(String amount) {
    return 'Bardağa dokun: + $amount';
  }

  @override
  String get shakeEmpty => 'Shake’ini seçmek için dokun';

  @override
  String shakeTapHint(String name) {
    return 'Dokun: + $name';
  }

  @override
  String get shakePick => 'Shake’in';

  @override
  String get shakePickHint => 'Bardağa dokun, tek seferde kaydedilsin.';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'K';

  @override
  String get fatLetter => 'Y';

  @override
  String get addBurnedLabel => 'Yakılan kaloriyi ekle';

  @override
  String get addBurnedHint =>
      'Yakılan kalori antrenman süren ve kilondan tahmin edilir.';

  @override
  String get amountLabel => 'Miktar';

  @override
  String amountIn(String unit) {
    return 'Miktar ($unit)';
  }

  @override
  String get bodyweightLabel => 'Kilo';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yiyecek kopyalandı',
      one: '1 yiyecek kopyalandı',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Kaydettiklerin olduğu gibi kalır.';

  @override
  String get fiberLabel => 'Lif';

  @override
  String get sugarLabel => 'Şeker';

  @override
  String get sodiumLabel => 'Sodyum';

  @override
  String get foodDatabase => 'Yiyecek veritabanı';

  @override
  String get kcalBurned => 'Yakılan';

  @override
  String get mealOptions => 'Öğün seçenekleri';

  @override
  String get moreNutrients => 'Lif, şeker ve sodyum';

  @override
  String ofGoal(int goal, String unit) {
    return '$goal $unit hedefin';
  }

  @override
  String per100(String unit) {
    return '100 $unit başına';
  }

  @override
  String get perServingShort => 'porsiyon başına';

  @override
  String get foodCategory => 'KATEGORİ';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adet',
      one: '1 adet',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dilim',
      one: '1 dilim',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ölçek',
      one: '1 ölçek',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yemek kaşığı',
      one: '1 yemek kaşığı',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çay kaşığı',
      one: '1 çay kaşığı',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count su bardağı',
      one: '1 su bardağı',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bardak',
      one: '1 bardak',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Son kullanılanlar';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yiyecek',
      one: '1 yiyecek',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Yeniden adlandır';

  @override
  String get repeatFrom => 'Şuradan tekrarla';

  @override
  String get repeatNone => 'Bu öğün için başka günlerde henüz kayıt yok.';

  @override
  String get restDayGoals => 'Dinlenme günlerinde farklı hedefler';

  @override
  String get trainingDays => 'Antrenman günleri';

  @override
  String get restDays => 'Dinlenme günleri';

  @override
  String get trainingDay => 'Antrenman günü';

  @override
  String get saveAsMeal => 'Öğün olarak kaydet';

  @override
  String get savedMealNameHint => 'ör. Her zamanki kahvaltı';

  @override
  String get savedMealToast => 'Öğün kaydedildi';

  @override
  String get savedMeals => 'Kayıtlı öğünler';

  @override
  String get searchFoodsHint => 'Yiyecek ara';

  @override
  String get searchFoodsEmpty =>
      '500’den fazla fotoğraflı yiyecek arasında ara ya da kendininkini ekle.';

  @override
  String searchFoodsNone(String query) {
    return '“$query” için sonuç yok. Kendi yiyeceğin olarak oluştur.';
  }

  @override
  String get servingWeight => 'GRAM';

  @override
  String get weekAverage => 'Bu hafta';

  @override
  String get weekAvgEnergy => 'Günlük ortalama';

  @override
  String get weekAvgProtein => 'Günlük protein';

  @override
  String get weekEnergyOnTarget => 'Hedefte kalori';

  @override
  String get weekProteinOnTarget => 'Hedefte protein';

  @override
  String weekProteinAvg(int grams) {
    return 'Günde $grams g protein';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days günün $met günü hedefte';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün kaydedildi',
      one: '1 gün kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Henüz bir şey kaydedilmedi';

  @override
  String get weekOnTargetHint =>
      'Hedefte: kalori hedefin %10 yakınında ve proteinin en az %90’ı.';

  @override
  String get weightGoalLabel => 'Hedef kilo';

  @override
  String weightGoalTitle(String unit) {
    return 'Hedef kilo ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Hedef $weight';
  }

  @override
  String get weightGoalNone => 'Hedef koymak için basılı tut';

  @override
  String get weightGoalReached => 'Hedefe ulaşıldı';

  @override
  String weightToLose(String weight) {
    return 'Verilecek $weight';
  }

  @override
  String weightToGain(String weight) {
    return 'Alınacak $weight';
  }

  @override
  String get aminoHis => 'histidin';

  @override
  String get aminoIle => 'izolösin';

  @override
  String get aminoLeu => 'lösin';

  @override
  String get aminoLys => 'lizin';

  @override
  String get aminoSaa => 'metiyonin';

  @override
  String get aminoAaa => 'fenilalanin';

  @override
  String get aminoThr => 'treonin';

  @override
  String get aminoTrp => 'triptofan';

  @override
  String get aminoVal => 'valin';

  @override
  String get animalProtein => 'Hayvansal protein';

  @override
  String get proteinQuality => 'Protein kalitesi';

  @override
  String get qualityComplete => 'Tam';

  @override
  String get qualityAlmost => 'Neredeyse tam';

  @override
  String get qualityIncomplete => 'Eksik';

  @override
  String get qualityNoData => 'Henüz veri yok';

  @override
  String get qualityNoDataHint =>
      'Amino asitlerini görmek için veritabanından yiyecek kaydet.';

  @override
  String get qualityAllCovered =>
      'Dokuz temel amino asidin hepsi karşılanıyor.';

  @override
  String qualityLimiting(String amino) {
    return '$amino eksik. Bundan zengin yiyeceklerle birleştir.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Proteininin %$pct’i ile hesaplandı: kendi yiyeceklerinde amino asit verisi yok.';
  }

  @override
  String get fatTypes => 'Yağ türleri';

  @override
  String get fatSaturated => 'Doymuş';

  @override
  String get fatMono => 'Tekli';

  @override
  String get fatPoly => 'Çoklu';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Doymuş $grams g, en fazla $limit g (kalorinin %10’u)';
  }

  @override
  String get sugarSodium => 'Şeker ve sodyum';

  @override
  String get shakeCard => 'Protein shake';

  @override
  String get mealOther => 'Öğün';

  @override
  String get mealAdd => 'Öğün ekle';

  @override
  String get mealAddHint => 'ör. Antrenman öncesi';

  @override
  String get mealsOfDay => 'Günün öğünleri';

  @override
  String get mealsHint =>
      'İstediğin kadar oluştur. Birini silersen içindekiler üsttekine geçer.';

  @override
  String get trackersTitle => 'Özelleştir';

  @override
  String get trackersHint => 'Sadece takip etmek istediklerini bırak.';

  @override
  String get trackersDaily => 'Günün özeti';

  @override
  String get trackersDetail => 'Ayrıntılı';

  @override
  String get trackersCards => 'Kartlar';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Yeni parti';

  @override
  String get prepNew => 'Yeni parti';

  @override
  String get prepEdit => 'Partiyi düzenle';

  @override
  String get prepHint =>
      'Tencerenin tamamını bir kez kaydet, sonra azar azar ye.';

  @override
  String get prepEmpty =>
      'Birkaç günlük mü pişirdin? Bir kez kaydet, sonra kalandan ne kadar yediğini söyle yeter.';

  @override
  String get prepNameHint => 'ör. Tavuklu pilav';

  @override
  String get prepDefaultName => 'Parti';

  @override
  String get prepIngredients => 'Malzemeler';

  @override
  String get prepAddIngredient => 'Malzeme ekle';

  @override
  String get prepCookedWeight => 'PİŞMİŞ AĞIRLIK';

  @override
  String prepCookedHint(String grams) {
    return 'Kesin sayılar için tencereyi pişince tart. Boş = toplam çiğ ağırlık ($grams g).';
  }

  @override
  String get prepNeedWeight =>
      'Pişmiş ağırlığı gir: bazı malzemelerin gramı yok.';

  @override
  String prepLeftOf(String left, String total) {
    return '$total’nin $left’ı kaldı';
  }

  @override
  String get prepOfWhatsLeft => 'Kalanın %’si';

  @override
  String get prepAll => 'Hepsi';

  @override
  String prepLogAmount(String grams) {
    return '$grams kaydet';
  }

  @override
  String get prepWeighLeft => 'Kalanı tart';

  @override
  String get prepFinished => 'Bu parti bitti.';

  @override
  String get approxValues => 'Yaklaşık';

  @override
  String get editValues => 'Değerleri düzenle';

  @override
  String get editValuesHint =>
      'Sadece bu kaydı değiştirir. Yiyeceği bir dahaki sefer için düzeltmek istersen Yiyeceklerim’den düzenle.';

  @override
  String get editLibraryHint =>
      'Aynı fotoğrafla senin yiyeceğin olarak kaydedilir';

  @override
  String per100Line(String energy, String unit) {
    return '100 $unit başına $energy';
  }

  @override
  String get rawLabel => 'Çiğ';

  @override
  String get cookedLabel => 'Pişmiş';

  @override
  String get rawHint => 'Pişirmeden önceki ağırlık';

  @override
  String cookedHint(String factor) {
    return 'Pişmiş ağırlık (çiğ ağırlığın ×$factor katı)';
  }

  @override
  String get servingsUnit => 'porsiyon';

  @override
  String logAmount(String energy) {
    return 'Kaydet · $energy';
  }

  @override
  String get catFruit => 'Meyve';

  @override
  String get catVeg => 'Sebze';

  @override
  String get catMeat => 'Et';

  @override
  String get catFish => 'Balık';

  @override
  String get catEgg => 'Yumurta';

  @override
  String get catDairy => 'Süt ürünleri';

  @override
  String get catGrain => 'Tahıllar';

  @override
  String get catBakery => 'Ekmek';

  @override
  String get catLegume => 'Baklagiller';

  @override
  String get catNut => 'Kuruyemiş';

  @override
  String get catOil => 'Yağlar';

  @override
  String get catPantry => 'Kiler';

  @override
  String get catDrink => 'İçecekler';

  @override
  String get catSauce => 'Soslar';

  @override
  String get catSpice => 'Baharatlar';

  @override
  String get searchFoodsPrompt => 'Ne yedin?';

  @override
  String get shelfEmpty =>
      'Bir yiyecek ara ya da kendininkinin fotoğrafını çek: en çok kaydettiklerin burada çıkar.';

  @override
  String get repeatEntry => 'Tekrarla';

  @override
  String get notifSuppChannel => 'Takviyeler';

  @override
  String get notifSuppChannelWhy =>
      'Takviyelerini almak için günlük hatırlatma';

  @override
  String get energySplit => 'Kaloriler nereden geliyor';

  @override
  String get typicalServing => 'Tipik porsiyon';

  @override
  String cookedYieldLine(String factor) {
    return 'Çiğ ağırlığının $factor katı gelir';
  }

  @override
  String get readyDishes => 'Yemekler';

  @override
  String weightLastLine(String weight) {
    return 'Son tartı $weight';
  }

  @override
  String get proteinAnimalShort => 'Hayvansal';

  @override
  String get proteinPlantShort => 'Bitkisel';

  @override
  String kcalFromMacros(String value) {
    return 'Bu makrolar yaklaşık $value ediyor';
  }

  @override
  String get useValue => 'Kullan';

  @override
  String get suppRowHint =>
      'İşaretlemek için dokun · ayrıntılar için basılı tut';

  @override
  String get suppPhoto => 'Fotoğraf';

  @override
  String get suppDose => 'Doz';

  @override
  String get suppDoseHint => '5 g, 2 kapsül…';

  @override
  String get suppRemind => 'Bana hatırlat';

  @override
  String mealPlanDefault(int n) {
    return 'Plan $n';
  }

  @override
  String get mealPlansTitle => 'Öğün planları';

  @override
  String get mealPlanNew => 'Yeni plan';

  @override
  String fromPlan(String name) {
    return '$name planından';
  }

  @override
  String get logPlan => 'Kaydet';

  @override
  String get planFromDay => 'Bu günü kopyala';

  @override
  String get planNewHint =>
      'Günlerini programların gibi planla, sonra tek dokunuşla bütün bir öğünü kaydet.';

  @override
  String get planLogDay => 'Boş öğünleri kaydet';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yiyecek kaydedildi',
      one: '1 yiyecek kaydedildi',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Plan yok';

  @override
  String get planWeekHint => 'Bir güne plan vermek için ona dokun.';

  @override
  String get planDuplicate => 'Çoğalt';

  @override
  String planDeleteTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get planDeleteBody =>
      'Rutinlerin kalır. Sadece bu kayıtlı hafta silinir.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Beslenme';

  @override
  String get nutritionBetaHint => 'Öğünler, su ve takviyeler';

  @override
  String get nutritionAboutTitle => 'Beslenme hakkında';

  @override
  String get nutritionAboutSub => 'Ne olduğu ve asla ne olmayacağı.';

  @override
  String get nutritionAboutWhatTitle => 'Antrenmanının bir parçası';

  @override
  String get nutritionAboutWhat =>
      'Öğünlerini, suyunu, proteinini ve takviyelerini antrenmanlarının hemen yanında kaydetmenin basit bir yolu. GymMane her şeyden önce bir spor salonu uygulaması: Beslenme her şeyi tek bir yerde tutman için var, bir diyet uygulamasının yerini almak için değil.';

  @override
  String get nutritionAboutScanTitle => 'Tarayıcı yok, asla';

  @override
  String get nutritionAboutScan =>
      'Bir barkodu tarayıp her şeyin kendiliğinden dolması kullanışlı olurdu. Ama bunun için internet ve devasa bir çevrimiçi gıda veritabanı gerekir ve yediklerin başkalarının sunucularına gider. Bu veriler ne zaman yediğini, ne yediğini ve vücuduna nasıl baktığını gösterir; reklam için kullanılabilir ya da büyük şirketlerin eline geçebilir. Bu yüzden tarayıcı yok ve olmayacak.';

  @override
  String get nutritionAboutLocalTitle => 'Her şey telefonunda';

  @override
  String get nutritionAboutLocal =>
      'Uygulamada fotoğraflı 500’den fazla yiyecek var. Kendi yiyeceklerini ekleyebilir, fotoğraflarını değiştirebilir ve değerlerini düzenleyebilirsin. GymMane’in geri kalanı gibi her şey telefonunda kalır.';

  @override
  String get nutritionAboutBetaTitle => 'Hâlâ beta';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Eksik bir şey varsa GitHub’da öner. Yalnızca tarayıcı ya da daha büyük bir gıda veritabanı olmasın: gizliliğinin yanı sıra uygulamayı çok daha ağır yapar. Beslenmeye ihtiyacın yok mu? Ayarlar’dan kapat, verilerin kalır.';

  @override
  String get nutritionAboutSuggest => 'Fikir öner';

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
  String get nutritionAboutOk => 'Anladım';

  @override
  String get planShare => 'Paylaş';

  @override
  String get planImport => 'Plan içe aktar';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plan içe aktarıldı',
      one: '1 plan içe aktarıldı',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Bu dosyada öğün planı yok.';

  @override
  String get planMoveUp => 'Yukarı taşı';

  @override
  String get planMoveDown => 'Aşağı taşı';

  @override
  String get cutoutEdit => 'Kesimi düzelt';

  @override
  String get cutoutEditHint =>
      'Silmek ya da geri getirmek için sürükle. Bir alanı tamamen kaldırmak ya da geri getirmek için ona dokun. Yakınlaştırmak için iki parmakla aç.';

  @override
  String get cutoutErase => 'Sil';

  @override
  String get cutoutRestore => 'Geri getir';

  @override
  String get cutoutReset => 'Otomatiğe dön';

  @override
  String get cutoutByHand => 'Elle kes';

  @override
  String notifSuppTitleFor(String names) {
    return 'Alma zamanı: $names';
  }

  @override
  String get notifSuppTap => 'Aldıktan sonra GymMane\'de işaretle.';

  @override
  String get suppNoneToday => 'Bugün alınacak bir şey yok.';

  @override
  String get suppOtherDays => 'Diğer günler';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n günde bir',
      one: 'Her gün',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Her gün';

  @override
  String suppFromDate(String date) {
    return '$date tarihinden itibaren';
  }

  @override
  String suppUntilDate(String date) {
    return '$date tarihine kadar';
  }

  @override
  String get suppSomeDays => 'Bazı günler';

  @override
  String get suppEveryShort => 'X günde bir';

  @override
  String get suppWhen => 'Ne zaman';

  @override
  String get suppEveryLead => 'Her';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'günde bir',
      one: 'gün',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Başlangıç';

  @override
  String get suppEnds => 'Bitiş';

  @override
  String get suppTomorrow => 'Yarın';

  @override
  String get suppPickDate => 'Tarih seç';

  @override
  String get suppNever => 'Hiçbir zaman';

  @override
  String get suppOneWeek => '1 hafta sonra';

  @override
  String get suppOneMonth => '1 ay sonra';

  @override
  String get planPickHint =>
      'Bu gün için planı seç ya da yeni bir tane oluştur.';

  @override
  String planSetForDay(String day) {
    return 'Plan $day için ayarlandı';
  }

  @override
  String get planSaved => 'Plan kaydedildi';

  @override
  String get planDiscardTitle => 'Değişiklikler atılsın mı?';

  @override
  String get planDiscardBody => 'Değiştirdiklerin kaydedilmeyecek.';

  @override
  String get planDiscard => 'At';

  @override
  String get planEdit => 'Planı düzenle';

  @override
  String get planNameHint => 'Yaz, seyahat…';

  @override
  String get planDaysQuestion => 'Hangi günler?';

  @override
  String get planDaysHint =>
      'O günlerde Beslenme\'de görünür, böylece tek dokunuşla kaydedersin.';

  @override
  String get planDaysNone => 'En az bir gün seç, yoksa hiçbir yerde görünmez.';

  @override
  String get planNothingToLog => 'Bu öğünler zaten kaydedildi';

  @override
  String get planSave => 'Planı kaydet';

  @override
  String get planToday => 'Bugünün planı';

  @override
  String get planLogRest => 'Kalanı kaydet';

  @override
  String get dishNew => 'Yemeğimi oluştur';

  @override
  String get dishNewHint =>
      'Malzemeleri ve miktarları seç, kaydet ve tek dokunuşla ekle.';

  @override
  String get dishEdit => 'Yemeği düzenle';

  @override
  String get dishNameHint => 'Örn. Annemin mercimeği';

  @override
  String get dishIngredients => 'Malzemeler';

  @override
  String get dishEmptyHint =>
      'İçine ne girdiğini, genelde yediğin miktarla ekle.';

  @override
  String get dishSave => 'Yemeği kaydet';

  @override
  String get dishNeedsName => 'Bir ad ver';

  @override
  String get dishNeedsItems => 'En az bir malzeme ekle';

  @override
  String get suppHistory => 'Son 14 gün';

  @override
  String suppTakenOf(int n, int total) {
    return '$total içinden $n alındı';
  }

  @override
  String get suppNoReminder => 'Hatırlatma yok';

  @override
  String get suppMarkTaken => 'Alındı olarak işaretle';

  @override
  String get suppUnmark => 'İşareti kaldır';

  @override
  String get suppEdit => 'Düzenle';

  @override
  String get mealMoveTo => 'Şuraya taşı';

  @override
  String get mealClear => 'Öğünü temizle';

  @override
  String get mealCleared => 'Öğün temizlendi';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yiyecek taşındı',
      one: '1 yiyecek taşındı',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Bütün günü tekrarla';

  @override
  String createFoodNamed(String name) {
    return '“$name” oluştur';
  }

  @override
  String get entryDay => 'Gün';

  @override
  String get movedToDay => 'Taşındı';

  @override
  String get favFoodsHint => 'Bir yiyecekte ☆\'a dokun';

  @override
  String get favFoodsEmpty =>
      'Bir yiyeceği burada bir dokunuş uzakta tutmak için yıldızına dokun.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğün',
      one: '1 öğün',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty =>
      'Bir öğünü ••• menüsünden kaydet ya da kendi yemeğini oluştur.';

  @override
  String get sugarLimitLabel => 'Şeker sınırı';

  @override
  String get sodiumLimitLabel => 'Sodyum sınırı';

  @override
  String get waterOptions => 'Su seçenekleri';

  @override
  String get waterNone => 'Henüz su kaydedilmedi.';

  @override
  String get waterDailyGoal => 'Günlük su';

  @override
  String get trackersScreen => 'Ekran';

  @override
  String get vesselMotion => 'Hareketli su ve shaker';

  @override
  String get vesselMotionHint =>
      'Ekran yavaş geliyorsa kapat: bardaklar yine dolar, sadece hareket etmeyi bırakırlar.';

  @override
  String get planFixedWeek => 'Sabit hafta';

  @override
  String get planRotation => 'Rotasyon';

  @override
  String get rotationTitle => 'ROTASYON';

  @override
  String get rotationHint =>
      'Sıradaki, gün fark etmeksizin son antrenmanından sonra gelendir.';

  @override
  String get rotationEmpty => 'Rutinlerini yapacağın sırayla ekle: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return 'Bu turda $total içinden $done tamam';
  }

  @override
  String get rotationNext => 'Sıradaki';

  @override
  String get rotationAdd => 'Rutin ekle';

  @override
  String get rotationPickHint => 'Dokunduğun sırayla eklenir.';

  @override
  String get rotationSkip => 'Sıradakine geç';

  @override
  String get rotationRestart => 'Yeni tura başla';

  @override
  String get rotationMakeNext => 'Sıradaki yap';

  @override
  String get rotationRemove => 'Rotasyondan çıkar';

  @override
  String rotationPlace(int n, int total) {
    return 'Rotasyonda $total içinden $n';
  }

  @override
  String get moveToDay => 'Başka bir güne taşı';

  @override
  String get moveToDayHint => 'Sadece bu sefer; haftalık planın aynı kalır.';

  @override
  String get movedToast => 'Antrenman taşındı';

  @override
  String get backToPlan => 'Haftalık plana dön';

  @override
  String get tomorrow => 'Yarın';

  @override
  String get untrainedTab => 'Çalışılmayan';

  @override
  String get untrainedRecent => 'Yakın';

  @override
  String get untrainedLong => 'Uzun süre önce';

  @override
  String untrainedWaiting(String list) {
    return 'En uzun süredir bekleyen: $list';
  }

  @override
  String get untrainedAllRecent => 'Bu hafta her kas çalıştı. Güzel.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün önce',
      one: 'Dün çalışıldı',
      zero: 'Bugün çalışıldı',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Henüz çalışılmadı';

  @override
  String get layoutSetting => 'Antrenman görünümü';

  @override
  String get layoutCards => 'Kartlar';

  @override
  String get layoutList => 'Liste';

  @override
  String get layoutHint =>
      'Kartlar her seferinde bir egzersiz gösterir. Liste tüm antrenmanı tek ekranda, set set gösterir.';

  @override
  String get layoutRowHint => 'Tek tek egzersiz ya da hepsi liste halinde';

  @override
  String get previousCol => 'ÖNCEKİ';

  @override
  String get usePrevious => 'Geçen seferki değerleri kullan';

  @override
  String get skipShort => 'Geç';

  @override
  String get moveUp => 'Yukarı taşı';

  @override
  String get moveDown => 'Aşağı taşı';

  @override
  String get widgetNutritionOff =>
      'Bu widget\'ı kullanmak için Ayarlar › Beta\'dan Beslenme\'yi aç.';

  @override
  String get widgetNutritionOffHome =>
      'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Shake\'ini seç';

  @override
  String get heatRangeSetting => 'Aktivite takvimi';

  @override
  String get heatRangeWeeks => '12 hafta';

  @override
  String get heatRangeYear => '12 ay';

  @override
  String get heatRangeHint =>
      '12 ay tüm yılı gösterir. İlk antrenmanına kadar geri gitmek için yana kaydır.';

  @override
  String get pdfPlan => 'PDF olarak plan';

  @override
  String get pdfPlanHint =>
      'Haftan ve tüm rutinlerinle düzenli bir sayfa; yazdırmaya ya da göndermeye hazır.';

  @override
  String get pdfExport => 'PDF olarak dışa aktar';

  @override
  String get pdfFooter => 'Ücretsiz, açık kaynak ve çevrimdışı';

  @override
  String get shakeTag => 'Bu bir shake';

  @override
  String get shakeTagHint => 'Shake\'in bölümünde görünür';

  @override
  String get shakeNone =>
      'Shake\'lerini işaretle, burada yalnızca onlar görünsün.';

  @override
  String get shakeMarkLabel => 'SHAKE OLARAK İŞARETLE';

  @override
  String get shakeNew => 'Yeni shake';

  @override
  String get shakeUntag => 'Shake değil';

  @override
  String get pdfKicker => 'ANTRENMAN PLANI';

  @override
  String get pdfStatDays => 'GÜN / HAFTA';

  @override
  String get pdfStatMinutes => 'DK / ANTRENMAN';

  @override
  String pdfMinutes(int n) {
    return '≈ $n dk';
  }

  @override
  String get workoutNotesTitle => 'Egzersiz notları';

  @override
  String get workoutNoteEvery => 'Her seferinde';

  @override
  String get workoutNoteNext => 'Bir dahaki sefere';

  @override
  String get workoutNoteEveryHint =>
      'Bu egzersizi her yaptığında görünür. Koltuk veya makara ayarı için ideal.';

  @override
  String get workoutNoteNextHint =>
      'Sadece bir dahaki sefere görünür, sonra kaybolur.';

  @override
  String workoutNoteFromLast(String date) {
    return 'Geçen seferden · $date';
  }

  @override
  String get workoutNoteHint => 'Koltuk 2. delikte, makara 19’da…';

  @override
  String get notePinWorkout => 'Antrenmanda göster';

  @override
  String get assistedSetting => 'Destekli makine';

  @override
  String get assistedSettingHint =>
      'Ağırlık sana yardım eder, yani az olan daha iyi: rekorlar ve öneriler aşağı iner.';

  @override
  String get assistedRecordHint => 'En az destek';

  @override
  String get trainAgainLabel => 'Henüz antrenman yapmadın mı? Tekrar hatırlat';

  @override
  String get trainAgainOff => 'Hayır';

  @override
  String trainAgainAfter(int n) {
    return '+$n sa';
  }

  @override
  String get trainAgainHint =>
      'Yalnızca bir kez ve o gün antrenman kaydetmediysen.';

  @override
  String get notifTrainAgainBody => 'Bugün antrenman için hâlâ vaktin var.';

  @override
  String nextDeload(int n) {
    return 'daha hafif: üst üste $n antrenmanda tüm tekrarlar yok';
  }

  @override
  String get historyTitle => 'Geçmiş';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ANTRENMAN',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Bu ay antrenman yok';

  @override
  String get historyEmptyHint =>
      'Diğer ayları görmek için yana kaydır ya da okları kullan.';

  @override
  String historyMore(int n) {
    return '+$n daha';
  }

  @override
  String get stopwatch => 'Kronometre';

  @override
  String get proteinSource => 'Protein kaynağı';

  @override
  String get proteinMixedShort => 'Karışık';

  @override
  String get kcalActive => 'aktif';

  @override
  String get kcalEstimated => 'tahmini';

  @override
  String get kcalYours => 'senin değerin';

  @override
  String kcalTotalRest(String value) {
    return 'toplam $value, dinlenirken yaktıkların dahil';
  }

  @override
  String get inclineLabel => 'Eğim';

  @override
  String get kcalUseOwn => 'Kendi değerimi kullan';

  @override
  String get kcalBackToEstimate => 'Tahmine dön';

  @override
  String get kcalNeedsData => 'Kaloriyi tahmin etmek için mesafe ve süre ekle';

  @override
  String get kcalHowEstimated =>
      'Mesafe, süre, eğim ve kilona göre tahmin edildi (ACSM formülü).';

  @override
  String get kcalOwnTitle => 'Aktif kalori';

  @override
  String get planMine => 'Planım';

  @override
  String get planNew => 'Yeni plan';

  @override
  String get planSaveWeek => 'Bu haftayı kaydet';

  @override
  String get planSaveWeekHint =>
      'Mevcut haftayı dönebileceğin bir plan olarak sakla';

  @override
  String get planEmptyWeek => 'Boş bir hafta başlat';

  @override
  String get planEmptyWeekHint => 'Mevcut haftan plan olarak kayıtlı kalır';

  @override
  String get planName => 'Plan adı';

  @override
  String get planRename => 'Yeniden adlandır';

  @override
  String get planDelete => 'Planı sil';

  @override
  String get plansHint => 'Haftadaki değişiklikler seçili plana kaydedilir';

  @override
  String get progression => 'İlerleme';

  @override
  String get progManual => 'Manuel';

  @override
  String get progManualHint => 'Öneri yok: her ağırlığı sen seçersin.';

  @override
  String get progLinear => 'Doğrusal';

  @override
  String get progLinearHint => 'Tüm tekrarları yap, ağırlık artsın.';

  @override
  String get progDouble => 'Çift ilerleme';

  @override
  String get progDoubleHint =>
      'Aralığın üstüne kadar daha çok tekrar, sonra daha çok ağırlık.';

  @override
  String get progVolume => 'Tekrar, set ve ağırlık';

  @override
  String get progVolumeHint =>
      'Tekrarlar üste kadar, sonra bir set daha, sonra daha çok ağırlık.';

  @override
  String get progAmrap => 'Son set sonuna kadar';

  @override
  String get progAmrapHint =>
      'Son set: yapabildiğin kadar tekrar. Hedefi ikiye katlarsan iki kat artar.';

  @override
  String get progStep => 'Ağırlık artışı';

  @override
  String get progRange => 'Tekrar aralığı';

  @override
  String get progSets => 'Setler';

  @override
  String get progDeload => 'Hafiflet:';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n başarısızlıktan sonra',
      one: '1 başarısızlıktan sonra',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Azalt';

  @override
  String get progApply => 'Sonraki antrenmanı doldur';

  @override
  String get progApplyHint => 'Kapalıyken sadece öneri olarak görünür.';

  @override
  String get nextMoreReps => 'aynı ağırlık, bir tekrar fazla';

  @override
  String get nextAddSet => 'bir set fazla';

  @override
  String get nextAmrap => 'son set: yapabildiğin kadar';

  @override
  String fillDay(String amount) {
    return 'Gününü tamamla · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return '$kcal kalacak';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return '$kcal ve $grams g protein kalacak';
  }

  @override
  String leftAfterOver(String kcal) {
    return 'Hedefinin $kcal üstünde';
  }

  @override
  String perDayUnit(String unit) {
    return 'Günde $unit';
  }

  @override
  String get byZone => 'Bölgeye göre';

  @override
  String get importAlreadyHave =>
      'Bu programlar sende zaten var. Kopya olarak yeniden ekleyebilirsin.';

  @override
  String get importAsCopy => 'Kopya olarak ekle';

  @override
  String get routineExerciseNote => 'Rutin notu';

  @override
  String get importRoutineNotes => 'Eksik rutin notlarını ekle';

  @override
  String get routineNotesAdded => 'Rutin notları eklendi';

  @override
  String get importOwned => 'Zaten var';

  @override
  String get setDuplicated => 'Set kopyalandı';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Aralarında 15–30 saniye olan küçük bloklara bölünmüş bir set. Toplam tekrarı yaz.';

  @override
  String timesBodyweight(String value) {
    return 'vücut ağırlığının $value×';
  }

  @override
  String get archiveRoutine => 'Programı arşivle';

  @override
  String get routineArchived => 'Program arşivlendi';

  @override
  String get archivedRoutines => 'Arşivlenenler';

  @override
  String get autoBackup => 'Otomatik yedek';

  @override
  String get autoBackupHint =>
      'Tüm verilerini içeren bir ZIP dosyasını seçtiğin klasöre kaydeder. Bu klasörü Nextcloud, Syncthing veya başka bir uygulamayla eşitleyerek telefon dışında da bir kopya tut.';

  @override
  String get autoBackupFolder => 'Klasör seç';

  @override
  String get autoBackupNoFolder => 'Klasör yok';

  @override
  String get autoBackupOff => 'Kapalı';

  @override
  String get autoBackupWorkout => 'Her antrenmandan sonra';

  @override
  String get autoBackupDaily => 'Günde bir';

  @override
  String get autoBackupWeekly => 'Haftada bir';

  @override
  String get autoBackupOnLeave => 'Uygulamadan çıkınca';

  @override
  String get autoBackupKeep => 'Saklanacak kopya';

  @override
  String get autoBackupNow => 'Şimdi yedekle';

  @override
  String autoBackupLast(String when) {
    return 'Son yedek $when';
  }

  @override
  String get autoBackupNever => 'Henüz yedek yok';

  @override
  String get autoBackupLost => 'Son yedek kaydedilemedi. Klasörü yeniden seç.';

  @override
  String get autoBackupSaved => 'Yedek kaydedildi';

  @override
  String get prepPortions => 'Porsiyon';

  @override
  String get rotationAddRest => 'Dinlenme günü ekle';

  @override
  String get rotationRestHint => 'Ertesi gün kendiliğinden geçer';

  @override
  String get rotationRestToday => 'Bugün';

  @override
  String get rotationSkipRest => 'Bu dinlenmeyi atla';

  @override
  String rotationRestUpNext(String name) {
    return 'Sonra: $name';
  }

  @override
  String get trainAnyway => 'Yine de antrenman yap';

  @override
  String get healthTitle => 'Sağlık';

  @override
  String get healthSetting => 'Sağlık verileri';

  @override
  String get healthSettingHint => 'Health Connect verileri İlerleme\'de';

  @override
  String get healthPickTitle => 'Sağlık verileri';

  @override
  String get healthPickHint =>
      'Health Connect\'ten neyin alınacağını seç. Android her biri için bir kez sorar. Yalnızca okunur ve telefonundan asla çıkmaz.';

  @override
  String get healthGroupHeart => 'Kalp';

  @override
  String get healthGroupVitals => 'Yaşamsal değerler';

  @override
  String get healthGroupActivity => 'Aktivite';

  @override
  String get healthRestingHr => 'Dinlenme nabzı';

  @override
  String get healthHeartRate => 'Ortalama nabız';

  @override
  String get healthHrv => 'Kalp atış hızı değişkenliği';

  @override
  String get healthSpo2 => 'Kan oksijeni';

  @override
  String get healthRespiration => 'Solunum hızı';

  @override
  String get healthBloodPressure => 'Tansiyon';

  @override
  String get healthTemperature => 'Vücut ısısı';

  @override
  String get healthSleep => 'Uyku';

  @override
  String get healthDistance => 'Mesafe';

  @override
  String get healthFloors => 'Çıkılan kat';

  @override
  String get healthElevation => 'Kazanılan yükseklik';

  @override
  String get healthActiveKcal => 'Aktif kalori';

  @override
  String get healthNoData => 'Henüz veri yok';

  @override
  String get healthReadFailed => 'Okunamadı';

  @override
  String get healthAllow => 'İzin vermek için dokun';

  @override
  String get healthLast7 => 'Son 7 gün';

  @override
  String get healthAvg30 => '30 gün ort.';

  @override
  String get healthLow => 'En düşük';

  @override
  String get healthHigh => 'En yüksek';

  @override
  String get healthFrom => 'Health Connect\'ten · son 30 gün';

  @override
  String get healthBpm => 'atım/dk';

  @override
  String get healthBreaths => 'nefes/dk';

  @override
  String get weekTab => 'Hafta';

  @override
  String get muscleSetsList => 'Kas başına set';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint => 'İsteğe bağlı. Etikette yazmayanı boş bırak.';

  @override
  String get sessionPhotos => 'Antrenman fotoğrafları';

  @override
  String get sessionPhotosAdd => 'Fotoğraf ekle';

  @override
  String get sessionPhotosHint => 'Fotoğrafların bölümünde de durur.';

  @override
  String get ladderTitle => 'İlerleme';

  @override
  String get ladderHint =>
      'Adımları kolaydan zora sırala. Üst üste iki antrenmanda 3x8 yaptığında (yavaşlarda 5), GymMane bir sonrakini önerir.';

  @override
  String get ladderBuiltIn =>
      'Uygulamanın ilerlemesinden başlar. Adım ekle, çıkar ya da sırala; bu rutine ait olur.';

  @override
  String get ladderNone => 'Henüz yok. Oluşturmak için dokun.';

  @override
  String ladderStep(int n, int total) {
    return 'Adım $n / $total';
  }

  @override
  String get ladderAdd => 'Adım ekle';

  @override
  String get ladderInRoutine => 'Rutinde';

  @override
  String get ladderClear => 'Uygulamanınkini kullan';

  @override
  String get ladderPick => 'Bir adım seç';

  @override
  String get periodWeek => 'bu hafta';

  @override
  String get periodMonth => 'bu ay';

  @override
  String get periodYear => 'bu yıl';

  @override
  String get periodAll => 'tüm zamanlar';

  @override
  String get settingsSearch => 'Ayarlarda ara';

  @override
  String get settingsNoResults => 'Bu adla bir ayar yok';

  @override
  String get settingsGroupApp => 'Uygulaman';

  @override
  String get settingsGroupHome => 'Ana sayfa ve ekstralar';

  @override
  String get settingsGroupData => 'Veriler ve yardım';

  @override
  String get healthAllowAll => 'Hepsini aç';

  @override
  String get healthSeeAll => 'Tümünü gör';

  @override
  String get healthPinTitle => 'Kartta';

  @override
  String get healthPinHint => 'İlerleme kartı için en fazla 3 tane seç.';

  @override
  String get blurSetting => 'Bulanıklık efektleri';

  @override
  String get blurSettingHint => 'Telefon yavaşsa kapat';

  @override
  String get lowEndTitle => 'Telefonunun belleği az';

  @override
  String get lowEndBody =>
      'Bulanıklığı kapatınca her şey daha akıcı olur. Ayarlar → Genel\'den geri açabilirsin.';

  @override
  String get lowEndOff => 'Bulanıklığı kapat';

  @override
  String get lowEndKeep => 'Kalsın';

  @override
  String get momentsThisMonth => 'Bu ay';

  @override
  String get momentsDays => 'Fotoğraflı günler';

  @override
  String get awardsPick => 'Profil için seç';

  @override
  String get awardsPickHint => 'Profilinde görmek istediklerine dokun';

  @override
  String get gymPassPicture => 'Kodun fotoğrafını kaydet';

  @override
  String get gymPassPictureHint =>
      'Uygulamanın okuyamadığı kodlar için: fotoğrafını tam parlaklıkta gösterir';

  @override
  String get gymPassPictureFormat => 'Fotoğraf';

  @override
  String get gymPassUsePicture => 'Fotoğrafı kaydet';

  @override
  String get gymPassChangePicture => 'Fotoğrafı değiştir';

  @override
  String get cropTitle => 'Kodu kırp';

  @override
  String get cropHint => 'Köşeleri sürükle, yalnızca kod kalsın';

  @override
  String get rotatePhoto => 'Döndür';

  @override
  String get cardioNoSets => 'Kardiyo, haftalık kas başına setlerine sayılmaz';

  @override
  String get countsAsWater => 'Su sayılır';

  @override
  String get countsAsWaterHint =>
      'Suyla yapılan shake\'ler için: kaydedince suyuna da eklenir';

  @override
  String get waterPerServing => 'Porsiyon başına su';

  @override
  String get estOneRm => 'tahmini 1RM';

  @override
  String get newInWorkout => 'Bu antrenmanda yeni';

  @override
  String newInWorkoutHint(String routine) {
    return 'Az önce yaptığın setlerle $routine rutinine ekle. Rutinin geri kalanı aynı kalır.';
  }

  @override
  String get addedToRoutine => 'Eklendi';

  @override
  String get addShort => 'Ekle';

  @override
  String get allTimeLifted => 'KALDIRILAN';

  @override
  String get pctBodyweight => '% vücut ağırlığı';

  @override
  String get ofBodyweight => 'vücut ağırlığının';

  @override
  String get recoveryStateMid => 'Toparlanıyor';

  @override
  String get recoveryStateReady => 'Hazır';

  @override
  String recoveringIn(String time) {
    return '$time içinde toparlanır';
  }

  @override
  String readyIn(String time) {
    return '$time içinde hazır';
  }

  @override
  String get recoveryReadyNow => 'Yeniden çalışmaya hazır';

  @override
  String get restAfterThisSet => 'Bu setten sonra dinlenme';

  @override
  String restUsual(String time) {
    return 'Her zamanki: $time';
  }

  @override
  String get restJustToday => 'Sadece bu set için, bugün';

  @override
  String get restUseUsual => 'Her zamanki dinlenmeye dön';

  @override
  String get restChange => 'Değiştir';

  @override
  String get noRestTimer => 'Zamanlayıcı yok';

  @override
  String get sessionMuscles => 'Bu antrenmanın kasları';

  @override
  String get sessionMusclesHint =>
      'Soluk olanlar sırada, canlı olanlar bitti. Kas başına set, yardımcı kaslar yarım sayılır.';

  @override
  String get miniBodySetting => 'Rutinlerde küçük kas haritası';

  @override
  String get miniBodySettingHint => 'Her rutinin kasları';

  @override
  String get balanceTitle => 'Güç dengesi';

  @override
  String get balanceWhy => 'Nasıl çalışır';

  @override
  String get balanceGood => 'Temel hareketlerin dengede';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift geride: yaklaşık $gap eksik';
  }

  @override
  String get balanceHint =>
      'Son 4 ayın tahmini 1RM değerlerini klasik oranlarla karşılaştırır: squat %100, deadlift %120, bench %75, row %52, overhead press %45. Diğerlerinin çok altında kalan hareket genelde zayıf noktadır.';

  @override
  String get balanceEven => 'Dengede';

  @override
  String get balanceBehindShort => 'Geride';

  @override
  String get balanceAheadShort => 'Önde';

  @override
  String get holdProgress => 'Süreye göre ilerleme';

  @override
  String get holdProgressHint => 'Her seti tuttuğunda saniye ekler';

  @override
  String holdProgressOn(int s) {
    return 'Her seti tuttuğunda +$s sn';
  }

  @override
  String get paceTitle => 'Haftalık hız';

  @override
  String get paceOn => 'Hedefte';

  @override
  String get paceTooFast => 'Belirlediğin aralıktan hızlı';

  @override
  String get paceTooSlow => 'Belirlediğin aralıktan yavaş';

  @override
  String get paceWrongWay => 'Ters yönde';

  @override
  String get paceDrifting => 'Korumaya göre fazla oynuyor';

  @override
  String get paceSetAim => 'Hedefini seçmek için dokun';

  @override
  String get paceBasis =>
      'Son 3 haftanın tartı eğilimi; tuzlu bir akşam yemeği seni yanıltmasın diye.';

  @override
  String get paceAimTitle => 'Hedefin ne?';

  @override
  String get paceAimHint => 'Kart haftalık hızının uyup uymadığını söyler';

  @override
  String get paceLose => 'Ver';

  @override
  String get paceHold => 'Koru';

  @override
  String get paceGain => 'Al';

  @override
  String get paceAuto => 'Otomatik';

  @override
  String get paceLoseRange => 'Haftada kilonun %0,5–1’i';

  @override
  String get paceHoldRange => 'Haftada %0,25 içinde';

  @override
  String get paceGainRange => 'Haftada kilonun %0,25–0,5’i';

  @override
  String get paceAutoHint => 'Hedef kilonuna göre';

  @override
  String get weekShort => 'hf';

  @override
  String get weightStack => 'Ağırlık bloğu';

  @override
  String get weightStackHint =>
      'Bu makinenin gerçek ağırlıkları. + ve −, ilerleme ve deload sadece bunlara düşer.';

  @override
  String get weightStackOff => 'Kapalı: normal ağırlık adımları';

  @override
  String get stackFrom => 'Başlangıç';

  @override
  String get stackTo => 'Bitiş';

  @override
  String get stackEvery => 'Her';

  @override
  String get stackFill => 'Bloğu doldur';

  @override
  String get stackTapToFix =>
      'Garip bir ağırlığı düzeltmek veya silmek için dokun.';

  @override
  String get stackAddWeight => 'Ağırlık ekle';

  @override
  String get stackEditWeight => 'Pimdeki ağırlık';

  @override
  String get stackClear => 'Bloğu kaldır';

  @override
  String stackCount(int n) {
    return '$n ağırlık';
  }

  @override
  String get healthLinksTitle => 'Antrenmanlarınla';

  @override
  String get healthLinkHeart => 'Saatinden nabız';

  @override
  String get healthLinkHeartHint =>
      'Hangi saat kaydettiyse her antrenmanın ortalama ve en yüksek nabzı';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Başka uygulamalardan tartılar';

  @override
  String get healthLinkWeightHint =>
      'Tartının son 30 günlük ölçümleri. Senin yazdığın hiçbir değeri ezmez.';

  @override
  String get healthLinkDenied => 'Health Connect izin vermedi';

  @override
  String get healthOpenSettings => 'Aç';

  @override
  String hrMaxShort(int bpm) {
    return 'maks $bpm';
  }

  @override
  String get setNote => 'Bu sete not';

  @override
  String get setNoteHint => 'Tutuş, bir ağrı, işe yarayan bir ipucu…';

  @override
  String setNoteLast(String note) {
    return 'Geçen sefer: $note';
  }

  @override
  String get lastTimeNotes => 'Geçen sefer';

  @override
  String setNoteLine(int n, String note) {
    return 'Set $n · $note';
  }

  @override
  String get newMeasure => 'Yeni ölçü';

  @override
  String get newMeasureHint =>
      'Takip etmek istediğin her şey: bilek, dinlenme nabzı, vücut suyu…';

  @override
  String get measureKindLength => 'Uzunluk';

  @override
  String get measureKindLengthHint => 'Diğerleri gibi cm ya da inç';

  @override
  String get measureKindOther => 'Diğer';

  @override
  String get measureKindOtherHint => 'Kendi biriminle';

  @override
  String get measureUnit => 'Birim';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => 'Bilek, dinlenme nabzı…';

  @override
  String get measureRename => 'Yeniden adlandır';

  @override
  String measureDeleteTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get measureDeleteBody => 'Kaydettiğin tüm değerler de silinir.';

  @override
  String get measureDelete => 'Bu ölçüyü sil';

  @override
  String get measureEvery => 'Ölçmeyi hatırlat';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün sonra',
      one: 'Yarın',
      zero: 'Bugün',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Ölçme zamanı';

  @override
  String get notifMeasureChannel => 'Vücut ölçüleri';

  @override
  String get notifMeasureChannelWhy =>
      'Yeniden ölçme zamanı gelince bir hatırlatma.';

  @override
  String get notifMeasureTitle => 'Ölçme zamanı';

  @override
  String notifMeasureBody(int n) {
    return 'Sonuncudan beri $n gün. Aynı yer, günün aynı saati.';
  }

  @override
  String get healthLinkWrite => 'Antrenmanlarını kaydet';

  @override
  String get healthLinkWriteHint =>
      'Biten her antrenman saati ve türüyle Health Connect’e gider, böylece diğer uygulamalar da sayar. Son 30 günü de gönderir.';

  @override
  String get healthWorkoutTitle => 'Antrenman';

  @override
  String get circuits => 'Süreli devreler';

  @override
  String get circuitsHint => 'Saate göre çalışma ve dinlenme, tur tur';

  @override
  String get newCircuit => 'Yeni devre';

  @override
  String get editCircuit => 'Devreyi düzenle';

  @override
  String get circuitDefaultName => 'Devre';

  @override
  String get circuitNameHint => 'Ad, ör. Karın bitirici';

  @override
  String get circuitRounds => 'Turlar';

  @override
  String get circuitRoundRest => 'Turlar arası dinlenme';

  @override
  String get circuitWork => 'Çalışma';

  @override
  String get circuitRest => 'Dinlenme';

  @override
  String get circuitAdd => 'Egzersiz ekle';

  @override
  String get circuitEmpty =>
      'Egzersizleri yapacağın sırayla ekle. Biri iki kez olabilir, her taraf için yan plank gibi.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps egzersiz',
      one: '1 egzersiz',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds tur',
      one: '1 tur',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Başla';

  @override
  String get circuitGetReady => 'Hazırlan';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Tur $n/$total';
  }

  @override
  String circuitNext(String name) {
    return 'Sıradaki: $name';
  }

  @override
  String get circuitFinishLine => 'Sonuncusu, sonra bitti';

  @override
  String get circuitDone => 'Devre tamam';

  @override
  String circuitDoneBody(String time) {
    return '$time · geçmişine kaydedildi';
  }

  @override
  String get circuitStopTitle => 'Devre durdurulsun mu?';

  @override
  String get circuitStopBody =>
      'Şimdiye kadar yaptıkların geçmişine kaydedilir.';

  @override
  String get circuitStop => 'Durdur';

  @override
  String get circuitKeepGoing => 'Devam et';

  @override
  String circuitDeleteTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get circuitDeleteBody =>
      'Bununla yaptığın antrenmanlar geçmişinde kalır.';

  @override
  String get circuitPickExercise => 'Bir egzersiz seç';

  @override
  String get circuitNoSteps => 'En az bir egzersiz ekle';

  @override
  String get circuitPrevious => 'Önceki';

  @override
  String get circuitUpNext => 'Şimdi geliyor';

  @override
  String get foodGroupNew => 'Yeni kategori';

  @override
  String get foodGroupHint => 'Hazır yemekler, donuk…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yiyecek',
      one: '1 yiyecek',
      zero: 'Henüz yiyecek yok',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '$name silinsin mi?';
  }

  @override
  String get foodGroupDeleteBody =>
      'Yiyeceklerin kalır, sadece bu kategori olmadan.';

  @override
  String onbHello(String name) {
    return 'Merhaba, $name';
  }

  @override
  String get onbPlaceHero => 'yapabileceğin egzersiz';

  @override
  String get settingsRests => 'Dinlenme';

  @override
  String get settingsDuring => 'Antrenman sırasında';

  @override
  String get settingsLook => 'Görünüm';

  @override
  String get importCardTitle => 'Antrenmanlarını buraya getir';

  @override
  String get importCardBody => 'Hevy, Strong, FitNotes ve diğerlerinden';

  @override
  String get checkInTitle => 'Nasıldın?';

  @override
  String get checkInSleep => 'Uyku';

  @override
  String get checkInEnergy => 'Enerji';

  @override
  String get checkInSkip => 'İsteğe bağlı';

  @override
  String get checkInLevel1 => 'Berbat';

  @override
  String get checkInLevel2 => 'Zayıf';

  @override
  String get checkInLevel3 => 'İdare eder';

  @override
  String get checkInLevel4 => 'İyi';

  @override
  String get checkInLevel5 => 'Harika';

  @override
  String get checkInSetting => 'Uyku ve enerji';

  @override
  String get checkInSettingHint => 'Her antrenmanın sonunda sor';

  @override
  String get readinessTitle => 'Uyku ve enerji';

  @override
  String get readinessWaiting => 'Antrenmanlarını puanlamaya devam et';

  @override
  String get readinessWaitingHint =>
      'Birkaç iyi ve kötü günden sonra kaldırdıklarını nasıl değiştirdiklerini göreceksin.';

  @override
  String readinessSleepLess(int n) {
    return 'Az uyuduğun günlerde %$n daha az kaldırıyorsun';
  }

  @override
  String readinessSleepMore(int n) {
    return 'İlginç: az uyuduğun günlerde %$n daha fazla kaldırıyorsun';
  }

  @override
  String get readinessSleepNone => 'Uyku kaldırdıklarını pek değiştirmiyor';

  @override
  String readinessEnergyLess(int n) {
    return 'Enerjinin düşük olduğu günlerde %$n daha az kaldırıyorsun';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'Enerjinin düşük olduğu günlerde bile %$n daha fazla kaldırıyorsun';
  }

  @override
  String get readinessEnergyNone => 'Enerjin kaldırdıklarını pek değiştirmiyor';

  @override
  String get readinessHint =>
      'Her tahmini 1RM’yi önceki 90 gündeki en iyinle karşılaştırır.';

  @override
  String get readinessLast30 => 'Son 30 günün ortalaması';

  @override
  String get kindSport => 'Spor';

  @override
  String get clearWorkouts => 'Sadece antrenmanları sil';

  @override
  String get clearWorkoutsNone => 'Silinecek antrenman yok';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n antrenman silinsin mi?',
      one: '1 antrenman silinsin mi?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Geçmişin, rekorların ve madalyaların gider. Rutinler, egzersizler, fotoğraflar, ölçüler, beslenme ve ayarlar kalır. Geri almak isteyebilirsen önce yedek al.';

  @override
  String get clearWorkoutsConfirm => 'Antrenmanları sil';

  @override
  String get clearWorkoutsDone => 'Antrenmanlar silindi';

  @override
  String get reportTitle => 'Rapor';

  @override
  String get reportHint => 'Tarihleri seç ve PDF ya da CSV olarak paylaş';

  @override
  String get reportCustom => 'Diğer';

  @override
  String get reportPickRange => 'Tarih seç';

  @override
  String get reportEmpty => 'Bu tarihler arasında kayıt yok.';

  @override
  String get reportKicker => 'ANTRENMAN RAPORU';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'ANTRENMANLAR';

  @override
  String get reportPerWeek => 'HAFTADA';

  @override
  String get reportHours => 'SAAT';

  @override
  String get reportVsPrev =>
      'Yüzdeler hemen önceki aynı sayıda günle karşılaştırılır.';

  @override
  String get reportRecords => 'Yeni rekorlar';

  @override
  String get reportLifts => 'Egzersizler';

  @override
  String get reportSessionsCol => 'GÜN';

  @override
  String get reportBestCol => 'EN İYİ 1RM';

  @override
  String get reportChangeCol => 'DEĞİŞİM';

  @override
  String get reportBestHint =>
      'En iyi 1RM setlerinden tahmin edilir. Değişim, bu rapordaki egzersizin ilk ve son gününü karşılaştırır.';

  @override
  String get reportMuscles => 'Kas başına set';

  @override
  String get reportBody => 'Vücut ve toparlanma';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Beslenme · $n günlük ortalama',
      one: 'Beslenme · 1 günlük ortalama',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yeni rekor',
      one: '1 yeni rekor',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n egzersiz',
      one: '1 egzersiz',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return 'Günde $kcal ve $protein g protein · $days gün kayıtlı';
  }

  @override
  String get reportShareCsv => 'CSV dışa aktar';

  @override
  String get reportChooseCsv => 'Hangi CSV dosyalarının paylaşılacağını seç.';

  @override
  String get reportWeighIns => 'Tartılmalar';

  @override
  String get reportSessionDetails => 'Antrenman ayrıntıları';

  @override
  String get reportShareCsvBoth => 'CSV dışa aktar (antrenmanlar ve beslenme)';

  @override
  String fastMinutes(int n) {
    return '$n dk';
  }

  @override
  String fastHours(int n) {
    return '$n sa';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h sa $m dk';
  }

  @override
  String get fastTracker => 'Aralıklı oruç';

  @override
  String fastTitle(int fast, int eat) {
    return 'Oruç $fast:$eat';
  }

  @override
  String get fastOptions => 'Oruç seçenekleri';

  @override
  String get fastWindowOpen => 'Yeme penceresi açık';

  @override
  String get fastLeft => 'Kalan';

  @override
  String get fastDoneLabel => 'Hedefe ulaşıldı';

  @override
  String get fastIdle => 'Son öğününden sonra başlat';

  @override
  String fastLast(String time) {
    return 'Son oruç: $time';
  }

  @override
  String fastStreak(int n) {
    return 'Üst üste $n';
  }

  @override
  String fastReached(String time) {
    return 'Hedefini $time geçtin';
  }

  @override
  String fastEndsAt(String time) {
    return '$time saatinde bitiyor';
  }

  @override
  String fastSince(String time) {
    return '$time saatinden beri';
  }

  @override
  String get fastStartedAt => 'Oruca ne zaman başladın?';

  @override
  String get fastStart => 'Orucu başlat';

  @override
  String fastFromMeal(String time) {
    return '$time saatinden itibaren';
  }

  @override
  String get fastEnd => 'Orucu bitir';

  @override
  String get fastCancel => 'Bu orucu iptal et';

  @override
  String get fastPlan => 'Oruç planı';

  @override
  String get fastPlanHint => 'Oruç saatleri : yeme saatleri';

  @override
  String get fastThisWeek => 'Son 7 gün';

  @override
  String get fastCount => 'Oruçlar';

  @override
  String get fastReachedCount => 'Ulaşılan';

  @override
  String get fastAverage => 'Ortalama';

  @override
  String get fastHistory => 'Son oruçlar';

  @override
  String get notifFastLiveChannel => 'Oruç sürüyor';

  @override
  String get notifFastLiveChannelWhy => 'Oruç tutarken sessiz bir geri sayım.';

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
  String get notifFastChannel => 'Oruç';

  @override
  String get notifFastChannelWhy => 'Orucun bittiğinde haber verir.';

  @override
  String get notifFastLiveTitle => 'Oruç';

  @override
  String notifFastLiveBody(String time) {
    return 'Yeme penceren $time saatinde açılıyor';
  }

  @override
  String get notifFastDoneTitle => 'Oruç tamam';

  @override
  String notifFastDoneBody(int n) {
    return '$n saat. Yeme penceren açık.';
  }

  @override
  String get newExerciseHint =>
      'Sadece ad zorunlu. Gerisi yardımcı olur ama sonra da ekleyebilirsin.';

  @override
  String get supportThanksTitle => 'Burada olduğun için teşekkürler 🤍';

  @override
  String get supportThanksBody =>
      'GymMane ücretsiz ve hep öyle kalacak; reklam yok, gizli bir şey yok.\n\nAntrenmanına yardımcı oluyorsa bana bir kahve ısmarlamak günümü güzelleştirir ☕\nOlmazsa sorun değil: GitHub’da bir yıldız da yeter ⭐';

  @override
  String get perfSetting => 'Performans';

  @override
  String get perfSheetHint =>
      'GymMane\'in telefonunu ne kadar kullandığı. Her parçayı aşağıdan değiştirebilirsin.';

  @override
  String get perfLite => 'Tasarruf';

  @override
  String get perfLiteHint =>
      'Bulanıklık yok, daha sakin hareketler. Zorlanan telefonlar için.';

  @override
  String get perfBalanced => 'Dengeli';

  @override
  String get perfBalancedHint => 'Pili bitirmeden bulanıklık ve animasyonlar.';

  @override
  String get perfMax => 'En yüksek';

  @override
  String perfMaxHint(int hz) {
    return 'Daha ince bulanıklık ve $hz Hz ekran. Üst seviye telefonlar için.';
  }

  @override
  String get perfMaxHintNoHz =>
      'Her yerde daha ince bulanıklık. Üst seviye telefonlar için.';

  @override
  String get perfCustom => 'Özel';

  @override
  String get perfTweak => 'İnce ayar';

  @override
  String get perfFine => 'İnce bulanıklık';

  @override
  String get perfFineHint =>
      'Paneller arkasında daha yumuşak kenarlar ve daha net bir arka plan';

  @override
  String perfHz(int hz) {
    return '$hz Hz ekran';
  }

  @override
  String get perfHzHint =>
      'Her şey daha akıcı kayar, biraz daha fazla pil karşılığında';

  @override
  String get lowEndLiteBody =>
      'Tasarruf modu (bulanıklık yok, daha sakin hareketler) bu telefonda daha akıcı çalışır. Ayarlar → Genel → Performans\'tan değiştirebilirsin.';

  @override
  String get lowEndLiteOn => 'Tasarrufu aç';

  @override
  String get dayOffHint => 'Serin ve hatırlatma bu güne dokunmaz';

  @override
  String get dayOffTrained => 'Antrenman yaptım, sadece kaydetmedim';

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
  String get dayOffSick => 'Hastalık';

  @override
  String get dayOffTravel => 'Seyahat';

  @override
  String get dayOffInjury => 'Sakatlık';

  @override
  String get dayOffRest => 'Dinlenme';

  @override
  String get altsTitle => 'Yedekler';

  @override
  String get altsHint => 'Makine doluysa';

  @override
  String altsPickHint(int count) {
    return 'En fazla $count seç. Makine doluysa tek dokunuşla değiştir.';
  }

  @override
  String get placeDumbbells => 'Dambıllar';

  @override
  String get dumbbellsHint =>
      'Tek bir dambılın ağırlığı. İlerleme ve + ile − düğmeleri burada yalnızca bu değerlere denk gelir.';

  @override
  String get dumbbellOther => 'Başka ağırlık';

  @override
  String get tuneTitle => 'Bugünün hacmi';

  @override
  String get tuneHint =>
      'Her kasın nasıl hissettiğini söyle, setleri bir dahaki sefer için ayarlayayım.';

  @override
  String get tuneLess => 'Çok az';

  @override
  String get tuneRight => 'Tam';

  @override
  String get tuneMore => 'Çok fazla';

  @override
  String tuneNext(String sets, String name) {
    return 'Bir dahaki sefer: $name için $sets';
  }

  @override
  String get tuneSame => 'Bir dahaki sefer aynı kalır';

  @override
  String get tuneSetting => 'Kas başına setleri ayarla';

  @override
  String get tuneSettingHint =>
      'Bir programdan sonra her kası değerlendir, setler ayarlansın';

  @override
  String insightLoad(int pct) {
    return 'Olağan haftandan %$pct daha fazla set. Toparlanmana dikkat et.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: $days gündür çalışılmadı.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Çektiğinden fazla itiyorsun: dört haftada $a sete karşı $b.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'İttiğinden fazla çekiyorsun: dört haftada $a sete karşı $b.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: geçen aydan %$pct daha güçlü.';
  }

  @override
  String recapPull(String month) {
    return '$month ayını görmek için çekmeye devam et';
  }

  @override
  String get recapRelease => 'Bırak';

  @override
  String recapHi(String name) {
    return 'Merhaba, $name';
  }

  @override
  String recapReady(String month) {
    return '$month ayında neler yaptığına bakalım mı?';
  }

  @override
  String get recapGo => 'Hadi';

  @override
  String recapEmpty(String month) {
    return '$month ayında henüz antrenman yok. İlki her şeyi açar.';
  }

  @override
  String get recapClose => 'Kapat';

  @override
  String get recapShare => 'Paylaş';

  @override
  String get recapWorkoutsKicker => 'Bu ay yaptığın';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'antrenman',
      one: 'antrenman',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n farklı günde',
      one: 'Tek bir günde',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Bar altında geçen süre';

  @override
  String recapLongest(String time, String date) {
    return 'En uzun seans: $time, $date';
  }

  @override
  String get recapVolumeKicker => 'Kaldırdığın';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$count araba kaldırmak gibi',
      one: 'Bir araba kaldırmak gibi',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'En çok: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Ayın kası';

  @override
  String get recapRecordsKicker => 'Yeni rekorlar';

  @override
  String recapNoRecords(int n) {
    return 'Bu sefer rekor yok ama hesaba $n set eklendi.';
  }

  @override
  String get recapHabitKicker => 'Senin anın';

  @override
  String recapHabitStart(String time) {
    return 'Genelde $time saatinde başlıyorsun';
  }

  @override
  String get recapShareKicker => 'Ayın, paylaşmaya hazır';

  @override
  String get recapTickWorkouts => 'Antrenmanlar';

  @override
  String get recapTickTime => 'Süre';

  @override
  String get recapTickVolume => 'Yük';

  @override
  String get recapTickRecords => 'Rekorlar';

  @override
  String recapAvg(int n) {
    return 'Antrenman başına ortalama $n dk';
  }

  @override
  String get recapLiftKicker => 'Ayın egzersizi';

  @override
  String get recapBest => 'En iyi';

  @override
  String get recapTimes => 'Gün';

  @override
  String get recapDaysLabel => 'Gün';

  @override
  String get recapAvgLabel => 'Ortalama';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days günde $workouts antrenman';
  }

  @override
  String get recapFavLabel => 'Senin günün';

  @override
  String get recapWatermark => 'ücretsiz spor günlüğü';

  @override
  String get recapTickSteps => 'Adım';

  @override
  String get recapTickFood => 'Yemek';

  @override
  String get recapCardioKicker => 'Kardiyo';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n antrenmanda',
      one: 'Bir antrenmanda',
    );
    return '$_temp0 $minutes dk';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n kardiyo antrenmanı',
      one: 'Bir kardiyo antrenmanı',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Favorin: $name';
  }

  @override
  String get recapStepsKicker => 'Yürüdüğün';

  @override
  String get recapStepsWord => 'adım';

  @override
  String recapStepsAvg(String value) {
    return 'Günde ortalama $value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'En iyi gün: $value, $date';
  }

  @override
  String get recapFoodKicker => 'Tabağında';

  @override
  String get recapLiftRest => 'Hemen arkasında';

  @override
  String recapSameAs(String month) {
    return '$month ile aynı';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$month ayından $value fazla';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$month ayından $value az';
  }

  @override
  String get recapTickMedals => 'Madalyalar';

  @override
  String get recapTickSleep => 'Uyku';

  @override
  String get recapMedalsKicker => 'Kazandığın madalyalar';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ve $n tane daha',
      one: 'Ve bir tane daha',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Uyuduğun';

  @override
  String get recapSleepAvg => 'gece başına ortalama';

  @override
  String recapSleepBest(String value, String date) {
    return 'En iyi gece: $value, $date';
  }

  @override
  String get recapCardSummary => 'Özet';

  @override
  String get recapCardCalendar => 'Takvim';

  @override
  String get recapCardLift => 'Egzersiz';

  @override
  String get recapPeakKicker => 'En zorlu seansın';

  @override
  String get recapTickPeak => 'Seans';

  @override
  String get recapFreshKicker => 'Bu ay ilk kez';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'yeni egzersiz',
      one: 'yeni egzersiz',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Yeni';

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
    return 'Üst üste $n gün, en uzun serin';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n antrenman',
      one: '1 antrenman',
    );
    return 'Bir yıl önce: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Bu ay unutulan: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'günlük protein · hedef $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün tabağında',
      one: '1 gün tabağında',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Protein · g/gün';

  @override
  String get recapFoodGoalDays => 'Hedef tuttu';

  @override
  String get recapFoodWaterLabel => 'Su/gün';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Ayın yemeği';

  @override
  String get onbSpeedTitle => 'Akıcı çalışsın';

  @override
  String get onbSpeedWhy =>
      'Telefonun zorlanıyor gibi. Bunları kapatırsan her şey daha akıcı olur: dene ve önizlemeye bak.';

  @override
  String get onbSpeedMotion => 'Animasyonlar';

  @override
  String get onbSpeedBlurHint => 'Paneller ve çubukların arkasında buzlu cam';

  @override
  String get onbSpeedMotionHint => 'Kayarak gelen ekranlar ve paneller';

  @override
  String get onbSpeedLater =>
      'Bunu istediğin zaman Ayarlar › Genel › Performans\'tan değiştirebilirsin.';

  @override
  String get notifSoundSetting => 'Bildirim sesleri';

  @override
  String get notifSoundRowHint => 'Her hatırlatma türünün sesi';

  @override
  String get notifSoundHint =>
      'Her hatırlatma türü için bir ses seç. Telefondan, telefonunun seslerini açar; çoğu telefonda oraya kendi şarkını da ekleyebilirsin.';

  @override
  String get notifSoundTrain => 'Antrenmanlar';

  @override
  String get notifSoundFood => 'Yemek, takviyeler ve oruç';

  @override
  String get notifSoundOther => 'Fotoğraflar ve ölçüler';

  @override
  String get notifSoundNormal => 'Normal';

  @override
  String get notifSoundPhone => 'Telefondan';

  @override
  String get notifSoundSilent => 'Sessiz';

  @override
  String get notifSoundPhoneHint =>
      'Dinlemek için birine dokun. Hemen kaydedilir.';

  @override
  String get notifSoundMore => 'Başka dosya…';

  @override
  String get notifSoundChange => 'Değiştir';

  @override
  String get workoutNoteAdd => 'Sabit not: koltuk, tutuş, makine…';

  @override
  String get autoProgressSetting => 'Otomatik ilerleme';

  @override
  String get autoProgressRowHint => 'Bir dahaki sefer için ne önerdiği';

  @override
  String get autoProgressOff => 'Kapalı';

  @override
  String get autoProgressWeight => 'Ağırlık ekle';

  @override
  String get autoProgressReps => 'Tekrar ekle';

  @override
  String get autoProgressHint =>
      'Bir antrenmana başladığında GymMane her egzersiz için sıradaki adımı doldurur. Tekrar ekle ile her sete 12\'ye kadar bir tekrar eklersin, sonra ağırlık artar ve yeniden 8\'den başlarsın. Her egzersizi yine kendi sayfasından ayarlayabilirsin.';

  @override
  String get noteFolders => 'Klasörler';

  @override
  String get noteFolderNew => 'Yeni klasör';

  @override
  String get noteFolderEdit => 'Klasörü düzenle';

  @override
  String get noteFolderName => 'Klasör adı';

  @override
  String get noteFolderLabel => 'Klasör';

  @override
  String get noteFolderNone => 'Klasör yok';

  @override
  String get noteFolderDelete => 'Klasör silinsin mi?';

  @override
  String get noteFolderDeleteBody => 'Notlar kalır: sadece klasörden çıkarlar.';

  @override
  String get foodArchivedToast => 'Yiyecek arşivlendi';

  @override
  String get planArchivedToast => 'Plan arşivlendi';

  @override
  String get suppArchivedToast => 'Takviye arşivlendi';

  @override
  String get voiceSetting => 'Antrenman sesi';

  @override
  String get voiceSettingHint =>
      'Telefonun sesiyle sıradaki setini söyler ve dinlenmenin sonunu geri sayar';

  @override
  String get voiceHello => 'Ses açık';

  @override
  String voiceRest(String time) {
    return 'Dinlenme $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Sıradaki: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight ile $reps tekrar';
  }

  @override
  String voiceReps(int reps) {
    return '$reps tekrar';
  }

  @override
  String get voiceGo => 'Hadi!';

  @override
  String get deloadSetting => 'Deload haftası';

  @override
  String get deloadOff => 'Hiçbir zaman';

  @override
  String deloadEvery(int weeks) {
    return '$weeks haftada bir';
  }

  @override
  String get deloadHint =>
      'Birkaç haftada bir, toparlanmak için daha kolay bir hafta: setlerin yarısı ve %10 daha az ağırlık. O hafta ilerlemeye sayılmaz.';

  @override
  String get deloadRowHint => 'Birkaç haftada bir hafif bir hafta';

  @override
  String get deloadNow => 'Deload haftası';

  @override
  String get deloadNowHint => 'Bugün setlerin yarısı ve %10 daha az ağırlık';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks hafta sonra',
      one: 'Gelecek hafta',
      zero: 'Bu hafta',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Normal antrenman yap';

  @override
  String get voiceSheetTitle => 'Ses nasıl çalışır';

  @override
  String get voicePointRest =>
      'Bir seti işaretlediğinde dinlenme süresini ve sırada ne olduğunu söyler.';

  @override
  String get voicePointCount =>
      'Dinlenmenin sonunda 3, 2, 1 diye sayar ve seni geri çağırır.';

  @override
  String get voicePointPhone =>
      'Telefonunun sesini kullanır ve müziğinin üstünde çalar.';

  @override
  String get voiceTry => 'Sesi dene';

  @override
  String get voiceNoEngine => 'Telefonunda açık bir ses motoru yok.';

  @override
  String get voiceNoLang =>
      'Dilinin sesi eksik. Telefonunun ses ayarlarından indir.';

  @override
  String get voiceOpenSettings => 'Ses ayarları';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika',
      one: '1 dakika',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saniye',
      one: '1 saniye',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 've';

  @override
  String get repRecordsTitle => 'Tekrara göre en iyi ağırlık';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'kapsül',
      one: 'kapsül',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'tablet',
      one: 'tablet',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'ölçek',
      one: 'ölçek',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'damla',
      one: 'damla',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'porsiyon',
      one: 'porsiyon',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => 'Kalan';

  @override
  String get suppLeftHint => 'İsteğe bağlı';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n günlük kaldı',
      one: '1 günlük kaldı',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Bitti';

  @override
  String get lightSession => 'Hafif antrenman';

  @override
  String get lightSessionHint =>
      'Geçmişine ve istatistiklerine kaydedilir ama sonraki hedeflerini değiştirmez.';

  @override
  String get lightSessionNote => 'İlerlemeye sayılmaz';

  @override
  String get lightSessionOff => 'Kapat';

  @override
  String get eachSideRepsHint =>
      'Sol ve sağ tekrarları ayrı kaydet. İlerleme zayıf tarafı takip eder.';

  @override
  String get repsLeftCol => 'TEKRAR SOL';

  @override
  String get repsRightCol => 'TEKRAR SAĞ';

  @override
  String get repsLeftTitle => 'SOL TEKRAR';

  @override
  String get repsRightTitle => 'SAĞ TEKRAR';

  @override
  String sidesReps(int l, int r) {
    return 'Sol $l · Sağ $r';
  }

  @override
  String get progSchemeTitle => 'Ağırlık ilerlemesi';

  @override
  String get groupMoveUp => 'Grubu yukarı taşı';

  @override
  String get groupMoveDown => 'Grubu aşağı taşı';

  @override
  String get mealAiRow => 'Bir yapay zekâya sor';

  @override
  String get mealAiRowHint => 'Bir istek kopyala, yanıtı yapıştır';

  @override
  String get mealAiTitle => 'Yapay zekâ ile öğünler';

  @override
  String get mealAiSubtitle =>
      'Her sohbet botuyla çalışır. Uygulama çevrimdışı kalır.';

  @override
  String get mealAiStepAsk => 'Sor';

  @override
  String get mealAiStepPaste => 'Yapıştır';

  @override
  String get mealAiWholeDay => 'Bütün gün';

  @override
  String get mealAiTarget => 'Hedef';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Bugün $kcal ve $protein g proteinin kaldı';
  }

  @override
  String get mealAiStyle => 'Damak tadın';

  @override
  String get mealAiTagProtein => 'Yüksek protein';

  @override
  String get mealAiTagVeggie => 'Vejetaryen';

  @override
  String get mealAiTagVegan => 'Vegan';

  @override
  String get mealAiTagNoGluten => 'Glutensiz';

  @override
  String get mealAiTagNoLactose => 'Laktozsuz';

  @override
  String get mealAiTagQuick => 'Hızlı';

  @override
  String get mealAiTagNoCook => 'Pişirmeden';

  @override
  String get mealAiTagCheap => 'Ekonomik';

  @override
  String get mealAiNotesHint => 'Evde şunlar var… Sevmediklerim… alerjiler…';

  @override
  String get mealAiOptions => 'Seçenekler';

  @override
  String get mealAiCopy => 'İsteği kopyala';

  @override
  String get mealAiCopied => 'İstek kopyalandı';

  @override
  String get mealAiCopiedHint => 'Yapay zekâna yapıştır ve yanıtla buraya dön';

  @override
  String get mealAiShowText => 'İsteği gör';

  @override
  String get mealAiHideText => 'İsteği gizle';

  @override
  String get mealAiPasteHint => 'Yapay zekânın yanıtını buraya yapıştır';

  @override
  String get mealAiReview => 'Yanıtı incele';

  @override
  String get mealAiUnreadable => 'Bu metinde hiç yiyecek bulamadım';

  @override
  String get mealAiUnreadableHint =>
      'Yapay zekâdan yalnızca JSON\'u, tek bir kod bloğunda, istekteki biçimde göndermesini iste.';

  @override
  String get mealAiCopyFix => 'Bu cümleyi kopyala';

  @override
  String mealAiOption(int n) {
    return 'Seçenek $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return '$meal öğününe ekle';
  }

  @override
  String get mealAiAddDay => 'Bugüne ekle';

  @override
  String get mealAiAddPick => 'Ekle';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n yiyecek eklendi',
      one: '1 yiyecek eklendi',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Tarif olarak kaydet';

  @override
  String get mealAiSavePlan => 'Plan olarak kaydet';

  @override
  String get mealAiRecipeSaved => 'Tarif kaydedildi';

  @override
  String get mealAiPlanSaved => 'Plan kaydedildi';

  @override
  String get mealAiFlagEstimated => 'Yapay zekâ tahmini';

  @override
  String get mealAiFlagAdjusted => 'Kaloriler makrolara göre düzeltildi';

  @override
  String get mealAiFlagDoubtful => 'Tutmuyor, kontrol et';

  @override
  String get mealAiFlagNoValues => 'Besin değeri yok';

  @override
  String get mealAiFlagNoAmount => 'Miktar verilmemiş';

  @override
  String get mealAiTruncated =>
      'Yanıt kesilmiş görünüyor. Eksiksiz yiyecekleri tuttum.';

  @override
  String get mealAiAmount => 'Miktar';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Hedef $kcal';
  }

  @override
  String get mealAiNothingChosen => 'En az bir yiyeceği aç';

  @override
  String get cholesterolLabel => 'Kolesterol';

  @override
  String get mealAiFlagMatched => 'Kaydettiğin bir yiyecekle aynı';

  @override
  String get mealAiNotSame => 'Aynı değil';

  @override
  String get homeOrderRow => 'Bölümlerin sırası';

  @override
  String get homeOrderHint =>
      'Ana sayfanın sırasını değiştirmek için basılı tut ve sürükle.';

  @override
  String get homeOrderFolders => 'Kısayollar';

  @override
  String get equipNew => 'Yeni';

  @override
  String get equipNewTitle => 'Yeni ekipman';

  @override
  String get equipNewHint => 'örn. Ağırlık kemeri';

  @override
  String get homeOrderWeekdays => 'Haftalık işaretler';

  @override
  String get repsMaxTitle => 'Tekrar üst sınırı';

  @override
  String get repsRangeHint =>
      '8-12 gibi bir aralık belirlemek için tekrarlara basılı tut.';

  @override
  String get repsRangeClear => 'Aralığı kaldır';

  @override
  String get noteLinksLabel => 'BAĞLANTILAR';

  @override
  String get noteLinkAdd => 'Bağlantı ekle';

  @override
  String get noteLinkEdit => 'Bağlantıyı düzenle';

  @override
  String get noteLinkNameHint => 'Ad';

  @override
  String get noteLinkUrlHint => 'Web adresi';

  @override
  String get noteLinkInvalid => 'Bu adres doğru görünmüyor';

  @override
  String get changeRest => 'Egzersizler arası dinlenme';

  @override
  String get changeRestHint => 'Son setten sonra, sıradaki egzersizden önce';

  @override
  String get notifSuppTake => 'Alındı';

  @override
  String get sideRest => 'Taraflar arası dinlenme';

  @override
  String get sideRestHint =>
      'Tek taraflı egzersizler: ilk ✓ bir tarafı bitirir';

  @override
  String get gfxCompat => 'Uyumlu grafik';

  @override
  String get gfxCompatHint =>
      'Harflerin bozuk göründüğü telefonlar için. Bulanıklık kalır, birkaç efekt sadeleşir';

  @override
  String get gfxRestartTitle => 'GymMane yeniden başlatılsın mı?';

  @override
  String get gfxRestartBody =>
      'Ekranı çizme şeklini değiştirmek için kapanıp yeniden açılır. Kaydettiğin hiçbir şey kaybolmaz.';

  @override
  String get gfxRestart => 'Yeniden başlat';

  @override
  String get webSynced => 'Başka bir cihazdaki değişikliklerle güncellendi';

  @override
  String get webSyncedPhone => 'Telefonundaki değişiklikler geldi';

  @override
  String get webWelcomeBlurb =>
      'Her şey kendi sunucunda kalır. Hesap yok, bulut yok, ödenecek bir şey yok.';

  @override
  String get webOwnServer => 'Senin sunucun, senin kuralların';

  @override
  String get webOwnServerWhy =>
      'Hesap yok, üçüncü taraf bulut yok. Verilerin onu nerede çalıştırırsan orada yaşar.';

  @override
  String get webServerSaved => 'Sunucuna kaydedildi';

  @override
  String get webServerOffline => 'Sunucuna ulaşılamıyor';

  @override
  String get webServerLocal => 'Bu tarayıcıya kaydedildi';

  @override
  String get webServerTitle => 'Sunucun';

  @override
  String webPhoneLast(String date) {
    return 'Telefonundan son kopya: $date';
  }

  @override
  String get webPhoneNone => 'Telefonundan henüz kopya yok';

  @override
  String get webPhoneScan => 'Telefondan al';

  @override
  String get webPhoneExport => 'Telefona gönder';

  @override
  String get webPhoneExportDone =>
      'Paylaşılan klasöre bırakıldı. Telefonun eşitlerken alır';

  @override
  String get webPhoneImported => 'Telefonundaki değişiklikler geldi';

  @override
  String get webPhoneNothing => 'Telefonundan yeni bir şey yok';

  @override
  String get webPhoneHow =>
      'Telefonunda, Syncthing ile eşitlediğin bir klasöre otomatik yedeklemeyi aç. Sunucu ve telefon birbirinin değişikliklerini kendiliğinden alır ve birleştirme hiçbir şeyi silmez.';

  @override
  String get webPhoneGuide => 'Nasıl kurulur';

  @override
  String get webSignOut => 'Çıkış yap';

  @override
  String get wearSyncTitle => 'Telefon';

  @override
  String get wearSyncNever => 'Henüz eşitlenmedi';

  @override
  String wearSyncLast(String when) {
    return 'Eşitlendi: $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n antrenman telefona gitmeyi bekliyor',
      one: '1 antrenman telefona gitmeyi bekliyor',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Şimdi eşitle';

  @override
  String get wearSyncHow =>
      'Telefonda Ayarlar › Wear OS saat seçeneğini aç ve GymMane\'i ikisinde de aç.';

  @override
  String get routinesOrder => 'Programları sırala';

  @override
  String get routinesOrderHint => 'Sırasını değiştirmek için sürükle.';

  @override
  String get webPhoneOff => 'Bu sunucuda telefon eşitlemesi kapalı';

  @override
  String get toolGroupBody => 'Vücut';

  @override
  String get toolNameProtein => 'Protein';

  @override
  String get toolTitleProtein => 'Günlük protein';

  @override
  String get toolDescProtein => 'Günde ne kadar protein';

  @override
  String get toolHintProtein => 'Günde gram, öğünlerine bölünmüş';

  @override
  String get proteinGoalLabel => 'Hedef';

  @override
  String get proteinExplain =>
      'Antrenman yapanlar için çoğu çalışmanın üzerinde birleştiği aralığa dayanır: kilo verirken kasını korumak için daha fazla. Üstüne çıkmak güvenlidir, sadece pek bir şey katmaz.';

  @override
  String get toolNameWater => 'Su';

  @override
  String get toolTitleWater => 'Günlük su';

  @override
  String get toolDescWater => 'Günde ne kadar içmeli';

  @override
  String get toolHintWater => 'Günde litre, yiyecekler dahil';

  @override
  String get waterTrainingLabel => 'Günlük antrenman';

  @override
  String get waterExplain =>
      'Vücut ağırlığının kilosu başına yaklaşık 35 ml, artı antrenmanın her dakikası için biraz daha. Sıcak günlerde daha fazla iç.';

  @override
  String get autoBackupSync => 'Şimdi eşitle';

  @override
  String get autoBackupMerged => 'Diğer cihazlarındaki değişiklikler geldi';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint =>
      'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Paylaşılan klasör';

  @override
  String get webPhoneFolderHow =>
      'Sunucuyu kurarken seçilir. Değiştirmek için sunucunun .env dosyasında GYMMANE_SYNC değerini ayarla ve yeniden başlat.';

  @override
  String get webPhoneOffHow =>
      'Açmak için sunucunun .env dosyasından GYMMANE_SYNC=off satırını kaldır ve yeniden başlat.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n telefon eşitlendi',
      one: '1 telefon eşitlendi',
      zero: 'Henüz hiçbir telefon eşitlenmedi',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Klasör okunamadı: $error';
  }

  @override
  String get duplicateExercise => 'Çoğalt';

  @override
  String exerciseCopyName(String name) {
    return '$name (kopya)';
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
  String get keepCounting => 'Saymaya devam et';

  @override
  String get keepCountingHint =>
      'Sürende öter ve sen durdurana kadar devam eder';

  @override
  String get holdOvertime => 'Ek süre';

  @override
  String get pairSetting => 'Dambıl çifti';

  @override
  String get pairSettingHint =>
      'Birinin ağırlığını gir. Hacim ikisini de sayar.';

  @override
  String get helpCommon => 'Sık sorulanlar';

  @override
  String get helpQuestions => 'Sorular';

  @override
  String get helpNoResults => 'Eşleşen bir şey yok. Başka bir kelime dene';

  @override
  String get helpLbQ => 'Sadece bir egzersizde lb kullanabilir miyim?';

  @override
  String helpLbA(String option) {
    return 'Evet. Antrenman sırasında egzersizin ⋯ menüsünü aç ve “$option” seç.';
  }

  @override
  String get helpSupersetQ => 'Süperset nasıl yapılır?';

  @override
  String get helpSupersetA =>
      'Program düzenleyicide iki egzersiz arasındaki bağlantıya dokunarak onları birleştir.';

  @override
  String get helpRangeQ => '8-12 gibi bir tekrar aralığı nasıl ayarlanır?';

  @override
  String get helpRangeA => 'Program düzenleyicide tekrarlara uzun bas.';

  @override
  String get helpRestQ => 'Her egzersizin kendi dinlenmesi olabilir mi?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Evet: egzersizi aç › $settings › $rest. Varsayılan dinlenme Ayarlar › $section içinde.';
  }

  @override
  String get helpSidesQ => 'Sol ve sağı ayrı nasıl kaydederim?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Egzersizi aç › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Dambıl: birini mi ikisini mi kaydederim?';

  @override
  String helpPairA(String pair) {
    return 'Birini. Egzersizin ayarlarında “$pair” seçeneğini aç, hacim ikisini de sayar.';
  }

  @override
  String get helpKeepQ => 'Süreli bir set süreyi geçebilir mi?';

  @override
  String helpKeepA(String keep) {
    return 'Evet: egzersizin ayarlarında “$keep” seçeneğini aç. Sürende öter ve sen durdurana kadar saymaya devam eder.';
  }

  @override
  String get helpDayOffQ =>
      'Dinlenme, hastalık veya seyahat günü nasıl işaretlenir?';

  @override
  String get helpDayOffA =>
      'Ana sayfada haftandaki güne uzun bas. Serin ve hatırlatıcı o güne dokunmaz.';

  @override
  String get helpImportQ =>
      'Antrenmanlarımı Hevy, Strong veya başka bir uygulamadan getirebilir miyim?';

  @override
  String helpImportA(String section, String row) {
    return 'Evet: Ayarlar › $section › $row. FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur ve Lyfta\'yı da okur.';
  }

  @override
  String get helpPhoneQ => 'Verilerimi yeni telefona nasıl taşırım?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Ayarlar › $section içinden bir kopya dışa aktar ve yeni telefonda “$import” ile aç.';
  }

  @override
  String get helpSlowQ => 'Uygulama telefonumda yavaş';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Ayarlar › $section › $perf › $lite. En ağır kısım olan bulanıklığı kapatır.';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or turn on Settings › $section › $row so only your weekly goal counts.';
  }

  @override
  String get helpPlatesQ => 'Bara kaç plaka takılır?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Araçlar\'daki “$tool” aracını kullan. Salonunun plakaları ve barı “$places” içinde ayarlanır.';
  }

  @override
  String get helpRaceQ => 'Son antrenmanımla nasıl karşılaştırırım?';

  @override
  String helpRaceA(String race) {
    return 'Antrenman sırasında üstteki hapa dokun: “$race”.';
  }

  @override
  String get helpFastQ => 'Orucumu bitirmeyi unuttum';

  @override
  String helpFastA(String adjust) {
    return 'Bitir ve bildirimdeki “$adjust” düğmesine dokun ya da saatlerini değiştirmek için oruç sayfasındaki oruca dokun.';
  }

  @override
  String get helpGo => 'Göster';

  @override
  String get helpHomeOrderQ => 'Ana sayfanın sırasını değiştirebilir miyim?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Evet: Ayarlar › $section › “$row”. Bölümleri basılı tutup sürükle ya da kullanmadıklarını kapat.';
  }

  @override
  String get helpCustomQ => 'Kendi egzersizimi oluşturabilir miyim?';

  @override
  String helpCustomA(String button) {
    return 'Evet: Egzersizler\'de “$button” düğmesine dokun. Adını, kaslarını ve ekipmanını seçersin, diğerleri gibi çalışır.';
  }

  @override
  String get helpWarmupQ =>
      'Uygulama ısınma setlerini benim için ekleyebilir mi?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Evet: egzersizi aç › $settings › “$warm”. Elle hesaplamak için Araçlar\'daki “$tool” aracını kullan.';
  }

  @override
  String get helpPassQ => 'Salon kartımı uygulamada tutabilir miyim?';

  @override
  String helpPassA(String row, String section) {
    return 'Evet: Ayarlar › $section içinde “$row”. Girişte okutulacak barkodu veya QR kodu gösterir.';
  }

  @override
  String get helpStepsQ => 'Adımlarımı neden göremiyorum?';

  @override
  String helpStepsA(String row, String section) {
    return 'Adımlar, Android 14 ve sonrasında gelen Health Connect\'ten okunur. Daha eski telefonlarda yoktur. Sende varsa Ayarlar › $section içinde “$row” seçeneğini aç.';
  }

  @override
  String get helpNfcQ =>
      'Telefonumu dokundurarak antrenmana başlayabilir miyim?';

  @override
  String helpNfcA(String row, String section) {
    return 'Evet, bir NFC etiketiyle: Ayarlar › $section içinde “$row”. Salona yapıştır, dokundurunca bugünün antrenmanı açılır.';
  }

  @override
  String get helpCleanQ => 'Beslenme ekranını nasıl sadeleştiririm?';

  @override
  String helpCleanA(String button) {
    return 'Beslenme\'de üstteki kaydırıcı düğmesine dokun (“$button”) ve takip etmediklerini kapat.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Ayrıca çalıştırır: $muscles';
  }

  @override
  String get wearSyncAllow => 'Bluetooth\'a izin ver';

  @override
  String get wearSyncSearching => 'Telefon aranıyor…';

  @override
  String get wearSyncNotFound => 'Telefon bulunamadı';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth kapalı';

  @override
  String get watchRow => 'Wear OS saat';

  @override
  String get watchTitle => 'Wear OS saat';

  @override
  String get watchSubtitle =>
      'Programların bileğinde, antrenmanların yine telefonunda';

  @override
  String get watchPoint1 => 'GymMane\'i saate kur';

  @override
  String get watchPoint1Body =>
      'Telefondakiyle aynı uygulama. Kurulum rehberini görmek için dokun.';

  @override
  String get watchPoint2 => 'GymMane\'i ikisinde de aç';

  @override
  String get watchPoint2Body =>
      'Telefonla saati zaten bağlayan Bluetooth üzerinden kendi kendilerine eşitlenirler. İnternet gerekmez.';

  @override
  String get watchPoint3 => 'Saatle antrenman yap';

  @override
  String get watchPoint3Body =>
      'Saatte yaptıkların, ikisi bir dahaki açık olduğunda telefona ulaşır.';

  @override
  String get watchUse => 'Saatle eşitle';

  @override
  String get watchUseHint => 'Sadece saatin varsa. Bluetooth izni ister';

  @override
  String get watchTurnOnBluetooth => 'Bluetooth\'u aç';

  @override
  String get watchSyncNow => 'Şimdi eşitle';

  @override
  String get watchSearching => 'Saat aranıyor…';

  @override
  String get watchSearchingHint => 'Henüz açık değilse GymMane\'i saatte aç.';

  @override
  String get watchBluetoothOff => 'Bluetooth kapalı.';

  @override
  String get watchNotFound =>
      'Saat bulunamadı. GymMane\'i saatte açıp tekrar dene.';

  @override
  String get watchNever => 'Henüz eşitlenmedi.';

  @override
  String watchLast(String when) {
    return 'Eşitlendi: $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return '$name ile eşitlendi: $when.';
  }

  @override
  String get watchTip =>
      'Beta: henüz her saatte denenmedi. Çalışmazsa GitHub\'da bize yaz.';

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
  String get qsRow => 'Hızlı ayarlar kutucukları';

  @override
  String get qsRowHint =>
      'Bugünün antrenmanı ya da spor salonu kartın, üst panelden';

  @override
  String get qsTitle => 'Hızlı ayarlar kutucukları';

  @override
  String get qsSubtitle =>
      'Hızlı ayarları aşağı çek ve uygulamayı aramadan tek dokunuşla ulaş';

  @override
  String get qsToday => 'Bugünün antrenmanı';

  @override
  String get qsTodayHint => 'NFC etiketi gibi: bugün planlananı açar';

  @override
  String get qsPass => 'Spor salonu kartı';

  @override
  String qsPassHint(String name) {
    return 'Girişte okutman için $name kartını açar';
  }

  @override
  String get qsPassNone => 'Önce spor salonu kartını ekle';

  @override
  String get qsRest => 'Dinlenme günü';

  @override
  String get qsAdd => 'Ekle';

  @override
  String get qsAdded => 'Eklendi';

  @override
  String get qsManual =>
      'Hızlı ayarları aşağı çek, kaleme dokun ve GymMane kutucuğunu kendi kutucuklarına sürükle.';

  @override
  String get qsPassUse => 'Hızlı ayarlardan aç';

  @override
  String get qsPassUseHint => 'Hızlı ayarlardaki kutucuk bu kartı açar';

  @override
  String get measureAbdomen => 'Karın';

  @override
  String get bfNeckBelow => 'Boyun (âdemelmasının altı)';

  @override
  String get bfAbdomen => 'Karın (göbek hizasında)';

  @override
  String get bfWaistNarrow => 'Bel (en ince yer)';

  @override
  String get bfHipWide => 'Kalça (en geniş yer)';

  @override
  String get measureBp => 'Tansiyon';

  @override
  String get measureLeft => 'Sol';

  @override
  String get measureRight => 'Sağ';

  @override
  String get measureLeftShort => 'Sol';

  @override
  String get measureRightShort => 'Sağ';

  @override
  String get measureOneValue => 'Tek değer';

  @override
  String get measureNoteHint => 'Not (isteğe bağlı)';

  @override
  String get bpHigh => 'Büyük tansiyon';

  @override
  String get bpLow => 'Küçük tansiyon';

  @override
  String get bpPulse => 'Nabız';

  @override
  String get bpPulseAdd => '+ Nabız';

  @override
  String get autoHold => 'Süreli setleri bağla';

  @override
  String get autoHoldHint =>
      'Dinlenmeden sonra sıradaki süreli set kendiliğinden başlar';

  @override
  String get recoveryTitle => 'Toparlanma';

  @override
  String get recoverySettingHint =>
      'Sauna, soğuk ve nefes, ağırlık antrenmanından ayrı';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Soğuk banyo';

  @override
  String get recoveryKindContrast => 'Kontrast';

  @override
  String get recoveryKindBreath => 'Nefes';

  @override
  String get recoveryDescSauna => 'Süre, sıcaklık ve turlar';

  @override
  String get recoveryDescCold => 'Buz banyosu veya soğuk duş';

  @override
  String get recoveryDescContrast => 'Sıcak ve soğuk, tur tur';

  @override
  String get recoveryDescBreath => 'Rehberli, her şeyi yavaşlatmak için';

  @override
  String get recoveryThisWeek => 'Bu hafta';

  @override
  String get recoveryHeat => 'Sıcak';

  @override
  String get recoveryCold => 'Soğuk';

  @override
  String get recoveryLog => 'Kaydet';

  @override
  String get recoveryRecent => 'Son kayıtlar';

  @override
  String get recoveryEmpty =>
      'Henüz bir şey yok. Bir sauna, soğuk banyo ya da birkaç dakika nefes kaydet: antrenmanlarından ayrı tutulur.';

  @override
  String get recoveryMinutes => 'Dakika';

  @override
  String get recoveryTemp => 'Sıcaklık';

  @override
  String get recoveryRounds => 'Turlar';

  @override
  String get recoveryAdd => 'Ekle';

  @override
  String get recoveryNoteHint => 'Nasıl hissettirdi? (isteğe bağlı)';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => 'Süre tut';

  @override
  String get recoveryTimerStop => 'Durdur';

  @override
  String get recoveryDeleteTitle => 'Bu kayıt silinsin mi?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tur',
      one: '1 tur',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return 'Bu hafta $min dk';
  }

  @override
  String get breathIn => 'Nefes al';

  @override
  String get breathHold => 'Tut';

  @override
  String get breathOut => 'Nefes ver';

  @override
  String get breathRest => 'Dinlen';

  @override
  String get breathBox => 'Kutu';

  @override
  String get breathRelax => 'Rahatla';

  @override
  String get breathEven => 'Eşit';

  @override
  String get breathStart => 'Başla';

  @override
  String get breathAgain => 'Tekrar';

  @override
  String get breathDone => 'Bitti';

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
  String get recoveryGoal => 'Hedef';

  @override
  String get recoveryRest => 'Dinlenme';

  @override
  String get recoveryStart => 'Zamanlayıcıyı başlat';

  @override
  String get recoveryJustLog => 'Zamanlayıcısız kaydet';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Tur $n / $total';
  }

  @override
  String get recoveryPause => 'Duraklat';

  @override
  String get recoveryResume => 'Devam et';

  @override
  String get recoveryNext => 'Sonraki';

  @override
  String get recoveryFinish => 'Bitir';

  @override
  String get recoveryOvertime => 'Ekstra';

  @override
  String get recoveryFeel => 'Nasıl hissettirdi?';

  @override
  String get recoveryFeelLow => 'Daha kötü';

  @override
  String get recoveryFeelHigh => 'Daha iyi';

  @override
  String get recoveryGoalHeat => 'Sıcak hedefi (haftada dakika)';

  @override
  String get recoveryGoalCold => 'Soğuk hedefi (haftada dakika)';

  @override
  String recoveryOfGoal(int min) {
    return 'bu hafta $min dk hedefin';
  }

  @override
  String recoveryBestCold(String time) {
    return 'En uzun soğuk: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'En uzun tutma: $time';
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
  String get recoveryMobility => 'Mobilite ve esneme';

  @override
  String get recoveryMobilityHint => 'Kütüphanedeki esnemeleri aç';

  @override
  String get recoveryTipTitle => 'Başlamadan önce';

  @override
  String get recoveryTipBody =>
      'Su iç, başın dönerse çık ve yoğun soğuğu asla tek başına yapma. Kalp veya tansiyon sorunun varsa önce doktoruna sor.';

  @override
  String get recoveryTipOk => 'Anladım';

  @override
  String get breathRetention => 'Tutma';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths derin nefes, sonra nefesini ver ve rahat olduğu sürece tut. $rounds tur.';
  }

  @override
  String get breathRetentionSafe =>
      'Oturarak veya uzanarak, asla suda ya da araç kullanırken değil.';

  @override
  String get breathFast => 'Derin nefes al';

  @override
  String get breathHoldOut => 'Nefes ver ve tut';

  @override
  String get breathRelease => 'Nefes al';

  @override
  String get breathRecover => 'Nefes al ve tut';

  @override
  String get bodyLoadSetting => 'Vücut ağırlığını say';

  @override
  String get bodyLoadSettingHint =>
      'Hacim, o günkü vücut ağırlığını ve eklenen ağırlığı kullanır (destekli olanlarda yardım düşülür). Rekorlar yine eklenen ağırlığı kullanır.';

  @override
  String get lengthUnitsLabel => 'Vücut ölçüleri';

  @override
  String get workoutFullView => 'Tam görünüm';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Blok $n / $total';
  }

  @override
  String get routineAddAgain => 'Tekrar ekle';

  @override
  String get routineAddAgainHint =>
      'Bu antrenmanda daha sonra kendi setleriyle tekrar yap';

  @override
  String get routineAddedAgain => 'Sona tekrar eklendi';

  @override
  String get routineAddedAgainHint => 'Yaptığın yere sürükle';

  @override
  String get restGlowSetting => 'Dinlenme sonunda ışık';

  @override
  String get restGlowHint =>
      'Dinlenme bittiğinde ekranın kenarları parlar, sesi duymasan bile fark edersin';

  @override
  String bodyweightRatio(String x) {
    return 'Tahmini 1RM\'in vücut ağırlığının $x× katı';
  }

  @override
  String get healthAddReading => 'Ölçüm ekle';

  @override
  String get healthFromYours =>
      'Health Connect\'ten ve kendi ölçümlerinden · son 30 gün';

  @override
  String get reportKindSummary => 'Özet';

  @override
  String get reportKindSummaryHint =>
      'Bir bakışta dönem: toplamlar, rekorlar ve ortalamalar';

  @override
  String get reportKindTraining => 'Antrenman';

  @override
  String get reportKindTrainingHint =>
      'Koçun için: setleri, RPE\'si ve notlarıyla her antrenman';

  @override
  String get reportKindNutrition => 'Beslenme';

  @override
  String get reportKindNutritionHint =>
      'Diyetisyenin için: hedefler, günlük toplamlar ve her öğün';

  @override
  String get reportKindFull => 'Hepsi';

  @override
  String get reportKindFullHint =>
      'Antrenman, beslenme, vücut ve sağlık, gün gün';

  @override
  String get reportKindFullNoFoodHint => 'Antrenman, vücut ve sağlık, gün gün';

  @override
  String get reportKickerTraining => 'AYRINTILI ANTRENMAN RAPORU';

  @override
  String get reportKickerNutrition => 'BESLENME RAPORU';

  @override
  String get reportKickerFull => 'TAM RAPOR';

  @override
  String get reportWorkoutLog => 'Antrenman kaydı';

  @override
  String get reportFoodLog => 'Beslenme kaydı';

  @override
  String get reportDayByDay => 'Gün gün';

  @override
  String get reportGoalsLabel => 'Günlük hedef';

  @override
  String get reportGoalsRest => 'Dinlenme günü hedefi';

  @override
  String get reportKcalOnTarget => 'Kalori hedefinin %10\'u içindeki günler';

  @override
  String get reportProteinMet => 'Protein hedefine ulaşılan günler';

  @override
  String get reportDailyTotals => 'Günlük toplamlar';

  @override
  String get reportDateCol => 'TARİH';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ölçüm',
      one: '1 ölçüm',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Sağlık · günlük ortalama';

  @override
  String get reportBodyHealth => 'Vücut ve sağlık';

  @override
  String get reportCopyMarkdown => 'Markdown olarak kopyala';

  @override
  String reportDetailCap(int n) {
    return 'Ayrıntılı raporlar, seçtiğin son günde biten en fazla $n günü kapsar.';
  }

  @override
  String get nutritionCopyDay => 'Günü kopyala';

  @override
  String get nutritionCopyFood => 'Sadece yemek';

  @override
  String get nutritionCopyFoodHint => 'Öğünler, yiyecekler, kalori ve makrolar';

  @override
  String get nutritionCopyAll => 'Tüm gün';

  @override
  String get nutritionCopyAllHint =>
      'Antrenmanın, kilon ve sağlık verilerin de';

  @override
  String get routineGroupHint =>
      'Grup, rutinlerini düzenlemek için bir klasördür. Egzersizler rutinde kalır.';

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
  String get trendFullView => 'Tam görünüm';

  @override
  String get trendTop => 'En ağır set';

  @override
  String get trendTopAssisted => 'En az destek';

  @override
  String get trendReps => 'En çok tekrar';

  @override
  String get trendVolume => 'Hacim';

  @override
  String get trendTotalReps => 'Toplam tekrar';

  @override
  String get trendSlope => 'Eğilim';

  @override
  String get trendFlat => 'Sabit';

  @override
  String trendUpMonth(String v) {
    return 'Ayda yaklaşık $v artış';
  }

  @override
  String trendDownMonth(String v) {
    return 'Ayda yaklaşık $v düşüş';
  }

  @override
  String trendUpWeek(String v) {
    return 'Haftada yaklaşık $v artış';
  }

  @override
  String trendDownWeek(String v) {
    return 'Haftada yaklaşık $v düşüş';
  }

  @override
  String get trendFlatLine => 'Bu dönemde sabit';

  @override
  String trendPerMonth(String v) {
    return '$v/ay';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/hf';
  }

  @override
  String get trendLineHint =>
      'Kesikli çizgi senin eğilimin. Her günü görmek için grafikte sürükle.';

  @override
  String get trendNeedMore =>
      'Bir eğilim görmek için bu dönemde birkaç kez daha kaydet.';

  @override
  String get muscleGoalsHint =>
      'Her kas için kaç zorlu set istediğin. Hepsi için bir seviye seç, sonra kasları tek tek ayarla.';

  @override
  String get muscleGoalsAll => 'Tüm kaslar';

  @override
  String get muscleLevelKeep => 'Koruma';

  @override
  String get muscleLevelLight => 'Hafif';

  @override
  String get muscleLevelStandard => 'Standart';

  @override
  String get muscleLevelHigh => 'Yüksek';

  @override
  String get muscleLevelMax => 'Çok yüksek';

  @override
  String get muscleGoalsWeek => 'Haftada';

  @override
  String get muscleGoalsMonth => 'Ayda';

  @override
  String get muscleGoalOff => 'Çalıştırmıyorum';

  @override
  String get muscleGoalReset => 'Hepsiyle aynı';

  @override
  String get muscleGoalsEdit => 'Hedefler';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done / $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$total kastan $n tanesi hedefte';
  }

  @override
  String get addMusclesWidget => 'Kas başına set widget\'ı ekle';

  @override
  String get widgetHintMuscles =>
      'Bu haftaki setlerin, her kas için liste olarak';

  @override
  String get bodyShareSetting => 'Vücut ağırlığı payı';

  @override
  String get bodyShareHint =>
      'Ağırlığının ne kadarını kaldırdığın. Şınav yaklaşık %65, barfiks ve squat %100.';

  @override
  String bodyShareCustom(int percent) {
    return 'Kendi değerin · %$percent değerine dönmek için dokun';
  }

  @override
  String get recoveryAdjust => 'Ayarla';

  @override
  String get recoverySpeedTitle => 'Toparlanman';

  @override
  String get recoverySpeedHint =>
      'Harita bir kasın hazır olduğunu söylüyor ama hâlâ ağrıyorsa Yavaş\'ı seç.';

  @override
  String get recoverySpeedLabel => 'Ne kadar hızlı toparlandığın';

  @override
  String get recoverySpeedFast => 'Hızlı';

  @override
  String get recoverySpeedNormal => 'Normal';

  @override
  String get recoverySpeedSlow => 'Yavaş';

  @override
  String get recoveryHowItWorks =>
      'Her seti tekrarlarıyla, senin için ne kadar ağır olduğuyla (o egzersizdeki en iyinle karşılaştırarak) ve kaydettiğin eforla sayar: tükenişe kadar yapılan set, 3 tekrar yedekli olandan daha çok yorar ve uzun bir antrenmanın geçmesi daha uzun sürer.';

  @override
  String get trendChange => 'Dönemdeki değişim';

  @override
  String get trendCount => 'Kayıtlar';

  @override
  String get trendLow => 'En düşük';

  @override
  String get dayTapHint => 'Düzeltmek için bir egzersize ya da süreye dokun.';

  @override
  String get forgotEndTitle => 'Bitirmeyi mi unuttun?';

  @override
  String forgotEndBody(String time) {
    return 'Son setin $time saatindeydi. Orada bıraktıysan, süre doğru olsun diye antrenmanı o saatte bitir.';
  }

  @override
  String forgotEndAction(String time) {
    return '$time saatinde bitir';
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
  String get periodTracking => 'Adet döngüsü takibi';

  @override
  String get periodTrackingHint =>
      'Döngü kaydı isteğe bağlıdır; etkinleştirmezseniz görünmez.';

  @override
  String get periodSlowDownHint =>
      'İhtiyaç duyarsan daha hafif bir antrenman yapmayı düşünebilirsin.';

  @override
  String get periodLogTitle => 'Adet kayıtları';

  @override
  String get periodEstimateDisclaimer =>
      'Bunlar yalnızca takvim tahminleridir; doğum kontrolü veya tıbbi tavsiye değildir.';

  @override
  String get periodCalendarIntro =>
      'Adetinizi ve isteğe bağlı günlük ayrıntıları kaydetmek için bir gün seçin.';

  @override
  String get periodLegendLogged => 'Kaydedilen adet';

  @override
  String get periodLegendProjected => 'Tahmini adet';

  @override
  String get periodLegendFertile => 'Tahmini doğurganlık dönemi';

  @override
  String get periodLegendDetails => 'Gün ayrıntıları kaydedildi';

  @override
  String get periodShowPeriodForecast => 'Tahmini adeti göster';

  @override
  String get periodShowFertilityForecast =>
      'Tahmini doğurganlık dönemini göster';

  @override
  String get periodForecastNeedsHistory =>
      'Henüz kişisel tahmin yok. En az iki döngü başlangıcı ve tamamlanmış iki adet dönemi kaydedin.';

  @override
  String get periodNextExpected => 'Tahmini sonraki adet';

  @override
  String get periodEstimatedPhase => 'Bu gün için tahmini evre';

  @override
  String get periodLearnPhases => 'Döngü evreleri hakkında bilgi';

  @override
  String get periodPhasesTitle => 'Döngü evreleri';

  @override
  String get periodPhasesIntro =>
      'Yalnızca genel bir rehberdir. Evrelerin zamanı kişiye ve döngüye göre değişir.';

  @override
  String get periodPhaseMenstrual => 'Adet evresi';

  @override
  String get periodPhaseFollicular => 'Foliküler evre';

  @override
  String get periodPhaseOvulatory => 'Yumurtlama evresi';

  @override
  String get periodPhaseLuteal => 'Luteal evre';

  @override
  String get periodPhaseMenstrualInfo =>
      'Adet kanaması sırasında rahim iç tabakası dökülür.';

  @override
  String get periodPhaseFollicularInfo =>
      'Foliküller gelişir ve rahim iç tabakası yeniden kalınlaşabilir.';

  @override
  String get periodPhaseOvulatoryInfo =>
      'Yumurtlama bu evre civarında gerçekleşebilir; takvim tahmini bunu doğrulayamaz.';

  @override
  String get periodPhaseLutealInfo =>
      'Bu evre yumurtlamadan sonra gelir; süresi ve belirtileri değişebilir.';

  @override
  String get periodPhaseCaveat =>
      'Bu açıklamalar bilgilendirme amaçlıdır; tanı koymaz ve doğurganlığı belirlemez. Sağlık endişeleriniz için bir sağlık uzmanına danışın.';

  @override
  String get periodSelectedDay => 'Seçilen gün';

  @override
  String get periodEndOnSelectedDay => 'Adetin bu gün bittiğini işaretle';

  @override
  String get periodStartOnSelectedDay => 'Adetin bu gün başladığını işaretle';

  @override
  String get periodAlreadyRecorded =>
      'Bu gün zaten kaydedilmiş bir adet döneminin içinde.';

  @override
  String get periodDailyDetailsTitle => 'Günlük ayrıntılar';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => 'Health Connect\'ten';

  @override
  String get periodFlow => 'Akış';

  @override
  String get periodFlowIntensity => 'Akış yoğunluğu';

  @override
  String get periodFlowSpotting => 'Lekelenme';

  @override
  String get periodFlowLight => 'Hafif';

  @override
  String get periodFlowMedium => 'Orta';

  @override
  String get periodFlowHeavy => 'Yoğun';

  @override
  String get periodClots => 'Pıhtı gözlemi';

  @override
  String get periodClotsNone => 'Yok';

  @override
  String get periodClotsSmall => 'Küçük';

  @override
  String get periodClotsMedium => 'Orta';

  @override
  String get periodClotsLarge => 'Büyük';

  @override
  String get periodPainLevel => 'Ağrı veya kramp (0–10)';

  @override
  String get periodNone => 'yok';

  @override
  String get periodSymptoms => 'Belirtiler';

  @override
  String get periodCervicalMucus => 'Rahim ağzı mukusu';

  @override
  String get periodMucusDry => 'Kuru';

  @override
  String get periodMucusSticky => 'Yapışkan';

  @override
  String get periodMucusCreamy => 'Kremsi';

  @override
  String get periodMucusWatery => 'Sulu';

  @override
  String get periodMucusEggWhite => 'Yumurta akı gibi';

  @override
  String get periodProduct => 'Adet ürünü';

  @override
  String get periodProductPad => 'Ped';

  @override
  String get periodProductTampon => 'Tampon';

  @override
  String get periodProductCup => 'Adet kabı';

  @override
  String get periodProductDisc => 'Adet diski';

  @override
  String get periodProductOther => 'Diğer';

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
  String get periodCheckProduct => 'Ürünü kontrol et';

  @override
  String get periodChangeProduct => 'Değiştir / boşalt';

  @override
  String get periodProductChecked => 'Kontrol edildi';

  @override
  String get periodProductChanged => 'Değiştirildi veya boşaltıldı';

  @override
  String get periodPrivateNotes => 'Notlar';

  @override
  String get periodHealthConnectHint =>
      'Açıldığında, desteklenen akış ve rahim ağzı mukusu kayıtları Health Connect ile eşitlenebilir. Notlar ve diğer ayrıntılar Jesselicious\'ta kalır.';

  @override
  String get periodOptional => 'İsteğe bağlı';

  @override
  String get periodNotRecorded => 'Kaydedilmedi';

  @override
  String get periodDaySaved => 'Günlük ayrıntılar kaydedildi.';

  @override
  String get periodCycleDetails => 'Döngü ayrıntıları';

  @override
  String get periodCycleNotes => 'Döngü notları';

  @override
  String get periodCycleLength => 'Döngü uzunluğu';

  @override
  String periodDays(int days) {
    return '$days gün';
  }

  @override
  String get periodCycleRecord => 'Adet kaydı';

  @override
  String get periodStarted => 'Başlangıç';

  @override
  String get periodEnded => 'Bitiş';

  @override
  String get periodEditCycle => 'Döngü ayrıntılarını düzenle';

  @override
  String get periodSymptomCramps => 'Kramplar';

  @override
  String get periodSymptomBloating => 'Şişkinlik';

  @override
  String get periodSymptomHeadache => 'Baş ağrısı';

  @override
  String get periodSymptomFatigue => 'Yorgunluk';

  @override
  String get periodSymptomLowMood => 'Düşük ruh hâli';

  @override
  String get periodSymptomNausea => 'Mide bulantısı';

  @override
  String get periodSymptomBackPain => 'Sırt ağrısı';

  @override
  String get periodSymptomBreastTenderness => 'Göğüs hassasiyeti';

  @override
  String get periodSymptomDiarrhea => 'İshal';

  @override
  String get periodSymptomCravings => 'Yeme isteği';

  @override
  String get periodSymptomInsomnia => 'Uyku güçlüğü';

  @override
  String get periodSymptomDizziness => 'Baş dönmesi';

  @override
  String get healthLinkReadPeriods => 'Adet kayıtlarını oku';

  @override
  String get healthLinkReadPeriodsHint =>
      'Diğer sağlık uygulamalarında kaydedilen adetleri içe aktarın.';

  @override
  String get healthLinkWritePeriods =>
      'Adet kayıtlarını Health Connect ile paylaş';

  @override
  String get healthLinkWritePeriodsHint =>
      'Jesselicious adet kayıtlarını Health Connect\'e gönderin.';

  @override
  String get periodHealthPermissionDenied => 'Health Connect izni verilmedi.';

  @override
  String get healthPeriodSources => 'Jesselicious kaydı · Health Connect';

  @override
  String get periodMarkOngoing => 'Devam ediyor olarak işaretle';

  @override
  String get periodAverageCycle => 'Ortalama döngü uzunluğu';

  @override
  String get periodOptionalDetails => 'İsteğe bağlı ayrıntılar';

  @override
  String get periodOngoing => 'Devam ediyor';

  @override
  String get periodAddEntry => 'Kayıt ekle';

  @override
  String get periodAlreadyStarted =>
      'Bu gün için adet başlangıcı zaten kaydedilmiş.';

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
