import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// This language, written in itself. Shown in the language picker.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// No description provided for @vsLastMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'{pct}% vs last month'**
  String vsLastMonthLabel(String pct);

  /// No description provided for @levelStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'Level {level} · {streak}'**
  String levelStreakLabel(int level, String streak);

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancelCaps.
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get cancelCaps;

  /// No description provided for @deleteCaps.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteCaps;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get done;

  /// Button that confirms a number you picked, like your weight or height. The verb, not a workout set.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get set;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'HOME'**
  String get home;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'PROGRESS'**
  String get progress;

  /// No description provided for @exercises.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES'**
  String get exercises;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get settings;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get today;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'THIS WEEK'**
  String get thisWeek;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'RECOMMENDED'**
  String get recommended;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'GOAL'**
  String get goal;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'VOLUME'**
  String get volume;

  /// No description provided for @setsToday.
  ///
  /// In en, this message translates to:
  /// **'SETS TODAY'**
  String get setsToday;

  /// No description provided for @prs.
  ///
  /// In en, this message translates to:
  /// **'PRs'**
  String get prs;

  /// No description provided for @todaysFocus.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S FOCUS'**
  String get todaysFocus;

  /// No description provided for @todaysRoutine.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S ROUTINE'**
  String get todaysRoutine;

  /// No description provided for @startWorkout.
  ///
  /// In en, this message translates to:
  /// **'START WORKOUT'**
  String get startWorkout;

  /// No description provided for @routines.
  ///
  /// In en, this message translates to:
  /// **'ROUTINES'**
  String get routines;

  /// No description provided for @tools.
  ///
  /// In en, this message translates to:
  /// **'TOOLS'**
  String get tools;

  /// No description provided for @firstSessionHint.
  ///
  /// In en, this message translates to:
  /// **'Pick your muscles and log your first session'**
  String get firstSessionHint;

  /// No description provided for @exerciseCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} exercise} other{{n} exercises}}'**
  String exerciseCount(int n);

  /// No description provided for @pushDay.
  ///
  /// In en, this message translates to:
  /// **'PUSH DAY'**
  String get pushDay;

  /// No description provided for @pullDay.
  ///
  /// In en, this message translates to:
  /// **'PULL DAY'**
  String get pullDay;

  /// No description provided for @legDay.
  ///
  /// In en, this message translates to:
  /// **'LEG DAY'**
  String get legDay;

  /// No description provided for @pushFocus.
  ///
  /// In en, this message translates to:
  /// **'Chest · Shoulders · Triceps'**
  String get pushFocus;

  /// No description provided for @pullFocus.
  ///
  /// In en, this message translates to:
  /// **'Back · Biceps · Traps'**
  String get pullFocus;

  /// No description provided for @legFocus.
  ///
  /// In en, this message translates to:
  /// **'Quads · Hamstrings · Glutes'**
  String get legFocus;

  /// No description provided for @train.
  ///
  /// In en, this message translates to:
  /// **'TRAIN'**
  String get train;

  /// No description provided for @step1.
  ///
  /// In en, this message translates to:
  /// **'STEP 1 OF 2'**
  String get step1;

  /// No description provided for @step2.
  ///
  /// In en, this message translates to:
  /// **'STEP 2 OF 2'**
  String get step2;

  /// No description provided for @chooseFocus.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE YOUR FOCUS'**
  String get chooseFocus;

  /// No description provided for @buildSession.
  ///
  /// In en, this message translates to:
  /// **'BUILD YOUR SESSION'**
  String get buildSession;

  /// No description provided for @tapMuscles.
  ///
  /// In en, this message translates to:
  /// **'Tap the muscles you want to train, front and back.'**
  String get tapMuscles;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueBtn;

  /// No description provided for @nothingForFocus.
  ///
  /// In en, this message translates to:
  /// **'Nothing for this focus yet'**
  String get nothingForFocus;

  /// No description provided for @goBackPick.
  ///
  /// In en, this message translates to:
  /// **'Go back and pick a muscle with exercises in your library.'**
  String get goBackPick;

  /// No description provided for @pickedHint.
  ///
  /// In en, this message translates to:
  /// **'We picked a session for you. Tap to add or drop any of the {n}.'**
  String pickedHint(int n);

  /// No description provided for @pickAnExercise.
  ///
  /// In en, this message translates to:
  /// **'PICK AN EXERCISE'**
  String get pickAnExercise;

  /// No description provided for @searchAllExercises.
  ///
  /// In en, this message translates to:
  /// **'Search any exercise…'**
  String get searchAllExercises;

  /// No description provided for @noExercisesMatch.
  ///
  /// In en, this message translates to:
  /// **'No exercises match'**
  String get noExercisesMatch;

  /// No description provided for @createItInstead.
  ///
  /// In en, this message translates to:
  /// **'Create it as your own instead'**
  String get createItInstead;

  /// No description provided for @startCount.
  ///
  /// In en, this message translates to:
  /// **'START · {n, plural, one{{n} EXERCISE} other{{n} EXERCISES}}'**
  String startCount(int n);

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'IN PROGRESS'**
  String get inProgress;

  /// No description provided for @paused.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get paused;

  /// No description provided for @last.
  ///
  /// In en, this message translates to:
  /// **'LAST'**
  String get last;

  /// No description provided for @rest.
  ///
  /// In en, this message translates to:
  /// **'REST'**
  String get rest;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'SKIP'**
  String get skip;

  /// No description provided for @addSet.
  ///
  /// In en, this message translates to:
  /// **'+ ADD SET'**
  String get addSet;

  /// No description provided for @finishSession.
  ///
  /// In en, this message translates to:
  /// **'FINISH SESSION'**
  String get finishSession;

  /// No description provided for @setDone.
  ///
  /// In en, this message translates to:
  /// **'SET DONE'**
  String get setDone;

  /// No description provided for @nextExercise.
  ///
  /// In en, this message translates to:
  /// **'NEXT EXERCISE'**
  String get nextExercise;

  /// No description provided for @dropExerciseAction.
  ///
  /// In en, this message translates to:
  /// **'Drop exercise'**
  String get dropExerciseAction;

  /// No description provided for @restOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get restOff;

  /// No description provided for @miniRest.
  ///
  /// In en, this message translates to:
  /// **'Rest-pause and cluster rest'**
  String get miniRest;

  /// No description provided for @miniRestHint.
  ///
  /// In en, this message translates to:
  /// **'Before rest-pause or cluster sets'**
  String get miniRestHint;

  /// No description provided for @gymPass.
  ///
  /// In en, this message translates to:
  /// **'Gym pass'**
  String get gymPass;

  /// No description provided for @gymPassEmpty.
  ///
  /// In en, this message translates to:
  /// **'Keep your gym\'s code here and get in without the card'**
  String get gymPassEmpty;

  /// No description provided for @gymPassAdd.
  ///
  /// In en, this message translates to:
  /// **'Add pass'**
  String get gymPassAdd;

  /// No description provided for @gymPassScan.
  ///
  /// In en, this message translates to:
  /// **'Take a photo of the code'**
  String get gymPassScan;

  /// No description provided for @gymPassScanHint.
  ///
  /// In en, this message translates to:
  /// **'With your phone\'s camera'**
  String get gymPassScanHint;

  /// No description provided for @gymPassPhoto.
  ///
  /// In en, this message translates to:
  /// **'From a photo or screenshot'**
  String get gymPassPhoto;

  /// No description provided for @gymPassPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'For example, a screenshot from your gym\'s app'**
  String get gymPassPhotoHint;

  /// No description provided for @gymPassType.
  ///
  /// In en, this message translates to:
  /// **'Type the number'**
  String get gymPassType;

  /// No description provided for @gymPassTypeHint.
  ///
  /// In en, this message translates to:
  /// **'For barcodes: the number printed under it'**
  String get gymPassTypeHint;

  /// No description provided for @gymPassNotFound.
  ///
  /// In en, this message translates to:
  /// **'No QR code in that picture. Try a sharper one or type the number.'**
  String get gymPassNotFound;

  /// No description provided for @gymPassName.
  ///
  /// In en, this message translates to:
  /// **'Gym name'**
  String get gymPassName;

  /// No description provided for @gymPassDefaultName.
  ///
  /// In en, this message translates to:
  /// **'My gym'**
  String get gymPassDefaultName;

  /// No description provided for @gymPassCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get gymPassCode;

  /// No description provided for @gymPassFormat.
  ///
  /// In en, this message translates to:
  /// **'Code type'**
  String get gymPassFormat;

  /// No description provided for @gymPassInvalid.
  ///
  /// In en, this message translates to:
  /// **'That number doesn\'t fit this code type'**
  String get gymPassInvalid;

  /// No description provided for @gymPassShowHint.
  ///
  /// In en, this message translates to:
  /// **'Hold it to the reader. Brightness goes up on its own.'**
  String get gymPassShowHint;

  /// No description provided for @gymPassMoveHint.
  ///
  /// In en, this message translates to:
  /// **'Drag it up or down if you need to.'**
  String get gymPassMoveHint;

  /// No description provided for @gymPassDeleted.
  ///
  /// In en, this message translates to:
  /// **'Pass deleted'**
  String get gymPassDeleted;

  /// No description provided for @gymPassEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit pass'**
  String get gymPassEdit;

  /// No description provided for @gymPassShow.
  ///
  /// In en, this message translates to:
  /// **'Show at the door'**
  String get gymPassShow;

  /// No description provided for @gymPassPrivate.
  ///
  /// In en, this message translates to:
  /// **'Stays on your phone only. Nothing is uploaded.'**
  String get gymPassPrivate;

  /// No description provided for @gymPassColor.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get gymPassColor;

  /// No description provided for @gymPassRescan.
  ///
  /// In en, this message translates to:
  /// **'Read the code again'**
  String get gymPassRescan;

  /// No description provided for @gymPassReading.
  ///
  /// In en, this message translates to:
  /// **'Reading the code…'**
  String get gymPassReading;

  /// No description provided for @gymPassSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Your gym card in your profile'**
  String get gymPassSettingHint;

  /// No description provided for @gymPassMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get gymPassMember;

  /// No description provided for @widgetHintActivity.
  ///
  /// In en, this message translates to:
  /// **'Your map of trained days'**
  String get widgetHintActivity;

  /// No description provided for @widgetHintStats.
  ///
  /// In en, this message translates to:
  /// **'Streak, volume and sessions this week'**
  String get widgetHintStats;

  /// No description provided for @widgetHintBody.
  ///
  /// In en, this message translates to:
  /// **'The muscles you have worked'**
  String get widgetHintBody;

  /// No description provided for @widgetHintToday.
  ///
  /// In en, this message translates to:
  /// **'At a glance: did you train today?'**
  String get widgetHintToday;

  /// No description provided for @widgetHintWeek.
  ///
  /// In en, this message translates to:
  /// **'Your week\'s plan, day by day'**
  String get widgetHintWeek;

  /// No description provided for @supportHintBug.
  ///
  /// In en, this message translates to:
  /// **'Tell me what broke, on GitHub'**
  String get supportHintBug;

  /// No description provided for @supportHintFeature.
  ///
  /// In en, this message translates to:
  /// **'Suggest an idea for the app'**
  String get supportHintFeature;

  /// No description provided for @supportHintStar.
  ///
  /// In en, this message translates to:
  /// **'Helps more people find it'**
  String get supportHintStar;

  /// No description provided for @supportHintCoffee.
  ///
  /// In en, this message translates to:
  /// **'Supports development. Free and with no ads'**
  String get supportHintCoffee;

  /// No description provided for @bodyweightNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note: how you feel, what you are trying… (optional)'**
  String get bodyweightNoteHint;

  /// No description provided for @exerciseUnitSwitch.
  ///
  /// In en, this message translates to:
  /// **'Use {unit} for this exercise'**
  String exerciseUnitSwitch(String unit);

  /// No description provided for @setCol.
  ///
  /// In en, this message translates to:
  /// **'#'**
  String get setCol;

  /// No description provided for @repsCol.
  ///
  /// In en, this message translates to:
  /// **'REPS'**
  String get repsCol;

  /// No description provided for @weightCol.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT ({unit})'**
  String weightCol(String unit);

  /// No description provided for @repsTitle.
  ///
  /// In en, this message translates to:
  /// **'REPS'**
  String get repsTitle;

  /// No description provided for @weightTitle.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT ({unit})'**
  String weightTitle(String unit);

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'WORKOUT LOGGED'**
  String get sessionComplete;

  /// No description provided for @finishHeadlinePr.
  ///
  /// In en, this message translates to:
  /// **'New personal record'**
  String get finishHeadlinePr;

  /// No description provided for @finishHeadlineGoal.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal reached'**
  String get finishHeadlineGoal;

  /// No description provided for @finishHeadlineStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak alive'**
  String get finishHeadlineStreak;

  /// No description provided for @finishHeadlineDefault.
  ///
  /// In en, this message translates to:
  /// **'Another one in the bank'**
  String get finishHeadlineDefault;

  /// No description provided for @finishBodyPr.
  ///
  /// In en, this message translates to:
  /// **'You lifted more than ever on {prs, plural, one{an exercise} other{{prs} exercises}}. It is in your records now.'**
  String finishBodyPr(int prs);

  /// No description provided for @finishBodyGoal.
  ///
  /// In en, this message translates to:
  /// **'You hit the sessions you set out to do this week.'**
  String get finishBodyGoal;

  /// No description provided for @finishBodyStreak.
  ///
  /// In en, this message translates to:
  /// **'{streak} days in a row. The hard part is not stopping.'**
  String finishBodyStreak(int streak);

  /// No description provided for @finishBodyDefault.
  ///
  /// In en, this message translates to:
  /// **'Logged and counted. Consistency is what moves the numbers.'**
  String get finishBodyDefault;

  /// No description provided for @vsLastTime.
  ///
  /// In en, this message translates to:
  /// **'VS LAST TIME'**
  String get vsLastTime;

  /// No description provided for @firstTime.
  ///
  /// In en, this message translates to:
  /// **'First time logged'**
  String get firstTime;

  /// No description provided for @prCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} new record} other{{n} new records}}'**
  String prCount(int n);

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'DURATION'**
  String get duration;

  /// No description provided for @setsCaps.
  ///
  /// In en, this message translates to:
  /// **'SETS'**
  String get setsCaps;

  /// No description provided for @exerciseXofY.
  ///
  /// In en, this message translates to:
  /// **'EXERCISE {i} OF {n}'**
  String exerciseXofY(int i, int n);

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @markSet.
  ///
  /// In en, this message translates to:
  /// **'Mark set {n} as done'**
  String markSet(int n);

  /// No description provided for @pauseWorkout.
  ///
  /// In en, this message translates to:
  /// **'Pause workout'**
  String get pauseWorkout;

  /// No description provided for @resumeWorkout.
  ///
  /// In en, this message translates to:
  /// **'Resume workout'**
  String get resumeWorkout;

  /// No description provided for @discardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard workout?'**
  String get discardTitle;

  /// No description provided for @discardBody.
  ///
  /// In en, this message translates to:
  /// **'Your sets from this session will be lost.'**
  String get discardBody;

  /// No description provided for @keepTraining.
  ///
  /// In en, this message translates to:
  /// **'Keep training'**
  String get keepTraining;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @notifRestChannel.
  ///
  /// In en, this message translates to:
  /// **'Rest timer'**
  String get notifRestChannel;

  /// No description provided for @notifRestChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Tells you when your rest between sets is over'**
  String get notifRestChannelWhy;

  /// No description provided for @notifAlertChannel.
  ///
  /// In en, this message translates to:
  /// **'Rest timer (alert)'**
  String get notifAlertChannel;

  /// No description provided for @notifAlertChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Shows a banner the moment your rest is over'**
  String get notifAlertChannelWhy;

  /// No description provided for @restOverTitle.
  ///
  /// In en, this message translates to:
  /// **'Rest over'**
  String get restOverTitle;

  /// No description provided for @restOverBody.
  ///
  /// In en, this message translates to:
  /// **'Back to it, next set is waiting.'**
  String get restOverBody;

  /// No description provided for @allTimeSessions.
  ///
  /// In en, this message translates to:
  /// **'SESSIONS'**
  String get allTimeSessions;

  /// No description provided for @allTimeTime.
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get allTimeTime;

  /// No description provided for @allTimeSets.
  ///
  /// In en, this message translates to:
  /// **'SETS'**
  String get allTimeSets;

  /// No description provided for @consistency.
  ///
  /// In en, this message translates to:
  /// **'CONSISTENCY'**
  String get consistency;

  /// No description provided for @sessionsLogged.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} session logged} other{{n} sessions logged}}'**
  String sessionsLogged(int n);

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{n}-day streak'**
  String streakDays(int n);

  /// No description provided for @bodyweight.
  ///
  /// In en, this message translates to:
  /// **'BODYWEIGHT'**
  String get bodyweight;

  /// No description provided for @logBodyweight.
  ///
  /// In en, this message translates to:
  /// **'LOG BODYWEIGHT'**
  String get logBodyweight;

  /// No description provided for @trackWeight.
  ///
  /// In en, this message translates to:
  /// **'Track your weight over time'**
  String get trackWeight;

  /// No description provided for @muscleMap.
  ///
  /// In en, this message translates to:
  /// **'MUSCLE MAP'**
  String get muscleMap;

  /// No description provided for @bodyMap.
  ///
  /// In en, this message translates to:
  /// **'Body Map'**
  String get bodyMap;

  /// No description provided for @days7.
  ///
  /// In en, this message translates to:
  /// **'7D'**
  String get days7;

  /// No description provided for @days30.
  ///
  /// In en, this message translates to:
  /// **'30D'**
  String get days30;

  /// No description provided for @days90.
  ///
  /// In en, this message translates to:
  /// **'90D'**
  String get days90;

  /// No description provided for @days365.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get days365;

  /// No description provided for @daysAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get daysAll;

  /// No description provided for @weeklyAvgTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly average'**
  String get weeklyAvgTitle;

  /// No description provided for @weekOfDate.
  ///
  /// In en, this message translates to:
  /// **'Week of {date}'**
  String weekOfDate(String date);

  /// No description provided for @weightChangeRange.
  ///
  /// In en, this message translates to:
  /// **'{change} in this period'**
  String weightChangeRange(String change);

  /// No description provided for @heatLow.
  ///
  /// In en, this message translates to:
  /// **'Untouched'**
  String get heatLow;

  /// No description provided for @heatHigh.
  ///
  /// In en, this message translates to:
  /// **'Full volume'**
  String get heatHigh;

  /// No description provided for @muscleMapEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a session and your body starts lighting up here.'**
  String get muscleMapEmpty;

  /// No description provided for @muscleSeeExercises.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get muscleSeeExercises;

  /// No description provided for @muscleMapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a muscle to see what it got.'**
  String get muscleMapHint;

  /// No description provided for @muscleMapBehind.
  ///
  /// In en, this message translates to:
  /// **'Falling behind: {names}'**
  String muscleMapBehind(String names);

  /// No description provided for @ofTarget.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of target'**
  String ofTarget(int pct);

  /// No description provided for @muscleSplit.
  ///
  /// In en, this message translates to:
  /// **'MUSCLE SPLIT'**
  String get muscleSplit;

  /// No description provided for @personalRecords.
  ///
  /// In en, this message translates to:
  /// **'PERSONAL RECORDS'**
  String get personalRecords;

  /// No description provided for @strength1rm.
  ///
  /// In en, this message translates to:
  /// **'STRENGTH · EST. 1RM'**
  String get strength1rm;

  /// No description provided for @strengthEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log an exercise twice and its strength curve shows up here.'**
  String get strengthEmpty;

  /// No description provided for @oneRmEst.
  ///
  /// In en, this message translates to:
  /// **'1RM est. {w}'**
  String oneRmEst(String w);

  /// No description provided for @restDayShort.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get restDayShort;

  /// No description provided for @restDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day, nothing logged.'**
  String get restDay;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteEntry.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get deleteEntry;

  /// No description provided for @deleteEntryBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed from this day, and from your records and charts.'**
  String deleteEntryBody(String name);

  /// No description provided for @bodyweightHistory.
  ///
  /// In en, this message translates to:
  /// **'HISTORY'**
  String get bodyweightHistory;

  /// No description provided for @exercisesCaps.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES'**
  String get exercisesCaps;

  /// No description provided for @timeCaps.
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get timeCaps;

  /// No description provided for @libraryCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} exercise in your library} other{{n} exercises in your library}}'**
  String libraryCount(int n);

  /// No description provided for @searchExercises.
  ///
  /// In en, this message translates to:
  /// **'Search exercises'**
  String get searchExercises;

  /// No description provided for @muscleFilter.
  ///
  /// In en, this message translates to:
  /// **'MUSCLE'**
  String get muscleFilter;

  /// No description provided for @levelFilter.
  ///
  /// In en, this message translates to:
  /// **'LEVEL'**
  String get levelFilter;

  /// No description provided for @kindLabel.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get kindLabel;

  /// No description provided for @kindStrength.
  ///
  /// In en, this message translates to:
  /// **'Strength'**
  String get kindStrength;

  /// No description provided for @kindCalisthenics.
  ///
  /// In en, this message translates to:
  /// **'Calisthenics'**
  String get kindCalisthenics;

  /// No description provided for @kindCardio.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get kindCardio;

  /// No description provided for @kindStretch.
  ///
  /// In en, this message translates to:
  /// **'Stretching'**
  String get kindStretch;

  /// No description provided for @newExercise.
  ///
  /// In en, this message translates to:
  /// **'NEW EXERCISE'**
  String get newExercise;

  /// No description provided for @exerciseName.
  ///
  /// In en, this message translates to:
  /// **'Exercise name'**
  String get exerciseName;

  /// No description provided for @equipmentLabel.
  ///
  /// In en, this message translates to:
  /// **'EQUIPMENT'**
  String get equipmentLabel;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'ADD EXERCISE'**
  String get addExercise;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'ADVANCED'**
  String get advanced;

  /// No description provided for @demoMedia.
  ///
  /// In en, this message translates to:
  /// **'DEMO'**
  String get demoMedia;

  /// No description provided for @addMedia.
  ///
  /// In en, this message translates to:
  /// **'Add media'**
  String get addMedia;

  /// No description provided for @mediaHint.
  ///
  /// In en, this message translates to:
  /// **'Image, GIF or video'**
  String get mediaHint;

  /// No description provided for @changeMedia.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeMedia;

  /// No description provided for @videoSelected.
  ///
  /// In en, this message translates to:
  /// **'Video selected'**
  String get videoSelected;

  /// No description provided for @favouritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get favouritesOnly;

  /// No description provided for @noFavouritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favourites yet'**
  String get noFavouritesYet;

  /// No description provided for @noFavouritesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the star on an exercise to keep it here.'**
  String get noFavouritesHint;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @quickAddAmount.
  ///
  /// In en, this message translates to:
  /// **'How much you had'**
  String get quickAddAmount;

  /// No description provided for @homeCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Home cards'**
  String get homeCardsTitle;

  /// No description provided for @homeCardsHint.
  ///
  /// In en, this message translates to:
  /// **'What you switch on shows up in Home'**
  String get homeCardsHint;

  /// No description provided for @homeCardFocus.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeCardFocus;

  /// No description provided for @homeCardSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get homeCardSteps;

  /// No description provided for @homeCardWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get homeCardWeek;

  /// No description provided for @homeCardRoutines.
  ///
  /// In en, this message translates to:
  /// **'Routines'**
  String get homeCardRoutines;

  /// No description provided for @homeCardRecommended.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get homeCardRecommended;

  /// No description provided for @textSizeSetting.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSizeSetting;

  /// No description provided for @textSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get textSizeSmall;

  /// No description provided for @textSizeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get textSizeNormal;

  /// No description provided for @textSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get textSizeLarge;

  /// No description provided for @textSizeHint.
  ///
  /// In en, this message translates to:
  /// **'On top of your phone\'s text size'**
  String get textSizeHint;

  /// No description provided for @calmMotionSetting.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get calmMotionSetting;

  /// No description provided for @calmMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Screens appear without sliding in'**
  String get calmMotionHint;

  /// No description provided for @dishArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get dishArchive;

  /// No description provided for @dishUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get dishUnarchive;

  /// No description provided for @dishArchivedToast.
  ///
  /// In en, this message translates to:
  /// **'Dish archived'**
  String get dishArchivedToast;

  /// No description provided for @filterShowLabel.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get filterShowLabel;

  /// No description provided for @noExercisesFound.
  ///
  /// In en, this message translates to:
  /// **'No exercises found'**
  String get noExercisesFound;

  /// No description provided for @noExercisesHint.
  ///
  /// In en, this message translates to:
  /// **'Try a different search or clear your filters.'**
  String get noExercisesHint;

  /// No description provided for @personalRecord.
  ///
  /// In en, this message translates to:
  /// **'PERSONAL RECORD'**
  String get personalRecord;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'HISTORY'**
  String get history;

  /// No description provided for @noHistory.
  ///
  /// In en, this message translates to:
  /// **'No sessions logged yet. Train this exercise to build history.'**
  String get noHistory;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'NOTES'**
  String get notes;

  /// No description provided for @notePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Cues, setup, how it felt…'**
  String get notePlaceholder;

  /// No description provided for @notHere.
  ///
  /// In en, this message translates to:
  /// **'No {gear} at {place}'**
  String notHere(String gear, String place);

  /// No description provided for @notHereWhy.
  ///
  /// In en, this message translates to:
  /// **'Swap it for something you can actually load today.'**
  String get notHereWhy;

  /// No description provided for @altHere.
  ///
  /// In en, this message translates to:
  /// **'WHAT YOU CAN DO HERE'**
  String get altHere;

  /// No description provided for @places.
  ///
  /// In en, this message translates to:
  /// **'MY PLACES'**
  String get places;

  /// No description provided for @placesHint.
  ///
  /// In en, this message translates to:
  /// **'Say what you have in each place and the library only shows what you can actually do there.'**
  String get placesHint;

  /// No description provided for @placeAll.
  ///
  /// In en, this message translates to:
  /// **'Anywhere'**
  String get placeAll;

  /// No description provided for @placeNew.
  ///
  /// In en, this message translates to:
  /// **'New place'**
  String get placeNew;

  /// No description provided for @placeNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Home, gym, the park…'**
  String get placeNamePlaceholder;

  /// No description provided for @placeGearLabel.
  ///
  /// In en, this message translates to:
  /// **'WHAT IS THERE'**
  String get placeGearLabel;

  /// No description provided for @placeExercises.
  ///
  /// In en, this message translates to:
  /// **'{n} exercises here'**
  String placeExercises(int n);

  /// No description provided for @placeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Train wherever you are'**
  String get placeEmptyTitle;

  /// No description provided for @placeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'A place is a list of the kit you have there. Pick one to start and edit it later.'**
  String get placeEmptyBody;

  /// No description provided for @placeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete place'**
  String get placeDeleteTitle;

  /// No description provided for @placeDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Only the place goes. Your exercises and sessions stay.'**
  String get placeDeleteBody;

  /// No description provided for @placeGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get placeGym;

  /// No description provided for @placeHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get placeHome;

  /// No description provided for @placeOutdoors.
  ///
  /// In en, this message translates to:
  /// **'Outdoors'**
  String get placeOutdoors;

  /// No description provided for @placeFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'PLACE'**
  String get placeFilterLabel;

  /// No description provided for @noGearOnly.
  ///
  /// In en, this message translates to:
  /// **'No kit'**
  String get noGearOnly;

  /// No description provided for @placeActive.
  ///
  /// In en, this message translates to:
  /// **'Training at {name}'**
  String placeActive(String name);

  /// No description provided for @journal.
  ///
  /// In en, this message translates to:
  /// **'JOURNAL'**
  String get journal;

  /// No description provided for @noteCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No notes} one{1 note} other{{n} notes}}'**
  String noteCount(int n);

  /// No description provided for @noteKindNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteKindNote;

  /// No description provided for @noteKindPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get noteKindPlan;

  /// No description provided for @noteKindDone.
  ///
  /// In en, this message translates to:
  /// **'Win'**
  String get noteKindDone;

  /// No description provided for @noteKindPain.
  ///
  /// In en, this message translates to:
  /// **'Niggle'**
  String get noteKindPain;

  /// No description provided for @noteFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get noteFilterAll;

  /// No description provided for @newNote.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get newNote;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get editNote;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'ADD NOTE'**
  String get addNote;

  /// No description provided for @noteEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing written down yet'**
  String get noteEmptyTitle;

  /// No description provided for @noteEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Cues, plans for next time, how a session felt. With photos or video if you want.'**
  String get noteEmptyBody;

  /// No description provided for @noteNoneForExercise.
  ///
  /// In en, this message translates to:
  /// **'No notes on this exercise yet.'**
  String get noteNoneForExercise;

  /// No description provided for @noteKindLabel.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get noteKindLabel;

  /// No description provided for @noteTextLabel.
  ///
  /// In en, this message translates to:
  /// **'NOTE'**
  String get noteTextLabel;

  /// No description provided for @noteDateLabel.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get noteDateLabel;

  /// No description provided for @noteExerciseLabel.
  ///
  /// In en, this message translates to:
  /// **'EXERCISE'**
  String get noteExerciseLabel;

  /// No description provided for @noteMediaLabel.
  ///
  /// In en, this message translates to:
  /// **'PHOTOS & VIDEO'**
  String get noteMediaLabel;

  /// No description provided for @noteGeneral.
  ///
  /// In en, this message translates to:
  /// **'No exercise'**
  String get noteGeneral;

  /// No description provided for @noteAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach'**
  String get noteAttach;

  /// No description provided for @noteRemoveMedia.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get noteRemoveMedia;

  /// No description provided for @deleteNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete note'**
  String get deleteNoteTitle;

  /// No description provided for @deleteNoteBody.
  ///
  /// In en, this message translates to:
  /// **'The note and anything attached to it go for good.'**
  String get deleteNoteBody;

  /// No description provided for @noteToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get noteToday;

  /// No description provided for @noteYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get noteYesterday;

  /// No description provided for @noteAllNotes.
  ///
  /// In en, this message translates to:
  /// **'All notes'**
  String get noteAllNotes;

  /// No description provided for @noteCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get noteCalendar;

  /// No description provided for @noteNoneOnDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing written on this day'**
  String get noteNoneOnDay;

  /// No description provided for @noteAddOnDay.
  ///
  /// In en, this message translates to:
  /// **'Note on this day'**
  String get noteAddOnDay;

  /// No description provided for @notePrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get notePrevMonth;

  /// No description provided for @noteNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get noteNextMonth;

  /// No description provided for @noteMonthCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No notes this month} one{1 note this month} other{{n} notes this month}}'**
  String noteMonthCount(int n);

  /// No description provided for @measures.
  ///
  /// In en, this message translates to:
  /// **'MEASUREMENTS'**
  String get measures;

  /// No description provided for @measuresHint.
  ///
  /// In en, this message translates to:
  /// **'Neck to calf: watch your body change, not just the bar.'**
  String get measuresHint;

  /// No description provided for @measureCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Nothing logged} one{1 reading} other{{n} readings}}'**
  String measureCount(int n);

  /// No description provided for @measureNoneYet.
  ///
  /// In en, this message translates to:
  /// **'Not logged yet'**
  String get measureNoneYet;

  /// No description provided for @measureHistory.
  ///
  /// In en, this message translates to:
  /// **'HISTORY'**
  String get measureHistory;

  /// No description provided for @measureNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get measureNeck;

  /// No description provided for @measureShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get measureShoulders;

  /// No description provided for @measureChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get measureChest;

  /// No description provided for @measureArm.
  ///
  /// In en, this message translates to:
  /// **'Arm'**
  String get measureArm;

  /// No description provided for @measureForearm.
  ///
  /// In en, this message translates to:
  /// **'Forearm'**
  String get measureForearm;

  /// No description provided for @measureWaist.
  ///
  /// In en, this message translates to:
  /// **'Waist'**
  String get measureWaist;

  /// No description provided for @measureHips.
  ///
  /// In en, this message translates to:
  /// **'Hips'**
  String get measureHips;

  /// No description provided for @measureThigh.
  ///
  /// In en, this message translates to:
  /// **'Thigh'**
  String get measureThigh;

  /// No description provided for @measureCalf.
  ///
  /// In en, this message translates to:
  /// **'Calf'**
  String get measureCalf;

  /// No description provided for @measureBodyfat.
  ///
  /// In en, this message translates to:
  /// **'Body fat'**
  String get measureBodyfat;

  /// No description provided for @timeline.
  ///
  /// In en, this message translates to:
  /// **'TIMELINE'**
  String get timeline;

  /// No description provided for @hidePhotos.
  ///
  /// In en, this message translates to:
  /// **'Hide photos'**
  String get hidePhotos;

  /// No description provided for @showPhotos.
  ///
  /// In en, this message translates to:
  /// **'Show photos'**
  String get showPhotos;

  /// No description provided for @timelineHint.
  ///
  /// In en, this message translates to:
  /// **'Same pose, same spot, same light. In a year you will not believe it.'**
  String get timelineHint;

  /// No description provided for @timelineEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first photo starts the clock'**
  String get timelineEmptyTitle;

  /// No description provided for @photoCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No photos} one{1 photo} other{{n} photos}}'**
  String photoCount(int n);

  /// No description provided for @poseFront.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get poseFront;

  /// No description provided for @poseSide.
  ///
  /// In en, this message translates to:
  /// **'Side'**
  String get poseSide;

  /// No description provided for @poseBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get poseBack;

  /// No description provided for @photoEvery.
  ///
  /// In en, this message translates to:
  /// **'REMIND ME'**
  String get photoEvery;

  /// No description provided for @photoEveryDays.
  ///
  /// In en, this message translates to:
  /// **'Every {n} days'**
  String photoEveryDays(int n);

  /// No description provided for @photoEveryOff.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get photoEveryOff;

  /// No description provided for @timelineEvery.
  ///
  /// In en, this message translates to:
  /// **'GROUP EVERY'**
  String get timelineEvery;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @photoNextIn.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Next photo tomorrow} other{Next photo in {n} days}}'**
  String photoNextIn(int n);

  /// No description provided for @photoDueNow.
  ///
  /// In en, this message translates to:
  /// **'Photo due: grab it today'**
  String get photoDueNow;

  /// No description provided for @addTodayPhotos.
  ///
  /// In en, this message translates to:
  /// **'ADD TODAY\'S PHOTOS'**
  String get addTodayPhotos;

  /// No description provided for @posePhoto.
  ///
  /// In en, this message translates to:
  /// **'{pose} photo'**
  String posePhoto(String pose);

  /// No description provided for @compare.
  ///
  /// In en, this message translates to:
  /// **'COMPARE'**
  String get compare;

  /// No description provided for @compareNeedTwo.
  ///
  /// In en, this message translates to:
  /// **'Your next photo will show the before and after here.'**
  String get compareNeedTwo;

  /// No description provided for @dayNumber.
  ///
  /// In en, this message translates to:
  /// **'Day {n}'**
  String dayNumber(int n);

  /// No description provided for @daysApart.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Same day} one{1 day apart} other{{n} days apart}}'**
  String daysApart(int n);

  /// No description provided for @deleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this day'**
  String get deleteEntryTitle;

  /// No description provided for @deleteDayBody.
  ///
  /// In en, this message translates to:
  /// **'Its photos go with it, for good.'**
  String get deleteDayBody;

  /// No description provided for @timelinePhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get timelinePhotos;

  /// No description provided for @timelineBody.
  ///
  /// In en, this message translates to:
  /// **'Muscle map'**
  String get timelineBody;

  /// No description provided for @timelineBodyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a session and your muscle map starts filling in here, no photos needed.'**
  String get timelineBodyEmpty;

  /// No description provided for @timelineBodyHint.
  ///
  /// In en, this message translates to:
  /// **'Built from your own sets, nothing to upload.'**
  String get timelineBodyHint;

  /// No description provided for @timelineWindow.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String timelineWindow(String from, String to);

  /// No description provided for @sessionCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No sessions} one{1 session} other{{n} sessions}}'**
  String sessionCount(int n);

  /// No description provided for @notifPhotoChannel.
  ///
  /// In en, this message translates to:
  /// **'Progress photos'**
  String get notifPhotoChannel;

  /// No description provided for @notifPhotoChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A nudge when your next progress photo is due.'**
  String get notifPhotoChannelWhy;

  /// No description provided for @notifPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Time for your progress photo'**
  String get notifPhotoTitle;

  /// No description provided for @notifPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'{n} days since the last one. Same pose, same light.'**
  String notifPhotoBody(int n);

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'SHARE'**
  String get share;

  /// No description provided for @sharePick.
  ///
  /// In en, this message translates to:
  /// **'What do you want to show?'**
  String get sharePick;

  /// No description provided for @shareStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak and consistency'**
  String get shareStreak;

  /// No description provided for @shareBody.
  ///
  /// In en, this message translates to:
  /// **'Muscles worked'**
  String get shareBody;

  /// No description provided for @shareCompare.
  ///
  /// In en, this message translates to:
  /// **'Before and after'**
  String get shareCompare;

  /// No description provided for @shareHint.
  ///
  /// In en, this message translates to:
  /// **'The card is built on your phone. Nothing leaves until you pick where it goes.'**
  String get shareHint;

  /// No description provided for @shareFailed.
  ///
  /// In en, this message translates to:
  /// **'The card could not be built'**
  String get shareFailed;

  /// No description provided for @shareWeekOf.
  ///
  /// In en, this message translates to:
  /// **'LAST 7 DAYS'**
  String get shareWeekOf;

  /// No description provided for @shareStreakLabel.
  ///
  /// In en, this message translates to:
  /// **'DAY STREAK'**
  String get shareStreakLabel;

  /// No description provided for @shareSessionsLabel.
  ///
  /// In en, this message translates to:
  /// **'SESSIONS'**
  String get shareSessionsLabel;

  /// No description provided for @shareVolumeLabel.
  ///
  /// In en, this message translates to:
  /// **'VOLUME'**
  String get shareVolumeLabel;

  /// No description provided for @restForExercise.
  ///
  /// In en, this message translates to:
  /// **'REST FOR THIS EXERCISE'**
  String get restForExercise;

  /// No description provided for @restUsingDefault.
  ///
  /// In en, this message translates to:
  /// **'Using your default'**
  String get restUsingDefault;

  /// No description provided for @restCustom.
  ///
  /// In en, this message translates to:
  /// **'Only for this one'**
  String get restCustom;

  /// No description provided for @setType.
  ///
  /// In en, this message translates to:
  /// **'SET TYPE'**
  String get setType;

  /// No description provided for @setTypeNormal.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get setTypeNormal;

  /// No description provided for @setTypeWarmup.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get setTypeWarmup;

  /// No description provided for @setTypeDrop.
  ///
  /// In en, this message translates to:
  /// **'Drop set'**
  String get setTypeDrop;

  /// No description provided for @setTypeFailure.
  ///
  /// In en, this message translates to:
  /// **'To failure'**
  String get setTypeFailure;

  /// No description provided for @addWarmup.
  ///
  /// In en, this message translates to:
  /// **'WARM-UP'**
  String get addWarmup;

  /// No description provided for @platesPerSide.
  ///
  /// In en, this message translates to:
  /// **'Per side: {plates}'**
  String platesPerSide(String plates);

  /// No description provided for @howTo.
  ///
  /// In en, this message translates to:
  /// **'HOW TO'**
  String get howTo;

  /// No description provided for @similar.
  ///
  /// In en, this message translates to:
  /// **'SIMILAR'**
  String get similar;

  /// No description provided for @primaryLabel.
  ///
  /// In en, this message translates to:
  /// **'PRIMARY'**
  String get primaryLabel;

  /// No description provided for @secondaryLabel.
  ///
  /// In en, this message translates to:
  /// **'SECONDARY'**
  String get secondaryLabel;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @setCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} set} other{{n} sets}}'**
  String setCount(int n);

  /// No description provided for @volumeSuffix.
  ///
  /// In en, this message translates to:
  /// **'{v} volume'**
  String volumeSuffix(String v);

  /// No description provided for @weeklyPlan.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY PLAN'**
  String get weeklyPlan;

  /// No description provided for @yourRoutines.
  ///
  /// In en, this message translates to:
  /// **'YOUR ROUTINES'**
  String get yourRoutines;

  /// No description provided for @noRoutines.
  ///
  /// In en, this message translates to:
  /// **'No routines yet. Create one and add your exercises.'**
  String get noRoutines;

  /// No description provided for @newRoutine.
  ///
  /// In en, this message translates to:
  /// **'NEW ROUTINE'**
  String get newRoutine;

  /// No description provided for @routineName.
  ///
  /// In en, this message translates to:
  /// **'Routine name'**
  String get routineName;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULE'**
  String get schedule;

  /// No description provided for @addFromList.
  ///
  /// In en, this message translates to:
  /// **'Add exercises from the list below.'**
  String get addFromList;

  /// No description provided for @addExercises.
  ///
  /// In en, this message translates to:
  /// **'Add exercises'**
  String get addExercises;

  /// No description provided for @deleteRoutine.
  ///
  /// In en, this message translates to:
  /// **'Delete this routine?'**
  String get deleteRoutine;

  /// No description provided for @exercisesWithCount.
  ///
  /// In en, this message translates to:
  /// **'EXERCISES · {n}'**
  String exercisesWithCount(int n);

  /// No description provided for @setDay.
  ///
  /// In en, this message translates to:
  /// **'SET {day}'**
  String setDay(String day);

  /// No description provided for @newRoutineName.
  ///
  /// In en, this message translates to:
  /// **'New routine'**
  String get newRoutineName;

  /// No description provided for @dragToReorder.
  ///
  /// In en, this message translates to:
  /// **'Drag the dotted handle to reorder, this is the order you train in.'**
  String get dragToReorder;

  /// No description provided for @reorderHandle.
  ///
  /// In en, this message translates to:
  /// **'Reorder {name}'**
  String reorderHandle(String name);

  /// No description provided for @removeFromRoutine.
  ///
  /// In en, this message translates to:
  /// **'Remove from routine'**
  String get removeFromRoutine;

  /// No description provided for @dropExercise.
  ///
  /// In en, this message translates to:
  /// **'Drop this exercise?'**
  String get dropExercise;

  /// No description provided for @dropExerciseBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" leaves this workout. Nothing logged is lost.'**
  String dropExerciseBody(String name);

  /// No description provided for @drop.
  ///
  /// In en, this message translates to:
  /// **'Drop'**
  String get drop;

  /// No description provided for @resetData.
  ///
  /// In en, this message translates to:
  /// **'Delete all my data'**
  String get resetData;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete everything?'**
  String get resetTitle;

  /// No description provided for @resetBody.
  ///
  /// In en, this message translates to:
  /// **'Sessions, records, routines, notes and profile. This cannot be undone: export a backup first if you might want it.'**
  String get resetBody;

  /// No description provided for @resetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get resetConfirm;

  /// No description provided for @resetDone.
  ///
  /// In en, this message translates to:
  /// **'All data deleted'**
  String get resetDone;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT'**
  String get support;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'Report a bug'**
  String get reportBug;

  /// No description provided for @requestFeature.
  ///
  /// In en, this message translates to:
  /// **'Request a feature'**
  String get requestFeature;

  /// No description provided for @starOnGithub.
  ///
  /// In en, this message translates to:
  /// **'Star on GitHub'**
  String get starOnGithub;

  /// No description provided for @buyCoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy me a coffee'**
  String get buyCoffee;

  /// No description provided for @cantOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link'**
  String get cantOpenLink;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @amoledTheme.
  ///
  /// In en, this message translates to:
  /// **'AMOLED black'**
  String get amoledTheme;

  /// No description provided for @editDuration.
  ///
  /// In en, this message translates to:
  /// **'Workout length'**
  String get editDuration;

  /// No description provided for @sessionName.
  ///
  /// In en, this message translates to:
  /// **'Workout name'**
  String get sessionName;

  /// No description provided for @nameWorkout.
  ///
  /// In en, this message translates to:
  /// **'Name it'**
  String get nameWorkout;

  /// No description provided for @sessionNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Legs, Push, Full body'**
  String get sessionNameHint;

  /// No description provided for @secondaryPickHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the other muscles this exercise works.'**
  String get secondaryPickHint;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @unitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get unitsLabel;

  /// No description provided for @restTimer.
  ///
  /// In en, this message translates to:
  /// **'Rest timer'**
  String get restTimer;

  /// No description provided for @alarmBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off'**
  String get alarmBlockedTitle;

  /// No description provided for @alarmBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'The rest alarm won\'t go off with the screen locked'**
  String get alarmBlockedBody;

  /// No description provided for @alarmBlockedAction.
  ///
  /// In en, this message translates to:
  /// **'TURN ON'**
  String get alarmBlockedAction;

  /// No description provided for @alarmSound.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound'**
  String get alarmSound;

  /// No description provided for @alarmDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get alarmDefaultName;

  /// No description provided for @alarmSoundHint.
  ///
  /// In en, this message translates to:
  /// **'Use your own, up to 15 seconds'**
  String get alarmSoundHint;

  /// No description provided for @alarmChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a sound…'**
  String get alarmChoose;

  /// No description provided for @alarmPreview.
  ///
  /// In en, this message translates to:
  /// **'Play current sound'**
  String get alarmPreview;

  /// No description provided for @alarmReset.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get alarmReset;

  /// No description provided for @alarmTooLong.
  ///
  /// In en, this message translates to:
  /// **'That sound is longer than 15 seconds'**
  String get alarmTooLong;

  /// No description provided for @alarmInvalid.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that audio file'**
  String get alarmInvalid;

  /// No description provided for @alarmChanged.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound set to \"{name}\"'**
  String alarmChanged(String name);

  /// No description provided for @alarmChangedDefault.
  ///
  /// In en, this message translates to:
  /// **'Back to the default sound'**
  String get alarmChangedDefault;

  /// No description provided for @addActivityWidget.
  ///
  /// In en, this message translates to:
  /// **'Add activity widget'**
  String get addActivityWidget;

  /// No description provided for @addStatsWidget.
  ///
  /// In en, this message translates to:
  /// **'Add stats widget'**
  String get addStatsWidget;

  /// No description provided for @pinUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Add it from your launcher\'s widget menu'**
  String get pinUnsupported;

  /// No description provided for @background.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get background;

  /// No description provided for @bgNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get bgNone;

  /// No description provided for @bgDots.
  ///
  /// In en, this message translates to:
  /// **'Dots'**
  String get bgDots;

  /// No description provided for @bgGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get bgGrid;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export workouts (CSV)'**
  String get exportCsv;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export backup (ZIP)'**
  String get exportBackup;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get importBackup;

  /// No description provided for @importHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a .zip (or older .json) backup exported from GymMane. This replaces your current data, media included.'**
  String get importHint;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import;

  /// No description provided for @chooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get chooseFile;

  /// No description provided for @importFromApp.
  ///
  /// In en, this message translates to:
  /// **'Import from another app'**
  String get importFromApp;

  /// No description provided for @importUnknownFormat.
  ///
  /// In en, this message translates to:
  /// **'That file needs date, exercise, reps and weight columns'**
  String get importUnknownFormat;

  /// No description provided for @importZipNoWeights.
  ///
  /// In en, this message translates to:
  /// **'That zip has no weight file in it'**
  String get importZipNoWeights;

  /// No description provided for @importWeights.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Imported {n} weigh-in} other{Imported {n} weigh-ins}}'**
  String importWeights(int n);

  /// No description provided for @importReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that file'**
  String get importReadFailed;

  /// No description provided for @importUnitTitle.
  ///
  /// In en, this message translates to:
  /// **'Which unit is that file in?'**
  String get importUnitTitle;

  /// No description provided for @importUnitBody.
  ///
  /// In en, this message translates to:
  /// **'This export doesn\'t say which unit the weights are in.'**
  String get importUnitBody;

  /// No description provided for @importNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing new to import'**
  String get importNothing;

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Imported {n} session} other{Imported {n} sessions}}'**
  String importDone(int n);

  /// No description provided for @aboutGymmane.
  ///
  /// In en, this message translates to:
  /// **'About GymMane'**
  String get aboutGymmane;

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'YOUR PROFILE'**
  String get yourProfile;

  /// No description provided for @autofills.
  ///
  /// In en, this message translates to:
  /// **'Autofills the calculators'**
  String get autofills;

  /// No description provided for @onbUnitsWhy.
  ///
  /// In en, this message translates to:
  /// **'For weights, measurements and distances. You can change it anytime in Settings.'**
  String get onbUnitsWhy;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'NAME'**
  String get nameLabel;

  /// No description provided for @sexLabel.
  ///
  /// In en, this message translates to:
  /// **'SEX'**
  String get sexLabel;

  /// No description provided for @macroProtein.
  ///
  /// In en, this message translates to:
  /// **'PROTEIN'**
  String get macroProtein;

  /// No description provided for @macroCarbs.
  ///
  /// In en, this message translates to:
  /// **'CARBS'**
  String get macroCarbs;

  /// No description provided for @macroFat.
  ///
  /// In en, this message translates to:
  /// **'FAT'**
  String get macroFat;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'AGE'**
  String get ageLabel;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get birthDate;

  /// No description provided for @heightLabel.
  ///
  /// In en, this message translates to:
  /// **'HEIGHT'**
  String get heightLabel;

  /// No description provided for @weightLabel.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT'**
  String get weightLabel;

  /// No description provided for @weeklyGoal.
  ///
  /// In en, this message translates to:
  /// **'WEEKLY GOAL'**
  String get weeklyGoal;

  /// No description provided for @activityLabel.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY'**
  String get activityLabel;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get addPhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takePhoto;

  /// No description provided for @chooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseGallery;

  /// No description provided for @backupImported.
  ///
  /// In en, this message translates to:
  /// **'Backup imported'**
  String get backupImported;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read that backup'**
  String get backupFailed;

  /// No description provided for @nothingToExport.
  ///
  /// In en, this message translates to:
  /// **'Nothing to export yet: log a session first'**
  String get nothingToExport;

  /// No description provided for @calculatorsCount.
  ///
  /// In en, this message translates to:
  /// **'{n} calculators for your training'**
  String calculatorsCount(int n);

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'RESULT'**
  String get result;

  /// No description provided for @weightLifted.
  ///
  /// In en, this message translates to:
  /// **'WEIGHT LIFTED'**
  String get weightLifted;

  /// No description provided for @repsPerformed.
  ///
  /// In en, this message translates to:
  /// **'REPS PERFORMED'**
  String get repsPerformed;

  /// No description provided for @neck.
  ///
  /// In en, this message translates to:
  /// **'NECK'**
  String get neck;

  /// No description provided for @waist.
  ///
  /// In en, this message translates to:
  /// **'WAIST'**
  String get waist;

  /// No description provided for @hip.
  ///
  /// In en, this message translates to:
  /// **'HIP (for women)'**
  String get hip;

  /// No description provided for @targetWeight.
  ///
  /// In en, this message translates to:
  /// **'TARGET WEIGHT'**
  String get targetWeight;

  /// No description provided for @workingWeight.
  ///
  /// In en, this message translates to:
  /// **'WORKING WEIGHT'**
  String get workingWeight;

  /// No description provided for @activityLevel.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY LEVEL'**
  String get activityLevel;

  /// No description provided for @barWeight.
  ///
  /// In en, this message translates to:
  /// **'BAR WEIGHT'**
  String get barWeight;

  /// No description provided for @perSide.
  ///
  /// In en, this message translates to:
  /// **'PER SIDE'**
  String get perSide;

  /// No description provided for @justTheBar.
  ///
  /// In en, this message translates to:
  /// **'Just the bar.'**
  String get justTheBar;

  /// No description provided for @perSideCount.
  ///
  /// In en, this message translates to:
  /// **'× {n} per side'**
  String perSideCount(int n);

  /// No description provided for @toolNameRm.
  ///
  /// In en, this message translates to:
  /// **'1RM'**
  String get toolNameRm;

  /// No description provided for @toolNameBmi.
  ///
  /// In en, this message translates to:
  /// **'BMI'**
  String get toolNameBmi;

  /// No description provided for @toolNameCal.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get toolNameCal;

  /// No description provided for @toolNameBf.
  ///
  /// In en, this message translates to:
  /// **'Body Fat'**
  String get toolNameBf;

  /// No description provided for @toolNamePlate.
  ///
  /// In en, this message translates to:
  /// **'Plates'**
  String get toolNamePlate;

  /// No description provided for @toolNameWarmup.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get toolNameWarmup;

  /// No description provided for @toolTitleRm.
  ///
  /// In en, this message translates to:
  /// **'1RM Calculator'**
  String get toolTitleRm;

  /// No description provided for @toolTitleBmi.
  ///
  /// In en, this message translates to:
  /// **'BMI Calculator'**
  String get toolTitleBmi;

  /// No description provided for @toolTitleCal.
  ///
  /// In en, this message translates to:
  /// **'Calories & Macros'**
  String get toolTitleCal;

  /// No description provided for @toolTitleBf.
  ///
  /// In en, this message translates to:
  /// **'Body Fat %'**
  String get toolTitleBf;

  /// No description provided for @toolTitlePlate.
  ///
  /// In en, this message translates to:
  /// **'Plate Calculator'**
  String get toolTitlePlate;

  /// No description provided for @toolTitleWarmup.
  ///
  /// In en, this message translates to:
  /// **'Warm-up Sets'**
  String get toolTitleWarmup;

  /// No description provided for @toolHintRm.
  ///
  /// In en, this message translates to:
  /// **'Estimated 1-rep max (Epley formula)'**
  String get toolHintRm;

  /// No description provided for @toolHintCal.
  ///
  /// In en, this message translates to:
  /// **'Estimated daily maintenance'**
  String get toolHintCal;

  /// No description provided for @toolHintBf.
  ///
  /// In en, this message translates to:
  /// **'US Navy method estimate'**
  String get toolHintBf;

  /// No description provided for @toolHintPlate.
  ///
  /// In en, this message translates to:
  /// **'Total barbell weight'**
  String get toolHintPlate;

  /// No description provided for @toolHintWarmup.
  ///
  /// In en, this message translates to:
  /// **'Working weight target'**
  String get toolHintWarmup;

  /// No description provided for @toolDescRm.
  ///
  /// In en, this message translates to:
  /// **'Estimated one-rep max'**
  String get toolDescRm;

  /// No description provided for @toolDescBmi.
  ///
  /// In en, this message translates to:
  /// **'Body mass index'**
  String get toolDescBmi;

  /// No description provided for @toolDescCal.
  ///
  /// In en, this message translates to:
  /// **'Calories & macros'**
  String get toolDescCal;

  /// No description provided for @toolDescBf.
  ///
  /// In en, this message translates to:
  /// **'Body fat percentage'**
  String get toolDescBf;

  /// No description provided for @toolDescPlate.
  ///
  /// In en, this message translates to:
  /// **'Barbell plate calculator'**
  String get toolDescPlate;

  /// No description provided for @toolDescWarmup.
  ///
  /// In en, this message translates to:
  /// **'Ramp-up sets'**
  String get toolDescWarmup;

  /// No description provided for @bmiUnderweight.
  ///
  /// In en, this message translates to:
  /// **'Underweight'**
  String get bmiUnderweight;

  /// No description provided for @bmiNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get bmiNormal;

  /// No description provided for @bmiOverweight.
  ///
  /// In en, this message translates to:
  /// **'Overweight'**
  String get bmiOverweight;

  /// No description provided for @bmiObese.
  ///
  /// In en, this message translates to:
  /// **'Obese'**
  String get bmiObese;

  /// No description provided for @actSedentary.
  ///
  /// In en, this message translates to:
  /// **'Sedentary'**
  String get actSedentary;

  /// No description provided for @actLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get actLight;

  /// No description provided for @actActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get actActive;

  /// No description provided for @actModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get actModerate;

  /// No description provided for @actSedentaryHint.
  ///
  /// In en, this message translates to:
  /// **'Desk job and little or no training'**
  String get actSedentaryHint;

  /// No description provided for @actLightHint.
  ///
  /// In en, this message translates to:
  /// **'You train 1 or 2 days a week'**
  String get actLightHint;

  /// No description provided for @actModerateHint.
  ///
  /// In en, this message translates to:
  /// **'You train 3 to 5 days a week'**
  String get actModerateHint;

  /// No description provided for @actActiveHint.
  ///
  /// In en, this message translates to:
  /// **'You train 6 or 7 days a week or have a physical job'**
  String get actActiveHint;

  /// No description provided for @activityFromWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Your workouts say: {level}'**
  String activityFromWorkouts(String level);

  /// No description provided for @activityUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get activityUse;

  /// No description provided for @muscleChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get muscleChest;

  /// No description provided for @muscleBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get muscleBack;

  /// No description provided for @muscleLowerBack.
  ///
  /// In en, this message translates to:
  /// **'Lower back'**
  String get muscleLowerBack;

  /// No description provided for @muscleShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get muscleShoulders;

  /// No description provided for @muscleBiceps.
  ///
  /// In en, this message translates to:
  /// **'Biceps'**
  String get muscleBiceps;

  /// No description provided for @muscleTriceps.
  ///
  /// In en, this message translates to:
  /// **'Triceps'**
  String get muscleTriceps;

  /// No description provided for @muscleForearm.
  ///
  /// In en, this message translates to:
  /// **'Forearm'**
  String get muscleForearm;

  /// No description provided for @muscleTrapezius.
  ///
  /// In en, this message translates to:
  /// **'Trapezius'**
  String get muscleTrapezius;

  /// No description provided for @muscleAbdomen.
  ///
  /// In en, this message translates to:
  /// **'Abdomen'**
  String get muscleAbdomen;

  /// No description provided for @muscleObliques.
  ///
  /// In en, this message translates to:
  /// **'Obliques'**
  String get muscleObliques;

  /// No description provided for @muscleQuads.
  ///
  /// In en, this message translates to:
  /// **'Quads'**
  String get muscleQuads;

  /// No description provided for @muscleHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Hamstrings'**
  String get muscleHamstrings;

  /// No description provided for @muscleGlutes.
  ///
  /// In en, this message translates to:
  /// **'Glutes'**
  String get muscleGlutes;

  /// No description provided for @muscleCalves.
  ///
  /// In en, this message translates to:
  /// **'Calves'**
  String get muscleCalves;

  /// No description provided for @mgChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get mgChest;

  /// No description provided for @mgBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get mgBack;

  /// No description provided for @mgLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get mgLegs;

  /// No description provided for @mgShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders'**
  String get mgShoulders;

  /// No description provided for @mgArms.
  ///
  /// In en, this message translates to:
  /// **'Arms'**
  String get mgArms;

  /// No description provided for @mgCore.
  ///
  /// In en, this message translates to:
  /// **'Core'**
  String get mgCore;

  /// No description provided for @equipBarbell.
  ///
  /// In en, this message translates to:
  /// **'Barbell'**
  String get equipBarbell;

  /// No description provided for @equipDumbbell.
  ///
  /// In en, this message translates to:
  /// **'Dumbbell'**
  String get equipDumbbell;

  /// No description provided for @equipCable.
  ///
  /// In en, this message translates to:
  /// **'Cable'**
  String get equipCable;

  /// No description provided for @equipMachine.
  ///
  /// In en, this message translates to:
  /// **'Machine'**
  String get equipMachine;

  /// No description provided for @equipBodyweight.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get equipBodyweight;

  /// No description provided for @equipWeighted.
  ///
  /// In en, this message translates to:
  /// **'Weighted'**
  String get equipWeighted;

  /// No description provided for @equipBand.
  ///
  /// In en, this message translates to:
  /// **'Band'**
  String get equipBand;

  /// No description provided for @equipKettlebell.
  ///
  /// In en, this message translates to:
  /// **'Kettlebell'**
  String get equipKettlebell;

  /// No description provided for @equipRings.
  ///
  /// In en, this message translates to:
  /// **'Rings'**
  String get equipRings;

  /// No description provided for @equipOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get equipOther;

  /// No description provided for @diffBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get diffBeginner;

  /// No description provided for @diffAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get diffAdvanced;

  /// No description provided for @diffIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get diffIntermediate;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'ABOUT'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {v}'**
  String version(String v);

  /// No description provided for @freeForever.
  ///
  /// In en, this message translates to:
  /// **'Free forever'**
  String get freeForever;

  /// No description provided for @freeForeverWhy.
  ///
  /// In en, this message translates to:
  /// **'No subscription, no ads, nothing locked behind a paywall.'**
  String get freeForeverWhy;

  /// No description provided for @fullyOffline.
  ///
  /// In en, this message translates to:
  /// **'Fully offline'**
  String get fullyOffline;

  /// No description provided for @fullyOfflineWhy.
  ///
  /// In en, this message translates to:
  /// **'No account, no servers. Your training never leaves this phone.'**
  String get fullyOfflineWhy;

  /// No description provided for @yoursToTake.
  ///
  /// In en, this message translates to:
  /// **'Your data is yours'**
  String get yoursToTake;

  /// No description provided for @yoursToTakeWhy.
  ///
  /// In en, this message translates to:
  /// **'Export it to CSV whenever you like, and delete it all in one tap.'**
  String get yoursToTakeWhy;

  /// No description provided for @whatsInside.
  ///
  /// In en, this message translates to:
  /// **'WHAT\'S INSIDE'**
  String get whatsInside;

  /// No description provided for @exercisesInside.
  ///
  /// In en, this message translates to:
  /// **'{n} exercises'**
  String exercisesInside(int n);

  /// No description provided for @exercisesInsideWhy.
  ///
  /// In en, this message translates to:
  /// **'Every one with an animation and step-by-step instructions.'**
  String get exercisesInsideWhy;

  /// No description provided for @calculatorsInside.
  ///
  /// In en, this message translates to:
  /// **'12 calculators'**
  String get calculatorsInside;

  /// No description provided for @calculatorsInsideWhy.
  ///
  /// In en, this message translates to:
  /// **'1RM, plates, BMI, calories, body fat, FFMI, warm-up, RPE load, and DOTS and Wilks strength scores, all with published formulas.'**
  String get calculatorsInsideWhy;

  /// No description provided for @mathInside.
  ///
  /// In en, this message translates to:
  /// **'Honest maths'**
  String get mathInside;

  /// No description provided for @mathInsideWhy.
  ///
  /// In en, this message translates to:
  /// **'Volume, records and streaks come from your own sets. Nothing here is decoration.'**
  String get mathInsideWhy;

  /// No description provided for @aboutToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Calculators'**
  String get aboutToolsTitle;

  /// No description provided for @aboutToolsWhy.
  ///
  /// In en, this message translates to:
  /// **'1RM, plates, calories and more, each with its formula.'**
  String get aboutToolsWhy;

  /// No description provided for @aboutContact.
  ///
  /// In en, this message translates to:
  /// **'Contact and support'**
  String get aboutContact;

  /// No description provided for @writeToMe.
  ///
  /// In en, this message translates to:
  /// **'Write to me'**
  String get writeToMe;

  /// No description provided for @streakCaps.
  ///
  /// In en, this message translates to:
  /// **'STREAK'**
  String get streakCaps;

  /// No description provided for @daysUnit.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{day} other{days}}'**
  String daysUnit(int n);

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'RESET'**
  String get reset;

  /// No description provided for @welcomeKicker.
  ///
  /// In en, this message translates to:
  /// **'WELCOME TO'**
  String get welcomeKicker;

  /// No description provided for @welcomeBlurb.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on your phone. No account, no internet, nothing to pay.'**
  String get welcomeBlurb;

  /// No description provided for @welcomeStart.
  ///
  /// In en, this message translates to:
  /// **'GET STARTED'**
  String get welcomeStart;

  /// No description provided for @onbStep.
  ///
  /// In en, this message translates to:
  /// **'STEP {i} OF {n}'**
  String onbStep(int i, int n);

  /// No description provided for @onbNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onbNameTitle;

  /// No description provided for @onbNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onbNameHint;

  /// No description provided for @onbPhotoAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a photo'**
  String get onbPhotoAdd;

  /// No description provided for @onbPhotoChange.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get onbPhotoChange;

  /// No description provided for @onbPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Put a face to your profile'**
  String get onbPhotoTitle;

  /// No description provided for @onbPhotoWhy.
  ///
  /// In en, this message translates to:
  /// **'Optional. It stays on your phone and you can change it any time from your profile.'**
  String get onbPhotoWhy;

  /// No description provided for @onbPhotoLater.
  ///
  /// In en, this message translates to:
  /// **'LATER'**
  String get onbPhotoLater;

  /// No description provided for @onbNameWhy.
  ///
  /// In en, this message translates to:
  /// **'Only used to greet you. It never leaves the phone.'**
  String get onbNameWhy;

  /// No description provided for @onbBodyTitle.
  ///
  /// In en, this message translates to:
  /// **'A few numbers'**
  String get onbBodyTitle;

  /// No description provided for @onbBodyWhy.
  ///
  /// In en, this message translates to:
  /// **'They feed the calculators. You can change them any time in Settings.'**
  String get onbBodyWhy;

  /// No description provided for @onbGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'How often do you train?'**
  String get onbGoalTitle;

  /// No description provided for @onbGoalWhy.
  ///
  /// In en, this message translates to:
  /// **'Sets your weekly goal ring. Be honest, not ambitious.'**
  String get onbGoalWhy;

  /// No description provided for @perWeek.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} session a week} other{{n} sessions a week}}'**
  String perWeek(int n);

  /// No description provided for @onbUnitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Kilos or pounds?'**
  String get onbUnitsTitle;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get next;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'BACK'**
  String get back;

  /// No description provided for @skip2.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip2;

  /// No description provided for @madeWithLoveBy.
  ///
  /// In en, this message translates to:
  /// **'MADE WITH LOVE BY'**
  String get madeWithLoveBy;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'SOURCE CODE'**
  String get sourceCode;

  /// No description provided for @suggested.
  ///
  /// In en, this message translates to:
  /// **'SUGGESTED'**
  String get suggested;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'RESULTS'**
  String get results;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No exercise matches that search.'**
  String get noMatches;

  /// No description provided for @tapToEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap the pencil to fix an entry, or the bin to remove it.'**
  String get tapToEdit;

  /// No description provided for @editEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editEntry;

  /// No description provided for @editEntryHint.
  ///
  /// In en, this message translates to:
  /// **'Fix the reps or the weight of any set.'**
  String get editEntryHint;

  /// No description provided for @removeSet.
  ///
  /// In en, this message translates to:
  /// **'Remove set'**
  String get removeSet;

  /// No description provided for @continueWorkout.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get continueWorkout;

  /// No description provided for @continueWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'The workout goes back to being in progress, with its sets already ticked. Finishing it again saves it on its original day.'**
  String get continueWorkoutBody;

  /// No description provided for @addBodyWidget.
  ///
  /// In en, this message translates to:
  /// **'Add muscle map widget'**
  String get addBodyWidget;

  /// No description provided for @repsOnly.
  ///
  /// In en, this message translates to:
  /// **'Reps only'**
  String get repsOnly;

  /// No description provided for @repsOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Log this exercise without weight.'**
  String get repsOnlyHint;

  /// No description provided for @eachSide.
  ///
  /// In en, this message translates to:
  /// **'Each side'**
  String get eachSide;

  /// No description provided for @eachSideHint.
  ///
  /// In en, this message translates to:
  /// **'The timer runs once per side and the rest starts after both.'**
  String get eachSideHint;

  /// No description provided for @useDefaultArt.
  ///
  /// In en, this message translates to:
  /// **'Back to the default art'**
  String get useDefaultArt;

  /// No description provided for @daysShort.
  ///
  /// In en, this message translates to:
  /// **'{n}d'**
  String daysShort(int n);

  /// No description provided for @focusCard.
  ///
  /// In en, this message translates to:
  /// **'Today’s focus'**
  String get focusCard;

  /// No description provided for @autoAdvance.
  ///
  /// In en, this message translates to:
  /// **'Move on automatically'**
  String get autoAdvance;

  /// No description provided for @keepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on while training'**
  String get keepScreenOn;

  /// No description provided for @hrStrapSetting.
  ///
  /// In en, this message translates to:
  /// **'Heart rate monitor'**
  String get hrStrapSetting;

  /// No description provided for @hrStrapHint.
  ///
  /// In en, this message translates to:
  /// **'A strap or watch that broadcasts your heart rate over Bluetooth'**
  String get hrStrapHint;

  /// No description provided for @hrStrapConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get hrStrapConnect;

  /// No description provided for @hrStrapForgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Forget this monitor?'**
  String get hrStrapForgetTitle;

  /// No description provided for @hrStrapForgetBody.
  ///
  /// In en, this message translates to:
  /// **'GymMane will stop reading its heart rate during workouts.'**
  String get hrStrapForgetBody;

  /// No description provided for @hrStrapForget.
  ///
  /// In en, this message translates to:
  /// **'Forget'**
  String get hrStrapForget;

  /// No description provided for @lockWorkout.
  ///
  /// In en, this message translates to:
  /// **'Lock the screen'**
  String get lockWorkout;

  /// No description provided for @unlockWorkout.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlockWorkout;

  /// No description provided for @holdToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Hold to unlock'**
  String get holdToUnlock;

  /// No description provided for @liveChannel.
  ///
  /// In en, this message translates to:
  /// **'Ongoing workout'**
  String get liveChannel;

  /// No description provided for @liveChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Shows the current exercise, set and rest timer while you train'**
  String get liveChannelWhy;

  /// No description provided for @liveSet.
  ///
  /// In en, this message translates to:
  /// **'Set {n} of {total}'**
  String liveSet(int n, int total);

  /// No description provided for @liveResting.
  ///
  /// In en, this message translates to:
  /// **'Resting'**
  String get liveResting;

  /// No description provided for @liveAllDone.
  ///
  /// In en, this message translates to:
  /// **'All sets done'**
  String get liveAllDone;

  /// No description provided for @autoAdvanceHint.
  ///
  /// In en, this message translates to:
  /// **'Moves on after the last set'**
  String get autoAdvanceHint;

  /// No description provided for @placePlates.
  ///
  /// In en, this message translates to:
  /// **'Plates and bar'**
  String get placePlates;

  /// No description provided for @platesAll.
  ///
  /// In en, this message translates to:
  /// **'Everything available'**
  String get platesAll;

  /// No description provided for @platesOwned.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} size} other{{n} sizes}}'**
  String platesOwned(int n);

  /// No description provided for @platePairs.
  ///
  /// In en, this message translates to:
  /// **'PAIRS'**
  String get platePairs;

  /// No description provided for @plateAchievable.
  ///
  /// In en, this message translates to:
  /// **'Closest you can load: {w}'**
  String plateAchievable(String w);

  /// No description provided for @autoWarmup.
  ///
  /// In en, this message translates to:
  /// **'Start with warm-up sets'**
  String get autoWarmup;

  /// No description provided for @autoWarmupHint.
  ///
  /// In en, this message translates to:
  /// **'Adds the ramp-up sets when the workout opens.'**
  String get autoWarmupHint;

  /// No description provided for @trainReminder.
  ///
  /// In en, this message translates to:
  /// **'Training reminder'**
  String get trainReminder;

  /// No description provided for @trainReminderHint.
  ///
  /// In en, this message translates to:
  /// **'A nudge at this time, only on the days your routine is planned.'**
  String get trainReminderHint;

  /// No description provided for @reminderExactTime.
  ///
  /// In en, this message translates to:
  /// **'Exact time'**
  String get reminderExactTime;

  /// No description provided for @toastSoundSetting.
  ///
  /// In en, this message translates to:
  /// **'Notice sound'**
  String get toastSoundSetting;

  /// No description provided for @toastSoundHint.
  ///
  /// In en, this message translates to:
  /// **'A soft chime with each notice'**
  String get toastSoundHint;

  /// No description provided for @notifTrainChannel.
  ///
  /// In en, this message translates to:
  /// **'Training reminder'**
  String get notifTrainChannel;

  /// No description provided for @notifTrainChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A nudge to train on the days you planned.'**
  String get notifTrainChannelWhy;

  /// No description provided for @notifTrainTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to train'**
  String get notifTrainTitle;

  /// No description provided for @notifTrainBody.
  ///
  /// In en, this message translates to:
  /// **'Your routine is waiting.'**
  String get notifTrainBody;

  /// No description provided for @planIntro.
  ///
  /// In en, this message translates to:
  /// **'Build me a training routine using only the exercises in this list.'**
  String get planIntro;

  /// No description provided for @planFormat.
  ///
  /// In en, this message translates to:
  /// **'Answer with JSON only, in this shape:'**
  String get planFormat;

  /// No description provided for @planNothing.
  ///
  /// In en, this message translates to:
  /// **'No exercise in that file matched your library'**
  String get planNothing;

  /// No description provided for @planFailed.
  ///
  /// In en, this message translates to:
  /// **'That file is not a routine we can read'**
  String get planFailed;

  /// No description provided for @routineGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get routineGroup;

  /// No description provided for @newGroup.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get newGroup;

  /// No description provided for @noGroup.
  ///
  /// In en, this message translates to:
  /// **'No group'**
  String get noGroup;

  /// No description provided for @groupNameHint.
  ///
  /// In en, this message translates to:
  /// **'Push / Pull / Legs, 5×5…'**
  String get groupNameHint;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @setsPlannedHint.
  ///
  /// In en, this message translates to:
  /// **'Pick how many sets you want of each one. The workout opens with them ready.'**
  String get setsPlannedHint;

  /// No description provided for @nextTime.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get nextTime;

  /// No description provided for @nextHold.
  ///
  /// In en, this message translates to:
  /// **'same weight until you hit every rep'**
  String get nextHold;

  /// No description provided for @bgPhoto.
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get bgPhoto;

  /// No description provided for @bgPhotoPick.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get bgPhotoPick;

  /// No description provided for @bgPhotoChange.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get bgPhotoChange;

  /// No description provided for @bgPhotoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get bgPhotoRemove;

  /// No description provided for @bgDim.
  ///
  /// In en, this message translates to:
  /// **'HOW DARK'**
  String get bgDim;

  /// No description provided for @dimSoft.
  ///
  /// In en, this message translates to:
  /// **'Soft'**
  String get dimSoft;

  /// No description provided for @dimMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get dimMedium;

  /// No description provided for @dimStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get dimStrong;

  /// No description provided for @bgPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'It sits behind everything, dimmed so the app stays readable.'**
  String get bgPhotoHint;

  /// No description provided for @reminderSmart.
  ///
  /// In en, this message translates to:
  /// **'Smart'**
  String get reminderSmart;

  /// No description provided for @reminderFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed time'**
  String get reminderFixed;

  /// No description provided for @reminderSmartHint.
  ///
  /// In en, this message translates to:
  /// **'It uses the days and the time you actually train, and stays quiet on a day you already trained.'**
  String get reminderSmartHint;

  /// No description provided for @reminderSmartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log a few more sessions and it will learn your days.'**
  String get reminderSmartEmpty;

  /// No description provided for @habitFocus.
  ///
  /// In en, this message translates to:
  /// **'what you usually train on {day}'**
  String habitFocus(String day);

  /// No description provided for @duplicateRoutine.
  ///
  /// In en, this message translates to:
  /// **'Duplicate routine'**
  String get duplicateRoutine;

  /// No description provided for @copySuffix.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String copySuffix(String name);

  /// No description provided for @saveAsRoutine.
  ///
  /// In en, this message translates to:
  /// **'SAVE AS A ROUTINE'**
  String get saveAsRoutine;

  /// No description provided for @savedAsRoutine.
  ///
  /// In en, this message translates to:
  /// **'Saved as a routine'**
  String get savedAsRoutine;

  /// No description provided for @templates.
  ///
  /// In en, this message translates to:
  /// **'Ready-made plans'**
  String get templates;

  /// No description provided for @templatesHint.
  ///
  /// In en, this message translates to:
  /// **'Classic programmes, built from your own library. You can change anything afterwards.'**
  String get templatesHint;

  /// No description provided for @templateAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} routine added} other{{n} routines added}}'**
  String templateAdded(int n);

  /// No description provided for @tplFullbody.
  ///
  /// In en, this message translates to:
  /// **'Three full-body days a week. The one to start with.'**
  String get tplFullbody;

  /// No description provided for @tplPpl.
  ///
  /// In en, this message translates to:
  /// **'Push, pull and legs. Three or six days a week.'**
  String get tplPpl;

  /// No description provided for @tplArnold.
  ///
  /// In en, this message translates to:
  /// **'Chest and back, shoulders and arms, legs. The classic six-day split.'**
  String get tplArnold;

  /// No description provided for @tplUpperlower.
  ///
  /// In en, this message translates to:
  /// **'Upper and lower body, four days a week.'**
  String get tplUpperlower;

  /// No description provided for @tplStronglifts.
  ///
  /// In en, this message translates to:
  /// **'Two workouts, five sets of five, alternating.'**
  String get tplStronglifts;

  /// No description provided for @tplStartingstrength.
  ///
  /// In en, this message translates to:
  /// **'Squat every session, two alternating workouts.'**
  String get tplStartingstrength;

  /// No description provided for @tplHome.
  ///
  /// In en, this message translates to:
  /// **'Nothing but a bar to hang from and the floor.'**
  String get tplHome;

  /// No description provided for @dayCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} day} other{{n} days}}'**
  String dayCount(int n);

  /// No description provided for @logRpe.
  ///
  /// In en, this message translates to:
  /// **'Log effort (RPE)'**
  String get logRpe;

  /// No description provided for @rpeHint.
  ///
  /// In en, this message translates to:
  /// **'10 is nothing left in the tank, 8 is two reps to spare.'**
  String get rpeHint;

  /// No description provided for @superset.
  ///
  /// In en, this message translates to:
  /// **'Superset'**
  String get superset;

  /// No description provided for @supersetLink.
  ///
  /// In en, this message translates to:
  /// **'Chain with the next one'**
  String get supersetLink;

  /// No description provided for @supersetUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unchain from the next one'**
  String get supersetUnlink;

  /// No description provided for @supersetHint.
  ///
  /// In en, this message translates to:
  /// **'No rest between chained exercises, you go straight to the next one.'**
  String get supersetHint;

  /// No description provided for @jumpSet.
  ///
  /// In en, this message translates to:
  /// **'Jump set'**
  String get jumpSet;

  /// No description provided for @jumpSetHint.
  ///
  /// In en, this message translates to:
  /// **'Rest after each chained exercise too, then move on to the next one.'**
  String get jumpSetHint;

  /// No description provided for @jumpSetLink.
  ///
  /// In en, this message translates to:
  /// **'Make it a jump set'**
  String get jumpSetLink;

  /// No description provided for @aiRoutine.
  ///
  /// In en, this message translates to:
  /// **'Routine with AI'**
  String get aiRoutine;

  /// No description provided for @aiIntro.
  ///
  /// In en, this message translates to:
  /// **'GymMane never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in. Nothing leaves the phone on its own.'**
  String get aiIntro;

  /// No description provided for @aiMissing.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 name was not in your library} other{{n} names were not in your library}}'**
  String aiMissing(int n);

  /// No description provided for @importOtherCsv.
  ///
  /// In en, this message translates to:
  /// **'Any other CSV with date, exercise, reps and weight'**
  String get importOtherCsv;

  /// No description provided for @importAppsHint.
  ///
  /// In en, this message translates to:
  /// **'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.'**
  String get importAppsHint;

  /// No description provided for @importAskApp.
  ///
  /// In en, this message translates to:
  /// **'Need another app? Ask for it'**
  String get importAskApp;

  /// No description provided for @awardFirstStepName.
  ///
  /// In en, this message translates to:
  /// **'First step'**
  String get awardFirstStepName;

  /// No description provided for @awardFirstStepLine.
  ///
  /// In en, this message translates to:
  /// **'Welcome to GymMane. This one is on the house.'**
  String get awardFirstStepLine;

  /// No description provided for @awardFirstWorkoutName.
  ///
  /// In en, this message translates to:
  /// **'First workout'**
  String get awardFirstWorkoutName;

  /// No description provided for @awardFirstWorkoutLine.
  ///
  /// In en, this message translates to:
  /// **'The first one is logged. That is the hard one.'**
  String get awardFirstWorkoutLine;

  /// No description provided for @awardFirstRoutineName.
  ///
  /// In en, this message translates to:
  /// **'First routine'**
  String get awardFirstRoutineName;

  /// No description provided for @awardFirstRoutineLine.
  ///
  /// In en, this message translates to:
  /// **'You have a plan to come back to.'**
  String get awardFirstRoutineLine;

  /// No description provided for @awardFirstRecordName.
  ///
  /// In en, this message translates to:
  /// **'First record'**
  String get awardFirstRecordName;

  /// No description provided for @awardFirstRecordLine.
  ///
  /// In en, this message translates to:
  /// **'You beat your best lift on an exercise.'**
  String get awardFirstRecordLine;

  /// No description provided for @awardStreak3Name.
  ///
  /// In en, this message translates to:
  /// **'Three in a row'**
  String get awardStreak3Name;

  /// No description provided for @awardStreak3Line.
  ///
  /// In en, this message translates to:
  /// **'Three days straight. This is how it starts.'**
  String get awardStreak3Line;

  /// No description provided for @awardTonne1Name.
  ///
  /// In en, this message translates to:
  /// **'One tonne'**
  String get awardTonne1Name;

  /// No description provided for @awardTonne1Line.
  ///
  /// In en, this message translates to:
  /// **'A thousand kilos lifted across your sets.'**
  String get awardTonne1Line;

  /// No description provided for @awardSets100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred sets'**
  String get awardSets100Name;

  /// No description provided for @awardSets100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred sets finished, one at a time.'**
  String get awardSets100Line;

  /// No description provided for @awardHours10Name.
  ///
  /// In en, this message translates to:
  /// **'Ten hours'**
  String get awardHours10Name;

  /// No description provided for @awardHours10Line.
  ///
  /// In en, this message translates to:
  /// **'Ten hours of training on the clock.'**
  String get awardHours10Line;

  /// No description provided for @awardWorkouts50Name.
  ///
  /// In en, this message translates to:
  /// **'Fifty workouts'**
  String get awardWorkouts50Name;

  /// No description provided for @awardWorkouts50Line.
  ///
  /// In en, this message translates to:
  /// **'Fifty sessions behind you.'**
  String get awardWorkouts50Line;

  /// No description provided for @awardHours50Name.
  ///
  /// In en, this message translates to:
  /// **'Fifty hours'**
  String get awardHours50Name;

  /// No description provided for @awardHours50Line.
  ///
  /// In en, this message translates to:
  /// **'Fifty hours inside the gym.'**
  String get awardHours50Line;

  /// No description provided for @awardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Medals'**
  String get awardsTitle;

  /// No description provided for @yearTitle.
  ///
  /// In en, this message translates to:
  /// **'Your year'**
  String get yearTitle;

  /// No description provided for @yearBestMonth.
  ///
  /// In en, this message translates to:
  /// **'Best month'**
  String get yearBestMonth;

  /// No description provided for @yearMonths.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get yearMonths;

  /// No description provided for @awardSpinHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the medal to spin it'**
  String get awardSpinHint;

  /// No description provided for @awardUnlocked.
  ///
  /// In en, this message translates to:
  /// **'New achievement unlocked'**
  String get awardUnlocked;

  /// No description provided for @awardNice.
  ///
  /// In en, this message translates to:
  /// **'Awesome!'**
  String get awardNice;

  /// No description provided for @awardSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get awardSaveImage;

  /// No description provided for @awardSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to your gallery'**
  String get awardSaved;

  /// No description provided for @awardStreak7Name.
  ///
  /// In en, this message translates to:
  /// **'Seven days'**
  String get awardStreak7Name;

  /// No description provided for @awardStreak7Line.
  ///
  /// In en, this message translates to:
  /// **'A full week without missing a day.'**
  String get awardStreak7Line;

  /// No description provided for @awardStreak30Name.
  ///
  /// In en, this message translates to:
  /// **'Thirty days'**
  String get awardStreak30Name;

  /// No description provided for @awardStreak30Line.
  ///
  /// In en, this message translates to:
  /// **'A month straight. This is a habit now.'**
  String get awardStreak30Line;

  /// No description provided for @awardWorkouts100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred workouts'**
  String get awardWorkouts100Name;

  /// No description provided for @awardWorkouts100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred sessions logged, start to finish.'**
  String get awardWorkouts100Line;

  /// No description provided for @awardTonnes100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred tonnes'**
  String get awardTonnes100Name;

  /// No description provided for @awardTonnes100Line.
  ///
  /// In en, this message translates to:
  /// **'Everything you have lifted adds up to 100,000 kg.'**
  String get awardTonnes100Line;

  /// No description provided for @awardSets1000Name.
  ///
  /// In en, this message translates to:
  /// **'A thousand sets'**
  String get awardSets1000Name;

  /// No description provided for @awardSets1000Line.
  ///
  /// In en, this message translates to:
  /// **'One set at a time, a thousand of them.'**
  String get awardSets1000Line;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @pickBadge.
  ///
  /// In en, this message translates to:
  /// **'Badge'**
  String get pickBadge;

  /// No description provided for @statWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get statWorkouts;

  /// No description provided for @statTrained.
  ///
  /// In en, this message translates to:
  /// **'Trained'**
  String get statTrained;

  /// No description provided for @statSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get statSets;

  /// No description provided for @statLifted.
  ///
  /// In en, this message translates to:
  /// **'Lifted'**
  String get statLifted;

  /// No description provided for @statStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get statStreak;

  /// No description provided for @statDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get statDays;

  /// No description provided for @unitHours.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get unitHours;

  /// No description provided for @unitDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get unitDays;

  /// No description provided for @snapshots.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get snapshots;

  /// No description provided for @snapNow.
  ///
  /// In en, this message translates to:
  /// **'Take one'**
  String get snapNow;

  /// No description provided for @addCover.
  ///
  /// In en, this message translates to:
  /// **'Add a cover'**
  String get addCover;

  /// No description provided for @addTodayWidget.
  ///
  /// In en, this message translates to:
  /// **'Today done or not'**
  String get addTodayWidget;

  /// No description provided for @photosCard.
  ///
  /// In en, this message translates to:
  /// **'Your photos'**
  String get photosCard;

  /// No description provided for @handleLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get handleLabel;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Fill these in and the rest of the page fills itself'**
  String get setupTitle;

  /// No description provided for @setupHint.
  ///
  /// In en, this message translates to:
  /// **'Every number here comes from what you log. Nothing is sent anywhere.'**
  String get setupHint;

  /// No description provided for @setupWorkout.
  ///
  /// In en, this message translates to:
  /// **'Log your first workout'**
  String get setupWorkout;

  /// No description provided for @setupWeight.
  ///
  /// In en, this message translates to:
  /// **'Write down your body weight'**
  String get setupWeight;

  /// No description provided for @setupMeasures.
  ///
  /// In en, this message translates to:
  /// **'Take your measurements'**
  String get setupMeasures;

  /// No description provided for @setupPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take your first progress photo'**
  String get setupPhoto;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// No description provided for @tileVolume30.
  ///
  /// In en, this message translates to:
  /// **'Volume · 30d'**
  String get tileVolume30;

  /// No description provided for @tileAddWeight.
  ///
  /// In en, this message translates to:
  /// **'Add yours'**
  String get tileAddWeight;

  /// No description provided for @heatToneTitle.
  ///
  /// In en, this message translates to:
  /// **'Heat colour'**
  String get heatToneTitle;

  /// No description provided for @heatToneHint.
  ///
  /// In en, this message translates to:
  /// **'Only changes how the grid and the body are painted.'**
  String get heatToneHint;

  /// No description provided for @thisWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeekTitle;

  /// No description provided for @momentsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get momentsEmptyTitle;

  /// No description provided for @deletePhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this photo?'**
  String get deletePhotoTitle;

  /// No description provided for @deletePhotoBody.
  ///
  /// In en, this message translates to:
  /// **'It goes for good.'**
  String get deletePhotoBody;

  /// No description provided for @awardsEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get awardsEarned;

  /// No description provided for @awardsLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get awardsLocked;

  /// No description provided for @awardStreak100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred days'**
  String get awardStreak100Name;

  /// No description provided for @awardWorkouts10Name.
  ///
  /// In en, this message translates to:
  /// **'Ten workouts'**
  String get awardWorkouts10Name;

  /// No description provided for @awardWorkouts10Line.
  ///
  /// In en, this message translates to:
  /// **'The first ten are the ones that decide it.'**
  String get awardWorkouts10Line;

  /// No description provided for @awardWorkouts365Name.
  ///
  /// In en, this message translates to:
  /// **'Three hundred and sixty-five'**
  String get awardWorkouts365Name;

  /// No description provided for @awardWorkouts365Line.
  ///
  /// In en, this message translates to:
  /// **'A workout for every day of a year, logged one by one.'**
  String get awardWorkouts365Line;

  /// No description provided for @awardFood1Name.
  ///
  /// In en, this message translates to:
  /// **'First bite'**
  String get awardFood1Name;

  /// No description provided for @awardFood1Line.
  ///
  /// In en, this message translates to:
  /// **'Your first meal logged.'**
  String get awardFood1Line;

  /// No description provided for @awardFood7Name.
  ///
  /// In en, this message translates to:
  /// **'A week on the plate'**
  String get awardFood7Name;

  /// No description provided for @awardFood7Line.
  ///
  /// In en, this message translates to:
  /// **'Food logged on seven different days.'**
  String get awardFood7Line;

  /// No description provided for @awardWater30Name.
  ///
  /// In en, this message translates to:
  /// **'Well watered'**
  String get awardWater30Name;

  /// No description provided for @awardWater30Line.
  ///
  /// In en, this message translates to:
  /// **'Water logged on thirty different days.'**
  String get awardWater30Line;

  /// No description provided for @awardFood30Name.
  ///
  /// In en, this message translates to:
  /// **'Kitchen habit'**
  String get awardFood30Name;

  /// No description provided for @awardFood30Line.
  ///
  /// In en, this message translates to:
  /// **'Food logged on thirty different days.'**
  String get awardFood30Line;

  /// No description provided for @awardFood100Name.
  ///
  /// In en, this message translates to:
  /// **'Fuel keeper'**
  String get awardFood100Name;

  /// No description provided for @awardFood100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred days of meals logged.'**
  String get awardFood100Line;

  /// No description provided for @awardKm5Name.
  ///
  /// In en, this message translates to:
  /// **'First 5K'**
  String get awardKm5Name;

  /// No description provided for @awardKm5Line.
  ///
  /// In en, this message translates to:
  /// **'Five kilometres of cardio in total.'**
  String get awardKm5Line;

  /// No description provided for @awardKm21Name.
  ///
  /// In en, this message translates to:
  /// **'Half marathon'**
  String get awardKm21Name;

  /// No description provided for @awardKm21Line.
  ///
  /// In en, this message translates to:
  /// **'Twenty-one kilometres covered in total.'**
  String get awardKm21Line;

  /// No description provided for @awardKm42Name.
  ///
  /// In en, this message translates to:
  /// **'Marathon'**
  String get awardKm42Name;

  /// No description provided for @awardKm42Line.
  ///
  /// In en, this message translates to:
  /// **'A full marathon of distance, piece by piece.'**
  String get awardKm42Line;

  /// No description provided for @awardKm100Name.
  ///
  /// In en, this message translates to:
  /// **'The hundred'**
  String get awardKm100Name;

  /// No description provided for @awardKm100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred kilometres behind you.'**
  String get awardKm100Line;

  /// No description provided for @awardKm250Name.
  ///
  /// In en, this message translates to:
  /// **'Long road'**
  String get awardKm250Name;

  /// No description provided for @awardKm250Line.
  ///
  /// In en, this message translates to:
  /// **'Two hundred and fifty kilometres covered.'**
  String get awardKm250Line;

  /// No description provided for @awardStreak365Name.
  ///
  /// In en, this message translates to:
  /// **'A whole year'**
  String get awardStreak365Name;

  /// No description provided for @awardStreak365Line.
  ///
  /// In en, this message translates to:
  /// **'A streak of 365 days. Few ever get here.'**
  String get awardStreak365Line;

  /// No description provided for @awardWorkouts500Name.
  ///
  /// In en, this message translates to:
  /// **'Five hundred'**
  String get awardWorkouts500Name;

  /// No description provided for @awardWorkouts500Line.
  ///
  /// In en, this message translates to:
  /// **'Five hundred workouts logged.'**
  String get awardWorkouts500Line;

  /// No description provided for @awardWorkouts1000Name.
  ///
  /// In en, this message translates to:
  /// **'The thousand'**
  String get awardWorkouts1000Name;

  /// No description provided for @awardWorkouts1000Line.
  ///
  /// In en, this message translates to:
  /// **'A thousand workouts. A life of training.'**
  String get awardWorkouts1000Line;

  /// No description provided for @awardTonnes1000Name.
  ///
  /// In en, this message translates to:
  /// **'A thousand tonnes'**
  String get awardTonnes1000Name;

  /// No description provided for @awardTonnes1000Line.
  ///
  /// In en, this message translates to:
  /// **'A million kilos lifted across your sets.'**
  String get awardTonnes1000Line;

  /// No description provided for @awardHours500Name.
  ///
  /// In en, this message translates to:
  /// **'Five hundred hours'**
  String get awardHours500Name;

  /// No description provided for @awardHours500Line.
  ///
  /// In en, this message translates to:
  /// **'Five hundred hours of training on the clock.'**
  String get awardHours500Line;

  /// No description provided for @awardRecords100Name.
  ///
  /// In en, this message translates to:
  /// **'Record hunter'**
  String get awardRecords100Name;

  /// No description provided for @awardRecords100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred personal records broken.'**
  String get awardRecords100Line;

  /// No description provided for @awardHeavyDayName.
  ///
  /// In en, this message translates to:
  /// **'Heavy day'**
  String get awardHeavyDayName;

  /// No description provided for @awardHeavyDayLine.
  ///
  /// In en, this message translates to:
  /// **'Ten tonnes moved in a single workout.'**
  String get awardHeavyDayLine;

  /// No description provided for @awardEarlyBirdName.
  ///
  /// In en, this message translates to:
  /// **'Early bird'**
  String get awardEarlyBirdName;

  /// No description provided for @awardEarlyBirdLine.
  ///
  /// In en, this message translates to:
  /// **'Twenty-five workouts started before 7 am.'**
  String get awardEarlyBirdLine;

  /// No description provided for @awardExercises75Name.
  ///
  /// In en, this message translates to:
  /// **'Explorer'**
  String get awardExercises75Name;

  /// No description provided for @awardExercises75Line.
  ///
  /// In en, this message translates to:
  /// **'Seventy-five different exercises trained.'**
  String get awardExercises75Line;

  /// No description provided for @awardSets10000Name.
  ///
  /// In en, this message translates to:
  /// **'Ten thousand'**
  String get awardSets10000Name;

  /// No description provided for @awardSets10000Line.
  ///
  /// In en, this message translates to:
  /// **'Ten thousand sets finished, one at a time.'**
  String get awardSets10000Line;

  /// No description provided for @awardWinterName.
  ///
  /// In en, this message translates to:
  /// **'Winter edition'**
  String get awardWinterName;

  /// No description provided for @awardWinterLine.
  ///
  /// In en, this message translates to:
  /// **'Five workouts between 20 December and 6 January. Only while winter lasts.'**
  String get awardWinterLine;

  /// No description provided for @festiveSetting.
  ///
  /// In en, this message translates to:
  /// **'Christmas'**
  String get festiveSetting;

  /// No description provided for @festiveSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Snow, a hat and lights until 6 January'**
  String get festiveSettingHint;

  /// No description provided for @festiveEve.
  ///
  /// In en, this message translates to:
  /// **'Christmas Eve'**
  String get festiveEve;

  /// No description provided for @festiveChristmas.
  ///
  /// In en, this message translates to:
  /// **'Christmas Day'**
  String get festiveChristmas;

  /// No description provided for @festiveNewYearsEve.
  ///
  /// In en, this message translates to:
  /// **'New Year\'s Eve'**
  String get festiveNewYearsEve;

  /// No description provided for @festiveNewYear.
  ///
  /// In en, this message translates to:
  /// **'New Year\'s Day'**
  String get festiveNewYear;

  /// No description provided for @festiveKings.
  ///
  /// In en, this message translates to:
  /// **'Epiphany'**
  String get festiveKings;

  /// No description provided for @yearCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your {year}'**
  String yearCardTitle(String year);

  /// No description provided for @awardTonnes10Name.
  ///
  /// In en, this message translates to:
  /// **'Ten tonnes'**
  String get awardTonnes10Name;

  /// No description provided for @awardTonnes10Line.
  ///
  /// In en, this message translates to:
  /// **'Ten thousand kilos have gone through your hands.'**
  String get awardTonnes10Line;

  /// No description provided for @awardHours100Name.
  ///
  /// In en, this message translates to:
  /// **'One hundred hours'**
  String get awardHours100Name;

  /// No description provided for @awardHours100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred hours under the bar, stopwatch in hand.'**
  String get awardHours100Line;

  /// No description provided for @awardWonOn.
  ///
  /// In en, this message translates to:
  /// **'Earned on {date}'**
  String awardWonOn(String date);

  /// No description provided for @badgeName.
  ///
  /// In en, this message translates to:
  /// **'{id, select, gold{Gold} blue{Blue} green{Green} other{Badge}}'**
  String badgeName(String id);

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Since {date}'**
  String memberSince(String date);

  /// No description provided for @levelShort.
  ///
  /// In en, this message translates to:
  /// **'Level {n}'**
  String levelShort(int n);

  /// No description provided for @levelToNext.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 workout to level {next}} other{{n} workouts to level {next}}}'**
  String levelToNext(int n, int next);

  /// No description provided for @heightCm.
  ///
  /// In en, this message translates to:
  /// **'{n} cm'**
  String heightCm(int n);

  /// No description provided for @heatToneName.
  ///
  /// In en, this message translates to:
  /// **'{id, select, ember{Ember} green{Green} blue{Blue} mono{Grey} other{Colour}}'**
  String heatToneName(String id);

  /// No description provided for @setsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'{n} sets'**
  String setsThisWeek(int n);

  /// No description provided for @weekOfGoal.
  ///
  /// In en, this message translates to:
  /// **'{n} of {goal} this week'**
  String weekOfGoal(int n, int goal);

  /// No description provided for @momentCount.
  ///
  /// In en, this message translates to:
  /// **'{n} photos'**
  String momentCount(int n);

  /// No description provided for @photosSelected.
  ///
  /// In en, this message translates to:
  /// **'{n} selected'**
  String photosSelected(int n);

  /// No description provided for @deletePhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {n} photos?'**
  String deletePhotosTitle(int n);

  /// No description provided for @momentsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Snap the gym, the whiteboard, a plate setup. Anything you want to remember. They stay on the phone and only you see them.'**
  String get momentsEmptyHint;

  /// No description provided for @awardStreak100Line.
  ///
  /// In en, this message translates to:
  /// **'A hundred days in a row. That is not motivation any more, that is who you are.'**
  String get awardStreak100Line;

  /// No description provided for @coverLabel.
  ///
  /// In en, this message translates to:
  /// **'COVER'**
  String get coverLabel;

  /// No description provided for @removeCover.
  ///
  /// In en, this message translates to:
  /// **'Remove cover'**
  String get removeCover;

  /// No description provided for @startTitle.
  ///
  /// In en, this message translates to:
  /// **'Start workout'**
  String get startTitle;

  /// No description provided for @logTitle.
  ///
  /// In en, this message translates to:
  /// **'Log a workout'**
  String get logTitle;

  /// No description provided for @logHint.
  ///
  /// In en, this message translates to:
  /// **'No timer, just fill in what you did.'**
  String get logHint;

  /// No description provided for @orStartFrom.
  ///
  /// In en, this message translates to:
  /// **'Or start from'**
  String get orStartFrom;

  /// No description provided for @pickExercisesOption.
  ///
  /// In en, this message translates to:
  /// **'Pick exercises'**
  String get pickExercisesOption;

  /// No description provided for @chooseFocusOption.
  ///
  /// In en, this message translates to:
  /// **'Choose a focus'**
  String get chooseFocusOption;

  /// No description provided for @plannedRoutine.
  ///
  /// In en, this message translates to:
  /// **'PLANNED'**
  String get plannedRoutine;

  /// No description provided for @logWorkoutAction.
  ///
  /// In en, this message translates to:
  /// **'LOG A WORKOUT'**
  String get logWorkoutAction;

  /// No description provided for @logging.
  ///
  /// In en, this message translates to:
  /// **'LOGGING'**
  String get logging;

  /// No description provided for @placesLabel.
  ///
  /// In en, this message translates to:
  /// **'My places'**
  String get placesLabel;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @deleteSet.
  ///
  /// In en, this message translates to:
  /// **'Delete set'**
  String get deleteSet;

  /// No description provided for @setDeleted.
  ///
  /// In en, this message translates to:
  /// **'Set deleted'**
  String get setDeleted;

  /// No description provided for @removeWarmup.
  ///
  /// In en, this message translates to:
  /// **'Remove warm-up'**
  String get removeWarmup;

  /// No description provided for @addWeightAction.
  ///
  /// In en, this message translates to:
  /// **'Add weight'**
  String get addWeightAction;

  /// No description provided for @workoutOverview.
  ///
  /// In en, this message translates to:
  /// **'This workout'**
  String get workoutOverview;

  /// No description provided for @allExercisesShort.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allExercisesShort;

  /// No description provided for @setsDoneOf.
  ///
  /// In en, this message translates to:
  /// **'{done}/{total} sets'**
  String setsDoneOf(int done, int total);

  /// No description provided for @nowLabel.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get nowLabel;

  /// No description provided for @deleteWorkout.
  ///
  /// In en, this message translates to:
  /// **'Delete workout'**
  String get deleteWorkout;

  /// No description provided for @deleteWorkoutBody.
  ///
  /// In en, this message translates to:
  /// **'This workout and all its sets will be removed from your history.'**
  String get deleteWorkoutBody;

  /// No description provided for @themeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get themeAuto;

  /// No description provided for @themeAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Follows your phone'**
  String get themeAutoHint;

  /// No description provided for @demoSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercise demo while training'**
  String get demoSizeTitle;

  /// No description provided for @demoLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get demoLarge;

  /// No description provided for @demoSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get demoSmall;

  /// No description provided for @demoOff.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get demoOff;

  /// No description provided for @demoLoopTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo animation'**
  String get demoLoopTitle;

  /// No description provided for @demoLoopAlways.
  ///
  /// In en, this message translates to:
  /// **'Loop'**
  String get demoLoopAlways;

  /// No description provided for @demoLoopShort.
  ///
  /// In en, this message translates to:
  /// **'10 seconds'**
  String get demoLoopShort;

  /// No description provided for @demoLoopHint.
  ///
  /// In en, this message translates to:
  /// **'Plays for about 10 seconds and stops on the starting pose. Tap the demo to watch it again.'**
  String get demoLoopHint;

  /// No description provided for @alarmStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'When rest ends'**
  String get alarmStyleTitle;

  /// No description provided for @alarmStyleLoud.
  ///
  /// In en, this message translates to:
  /// **'Always ring'**
  String get alarmStyleLoud;

  /// No description provided for @alarmStyleQuiet.
  ///
  /// In en, this message translates to:
  /// **'Follow silent mode'**
  String get alarmStyleQuiet;

  /// No description provided for @alarmStyleVibrate.
  ///
  /// In en, this message translates to:
  /// **'Vibrate only'**
  String get alarmStyleVibrate;

  /// No description provided for @alarmStyleHint.
  ///
  /// In en, this message translates to:
  /// **'Always ring uses the alarm volume, even on silent. Follow silent mode uses the notification volume and just vibrates when your phone is muted.'**
  String get alarmStyleHint;

  /// No description provided for @suggestedPicks.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get suggestedPicks;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @suggestInWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Suggest in quick workouts'**
  String get suggestInWorkouts;

  /// No description provided for @suggestInWorkoutsHint.
  ///
  /// In en, this message translates to:
  /// **'Off keeps it out of the picks made for you. You can still add it by hand.'**
  String get suggestInWorkoutsHint;

  /// No description provided for @onbPlaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Where do you train?'**
  String get onbPlaceTitle;

  /// No description provided for @onbPlaceWhy.
  ///
  /// In en, this message translates to:
  /// **'Pick every place you train. We\'ll only suggest what you can do in each one.'**
  String get onbPlaceWhy;

  /// No description provided for @onbPlaceGear.
  ///
  /// In en, this message translates to:
  /// **'What do you have there?'**
  String get onbPlaceGear;

  /// No description provided for @distanceCol.
  ///
  /// In en, this message translates to:
  /// **'DISTANCE ({unit})'**
  String distanceCol(String unit);

  /// No description provided for @timeCol.
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get timeCol;

  /// No description provided for @timePerSideCol.
  ///
  /// In en, this message translates to:
  /// **'TIME / SIDE'**
  String get timePerSideCol;

  /// No description provided for @timeMinutesTitle.
  ///
  /// In en, this message translates to:
  /// **'Time (minutes)'**
  String get timeMinutesTitle;

  /// No description provided for @timeSecondsTitle.
  ///
  /// In en, this message translates to:
  /// **'Time (seconds)'**
  String get timeSecondsTitle;

  /// No description provided for @distanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Distance ({unit})'**
  String distanceTitle(String unit);

  /// No description provided for @holdLabel.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get holdLabel;

  /// No description provided for @stopLabel.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopLabel;

  /// No description provided for @startHold.
  ///
  /// In en, this message translates to:
  /// **'Start · {time}'**
  String startHold(String time);

  /// No description provided for @exerciseTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Log by'**
  String get exerciseTypeLabel;

  /// No description provided for @typeReps.
  ///
  /// In en, this message translates to:
  /// **'Reps & weight'**
  String get typeReps;

  /// No description provided for @typeTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get typeTime;

  /// No description provided for @typeCardio.
  ///
  /// In en, this message translates to:
  /// **'Distance & time'**
  String get typeCardio;

  /// No description provided for @exerciseTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Cardio like running or swimming logs distance and time. Holds like a plank log time.'**
  String get exerciseTypeHint;

  /// No description provided for @howToLabel.
  ///
  /// In en, this message translates to:
  /// **'How to (optional)'**
  String get howToLabel;

  /// No description provided for @howToHint.
  ///
  /// In en, this message translates to:
  /// **'One step per line'**
  String get howToHint;

  /// No description provided for @editExercise.
  ///
  /// In en, this message translates to:
  /// **'Edit exercise'**
  String get editExercise;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @noStepsYet.
  ///
  /// In en, this message translates to:
  /// **'No steps yet. Write your own so you remember how you do it.'**
  String get noStepsYet;

  /// No description provided for @addSteps.
  ///
  /// In en, this message translates to:
  /// **'Write the steps'**
  String get addSteps;

  /// No description provided for @setTypeRestPause.
  ///
  /// In en, this message translates to:
  /// **'Rest-pause'**
  String get setTypeRestPause;

  /// No description provided for @setTypeNormalInfo.
  ///
  /// In en, this message translates to:
  /// **'A regular set. It counts toward your volume and records.'**
  String get setTypeNormalInfo;

  /// No description provided for @setTypeWarmupInfo.
  ///
  /// In en, this message translates to:
  /// **'Light sets to get ready. They don\'t count toward volume or records.'**
  String get setTypeWarmupInfo;

  /// No description provided for @setTypeDropInfo.
  ///
  /// In en, this message translates to:
  /// **'Straight after a set, lower the weight and keep going without resting.'**
  String get setTypeDropInfo;

  /// No description provided for @setTypeFailureInfo.
  ///
  /// In en, this message translates to:
  /// **'Keep going until you can\'t do another clean rep. Log the reps you actually did.'**
  String get setTypeFailureInfo;

  /// No description provided for @setTypeRestPauseInfo.
  ///
  /// In en, this message translates to:
  /// **'Rest 10 to 20 seconds after the set, then squeeze out a few more reps.'**
  String get setTypeRestPauseInfo;

  /// No description provided for @planFormatNotes.
  ///
  /// In en, this message translates to:
  /// **'Use the exercise names exactly as they appear in the list. \"sets\", \"reps\" (a number or a range like \"8-12\"), \"weight\" (in the unit given), \"rest\" in seconds and \"days\" are optional. For exercises marked cardio or time in the list, use \"time\" (seconds, or like \"30:00\") and \"distance\" (in km) instead of \"reps\"; to give each set its own values, list them in \"plan\", one entry per set with its own \"reps\" and \"weight\". \"type\" marks the kind of set: \"warmup\", \"drop\", \"failure\", \"restpause\" or \"cluster\"; on the exercise it applies to all its working sets, inside \"plan\" to that set only. \"superset\": true links an exercise with the next one, \"jumpset\": true does the same with a rest in between. For several weeks, group the routines inside \"weeks\" like the second example.'**
  String get planFormatNotes;

  /// No description provided for @planSets.
  ///
  /// In en, this message translates to:
  /// **'Plan sets'**
  String get planSets;

  /// No description provided for @planSetsHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the type, reps and weight of each set. Leave the weight on Auto to start from your last session.'**
  String get planSetsHint;

  /// No description provided for @planHintReps.
  ///
  /// In en, this message translates to:
  /// **'Choose the type and reps of each set. Auto starts from your last session.'**
  String get planHintReps;

  /// No description provided for @planHintTime.
  ///
  /// In en, this message translates to:
  /// **'Choose the type and time of each set. Auto starts from your last session.'**
  String get planHintTime;

  /// No description provided for @planHintTimeWeight.
  ///
  /// In en, this message translates to:
  /// **'Choose the type, time and weight of each set. Auto starts from your last session.'**
  String get planHintTimeWeight;

  /// No description provided for @planHintCardio.
  ///
  /// In en, this message translates to:
  /// **'Choose the distance and time of each set. Auto starts from your last session.'**
  String get planHintCardio;

  /// No description provided for @timeOnly.
  ///
  /// In en, this message translates to:
  /// **'Time only'**
  String get timeOnly;

  /// No description provided for @autoValue.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get autoValue;

  /// No description provided for @clearPlan.
  ///
  /// In en, this message translates to:
  /// **'Clear plan'**
  String get clearPlan;

  /// No description provided for @shareRoutine.
  ///
  /// In en, this message translates to:
  /// **'Share routine'**
  String get shareRoutine;

  /// No description provided for @shareWeek.
  ///
  /// In en, this message translates to:
  /// **'Share my week'**
  String get shareWeek;

  /// No description provided for @shareWeekHint.
  ///
  /// In en, this message translates to:
  /// **'All your routines and the day each one is on.'**
  String get shareWeekHint;

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'{name}: open the file with GymMane to add it.'**
  String shareMessage(String name);

  /// No description provided for @importRoutines.
  ///
  /// In en, this message translates to:
  /// **'Import routines'**
  String get importRoutines;

  /// No description provided for @importPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a routine here: one shared from GymMane, an AI answer, JSON or CSV.'**
  String get importPasteHint;

  /// No description provided for @pasteAction.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get pasteAction;

  /// No description provided for @routineCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 routine} other{{n} routines}}'**
  String routineCount(int n);

  /// No description provided for @useTheirSchedule.
  ///
  /// In en, this message translates to:
  /// **'Also use its weekly schedule'**
  String get useTheirSchedule;

  /// No description provided for @useTheirScheduleHint.
  ///
  /// In en, this message translates to:
  /// **'The days it brings replace what you have planned on them.'**
  String get useTheirScheduleHint;

  /// No description provided for @addToMyRoutines.
  ///
  /// In en, this message translates to:
  /// **'Add to my routines'**
  String get addToMyRoutines;

  /// No description provided for @routinesAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 routine added} other{{n} routines added}}'**
  String routinesAdded(int n);

  /// No description provided for @nothingToImport.
  ///
  /// In en, this message translates to:
  /// **'Nothing here GymMane can import'**
  String get nothingToImport;

  /// No description provided for @aiStepCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy the request. It carries your exercise list and the format GymMane reads.'**
  String get aiStepCopy;

  /// No description provided for @aiStepAsk.
  ///
  /// In en, this message translates to:
  /// **'Paste it into any AI and say what you want: days per week, goal, how many weeks.'**
  String get aiStepAsk;

  /// No description provided for @aiStepPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste its answer below and import it. No file needed.'**
  String get aiStepPaste;

  /// No description provided for @copyForAi.
  ///
  /// In en, this message translates to:
  /// **'Copy for the AI'**
  String get copyForAi;

  /// No description provided for @copiedDone.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copiedDone;

  /// No description provided for @aiPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the AI\'s answer here'**
  String get aiPasteHint;

  /// No description provided for @importAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importAction;

  /// No description provided for @showFormat.
  ///
  /// In en, this message translates to:
  /// **'See the format'**
  String get showFormat;

  /// No description provided for @shareAsFile.
  ///
  /// In en, this message translates to:
  /// **'Share as a file'**
  String get shareAsFile;

  /// No description provided for @recoveryTab.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get recoveryTab;

  /// No description provided for @recoveryOverall.
  ///
  /// In en, this message translates to:
  /// **'Body {pct}% recovered'**
  String recoveryOverall(int pct);

  /// No description provided for @recoveryAllFresh.
  ///
  /// In en, this message translates to:
  /// **'Everything is recovered. Good day to train anything.'**
  String get recoveryAllFresh;

  /// No description provided for @recoveryStill.
  ///
  /// In en, this message translates to:
  /// **'Still recovering: {muscles}'**
  String recoveryStill(String muscles);

  /// No description provided for @recoveryTired.
  ///
  /// In en, this message translates to:
  /// **'Fatigued'**
  String get recoveryTired;

  /// No description provided for @recoveryFresh.
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get recoveryFresh;

  /// No description provided for @recoveryHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a muscle to see how recovered it is. Recent sets weigh more, and harder ones (by RPE) more still.'**
  String get recoveryHint;

  /// No description provided for @recoveryPct.
  ///
  /// In en, this message translates to:
  /// **'{pct}% recovered'**
  String recoveryPct(int pct);

  /// No description provided for @readyInHours.
  ///
  /// In en, this message translates to:
  /// **'ready in ~{h} h'**
  String readyInHours(int h);

  /// No description provided for @tplAbcd.
  ///
  /// In en, this message translates to:
  /// **'Four days: chest and triceps, back and biceps, legs, shoulders and abs.'**
  String get tplAbcd;

  /// No description provided for @tplAbcde.
  ///
  /// In en, this message translates to:
  /// **'Five days, one muscle group each: chest, back, legs, shoulders, arms.'**
  String get tplAbcde;

  /// No description provided for @elapsedCaps.
  ///
  /// In en, this message translates to:
  /// **'ELAPSED'**
  String get elapsedCaps;

  /// No description provided for @tapToChange.
  ///
  /// In en, this message translates to:
  /// **'Tap to change'**
  String get tapToChange;

  /// No description provided for @swipeToSkipHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe the timer sideways to skip the rest.'**
  String get swipeToSkipHint;

  /// No description provided for @screenLocked.
  ///
  /// In en, this message translates to:
  /// **'Screen locked'**
  String get screenLocked;

  /// No description provided for @lockedHint.
  ///
  /// In en, this message translates to:
  /// **'Press and hold the fingerprint at the top to unlock'**
  String get lockedHint;

  /// No description provided for @liveDoneSet.
  ///
  /// In en, this message translates to:
  /// **'Set done'**
  String get liveDoneSet;

  /// No description provided for @liveSkipRest.
  ///
  /// In en, this message translates to:
  /// **'Skip rest'**
  String get liveSkipRest;

  /// No description provided for @livePause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get livePause;

  /// No description provided for @liveResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get liveResume;

  /// No description provided for @liveNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get liveNext;

  /// No description provided for @liveUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up next: {name}'**
  String liveUpNext(String name);

  /// No description provided for @stickerOpen.
  ///
  /// In en, this message translates to:
  /// **'Share on a photo'**
  String get stickerOpen;

  /// No description provided for @stickerNoPhoto.
  ///
  /// In en, this message translates to:
  /// **'No photo'**
  String get stickerNoPhoto;

  /// No description provided for @stickerWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get stickerWorkout;

  /// No description provided for @stickerStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get stickerStreak;

  /// No description provided for @stickerDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get stickerDate;

  /// No description provided for @stickerHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to move it, pinch to resize or turn it'**
  String get stickerHint;

  /// No description provided for @stickerSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to your gallery'**
  String get stickerSaved;

  /// No description provided for @stickerAnimated.
  ///
  /// In en, this message translates to:
  /// **'Animated'**
  String get stickerAnimated;

  /// No description provided for @stickerMakingVideo.
  ///
  /// In en, this message translates to:
  /// **'Making the video…'**
  String get stickerMakingVideo;

  /// No description provided for @stickerVideoSaved.
  ///
  /// In en, this message translates to:
  /// **'Video saved to your gallery'**
  String get stickerVideoSaved;

  /// No description provided for @stickerMotionDraw.
  ///
  /// In en, this message translates to:
  /// **'Trace'**
  String get stickerMotionDraw;

  /// No description provided for @stickerMotionComet.
  ///
  /// In en, this message translates to:
  /// **'Comet'**
  String get stickerMotionComet;

  /// No description provided for @stickerWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get stickerWeek;

  /// No description provided for @getReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get getReady;

  /// No description provided for @sideOfTwo.
  ///
  /// In en, this message translates to:
  /// **'Side {n} of 2'**
  String sideOfTwo(String n);

  /// No description provided for @switchSides.
  ///
  /// In en, this message translates to:
  /// **'Switch sides'**
  String get switchSides;

  /// No description provided for @stickerGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get stickerGallery;

  /// No description provided for @stickerCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get stickerCamera;

  /// No description provided for @shareIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Share this routine'**
  String get shareIntroTitle;

  /// No description provided for @shareIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Send it to your partner, a friend or your family. They get a small file that opens in GymMane and adds it in one tap, with its sets and weights.'**
  String get shareIntroBody;

  /// No description provided for @removedFromRoutine.
  ///
  /// In en, this message translates to:
  /// **'Removed from the routine'**
  String get removedFromRoutine;

  /// No description provided for @radarTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get radarTitle;

  /// No description provided for @radarHint.
  ///
  /// In en, this message translates to:
  /// **'See which areas need more work'**
  String get radarHint;

  /// No description provided for @radarEmpty.
  ///
  /// In en, this message translates to:
  /// **'Train a few days to see your balance'**
  String get radarEmpty;

  /// No description provided for @radarBalanced.
  ///
  /// In en, this message translates to:
  /// **'Good balance so far'**
  String get radarBalanced;

  /// No description provided for @radarFocus.
  ///
  /// In en, this message translates to:
  /// **'Needs more: {list}'**
  String radarFocus(String list);

  /// No description provided for @countdownReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get countdownReady;

  /// No description provided for @countdownSkip.
  ///
  /// In en, this message translates to:
  /// **'Tap to start now'**
  String get countdownSkip;

  /// No description provided for @countdownSetting.
  ///
  /// In en, this message translates to:
  /// **'Countdown before starting'**
  String get countdownSetting;

  /// No description provided for @effortSetting.
  ///
  /// In en, this message translates to:
  /// **'Log effort per set'**
  String get effortSetting;

  /// No description provided for @effortHint.
  ///
  /// In en, this message translates to:
  /// **'RPE: 10 means nothing left, 8 means two reps to spare. RIR counts the reps you had left. When a set has it, the estimated 1RM uses the RPE chart.'**
  String get effortHint;

  /// No description provided for @rirHint.
  ///
  /// In en, this message translates to:
  /// **'0 is nothing left in the tank, 2 is two reps to spare.'**
  String get rirHint;

  /// No description provided for @addWeekWidget.
  ///
  /// In en, this message translates to:
  /// **'Add week widget'**
  String get addWeekWidget;

  /// No description provided for @gamificationSetting.
  ///
  /// In en, this message translates to:
  /// **'Medals and levels'**
  String get gamificationSetting;

  /// No description provided for @repCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} rep} other{{n} reps}}'**
  String repCount(int n);

  /// No description provided for @prBestSet.
  ///
  /// In en, this message translates to:
  /// **'Best set'**
  String get prBestSet;

  /// No description provided for @weekStartSetting.
  ///
  /// In en, this message translates to:
  /// **'Week starts on'**
  String get weekStartSetting;

  /// No description provided for @streakByGoalSetting.
  ///
  /// In en, this message translates to:
  /// **'Streak by weekly goal'**
  String get streakByGoalSetting;

  /// No description provided for @stepOutOfWorkout.
  ///
  /// In en, this message translates to:
  /// **'Pause and leave'**
  String get stepOutOfWorkout;

  /// No description provided for @saveToRoutine.
  ///
  /// In en, this message translates to:
  /// **'SAVE CHANGES TO ROUTINE'**
  String get saveToRoutine;

  /// No description provided for @routineUpdated.
  ///
  /// In en, this message translates to:
  /// **'Routine updated'**
  String get routineUpdated;

  /// No description provided for @saveChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Save changes to {name}?'**
  String saveChangesTitle(String name);

  /// No description provided for @saveChangesBody.
  ///
  /// In en, this message translates to:
  /// **'Next time you start it, the routine will have these changes.'**
  String get saveChangesBody;

  /// No description provided for @routineOrderChanged.
  ///
  /// In en, this message translates to:
  /// **'New exercise order'**
  String get routineOrderChanged;

  /// No description provided for @mineOnly.
  ///
  /// In en, this message translates to:
  /// **'Created by you'**
  String get mineOnly;

  /// No description provided for @createNamed.
  ///
  /// In en, this message translates to:
  /// **'Not here? Create “{name}”'**
  String createNamed(String name);

  /// No description provided for @orStartWith.
  ///
  /// In en, this message translates to:
  /// **'Or start with'**
  String get orStartWith;

  /// No description provided for @warmupFocus.
  ///
  /// In en, this message translates to:
  /// **'Warm-up'**
  String get warmupFocus;

  /// No description provided for @warmupFocusHint.
  ///
  /// In en, this message translates to:
  /// **'Mobility and activation, with or without kit'**
  String get warmupFocusHint;

  /// No description provided for @cardioFocus.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get cardioFocus;

  /// No description provided for @cardioFocusHint.
  ///
  /// In en, this message translates to:
  /// **'Run, bike, row or skip, by distance and time'**
  String get cardioFocusHint;

  /// No description provided for @homeRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended on home'**
  String get homeRecommended;

  /// No description provided for @homeRoutines.
  ///
  /// In en, this message translates to:
  /// **'Routines on home'**
  String get homeRoutines;

  /// No description provided for @homeRoutinesHint.
  ///
  /// In en, this message translates to:
  /// **'Last done first'**
  String get homeRoutinesHint;

  /// No description provided for @homeWeekStats.
  ///
  /// In en, this message translates to:
  /// **'This week on home'**
  String get homeWeekStats;

  /// No description provided for @homeWeekStatsHint.
  ///
  /// In en, this message translates to:
  /// **'Volume, sets and PRs of the week'**
  String get homeWeekStatsHint;

  /// No description provided for @stepsSetting.
  ///
  /// In en, this message translates to:
  /// **'Steps from Health Connect'**
  String get stepsSetting;

  /// No description provided for @stepsSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Today\'s steps on Home'**
  String get stepsSettingHint;

  /// No description provided for @stepsToday.
  ///
  /// In en, this message translates to:
  /// **'Steps today'**
  String get stepsToday;

  /// No description provided for @stepsOfGoal.
  ///
  /// In en, this message translates to:
  /// **'of {goal}'**
  String stepsOfGoal(String goal);

  /// No description provided for @stepsTodayCount.
  ///
  /// In en, this message translates to:
  /// **'{count} steps today'**
  String stepsTodayCount(String count);

  /// No description provided for @stepsGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily step goal'**
  String get stepsGoal;

  /// No description provided for @stepsNoAccess.
  ///
  /// In en, this message translates to:
  /// **'No access to your steps'**
  String get stepsNoAccess;

  /// No description provided for @stepsGrant.
  ///
  /// In en, this message translates to:
  /// **'Tap to allow it in Health Connect'**
  String get stepsGrant;

  /// No description provided for @stepsInfoRead.
  ///
  /// In en, this message translates to:
  /// **'It only reads your step count. It never reads anything else or writes to Health Connect.'**
  String get stepsInfoRead;

  /// No description provided for @stepsInfoLocal.
  ///
  /// In en, this message translates to:
  /// **'Your steps stay on your phone. GymMane never connects to the internet.'**
  String get stepsInfoLocal;

  /// No description provided for @stepsInfoOff.
  ///
  /// In en, this message translates to:
  /// **'Turn it off anytime in Settings or in Health Connect.'**
  String get stepsInfoOff;

  /// No description provided for @stepsManage.
  ///
  /// In en, this message translates to:
  /// **'Manage permission'**
  String get stepsManage;

  /// No description provided for @routineDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Done for today · nice work'**
  String get routineDoneToday;

  /// No description provided for @trainAgain.
  ///
  /// In en, this message translates to:
  /// **'Train again'**
  String get trainAgain;

  /// No description provided for @lastDoneAgo.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Done today} one{Done yesterday} other{{n} days ago}}'**
  String lastDoneAgo(int n);

  /// No description provided for @archivedFilter.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedFilter;

  /// No description provided for @archiveExercise.
  ///
  /// In en, this message translates to:
  /// **'Archive exercise'**
  String get archiveExercise;

  /// No description provided for @restoreExercise.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreExercise;

  /// No description provided for @archivedToast.
  ///
  /// In en, this message translates to:
  /// **'Exercise archived'**
  String get archivedToast;

  /// No description provided for @archivedToastHint.
  ///
  /// In en, this message translates to:
  /// **'Find it under Exercises › Archived'**
  String get archivedToastHint;

  /// No description provided for @archivedBanner.
  ///
  /// In en, this message translates to:
  /// **'Archived. It stays out of lists and suggestions; your history is kept.'**
  String get archivedBanner;

  /// No description provided for @videoMarksHint.
  ///
  /// In en, this message translates to:
  /// **'Pause on a step and tap the pin to jump there next time.'**
  String get videoMarksHint;

  /// No description provided for @videoMarkHere.
  ///
  /// In en, this message translates to:
  /// **'Mark this step here'**
  String get videoMarkHere;

  /// No description provided for @sectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get sectionGeneral;

  /// No description provided for @sectionTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get sectionTraining;

  /// No description provided for @sectionAlerts.
  ///
  /// In en, this message translates to:
  /// **'Reminders & alarm'**
  String get sectionAlerts;

  /// No description provided for @sectionHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get sectionHome;

  /// No description provided for @sectionWidgets.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get sectionWidgets;

  /// No description provided for @sectionData.
  ///
  /// In en, this message translates to:
  /// **'Data & backup'**
  String get sectionData;

  /// No description provided for @multiPlanSetting.
  ///
  /// In en, this message translates to:
  /// **'Several routines a day'**
  String get multiPlanSetting;

  /// No description provided for @multiPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Tap every routine for this day. They go in the order you add them.'**
  String get multiPlanHint;

  /// No description provided for @routineOfDay.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} today'**
  String routineOfDay(int n, int total);

  /// No description provided for @nextToday.
  ///
  /// In en, this message translates to:
  /// **'Next today'**
  String get nextToday;

  /// No description provided for @planAboutMe.
  ///
  /// In en, this message translates to:
  /// **'About me:'**
  String get planAboutMe;

  /// No description provided for @planBody.
  ///
  /// In en, this message translates to:
  /// **'{sex}, {age} years old, {height} tall, {weight}.'**
  String planBody(String sex, int age, String height, String weight);

  /// No description provided for @planDays.
  ///
  /// In en, this message translates to:
  /// **'I want to train {n} days a week.'**
  String planDays(int n);

  /// No description provided for @planNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No workouts logged yet: treat me as a beginner and keep volume and weights conservative.'**
  String get planNoHistory;

  /// No description provided for @planHistory.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 workout logged in the last 30 days.} other{{n} workouts logged in the last 30 days.}}'**
  String planHistory(int n);

  /// No description provided for @planBestLifts.
  ///
  /// In en, this message translates to:
  /// **'Best recent sets'**
  String get planBestLifts;

  /// No description provided for @planAskFirst.
  ///
  /// In en, this message translates to:
  /// **'If you don’t know my goal (strength, muscle, fat loss or general fitness) or how long each session can last, ask me first in one short message. Once you have it, answer with JSON only.'**
  String get planAskFirst;

  /// No description provided for @backToTop.
  ///
  /// In en, this message translates to:
  /// **'Back to top'**
  String get backToTop;

  /// No description provided for @deleteExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this exercise?'**
  String get deleteExerciseTitle;

  /// No description provided for @deleteExerciseBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be removed from your library and routines. Your past sets are kept.'**
  String deleteExerciseBody(String name);

  /// No description provided for @exportForStravaHint.
  ///
  /// In en, this message translates to:
  /// **'Upload it in a browser at strava.com/upload/select (the Strava app can\'t import files). It shows up as a Weight Training with your sets.'**
  String get exportForStravaHint;

  /// No description provided for @manualStartTime.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get manualStartTime;

  /// No description provided for @manualDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get manualDuration;

  /// No description provided for @manualDurationUnset.
  ///
  /// In en, this message translates to:
  /// **'Add duration'**
  String get manualDurationUnset;

  /// No description provided for @stravaRow.
  ///
  /// In en, this message translates to:
  /// **'Export to Strava'**
  String get stravaRow;

  /// No description provided for @stravaBeta.
  ///
  /// In en, this message translates to:
  /// **'BETA'**
  String get stravaBeta;

  /// No description provided for @stravaIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick a workout to take it to Strava. You get a .fit file: upload it in a browser at strava.com/upload/select and it shows up as a Weight Training with your sets.'**
  String get stravaIntro;

  /// No description provided for @stravaEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workouts to export yet.'**
  String get stravaEmpty;

  /// No description provided for @tapToPause.
  ///
  /// In en, this message translates to:
  /// **'Tap to pause'**
  String get tapToPause;

  /// No description provided for @holdPausedHint.
  ///
  /// In en, this message translates to:
  /// **'Paused · tap to resume'**
  String get holdPausedHint;

  /// No description provided for @finishHoldNow.
  ///
  /// In en, this message translates to:
  /// **'Finish set now'**
  String get finishHoldNow;

  /// No description provided for @barWeightExercise.
  ///
  /// In en, this message translates to:
  /// **'Bar or sled weight'**
  String get barWeightExercise;

  /// No description provided for @barWeightHint.
  ///
  /// In en, this message translates to:
  /// **'Used by the plate calculator'**
  String get barWeightHint;

  /// No description provided for @barWeightCustom.
  ///
  /// In en, this message translates to:
  /// **'Your own · tap to reset'**
  String get barWeightCustom;

  /// No description provided for @groupRename.
  ///
  /// In en, this message translates to:
  /// **'Rename group'**
  String get groupRename;

  /// No description provided for @groupUngroup.
  ///
  /// In en, this message translates to:
  /// **'Remove group, keep routines'**
  String get groupUngroup;

  /// No description provided for @groupDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete group and routines'**
  String get groupDeleteAll;

  /// No description provided for @groupDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String groupDeleteTitle(String name);

  /// No description provided for @groupDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'{count} will be deleted. Your workout history is kept.'**
  String groupDeleteBody(String count);

  /// No description provided for @tplRr.
  ///
  /// In en, this message translates to:
  /// **'The r/bodyweightfitness classic: full body three days a week. Move up a step when it gets easy.'**
  String get tplRr;

  /// No description provided for @levelUpKicker.
  ///
  /// In en, this message translates to:
  /// **'NEXT STEP'**
  String get levelUpKicker;

  /// No description provided for @levelUpBody.
  ///
  /// In en, this message translates to:
  /// **'3×{reps} on {name} two workouts in a row. Ready for the next step?'**
  String levelUpBody(int reps, String name);

  /// No description provided for @levelUpSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap it in {routine}'**
  String levelUpSwap(String routine);

  /// No description provided for @levelUpSee.
  ///
  /// In en, this message translates to:
  /// **'See how it\'s done'**
  String get levelUpSee;

  /// No description provided for @levelUpLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get levelUpLater;

  /// No description provided for @levelUpStay.
  ///
  /// In en, this message translates to:
  /// **'Keep this one'**
  String get levelUpStay;

  /// No description provided for @levelUpSwapped.
  ///
  /// In en, this message translates to:
  /// **'{name} is now in {routine}'**
  String levelUpSwapped(String name, String routine);

  /// No description provided for @levelUpStayed.
  ///
  /// In en, this message translates to:
  /// **'No more step-up tips for this one'**
  String get levelUpStayed;

  /// No description provided for @levelHintsSetting.
  ///
  /// In en, this message translates to:
  /// **'Suggest the next step'**
  String get levelHintsSetting;

  /// No description provided for @heatmapLabelsSetting.
  ///
  /// In en, this message translates to:
  /// **'Days and months on the activity map'**
  String get heatmapLabelsSetting;

  /// No description provided for @rmPercent.
  ///
  /// In en, this message translates to:
  /// **'PERCENTAGE'**
  String get rmPercent;

  /// No description provided for @rmAtPercent.
  ///
  /// In en, this message translates to:
  /// **'{pct} of your max'**
  String rmAtPercent(String pct);

  /// No description provided for @copyWorkout.
  ///
  /// In en, this message translates to:
  /// **'Copy as text'**
  String get copyWorkout;

  /// No description provided for @goalSet.
  ///
  /// In en, this message translates to:
  /// **'Set a goal'**
  String get goalSet;

  /// No description provided for @goalTargetReps.
  ///
  /// In en, this message translates to:
  /// **'TARGET REPS'**
  String get goalTargetReps;

  /// No description provided for @goalToGo.
  ///
  /// In en, this message translates to:
  /// **'{value} to go'**
  String goalToGo(String value);

  /// No description provided for @goalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get goalReached;

  /// No description provided for @goalDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 day left} other{{n} days left}}'**
  String goalDaysLeft(int n);

  /// No description provided for @goalOverdue.
  ///
  /// In en, this message translates to:
  /// **'Past the date'**
  String get goalOverdue;

  /// No description provided for @goalDeadline.
  ///
  /// In en, this message translates to:
  /// **'DEADLINE'**
  String get goalDeadline;

  /// No description provided for @goalNoDeadline.
  ///
  /// In en, this message translates to:
  /// **'No deadline'**
  String get goalNoDeadline;

  /// No description provided for @goalRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove goal'**
  String get goalRemove;

  /// No description provided for @exerciseNameMissing.
  ///
  /// In en, this message translates to:
  /// **'Give it a name'**
  String get exerciseNameMissing;

  /// No description provided for @aliasesLabel.
  ///
  /// In en, this message translates to:
  /// **'Also called (optional)'**
  String get aliasesLabel;

  /// No description provided for @aliasesHint.
  ///
  /// In en, this message translates to:
  /// **'Other names, separated by commas'**
  String get aliasesHint;

  /// No description provided for @alsoCalled.
  ///
  /// In en, this message translates to:
  /// **'Also: {names}'**
  String alsoCalled(String names);

  /// No description provided for @addToRoutine.
  ///
  /// In en, this message translates to:
  /// **'Add to routine'**
  String get addToRoutine;

  /// No description provided for @inRoutines.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Not in any routine yet} one{In 1 routine} other{In {n} routines}}'**
  String inRoutines(int n);

  /// No description provided for @alreadyInRoutine.
  ///
  /// In en, this message translates to:
  /// **'Already in it'**
  String get alreadyInRoutine;

  /// No description provided for @restInRoutine.
  ///
  /// In en, this message translates to:
  /// **'Rest in this routine'**
  String get restInRoutine;

  /// No description provided for @restInRoutineHint.
  ///
  /// In en, this message translates to:
  /// **'Same as the exercise'**
  String get restInRoutineHint;

  /// No description provided for @restInRoutineReset.
  ///
  /// In en, this message translates to:
  /// **'Only here · tap to undo'**
  String get restInRoutineReset;

  /// No description provided for @swapExercise.
  ///
  /// In en, this message translates to:
  /// **'Swap exercise'**
  String get swapExercise;

  /// No description provided for @swapShort.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get swapShort;

  /// No description provided for @swapHint.
  ///
  /// In en, this message translates to:
  /// **'Instead of {name}, only for today. When you finish, you can keep it in the routine.'**
  String swapHint(String name);

  /// No description provided for @swapKeepsDone.
  ///
  /// In en, this message translates to:
  /// **'The sets you already did stay logged; the new one picks up the rest.'**
  String get swapKeepsDone;

  /// No description provided for @swapSameMuscle.
  ///
  /// In en, this message translates to:
  /// **'Same muscle · {muscle}'**
  String swapSameMuscle(String muscle);

  /// No description provided for @swapDoneBefore.
  ///
  /// In en, this message translates to:
  /// **'Done before'**
  String get swapDoneBefore;

  /// No description provided for @multiPlanSettingHint.
  ///
  /// In en, this message translates to:
  /// **'More than one routine on the same weekday'**
  String get multiPlanSettingHint;

  /// No description provided for @levelHintsHint.
  ///
  /// In en, this message translates to:
  /// **'Suggests the harder version'**
  String get levelHintsHint;

  /// No description provided for @focusCardHint.
  ///
  /// In en, this message translates to:
  /// **'Today’s routine, at the top of Home'**
  String get focusCardHint;

  /// No description provided for @gamificationHint.
  ///
  /// In en, this message translates to:
  /// **'Medals, level and celebration'**
  String get gamificationHint;

  /// No description provided for @exerciseSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings for this exercise'**
  String get exerciseSettings;

  /// No description provided for @exerciseSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Rest, progression, warm-up and more'**
  String get exerciseSettingsHint;

  /// No description provided for @appIcon.
  ///
  /// In en, this message translates to:
  /// **'App icon'**
  String get appIcon;

  /// No description provided for @appIconHint.
  ///
  /// In en, this message translates to:
  /// **'How GymMane looks on your home screen'**
  String get appIconHint;

  /// No description provided for @appIconColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get appIconColors;

  /// No description provided for @appIconDesigns.
  ///
  /// In en, this message translates to:
  /// **'Designs'**
  String get appIconDesigns;

  /// No description provided for @appIconNote.
  ///
  /// In en, this message translates to:
  /// **'Your home screen may take a few seconds to show the change.'**
  String get appIconNote;

  /// No description provided for @appIconDefault.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get appIconDefault;

  /// No description provided for @appIconLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appIconLight;

  /// No description provided for @appIconSand.
  ///
  /// In en, this message translates to:
  /// **'Sand'**
  String get appIconSand;

  /// No description provided for @appIconGraphite.
  ///
  /// In en, this message translates to:
  /// **'Graphite'**
  String get appIconGraphite;

  /// No description provided for @appIconSage.
  ///
  /// In en, this message translates to:
  /// **'Sage'**
  String get appIconSage;

  /// No description provided for @appIconNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get appIconNight;

  /// No description provided for @appIconMaterial.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get appIconMaterial;

  /// No description provided for @appIconMedal.
  ///
  /// In en, this message translates to:
  /// **'Medal'**
  String get appIconMedal;

  /// No description provided for @appIconGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get appIconGlass;

  /// No description provided for @appIconStopwatch.
  ///
  /// In en, this message translates to:
  /// **'Stopwatch'**
  String get appIconStopwatch;

  /// No description provided for @appIconMarble.
  ///
  /// In en, this message translates to:
  /// **'Marble'**
  String get appIconMarble;

  /// No description provided for @nfcRow.
  ///
  /// In en, this message translates to:
  /// **'NFC sticker'**
  String get nfcRow;

  /// No description provided for @nfcRowHint.
  ///
  /// In en, this message translates to:
  /// **'Tap your phone on it to see today\'s workout'**
  String get nfcRowHint;

  /// No description provided for @nfcTitle.
  ///
  /// In en, this message translates to:
  /// **'NFC sticker'**
  String get nfcTitle;

  /// No description provided for @nfcSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One sticker for every day of the week'**
  String get nfcSubtitle;

  /// No description provided for @nfcPoint1.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout, ready'**
  String get nfcPoint1;

  /// No description provided for @nfcPoint1Body.
  ///
  /// In en, this message translates to:
  /// **'Tap your phone on it and today\'s routine opens with its exercises. You start it when you are ready.'**
  String get nfcPoint1Body;

  /// No description provided for @nfcPoint2.
  ///
  /// In en, this message translates to:
  /// **'On rest days, it tells you'**
  String get nfcPoint2;

  /// No description provided for @nfcPoint2Body.
  ///
  /// In en, this message translates to:
  /// **'If today is a rest day you will see it, and you can still train if you want.'**
  String get nfcPoint2Body;

  /// No description provided for @nfcPoint3.
  ///
  /// In en, this message translates to:
  /// **'Write it once'**
  String get nfcPoint3;

  /// No description provided for @nfcPoint3Body.
  ///
  /// In en, this message translates to:
  /// **'Change your plan whenever you like: the sticker always opens what is planned for today.'**
  String get nfcPoint3Body;

  /// No description provided for @nfcUse.
  ///
  /// In en, this message translates to:
  /// **'Use the sticker'**
  String get nfcUse;

  /// No description provided for @nfcUseHint.
  ///
  /// In en, this message translates to:
  /// **'When it is off, tapping the sticker does nothing'**
  String get nfcUseHint;

  /// No description provided for @nfcWrite.
  ///
  /// In en, this message translates to:
  /// **'Write a sticker'**
  String get nfcWrite;

  /// No description provided for @nfcOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get nfcOn;

  /// No description provided for @nfcOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get nfcOff;

  /// No description provided for @todayRestBody.
  ///
  /// In en, this message translates to:
  /// **'Resting is part of the plan. Your muscles grow while you recover.'**
  String get todayRestBody;

  /// No description provided for @todayNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get todayNotNow;

  /// No description provided for @nfcWaitTitle.
  ///
  /// In en, this message translates to:
  /// **'Hold the sticker to your phone'**
  String get nfcWaitTitle;

  /// No description provided for @nfcWaitBody.
  ///
  /// In en, this message translates to:
  /// **'Hold it against the back of your phone, near the camera, until it buzzes.'**
  String get nfcWaitBody;

  /// No description provided for @nfcTip.
  ///
  /// In en, this message translates to:
  /// **'Any NTAG213, 215 or 216 sticker works. They are the most common and cost very little.'**
  String get nfcTip;

  /// No description provided for @nfcDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Sticker ready'**
  String get nfcDoneTitle;

  /// No description provided for @nfcDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Stick it where you will see it when you arrive: your gym bag, bottle or locker.'**
  String get nfcDoneBody;

  /// No description provided for @nfcOffTitle.
  ///
  /// In en, this message translates to:
  /// **'NFC is off'**
  String get nfcOffTitle;

  /// No description provided for @nfcOffBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on NFC in your phone settings to write the sticker.'**
  String get nfcOffBody;

  /// No description provided for @nfcOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get nfcOpenSettings;

  /// No description provided for @nfcFailTitle.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t write it'**
  String get nfcFailTitle;

  /// No description provided for @nfcErrLocked.
  ///
  /// In en, this message translates to:
  /// **'This sticker is locked and cannot be written.'**
  String get nfcErrLocked;

  /// No description provided for @nfcErrSmall.
  ///
  /// In en, this message translates to:
  /// **'It doesn\'t fit on this sticker. Use an NTAG213 or bigger.'**
  String get nfcErrSmall;

  /// No description provided for @nfcErrLost.
  ///
  /// In en, this message translates to:
  /// **'The sticker moved before it was done. Hold it still and try again.'**
  String get nfcErrLost;

  /// No description provided for @nfcErrUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This sticker isn\'t supported. Use an NTAG213, 215 or 216.'**
  String get nfcErrUnsupported;

  /// No description provided for @nfcRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get nfcRetry;

  /// No description provided for @raceTitle.
  ///
  /// In en, this message translates to:
  /// **'Against your last session'**
  String get raceTitle;

  /// No description provided for @raceSince.
  ///
  /// In en, this message translates to:
  /// **'Compared with {date}'**
  String raceSince(String date);

  /// No description provided for @raceAhead.
  ///
  /// In en, this message translates to:
  /// **'You\'re ahead'**
  String get raceAhead;

  /// No description provided for @raceBehind.
  ///
  /// In en, this message translates to:
  /// **'Still catching up'**
  String get raceBehind;

  /// No description provided for @raceEven.
  ///
  /// In en, this message translates to:
  /// **'Neck and neck'**
  String get raceEven;

  /// No description provided for @raceToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get raceToday;

  /// No description provided for @raceThen.
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get raceThen;

  /// No description provided for @raceHint.
  ///
  /// In en, this message translates to:
  /// **'Only the same sets are compared: if you have done 2, against your first 2 that day.'**
  String get raceHint;

  /// No description provided for @placeActiveNow.
  ///
  /// In en, this message translates to:
  /// **'You’re here'**
  String get placeActiveNow;

  /// No description provided for @placeTapToUse.
  ///
  /// In en, this message translates to:
  /// **'tap to train here'**
  String get placeTapToUse;

  /// No description provided for @intervalDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get intervalDays;

  /// No description provided for @goalDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{done}/{target} days'**
  String goalDaysShort(int done, int target);

  /// No description provided for @toolNameRpe.
  ///
  /// In en, this message translates to:
  /// **'RPE load'**
  String get toolNameRpe;

  /// No description provided for @toolTitleRpe.
  ///
  /// In en, this message translates to:
  /// **'Load by RPE'**
  String get toolTitleRpe;

  /// No description provided for @toolDescRpe.
  ///
  /// In en, this message translates to:
  /// **'Weight for the effort you want'**
  String get toolDescRpe;

  /// No description provided for @toolNameDots.
  ///
  /// In en, this message translates to:
  /// **'Strength level'**
  String get toolNameDots;

  /// No description provided for @toolTitleDots.
  ///
  /// In en, this message translates to:
  /// **'Strength level (DOTS)'**
  String get toolTitleDots;

  /// No description provided for @toolDescDots.
  ///
  /// In en, this message translates to:
  /// **'Your strength for your bodyweight'**
  String get toolDescDots;

  /// No description provided for @rpeResultHint.
  ///
  /// In en, this message translates to:
  /// **'For {reps} reps at RPE {rpe}'**
  String rpeResultHint(int reps, String rpe);

  /// No description provided for @rpeYourSet.
  ///
  /// In en, this message translates to:
  /// **'A set you just did'**
  String get rpeYourSet;

  /// No description provided for @rpeGoal.
  ///
  /// In en, this message translates to:
  /// **'What you want to do'**
  String get rpeGoal;

  /// No description provided for @rpeOneRmLine.
  ///
  /// In en, this message translates to:
  /// **'Estimated 1RM: {value}'**
  String rpeOneRmLine(String value);

  /// No description provided for @rpeExplain.
  ///
  /// In en, this message translates to:
  /// **'RPE 10 means you couldn’t do one more; 8 means you had two left.'**
  String get rpeExplain;

  /// No description provided for @dotsBestLifts.
  ///
  /// In en, this message translates to:
  /// **'Your best lifts'**
  String get dotsBestLifts;

  /// No description provided for @dotsSquat.
  ///
  /// In en, this message translates to:
  /// **'SQUAT'**
  String get dotsSquat;

  /// No description provided for @dotsBench.
  ///
  /// In en, this message translates to:
  /// **'BENCH PRESS'**
  String get dotsBench;

  /// No description provided for @dotsDeadlift.
  ///
  /// In en, this message translates to:
  /// **'DEADLIFT'**
  String get dotsDeadlift;

  /// No description provided for @dotsTotalLine.
  ///
  /// In en, this message translates to:
  /// **'Total: {value}'**
  String dotsTotalLine(String value);

  /// No description provided for @dotsExplain.
  ///
  /// In en, this message translates to:
  /// **'Compares your strength with anyone’s, whatever they weigh. Use your best single rep, or your estimated 1RM.'**
  String get dotsExplain;

  /// No description provided for @dotsLevel0.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get dotsLevel0;

  /// No description provided for @dotsLevel1.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get dotsLevel1;

  /// No description provided for @dotsLevel2.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get dotsLevel2;

  /// No description provided for @dotsLevel3.
  ///
  /// In en, this message translates to:
  /// **'Very advanced'**
  String get dotsLevel3;

  /// No description provided for @dotsLevel4.
  ///
  /// In en, this message translates to:
  /// **'Elite'**
  String get dotsLevel4;

  /// No description provided for @toolNameWilks.
  ///
  /// In en, this message translates to:
  /// **'Wilks'**
  String get toolNameWilks;

  /// No description provided for @toolTitleWilks.
  ///
  /// In en, this message translates to:
  /// **'Wilks score'**
  String get toolTitleWilks;

  /// No description provided for @toolDescWilks.
  ///
  /// In en, this message translates to:
  /// **'The classic powerlifting score'**
  String get toolDescWilks;

  /// No description provided for @wilksExplain.
  ///
  /// In en, this message translates to:
  /// **'The classic powerlifting formula. DOTS replaced it in 2020, but many meets and rankings still use it.'**
  String get wilksExplain;

  /// No description provided for @toolNameFfmi.
  ///
  /// In en, this message translates to:
  /// **'FFMI'**
  String get toolNameFfmi;

  /// No description provided for @toolTitleFfmi.
  ///
  /// In en, this message translates to:
  /// **'Fat-free mass index'**
  String get toolTitleFfmi;

  /// No description provided for @toolDescFfmi.
  ///
  /// In en, this message translates to:
  /// **'How much muscle for your height'**
  String get toolDescFfmi;

  /// No description provided for @ffmiBodyFat.
  ///
  /// In en, this message translates to:
  /// **'BODY FAT'**
  String get ffmiBodyFat;

  /// No description provided for @ffmiLeanLine.
  ///
  /// In en, this message translates to:
  /// **'Lean mass: {value}'**
  String ffmiLeanLine(String value);

  /// No description provided for @ffmiExplain.
  ///
  /// In en, this message translates to:
  /// **'Like BMI, but without the fat: it only counts your lean mass. Adjusted to your height so tall and short people compare fairly.'**
  String get ffmiExplain;

  /// No description provided for @ffmiLevel0.
  ///
  /// In en, this message translates to:
  /// **'Below average'**
  String get ffmiLevel0;

  /// No description provided for @ffmiLevel1.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get ffmiLevel1;

  /// No description provided for @ffmiLevel2.
  ///
  /// In en, this message translates to:
  /// **'Above average'**
  String get ffmiLevel2;

  /// No description provided for @ffmiLevel3.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get ffmiLevel3;

  /// No description provided for @ffmiLevel4.
  ///
  /// In en, this message translates to:
  /// **'Exceptional'**
  String get ffmiLevel4;

  /// No description provided for @rpeEffortLabel.
  ///
  /// In en, this message translates to:
  /// **'Effort (RPE)'**
  String get rpeEffortLabel;

  /// No description provided for @restRowHint.
  ///
  /// In en, this message translates to:
  /// **'Between sets, unless the exercise has its own'**
  String get restRowHint;

  /// No description provided for @effortRowHint.
  ///
  /// In en, this message translates to:
  /// **'Log RPE or RIR on each set'**
  String get effortRowHint;

  /// No description provided for @countdownHint.
  ///
  /// In en, this message translates to:
  /// **'3, 2, 1 before the first set'**
  String get countdownHint;

  /// No description provided for @keepScreenOnHint.
  ///
  /// In en, this message translates to:
  /// **'The screen stays on while you train'**
  String get keepScreenOnHint;

  /// No description provided for @librePodsHrmSetting.
  ///
  /// In en, this message translates to:
  /// **'Control AirPods heart rate with LibrePods'**
  String get librePodsHrmSetting;

  /// No description provided for @librePodsHrmHint.
  ///
  /// In en, this message translates to:
  /// **'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end'**
  String get librePodsHrmHint;

  /// No description provided for @librePodsHrmMissing.
  ///
  /// In en, this message translates to:
  /// **'LibrePods isn\'t installed, so this does nothing yet'**
  String get librePodsHrmMissing;

  /// No description provided for @demoSizeRowHint.
  ///
  /// In en, this message translates to:
  /// **'The exercise drawing during the workout'**
  String get demoSizeRowHint;

  /// No description provided for @demoLoopRowHint.
  ///
  /// In en, this message translates to:
  /// **'Whether the animation repeats or stops'**
  String get demoLoopRowHint;

  /// No description provided for @trainReminderRowHint.
  ///
  /// In en, this message translates to:
  /// **'A nudge on the days you train'**
  String get trainReminderRowHint;

  /// No description provided for @alarmSoundRowHint.
  ///
  /// In en, this message translates to:
  /// **'What plays when the rest ends'**
  String get alarmSoundRowHint;

  /// No description provided for @alarmStyleRowHint.
  ///
  /// In en, this message translates to:
  /// **'Whether it rings in silent mode'**
  String get alarmStyleRowHint;

  /// No description provided for @recommendedRowHint.
  ///
  /// In en, this message translates to:
  /// **'Exercises we suggest on Home'**
  String get recommendedRowHint;

  /// No description provided for @weightStepSetting.
  ///
  /// In en, this message translates to:
  /// **'Weight step'**
  String get weightStepSetting;

  /// No description provided for @weightStepHint.
  ///
  /// In en, this message translates to:
  /// **'What the − and + buttons add'**
  String get weightStepHint;

  /// No description provided for @prBestWorkout.
  ///
  /// In en, this message translates to:
  /// **'Best workout'**
  String get prBestWorkout;

  /// No description provided for @mergeExercise.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get mergeExercise;

  /// No description provided for @mergeExerciseInto.
  ///
  /// In en, this message translates to:
  /// **'Merge {name} into…'**
  String mergeExerciseInto(String name);

  /// No description provided for @mergeExerciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge exercises?'**
  String get mergeExerciseTitle;

  /// No description provided for @mergeExerciseBody.
  ///
  /// In en, this message translates to:
  /// **'All the history of \"{from}\" moves to \"{to}\". \"{from}\" stays in your library. This can\'t be undone.'**
  String mergeExerciseBody(String from, String to);

  /// No description provided for @mergedToast.
  ///
  /// In en, this message translates to:
  /// **'History merged'**
  String get mergedToast;

  /// No description provided for @nutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutrition;

  /// No description provided for @nutritionHomeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Water, protein and calories'**
  String get nutritionHomeEmpty;

  /// No description provided for @nutritionHomeDetail.
  ///
  /// In en, this message translates to:
  /// **'{energy} · {protein} g protein'**
  String nutritionHomeDetail(String energy, int protein);

  /// No description provided for @nutritionToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get nutritionToday;

  /// No description provided for @nutritionYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get nutritionYesterday;

  /// No description provided for @nutritionGoals.
  ///
  /// In en, this message translates to:
  /// **'Daily goals'**
  String get nutritionGoals;

  /// No description provided for @kcalLabel.
  ///
  /// In en, this message translates to:
  /// **'CALORIES'**
  String get kcalLabel;

  /// No description provided for @kcalOver.
  ///
  /// In en, this message translates to:
  /// **'over'**
  String get kcalOver;

  /// No description provided for @waterLabel.
  ///
  /// In en, this message translates to:
  /// **'WATER'**
  String get waterLabel;

  /// No description provided for @waterDone.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get waterDone;

  /// No description provided for @waterCustom.
  ///
  /// In en, this message translates to:
  /// **'Other amount'**
  String get waterCustom;

  /// No description provided for @glassSize.
  ///
  /// In en, this message translates to:
  /// **'Glass size'**
  String get glassSize;

  /// No description provided for @supplementsLabel.
  ///
  /// In en, this message translates to:
  /// **'SUPPLEMENTS'**
  String get supplementsLabel;

  /// No description provided for @supplementsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap one to add it, or + for your own.'**
  String get supplementsEmpty;

  /// No description provided for @addSupplement.
  ///
  /// In en, this message translates to:
  /// **'New supplement'**
  String get addSupplement;

  /// No description provided for @supplementNameHint.
  ///
  /// In en, this message translates to:
  /// **'Creatine, vitamin D…'**
  String get supplementNameHint;

  /// No description provided for @removeSupplementTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String removeSupplementTitle(String name);

  /// No description provided for @removeSupplementBody.
  ///
  /// In en, this message translates to:
  /// **'The days you marked it as taken go with it.'**
  String get removeSupplementBody;

  /// No description provided for @suppCreatine.
  ///
  /// In en, this message translates to:
  /// **'Creatine'**
  String get suppCreatine;

  /// No description provided for @suppVitaminD.
  ///
  /// In en, this message translates to:
  /// **'Vitamin D'**
  String get suppVitaminD;

  /// No description provided for @suppOmega3.
  ///
  /// In en, this message translates to:
  /// **'Omega-3'**
  String get suppOmega3;

  /// No description provided for @suppMagnesium.
  ///
  /// In en, this message translates to:
  /// **'Magnesium'**
  String get suppMagnesium;

  /// No description provided for @suppMultivitamin.
  ///
  /// In en, this message translates to:
  /// **'Multivitamin'**
  String get suppMultivitamin;

  /// No description provided for @suppCaffeine.
  ///
  /// In en, this message translates to:
  /// **'Caffeine'**
  String get suppCaffeine;

  /// No description provided for @myFoods.
  ///
  /// In en, this message translates to:
  /// **'My foods'**
  String get myFoods;

  /// No description provided for @newFood.
  ///
  /// In en, this message translates to:
  /// **'New food'**
  String get newFood;

  /// No description provided for @editFood.
  ///
  /// In en, this message translates to:
  /// **'Edit food'**
  String get editFood;

  /// No description provided for @foodNameHint.
  ///
  /// In en, this message translates to:
  /// **'Whey protein, oats, bread…'**
  String get foodNameHint;

  /// No description provided for @servingLabel.
  ///
  /// In en, this message translates to:
  /// **'SERVING'**
  String get servingLabel;

  /// No description provided for @servingHint.
  ///
  /// In en, this message translates to:
  /// **'1 scoop · 30 g'**
  String get servingHint;

  /// No description provided for @perServing.
  ///
  /// In en, this message translates to:
  /// **'PER SERVING'**
  String get perServing;

  /// No description provided for @servingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Servings'**
  String get servingsLabel;

  /// No description provided for @foodPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'On a plain background it turns into a sticker.'**
  String get foodPhotoHint;

  /// No description provided for @cutoutWorking.
  ///
  /// In en, this message translates to:
  /// **'Cutting out…'**
  String get cutoutWorking;

  /// No description provided for @cutoutTry.
  ///
  /// In en, this message translates to:
  /// **'Cut out'**
  String get cutoutTry;

  /// No description provided for @cutoutKeep.
  ///
  /// In en, this message translates to:
  /// **'Whole photo'**
  String get cutoutKeep;

  /// No description provided for @deleteFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String deleteFoodTitle(String name);

  /// No description provided for @deleteFoodBody.
  ///
  /// In en, this message translates to:
  /// **'It leaves your foods. What you already logged stays.'**
  String get deleteFoodBody;

  /// No description provided for @mealBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealLunch;

  /// No description provided for @mealDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealDinner;

  /// No description provided for @mealSnacks.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get mealSnacks;

  /// No description provided for @nothingLogged.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet.'**
  String get nothingLogged;

  /// No description provided for @addToMeal.
  ///
  /// In en, this message translates to:
  /// **'Add to {meal}'**
  String addToMeal(String meal);

  /// No description provided for @quickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get quickAdd;

  /// No description provided for @quickAddHint.
  ///
  /// In en, this message translates to:
  /// **'Just the numbers, without saving a food.'**
  String get quickAddHint;

  /// No description provided for @quickAddName.
  ///
  /// In en, this message translates to:
  /// **'What was it? (optional)'**
  String get quickAddName;

  /// No description provided for @logFood.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get logFood;

  /// No description provided for @loggedToast.
  ///
  /// In en, this message translates to:
  /// **'Added to {meal}'**
  String loggedToast(String meal);

  /// No description provided for @entryRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get entryRemoved;

  /// No description provided for @goalsFromProfile.
  ///
  /// In en, this message translates to:
  /// **'Calculate from my profile'**
  String get goalsFromProfile;

  /// No description provided for @goalsFromProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Calories from your profile, 1.8 g of protein and 35 ml of water per kg of bodyweight.'**
  String get goalsFromProfileHint;

  /// No description provided for @kcalEaten.
  ///
  /// In en, this message translates to:
  /// **'Eaten'**
  String get kcalEaten;

  /// No description provided for @kcalRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get kcalRemaining;

  /// No description provided for @waterTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the glass: + {amount}'**
  String waterTapHint(String amount);

  /// No description provided for @shakeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap to pick your shake'**
  String get shakeEmpty;

  /// No description provided for @shakeTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap: + {name}'**
  String shakeTapHint(String name);

  /// No description provided for @shakePick.
  ///
  /// In en, this message translates to:
  /// **'Your shake'**
  String get shakePick;

  /// No description provided for @shakePickHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the shaker and it gets logged in one go.'**
  String get shakePickHint;

  /// No description provided for @proteinLetter.
  ///
  /// In en, this message translates to:
  /// **'P'**
  String get proteinLetter;

  /// No description provided for @carbsLetter.
  ///
  /// In en, this message translates to:
  /// **'C'**
  String get carbsLetter;

  /// No description provided for @fatLetter.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get fatLetter;

  /// No description provided for @addBurnedLabel.
  ///
  /// In en, this message translates to:
  /// **'Add burned calories'**
  String get addBurnedLabel;

  /// No description provided for @addBurnedHint.
  ///
  /// In en, this message translates to:
  /// **'Your goal already counts your usual activity. Turn this on only if you set yourself as sedentary: it adds what each workout burns on top of resting.'**
  String get addBurnedHint;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @amountIn.
  ///
  /// In en, this message translates to:
  /// **'Amount ({unit})'**
  String amountIn(String unit);

  /// No description provided for @bodyweightLabel.
  ///
  /// In en, this message translates to:
  /// **'Bodyweight'**
  String get bodyweightLabel;

  /// No description provided for @copiedMealToast.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 food copied} other{{count} foods copied}}'**
  String copiedMealToast(int count);

  /// No description provided for @deleteSavedMealBody.
  ///
  /// In en, this message translates to:
  /// **'What you already logged stays as it is.'**
  String get deleteSavedMealBody;

  /// No description provided for @fiberLabel.
  ///
  /// In en, this message translates to:
  /// **'Fiber'**
  String get fiberLabel;

  /// No description provided for @sugarLabel.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get sugarLabel;

  /// No description provided for @sodiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get sodiumLabel;

  /// No description provided for @foodDatabase.
  ///
  /// In en, this message translates to:
  /// **'Food database'**
  String get foodDatabase;

  /// No description provided for @kcalBurned.
  ///
  /// In en, this message translates to:
  /// **'Burned'**
  String get kcalBurned;

  /// No description provided for @mealOptions.
  ///
  /// In en, this message translates to:
  /// **'Meal options'**
  String get mealOptions;

  /// No description provided for @moreNutrients.
  ///
  /// In en, this message translates to:
  /// **'Fiber, sugar and sodium'**
  String get moreNutrients;

  /// No description provided for @ofGoal.
  ///
  /// In en, this message translates to:
  /// **'of {goal} {unit}'**
  String ofGoal(int goal, String unit);

  /// No description provided for @per100.
  ///
  /// In en, this message translates to:
  /// **'per 100 {unit}'**
  String per100(String unit);

  /// No description provided for @perServingShort.
  ///
  /// In en, this message translates to:
  /// **'per serving'**
  String get perServingShort;

  /// No description provided for @foodCategory.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY'**
  String get foodCategory;

  /// No description provided for @portionUnit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 piece} other{{count} pieces}}'**
  String portionUnit(int count);

  /// No description provided for @portionSlice.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 slice} other{{count} slices}}'**
  String portionSlice(int count);

  /// No description provided for @portionScoop.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 scoop} other{{count} scoops}}'**
  String portionScoop(int count);

  /// No description provided for @portionTbsp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 tbsp} other{{count} tbsp}}'**
  String portionTbsp(int count);

  /// No description provided for @portionTsp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 tsp} other{{count} tsp}}'**
  String portionTsp(int count);

  /// No description provided for @portionCup.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 cup} other{{count} cups}}'**
  String portionCup(int count);

  /// No description provided for @portionGlass.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 glass} other{{count} glasses}}'**
  String portionGlass(int count);

  /// No description provided for @recentFoods.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recentFoods;

  /// No description provided for @recipeItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 food} other{{count} foods}}'**
  String recipeItems(int count);

  /// No description provided for @renameLabel.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameLabel;

  /// No description provided for @repeatFrom.
  ///
  /// In en, this message translates to:
  /// **'Repeat from'**
  String get repeatFrom;

  /// No description provided for @repeatNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged for this meal on other days yet.'**
  String get repeatNone;

  /// No description provided for @restDayGoals.
  ///
  /// In en, this message translates to:
  /// **'Different goals on rest days'**
  String get restDayGoals;

  /// No description provided for @trainingDays.
  ///
  /// In en, this message translates to:
  /// **'Training days'**
  String get trainingDays;

  /// No description provided for @restDays.
  ///
  /// In en, this message translates to:
  /// **'Rest days'**
  String get restDays;

  /// No description provided for @trainingDay.
  ///
  /// In en, this message translates to:
  /// **'Training day'**
  String get trainingDay;

  /// No description provided for @saveAsMeal.
  ///
  /// In en, this message translates to:
  /// **'Save as a meal'**
  String get saveAsMeal;

  /// No description provided for @savedMealNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Usual breakfast'**
  String get savedMealNameHint;

  /// No description provided for @savedMealToast.
  ///
  /// In en, this message translates to:
  /// **'Meal saved'**
  String get savedMealToast;

  /// No description provided for @savedMeals.
  ///
  /// In en, this message translates to:
  /// **'Saved meals'**
  String get savedMeals;

  /// No description provided for @searchFoodsHint.
  ///
  /// In en, this message translates to:
  /// **'Search foods'**
  String get searchFoodsHint;

  /// No description provided for @searchFoodsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Search over 500 foods with photos, or add your own.'**
  String get searchFoodsEmpty;

  /// No description provided for @searchFoodsNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for \"{query}\". Create it as your own food.'**
  String searchFoodsNone(String query);

  /// No description provided for @servingWeight.
  ///
  /// In en, this message translates to:
  /// **'GRAMS'**
  String get servingWeight;

  /// No description provided for @weekAverage.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get weekAverage;

  /// No description provided for @weekAvgEnergy.
  ///
  /// In en, this message translates to:
  /// **'Daily average'**
  String get weekAvgEnergy;

  /// No description provided for @weekAvgProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein per day'**
  String get weekAvgProtein;

  /// No description provided for @weekEnergyOnTarget.
  ///
  /// In en, this message translates to:
  /// **'Calories on target'**
  String get weekEnergyOnTarget;

  /// No description provided for @weekProteinOnTarget.
  ///
  /// In en, this message translates to:
  /// **'Protein on target'**
  String get weekProteinOnTarget;

  /// No description provided for @weekProteinAvg.
  ///
  /// In en, this message translates to:
  /// **'{grams} g protein a day'**
  String weekProteinAvg(int grams);

  /// No description provided for @weekDaysOnTarget.
  ///
  /// In en, this message translates to:
  /// **'{met} of {days} days on target'**
  String weekDaysOnTarget(int met, int days);

  /// No description provided for @weekLoggedDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 day logged} other{{count} days logged}}'**
  String weekLoggedDays(int count);

  /// No description provided for @weekNoData.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet'**
  String get weekNoData;

  /// No description provided for @weekOnTargetHint.
  ///
  /// In en, this message translates to:
  /// **'On target: calories within 10% of the goal and at least 90% of the protein.'**
  String get weekOnTargetHint;

  /// No description provided for @weightGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal weight'**
  String get weightGoalLabel;

  /// No description provided for @weightGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal weight ({unit})'**
  String weightGoalTitle(String unit);

  /// No description provided for @weightGoalLine.
  ///
  /// In en, this message translates to:
  /// **'Goal {weight}'**
  String weightGoalLine(String weight);

  /// No description provided for @weightGoalNone.
  ///
  /// In en, this message translates to:
  /// **'Hold to set a goal'**
  String get weightGoalNone;

  /// No description provided for @weightGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get weightGoalReached;

  /// No description provided for @weightToLose.
  ///
  /// In en, this message translates to:
  /// **'{weight} to lose'**
  String weightToLose(String weight);

  /// No description provided for @weightToGain.
  ///
  /// In en, this message translates to:
  /// **'{weight} to gain'**
  String weightToGain(String weight);

  /// No description provided for @aminoHis.
  ///
  /// In en, this message translates to:
  /// **'histidine'**
  String get aminoHis;

  /// No description provided for @aminoIle.
  ///
  /// In en, this message translates to:
  /// **'isoleucine'**
  String get aminoIle;

  /// No description provided for @aminoLeu.
  ///
  /// In en, this message translates to:
  /// **'leucine'**
  String get aminoLeu;

  /// No description provided for @aminoLys.
  ///
  /// In en, this message translates to:
  /// **'lysine'**
  String get aminoLys;

  /// No description provided for @aminoSaa.
  ///
  /// In en, this message translates to:
  /// **'methionine'**
  String get aminoSaa;

  /// No description provided for @aminoAaa.
  ///
  /// In en, this message translates to:
  /// **'phenylalanine'**
  String get aminoAaa;

  /// No description provided for @aminoThr.
  ///
  /// In en, this message translates to:
  /// **'threonine'**
  String get aminoThr;

  /// No description provided for @aminoTrp.
  ///
  /// In en, this message translates to:
  /// **'tryptophan'**
  String get aminoTrp;

  /// No description provided for @aminoVal.
  ///
  /// In en, this message translates to:
  /// **'valine'**
  String get aminoVal;

  /// No description provided for @animalProtein.
  ///
  /// In en, this message translates to:
  /// **'Animal protein'**
  String get animalProtein;

  /// No description provided for @proteinQuality.
  ///
  /// In en, this message translates to:
  /// **'Protein quality'**
  String get proteinQuality;

  /// No description provided for @qualityComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get qualityComplete;

  /// No description provided for @qualityAlmost.
  ///
  /// In en, this message translates to:
  /// **'Almost complete'**
  String get qualityAlmost;

  /// No description provided for @qualityIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete'**
  String get qualityIncomplete;

  /// No description provided for @qualityNoData.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get qualityNoData;

  /// No description provided for @qualityNoDataHint.
  ///
  /// In en, this message translates to:
  /// **'Log foods from the database to see your amino acids.'**
  String get qualityNoDataHint;

  /// No description provided for @qualityAllCovered.
  ///
  /// In en, this message translates to:
  /// **'All nine essential amino acids are covered.'**
  String get qualityAllCovered;

  /// No description provided for @qualityLimiting.
  ///
  /// In en, this message translates to:
  /// **'Short on {amino}. Pair it with foods rich in it.'**
  String qualityLimiting(String amino);

  /// No description provided for @qualityCoverage.
  ///
  /// In en, this message translates to:
  /// **'Based on {pct}% of your protein: your own foods have no amino acid data.'**
  String qualityCoverage(int pct);

  /// No description provided for @fatTypes.
  ///
  /// In en, this message translates to:
  /// **'Fat types'**
  String get fatTypes;

  /// No description provided for @fatSaturated.
  ///
  /// In en, this message translates to:
  /// **'Saturated'**
  String get fatSaturated;

  /// No description provided for @fatMono.
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get fatMono;

  /// No description provided for @fatPoly.
  ///
  /// In en, this message translates to:
  /// **'Poly'**
  String get fatPoly;

  /// No description provided for @satLimitLine.
  ///
  /// In en, this message translates to:
  /// **'Saturated {grams} g of {limit} g max (10% of calories)'**
  String satLimitLine(String grams, int limit);

  /// No description provided for @sugarSodium.
  ///
  /// In en, this message translates to:
  /// **'Sugar and sodium'**
  String get sugarSodium;

  /// No description provided for @shakeCard.
  ///
  /// In en, this message translates to:
  /// **'Protein shake'**
  String get shakeCard;

  /// No description provided for @mealOther.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get mealOther;

  /// No description provided for @mealAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a meal'**
  String get mealAdd;

  /// No description provided for @mealAddHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Pre-workout'**
  String get mealAddHint;

  /// No description provided for @mealsOfDay.
  ///
  /// In en, this message translates to:
  /// **'Meals of the day'**
  String get mealsOfDay;

  /// No description provided for @mealsHint.
  ///
  /// In en, this message translates to:
  /// **'Create as many as you want. Removing one moves what you logged in it to the one above.'**
  String get mealsHint;

  /// No description provided for @trackersTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get trackersTitle;

  /// No description provided for @trackersHint.
  ///
  /// In en, this message translates to:
  /// **'Show only what you want to track.'**
  String get trackersHint;

  /// No description provided for @trackersDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily summary'**
  String get trackersDaily;

  /// No description provided for @trackersDetail.
  ///
  /// In en, this message translates to:
  /// **'In detail'**
  String get trackersDetail;

  /// No description provided for @trackersCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get trackersCards;

  /// No description provided for @prepTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal prep'**
  String get prepTitle;

  /// No description provided for @prepNewShort.
  ///
  /// In en, this message translates to:
  /// **'New batch'**
  String get prepNewShort;

  /// No description provided for @prepNew.
  ///
  /// In en, this message translates to:
  /// **'New batch'**
  String get prepNew;

  /// No description provided for @prepEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit batch'**
  String get prepEdit;

  /// No description provided for @prepHint.
  ///
  /// In en, this message translates to:
  /// **'Log the whole pot once, then eat it bit by bit.'**
  String get prepHint;

  /// No description provided for @prepEmpty.
  ///
  /// In en, this message translates to:
  /// **'Cooked a big batch? Log it once and then just say how much of what is left you ate.'**
  String get prepEmpty;

  /// No description provided for @prepNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Chicken and rice'**
  String get prepNameHint;

  /// No description provided for @prepDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Batch'**
  String get prepDefaultName;

  /// No description provided for @prepIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get prepIngredients;

  /// No description provided for @prepAddIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get prepAddIngredient;

  /// No description provided for @prepCookedWeight.
  ///
  /// In en, this message translates to:
  /// **'COOKED WEIGHT'**
  String get prepCookedWeight;

  /// No description provided for @prepCookedHint.
  ///
  /// In en, this message translates to:
  /// **'Weigh the pot once cooked for exact numbers. Empty uses the raw total ({grams} g).'**
  String prepCookedHint(String grams);

  /// No description provided for @prepNeedWeight.
  ///
  /// In en, this message translates to:
  /// **'Add the cooked weight: some ingredients have no grams.'**
  String get prepNeedWeight;

  /// No description provided for @prepLeftOf.
  ///
  /// In en, this message translates to:
  /// **'{left} left of {total}'**
  String prepLeftOf(String left, String total);

  /// No description provided for @prepOfWhatsLeft.
  ///
  /// In en, this message translates to:
  /// **'% of what is left'**
  String get prepOfWhatsLeft;

  /// No description provided for @prepAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get prepAll;

  /// No description provided for @prepLogAmount.
  ///
  /// In en, this message translates to:
  /// **'Log {grams}'**
  String prepLogAmount(String grams);

  /// No description provided for @prepWeighLeft.
  ///
  /// In en, this message translates to:
  /// **'Weigh what is left'**
  String get prepWeighLeft;

  /// No description provided for @prepFinished.
  ///
  /// In en, this message translates to:
  /// **'This batch is finished.'**
  String get prepFinished;

  /// No description provided for @approxValues.
  ///
  /// In en, this message translates to:
  /// **'Approximate'**
  String get approxValues;

  /// No description provided for @editValues.
  ///
  /// In en, this message translates to:
  /// **'Edit values'**
  String get editValues;

  /// No description provided for @editValuesHint.
  ///
  /// In en, this message translates to:
  /// **'Only changes this entry. To fix the food for next time, edit it from My foods.'**
  String get editValuesHint;

  /// No description provided for @editLibraryHint.
  ///
  /// In en, this message translates to:
  /// **'Saved as your own food, with the same photo'**
  String get editLibraryHint;

  /// No description provided for @per100Line.
  ///
  /// In en, this message translates to:
  /// **'{energy} per 100 {unit}'**
  String per100Line(String energy, String unit);

  /// No description provided for @rawLabel.
  ///
  /// In en, this message translates to:
  /// **'Raw'**
  String get rawLabel;

  /// No description provided for @cookedLabel.
  ///
  /// In en, this message translates to:
  /// **'Cooked'**
  String get cookedLabel;

  /// No description provided for @rawHint.
  ///
  /// In en, this message translates to:
  /// **'Weight before cooking'**
  String get rawHint;

  /// No description provided for @cookedHint.
  ///
  /// In en, this message translates to:
  /// **'Weight once cooked (×{factor} the raw weight)'**
  String cookedHint(String factor);

  /// No description provided for @servingsUnit.
  ///
  /// In en, this message translates to:
  /// **'servings'**
  String get servingsUnit;

  /// No description provided for @logAmount.
  ///
  /// In en, this message translates to:
  /// **'Log · {energy}'**
  String logAmount(String energy);

  /// No description provided for @catFruit.
  ///
  /// In en, this message translates to:
  /// **'Fruit'**
  String get catFruit;

  /// No description provided for @catVeg.
  ///
  /// In en, this message translates to:
  /// **'Veggies'**
  String get catVeg;

  /// No description provided for @catMeat.
  ///
  /// In en, this message translates to:
  /// **'Meat'**
  String get catMeat;

  /// No description provided for @catFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get catFish;

  /// No description provided for @catEgg.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get catEgg;

  /// No description provided for @catDairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get catDairy;

  /// No description provided for @catGrain.
  ///
  /// In en, this message translates to:
  /// **'Grains'**
  String get catGrain;

  /// No description provided for @catBakery.
  ///
  /// In en, this message translates to:
  /// **'Bakery'**
  String get catBakery;

  /// No description provided for @catLegume.
  ///
  /// In en, this message translates to:
  /// **'Legumes'**
  String get catLegume;

  /// No description provided for @catNut.
  ///
  /// In en, this message translates to:
  /// **'Nuts'**
  String get catNut;

  /// No description provided for @catOil.
  ///
  /// In en, this message translates to:
  /// **'Oils'**
  String get catOil;

  /// No description provided for @catPantry.
  ///
  /// In en, this message translates to:
  /// **'Pantry'**
  String get catPantry;

  /// No description provided for @catDrink.
  ///
  /// In en, this message translates to:
  /// **'Drinks'**
  String get catDrink;

  /// No description provided for @catSauce.
  ///
  /// In en, this message translates to:
  /// **'Sauces'**
  String get catSauce;

  /// No description provided for @catSpice.
  ///
  /// In en, this message translates to:
  /// **'Spices'**
  String get catSpice;

  /// No description provided for @searchFoodsPrompt.
  ///
  /// In en, this message translates to:
  /// **'What did you eat?'**
  String get searchFoodsPrompt;

  /// No description provided for @shelfEmpty.
  ///
  /// In en, this message translates to:
  /// **'Search a food or take a photo of yours: the ones you log most will show up here.'**
  String get shelfEmpty;

  /// No description provided for @repeatEntry.
  ///
  /// In en, this message translates to:
  /// **'Log again'**
  String get repeatEntry;

  /// No description provided for @notifSuppChannel.
  ///
  /// In en, this message translates to:
  /// **'Supplements'**
  String get notifSuppChannel;

  /// No description provided for @notifSuppChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder to take your supplements'**
  String get notifSuppChannelWhy;

  /// No description provided for @energySplit.
  ///
  /// In en, this message translates to:
  /// **'Where the calories come from'**
  String get energySplit;

  /// No description provided for @typicalServing.
  ///
  /// In en, this message translates to:
  /// **'Typical serving'**
  String get typicalServing;

  /// No description provided for @cookedYieldLine.
  ///
  /// In en, this message translates to:
  /// **'Weighs {factor}× its raw weight'**
  String cookedYieldLine(String factor);

  /// No description provided for @readyDishes.
  ///
  /// In en, this message translates to:
  /// **'Dishes'**
  String get readyDishes;

  /// No description provided for @weightLastLine.
  ///
  /// In en, this message translates to:
  /// **'Last weigh-in {weight}'**
  String weightLastLine(String weight);

  /// No description provided for @proteinAnimalShort.
  ///
  /// In en, this message translates to:
  /// **'Animal'**
  String get proteinAnimalShort;

  /// No description provided for @proteinPlantShort.
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get proteinPlantShort;

  /// No description provided for @kcalFromMacros.
  ///
  /// In en, this message translates to:
  /// **'These macros add up to about {value}'**
  String kcalFromMacros(String value);

  /// No description provided for @useValue.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get useValue;

  /// No description provided for @suppRowHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to mark · hold for details'**
  String get suppRowHint;

  /// No description provided for @suppPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get suppPhoto;

  /// No description provided for @suppDose.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get suppDose;

  /// No description provided for @suppDoseHint.
  ///
  /// In en, this message translates to:
  /// **'5 g, 2 capsules…'**
  String get suppDoseHint;

  /// No description provided for @suppRemind.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get suppRemind;

  /// No description provided for @mealPlanDefault.
  ///
  /// In en, this message translates to:
  /// **'Plan {n}'**
  String mealPlanDefault(int n);

  /// No description provided for @mealPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal plans'**
  String get mealPlansTitle;

  /// No description provided for @mealPlanNew.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get mealPlanNew;

  /// No description provided for @fromPlan.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String fromPlan(String name);

  /// No description provided for @logPlan.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get logPlan;

  /// No description provided for @planFromDay.
  ///
  /// In en, this message translates to:
  /// **'Copy this day'**
  String get planFromDay;

  /// No description provided for @planNewHint.
  ///
  /// In en, this message translates to:
  /// **'Plan your days like your routines, then log a whole meal with one tap.'**
  String get planNewHint;

  /// No description provided for @planLogDay.
  ///
  /// In en, this message translates to:
  /// **'Log the empty meals'**
  String get planLogDay;

  /// No description provided for @planLogged.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 food logged} other{{n} foods logged}}'**
  String planLogged(int n);

  /// No description provided for @planNoPlan.
  ///
  /// In en, this message translates to:
  /// **'No plan'**
  String get planNoPlan;

  /// No description provided for @planWeekHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to give it a plan.'**
  String get planWeekHint;

  /// No description provided for @planDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get planDuplicate;

  /// No description provided for @planDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String planDeleteTitle(String name);

  /// No description provided for @planDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Your logged days stay as they are.'**
  String get planDeleteBody;

  /// No description provided for @sectionBeta.
  ///
  /// In en, this message translates to:
  /// **'Beta'**
  String get sectionBeta;

  /// No description provided for @nutritionBeta.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutritionBeta;

  /// No description provided for @nutritionBetaHint.
  ///
  /// In en, this message translates to:
  /// **'Meals, water and supplements'**
  String get nutritionBetaHint;

  /// No description provided for @nutritionAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About Nutrition'**
  String get nutritionAboutTitle;

  /// No description provided for @nutritionAboutSub.
  ///
  /// In en, this message translates to:
  /// **'What it is, and what it will never be.'**
  String get nutritionAboutSub;

  /// No description provided for @nutritionAboutWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'Part of your training'**
  String get nutritionAboutWhatTitle;

  /// No description provided for @nutritionAboutWhat.
  ///
  /// In en, this message translates to:
  /// **'A simple way to log meals, water, protein and supplements right next to your workouts. GymMane is a gym app first: Nutrition is here so you can keep everything in one place, not to replace a dedicated diet app.'**
  String get nutritionAboutWhat;

  /// No description provided for @nutritionAboutScanTitle.
  ///
  /// In en, this message translates to:
  /// **'No scanning, ever'**
  String get nutritionAboutScanTitle;

  /// No description provided for @nutritionAboutScan.
  ///
  /// In en, this message translates to:
  /// **'Scanning a barcode and having every detail filled in for you would be handy. But it needs the internet and a huge online food database, and what you eat ends up on someone else\'s servers. That data shows when you eat, what you eat and how you look after your body, and it can be used for advertising or passed on to big companies. That\'s why there\'s no scanner, and there won\'t be one.'**
  String get nutritionAboutScan;

  /// No description provided for @nutritionAboutLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Everything on your phone'**
  String get nutritionAboutLocalTitle;

  /// No description provided for @nutritionAboutLocal.
  ///
  /// In en, this message translates to:
  /// **'More than 500 foods with photos come inside the app. You can add your own, change their photos and edit their values. It all stays on your phone, like the rest of GymMane.'**
  String get nutritionAboutLocal;

  /// No description provided for @nutritionAboutBetaTitle.
  ///
  /// In en, this message translates to:
  /// **'Still in beta'**
  String get nutritionAboutBetaTitle;

  /// No description provided for @nutritionAboutIdeasTitle.
  ///
  /// In en, this message translates to:
  /// **'Ideas and suggestions'**
  String get nutritionAboutIdeasTitle;

  /// No description provided for @nutritionAboutBeta.
  ///
  /// In en, this message translates to:
  /// **'If you miss something, suggest it on GitHub. Just not scanning or a bigger food database: besides your privacy, it would make the app much heavier. Don\'t need Nutrition? Turn it off in Settings and your data stays.'**
  String get nutritionAboutBeta;

  /// No description provided for @nutritionAboutSuggest.
  ///
  /// In en, this message translates to:
  /// **'Suggest an idea'**
  String get nutritionAboutSuggest;

  /// No description provided for @betaAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About the beta'**
  String get betaAboutTitle;

  /// No description provided for @betaAboutWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why they are in beta'**
  String get betaAboutWhyTitle;

  /// No description provided for @betaAboutWhy.
  ///
  /// In en, this message translates to:
  /// **'Routes and Recovery already work, but they are young. Some screens and details may still change while they get polished.'**
  String get betaAboutWhy;

  /// No description provided for @betaAboutDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data is safe'**
  String get betaAboutDataTitle;

  /// No description provided for @betaAboutData.
  ///
  /// In en, this message translates to:
  /// **'What you log here is saved like the rest and goes into your backup. Turning a beta off only hides it: your data stays.'**
  String get betaAboutData;

  /// No description provided for @betaAboutNextTitle.
  ///
  /// In en, this message translates to:
  /// **'What comes next'**
  String get betaAboutNextTitle;

  /// No description provided for @betaAboutNext.
  ///
  /// In en, this message translates to:
  /// **'They get better with each version, partly thanks to what you tell me. When they feel finished they leave beta, just like Nutrition did.'**
  String get betaAboutNext;

  /// No description provided for @betaAboutIdeas.
  ///
  /// In en, this message translates to:
  /// **'Found something odd or miss a feature? Tell me on GitHub and it goes on the list.'**
  String get betaAboutIdeas;

  /// No description provided for @nutritionAboutOk.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get nutritionAboutOk;

  /// No description provided for @planShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get planShare;

  /// No description provided for @planImport.
  ///
  /// In en, this message translates to:
  /// **'Import a plan'**
  String get planImport;

  /// No description provided for @planImported.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 plan imported} other{{n} plans imported}}'**
  String planImported(int n);

  /// No description provided for @planImportNone.
  ///
  /// In en, this message translates to:
  /// **'That file has no meal plans.'**
  String get planImportNone;

  /// No description provided for @planMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get planMoveUp;

  /// No description provided for @planMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get planMoveDown;

  /// No description provided for @cutoutEdit.
  ///
  /// In en, this message translates to:
  /// **'Touch up cutout'**
  String get cutoutEdit;

  /// No description provided for @cutoutEditHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to erase or restore. Tap an area to remove or bring it back whole. Pinch to zoom.'**
  String get cutoutEditHint;

  /// No description provided for @cutoutErase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get cutoutErase;

  /// No description provided for @cutoutRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get cutoutRestore;

  /// No description provided for @cutoutReset.
  ///
  /// In en, this message translates to:
  /// **'Back to automatic'**
  String get cutoutReset;

  /// No description provided for @cutoutByHand.
  ///
  /// In en, this message translates to:
  /// **'Cut out by hand'**
  String get cutoutByHand;

  /// No description provided for @notifSuppTitleFor.
  ///
  /// In en, this message translates to:
  /// **'Time to take: {names}'**
  String notifSuppTitleFor(String names);

  /// No description provided for @notifSuppTap.
  ///
  /// In en, this message translates to:
  /// **'Tick it off in GymMane once you\'ve taken it.'**
  String get notifSuppTap;

  /// No description provided for @suppNoneToday.
  ///
  /// In en, this message translates to:
  /// **'Nothing to take today.'**
  String get suppNoneToday;

  /// No description provided for @suppOtherDays.
  ///
  /// In en, this message translates to:
  /// **'Other days'**
  String get suppOtherDays;

  /// No description provided for @suppEveryN.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Every day} other{Every {n} days}}'**
  String suppEveryN(int n);

  /// No description provided for @suppDaily.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get suppDaily;

  /// No description provided for @suppFromDate.
  ///
  /// In en, this message translates to:
  /// **'from {date}'**
  String suppFromDate(String date);

  /// No description provided for @suppUntilDate.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String suppUntilDate(String date);

  /// No description provided for @suppSomeDays.
  ///
  /// In en, this message translates to:
  /// **'Some days'**
  String get suppSomeDays;

  /// No description provided for @suppEveryShort.
  ///
  /// In en, this message translates to:
  /// **'Every X days'**
  String get suppEveryShort;

  /// No description provided for @suppWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get suppWhen;

  /// No description provided for @suppEveryLead.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get suppEveryLead;

  /// No description provided for @suppEveryTail.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{day} other{days}}'**
  String suppEveryTail(int n);

  /// No description provided for @suppStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get suppStarts;

  /// No description provided for @suppEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get suppEnds;

  /// No description provided for @suppTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get suppTomorrow;

  /// No description provided for @suppPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get suppPickDate;

  /// No description provided for @suppNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get suppNever;

  /// No description provided for @suppOneWeek.
  ///
  /// In en, this message translates to:
  /// **'In 1 week'**
  String get suppOneWeek;

  /// No description provided for @suppOneMonth.
  ///
  /// In en, this message translates to:
  /// **'In 1 month'**
  String get suppOneMonth;

  /// No description provided for @planPickHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the plan for this day, or make a new one.'**
  String get planPickHint;

  /// No description provided for @planSetForDay.
  ///
  /// In en, this message translates to:
  /// **'Plan set for {day}'**
  String planSetForDay(String day);

  /// No description provided for @planSaved.
  ///
  /// In en, this message translates to:
  /// **'Plan saved'**
  String get planSaved;

  /// No description provided for @planDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get planDiscardTitle;

  /// No description provided for @planDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'What you changed won\'t be saved.'**
  String get planDiscardBody;

  /// No description provided for @planDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get planDiscard;

  /// No description provided for @planEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit plan'**
  String get planEdit;

  /// No description provided for @planNameHint.
  ///
  /// In en, this message translates to:
  /// **'Plan name'**
  String get planNameHint;

  /// No description provided for @planDaysQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which days?'**
  String get planDaysQuestion;

  /// No description provided for @planDaysHint.
  ///
  /// In en, this message translates to:
  /// **'On those days it shows up in Nutrition so you can log it in one tap.'**
  String get planDaysHint;

  /// No description provided for @planDaysNone.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one day, or it won\'t show up anywhere.'**
  String get planDaysNone;

  /// No description provided for @planNothingToLog.
  ///
  /// In en, this message translates to:
  /// **'Those meals are already logged'**
  String get planNothingToLog;

  /// No description provided for @planSave.
  ///
  /// In en, this message translates to:
  /// **'Save plan'**
  String get planSave;

  /// No description provided for @planToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan'**
  String get planToday;

  /// No description provided for @planLogRest.
  ///
  /// In en, this message translates to:
  /// **'Log the rest'**
  String get planLogRest;

  /// No description provided for @dishNew.
  ///
  /// In en, this message translates to:
  /// **'Create my dish'**
  String get dishNew;

  /// No description provided for @dishNewHint.
  ///
  /// In en, this message translates to:
  /// **'Pick ingredients and amounts, save it and log it in one tap.'**
  String get dishNewHint;

  /// No description provided for @dishEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit dish'**
  String get dishEdit;

  /// No description provided for @dishNameHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Mum\'s lentils'**
  String get dishNameHint;

  /// No description provided for @dishIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get dishIngredients;

  /// No description provided for @dishEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add what goes in it with the amount you usually eat.'**
  String get dishEmptyHint;

  /// No description provided for @dishSave.
  ///
  /// In en, this message translates to:
  /// **'Save dish'**
  String get dishSave;

  /// No description provided for @dishNeedsName.
  ///
  /// In en, this message translates to:
  /// **'Give it a name'**
  String get dishNeedsName;

  /// No description provided for @dishNeedsItems.
  ///
  /// In en, this message translates to:
  /// **'Add at least one ingredient'**
  String get dishNeedsItems;

  /// No description provided for @suppHistory.
  ///
  /// In en, this message translates to:
  /// **'Last 14 days'**
  String get suppHistory;

  /// No description provided for @suppTakenOf.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} taken'**
  String suppTakenOf(int n, int total);

  /// No description provided for @suppNoReminder.
  ///
  /// In en, this message translates to:
  /// **'No reminder'**
  String get suppNoReminder;

  /// No description provided for @suppMarkTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark as taken'**
  String get suppMarkTaken;

  /// No description provided for @suppUnmark.
  ///
  /// In en, this message translates to:
  /// **'Unmark'**
  String get suppUnmark;

  /// No description provided for @suppEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get suppEdit;

  /// No description provided for @mealMoveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to'**
  String get mealMoveTo;

  /// No description provided for @mealClear.
  ///
  /// In en, this message translates to:
  /// **'Clear meal'**
  String get mealClear;

  /// No description provided for @mealCleared.
  ///
  /// In en, this message translates to:
  /// **'Meal cleared'**
  String get mealCleared;

  /// No description provided for @movedMealToast.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 food moved} other{{count} foods moved}}'**
  String movedMealToast(int count);

  /// No description provided for @repeatWholeDay.
  ///
  /// In en, this message translates to:
  /// **'Repeat the whole day'**
  String get repeatWholeDay;

  /// No description provided for @createFoodNamed.
  ///
  /// In en, this message translates to:
  /// **'Create “{name}”'**
  String createFoodNamed(String name);

  /// No description provided for @entryDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get entryDay;

  /// No description provided for @movedToDay.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get movedToDay;

  /// No description provided for @favFoodsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap ☆ on a food'**
  String get favFoodsHint;

  /// No description provided for @favFoodsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap the star on any food to keep it here, one tap away.'**
  String get favFoodsEmpty;

  /// No description provided for @savedMealsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 meal} other{{count} meals}}'**
  String savedMealsCount(int count);

  /// No description provided for @savedMealsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Save a meal from its ••• menu, or build your own dish.'**
  String get savedMealsEmpty;

  /// No description provided for @sugarLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Sugar limit'**
  String get sugarLimitLabel;

  /// No description provided for @sodiumLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Sodium limit'**
  String get sodiumLimitLabel;

  /// No description provided for @waterOptions.
  ///
  /// In en, this message translates to:
  /// **'Water options'**
  String get waterOptions;

  /// No description provided for @waterNone.
  ///
  /// In en, this message translates to:
  /// **'No water logged yet.'**
  String get waterNone;

  /// No description provided for @waterDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily water'**
  String get waterDailyGoal;

  /// No description provided for @trackersScreen.
  ///
  /// In en, this message translates to:
  /// **'Screen'**
  String get trackersScreen;

  /// No description provided for @vesselMotion.
  ///
  /// In en, this message translates to:
  /// **'Moving water and shake'**
  String get vesselMotion;

  /// No description provided for @vesselMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Turn it off if the screen feels slow: the glasses still fill up, they just stop moving.'**
  String get vesselMotionHint;

  /// No description provided for @planFixedWeek.
  ///
  /// In en, this message translates to:
  /// **'Fixed week'**
  String get planFixedWeek;

  /// No description provided for @planRotation.
  ///
  /// In en, this message translates to:
  /// **'Rotation'**
  String get planRotation;

  /// No description provided for @rotationTitle.
  ///
  /// In en, this message translates to:
  /// **'ROTATION'**
  String get rotationTitle;

  /// No description provided for @rotationHint.
  ///
  /// In en, this message translates to:
  /// **'Next up is whatever follows your last workout, whatever the day.'**
  String get rotationHint;

  /// No description provided for @rotationEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add your routines in the order you’ll do them: A, B, C…'**
  String get rotationEmpty;

  /// No description provided for @rotationProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done this round'**
  String rotationProgress(int done, int total);

  /// No description provided for @rotationNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get rotationNext;

  /// No description provided for @rotationAdd.
  ///
  /// In en, this message translates to:
  /// **'Add routines'**
  String get rotationAdd;

  /// No description provided for @rotationPickHint.
  ///
  /// In en, this message translates to:
  /// **'They go in the order you tap them.'**
  String get rotationPickHint;

  /// No description provided for @rotationSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip to the next one'**
  String get rotationSkip;

  /// No description provided for @rotationRestart.
  ///
  /// In en, this message translates to:
  /// **'Start a new round'**
  String get rotationRestart;

  /// No description provided for @rotationMakeNext.
  ///
  /// In en, this message translates to:
  /// **'Make it the next one'**
  String get rotationMakeNext;

  /// No description provided for @rotationRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from rotation'**
  String get rotationRemove;

  /// No description provided for @rotationPlace.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} in the rotation'**
  String rotationPlace(int n, int total);

  /// No description provided for @moveToDay.
  ///
  /// In en, this message translates to:
  /// **'Move to another day'**
  String get moveToDay;

  /// No description provided for @moveToDayHint.
  ///
  /// In en, this message translates to:
  /// **'Just this once; your weekly plan stays the same.'**
  String get moveToDayHint;

  /// No description provided for @movedToast.
  ///
  /// In en, this message translates to:
  /// **'Workout moved'**
  String get movedToast;

  /// No description provided for @backToPlan.
  ///
  /// In en, this message translates to:
  /// **'Back to the weekly plan'**
  String get backToPlan;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @untrainedTab.
  ///
  /// In en, this message translates to:
  /// **'Untrained'**
  String get untrainedTab;

  /// No description provided for @untrainedRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get untrainedRecent;

  /// No description provided for @untrainedLong.
  ///
  /// In en, this message translates to:
  /// **'Long ago'**
  String get untrainedLong;

  /// No description provided for @untrainedWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting the longest: {list}'**
  String untrainedWaiting(String list);

  /// No description provided for @untrainedAllRecent.
  ///
  /// In en, this message translates to:
  /// **'Every muscle got work this week. Nice.'**
  String get untrainedAllRecent;

  /// No description provided for @trainedAgo.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Trained today} =1{Trained yesterday} other{{n} days ago}}'**
  String trainedAgo(int n);

  /// No description provided for @neverTrained.
  ///
  /// In en, this message translates to:
  /// **'Not trained yet'**
  String get neverTrained;

  /// No description provided for @layoutSetting.
  ///
  /// In en, this message translates to:
  /// **'Workout layout'**
  String get layoutSetting;

  /// No description provided for @layoutCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get layoutCards;

  /// No description provided for @layoutList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get layoutList;

  /// No description provided for @layoutHint.
  ///
  /// In en, this message translates to:
  /// **'Cards show one exercise at a time. List shows the whole workout on one screen, set by set.'**
  String get layoutHint;

  /// No description provided for @layoutRowHint.
  ///
  /// In en, this message translates to:
  /// **'One exercise at a time, or the whole workout as a list'**
  String get layoutRowHint;

  /// No description provided for @previousCol.
  ///
  /// In en, this message translates to:
  /// **'PREVIOUS'**
  String get previousCol;

  /// No description provided for @usePrevious.
  ///
  /// In en, this message translates to:
  /// **'Use last time’s numbers'**
  String get usePrevious;

  /// No description provided for @skipShort.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipShort;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @widgetNutritionOff.
  ///
  /// In en, this message translates to:
  /// **'Turn on Nutrition in Settings › Beta to use this widget.'**
  String get widgetNutritionOff;

  /// No description provided for @widgetNutritionOffHome.
  ///
  /// In en, this message translates to:
  /// **'Turn on Nutrition in Settings › Home to use this widget.'**
  String get widgetNutritionOffHome;

  /// No description provided for @widgetPickShake.
  ///
  /// In en, this message translates to:
  /// **'Pick your shake'**
  String get widgetPickShake;

  /// No description provided for @heatRangeSetting.
  ///
  /// In en, this message translates to:
  /// **'Activity calendar'**
  String get heatRangeSetting;

  /// No description provided for @heatRangeWeeks.
  ///
  /// In en, this message translates to:
  /// **'12 weeks'**
  String get heatRangeWeeks;

  /// No description provided for @heatRangeYear.
  ///
  /// In en, this message translates to:
  /// **'12 months'**
  String get heatRangeYear;

  /// No description provided for @heatRangeHint.
  ///
  /// In en, this message translates to:
  /// **'12 months shows the whole year. Swipe it sideways to go back, all the way to your first workout.'**
  String get heatRangeHint;

  /// No description provided for @pdfPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan as PDF'**
  String get pdfPlan;

  /// No description provided for @pdfPlanHint.
  ///
  /// In en, this message translates to:
  /// **'A clean sheet with your week and every routine, ready to print or send.'**
  String get pdfPlanHint;

  /// No description provided for @pdfExport.
  ///
  /// In en, this message translates to:
  /// **'Export as PDF'**
  String get pdfExport;

  /// No description provided for @pdfFooter.
  ///
  /// In en, this message translates to:
  /// **'Free, open source and offline'**
  String get pdfFooter;

  /// No description provided for @shakeTag.
  ///
  /// In en, this message translates to:
  /// **'It’s a shake'**
  String get shakeTag;

  /// No description provided for @shakeTagHint.
  ///
  /// In en, this message translates to:
  /// **'It shows up in Your shake'**
  String get shakeTagHint;

  /// No description provided for @shakeNone.
  ///
  /// In en, this message translates to:
  /// **'Mark your shakes and only those show up here.'**
  String get shakeNone;

  /// No description provided for @shakeMarkLabel.
  ///
  /// In en, this message translates to:
  /// **'MARK AS A SHAKE'**
  String get shakeMarkLabel;

  /// No description provided for @shakeNew.
  ///
  /// In en, this message translates to:
  /// **'New shake'**
  String get shakeNew;

  /// No description provided for @shakeUntag.
  ///
  /// In en, this message translates to:
  /// **'Not a shake'**
  String get shakeUntag;

  /// No description provided for @pdfKicker.
  ///
  /// In en, this message translates to:
  /// **'TRAINING PLAN'**
  String get pdfKicker;

  /// No description provided for @pdfStatDays.
  ///
  /// In en, this message translates to:
  /// **'DAYS / WEEK'**
  String get pdfStatDays;

  /// No description provided for @pdfStatMinutes.
  ///
  /// In en, this message translates to:
  /// **'MIN / WORKOUT'**
  String get pdfStatMinutes;

  /// No description provided for @pdfMinutes.
  ///
  /// In en, this message translates to:
  /// **'≈ {n} min'**
  String pdfMinutes(int n);

  /// No description provided for @workoutNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Exercise notes'**
  String get workoutNotesTitle;

  /// No description provided for @workoutNoteEvery.
  ///
  /// In en, this message translates to:
  /// **'Every time'**
  String get workoutNoteEvery;

  /// No description provided for @workoutNoteNext.
  ///
  /// In en, this message translates to:
  /// **'Next time'**
  String get workoutNoteNext;

  /// No description provided for @workoutNoteEveryHint.
  ///
  /// In en, this message translates to:
  /// **'Shows each time you do this exercise. Good for seat or pulley settings.'**
  String get workoutNoteEveryHint;

  /// No description provided for @workoutNoteNextHint.
  ///
  /// In en, this message translates to:
  /// **'Shows the next time only, then goes away.'**
  String get workoutNoteNextHint;

  /// No description provided for @workoutNoteFromLast.
  ///
  /// In en, this message translates to:
  /// **'From last time · {date}'**
  String workoutNoteFromLast(String date);

  /// No description provided for @workoutNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Seat in hole 2, pulley at 19…'**
  String get workoutNoteHint;

  /// No description provided for @notePinWorkout.
  ///
  /// In en, this message translates to:
  /// **'Show during workouts'**
  String get notePinWorkout;

  /// No description provided for @assistedSetting.
  ///
  /// In en, this message translates to:
  /// **'Assisted machine'**
  String get assistedSetting;

  /// No description provided for @assistedSettingHint.
  ///
  /// In en, this message translates to:
  /// **'The weight helps you, so less is better: your records and suggestions go down.'**
  String get assistedSettingHint;

  /// No description provided for @assistedRecordHint.
  ///
  /// In en, this message translates to:
  /// **'Least assistance'**
  String get assistedRecordHint;

  /// No description provided for @trainAgainLabel.
  ///
  /// In en, this message translates to:
  /// **'Haven’t trained yet? Remind me again'**
  String get trainAgainLabel;

  /// No description provided for @trainAgainOff.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get trainAgainOff;

  /// No description provided for @trainAgainAfter.
  ///
  /// In en, this message translates to:
  /// **'+{n} h'**
  String trainAgainAfter(int n);

  /// No description provided for @trainAgainHint.
  ///
  /// In en, this message translates to:
  /// **'Just once, and only if you haven’t logged a workout that day.'**
  String get trainAgainHint;

  /// No description provided for @notifTrainAgainBody.
  ///
  /// In en, this message translates to:
  /// **'There’s still time to train today.'**
  String get notifTrainAgainBody;

  /// No description provided for @nextDeload.
  ///
  /// In en, this message translates to:
  /// **'lighter: {n} workouts in a row without every rep'**
  String nextDeload(int n);

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @historyWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 WORKOUT} other{{n} WORKOUTS}}'**
  String historyWorkouts(int n);

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workouts this month'**
  String get historyEmpty;

  /// No description provided for @historyEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe sideways or use the arrows to see other months.'**
  String get historyEmptyHint;

  /// No description provided for @historyMore.
  ///
  /// In en, this message translates to:
  /// **'+{n} more'**
  String historyMore(int n);

  /// No description provided for @stopwatch.
  ///
  /// In en, this message translates to:
  /// **'Stopwatch'**
  String get stopwatch;

  /// No description provided for @proteinSource.
  ///
  /// In en, this message translates to:
  /// **'Protein source'**
  String get proteinSource;

  /// No description provided for @proteinMixedShort.
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get proteinMixedShort;

  /// No description provided for @kcalActive.
  ///
  /// In en, this message translates to:
  /// **'active'**
  String get kcalActive;

  /// No description provided for @kcalEstimated.
  ///
  /// In en, this message translates to:
  /// **'estimated'**
  String get kcalEstimated;

  /// No description provided for @kcalYours.
  ///
  /// In en, this message translates to:
  /// **'your value'**
  String get kcalYours;

  /// No description provided for @kcalTotalRest.
  ///
  /// In en, this message translates to:
  /// **'{value} in total, counting what you burn at rest'**
  String kcalTotalRest(String value);

  /// No description provided for @inclineLabel.
  ///
  /// In en, this message translates to:
  /// **'Incline'**
  String get inclineLabel;

  /// No description provided for @kcalUseOwn.
  ///
  /// In en, this message translates to:
  /// **'Use my value'**
  String get kcalUseOwn;

  /// No description provided for @kcalBackToEstimate.
  ///
  /// In en, this message translates to:
  /// **'Back to the estimate'**
  String get kcalBackToEstimate;

  /// No description provided for @kcalNeedsData.
  ///
  /// In en, this message translates to:
  /// **'Add distance and time to estimate the calories'**
  String get kcalNeedsData;

  /// No description provided for @kcalHowEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated from distance, time, incline and your weight (ACSM formula).'**
  String get kcalHowEstimated;

  /// No description provided for @kcalOwnTitle.
  ///
  /// In en, this message translates to:
  /// **'Active calories'**
  String get kcalOwnTitle;

  /// No description provided for @planMine.
  ///
  /// In en, this message translates to:
  /// **'My plan'**
  String get planMine;

  /// No description provided for @planNew.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get planNew;

  /// No description provided for @planSaveWeek.
  ///
  /// In en, this message translates to:
  /// **'Save this week'**
  String get planSaveWeek;

  /// No description provided for @planSaveWeekHint.
  ///
  /// In en, this message translates to:
  /// **'Keep the current week as a plan you can come back to'**
  String get planSaveWeekHint;

  /// No description provided for @planEmptyWeek.
  ///
  /// In en, this message translates to:
  /// **'Start an empty week'**
  String get planEmptyWeek;

  /// No description provided for @planEmptyWeekHint.
  ///
  /// In en, this message translates to:
  /// **'Your current week stays saved as a plan'**
  String get planEmptyWeekHint;

  /// No description provided for @planName.
  ///
  /// In en, this message translates to:
  /// **'Plan name'**
  String get planName;

  /// No description provided for @planRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get planRename;

  /// No description provided for @planDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete plan'**
  String get planDelete;

  /// No description provided for @plansHint.
  ///
  /// In en, this message translates to:
  /// **'Changes to the week are saved in the selected plan'**
  String get plansHint;

  /// No description provided for @progression.
  ///
  /// In en, this message translates to:
  /// **'Progression'**
  String get progression;

  /// No description provided for @progManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get progManual;

  /// No description provided for @progManualHint.
  ///
  /// In en, this message translates to:
  /// **'No suggestions: you choose every weight.'**
  String get progManualHint;

  /// No description provided for @progLinear.
  ///
  /// In en, this message translates to:
  /// **'Linear'**
  String get progLinear;

  /// No description provided for @progLinearHint.
  ///
  /// In en, this message translates to:
  /// **'Hit every rep and the weight goes up.'**
  String get progLinearHint;

  /// No description provided for @progDouble.
  ///
  /// In en, this message translates to:
  /// **'Double progression'**
  String get progDouble;

  /// No description provided for @progDoubleHint.
  ///
  /// In en, this message translates to:
  /// **'More reps up to the top of the range, then more weight.'**
  String get progDoubleHint;

  /// No description provided for @progVolume.
  ///
  /// In en, this message translates to:
  /// **'Reps, sets and weight'**
  String get progVolume;

  /// No description provided for @progVolumeHint.
  ///
  /// In en, this message translates to:
  /// **'Reps to the top, then one more set, then more weight.'**
  String get progVolumeHint;

  /// No description provided for @progAmrap.
  ///
  /// In en, this message translates to:
  /// **'Last set all-out'**
  String get progAmrap;

  /// No description provided for @progAmrapHint.
  ///
  /// In en, this message translates to:
  /// **'Last set: as many reps as you can. Double the target and it jumps twice.'**
  String get progAmrapHint;

  /// No description provided for @progStep.
  ///
  /// In en, this message translates to:
  /// **'Weight jump'**
  String get progStep;

  /// No description provided for @progRange.
  ///
  /// In en, this message translates to:
  /// **'Rep range'**
  String get progRange;

  /// No description provided for @progSets.
  ///
  /// In en, this message translates to:
  /// **'Sets'**
  String get progSets;

  /// No description provided for @progDeload.
  ///
  /// In en, this message translates to:
  /// **'Lighter after'**
  String get progDeload;

  /// No description provided for @progFails.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 miss} other{{n} misses}}'**
  String progFails(int n);

  /// No description provided for @progDeloadPct.
  ///
  /// In en, this message translates to:
  /// **'Lighten by'**
  String get progDeloadPct;

  /// No description provided for @progApply.
  ///
  /// In en, this message translates to:
  /// **'Fill in the next workout'**
  String get progApply;

  /// No description provided for @progApplyHint.
  ///
  /// In en, this message translates to:
  /// **'Off, it only shows as a suggestion.'**
  String get progApplyHint;

  /// No description provided for @nextMoreReps.
  ///
  /// In en, this message translates to:
  /// **'same weight, one more rep'**
  String get nextMoreReps;

  /// No description provided for @nextAddSet.
  ///
  /// In en, this message translates to:
  /// **'one more set'**
  String get nextAddSet;

  /// No description provided for @nextAmrap.
  ///
  /// In en, this message translates to:
  /// **'last set: as many as you can'**
  String get nextAmrap;

  /// No description provided for @fillDay.
  ///
  /// In en, this message translates to:
  /// **'Fill your day · {amount}'**
  String fillDay(String amount);

  /// No description provided for @leftAfterKcal.
  ///
  /// In en, this message translates to:
  /// **'You\'ll have {kcal} left'**
  String leftAfterKcal(String kcal);

  /// No description provided for @leftAfterBoth.
  ///
  /// In en, this message translates to:
  /// **'You\'ll have {kcal} and {grams} g protein left'**
  String leftAfterBoth(String kcal, String grams);

  /// No description provided for @leftAfterOver.
  ///
  /// In en, this message translates to:
  /// **'{kcal} over your goal'**
  String leftAfterOver(String kcal);

  /// No description provided for @perDayUnit.
  ///
  /// In en, this message translates to:
  /// **'{unit} a day'**
  String perDayUnit(String unit);

  /// No description provided for @byZone.
  ///
  /// In en, this message translates to:
  /// **'By area'**
  String get byZone;

  /// No description provided for @importAlreadyHave.
  ///
  /// In en, this message translates to:
  /// **'You already have these routines. You can add them again as a copy.'**
  String get importAlreadyHave;

  /// No description provided for @importAsCopy.
  ///
  /// In en, this message translates to:
  /// **'Add as a copy'**
  String get importAsCopy;

  /// No description provided for @routineExerciseNote.
  ///
  /// In en, this message translates to:
  /// **'Routine note'**
  String get routineExerciseNote;

  /// No description provided for @importRoutineNotes.
  ///
  /// In en, this message translates to:
  /// **'Add missing routine notes'**
  String get importRoutineNotes;

  /// No description provided for @routineNotesAdded.
  ///
  /// In en, this message translates to:
  /// **'Routine notes added'**
  String get routineNotesAdded;

  /// No description provided for @importOwned.
  ///
  /// In en, this message translates to:
  /// **'Already yours'**
  String get importOwned;

  /// No description provided for @setDuplicated.
  ///
  /// In en, this message translates to:
  /// **'Set duplicated'**
  String get setDuplicated;

  /// No description provided for @setTypeCluster.
  ///
  /// In en, this message translates to:
  /// **'Cluster'**
  String get setTypeCluster;

  /// No description provided for @setTypeClusterInfo.
  ///
  /// In en, this message translates to:
  /// **'One set split into small blocks with 15–30 seconds between them. Log the total reps.'**
  String get setTypeClusterInfo;

  /// No description provided for @timesBodyweight.
  ///
  /// In en, this message translates to:
  /// **'{value}× your bodyweight'**
  String timesBodyweight(String value);

  /// No description provided for @archiveRoutine.
  ///
  /// In en, this message translates to:
  /// **'Archive routine'**
  String get archiveRoutine;

  /// No description provided for @routineArchived.
  ///
  /// In en, this message translates to:
  /// **'Routine archived'**
  String get routineArchived;

  /// No description provided for @archivedRoutines.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedRoutines;

  /// No description provided for @autoBackup.
  ///
  /// In en, this message translates to:
  /// **'Auto backup'**
  String get autoBackup;

  /// No description provided for @autoBackupHint.
  ///
  /// In en, this message translates to:
  /// **'Saves a ZIP with all your data to a folder you choose. Point Nextcloud, Syncthing or any sync app at that folder to keep a copy off your phone.'**
  String get autoBackupHint;

  /// No description provided for @autoBackupFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get autoBackupFolder;

  /// No description provided for @autoBackupNoFolder.
  ///
  /// In en, this message translates to:
  /// **'No folder yet'**
  String get autoBackupNoFolder;

  /// No description provided for @autoBackupOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoBackupOff;

  /// No description provided for @autoBackupWorkout.
  ///
  /// In en, this message translates to:
  /// **'After each workout'**
  String get autoBackupWorkout;

  /// No description provided for @autoBackupDaily.
  ///
  /// In en, this message translates to:
  /// **'Once a day'**
  String get autoBackupDaily;

  /// No description provided for @autoBackupWeekly.
  ///
  /// In en, this message translates to:
  /// **'Once a week'**
  String get autoBackupWeekly;

  /// No description provided for @autoBackupOnLeave.
  ///
  /// In en, this message translates to:
  /// **'When you leave the app'**
  String get autoBackupOnLeave;

  /// No description provided for @autoBackupKeep.
  ///
  /// In en, this message translates to:
  /// **'Copies to keep'**
  String get autoBackupKeep;

  /// No description provided for @autoBackupNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get autoBackupNow;

  /// No description provided for @autoBackupLast.
  ///
  /// In en, this message translates to:
  /// **'Last backup {when}'**
  String autoBackupLast(String when);

  /// No description provided for @autoBackupNever.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get autoBackupNever;

  /// No description provided for @autoBackupLost.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the last backup. Choose the folder again.'**
  String get autoBackupLost;

  /// No description provided for @autoBackupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get autoBackupSaved;

  /// No description provided for @prepPortions.
  ///
  /// In en, this message translates to:
  /// **'Portions'**
  String get prepPortions;

  /// No description provided for @rotationAddRest.
  ///
  /// In en, this message translates to:
  /// **'Add a rest day'**
  String get rotationAddRest;

  /// No description provided for @rotationRestHint.
  ///
  /// In en, this message translates to:
  /// **'Moves on by itself the next day'**
  String get rotationRestHint;

  /// No description provided for @rotationRestToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get rotationRestToday;

  /// No description provided for @rotationSkipRest.
  ///
  /// In en, this message translates to:
  /// **'Skip this rest day'**
  String get rotationSkipRest;

  /// No description provided for @rotationRestUpNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String rotationRestUpNext(String name);

  /// No description provided for @trainAnyway.
  ///
  /// In en, this message translates to:
  /// **'Train anyway'**
  String get trainAnyway;

  /// No description provided for @healthTitle.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get healthTitle;

  /// No description provided for @healthSetting.
  ///
  /// In en, this message translates to:
  /// **'Health data'**
  String get healthSetting;

  /// No description provided for @healthSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Health Connect data in Progress'**
  String get healthSettingHint;

  /// No description provided for @healthPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Health data'**
  String get healthPickTitle;

  /// No description provided for @healthPickHint.
  ///
  /// In en, this message translates to:
  /// **'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read, and it never leaves your phone.'**
  String get healthPickHint;

  /// No description provided for @healthGroupHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart'**
  String get healthGroupHeart;

  /// No description provided for @healthGroupVitals.
  ///
  /// In en, this message translates to:
  /// **'Vitals'**
  String get healthGroupVitals;

  /// No description provided for @healthGroupActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get healthGroupActivity;

  /// No description provided for @healthRestingHr.
  ///
  /// In en, this message translates to:
  /// **'Resting heart rate'**
  String get healthRestingHr;

  /// No description provided for @healthHeartRate.
  ///
  /// In en, this message translates to:
  /// **'Average heart rate'**
  String get healthHeartRate;

  /// No description provided for @healthHrv.
  ///
  /// In en, this message translates to:
  /// **'Heart rate variability'**
  String get healthHrv;

  /// No description provided for @healthSpo2.
  ///
  /// In en, this message translates to:
  /// **'Blood oxygen'**
  String get healthSpo2;

  /// No description provided for @healthRespiration.
  ///
  /// In en, this message translates to:
  /// **'Breathing rate'**
  String get healthRespiration;

  /// No description provided for @healthBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get healthBloodPressure;

  /// No description provided for @healthTemperature.
  ///
  /// In en, this message translates to:
  /// **'Body temperature'**
  String get healthTemperature;

  /// No description provided for @healthSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get healthSleep;

  /// No description provided for @healthDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get healthDistance;

  /// No description provided for @healthFloors.
  ///
  /// In en, this message translates to:
  /// **'Floors climbed'**
  String get healthFloors;

  /// No description provided for @healthElevation.
  ///
  /// In en, this message translates to:
  /// **'Elevation gained'**
  String get healthElevation;

  /// No description provided for @healthActiveKcal.
  ///
  /// In en, this message translates to:
  /// **'Active calories'**
  String get healthActiveKcal;

  /// No description provided for @healthNoData.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get healthNoData;

  /// No description provided for @healthReadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read it'**
  String get healthReadFailed;

  /// No description provided for @healthAllow.
  ///
  /// In en, this message translates to:
  /// **'Tap to allow'**
  String get healthAllow;

  /// No description provided for @healthLast7.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get healthLast7;

  /// No description provided for @healthAvg30.
  ///
  /// In en, this message translates to:
  /// **'30-day avg'**
  String get healthAvg30;

  /// No description provided for @healthLow.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get healthLow;

  /// No description provided for @healthHigh.
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get healthHigh;

  /// No description provided for @healthFrom.
  ///
  /// In en, this message translates to:
  /// **'From Health Connect · last 30 days'**
  String get healthFrom;

  /// No description provided for @healthBpm.
  ///
  /// In en, this message translates to:
  /// **'bpm'**
  String get healthBpm;

  /// No description provided for @healthBreaths.
  ///
  /// In en, this message translates to:
  /// **'br/min'**
  String get healthBreaths;

  /// No description provided for @weekTab.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get weekTab;

  /// No description provided for @muscleSetsList.
  ///
  /// In en, this message translates to:
  /// **'Sets per muscle'**
  String get muscleSetsList;

  /// No description provided for @fatTrans.
  ///
  /// In en, this message translates to:
  /// **'Trans'**
  String get fatTrans;

  /// No description provided for @fatTypesHint.
  ///
  /// In en, this message translates to:
  /// **'Optional. Leave blank what the label doesn\'t say.'**
  String get fatTypesHint;

  /// No description provided for @sessionPhotos.
  ///
  /// In en, this message translates to:
  /// **'Workout photos'**
  String get sessionPhotos;

  /// No description provided for @sessionPhotosAdd.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get sessionPhotosAdd;

  /// No description provided for @sessionPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'They\'re also kept in Your photos.'**
  String get sessionPhotosHint;

  /// No description provided for @ladderTitle.
  ///
  /// In en, this message translates to:
  /// **'Progression'**
  String get ladderTitle;

  /// No description provided for @ladderHint.
  ///
  /// In en, this message translates to:
  /// **'Order the steps from easiest to hardest. When you do 3 sets of 8 two sessions in a row (5 on slow ones), GymMane offers the next step.'**
  String get ladderHint;

  /// No description provided for @ladderBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Starts from the app\'s progression. Add, remove or reorder steps and it becomes this routine\'s own.'**
  String get ladderBuiltIn;

  /// No description provided for @ladderNone.
  ///
  /// In en, this message translates to:
  /// **'None yet. Tap to build one.'**
  String get ladderNone;

  /// No description provided for @ladderStep.
  ///
  /// In en, this message translates to:
  /// **'Step {n} of {total}'**
  String ladderStep(int n, int total);

  /// No description provided for @ladderAdd.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get ladderAdd;

  /// No description provided for @ladderInRoutine.
  ///
  /// In en, this message translates to:
  /// **'In the routine'**
  String get ladderInRoutine;

  /// No description provided for @ladderClear.
  ///
  /// In en, this message translates to:
  /// **'Use the app\'s progression'**
  String get ladderClear;

  /// No description provided for @ladderPick.
  ///
  /// In en, this message translates to:
  /// **'Pick a step'**
  String get ladderPick;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'this week'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'this month'**
  String get periodMonth;

  /// No description provided for @periodYear.
  ///
  /// In en, this message translates to:
  /// **'this year'**
  String get periodYear;

  /// No description provided for @periodAll.
  ///
  /// In en, this message translates to:
  /// **'all time'**
  String get periodAll;

  /// No description provided for @settingsSearch.
  ///
  /// In en, this message translates to:
  /// **'Search settings or ask'**
  String get settingsSearch;

  /// No description provided for @settingsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No setting with that name'**
  String get settingsNoResults;

  /// No description provided for @settingsGroupApp.
  ///
  /// In en, this message translates to:
  /// **'Your app'**
  String get settingsGroupApp;

  /// No description provided for @settingsGroupHome.
  ///
  /// In en, this message translates to:
  /// **'Home and extras'**
  String get settingsGroupHome;

  /// No description provided for @settingsGroupData.
  ///
  /// In en, this message translates to:
  /// **'Data and help'**
  String get settingsGroupData;

  /// No description provided for @healthAllowAll.
  ///
  /// In en, this message translates to:
  /// **'Turn all on'**
  String get healthAllowAll;

  /// No description provided for @healthSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get healthSeeAll;

  /// No description provided for @healthPinTitle.
  ///
  /// In en, this message translates to:
  /// **'On the card'**
  String get healthPinTitle;

  /// No description provided for @healthPinHint.
  ///
  /// In en, this message translates to:
  /// **'Pick up to 3 for the Progress card.'**
  String get healthPinHint;

  /// No description provided for @blurSetting.
  ///
  /// In en, this message translates to:
  /// **'Blur effects'**
  String get blurSetting;

  /// No description provided for @blurSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Turn off if your phone feels slow'**
  String get blurSettingHint;

  /// No description provided for @lowEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Your phone is short on memory'**
  String get lowEndTitle;

  /// No description provided for @lowEndBody.
  ///
  /// In en, this message translates to:
  /// **'Turning blur off makes everything smoother on it. You can bring it back in Settings → General.'**
  String get lowEndBody;

  /// No description provided for @lowEndOff.
  ///
  /// In en, this message translates to:
  /// **'Turn blur off'**
  String get lowEndOff;

  /// No description provided for @lowEndKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get lowEndKeep;

  /// No description provided for @momentsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get momentsThisMonth;

  /// No description provided for @momentsDays.
  ///
  /// In en, this message translates to:
  /// **'Days with a photo'**
  String get momentsDays;

  /// No description provided for @awardsPick.
  ///
  /// In en, this message translates to:
  /// **'Choose for your profile'**
  String get awardsPick;

  /// No description provided for @awardsPickHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the ones you want on your profile'**
  String get awardsPickHint;

  /// No description provided for @gymPassPicture.
  ///
  /// In en, this message translates to:
  /// **'Save a picture of the code'**
  String get gymPassPicture;

  /// No description provided for @gymPassPictureHint.
  ///
  /// In en, this message translates to:
  /// **'For codes the app can\'t read: it shows your photo at full brightness'**
  String get gymPassPictureHint;

  /// No description provided for @gymPassPictureFormat.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get gymPassPictureFormat;

  /// No description provided for @gymPassUsePicture.
  ///
  /// In en, this message translates to:
  /// **'Save the photo'**
  String get gymPassUsePicture;

  /// No description provided for @gymPassChangePicture.
  ///
  /// In en, this message translates to:
  /// **'Change the photo'**
  String get gymPassChangePicture;

  /// No description provided for @cropTitle.
  ///
  /// In en, this message translates to:
  /// **'Crop the code'**
  String get cropTitle;

  /// No description provided for @cropHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the corners so only the code is inside'**
  String get cropHint;

  /// No description provided for @rotatePhoto.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotatePhoto;

  /// No description provided for @cardioNoSets.
  ///
  /// In en, this message translates to:
  /// **'Cardio doesn\'t add to your weekly sets per muscle'**
  String get cardioNoSets;

  /// No description provided for @countsAsWater.
  ///
  /// In en, this message translates to:
  /// **'Counts toward water'**
  String get countsAsWater;

  /// No description provided for @countsAsWaterHint.
  ///
  /// In en, this message translates to:
  /// **'For shakes made with water: logging it adds to your water too'**
  String get countsAsWaterHint;

  /// No description provided for @waterPerServing.
  ///
  /// In en, this message translates to:
  /// **'Water per serving'**
  String get waterPerServing;

  /// No description provided for @estOneRm.
  ///
  /// In en, this message translates to:
  /// **'est. 1RM'**
  String get estOneRm;

  /// No description provided for @newInWorkout.
  ///
  /// In en, this message translates to:
  /// **'New in this workout'**
  String get newInWorkout;

  /// No description provided for @newInWorkoutHint.
  ///
  /// In en, this message translates to:
  /// **'Add it to {routine} with the sets you just did. The rest of the routine stays as it is.'**
  String newInWorkoutHint(String routine);

  /// No description provided for @addedToRoutine.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get addedToRoutine;

  /// No description provided for @addShort.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addShort;

  /// No description provided for @allTimeLifted.
  ///
  /// In en, this message translates to:
  /// **'LIFTED'**
  String get allTimeLifted;

  /// No description provided for @pctBodyweight.
  ///
  /// In en, this message translates to:
  /// **'% bodyweight'**
  String get pctBodyweight;

  /// No description provided for @ofBodyweight.
  ///
  /// In en, this message translates to:
  /// **'of your bodyweight'**
  String get ofBodyweight;

  /// No description provided for @recoveryStateMid.
  ///
  /// In en, this message translates to:
  /// **'Recovering'**
  String get recoveryStateMid;

  /// No description provided for @recoveryStateReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get recoveryStateReady;

  /// No description provided for @recoveringIn.
  ///
  /// In en, this message translates to:
  /// **'Recovering in {time}'**
  String recoveringIn(String time);

  /// No description provided for @readyIn.
  ///
  /// In en, this message translates to:
  /// **'Ready in {time}'**
  String readyIn(String time);

  /// No description provided for @recoveryReadyNow.
  ///
  /// In en, this message translates to:
  /// **'Ready to train it again'**
  String get recoveryReadyNow;

  /// No description provided for @restAfterThisSet.
  ///
  /// In en, this message translates to:
  /// **'Rest after this set'**
  String get restAfterThisSet;

  /// No description provided for @restUsual.
  ///
  /// In en, this message translates to:
  /// **'Usual: {time}'**
  String restUsual(String time);

  /// No description provided for @restJustToday.
  ///
  /// In en, this message translates to:
  /// **'Only for this set, today'**
  String get restJustToday;

  /// No description provided for @restUseUsual.
  ///
  /// In en, this message translates to:
  /// **'Back to the usual rest'**
  String get restUseUsual;

  /// No description provided for @restChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get restChange;

  /// No description provided for @noRestTimer.
  ///
  /// In en, this message translates to:
  /// **'No timer'**
  String get noRestTimer;

  /// No description provided for @sessionMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles in this workout'**
  String get sessionMuscles;

  /// No description provided for @sessionMusclesHint.
  ///
  /// In en, this message translates to:
  /// **'Faint is still to come, bright is done. Sets per muscle, secondary ones count half.'**
  String get sessionMusclesHint;

  /// No description provided for @miniBodySetting.
  ///
  /// In en, this message translates to:
  /// **'Small body map on routines'**
  String get miniBodySetting;

  /// No description provided for @miniBodySettingHint.
  ///
  /// In en, this message translates to:
  /// **'Muscles each routine works'**
  String get miniBodySettingHint;

  /// No description provided for @balanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Strength balance'**
  String get balanceTitle;

  /// No description provided for @balanceWhy.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get balanceWhy;

  /// No description provided for @balanceGood.
  ///
  /// In en, this message translates to:
  /// **'Your main lifts are in balance'**
  String get balanceGood;

  /// No description provided for @balanceBehind.
  ///
  /// In en, this message translates to:
  /// **'{lift} is lagging: about {gap} to catch up'**
  String balanceBehind(String lift, String gap);

  /// No description provided for @balanceHint.
  ///
  /// In en, this message translates to:
  /// **'Compares your estimated 1RMs from the last 4 months against classic proportions: squat 100%, deadlift 120%, bench 75%, row 52%, overhead press 45%. A lift far below the rest is usually a weak spot worth more work.'**
  String get balanceHint;

  /// No description provided for @balanceEven.
  ///
  /// In en, this message translates to:
  /// **'In balance'**
  String get balanceEven;

  /// No description provided for @balanceBehindShort.
  ///
  /// In en, this message translates to:
  /// **'Behind'**
  String get balanceBehindShort;

  /// No description provided for @balanceAheadShort.
  ///
  /// In en, this message translates to:
  /// **'Ahead'**
  String get balanceAheadShort;

  /// No description provided for @holdProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress by time'**
  String get holdProgress;

  /// No description provided for @holdProgressHint.
  ///
  /// In en, this message translates to:
  /// **'Adds seconds when you hold every set'**
  String get holdProgressHint;

  /// No description provided for @holdProgressOn.
  ///
  /// In en, this message translates to:
  /// **'+{s} s each time you hold every set'**
  String holdProgressOn(int s);

  /// No description provided for @paceTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly rate'**
  String get paceTitle;

  /// No description provided for @paceOn.
  ///
  /// In en, this message translates to:
  /// **'On pace'**
  String get paceOn;

  /// No description provided for @paceTooFast.
  ///
  /// In en, this message translates to:
  /// **'Faster than the range you set'**
  String get paceTooFast;

  /// No description provided for @paceTooSlow.
  ///
  /// In en, this message translates to:
  /// **'Slower than the range you set'**
  String get paceTooSlow;

  /// No description provided for @paceWrongWay.
  ///
  /// In en, this message translates to:
  /// **'Going the other way'**
  String get paceWrongWay;

  /// No description provided for @paceDrifting.
  ///
  /// In en, this message translates to:
  /// **'Moving more than a hold allows'**
  String get paceDrifting;

  /// No description provided for @paceSetAim.
  ///
  /// In en, this message translates to:
  /// **'Tap to set what you aim for'**
  String get paceSetAim;

  /// No description provided for @paceBasis.
  ///
  /// In en, this message translates to:
  /// **'Trend of your weigh-ins from the last 3 weeks, so one salty dinner can\'t fool it.'**
  String get paceBasis;

  /// No description provided for @paceAimTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you aiming for?'**
  String get paceAimTitle;

  /// No description provided for @paceAimHint.
  ///
  /// In en, this message translates to:
  /// **'The card tells you if your weekly rate fits it'**
  String get paceAimHint;

  /// No description provided for @paceLose.
  ///
  /// In en, this message translates to:
  /// **'Lose'**
  String get paceLose;

  /// No description provided for @paceHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get paceHold;

  /// No description provided for @paceGain.
  ///
  /// In en, this message translates to:
  /// **'Gain'**
  String get paceGain;

  /// No description provided for @paceAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get paceAuto;

  /// No description provided for @paceLoseRange.
  ///
  /// In en, this message translates to:
  /// **'0.5 to 1% of your weight a week'**
  String get paceLoseRange;

  /// No description provided for @paceHoldRange.
  ///
  /// In en, this message translates to:
  /// **'Within 0.25% a week'**
  String get paceHoldRange;

  /// No description provided for @paceGainRange.
  ///
  /// In en, this message translates to:
  /// **'0.25 to 0.5% of your weight a week'**
  String get paceGainRange;

  /// No description provided for @paceAutoHint.
  ///
  /// In en, this message translates to:
  /// **'From your weight goal'**
  String get paceAutoHint;

  /// No description provided for @weekShort.
  ///
  /// In en, this message translates to:
  /// **'wk'**
  String get weekShort;

  /// No description provided for @weightStack.
  ///
  /// In en, this message translates to:
  /// **'Weight stack'**
  String get weightStack;

  /// No description provided for @weightStackHint.
  ///
  /// In en, this message translates to:
  /// **'The weights this machine really has. The + and − buttons, progression and deloads land only on them.'**
  String get weightStackHint;

  /// No description provided for @weightStackOff.
  ///
  /// In en, this message translates to:
  /// **'Off: normal weight steps'**
  String get weightStackOff;

  /// No description provided for @stackFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get stackFrom;

  /// No description provided for @stackTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get stackTo;

  /// No description provided for @stackEvery.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get stackEvery;

  /// No description provided for @stackFill.
  ///
  /// In en, this message translates to:
  /// **'Fill the stack'**
  String get stackFill;

  /// No description provided for @stackTapToFix.
  ///
  /// In en, this message translates to:
  /// **'Tap a weight to fix an odd one or remove it.'**
  String get stackTapToFix;

  /// No description provided for @stackAddWeight.
  ///
  /// In en, this message translates to:
  /// **'Add a weight'**
  String get stackAddWeight;

  /// No description provided for @stackEditWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight on the pin'**
  String get stackEditWeight;

  /// No description provided for @stackClear.
  ///
  /// In en, this message translates to:
  /// **'Remove the stack'**
  String get stackClear;

  /// No description provided for @stackCount.
  ///
  /// In en, this message translates to:
  /// **'{n} weights'**
  String stackCount(int n);

  /// No description provided for @healthLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'With your workouts'**
  String get healthLinksTitle;

  /// No description provided for @healthLinkHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart rate from your watch'**
  String get healthLinkHeart;

  /// No description provided for @healthLinkHeartHint.
  ///
  /// In en, this message translates to:
  /// **'Average and peak heart rate of each workout, from whatever watch recorded it'**
  String get healthLinkHeartHint;

  /// No description provided for @healthLinkWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts from your watch'**
  String get healthLinkWorkouts;

  /// No description provided for @healthLinkWorkoutsHint.
  ///
  /// In en, this message translates to:
  /// **'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.'**
  String get healthLinkWorkoutsHint;

  /// No description provided for @healthLinkWeight.
  ///
  /// In en, this message translates to:
  /// **'Weigh-ins from other apps'**
  String get healthLinkWeight;

  /// No description provided for @healthLinkWeightHint.
  ///
  /// In en, this message translates to:
  /// **'Your scale\'s weigh-ins from the last 30 days. Never overwrites one you typed.'**
  String get healthLinkWeightHint;

  /// No description provided for @healthLinkDenied.
  ///
  /// In en, this message translates to:
  /// **'Health Connect did not give permission'**
  String get healthLinkDenied;

  /// No description provided for @healthOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get healthOpenSettings;

  /// No description provided for @hrMaxShort.
  ///
  /// In en, this message translates to:
  /// **'max {bpm}'**
  String hrMaxShort(int bpm);

  /// No description provided for @setNote.
  ///
  /// In en, this message translates to:
  /// **'Note for this set'**
  String get setNote;

  /// No description provided for @setNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Grip, pain, a cue that worked…'**
  String get setNoteHint;

  /// No description provided for @setNoteLast.
  ///
  /// In en, this message translates to:
  /// **'Last time: {note}'**
  String setNoteLast(String note);

  /// No description provided for @lastTimeNotes.
  ///
  /// In en, this message translates to:
  /// **'Last time'**
  String get lastTimeNotes;

  /// No description provided for @setNoteLine.
  ///
  /// In en, this message translates to:
  /// **'Set {n} · {note}'**
  String setNoteLine(int n, String note);

  /// No description provided for @newMeasure.
  ///
  /// In en, this message translates to:
  /// **'New measurement'**
  String get newMeasure;

  /// No description provided for @newMeasureHint.
  ///
  /// In en, this message translates to:
  /// **'Anything you want to follow: wrist, resting pulse, body water…'**
  String get newMeasureHint;

  /// No description provided for @measureKindLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get measureKindLength;

  /// No description provided for @measureKindLengthHint.
  ///
  /// In en, this message translates to:
  /// **'In cm or inches, like the rest'**
  String get measureKindLengthHint;

  /// No description provided for @measureKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get measureKindOther;

  /// No description provided for @measureKindOtherHint.
  ///
  /// In en, this message translates to:
  /// **'With your own unit'**
  String get measureKindOtherHint;

  /// No description provided for @measureUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get measureUnit;

  /// No description provided for @measureUnitHint.
  ///
  /// In en, this message translates to:
  /// **'mm, bpm, kg…'**
  String get measureUnitHint;

  /// No description provided for @measureNameHint.
  ///
  /// In en, this message translates to:
  /// **'Wrist, resting pulse…'**
  String get measureNameHint;

  /// No description provided for @measureRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get measureRename;

  /// No description provided for @measureDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String measureDeleteTitle(String name);

  /// No description provided for @measureDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Every value you logged for it goes too.'**
  String get measureDeleteBody;

  /// No description provided for @measureDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this measurement'**
  String get measureDelete;

  /// No description provided for @measureEvery.
  ///
  /// In en, this message translates to:
  /// **'Remind me to measure'**
  String get measureEvery;

  /// No description provided for @measureNextIn.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{Today} one{Tomorrow} other{In {n} days}}'**
  String measureNextIn(int n);

  /// No description provided for @measureDueNow.
  ///
  /// In en, this message translates to:
  /// **'Time to measure'**
  String get measureDueNow;

  /// No description provided for @notifMeasureChannel.
  ///
  /// In en, this message translates to:
  /// **'Body measurements'**
  String get notifMeasureChannel;

  /// No description provided for @notifMeasureChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A nudge when it is time to measure again.'**
  String get notifMeasureChannelWhy;

  /// No description provided for @notifMeasureTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to measure'**
  String get notifMeasureTitle;

  /// No description provided for @notifMeasureBody.
  ///
  /// In en, this message translates to:
  /// **'{n} days since the last time. Same spot, same time of day.'**
  String notifMeasureBody(int n);

  /// No description provided for @healthLinkWrite.
  ///
  /// In en, this message translates to:
  /// **'Save your workouts'**
  String get healthLinkWrite;

  /// No description provided for @healthLinkWriteHint.
  ///
  /// In en, this message translates to:
  /// **'Each finished workout goes to Health Connect with its time and type, so other apps count it too. Also sends the last 30 days.'**
  String get healthLinkWriteHint;

  /// No description provided for @healthWorkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get healthWorkoutTitle;

  /// No description provided for @circuits.
  ///
  /// In en, this message translates to:
  /// **'Timed circuits'**
  String get circuits;

  /// No description provided for @circuitsHint.
  ///
  /// In en, this message translates to:
  /// **'Work and rest by the clock, round after round'**
  String get circuitsHint;

  /// No description provided for @newCircuit.
  ///
  /// In en, this message translates to:
  /// **'New circuit'**
  String get newCircuit;

  /// No description provided for @editCircuit.
  ///
  /// In en, this message translates to:
  /// **'Edit circuit'**
  String get editCircuit;

  /// No description provided for @circuitDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Circuit'**
  String get circuitDefaultName;

  /// No description provided for @circuitNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name, like Core finisher'**
  String get circuitNameHint;

  /// No description provided for @circuitRounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get circuitRounds;

  /// No description provided for @circuitRoundRest.
  ///
  /// In en, this message translates to:
  /// **'Rest between rounds'**
  String get circuitRoundRest;

  /// No description provided for @circuitWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get circuitWork;

  /// No description provided for @circuitRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get circuitRest;

  /// No description provided for @circuitAdd.
  ///
  /// In en, this message translates to:
  /// **'Add exercise'**
  String get circuitAdd;

  /// No description provided for @circuitEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add the exercises in the order you\'ll do them. One can go twice, like a side plank for each side.'**
  String get circuitEmpty;

  /// No description provided for @circuitSummary.
  ///
  /// In en, this message translates to:
  /// **'{steps, plural, one{1 exercise} other{{steps} exercises}} · {rounds, plural, one{1 round} other{{rounds} rounds}} · {time}'**
  String circuitSummary(int steps, int rounds, String time);

  /// No description provided for @circuitStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get circuitStart;

  /// No description provided for @circuitGetReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get circuitGetReady;

  /// No description provided for @circuitRoundOf.
  ///
  /// In en, this message translates to:
  /// **'Round {n} of {total}'**
  String circuitRoundOf(int n, int total);

  /// No description provided for @circuitNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String circuitNext(String name);

  /// No description provided for @circuitFinishLine.
  ///
  /// In en, this message translates to:
  /// **'Last one, then done'**
  String get circuitFinishLine;

  /// No description provided for @circuitDone.
  ///
  /// In en, this message translates to:
  /// **'Circuit done'**
  String get circuitDone;

  /// No description provided for @circuitDoneBody.
  ///
  /// In en, this message translates to:
  /// **'{time} · saved to your history'**
  String circuitDoneBody(String time);

  /// No description provided for @circuitStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop the circuit?'**
  String get circuitStopTitle;

  /// No description provided for @circuitStopBody.
  ///
  /// In en, this message translates to:
  /// **'What you\'ve done so far is saved to your history.'**
  String get circuitStopBody;

  /// No description provided for @circuitStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get circuitStop;

  /// No description provided for @circuitKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get circuitKeepGoing;

  /// No description provided for @circuitDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String circuitDeleteTitle(String name);

  /// No description provided for @circuitDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Workouts you already did with it stay in your history.'**
  String get circuitDeleteBody;

  /// No description provided for @circuitPickExercise.
  ///
  /// In en, this message translates to:
  /// **'Pick an exercise'**
  String get circuitPickExercise;

  /// No description provided for @circuitNoSteps.
  ///
  /// In en, this message translates to:
  /// **'Add at least one exercise'**
  String get circuitNoSteps;

  /// No description provided for @circuitPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get circuitPrevious;

  /// No description provided for @circuitUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get circuitUpNext;

  /// No description provided for @foodGroupNew.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get foodGroupNew;

  /// No description provided for @foodGroupHint.
  ///
  /// In en, this message translates to:
  /// **'Ready meals, frozen…'**
  String get foodGroupHint;

  /// No description provided for @foodGroupCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No foods yet} one{1 food} other{{n} foods}}'**
  String foodGroupCount(int n);

  /// No description provided for @foodGroupDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String foodGroupDeleteTitle(String name);

  /// No description provided for @foodGroupDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Your foods stay, just without this category.'**
  String get foodGroupDeleteBody;

  /// No description provided for @onbHello.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String onbHello(String name);

  /// No description provided for @onbPlaceHero.
  ///
  /// In en, this message translates to:
  /// **'exercises you can do'**
  String get onbPlaceHero;

  /// No description provided for @settingsRests.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get settingsRests;

  /// No description provided for @settingsDuring.
  ///
  /// In en, this message translates to:
  /// **'While you train'**
  String get settingsDuring;

  /// No description provided for @settingsLook.
  ///
  /// In en, this message translates to:
  /// **'How it looks'**
  String get settingsLook;

  /// No description provided for @importCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Bring your workouts here'**
  String get importCardTitle;

  /// No description provided for @importCardBody.
  ///
  /// In en, this message translates to:
  /// **'From Hevy, Strong, FitNotes and more'**
  String get importCardBody;

  /// No description provided for @checkInTitle.
  ///
  /// In en, this message translates to:
  /// **'How did you show up?'**
  String get checkInTitle;

  /// No description provided for @checkInSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get checkInSleep;

  /// No description provided for @checkInEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get checkInEnergy;

  /// No description provided for @checkInSkip.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get checkInSkip;

  /// No description provided for @checkInLevel1.
  ///
  /// In en, this message translates to:
  /// **'Awful'**
  String get checkInLevel1;

  /// No description provided for @checkInLevel2.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get checkInLevel2;

  /// No description provided for @checkInLevel3.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get checkInLevel3;

  /// No description provided for @checkInLevel4.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get checkInLevel4;

  /// No description provided for @checkInLevel5.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get checkInLevel5;

  /// No description provided for @checkInSetting.
  ///
  /// In en, this message translates to:
  /// **'Sleep and energy'**
  String get checkInSetting;

  /// No description provided for @checkInSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Ask when you finish a workout'**
  String get checkInSettingHint;

  /// No description provided for @readinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep and energy'**
  String get readinessTitle;

  /// No description provided for @readinessWaiting.
  ///
  /// In en, this message translates to:
  /// **'Keep rating your workouts'**
  String get readinessWaiting;

  /// No description provided for @readinessWaitingHint.
  ///
  /// In en, this message translates to:
  /// **'After a few good and bad days you\'ll see how they change your lifts.'**
  String get readinessWaitingHint;

  /// No description provided for @readinessSleepLess.
  ///
  /// In en, this message translates to:
  /// **'On short-sleep days you lift {n}% less'**
  String readinessSleepLess(int n);

  /// No description provided for @readinessSleepMore.
  ///
  /// In en, this message translates to:
  /// **'Funny: on short-sleep days you lift {n}% more'**
  String readinessSleepMore(int n);

  /// No description provided for @readinessSleepNone.
  ///
  /// In en, this message translates to:
  /// **'Sleep barely changes your lifts'**
  String get readinessSleepNone;

  /// No description provided for @readinessEnergyLess.
  ///
  /// In en, this message translates to:
  /// **'On low-energy days you lift {n}% less'**
  String readinessEnergyLess(int n);

  /// No description provided for @readinessEnergyMore.
  ///
  /// In en, this message translates to:
  /// **'On low-energy days you still lift {n}% more'**
  String readinessEnergyMore(int n);

  /// No description provided for @readinessEnergyNone.
  ///
  /// In en, this message translates to:
  /// **'Your energy barely changes your lifts'**
  String get readinessEnergyNone;

  /// No description provided for @readinessHint.
  ///
  /// In en, this message translates to:
  /// **'Compares each estimated 1RM with your best of the previous 90 days.'**
  String get readinessHint;

  /// No description provided for @readinessLast30.
  ///
  /// In en, this message translates to:
  /// **'Average of the last 30 days'**
  String get readinessLast30;

  /// No description provided for @kindSport.
  ///
  /// In en, this message translates to:
  /// **'Sport'**
  String get kindSport;

  /// No description provided for @clearWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Delete workouts only'**
  String get clearWorkouts;

  /// No description provided for @clearWorkoutsNone.
  ///
  /// In en, this message translates to:
  /// **'There are no workouts to delete'**
  String get clearWorkoutsNone;

  /// No description provided for @clearWorkoutsTitle.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Delete 1 workout?} other{Delete {n} workouts?}}'**
  String clearWorkoutsTitle(int n);

  /// No description provided for @clearWorkoutsBody.
  ///
  /// In en, this message translates to:
  /// **'Your history, records and medals go. Routines, exercises, photos, measurements, nutrition and settings stay. Export a backup first if you might want them back.'**
  String get clearWorkoutsBody;

  /// No description provided for @clearWorkoutsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete workouts'**
  String get clearWorkoutsConfirm;

  /// No description provided for @clearWorkoutsDone.
  ///
  /// In en, this message translates to:
  /// **'Workouts deleted'**
  String get clearWorkoutsDone;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get reportTitle;

  /// No description provided for @reportHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the dates and share it as a PDF or CSV'**
  String get reportHint;

  /// No description provided for @reportCustom.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reportCustom;

  /// No description provided for @reportPickRange.
  ///
  /// In en, this message translates to:
  /// **'Choose dates'**
  String get reportPickRange;

  /// No description provided for @reportEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged between these dates.'**
  String get reportEmpty;

  /// No description provided for @reportKicker.
  ///
  /// In en, this message translates to:
  /// **'TRAINING REPORT'**
  String get reportKicker;

  /// No description provided for @reportDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 day} other{{n} days}}'**
  String reportDays(int n);

  /// No description provided for @reportWorkouts.
  ///
  /// In en, this message translates to:
  /// **'WORKOUTS'**
  String get reportWorkouts;

  /// No description provided for @reportPerWeek.
  ///
  /// In en, this message translates to:
  /// **'PER WEEK'**
  String get reportPerWeek;

  /// No description provided for @reportHours.
  ///
  /// In en, this message translates to:
  /// **'HOURS'**
  String get reportHours;

  /// No description provided for @reportVsPrev.
  ///
  /// In en, this message translates to:
  /// **'Percentages compare with the same number of days just before.'**
  String get reportVsPrev;

  /// No description provided for @reportRecords.
  ///
  /// In en, this message translates to:
  /// **'New records'**
  String get reportRecords;

  /// No description provided for @reportLifts.
  ///
  /// In en, this message translates to:
  /// **'Exercises'**
  String get reportLifts;

  /// No description provided for @reportSessionsCol.
  ///
  /// In en, this message translates to:
  /// **'DAYS'**
  String get reportSessionsCol;

  /// No description provided for @reportBestCol.
  ///
  /// In en, this message translates to:
  /// **'BEST 1RM'**
  String get reportBestCol;

  /// No description provided for @reportChangeCol.
  ///
  /// In en, this message translates to:
  /// **'CHANGE'**
  String get reportChangeCol;

  /// No description provided for @reportBestHint.
  ///
  /// In en, this message translates to:
  /// **'Best 1RM is estimated from your sets. Change compares the first and last day of the exercise in this report.'**
  String get reportBestHint;

  /// No description provided for @reportMuscles.
  ///
  /// In en, this message translates to:
  /// **'Sets per muscle'**
  String get reportMuscles;

  /// No description provided for @reportBody.
  ///
  /// In en, this message translates to:
  /// **'Body and recovery'**
  String get reportBody;

  /// No description provided for @reportFood.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Nutrition · average of 1 day} other{Nutrition · average of {n} days}}'**
  String reportFood(int n);

  /// No description provided for @reportRecordsLine.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 new record} other{{n} new records}}'**
  String reportRecordsLine(int n);

  /// No description provided for @reportLiftsLine.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 exercise} other{{n} exercises}}'**
  String reportLiftsLine(int n);

  /// No description provided for @reportFoodLine.
  ///
  /// In en, this message translates to:
  /// **'{kcal} and {protein} g protein a day · {days} days logged'**
  String reportFoodLine(String kcal, int protein, int days);

  /// No description provided for @reportShareCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get reportShareCsv;

  /// No description provided for @reportChooseCsv.
  ///
  /// In en, this message translates to:
  /// **'Choose which CSV files to share.'**
  String get reportChooseCsv;

  /// No description provided for @reportWeighIns.
  ///
  /// In en, this message translates to:
  /// **'Weigh-ins'**
  String get reportWeighIns;

  /// No description provided for @reportSessionDetails.
  ///
  /// In en, this message translates to:
  /// **'Workout session details'**
  String get reportSessionDetails;

  /// No description provided for @reportShareCsvBoth.
  ///
  /// In en, this message translates to:
  /// **'Export CSV (workouts and nutrition)'**
  String get reportShareCsvBoth;

  /// No description provided for @fastMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String fastMinutes(int n);

  /// No description provided for @fastHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h'**
  String fastHours(int n);

  /// No description provided for @fastHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{h} h {m} min'**
  String fastHoursMinutes(int h, int m);

  /// No description provided for @fastTracker.
  ///
  /// In en, this message translates to:
  /// **'Intermittent fasting'**
  String get fastTracker;

  /// No description provided for @fastTitle.
  ///
  /// In en, this message translates to:
  /// **'Fasting {fast}:{eat}'**
  String fastTitle(int fast, int eat);

  /// No description provided for @fastOptions.
  ///
  /// In en, this message translates to:
  /// **'Fasting options'**
  String get fastOptions;

  /// No description provided for @fastWindowOpen.
  ///
  /// In en, this message translates to:
  /// **'Eating window open'**
  String get fastWindowOpen;

  /// No description provided for @fastLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get fastLeft;

  /// No description provided for @fastDoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get fastDoneLabel;

  /// No description provided for @fastIdle.
  ///
  /// In en, this message translates to:
  /// **'Start it after your last meal'**
  String get fastIdle;

  /// No description provided for @fastLast.
  ///
  /// In en, this message translates to:
  /// **'Last fast: {time}'**
  String fastLast(String time);

  /// No description provided for @fastStreak.
  ///
  /// In en, this message translates to:
  /// **'{n} in a row'**
  String fastStreak(int n);

  /// No description provided for @fastReached.
  ///
  /// In en, this message translates to:
  /// **'{time} past your goal'**
  String fastReached(String time);

  /// No description provided for @fastEndsAt.
  ///
  /// In en, this message translates to:
  /// **'Ends at {time}'**
  String fastEndsAt(String time);

  /// No description provided for @fastSince.
  ///
  /// In en, this message translates to:
  /// **'Since {time}'**
  String fastSince(String time);

  /// No description provided for @fastStartedAt.
  ///
  /// In en, this message translates to:
  /// **'When did you start fasting?'**
  String get fastStartedAt;

  /// No description provided for @fastStart.
  ///
  /// In en, this message translates to:
  /// **'Start fast'**
  String get fastStart;

  /// No description provided for @fastFromMeal.
  ///
  /// In en, this message translates to:
  /// **'From {time}'**
  String fastFromMeal(String time);

  /// No description provided for @fastEnd.
  ///
  /// In en, this message translates to:
  /// **'End fast'**
  String get fastEnd;

  /// No description provided for @fastCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel this fast'**
  String get fastCancel;

  /// No description provided for @fastPlan.
  ///
  /// In en, this message translates to:
  /// **'Fasting plan'**
  String get fastPlan;

  /// No description provided for @fastPlanHint.
  ///
  /// In en, this message translates to:
  /// **'Hours fasting : hours to eat'**
  String get fastPlanHint;

  /// No description provided for @fastThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get fastThisWeek;

  /// No description provided for @fastCount.
  ///
  /// In en, this message translates to:
  /// **'Fasts'**
  String get fastCount;

  /// No description provided for @fastReachedCount.
  ///
  /// In en, this message translates to:
  /// **'Reached'**
  String get fastReachedCount;

  /// No description provided for @fastAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get fastAverage;

  /// No description provided for @fastHistory.
  ///
  /// In en, this message translates to:
  /// **'Recent fasts'**
  String get fastHistory;

  /// No description provided for @notifFastLiveChannel.
  ///
  /// In en, this message translates to:
  /// **'Fasting in progress'**
  String get notifFastLiveChannel;

  /// No description provided for @notifFastLiveChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'A quiet countdown while you fast.'**
  String get notifFastLiveChannelWhy;

  /// No description provided for @notifRecoveryChannel.
  ///
  /// In en, this message translates to:
  /// **'Recovery timer'**
  String get notifRecoveryChannel;

  /// No description provided for @notifRecoveryChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Tells you when a sauna or cold plunge phase is over'**
  String get notifRecoveryChannelWhy;

  /// No description provided for @notifRecoveryLiveChannel.
  ///
  /// In en, this message translates to:
  /// **'Recovery in progress'**
  String get notifRecoveryLiveChannel;

  /// No description provided for @notifRecoveryLiveChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Shows the running sauna or cold plunge timer.'**
  String get notifRecoveryLiveChannelWhy;

  /// No description provided for @notifRecoveryGoalAt.
  ///
  /// In en, this message translates to:
  /// **'Goal at {time}'**
  String notifRecoveryGoalAt(String time);

  /// No description provided for @notifRecoveryGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get notifRecoveryGoal;

  /// No description provided for @notifRecoveryPhaseNow.
  ///
  /// In en, this message translates to:
  /// **'{done} over · {next} now'**
  String notifRecoveryPhaseNow(String done, String next);

  /// No description provided for @notifFastChannel.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get notifFastChannel;

  /// No description provided for @notifFastChannelWhy.
  ///
  /// In en, this message translates to:
  /// **'Tells you when your fast is done.'**
  String get notifFastChannelWhy;

  /// No description provided for @notifFastLiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get notifFastLiveTitle;

  /// No description provided for @notifFastLiveBody.
  ///
  /// In en, this message translates to:
  /// **'Your eating window opens at {time}'**
  String notifFastLiveBody(String time);

  /// No description provided for @notifFastDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Fast done'**
  String get notifFastDoneTitle;

  /// No description provided for @notifFastDoneBody.
  ///
  /// In en, this message translates to:
  /// **'{n} hours. Your eating window is open.'**
  String notifFastDoneBody(int n);

  /// No description provided for @newExerciseHint.
  ///
  /// In en, this message translates to:
  /// **'Only the name is required. The rest helps, but you can add it later.'**
  String get newExerciseHint;

  /// No description provided for @supportThanksTitle.
  ///
  /// In en, this message translates to:
  /// **'Thanks for being here 🤍'**
  String get supportThanksTitle;

  /// No description provided for @supportThanksBody.
  ///
  /// In en, this message translates to:
  /// **'GymMane is free and always will be, with no ads and nothing hidden.\n\nIf it helps you train, buying me a coffee makes my day ☕\nAnd if you can\'t, no worries: a star on GitHub does too ⭐'**
  String get supportThanksBody;

  /// No description provided for @perfSetting.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get perfSetting;

  /// No description provided for @perfSheetHint.
  ///
  /// In en, this message translates to:
  /// **'How much of your phone GymMane uses. You can change each part below.'**
  String get perfSheetHint;

  /// No description provided for @perfLite.
  ///
  /// In en, this message translates to:
  /// **'Saver'**
  String get perfLite;

  /// No description provided for @perfLiteHint.
  ///
  /// In en, this message translates to:
  /// **'No blur and calmer motion. For phones that struggle.'**
  String get perfLiteHint;

  /// No description provided for @perfBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get perfBalanced;

  /// No description provided for @perfBalancedHint.
  ///
  /// In en, this message translates to:
  /// **'Blur and animations without draining the battery.'**
  String get perfBalancedHint;

  /// No description provided for @perfMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get perfMax;

  /// No description provided for @perfMaxHint.
  ///
  /// In en, this message translates to:
  /// **'Finer blur and the screen at {hz} Hz. For high-end phones.'**
  String perfMaxHint(int hz);

  /// No description provided for @perfMaxHintNoHz.
  ///
  /// In en, this message translates to:
  /// **'Finer blur everywhere. For high-end phones.'**
  String get perfMaxHintNoHz;

  /// No description provided for @perfCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get perfCustom;

  /// No description provided for @perfTweak.
  ///
  /// In en, this message translates to:
  /// **'Fine-tuning'**
  String get perfTweak;

  /// No description provided for @perfFine.
  ///
  /// In en, this message translates to:
  /// **'Fine blur'**
  String get perfFine;

  /// No description provided for @perfFineHint.
  ///
  /// In en, this message translates to:
  /// **'Softer edges and a sharper backdrop behind sheets'**
  String get perfFineHint;

  /// No description provided for @perfHz.
  ///
  /// In en, this message translates to:
  /// **'Screen at {hz} Hz'**
  String perfHz(int hz);

  /// No description provided for @perfHzHint.
  ///
  /// In en, this message translates to:
  /// **'Everything scrolls smoother, at a little more battery'**
  String get perfHzHint;

  /// No description provided for @lowEndLiteBody.
  ///
  /// In en, this message translates to:
  /// **'Saver mode (no blur, calmer motion) will run smoother on it. You can change it in Settings → General → Performance.'**
  String get lowEndLiteBody;

  /// No description provided for @lowEndLiteOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on Saver'**
  String get lowEndLiteOn;

  /// No description provided for @dayOffHint.
  ///
  /// In en, this message translates to:
  /// **'Your streak and the reminder leave this day alone'**
  String get dayOffHint;

  /// No description provided for @dayOffTrained.
  ///
  /// In en, this message translates to:
  /// **'I trained, just didn\'t log it'**
  String get dayOffTrained;

  /// No description provided for @startMoreRoutines.
  ///
  /// In en, this message translates to:
  /// **'{n} more routines'**
  String startMoreRoutines(int n);

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @pdfView.
  ///
  /// In en, this message translates to:
  /// **'View PDF'**
  String get pdfView;

  /// No description provided for @pdfSaved.
  ///
  /// In en, this message translates to:
  /// **'PDF saved'**
  String get pdfSaved;

  /// No description provided for @pdfFailed.
  ///
  /// In en, this message translates to:
  /// **'The PDF could not be created'**
  String get pdfFailed;

  /// No description provided for @resetPicks.
  ///
  /// In en, this message translates to:
  /// **'Clear or restore the selection'**
  String get resetPicks;

  /// No description provided for @trainedWhat.
  ///
  /// In en, this message translates to:
  /// **'What did you do?'**
  String get trainedWhat;

  /// No description provided for @trainedWhatHint.
  ///
  /// In en, this message translates to:
  /// **'The day already counts. Log the workout too, if you like.'**
  String get trainedWhatHint;

  /// No description provided for @trainedJustMark.
  ///
  /// In en, this message translates to:
  /// **'Just keep the day marked'**
  String get trainedJustMark;

  /// No description provided for @templateHave.
  ///
  /// In en, this message translates to:
  /// **'Already in your routines'**
  String get templateHave;

  /// No description provided for @dayOffSick.
  ///
  /// In en, this message translates to:
  /// **'Illness'**
  String get dayOffSick;

  /// No description provided for @dayOffTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get dayOffTravel;

  /// No description provided for @dayOffInjury.
  ///
  /// In en, this message translates to:
  /// **'Injury'**
  String get dayOffInjury;

  /// No description provided for @dayOffRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get dayOffRest;

  /// No description provided for @altsTitle.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get altsTitle;

  /// No description provided for @altsHint.
  ///
  /// In en, this message translates to:
  /// **'In case the machine is taken'**
  String get altsHint;

  /// No description provided for @altsPickHint.
  ///
  /// In en, this message translates to:
  /// **'Pick up to {count}. If the machine is taken, swap in one tap.'**
  String altsPickHint(int count);

  /// No description provided for @placeDumbbells.
  ///
  /// In en, this message translates to:
  /// **'Dumbbells'**
  String get placeDumbbells;

  /// No description provided for @dumbbellsHint.
  ///
  /// In en, this message translates to:
  /// **'The weight of one dumbbell. Progression and the + and − buttons will only land on these here.'**
  String get dumbbellsHint;

  /// No description provided for @dumbbellOther.
  ///
  /// In en, this message translates to:
  /// **'Another weight'**
  String get dumbbellOther;

  /// No description provided for @tuneTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s volume'**
  String get tuneTitle;

  /// No description provided for @tuneHint.
  ///
  /// In en, this message translates to:
  /// **'Tell me how each muscle felt and I\'ll adjust the sets for next time.'**
  String get tuneHint;

  /// No description provided for @tuneLess.
  ///
  /// In en, this message translates to:
  /// **'Too little'**
  String get tuneLess;

  /// No description provided for @tuneRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get tuneRight;

  /// No description provided for @tuneMore.
  ///
  /// In en, this message translates to:
  /// **'Too much'**
  String get tuneMore;

  /// No description provided for @tuneNext.
  ///
  /// In en, this message translates to:
  /// **'Next time: {sets} of {name}'**
  String tuneNext(String sets, String name);

  /// No description provided for @tuneSame.
  ///
  /// In en, this message translates to:
  /// **'Stays the same next time'**
  String get tuneSame;

  /// No description provided for @tuneSetting.
  ///
  /// In en, this message translates to:
  /// **'Tune sets per muscle'**
  String get tuneSetting;

  /// No description provided for @tuneSettingHint.
  ///
  /// In en, this message translates to:
  /// **'After a routine, rate each muscle and the sets adjust'**
  String get tuneSettingHint;

  /// No description provided for @insightLoad.
  ///
  /// In en, this message translates to:
  /// **'{pct} % more sets than your usual week. Watch your recovery.'**
  String insightLoad(int pct);

  /// No description provided for @insightMuscle.
  ///
  /// In en, this message translates to:
  /// **'{muscle}: {days} days untouched.'**
  String insightMuscle(String muscle, int days);

  /// No description provided for @insightPushHeavy.
  ///
  /// In en, this message translates to:
  /// **'You push more than you pull: {a} sets against {b} in four weeks.'**
  String insightPushHeavy(int a, int b);

  /// No description provided for @insightPullHeavy.
  ///
  /// In en, this message translates to:
  /// **'You pull more than you push: {a} sets against {b} in four weeks.'**
  String insightPullHeavy(int a, int b);

  /// No description provided for @insightStronger.
  ///
  /// In en, this message translates to:
  /// **'{name}: {pct} % stronger than last month.'**
  String insightStronger(String name, int pct);

  /// No description provided for @recapPull.
  ///
  /// In en, this message translates to:
  /// **'Keep pulling to see your {month}'**
  String recapPull(String month);

  /// No description provided for @recapRelease.
  ///
  /// In en, this message translates to:
  /// **'Let go'**
  String get recapRelease;

  /// No description provided for @recapHi.
  ///
  /// In en, this message translates to:
  /// **'Hi, {name}'**
  String recapHi(String name);

  /// No description provided for @recapReady.
  ///
  /// In en, this message translates to:
  /// **'Shall we see what you did in {month}?'**
  String recapReady(String month);

  /// No description provided for @recapGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get recapGo;

  /// No description provided for @recapEmpty.
  ///
  /// In en, this message translates to:
  /// **'No workouts in {month} yet. Your first one opens this up.'**
  String recapEmpty(String month);

  /// No description provided for @recapClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get recapClose;

  /// No description provided for @recapShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get recapShare;

  /// No description provided for @recapWorkoutsKicker.
  ///
  /// In en, this message translates to:
  /// **'This month you trained'**
  String get recapWorkoutsKicker;

  /// No description provided for @recapWorkouts.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{workout} other{workouts}}'**
  String recapWorkouts(int n);

  /// No description provided for @recapDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{On one day} other{On {n} different days}}'**
  String recapDays(int n);

  /// No description provided for @recapTimeKicker.
  ///
  /// In en, this message translates to:
  /// **'Time under the bar'**
  String get recapTimeKicker;

  /// No description provided for @recapLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest session: {time}, on {date}'**
  String recapLongest(String time, String date);

  /// No description provided for @recapVolumeKicker.
  ///
  /// In en, this message translates to:
  /// **'You moved'**
  String get recapVolumeKicker;

  /// No description provided for @recapCars.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Like lifting a car} other{Like lifting {count} cars}}'**
  String recapCars(int n, String count);

  /// No description provided for @recapTop.
  ///
  /// In en, this message translates to:
  /// **'Most of it: {name}, {volume}'**
  String recapTop(String name, String volume);

  /// No description provided for @recapMuscleKicker.
  ///
  /// In en, this message translates to:
  /// **'Muscle of the month'**
  String get recapMuscleKicker;

  /// No description provided for @recapRecordsKicker.
  ///
  /// In en, this message translates to:
  /// **'New records'**
  String get recapRecordsKicker;

  /// No description provided for @recapNoRecords.
  ///
  /// In en, this message translates to:
  /// **'No records this time, but {n} sets went in the bank.'**
  String recapNoRecords(int n);

  /// No description provided for @recapHabitKicker.
  ///
  /// In en, this message translates to:
  /// **'Your moment'**
  String get recapHabitKicker;

  /// No description provided for @recapHabitStart.
  ///
  /// In en, this message translates to:
  /// **'You usually start at {time}'**
  String recapHabitStart(String time);

  /// No description provided for @recapShareKicker.
  ///
  /// In en, this message translates to:
  /// **'Your month, ready to share'**
  String get recapShareKicker;

  /// No description provided for @recapTickWorkouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get recapTickWorkouts;

  /// No description provided for @recapTickTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get recapTickTime;

  /// No description provided for @recapTickVolume.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get recapTickVolume;

  /// No description provided for @recapTickRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get recapTickRecords;

  /// No description provided for @recapAvg.
  ///
  /// In en, this message translates to:
  /// **'{n} min per workout on average'**
  String recapAvg(int n);

  /// No description provided for @recapLiftKicker.
  ///
  /// In en, this message translates to:
  /// **'Exercise of the month'**
  String get recapLiftKicker;

  /// No description provided for @recapBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get recapBest;

  /// No description provided for @recapTimes.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get recapTimes;

  /// No description provided for @recapDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get recapDaysLabel;

  /// No description provided for @recapAvgLabel.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get recapAvgLabel;

  /// No description provided for @recapCalendarLine.
  ///
  /// In en, this message translates to:
  /// **'{workouts} workouts on {days} days'**
  String recapCalendarLine(int workouts, int days);

  /// No description provided for @recapFavLabel.
  ///
  /// In en, this message translates to:
  /// **'Your day'**
  String get recapFavLabel;

  /// No description provided for @recapWatermark.
  ///
  /// In en, this message translates to:
  /// **'free gym log'**
  String get recapWatermark;

  /// No description provided for @recapTickSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get recapTickSteps;

  /// No description provided for @recapTickFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get recapTickFood;

  /// No description provided for @recapCardioKicker.
  ///
  /// In en, this message translates to:
  /// **'Cardio'**
  String get recapCardioKicker;

  /// No description provided for @recapCardioTime.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min across {n, plural, =1{one workout} other{{n} workouts}}'**
  String recapCardioTime(int minutes, int n);

  /// No description provided for @recapCardioCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{One cardio workout} other{{n} cardio workouts}}'**
  String recapCardioCount(int n);

  /// No description provided for @recapCardioTop.
  ///
  /// In en, this message translates to:
  /// **'Your go-to: {name}'**
  String recapCardioTop(String name);

  /// No description provided for @recapStepsKicker.
  ///
  /// In en, this message translates to:
  /// **'You walked'**
  String get recapStepsKicker;

  /// No description provided for @recapStepsWord.
  ///
  /// In en, this message translates to:
  /// **'steps'**
  String get recapStepsWord;

  /// No description provided for @recapStepsAvg.
  ///
  /// In en, this message translates to:
  /// **'{value} a day on average'**
  String recapStepsAvg(String value);

  /// No description provided for @recapStepsBest.
  ///
  /// In en, this message translates to:
  /// **'Best day: {value}, {date}'**
  String recapStepsBest(String value, String date);

  /// No description provided for @recapFoodKicker.
  ///
  /// In en, this message translates to:
  /// **'On your plate'**
  String get recapFoodKicker;

  /// No description provided for @recapLiftRest.
  ///
  /// In en, this message translates to:
  /// **'Right behind it'**
  String get recapLiftRest;

  /// No description provided for @recapSameAs.
  ///
  /// In en, this message translates to:
  /// **'Same as in {month}'**
  String recapSameAs(String month);

  /// No description provided for @recapMoreThan.
  ///
  /// In en, this message translates to:
  /// **'{value} more than in {month}'**
  String recapMoreThan(String value, String month);

  /// No description provided for @recapLessThan.
  ///
  /// In en, this message translates to:
  /// **'{value} less than in {month}'**
  String recapLessThan(String value, String month);

  /// No description provided for @recapTickMedals.
  ///
  /// In en, this message translates to:
  /// **'Medals'**
  String get recapTickMedals;

  /// No description provided for @recapTickSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get recapTickSleep;

  /// No description provided for @recapMedalsKicker.
  ///
  /// In en, this message translates to:
  /// **'Medals you won'**
  String get recapMedalsKicker;

  /// No description provided for @recapMedalsMore.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{And one more} other{And {n} more}}'**
  String recapMedalsMore(int n);

  /// No description provided for @recapSleepKicker.
  ///
  /// In en, this message translates to:
  /// **'You slept'**
  String get recapSleepKicker;

  /// No description provided for @recapSleepAvg.
  ///
  /// In en, this message translates to:
  /// **'a night on average'**
  String get recapSleepAvg;

  /// No description provided for @recapSleepBest.
  ///
  /// In en, this message translates to:
  /// **'Best night: {value}, {date}'**
  String recapSleepBest(String value, String date);

  /// No description provided for @recapCardSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get recapCardSummary;

  /// No description provided for @recapCardCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get recapCardCalendar;

  /// No description provided for @recapCardLift.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get recapCardLift;

  /// No description provided for @recapPeakKicker.
  ///
  /// In en, this message translates to:
  /// **'Your toughest session'**
  String get recapPeakKicker;

  /// No description provided for @recapTickPeak.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get recapTickPeak;

  /// No description provided for @recapFreshKicker.
  ///
  /// In en, this message translates to:
  /// **'First time this month'**
  String get recapFreshKicker;

  /// No description provided for @recapFresh.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{new exercise} other{new exercises}}'**
  String recapFresh(int n);

  /// No description provided for @recapTickFresh.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get recapTickFresh;

  /// No description provided for @recapYearWorkoutsKicker.
  ///
  /// In en, this message translates to:
  /// **'This year you trained'**
  String get recapYearWorkoutsKicker;

  /// No description provided for @recapYearMuscleKicker.
  ///
  /// In en, this message translates to:
  /// **'Muscle of the year'**
  String get recapYearMuscleKicker;

  /// No description provided for @recapYearShareKicker.
  ///
  /// In en, this message translates to:
  /// **'Your year, ready to share'**
  String get recapYearShareKicker;

  /// No description provided for @recapYearLiftKicker.
  ///
  /// In en, this message translates to:
  /// **'Exercise of the year'**
  String get recapYearLiftKicker;

  /// No description provided for @recapYearFreshKicker.
  ///
  /// In en, this message translates to:
  /// **'First time this year'**
  String get recapYearFreshKicker;

  /// No description provided for @recapYearFoodStarKicker.
  ///
  /// In en, this message translates to:
  /// **'Your food of the year'**
  String get recapYearFoodStarKicker;

  /// No description provided for @recapBestMonth.
  ///
  /// In en, this message translates to:
  /// **'Best month: {month}, with {n, plural, =1{1 workout} other{{n} workouts}}'**
  String recapBestMonth(String month, int n);

  /// No description provided for @recapStreak.
  ///
  /// In en, this message translates to:
  /// **'{n} days in a row, your longest streak'**
  String recapStreak(int n);

  /// No description provided for @recapYearAgo.
  ///
  /// In en, this message translates to:
  /// **'A year ago: {n, plural, =1{1 workout} other{{n} workouts}}'**
  String recapYearAgo(int n);

  /// No description provided for @recapForgot.
  ///
  /// In en, this message translates to:
  /// **'Left out this month: {muscle}'**
  String recapForgot(String muscle);

  /// No description provided for @recapFoodProtein.
  ///
  /// In en, this message translates to:
  /// **'protein a day · goal {goal} g'**
  String recapFoodProtein(int goal);

  /// No description provided for @recapFoodStarDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{On your plate 1 day} other{On your plate {n} days}}'**
  String recapFoodStarDays(int n);

  /// No description provided for @recapFoodProteinLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein · g/day'**
  String get recapFoodProteinLabel;

  /// No description provided for @recapFoodGoalDays.
  ///
  /// In en, this message translates to:
  /// **'Goal met'**
  String get recapFoodGoalDays;

  /// No description provided for @recapFoodWaterLabel.
  ///
  /// In en, this message translates to:
  /// **'Water/day'**
  String get recapFoodWaterLabel;

  /// No description provided for @recapFoodTimes.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String recapFoodTimes(int n);

  /// No description provided for @recapFoodStarKicker.
  ///
  /// In en, this message translates to:
  /// **'Your food of the month'**
  String get recapFoodStarKicker;

  /// No description provided for @onbSpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it run smooth'**
  String get onbSpeedTitle;

  /// No description provided for @onbSpeedWhy.
  ///
  /// In en, this message translates to:
  /// **'Your phone seems to be working hard. Turn these off and everything will flow better: try them and watch the preview.'**
  String get onbSpeedWhy;

  /// No description provided for @onbSpeedMotion.
  ///
  /// In en, this message translates to:
  /// **'Animations'**
  String get onbSpeedMotion;

  /// No description provided for @onbSpeedBlurHint.
  ///
  /// In en, this message translates to:
  /// **'Frosted glass behind sheets and bars'**
  String get onbSpeedBlurHint;

  /// No description provided for @onbSpeedMotionHint.
  ///
  /// In en, this message translates to:
  /// **'Screens and sheets that slide in'**
  String get onbSpeedMotionHint;

  /// No description provided for @onbSpeedLater.
  ///
  /// In en, this message translates to:
  /// **'You can change it anytime in Settings › General › Performance.'**
  String get onbSpeedLater;

  /// No description provided for @notifSoundSetting.
  ///
  /// In en, this message translates to:
  /// **'Notification sounds'**
  String get notifSoundSetting;

  /// No description provided for @notifSoundRowHint.
  ///
  /// In en, this message translates to:
  /// **'How each kind of reminder sounds'**
  String get notifSoundRowHint;

  /// No description provided for @notifSoundHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a sound for each kind of reminder. From phone opens your phone sounds, and on most phones you can add your own song there.'**
  String get notifSoundHint;

  /// No description provided for @notifSoundTrain.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get notifSoundTrain;

  /// No description provided for @notifSoundFood.
  ///
  /// In en, this message translates to:
  /// **'Food, supplements and fasting'**
  String get notifSoundFood;

  /// No description provided for @notifSoundOther.
  ///
  /// In en, this message translates to:
  /// **'Photos and measurements'**
  String get notifSoundOther;

  /// No description provided for @notifSoundNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get notifSoundNormal;

  /// No description provided for @notifSoundPhone.
  ///
  /// In en, this message translates to:
  /// **'From phone'**
  String get notifSoundPhone;

  /// No description provided for @notifSoundSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get notifSoundSilent;

  /// No description provided for @notifSoundPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Tap one to hear it. It saves right away.'**
  String get notifSoundPhoneHint;

  /// No description provided for @notifSoundMore.
  ///
  /// In en, this message translates to:
  /// **'Another file…'**
  String get notifSoundMore;

  /// No description provided for @notifSoundChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get notifSoundChange;

  /// No description provided for @workoutNoteAdd.
  ///
  /// In en, this message translates to:
  /// **'Pinned note: seat, grip, machine…'**
  String get workoutNoteAdd;

  /// No description provided for @autoProgressSetting.
  ///
  /// In en, this message translates to:
  /// **'Auto progression'**
  String get autoProgressSetting;

  /// No description provided for @autoProgressRowHint.
  ///
  /// In en, this message translates to:
  /// **'What it suggests for next time'**
  String get autoProgressRowHint;

  /// No description provided for @autoProgressOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoProgressOff;

  /// No description provided for @autoProgressWeight.
  ///
  /// In en, this message translates to:
  /// **'Add weight'**
  String get autoProgressWeight;

  /// No description provided for @autoProgressReps.
  ///
  /// In en, this message translates to:
  /// **'Add reps'**
  String get autoProgressReps;

  /// No description provided for @autoProgressHint.
  ///
  /// In en, this message translates to:
  /// **'When you start a workout, GymMane fills in the next step for each exercise. With Add reps you add one rep per set up to 12, then the weight goes up and you start again at 8. You can still tune each exercise on its page.'**
  String get autoProgressHint;

  /// No description provided for @noteFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get noteFolders;

  /// No description provided for @noteFolderNew.
  ///
  /// In en, this message translates to:
  /// **'New folder'**
  String get noteFolderNew;

  /// No description provided for @noteFolderEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit folder'**
  String get noteFolderEdit;

  /// No description provided for @noteFolderName.
  ///
  /// In en, this message translates to:
  /// **'Folder name'**
  String get noteFolderName;

  /// No description provided for @noteFolderLabel.
  ///
  /// In en, this message translates to:
  /// **'Folder'**
  String get noteFolderLabel;

  /// No description provided for @noteFolderNone.
  ///
  /// In en, this message translates to:
  /// **'No folder'**
  String get noteFolderNone;

  /// No description provided for @noteFolderDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete the folder?'**
  String get noteFolderDelete;

  /// No description provided for @noteFolderDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Notes are kept: they just leave the folder.'**
  String get noteFolderDeleteBody;

  /// No description provided for @foodArchivedToast.
  ///
  /// In en, this message translates to:
  /// **'Food archived'**
  String get foodArchivedToast;

  /// No description provided for @planArchivedToast.
  ///
  /// In en, this message translates to:
  /// **'Plan archived'**
  String get planArchivedToast;

  /// No description provided for @suppArchivedToast.
  ///
  /// In en, this message translates to:
  /// **'Supplement archived'**
  String get suppArchivedToast;

  /// No description provided for @voiceSetting.
  ///
  /// In en, this message translates to:
  /// **'Workout voice'**
  String get voiceSetting;

  /// No description provided for @voiceSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Says your next set and counts down the end of the rest, with the phone voice'**
  String get voiceSettingHint;

  /// No description provided for @voiceHello.
  ///
  /// In en, this message translates to:
  /// **'Voice on'**
  String get voiceHello;

  /// No description provided for @voiceRest.
  ///
  /// In en, this message translates to:
  /// **'Rest {time}.'**
  String voiceRest(String time);

  /// No description provided for @voiceNext.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}, {load}.'**
  String voiceNext(String name, String load);

  /// No description provided for @voiceLoad.
  ///
  /// In en, this message translates to:
  /// **'{reps} reps at {weight}'**
  String voiceLoad(int reps, String weight);

  /// No description provided for @voiceReps.
  ///
  /// In en, this message translates to:
  /// **'{reps} reps'**
  String voiceReps(int reps);

  /// No description provided for @voiceGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go!'**
  String get voiceGo;

  /// No description provided for @deloadSetting.
  ///
  /// In en, this message translates to:
  /// **'Deload week'**
  String get deloadSetting;

  /// No description provided for @deloadOff.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get deloadOff;

  /// No description provided for @deloadEvery.
  ///
  /// In en, this message translates to:
  /// **'Every {weeks} weeks'**
  String deloadEvery(int weeks);

  /// No description provided for @deloadHint.
  ///
  /// In en, this message translates to:
  /// **'Every few weeks, an easier one to recover: half the sets and 10 % less weight. That week does not count for progression.'**
  String get deloadHint;

  /// No description provided for @deloadRowHint.
  ///
  /// In en, this message translates to:
  /// **'An easy week every few weeks'**
  String get deloadRowHint;

  /// No description provided for @deloadNow.
  ///
  /// In en, this message translates to:
  /// **'Deload week'**
  String get deloadNow;

  /// No description provided for @deloadNowHint.
  ///
  /// In en, this message translates to:
  /// **'Today, half the sets and 10 % less weight'**
  String get deloadNowHint;

  /// No description provided for @deloadIn.
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, =0{This week} =1{Next week} other{In {weeks} weeks}}'**
  String deloadIn(int weeks);

  /// No description provided for @deloadSkip.
  ///
  /// In en, this message translates to:
  /// **'Train as usual'**
  String get deloadSkip;

  /// No description provided for @voiceSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'How the voice works'**
  String get voiceSheetTitle;

  /// No description provided for @voicePointRest.
  ///
  /// In en, this message translates to:
  /// **'When you tick a set, it tells you the rest time and what comes next.'**
  String get voicePointRest;

  /// No description provided for @voicePointCount.
  ///
  /// In en, this message translates to:
  /// **'It counts 3, 2, 1 at the end of the rest and calls you back.'**
  String get voicePointCount;

  /// No description provided for @voicePointPhone.
  ///
  /// In en, this message translates to:
  /// **'It uses your phone\'s voice and plays over your music.'**
  String get voicePointPhone;

  /// No description provided for @voiceTry.
  ///
  /// In en, this message translates to:
  /// **'Try the voice'**
  String get voiceTry;

  /// No description provided for @voiceNoEngine.
  ///
  /// In en, this message translates to:
  /// **'Your phone has no voice engine turned on.'**
  String get voiceNoEngine;

  /// No description provided for @voiceNoLang.
  ///
  /// In en, this message translates to:
  /// **'Your language\'s voice is missing. Download it in your phone\'s voice settings.'**
  String get voiceNoLang;

  /// No description provided for @voiceOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Voice settings'**
  String get voiceOpenSettings;

  /// No description provided for @voiceMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute} other{{count} minutes}}'**
  String voiceMinutes(int count);

  /// No description provided for @voiceSeconds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 second} other{{count} seconds}}'**
  String voiceSeconds(int count);

  /// No description provided for @voiceAnd.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get voiceAnd;

  /// No description provided for @repRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Best weight by reps'**
  String get repRecordsTitle;

  /// No description provided for @suppUnitCapsule.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{capsule} other{capsules}}'**
  String suppUnitCapsule(int n);

  /// No description provided for @suppUnitPill.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{pill} other{pills}}'**
  String suppUnitPill(int n);

  /// No description provided for @suppUnitScoop.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{scoop} other{scoops}}'**
  String suppUnitScoop(int n);

  /// No description provided for @suppUnitDrop.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{drop} other{drops}}'**
  String suppUnitDrop(int n);

  /// No description provided for @suppUnitServing.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{serving} other{servings}}'**
  String suppUnitServing(int n);

  /// No description provided for @suppUnitIu.
  ///
  /// In en, this message translates to:
  /// **'IU'**
  String get suppUnitIu;

  /// No description provided for @suppLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get suppLeft;

  /// No description provided for @suppLeftHint.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get suppLeftHint;

  /// No description provided for @suppLeftFor.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Left for 1 day} other{Left for {n} days}}'**
  String suppLeftFor(int n);

  /// No description provided for @suppForDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 day} other{{n} days}}'**
  String suppForDays(int n);

  /// No description provided for @suppRanOut.
  ///
  /// In en, this message translates to:
  /// **'Ran out'**
  String get suppRanOut;

  /// No description provided for @lightSession.
  ///
  /// In en, this message translates to:
  /// **'Light session'**
  String get lightSession;

  /// No description provided for @lightSessionHint.
  ///
  /// In en, this message translates to:
  /// **'Saved in your history and stats, but it won\'t change your next targets.'**
  String get lightSessionHint;

  /// No description provided for @lightSessionNote.
  ///
  /// In en, this message translates to:
  /// **'Doesn\'t count for progression'**
  String get lightSessionNote;

  /// No description provided for @lightSessionOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get lightSessionOff;

  /// No description provided for @eachSideRepsHint.
  ///
  /// In en, this message translates to:
  /// **'Log the left and right reps separately. Progression follows the weaker side.'**
  String get eachSideRepsHint;

  /// No description provided for @repsLeftCol.
  ///
  /// In en, this message translates to:
  /// **'REPS L'**
  String get repsLeftCol;

  /// No description provided for @repsRightCol.
  ///
  /// In en, this message translates to:
  /// **'REPS R'**
  String get repsRightCol;

  /// No description provided for @repsLeftTitle.
  ///
  /// In en, this message translates to:
  /// **'LEFT REPS'**
  String get repsLeftTitle;

  /// No description provided for @repsRightTitle.
  ///
  /// In en, this message translates to:
  /// **'RIGHT REPS'**
  String get repsRightTitle;

  /// No description provided for @sidesReps.
  ///
  /// In en, this message translates to:
  /// **'L{l} R{r}'**
  String sidesReps(int l, int r);

  /// No description provided for @progSchemeTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight progression'**
  String get progSchemeTitle;

  /// No description provided for @groupMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move group up'**
  String get groupMoveUp;

  /// No description provided for @groupMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move group down'**
  String get groupMoveDown;

  /// No description provided for @mealAiRow.
  ///
  /// In en, this message translates to:
  /// **'Ask an AI'**
  String get mealAiRow;

  /// No description provided for @mealAiRowHint.
  ///
  /// In en, this message translates to:
  /// **'Copy a request, paste the answer'**
  String get mealAiRowHint;

  /// No description provided for @mealAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Meals with AI'**
  String get mealAiTitle;

  /// No description provided for @mealAiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Works with any chatbot. The app stays offline.'**
  String get mealAiSubtitle;

  /// No description provided for @mealAiStepAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask'**
  String get mealAiStepAsk;

  /// No description provided for @mealAiStepPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get mealAiStepPaste;

  /// No description provided for @mealAiWholeDay.
  ///
  /// In en, this message translates to:
  /// **'Whole day'**
  String get mealAiWholeDay;

  /// No description provided for @mealAiTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get mealAiTarget;

  /// No description provided for @mealAiLeft.
  ///
  /// In en, this message translates to:
  /// **'You have {kcal} and {protein} g of protein left today'**
  String mealAiLeft(String kcal, int protein);

  /// No description provided for @mealAiStyle.
  ///
  /// In en, this message translates to:
  /// **'Your taste'**
  String get mealAiStyle;

  /// No description provided for @mealAiTagProtein.
  ///
  /// In en, this message translates to:
  /// **'High protein'**
  String get mealAiTagProtein;

  /// No description provided for @mealAiTagVeggie.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get mealAiTagVeggie;

  /// No description provided for @mealAiTagVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get mealAiTagVegan;

  /// No description provided for @mealAiTagNoGluten.
  ///
  /// In en, this message translates to:
  /// **'Gluten free'**
  String get mealAiTagNoGluten;

  /// No description provided for @mealAiTagNoLactose.
  ///
  /// In en, this message translates to:
  /// **'Lactose free'**
  String get mealAiTagNoLactose;

  /// No description provided for @mealAiTagQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick'**
  String get mealAiTagQuick;

  /// No description provided for @mealAiTagNoCook.
  ///
  /// In en, this message translates to:
  /// **'No cooking'**
  String get mealAiTagNoCook;

  /// No description provided for @mealAiTagCheap.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get mealAiTagCheap;

  /// No description provided for @mealAiNotesHint.
  ///
  /// In en, this message translates to:
  /// **'I have at home… I don’t like… allergies…'**
  String get mealAiNotesHint;

  /// No description provided for @mealAiOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get mealAiOptions;

  /// No description provided for @mealAiCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy request'**
  String get mealAiCopy;

  /// No description provided for @mealAiCopied.
  ///
  /// In en, this message translates to:
  /// **'Request copied'**
  String get mealAiCopied;

  /// No description provided for @mealAiCopiedHint.
  ///
  /// In en, this message translates to:
  /// **'Paste it into your AI and come back here with the answer'**
  String get mealAiCopiedHint;

  /// No description provided for @mealAiShowText.
  ///
  /// In en, this message translates to:
  /// **'See the request'**
  String get mealAiShowText;

  /// No description provided for @mealAiHideText.
  ///
  /// In en, this message translates to:
  /// **'Hide the request'**
  String get mealAiHideText;

  /// No description provided for @mealAiPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the AI’s answer here'**
  String get mealAiPasteHint;

  /// No description provided for @mealAiReview.
  ///
  /// In en, this message translates to:
  /// **'Review answer'**
  String get mealAiReview;

  /// No description provided for @mealAiUnreadable.
  ///
  /// In en, this message translates to:
  /// **'I couldn’t find any food in that text'**
  String get mealAiUnreadable;

  /// No description provided for @mealAiUnreadableHint.
  ///
  /// In en, this message translates to:
  /// **'Ask the AI to send only the JSON, in one code block, with the format of the request.'**
  String get mealAiUnreadableHint;

  /// No description provided for @mealAiCopyFix.
  ///
  /// In en, this message translates to:
  /// **'Copy that sentence'**
  String get mealAiCopyFix;

  /// No description provided for @mealAiOption.
  ///
  /// In en, this message translates to:
  /// **'Option {n}'**
  String mealAiOption(int n);

  /// No description provided for @mealAiAddTo.
  ///
  /// In en, this message translates to:
  /// **'Add to {meal}'**
  String mealAiAddTo(String meal);

  /// No description provided for @mealAiAddDay.
  ///
  /// In en, this message translates to:
  /// **'Add to today'**
  String get mealAiAddDay;

  /// No description provided for @mealAiAddPick.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get mealAiAddPick;

  /// No description provided for @mealAiAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 food added} other{{n} foods added}}'**
  String mealAiAdded(int n);

  /// No description provided for @mealAiSaveRecipe.
  ///
  /// In en, this message translates to:
  /// **'Save as a recipe'**
  String get mealAiSaveRecipe;

  /// No description provided for @mealAiSavePlan.
  ///
  /// In en, this message translates to:
  /// **'Save as a plan'**
  String get mealAiSavePlan;

  /// No description provided for @mealAiRecipeSaved.
  ///
  /// In en, this message translates to:
  /// **'Recipe saved'**
  String get mealAiRecipeSaved;

  /// No description provided for @mealAiPlanSaved.
  ///
  /// In en, this message translates to:
  /// **'Plan saved'**
  String get mealAiPlanSaved;

  /// No description provided for @mealAiFlagEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated by the AI'**
  String get mealAiFlagEstimated;

  /// No description provided for @mealAiFlagAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Calories fixed to match the macros'**
  String get mealAiFlagAdjusted;

  /// No description provided for @mealAiFlagDoubtful.
  ///
  /// In en, this message translates to:
  /// **'Doesn’t add up, check it'**
  String get mealAiFlagDoubtful;

  /// No description provided for @mealAiFlagNoValues.
  ///
  /// In en, this message translates to:
  /// **'No nutrition values'**
  String get mealAiFlagNoValues;

  /// No description provided for @mealAiFlagNoAmount.
  ///
  /// In en, this message translates to:
  /// **'No amount given'**
  String get mealAiFlagNoAmount;

  /// No description provided for @mealAiTruncated.
  ///
  /// In en, this message translates to:
  /// **'The answer looks cut off. I kept the complete foods.'**
  String get mealAiTruncated;

  /// No description provided for @mealAiAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get mealAiAmount;

  /// No description provided for @mealAiTargetLine.
  ///
  /// In en, this message translates to:
  /// **'Target {kcal}'**
  String mealAiTargetLine(String kcal);

  /// No description provided for @mealAiNothingChosen.
  ///
  /// In en, this message translates to:
  /// **'Turn on at least one food'**
  String get mealAiNothingChosen;

  /// No description provided for @cholesterolLabel.
  ///
  /// In en, this message translates to:
  /// **'Cholesterol'**
  String get cholesterolLabel;

  /// No description provided for @mealAiFlagMatched.
  ///
  /// In en, this message translates to:
  /// **'Same as a food you saved'**
  String get mealAiFlagMatched;

  /// No description provided for @mealAiNotSame.
  ///
  /// In en, this message translates to:
  /// **'Not the same'**
  String get mealAiNotSame;

  /// No description provided for @homeOrderRow.
  ///
  /// In en, this message translates to:
  /// **'Order of sections'**
  String get homeOrderRow;

  /// No description provided for @homeOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Hold and drag to change the order of Home.'**
  String get homeOrderHint;

  /// No description provided for @homeOrderFolders.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get homeOrderFolders;

  /// No description provided for @equipNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get equipNew;

  /// No description provided for @equipNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New equipment'**
  String get equipNewTitle;

  /// No description provided for @equipNewHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Weight belt'**
  String get equipNewHint;

  /// No description provided for @homeOrderWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Week checks'**
  String get homeOrderWeekdays;

  /// No description provided for @repsMaxTitle.
  ///
  /// In en, this message translates to:
  /// **'Reps up to'**
  String get repsMaxTitle;

  /// No description provided for @repsRangeHint.
  ///
  /// In en, this message translates to:
  /// **'Long press the reps to set a range like 8-12.'**
  String get repsRangeHint;

  /// No description provided for @repsRangeClear.
  ///
  /// In en, this message translates to:
  /// **'Remove range'**
  String get repsRangeClear;

  /// No description provided for @noteLinksLabel.
  ///
  /// In en, this message translates to:
  /// **'LINKS'**
  String get noteLinksLabel;

  /// No description provided for @noteLinkAdd.
  ///
  /// In en, this message translates to:
  /// **'Add link'**
  String get noteLinkAdd;

  /// No description provided for @noteLinkEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit link'**
  String get noteLinkEdit;

  /// No description provided for @noteLinkNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get noteLinkNameHint;

  /// No description provided for @noteLinkUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Web address'**
  String get noteLinkUrlHint;

  /// No description provided for @noteLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'That address doesn\'t look right'**
  String get noteLinkInvalid;

  /// No description provided for @changeRest.
  ///
  /// In en, this message translates to:
  /// **'Rest between exercises'**
  String get changeRest;

  /// No description provided for @changeRestHint.
  ///
  /// In en, this message translates to:
  /// **'After the last set, before the next exercise'**
  String get changeRestHint;

  /// No description provided for @notifSuppTake.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get notifSuppTake;

  /// No description provided for @sideRest.
  ///
  /// In en, this message translates to:
  /// **'Rest between sides'**
  String get sideRest;

  /// No description provided for @sideRestHint.
  ///
  /// In en, this message translates to:
  /// **'Per-side exercises: the first ✓ ends one side'**
  String get sideRestHint;

  /// No description provided for @gfxCompat.
  ///
  /// In en, this message translates to:
  /// **'Compatible graphics'**
  String get gfxCompat;

  /// No description provided for @gfxCompatHint.
  ///
  /// In en, this message translates to:
  /// **'For phones where letters look broken. Blur stays, a few effects get simpler'**
  String get gfxCompatHint;

  /// No description provided for @gfxRestartTitle.
  ///
  /// In en, this message translates to:
  /// **'Restart GymMane?'**
  String get gfxRestartTitle;

  /// No description provided for @gfxRestartBody.
  ///
  /// In en, this message translates to:
  /// **'It closes and opens again to change how it draws the screen. Nothing you saved is lost.'**
  String get gfxRestartBody;

  /// No description provided for @gfxRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get gfxRestart;

  /// No description provided for @webSynced.
  ///
  /// In en, this message translates to:
  /// **'Updated with changes from another device'**
  String get webSynced;

  /// No description provided for @webSyncedPhone.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s changes are in'**
  String get webSyncedPhone;

  /// No description provided for @webWelcomeBlurb.
  ///
  /// In en, this message translates to:
  /// **'Everything stays on your own server. No account, no cloud, nothing to pay.'**
  String get webWelcomeBlurb;

  /// No description provided for @webOwnServer.
  ///
  /// In en, this message translates to:
  /// **'Your server, your rules'**
  String get webOwnServer;

  /// No description provided for @webOwnServerWhy.
  ///
  /// In en, this message translates to:
  /// **'No accounts and no third-party cloud. Your data lives where you run it.'**
  String get webOwnServerWhy;

  /// No description provided for @webServerSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved on your server'**
  String get webServerSaved;

  /// No description provided for @webServerOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach your server'**
  String get webServerOffline;

  /// No description provided for @webServerLocal.
  ///
  /// In en, this message translates to:
  /// **'Saved in this browser'**
  String get webServerLocal;

  /// No description provided for @webServerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your server'**
  String get webServerTitle;

  /// No description provided for @webPhoneLast.
  ///
  /// In en, this message translates to:
  /// **'Last copy from your phone: {date}'**
  String webPhoneLast(String date);

  /// No description provided for @webPhoneNone.
  ///
  /// In en, this message translates to:
  /// **'No copy from your phone yet'**
  String get webPhoneNone;

  /// No description provided for @webPhoneScan.
  ///
  /// In en, this message translates to:
  /// **'Get from phone'**
  String get webPhoneScan;

  /// No description provided for @webPhoneExport.
  ///
  /// In en, this message translates to:
  /// **'Send to phone'**
  String get webPhoneExport;

  /// No description provided for @webPhoneExportDone.
  ///
  /// In en, this message translates to:
  /// **'Left in the shared folder. Your phone brings it in when it syncs'**
  String get webPhoneExportDone;

  /// No description provided for @webPhoneImported.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s changes are in'**
  String get webPhoneImported;

  /// No description provided for @webPhoneNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing new from your phone'**
  String get webPhoneNothing;

  /// No description provided for @webPhoneHow.
  ///
  /// In en, this message translates to:
  /// **'Turn on automatic backups on your phone into a folder you sync with Syncthing. The server and the phone bring in each other\'s changes on their own, and merging never deletes anything.'**
  String get webPhoneHow;

  /// No description provided for @webPhoneGuide.
  ///
  /// In en, this message translates to:
  /// **'How to set it up'**
  String get webPhoneGuide;

  /// No description provided for @webSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get webSignOut;

  /// No description provided for @wearSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get wearSyncTitle;

  /// No description provided for @wearSyncNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get wearSyncNever;

  /// No description provided for @wearSyncLast.
  ///
  /// In en, this message translates to:
  /// **'Synced {when}'**
  String wearSyncLast(String when);

  /// No description provided for @wearSyncWaiting.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 workout waiting to go to the phone} other{{n} workouts waiting to go to the phone}}'**
  String wearSyncWaiting(int n);

  /// No description provided for @wearSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get wearSyncNow;

  /// No description provided for @wearSyncHow.
  ///
  /// In en, this message translates to:
  /// **'On your phone, turn on Settings › Wear OS watch and open GymMane on both.'**
  String get wearSyncHow;

  /// No description provided for @routinesOrder.
  ///
  /// In en, this message translates to:
  /// **'Reorder routines'**
  String get routinesOrder;

  /// No description provided for @routinesOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to change the order they show in.'**
  String get routinesOrderHint;

  /// No description provided for @webPhoneOff.
  ///
  /// In en, this message translates to:
  /// **'Phone sync is off on this server'**
  String get webPhoneOff;

  /// No description provided for @toolGroupBody.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get toolGroupBody;

  /// No description provided for @toolNameProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get toolNameProtein;

  /// No description provided for @toolTitleProtein.
  ///
  /// In en, this message translates to:
  /// **'Daily protein'**
  String get toolTitleProtein;

  /// No description provided for @toolDescProtein.
  ///
  /// In en, this message translates to:
  /// **'How much protein a day'**
  String get toolDescProtein;

  /// No description provided for @toolHintProtein.
  ///
  /// In en, this message translates to:
  /// **'Grams a day, spread over your meals'**
  String get toolHintProtein;

  /// No description provided for @proteinGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get proteinGoalLabel;

  /// No description provided for @proteinExplain.
  ///
  /// In en, this message translates to:
  /// **'Based on the range most studies agree on for people who train: more when you are losing weight, to keep your muscle. Going over it is safe, it just adds little.'**
  String get proteinExplain;

  /// No description provided for @toolNameWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get toolNameWater;

  /// No description provided for @toolTitleWater.
  ///
  /// In en, this message translates to:
  /// **'Daily water'**
  String get toolTitleWater;

  /// No description provided for @toolDescWater.
  ///
  /// In en, this message translates to:
  /// **'How much to drink a day'**
  String get toolDescWater;

  /// No description provided for @toolHintWater.
  ///
  /// In en, this message translates to:
  /// **'Litres a day, food included'**
  String get toolHintWater;

  /// No description provided for @waterTrainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Training a day'**
  String get waterTrainingLabel;

  /// No description provided for @waterExplain.
  ///
  /// In en, this message translates to:
  /// **'About 35 ml per kilo of body weight, plus some extra for each minute you train. Drink more on hot days.'**
  String get waterExplain;

  /// No description provided for @autoBackupSync.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get autoBackupSync;

  /// No description provided for @autoBackupMerged.
  ///
  /// In en, this message translates to:
  /// **'Changes from your other devices are in'**
  String get autoBackupMerged;

  /// No description provided for @autoBackupShareHint.
  ///
  /// In en, this message translates to:
  /// **'Share this folder with Syncthing and each device brings in what the others leave here.'**
  String get autoBackupShareHint;

  /// No description provided for @autoBackupKeepSync.
  ///
  /// In en, this message translates to:
  /// **'Keep devices in sync'**
  String get autoBackupKeepSync;

  /// No description provided for @autoBackupKeepSyncHint.
  ///
  /// In en, this message translates to:
  /// **'Saves after each change and checks the folder every few minutes'**
  String get autoBackupKeepSyncHint;

  /// No description provided for @webPhoneFolder.
  ///
  /// In en, this message translates to:
  /// **'Shared folder'**
  String get webPhoneFolder;

  /// No description provided for @webPhoneFolderHow.
  ///
  /// In en, this message translates to:
  /// **'Chosen when you install the server. To change it, set GYMMANE_SYNC in the server\'s .env file and restart it.'**
  String get webPhoneFolderHow;

  /// No description provided for @webPhoneOffHow.
  ///
  /// In en, this message translates to:
  /// **'To turn it on, remove GYMMANE_SYNC=off from the server\'s .env file and restart it.'**
  String get webPhoneOffHow;

  /// No description provided for @webPhoneDevices.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No phone has synced yet} =1{1 phone synced} other{{n} phones synced}}'**
  String webPhoneDevices(int n);

  /// No description provided for @webPhoneError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the folder: {error}'**
  String webPhoneError(String error);

  /// No description provided for @duplicateExercise.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicateExercise;

  /// No description provided for @exerciseCopyName.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String exerciseCopyName(String name);

  /// No description provided for @foodAiRow.
  ///
  /// In en, this message translates to:
  /// **'Fill in with an AI'**
  String get foodAiRow;

  /// No description provided for @foodAiRowHint.
  ///
  /// In en, this message translates to:
  /// **'From a label, a screenshot or a link'**
  String get foodAiRowHint;

  /// No description provided for @foodAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Food with AI'**
  String get foodAiTitle;

  /// No description provided for @foodAiHow.
  ///
  /// In en, this message translates to:
  /// **'Copy the request and paste it into any chatbot together with a photo of the nutrition label, a screenshot of the product or a link to it. Then paste its answer here.'**
  String get foodAiHow;

  /// No description provided for @foodAiCheck.
  ///
  /// In en, this message translates to:
  /// **'The form fills itself in. Check the values against the label before saving.'**
  String get foodAiCheck;

  /// No description provided for @foodAiFill.
  ///
  /// In en, this message translates to:
  /// **'Fill in the food'**
  String get foodAiFill;

  /// No description provided for @foodAiFilled.
  ///
  /// In en, this message translates to:
  /// **'Food filled in'**
  String get foodAiFilled;

  /// No description provided for @foodAiFilledHint.
  ///
  /// In en, this message translates to:
  /// **'Check the values before saving'**
  String get foodAiFilledHint;

  /// No description provided for @fastAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a past fast'**
  String get fastAdd;

  /// No description provided for @fastAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a fast'**
  String get fastAddTitle;

  /// No description provided for @fastEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit fast'**
  String get fastEditTitle;

  /// No description provided for @fastStartRow.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get fastStartRow;

  /// No description provided for @fastEndRow.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get fastEndRow;

  /// No description provided for @fastEndedAt.
  ///
  /// In en, this message translates to:
  /// **'When did you end it?'**
  String get fastEndedAt;

  /// No description provided for @fastLasted.
  ///
  /// In en, this message translates to:
  /// **'Lasted {time}'**
  String fastLasted(String time);

  /// No description provided for @fastErrFuture.
  ///
  /// In en, this message translates to:
  /// **'The end can\'t be later than now'**
  String get fastErrFuture;

  /// No description provided for @fastErrOrder.
  ///
  /// In en, this message translates to:
  /// **'The end has to come after the start'**
  String get fastErrOrder;

  /// No description provided for @fastErrShort.
  ///
  /// In en, this message translates to:
  /// **'A fast lasts at least 10 minutes'**
  String get fastErrShort;

  /// No description provided for @fastErrOverlap.
  ///
  /// In en, this message translates to:
  /// **'It overlaps another fast'**
  String get fastErrOverlap;

  /// No description provided for @fastSaved.
  ///
  /// In en, this message translates to:
  /// **'Fast saved'**
  String get fastSaved;

  /// No description provided for @fastAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust'**
  String get fastAdjust;

  /// No description provided for @keepCounting.
  ///
  /// In en, this message translates to:
  /// **'Keep counting'**
  String get keepCounting;

  /// No description provided for @keepCountingHint.
  ///
  /// In en, this message translates to:
  /// **'It beeps at your time and keeps going until you stop it'**
  String get keepCountingHint;

  /// No description provided for @holdOvertime.
  ///
  /// In en, this message translates to:
  /// **'Extra time'**
  String get holdOvertime;

  /// No description provided for @pairSetting.
  ///
  /// In en, this message translates to:
  /// **'Pair of dumbbells'**
  String get pairSetting;

  /// No description provided for @pairSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Log the weight of one. Volume counts both.'**
  String get pairSettingHint;

  /// No description provided for @helpCommon.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get helpCommon;

  /// No description provided for @helpQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get helpQuestions;

  /// No description provided for @helpNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches that. Try another word'**
  String get helpNoResults;

  /// No description provided for @helpLbQ.
  ///
  /// In en, this message translates to:
  /// **'Can I use lb for just one exercise?'**
  String get helpLbQ;

  /// No description provided for @helpLbA.
  ///
  /// In en, this message translates to:
  /// **'Yes. During the workout, open the exercise’s ⋯ menu and pick “{option}”.'**
  String helpLbA(String option);

  /// No description provided for @helpSupersetQ.
  ///
  /// In en, this message translates to:
  /// **'How do I make a superset?'**
  String get helpSupersetQ;

  /// No description provided for @helpSupersetA.
  ///
  /// In en, this message translates to:
  /// **'In the routine editor, tap the link between two exercises to chain them. Tap it again to turn the pair into a jump set, which rests between the two.'**
  String get helpSupersetA;

  /// No description provided for @helpRangeQ.
  ///
  /// In en, this message translates to:
  /// **'How do I set a rep range like 8-12?'**
  String get helpRangeQ;

  /// No description provided for @helpRangeA.
  ///
  /// In en, this message translates to:
  /// **'In the routine editor, long press the reps.'**
  String get helpRangeA;

  /// No description provided for @helpRestQ.
  ///
  /// In en, this message translates to:
  /// **'Can each exercise have its own rest?'**
  String get helpRestQ;

  /// No description provided for @helpRestA.
  ///
  /// In en, this message translates to:
  /// **'Yes: open the exercise › {settings} › {rest}. Your default rest is in Settings › {section}.'**
  String helpRestA(String settings, String rest, String section);

  /// No description provided for @helpSidesQ.
  ///
  /// In en, this message translates to:
  /// **'How do I log left and right separately?'**
  String get helpSidesQ;

  /// No description provided for @helpSidesA.
  ///
  /// In en, this message translates to:
  /// **'Open the exercise › {settings} › {sides}.'**
  String helpSidesA(String settings, String sides);

  /// No description provided for @helpPairQ.
  ///
  /// In en, this message translates to:
  /// **'Dumbbells: do I log one or both?'**
  String get helpPairQ;

  /// No description provided for @helpPairA.
  ///
  /// In en, this message translates to:
  /// **'One. Turn on “{pair}” in the exercise’s settings and the volume counts both.'**
  String helpPairA(String pair);

  /// No description provided for @helpKeepQ.
  ///
  /// In en, this message translates to:
  /// **'Can a timed set keep going past the time?'**
  String get helpKeepQ;

  /// No description provided for @helpKeepA.
  ///
  /// In en, this message translates to:
  /// **'Yes: turn on “{keep}” in the exercise’s settings. It beeps at your time and keeps counting until you stop it.'**
  String helpKeepA(String keep);

  /// No description provided for @helpDayOffQ.
  ///
  /// In en, this message translates to:
  /// **'How do I mark a rest, sick or travel day?'**
  String get helpDayOffQ;

  /// No description provided for @helpDayOffA.
  ///
  /// In en, this message translates to:
  /// **'On Home, long press the day in your week. Your streak and the reminder leave it alone.'**
  String get helpDayOffA;

  /// No description provided for @helpImportQ.
  ///
  /// In en, this message translates to:
  /// **'Can I bring my workouts from Hevy, Strong or another app?'**
  String get helpImportQ;

  /// No description provided for @helpImportA.
  ///
  /// In en, this message translates to:
  /// **'Yes: Settings › {section} › {row}. It also reads FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur and Lyfta.'**
  String helpImportA(String section, String row);

  /// No description provided for @helpPhoneQ.
  ///
  /// In en, this message translates to:
  /// **'How do I move my data to a new phone?'**
  String get helpPhoneQ;

  /// No description provided for @helpPhoneA.
  ///
  /// In en, this message translates to:
  /// **'Export a copy in Settings › {section} and open it on the new phone with “{import}”.'**
  String helpPhoneA(String section, String import);

  /// No description provided for @helpSlowQ.
  ///
  /// In en, this message translates to:
  /// **'The app feels slow on my phone'**
  String get helpSlowQ;

  /// No description provided for @helpSlowA.
  ///
  /// In en, this message translates to:
  /// **'Settings › {section} › {perf} › {lite}. It turns off blur, the heaviest part.'**
  String helpSlowA(String section, String perf, String lite);

  /// No description provided for @helpStreakQ.
  ///
  /// In en, this message translates to:
  /// **'Why did my streak break?'**
  String get helpStreakQ;

  /// No description provided for @helpStreakA.
  ///
  /// In en, this message translates to:
  /// **'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or turn on Settings › {section} › {row} so only your weekly goal counts.'**
  String helpStreakA(String section, String row);

  /// No description provided for @helpPlatesQ.
  ///
  /// In en, this message translates to:
  /// **'How many plates go on the bar?'**
  String get helpPlatesQ;

  /// No description provided for @helpPlatesA.
  ///
  /// In en, this message translates to:
  /// **'Use “{tool}” in Tools. Your gym’s plates and bar are set in “{places}”.'**
  String helpPlatesA(String tool, String places);

  /// No description provided for @helpRaceQ.
  ///
  /// In en, this message translates to:
  /// **'How do I compare with my last workout?'**
  String get helpRaceQ;

  /// No description provided for @helpRaceA.
  ///
  /// In en, this message translates to:
  /// **'During the workout, tap the pill at the top: “{race}”.'**
  String helpRaceA(String race);

  /// No description provided for @helpFastQ.
  ///
  /// In en, this message translates to:
  /// **'I forgot to end my fast'**
  String get helpFastQ;

  /// No description provided for @helpFastA.
  ///
  /// In en, this message translates to:
  /// **'End it and tap “{adjust}” on the notice, or tap the fast in the fasting sheet to change its times.'**
  String helpFastA(String adjust);

  /// No description provided for @helpGo.
  ///
  /// In en, this message translates to:
  /// **'Show me'**
  String get helpGo;

  /// No description provided for @helpHomeOrderQ.
  ///
  /// In en, this message translates to:
  /// **'Can I change the order of Home?'**
  String get helpHomeOrderQ;

  /// No description provided for @helpHomeOrderA.
  ///
  /// In en, this message translates to:
  /// **'Yes: Settings › {section} › “{row}”. Hold and drag the sections, or turn off the ones you don’t use.'**
  String helpHomeOrderA(String section, String row);

  /// No description provided for @helpCustomQ.
  ///
  /// In en, this message translates to:
  /// **'Can I create my own exercise?'**
  String get helpCustomQ;

  /// No description provided for @helpCustomA.
  ///
  /// In en, this message translates to:
  /// **'Yes: in Exercises, tap “{button}”. You pick its name, muscles and equipment, and it works like any other.'**
  String helpCustomA(String button);

  /// No description provided for @helpWarmupQ.
  ///
  /// In en, this message translates to:
  /// **'Can the app add warm-up sets for me?'**
  String get helpWarmupQ;

  /// No description provided for @helpWarmupA.
  ///
  /// In en, this message translates to:
  /// **'Yes: open the exercise › {settings} › “{warm}”. To work them out by hand, use “{tool}” in Tools.'**
  String helpWarmupA(String settings, String warm, String tool);

  /// No description provided for @helpPassQ.
  ///
  /// In en, this message translates to:
  /// **'Can I keep my gym membership card in the app?'**
  String get helpPassQ;

  /// No description provided for @helpPassA.
  ///
  /// In en, this message translates to:
  /// **'Yes: “{row}” in Settings › {section}. It shows the barcode or QR code to scan at the door.'**
  String helpPassA(String row, String section);

  /// No description provided for @helpStepsQ.
  ///
  /// In en, this message translates to:
  /// **'Why don’t I see my steps?'**
  String get helpStepsQ;

  /// No description provided for @helpStepsA.
  ///
  /// In en, this message translates to:
  /// **'Steps are read from Health Connect, which comes with Android 14 and later. On older phones it isn’t available. If you have it, turn on “{row}” in Settings › {section}.'**
  String helpStepsA(String row, String section);

  /// No description provided for @helpNfcQ.
  ///
  /// In en, this message translates to:
  /// **'Can I start my workout by tapping my phone?'**
  String get helpNfcQ;

  /// No description provided for @helpNfcA.
  ///
  /// In en, this message translates to:
  /// **'Yes, with an NFC sticker: “{row}” in Settings › {section}. Stick it at the gym and tapping it opens today’s workout.'**
  String helpNfcA(String row, String section);

  /// No description provided for @helpCleanQ.
  ///
  /// In en, this message translates to:
  /// **'How do I make the Nutrition screen cleaner?'**
  String get helpCleanQ;

  /// No description provided for @helpCleanA.
  ///
  /// In en, this message translates to:
  /// **'In Nutrition, tap the sliders button at the top (“{button}”) and turn off whatever you don’t track.'**
  String helpCleanA(String button);

  /// No description provided for @alsoWorksMuscles.
  ///
  /// In en, this message translates to:
  /// **'Also works {muscles}'**
  String alsoWorksMuscles(String muscles);

  /// No description provided for @wearSyncAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow Bluetooth'**
  String get wearSyncAllow;

  /// No description provided for @wearSyncSearching.
  ///
  /// In en, this message translates to:
  /// **'Looking for the phone…'**
  String get wearSyncSearching;

  /// No description provided for @wearSyncNotFound.
  ///
  /// In en, this message translates to:
  /// **'Phone not found'**
  String get wearSyncNotFound;

  /// No description provided for @wearSyncBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off'**
  String get wearSyncBluetoothOff;

  /// No description provided for @watchRow.
  ///
  /// In en, this message translates to:
  /// **'Wear OS watch'**
  String get watchRow;

  /// No description provided for @watchTitle.
  ///
  /// In en, this message translates to:
  /// **'Wear OS watch'**
  String get watchTitle;

  /// No description provided for @watchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your routines on your wrist, your workouts back on your phone'**
  String get watchSubtitle;

  /// No description provided for @watchPoint1.
  ///
  /// In en, this message translates to:
  /// **'Install GymMane on the watch'**
  String get watchPoint1;

  /// No description provided for @watchPoint1Body.
  ///
  /// In en, this message translates to:
  /// **'It\'s the same app as on the phone. Tap to see the install guide.'**
  String get watchPoint1Body;

  /// No description provided for @watchPoint2.
  ///
  /// In en, this message translates to:
  /// **'Open GymMane on both'**
  String get watchPoint2;

  /// No description provided for @watchPoint2Body.
  ///
  /// In en, this message translates to:
  /// **'They sync on their own over the Bluetooth that already links phone and watch. No internet.'**
  String get watchPoint2Body;

  /// No description provided for @watchPoint3.
  ///
  /// In en, this message translates to:
  /// **'Train with the watch'**
  String get watchPoint3;

  /// No description provided for @watchPoint3Body.
  ///
  /// In en, this message translates to:
  /// **'What you do on the watch reaches the phone the next time both are open.'**
  String get watchPoint3Body;

  /// No description provided for @watchUse.
  ///
  /// In en, this message translates to:
  /// **'Sync with the watch'**
  String get watchUse;

  /// No description provided for @watchUseHint.
  ///
  /// In en, this message translates to:
  /// **'Only if you have a watch. It asks to use Bluetooth'**
  String get watchUseHint;

  /// No description provided for @watchTurnOnBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth'**
  String get watchTurnOnBluetooth;

  /// No description provided for @watchSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get watchSyncNow;

  /// No description provided for @watchSearching.
  ///
  /// In en, this message translates to:
  /// **'Looking for the watch…'**
  String get watchSearching;

  /// No description provided for @watchSearchingHint.
  ///
  /// In en, this message translates to:
  /// **'Open GymMane on the watch if it isn\'t open yet.'**
  String get watchSearchingHint;

  /// No description provided for @watchBluetoothOff.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is off.'**
  String get watchBluetoothOff;

  /// No description provided for @watchNotFound.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find the watch. Open GymMane on it and try again.'**
  String get watchNotFound;

  /// No description provided for @watchNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet.'**
  String get watchNever;

  /// No description provided for @watchLast.
  ///
  /// In en, this message translates to:
  /// **'Synced {when}.'**
  String watchLast(String when);

  /// No description provided for @watchLastWith.
  ///
  /// In en, this message translates to:
  /// **'Synced with {name} {when}.'**
  String watchLastWith(String name, String when);

  /// No description provided for @watchTip.
  ///
  /// In en, this message translates to:
  /// **'Beta: not tested on every watch yet. If it fails, tell us on GitHub.'**
  String get watchTip;

  /// No description provided for @mineralsTracker.
  ///
  /// In en, this message translates to:
  /// **'Iron and potassium'**
  String get mineralsTracker;

  /// No description provided for @ironLabel.
  ///
  /// In en, this message translates to:
  /// **'Iron'**
  String get ironLabel;

  /// No description provided for @potassiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Potassium'**
  String get potassiumLabel;

  /// No description provided for @mineralsCoverage.
  ///
  /// In en, this message translates to:
  /// **'{known} of {total} foods today have iron and potassium'**
  String mineralsCoverage(int known, int total);

  /// No description provided for @mineralsHint.
  ///
  /// In en, this message translates to:
  /// **'Few foods in the list come with iron and potassium, so the total only counts the ones that do. Add them to your own foods or with the AI.'**
  String get mineralsHint;

  /// No description provided for @qsRow.
  ///
  /// In en, this message translates to:
  /// **'Quick Settings tiles'**
  String get qsRow;

  /// No description provided for @qsRowHint.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout or your gym pass, from the top panel'**
  String get qsRowHint;

  /// No description provided for @qsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Settings tiles'**
  String get qsTitle;

  /// No description provided for @qsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pull down Quick Settings and get there in one tap, without looking for the app'**
  String get qsSubtitle;

  /// No description provided for @qsToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout'**
  String get qsToday;

  /// No description provided for @qsTodayHint.
  ///
  /// In en, this message translates to:
  /// **'Like the NFC sticker: opens what\'s planned for today'**
  String get qsTodayHint;

  /// No description provided for @qsPass.
  ///
  /// In en, this message translates to:
  /// **'Gym pass'**
  String get qsPass;

  /// No description provided for @qsPassHint.
  ///
  /// In en, this message translates to:
  /// **'Opens {name} so you can scan it at the door'**
  String qsPassHint(String name);

  /// No description provided for @qsPassNone.
  ///
  /// In en, this message translates to:
  /// **'Add your gym pass first'**
  String get qsPassNone;

  /// No description provided for @qsRest.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get qsRest;

  /// No description provided for @qsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get qsAdd;

  /// No description provided for @qsAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get qsAdded;

  /// No description provided for @qsManual.
  ///
  /// In en, this message translates to:
  /// **'Pull down Quick Settings, tap the pencil and drag the GymMane tile into yours.'**
  String get qsManual;

  /// No description provided for @qsPassUse.
  ///
  /// In en, this message translates to:
  /// **'Open from Quick Settings'**
  String get qsPassUse;

  /// No description provided for @qsPassUseHint.
  ///
  /// In en, this message translates to:
  /// **'The Quick Settings tile opens this pass'**
  String get qsPassUseHint;

  /// No description provided for @measureAbdomen.
  ///
  /// In en, this message translates to:
  /// **'Abdomen'**
  String get measureAbdomen;

  /// No description provided for @bfNeckBelow.
  ///
  /// In en, this message translates to:
  /// **'Neck (below the Adam\'s apple)'**
  String get bfNeckBelow;

  /// No description provided for @bfAbdomen.
  ///
  /// In en, this message translates to:
  /// **'Abdomen (at the navel)'**
  String get bfAbdomen;

  /// No description provided for @bfWaistNarrow.
  ///
  /// In en, this message translates to:
  /// **'Waist (narrowest point)'**
  String get bfWaistNarrow;

  /// No description provided for @bfHipWide.
  ///
  /// In en, this message translates to:
  /// **'Hip (widest point)'**
  String get bfHipWide;

  /// No description provided for @measureBp.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get measureBp;

  /// No description provided for @measureLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get measureLeft;

  /// No description provided for @measureRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get measureRight;

  /// No description provided for @measureLeftShort.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get measureLeftShort;

  /// No description provided for @measureRightShort.
  ///
  /// In en, this message translates to:
  /// **'R'**
  String get measureRightShort;

  /// No description provided for @measureOneValue.
  ///
  /// In en, this message translates to:
  /// **'One value'**
  String get measureOneValue;

  /// No description provided for @measureNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get measureNoteHint;

  /// No description provided for @bpHigh.
  ///
  /// In en, this message translates to:
  /// **'Systolic'**
  String get bpHigh;

  /// No description provided for @bpLow.
  ///
  /// In en, this message translates to:
  /// **'Diastolic'**
  String get bpLow;

  /// No description provided for @bpPulse.
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get bpPulse;

  /// No description provided for @bpPulseAdd.
  ///
  /// In en, this message translates to:
  /// **'+ Pulse'**
  String get bpPulseAdd;

  /// No description provided for @autoHold.
  ///
  /// In en, this message translates to:
  /// **'Chain timed sets'**
  String get autoHold;

  /// No description provided for @autoHoldHint.
  ///
  /// In en, this message translates to:
  /// **'After the rest, the next timed set starts on its own'**
  String get autoHoldHint;

  /// No description provided for @recoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get recoveryTitle;

  /// No description provided for @recoverySettingHint.
  ///
  /// In en, this message translates to:
  /// **'Sauna, cold and breathing, kept apart from your lifting'**
  String get recoverySettingHint;

  /// No description provided for @recoveryKindSauna.
  ///
  /// In en, this message translates to:
  /// **'Sauna'**
  String get recoveryKindSauna;

  /// No description provided for @recoveryKindCold.
  ///
  /// In en, this message translates to:
  /// **'Cold plunge'**
  String get recoveryKindCold;

  /// No description provided for @recoveryKindContrast.
  ///
  /// In en, this message translates to:
  /// **'Contrast'**
  String get recoveryKindContrast;

  /// No description provided for @recoveryKindBreath.
  ///
  /// In en, this message translates to:
  /// **'Breathing'**
  String get recoveryKindBreath;

  /// No description provided for @recoveryDescSauna.
  ///
  /// In en, this message translates to:
  /// **'Time, heat and rounds'**
  String get recoveryDescSauna;

  /// No description provided for @recoveryDescCold.
  ///
  /// In en, this message translates to:
  /// **'Ice bath or cold shower'**
  String get recoveryDescCold;

  /// No description provided for @recoveryDescContrast.
  ///
  /// In en, this message translates to:
  /// **'Hot and cold, round after round'**
  String get recoveryDescContrast;

  /// No description provided for @recoveryDescBreath.
  ///
  /// In en, this message translates to:
  /// **'Guided, to slow everything down'**
  String get recoveryDescBreath;

  /// No description provided for @recoveryThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get recoveryThisWeek;

  /// No description provided for @recoveryHeat.
  ///
  /// In en, this message translates to:
  /// **'Heat'**
  String get recoveryHeat;

  /// No description provided for @recoveryCold.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get recoveryCold;

  /// No description provided for @recoveryLog.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get recoveryLog;

  /// No description provided for @recoveryRecent.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get recoveryRecent;

  /// No description provided for @recoveryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet. Log a sauna, a cold plunge or a few minutes of breathing: it stays apart from your workouts.'**
  String get recoveryEmpty;

  /// No description provided for @recoveryMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get recoveryMinutes;

  /// No description provided for @recoveryTemp.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get recoveryTemp;

  /// No description provided for @recoveryRounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get recoveryRounds;

  /// No description provided for @recoveryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get recoveryAdd;

  /// No description provided for @recoveryNoteHint.
  ///
  /// In en, this message translates to:
  /// **'How did it feel? (optional)'**
  String get recoveryNoteHint;

  /// No description provided for @recoveryTooShort.
  ///
  /// In en, this message translates to:
  /// **'Under 10 seconds, so it wasn\'t saved'**
  String get recoveryTooShort;

  /// No description provided for @recoveryTimer.
  ///
  /// In en, this message translates to:
  /// **'Time it'**
  String get recoveryTimer;

  /// No description provided for @recoveryTimerStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get recoveryTimerStop;

  /// No description provided for @recoveryDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get recoveryDeleteTitle;

  /// No description provided for @recoveryRoundsCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 round} other{{n} rounds}}'**
  String recoveryRoundsCount(int n);

  /// No description provided for @recoveryHomeDetail.
  ///
  /// In en, this message translates to:
  /// **'{min} min this week'**
  String recoveryHomeDetail(int min);

  /// No description provided for @breathIn.
  ///
  /// In en, this message translates to:
  /// **'Breathe in'**
  String get breathIn;

  /// No description provided for @breathHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get breathHold;

  /// No description provided for @breathOut.
  ///
  /// In en, this message translates to:
  /// **'Breathe out'**
  String get breathOut;

  /// No description provided for @breathRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get breathRest;

  /// No description provided for @breathBox.
  ///
  /// In en, this message translates to:
  /// **'Box'**
  String get breathBox;

  /// No description provided for @breathRelax.
  ///
  /// In en, this message translates to:
  /// **'Relax'**
  String get breathRelax;

  /// No description provided for @breathEven.
  ///
  /// In en, this message translates to:
  /// **'Even'**
  String get breathEven;

  /// No description provided for @breathStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get breathStart;

  /// No description provided for @breathAgain.
  ///
  /// In en, this message translates to:
  /// **'Again'**
  String get breathAgain;

  /// No description provided for @breathDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get breathDone;

  /// No description provided for @mealAiNoData.
  ///
  /// In en, this message translates to:
  /// **'The AI answered in words, with no data'**
  String get mealAiNoData;

  /// No description provided for @mealAiNoDataHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the whole request again. Some assistants refuse when they can’t see the photo or the meal isn’t clear: describe it in one sentence.'**
  String get mealAiNoDataHint;

  /// No description provided for @mealAiCutOff.
  ///
  /// In en, this message translates to:
  /// **'The answer got cut off'**
  String get mealAiCutOff;

  /// No description provided for @mealAiCutOffHint.
  ///
  /// In en, this message translates to:
  /// **'Ask it to send the rest, or to answer with fewer foods.'**
  String get mealAiCutOffHint;

  /// No description provided for @recoveryGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get recoveryGoal;

  /// No description provided for @recoveryRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get recoveryRest;

  /// No description provided for @recoveryStart.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get recoveryStart;

  /// No description provided for @recoveryJustLog.
  ///
  /// In en, this message translates to:
  /// **'Log without the timer'**
  String get recoveryJustLog;

  /// No description provided for @recoveryWhen.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get recoveryWhen;

  /// No description provided for @recoveryWhenHelp.
  ///
  /// In en, this message translates to:
  /// **'When was the session?'**
  String get recoveryWhenHelp;

  /// No description provided for @recoveryErrFuture.
  ///
  /// In en, this message translates to:
  /// **'That time hasn\'t come yet'**
  String get recoveryErrFuture;

  /// No description provided for @recoveryRoundOf.
  ///
  /// In en, this message translates to:
  /// **'Round {n} of {total}'**
  String recoveryRoundOf(int n, int total);

  /// No description provided for @recoveryPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get recoveryPause;

  /// No description provided for @recoveryResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get recoveryResume;

  /// No description provided for @recoveryNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get recoveryNext;

  /// No description provided for @recoveryFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get recoveryFinish;

  /// No description provided for @recoveryOvertime.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get recoveryOvertime;

  /// No description provided for @recoveryFeel.
  ///
  /// In en, this message translates to:
  /// **'How did it feel?'**
  String get recoveryFeel;

  /// No description provided for @recoveryFeelLow.
  ///
  /// In en, this message translates to:
  /// **'Worse'**
  String get recoveryFeelLow;

  /// No description provided for @recoveryFeelHigh.
  ///
  /// In en, this message translates to:
  /// **'Better'**
  String get recoveryFeelHigh;

  /// No description provided for @recoveryGoalHeat.
  ///
  /// In en, this message translates to:
  /// **'Heat goal (minutes a week)'**
  String get recoveryGoalHeat;

  /// No description provided for @recoveryGoalCold.
  ///
  /// In en, this message translates to:
  /// **'Cold goal (minutes a week)'**
  String get recoveryGoalCold;

  /// No description provided for @recoveryOfGoal.
  ///
  /// In en, this message translates to:
  /// **'of {min} min this week'**
  String recoveryOfGoal(int min);

  /// No description provided for @recoveryBestCold.
  ///
  /// In en, this message translates to:
  /// **'Longest cold: {time}'**
  String recoveryBestCold(String time);

  /// No description provided for @recoveryBestHold.
  ///
  /// In en, this message translates to:
  /// **'Longest hold: {time}'**
  String recoveryBestHold(String time);

  /// No description provided for @recoveryReadyAll.
  ///
  /// In en, this message translates to:
  /// **'Ready for anything'**
  String get recoveryReadyAll;

  /// No description provided for @recoveryReadyMost.
  ///
  /// In en, this message translates to:
  /// **'Ready for almost anything'**
  String get recoveryReadyMost;

  /// No description provided for @recoveryReadyEasy.
  ///
  /// In en, this message translates to:
  /// **'Take it easy today'**
  String get recoveryReadyEasy;

  /// No description provided for @recoveryGoalDone.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} min'**
  String recoveryGoalDone(int done, int goal);

  /// No description provided for @recoveryCalm.
  ///
  /// In en, this message translates to:
  /// **'Slow down'**
  String get recoveryCalm;

  /// No description provided for @recoveryMobility.
  ///
  /// In en, this message translates to:
  /// **'Mobility and stretching'**
  String get recoveryMobility;

  /// No description provided for @recoveryMobilityHint.
  ///
  /// In en, this message translates to:
  /// **'Open the stretches in the library'**
  String get recoveryMobilityHint;

  /// No description provided for @recoveryTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get recoveryTipTitle;

  /// No description provided for @recoveryTipBody.
  ///
  /// In en, this message translates to:
  /// **'Drink water, get out if you feel dizzy and never do intense cold alone. If you have a heart or blood pressure condition, ask your doctor first.'**
  String get recoveryTipBody;

  /// No description provided for @recoveryTipOk.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get recoveryTipOk;

  /// No description provided for @breathRetention.
  ///
  /// In en, this message translates to:
  /// **'Retention'**
  String get breathRetention;

  /// No description provided for @breathRetentionHow.
  ///
  /// In en, this message translates to:
  /// **'{breaths} deep breaths, then breathe out and hold as long as is comfortable. {rounds} rounds.'**
  String breathRetentionHow(int breaths, int rounds);

  /// No description provided for @breathRetentionSafe.
  ///
  /// In en, this message translates to:
  /// **'Sit or lie down, never in water or while driving.'**
  String get breathRetentionSafe;

  /// No description provided for @breathFast.
  ///
  /// In en, this message translates to:
  /// **'Breathe deep'**
  String get breathFast;

  /// No description provided for @breathHoldOut.
  ///
  /// In en, this message translates to:
  /// **'Breathe out and hold'**
  String get breathHoldOut;

  /// No description provided for @breathRelease.
  ///
  /// In en, this message translates to:
  /// **'Breathe'**
  String get breathRelease;

  /// No description provided for @breathRecover.
  ///
  /// In en, this message translates to:
  /// **'Breathe in and hold'**
  String get breathRecover;

  /// No description provided for @bodyLoadSetting.
  ///
  /// In en, this message translates to:
  /// **'Count your body weight'**
  String get bodyLoadSetting;

  /// No description provided for @bodyLoadSettingHint.
  ///
  /// In en, this message translates to:
  /// **'Volume uses your body weight that day plus the added weight (minus the help on assisted ones). Records still use the added weight.'**
  String get bodyLoadSettingHint;

  /// No description provided for @lengthUnitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Body measurements'**
  String get lengthUnitsLabel;

  /// No description provided for @workoutFullView.
  ///
  /// In en, this message translates to:
  /// **'Full view'**
  String get workoutFullView;

  /// No description provided for @routineRepeatTag.
  ///
  /// In en, this message translates to:
  /// **'Block {n} of {total}'**
  String routineRepeatTag(int n, int total);

  /// No description provided for @routineAddAgain.
  ///
  /// In en, this message translates to:
  /// **'Add again'**
  String get routineAddAgain;

  /// No description provided for @routineAddAgainHint.
  ///
  /// In en, this message translates to:
  /// **'Do it again later in this workout, with its own sets'**
  String get routineAddAgainHint;

  /// No description provided for @routineAddedAgain.
  ///
  /// In en, this message translates to:
  /// **'Added again at the end'**
  String get routineAddedAgain;

  /// No description provided for @routineAddedAgainHint.
  ///
  /// In en, this message translates to:
  /// **'Drag it to where you do it'**
  String get routineAddedAgainHint;

  /// No description provided for @restGlowSetting.
  ///
  /// In en, this message translates to:
  /// **'Light at the end of rest'**
  String get restGlowSetting;

  /// No description provided for @restGlowHint.
  ///
  /// In en, this message translates to:
  /// **'The edges of the screen glow when rest is over, so you notice it even if you cannot hear the beep'**
  String get restGlowHint;

  /// No description provided for @bodyweightRatio.
  ///
  /// In en, this message translates to:
  /// **'Your estimated 1RM is {x}× your body weight'**
  String bodyweightRatio(String x);

  /// No description provided for @healthAddReading.
  ///
  /// In en, this message translates to:
  /// **'Add a reading'**
  String get healthAddReading;

  /// No description provided for @healthFromYours.
  ///
  /// In en, this message translates to:
  /// **'From Health Connect and your own readings · last 30 days'**
  String get healthFromYours;

  /// No description provided for @reportKindSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get reportKindSummary;

  /// No description provided for @reportKindSummaryHint.
  ///
  /// In en, this message translates to:
  /// **'The period at a glance: totals, records and averages'**
  String get reportKindSummaryHint;

  /// No description provided for @reportKindTraining.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get reportKindTraining;

  /// No description provided for @reportKindTrainingHint.
  ///
  /// In en, this message translates to:
  /// **'For your coach: every workout with its sets, RPE and notes'**
  String get reportKindTrainingHint;

  /// No description provided for @reportKindNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get reportKindNutrition;

  /// No description provided for @reportKindNutritionHint.
  ///
  /// In en, this message translates to:
  /// **'For your nutritionist: goals, daily totals and every meal'**
  String get reportKindNutritionHint;

  /// No description provided for @reportKindFull.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get reportKindFull;

  /// No description provided for @reportKindFullHint.
  ///
  /// In en, this message translates to:
  /// **'Training, nutrition, body and health, day by day'**
  String get reportKindFullHint;

  /// No description provided for @reportKindFullNoFoodHint.
  ///
  /// In en, this message translates to:
  /// **'Training, body and health, day by day'**
  String get reportKindFullNoFoodHint;

  /// No description provided for @reportKickerTraining.
  ///
  /// In en, this message translates to:
  /// **'DETAILED TRAINING REPORT'**
  String get reportKickerTraining;

  /// No description provided for @reportKickerNutrition.
  ///
  /// In en, this message translates to:
  /// **'NUTRITION REPORT'**
  String get reportKickerNutrition;

  /// No description provided for @reportKickerFull.
  ///
  /// In en, this message translates to:
  /// **'COMPLETE REPORT'**
  String get reportKickerFull;

  /// No description provided for @reportWorkoutLog.
  ///
  /// In en, this message translates to:
  /// **'Workout log'**
  String get reportWorkoutLog;

  /// No description provided for @reportFoodLog.
  ///
  /// In en, this message translates to:
  /// **'Food log'**
  String get reportFoodLog;

  /// No description provided for @reportDayByDay.
  ///
  /// In en, this message translates to:
  /// **'Day by day'**
  String get reportDayByDay;

  /// No description provided for @reportGoalsLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get reportGoalsLabel;

  /// No description provided for @reportGoalsRest.
  ///
  /// In en, this message translates to:
  /// **'Goal on rest days'**
  String get reportGoalsRest;

  /// No description provided for @reportKcalOnTarget.
  ///
  /// In en, this message translates to:
  /// **'Days within 10 % of the calorie goal'**
  String get reportKcalOnTarget;

  /// No description provided for @reportProteinMet.
  ///
  /// In en, this message translates to:
  /// **'Days reaching the protein goal'**
  String get reportProteinMet;

  /// No description provided for @reportDailyTotals.
  ///
  /// In en, this message translates to:
  /// **'Daily totals'**
  String get reportDailyTotals;

  /// No description provided for @reportDateCol.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get reportDateCol;

  /// No description provided for @reportReadings.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{1 reading} other{{n} readings}}'**
  String reportReadings(int n);

  /// No description provided for @reportHealthAvg.
  ///
  /// In en, this message translates to:
  /// **'Health · daily average'**
  String get reportHealthAvg;

  /// No description provided for @reportBodyHealth.
  ///
  /// In en, this message translates to:
  /// **'Body and health'**
  String get reportBodyHealth;

  /// No description provided for @reportCopyMarkdown.
  ///
  /// In en, this message translates to:
  /// **'Copy as Markdown'**
  String get reportCopyMarkdown;

  /// No description provided for @reportDetailCap.
  ///
  /// In en, this message translates to:
  /// **'Detailed reports cover up to {n} days, ending on the last day you chose.'**
  String reportDetailCap(int n);

  /// No description provided for @nutritionCopyDay.
  ///
  /// In en, this message translates to:
  /// **'Copy the day'**
  String get nutritionCopyDay;

  /// No description provided for @nutritionCopyFood.
  ///
  /// In en, this message translates to:
  /// **'Food only'**
  String get nutritionCopyFood;

  /// No description provided for @nutritionCopyFoodHint.
  ///
  /// In en, this message translates to:
  /// **'Meals, foods, calories and macros'**
  String get nutritionCopyFoodHint;

  /// No description provided for @nutritionCopyAll.
  ///
  /// In en, this message translates to:
  /// **'The whole day'**
  String get nutritionCopyAll;

  /// No description provided for @nutritionCopyAllHint.
  ///
  /// In en, this message translates to:
  /// **'Also your workout, weight and health data'**
  String get nutritionCopyAllHint;

  /// No description provided for @routineGroupHint.
  ///
  /// In en, this message translates to:
  /// **'A group is a folder to sort your routines. The exercises stay with the routine.'**
  String get routineGroupHint;

  /// No description provided for @ramadanSuhoor.
  ///
  /// In en, this message translates to:
  /// **'Suhoor'**
  String get ramadanSuhoor;

  /// No description provided for @ramadanIftar.
  ///
  /// In en, this message translates to:
  /// **'Iftar'**
  String get ramadanIftar;

  /// No description provided for @ramadanMode.
  ///
  /// In en, this message translates to:
  /// **'Ramadan mode'**
  String get ramadanMode;

  /// No description provided for @ramadanModeHint.
  ///
  /// In en, this message translates to:
  /// **'Fast from suhoor to iftar every day, count your fasts and the days to make up. Breakfast and dinner become Suhoor and Iftar.'**
  String get ramadanModeHint;

  /// No description provided for @ramadanTimesHint.
  ///
  /// In en, this message translates to:
  /// **'Use your city\'s times and adjust them every few days.'**
  String get ramadanTimesHint;

  /// No description provided for @ramadanDay.
  ///
  /// In en, this message translates to:
  /// **'Ramadan · day {n}'**
  String ramadanDay(int n);

  /// No description provided for @ramadanUntilIftar.
  ///
  /// In en, this message translates to:
  /// **'Until iftar'**
  String get ramadanUntilIftar;

  /// No description provided for @ramadanEatWindow.
  ///
  /// In en, this message translates to:
  /// **'You can eat'**
  String get ramadanEatWindow;

  /// No description provided for @ramadanIftarAt.
  ///
  /// In en, this message translates to:
  /// **'Iftar at {time}'**
  String ramadanIftarAt(String time);

  /// No description provided for @ramadanSuhoorUntil.
  ///
  /// In en, this message translates to:
  /// **'Suhoor until {time}'**
  String ramadanSuhoorUntil(String time);

  /// No description provided for @ramadanSkippedToday.
  ///
  /// In en, this message translates to:
  /// **'Not fasting today'**
  String get ramadanSkippedToday;

  /// No description provided for @ramadanSkippedHint.
  ///
  /// In en, this message translates to:
  /// **'It counts as a day to make up'**
  String get ramadanSkippedHint;

  /// No description provided for @ramadanFasted.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 fast} other{{n} fasts}}'**
  String ramadanFasted(int n);

  /// No description provided for @ramadanOwed.
  ///
  /// In en, this message translates to:
  /// **'{n} to make up'**
  String ramadanOwed(int n);

  /// No description provided for @ramadanSkip.
  ///
  /// In en, this message translates to:
  /// **'Not fasting today'**
  String get ramadanSkip;

  /// No description provided for @ramadanSkipUndo.
  ///
  /// In en, this message translates to:
  /// **'Fasting today'**
  String get ramadanSkipUndo;

  /// No description provided for @ramadanRestart.
  ///
  /// In en, this message translates to:
  /// **'Start a new Ramadan'**
  String get ramadanRestart;

  /// No description provided for @ramadanRestartBody.
  ///
  /// In en, this message translates to:
  /// **'Your fasts and days to make up go back to zero.'**
  String get ramadanRestartBody;

  /// No description provided for @trendFullView.
  ///
  /// In en, this message translates to:
  /// **'Full view'**
  String get trendFullView;

  /// No description provided for @trendTop.
  ///
  /// In en, this message translates to:
  /// **'Heaviest set'**
  String get trendTop;

  /// No description provided for @trendTopAssisted.
  ///
  /// In en, this message translates to:
  /// **'Least assistance'**
  String get trendTopAssisted;

  /// No description provided for @trendReps.
  ///
  /// In en, this message translates to:
  /// **'Most reps'**
  String get trendReps;

  /// No description provided for @trendVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get trendVolume;

  /// No description provided for @trendTotalReps.
  ///
  /// In en, this message translates to:
  /// **'Total reps'**
  String get trendTotalReps;

  /// No description provided for @trendSlope.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get trendSlope;

  /// No description provided for @trendFlat.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get trendFlat;

  /// No description provided for @trendUpMonth.
  ///
  /// In en, this message translates to:
  /// **'Up about {v} a month'**
  String trendUpMonth(String v);

  /// No description provided for @trendDownMonth.
  ///
  /// In en, this message translates to:
  /// **'Down about {v} a month'**
  String trendDownMonth(String v);

  /// No description provided for @trendUpWeek.
  ///
  /// In en, this message translates to:
  /// **'Up about {v} a week'**
  String trendUpWeek(String v);

  /// No description provided for @trendDownWeek.
  ///
  /// In en, this message translates to:
  /// **'Down about {v} a week'**
  String trendDownWeek(String v);

  /// No description provided for @trendFlatLine.
  ///
  /// In en, this message translates to:
  /// **'Steady over this period'**
  String get trendFlatLine;

  /// No description provided for @trendPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{v}/mo'**
  String trendPerMonth(String v);

  /// No description provided for @trendPerWeek.
  ///
  /// In en, this message translates to:
  /// **'{v}/wk'**
  String trendPerWeek(String v);

  /// No description provided for @trendLineHint.
  ///
  /// In en, this message translates to:
  /// **'The dashed line is your trend. Drag across the chart to see each day.'**
  String get trendLineHint;

  /// No description provided for @trendNeedMore.
  ///
  /// In en, this message translates to:
  /// **'Log it a couple more times in this period to see a trend.'**
  String get trendNeedMore;

  /// No description provided for @muscleGoalsHint.
  ///
  /// In en, this message translates to:
  /// **'How many hard sets you want for each muscle. Pick a level for all of them, then fine-tune any muscle.'**
  String get muscleGoalsHint;

  /// No description provided for @muscleGoalsAll.
  ///
  /// In en, this message translates to:
  /// **'All muscles'**
  String get muscleGoalsAll;

  /// No description provided for @muscleLevelKeep.
  ///
  /// In en, this message translates to:
  /// **'Maintain'**
  String get muscleLevelKeep;

  /// No description provided for @muscleLevelLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get muscleLevelLight;

  /// No description provided for @muscleLevelStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get muscleLevelStandard;

  /// No description provided for @muscleLevelHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get muscleLevelHigh;

  /// No description provided for @muscleLevelMax.
  ///
  /// In en, this message translates to:
  /// **'Very high'**
  String get muscleLevelMax;

  /// No description provided for @muscleGoalsWeek.
  ///
  /// In en, this message translates to:
  /// **'Per week'**
  String get muscleGoalsWeek;

  /// No description provided for @muscleGoalsMonth.
  ///
  /// In en, this message translates to:
  /// **'Per month'**
  String get muscleGoalsMonth;

  /// No description provided for @muscleGoalOff.
  ///
  /// In en, this message translates to:
  /// **'Not training it'**
  String get muscleGoalOff;

  /// No description provided for @muscleGoalReset.
  ///
  /// In en, this message translates to:
  /// **'Same as all'**
  String get muscleGoalReset;

  /// No description provided for @muscleGoalsEdit.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get muscleGoalsEdit;

  /// No description provided for @muscleOfGoal.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal}'**
  String muscleOfGoal(String done, String goal);

  /// No description provided for @muscleGoalsMet.
  ///
  /// In en, this message translates to:
  /// **'{n} of {total} muscles on target'**
  String muscleGoalsMet(int n, int total);

  /// No description provided for @addMusclesWidget.
  ///
  /// In en, this message translates to:
  /// **'Add sets per muscle widget'**
  String get addMusclesWidget;

  /// No description provided for @widgetHintMuscles.
  ///
  /// In en, this message translates to:
  /// **'Your sets this week for each muscle, as a list'**
  String get widgetHintMuscles;

  /// No description provided for @bodyShareSetting.
  ///
  /// In en, this message translates to:
  /// **'Share of body weight'**
  String get bodyShareSetting;

  /// No description provided for @bodyShareHint.
  ///
  /// In en, this message translates to:
  /// **'How much of your weight you move. Push-ups are about 65 %, pull-ups and squats 100 %.'**
  String get bodyShareHint;

  /// No description provided for @bodyShareCustom.
  ///
  /// In en, this message translates to:
  /// **'Your own · tap to go back to {percent} %'**
  String bodyShareCustom(int percent);

  /// No description provided for @recoveryAdjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust'**
  String get recoveryAdjust;

  /// No description provided for @recoverySpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your recovery'**
  String get recoverySpeedTitle;

  /// No description provided for @recoverySpeedHint.
  ///
  /// In en, this message translates to:
  /// **'If the map says a muscle is ready and it still feels sore, pick Slow.'**
  String get recoverySpeedHint;

  /// No description provided for @recoverySpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'How fast you recover'**
  String get recoverySpeedLabel;

  /// No description provided for @recoverySpeedFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get recoverySpeedFast;

  /// No description provided for @recoverySpeedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get recoverySpeedNormal;

  /// No description provided for @recoverySpeedSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get recoverySpeedSlow;

  /// No description provided for @recoveryHowItWorks.
  ///
  /// In en, this message translates to:
  /// **'It counts every set with its reps, how heavy it was for you (compared with your best on that exercise) and the effort you log: a set to failure tires more than one with 3 reps in reserve, and a long session takes longer to clear.'**
  String get recoveryHowItWorks;

  /// No description provided for @trendChange.
  ///
  /// In en, this message translates to:
  /// **'Change in this period'**
  String get trendChange;

  /// No description provided for @trendCount.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get trendCount;

  /// No description provided for @trendLow.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get trendLow;

  /// No description provided for @dayTapHint.
  ///
  /// In en, this message translates to:
  /// **'Tap an exercise or the time to fix it.'**
  String get dayTapHint;

  /// No description provided for @forgotEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot to finish?'**
  String get forgotEndTitle;

  /// No description provided for @forgotEndBody.
  ///
  /// In en, this message translates to:
  /// **'Your last set was at {time}. If you stopped there, end the workout at that time so the duration is right.'**
  String forgotEndBody(String time);

  /// No description provided for @forgotEndAction.
  ///
  /// In en, this message translates to:
  /// **'End at {time}'**
  String forgotEndAction(String time);

  /// No description provided for @suppProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplement streak'**
  String get suppProgressTitle;

  /// No description provided for @suppProgressAll.
  ///
  /// In en, this message translates to:
  /// **'All supplements'**
  String get suppProgressAll;

  /// No description provided for @suppStreakNow.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get suppStreakNow;

  /// No description provided for @suppStreakBest.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get suppStreakBest;

  /// No description provided for @suppThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get suppThisMonth;

  /// No description provided for @suppDaysN.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String suppDaysN(int n);

  /// No description provided for @suppLegendAll.
  ///
  /// In en, this message translates to:
  /// **'All taken'**
  String get suppLegendAll;

  /// No description provided for @suppLegendSome.
  ///
  /// In en, this message translates to:
  /// **'Some'**
  String get suppLegendSome;

  /// No description provided for @suppLegendNone.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get suppLegendNone;

  /// No description provided for @suppEachOne.
  ///
  /// In en, this message translates to:
  /// **'Each one, last 30 days'**
  String get suppEachOne;

  /// No description provided for @suppSince.
  ///
  /// In en, this message translates to:
  /// **'Taking it since'**
  String get suppSince;

  /// No description provided for @suppTotalTakes.
  ///
  /// In en, this message translates to:
  /// **'Times taken'**
  String get suppTotalTakes;

  /// No description provided for @suppLast30.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get suppLast30;

  /// No description provided for @suppNotDueYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing due yet'**
  String get suppNotDueYet;

  /// No description provided for @scanRow.
  ///
  /// In en, this message translates to:
  /// **'Scan a barcode'**
  String get scanRow;

  /// No description provided for @scanRowHint.
  ///
  /// In en, this message translates to:
  /// **'With GymMane Scanner'**
  String get scanRowHint;

  /// No description provided for @scannerTitle.
  ///
  /// In en, this message translates to:
  /// **'GymMane Scanner'**
  String get scannerTitle;

  /// No description provided for @scannerKicker.
  ///
  /// In en, this message translates to:
  /// **'Community app · not part of GymMane'**
  String get scannerKicker;

  /// No description provided for @scannerBody.
  ///
  /// In en, this message translates to:
  /// **'Scan a barcode and it sends you the food, ready to check.'**
  String get scannerBody;

  /// No description provided for @scannerBody2.
  ///
  /// In en, this message translates to:
  /// **'It looks products up online, so it lives in its own app.'**
  String get scannerBody2;

  /// No description provided for @scannerGet.
  ///
  /// In en, this message translates to:
  /// **'Get GymMane Scanner'**
  String get scannerGet;

  /// No description provided for @routeDistanceCaps.
  ///
  /// In en, this message translates to:
  /// **'DISTANCE'**
  String get routeDistanceCaps;

  /// No description provided for @routeSplits.
  ///
  /// In en, this message translates to:
  /// **'Splits'**
  String get routeSplits;

  /// No description provided for @routePaceCaps.
  ///
  /// In en, this message translates to:
  /// **'PACE'**
  String get routePaceCaps;

  /// No description provided for @routeLabel.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get routeLabel;

  /// No description provided for @routeMoving.
  ///
  /// In en, this message translates to:
  /// **'Moving time'**
  String get routeMoving;

  /// No description provided for @routeClimb.
  ///
  /// In en, this message translates to:
  /// **'Elevation gain'**
  String get routeClimb;

  /// No description provided for @routeHeart.
  ///
  /// In en, this message translates to:
  /// **'Avg heart rate'**
  String get routeHeart;

  /// No description provided for @routeSpeed.
  ///
  /// In en, this message translates to:
  /// **'Avg speed'**
  String get routeSpeed;

  /// No description provided for @routeEnergy.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get routeEnergy;

  /// No description provided for @routeBpm.
  ///
  /// In en, this message translates to:
  /// **'bpm'**
  String get routeBpm;

  /// No description provided for @routeLook.
  ///
  /// In en, this message translates to:
  /// **'Route style'**
  String get routeLook;

  /// No description provided for @routeLookNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get routeLookNormal;

  /// No description provided for @routeLook3d.
  ///
  /// In en, this message translates to:
  /// **'3D'**
  String get routeLook3d;

  /// No description provided for @routeLookLed.
  ///
  /// In en, this message translates to:
  /// **'LED'**
  String get routeLookLed;

  /// No description provided for @routeLineColor.
  ///
  /// In en, this message translates to:
  /// **'Line color'**
  String get routeLineColor;

  /// No description provided for @importRoute.
  ///
  /// In en, this message translates to:
  /// **'Import a route'**
  String get importRoute;

  /// No description provided for @importRouteHint.
  ///
  /// In en, this message translates to:
  /// **'GPX or FIT · Strava, Garmin, Komoot'**
  String get importRouteHint;

  /// No description provided for @routeNoneFound.
  ///
  /// In en, this message translates to:
  /// **'No route in that file'**
  String get routeNoneFound;

  /// No description provided for @routeAlreadyHere.
  ///
  /// In en, this message translates to:
  /// **'Those routes were already here'**
  String get routeAlreadyHere;

  /// No description provided for @routesAdded.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Route added} other{{n} routes added}}'**
  String routesAdded(int n);

  /// No description provided for @routeAdd.
  ///
  /// In en, this message translates to:
  /// **'Add the route'**
  String get routeAdd;

  /// No description provided for @routeAddHint.
  ///
  /// In en, this message translates to:
  /// **'GPX or FIT from your watch, Strava or Komoot'**
  String get routeAddHint;

  /// No description provided for @useRuler.
  ///
  /// In en, this message translates to:
  /// **'Use the ruler'**
  String get useRuler;

  /// No description provided for @aiSetting.
  ///
  /// In en, this message translates to:
  /// **'Features with AI'**
  String get aiSetting;

  /// No description provided for @importPasteHintNoAi.
  ///
  /// In en, this message translates to:
  /// **'Paste a routine here: one shared from GymMane, JSON or CSV.'**
  String get importPasteHintNoAi;

  /// No description provided for @momentAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get momentAddNote;

  /// No description provided for @momentNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo note'**
  String get momentNoteTitle;

  /// No description provided for @momentNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Pump, lighting, time of day…'**
  String get momentNoteHint;

  /// No description provided for @saveChangesPickBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the changes to keep. Next time you start the routine, it will have them.'**
  String get saveChangesPickBody;

  /// No description provided for @stretchStartNow.
  ///
  /// In en, this message translates to:
  /// **'Start now'**
  String get stretchStartNow;

  /// No description provided for @stretchStartHint.
  ///
  /// In en, this message translates to:
  /// **'A session with just this stretch, to log it'**
  String get stretchStartHint;

  /// No description provided for @stretchAddToSession.
  ///
  /// In en, this message translates to:
  /// **'Add to the workout'**
  String get stretchAddToSession;

  /// No description provided for @stretchAddHint.
  ///
  /// In en, this message translates to:
  /// **'It goes into the workout you have open'**
  String get stretchAddHint;

  /// No description provided for @hevyPasteRow.
  ///
  /// In en, this message translates to:
  /// **'Paste a workout from Hevy'**
  String get hevyPasteRow;

  /// No description provided for @hevyPasteHint.
  ///
  /// In en, this message translates to:
  /// **'In Hevy, share the workout as text, copy it and paste it here. Exercises are matched to the library by name.'**
  String get hevyPasteHint;

  /// No description provided for @hevyPasteNothing.
  ///
  /// In en, this message translates to:
  /// **'No sets in this text yet.'**
  String get hevyPasteNothing;

  /// No description provided for @hevyImport.
  ///
  /// In en, this message translates to:
  /// **'Add to history'**
  String get hevyImport;

  /// No description provided for @routesBeta.
  ///
  /// In en, this message translates to:
  /// **'Routes'**
  String get routesBeta;

  /// No description provided for @routesBetaHint.
  ///
  /// In en, this message translates to:
  /// **'Runs, rides and hikes from GPX or FIT files'**
  String get routesBetaHint;

  /// No description provided for @routesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Import a run, ride or hike from Strava, Garmin, Komoot or your watch (GPX or FIT) and it shows up here with its map, splits and bests.'**
  String get routesEmpty;

  /// No description provided for @routesHomeDetail.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 route} other{{n} routes}} this month · {distance}'**
  String routesHomeDetail(int n, String distance);

  /// No description provided for @routeBestsCaps.
  ///
  /// In en, this message translates to:
  /// **'BESTS'**
  String get routeBestsCaps;

  /// No description provided for @routeRecord.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get routeRecord;

  /// No description provided for @routeLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get routeLongest;

  /// No description provided for @routeYourBest.
  ///
  /// In en, this message translates to:
  /// **'Your best {time}'**
  String routeYourBest(String time);

  /// No description provided for @widgetGlassIos.
  ///
  /// In en, this message translates to:
  /// **'Glass widgets'**
  String get widgetGlassIos;

  /// No description provided for @widgetGlassIosHint.
  ///
  /// In en, this message translates to:
  /// **'How to see them with the iPhone glass'**
  String get widgetGlassIosHint;

  /// No description provided for @widgetGlassIosBody.
  ///
  /// In en, this message translates to:
  /// **'Your wallpaper shows through them'**
  String get widgetGlassIosBody;

  /// No description provided for @widgetGlassIosStep1.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold the Home Screen, tap Edit and then Customize'**
  String get widgetGlassIosStep1;

  /// No description provided for @widgetGlassIosStep2.
  ///
  /// In en, this message translates to:
  /// **'Choose Clear'**
  String get widgetGlassIosStep2;

  /// No description provided for @widgetGlassIosNote.
  ///
  /// In en, this message translates to:
  /// **'The iPhone turns it on, not the app, and app icons change too. It needs iOS 26.'**
  String get widgetGlassIosNote;

  /// No description provided for @widgetGlassSetting.
  ///
  /// In en, this message translates to:
  /// **'See-through background'**
  String get widgetGlassSetting;

  /// No description provided for @widgetGlassHint.
  ///
  /// In en, this message translates to:
  /// **'Lets your wallpaper show behind the widgets. On Samsung with One UI 7 or later it shows blurred.'**
  String get widgetGlassHint;

  /// No description provided for @widgetOpacity.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get widgetOpacity;

  /// No description provided for @saveToMyFoods.
  ///
  /// In en, this message translates to:
  /// **'Save to My foods'**
  String get saveToMyFoods;

  /// No description provided for @savedToMyFoods.
  ///
  /// In en, this message translates to:
  /// **'Saved to My foods'**
  String get savedToMyFoods;

  /// No description provided for @feelTitle.
  ///
  /// In en, this message translates to:
  /// **'How did it go?'**
  String get feelTitle;

  /// No description provided for @feelStars.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get feelStars;

  /// No description provided for @feelStrain.
  ///
  /// In en, this message translates to:
  /// **'Effort'**
  String get feelStrain;

  /// No description provided for @strainLevel1.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get strainLevel1;

  /// No description provided for @strainLevel2.
  ///
  /// In en, this message translates to:
  /// **'Comfortable'**
  String get strainLevel2;

  /// No description provided for @strainLevel3.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get strainLevel3;

  /// No description provided for @strainLevel4.
  ///
  /// In en, this message translates to:
  /// **'Very hard'**
  String get strainLevel4;

  /// No description provided for @strainLevel5.
  ///
  /// In en, this message translates to:
  /// **'All out'**
  String get strainLevel5;

  /// No description provided for @stickerAdd.
  ///
  /// In en, this message translates to:
  /// **'Add another'**
  String get stickerAdd;

  /// No description provided for @inYourRoutines.
  ///
  /// In en, this message translates to:
  /// **'In your routines'**
  String get inYourRoutines;

  /// No description provided for @progEffortCap.
  ///
  /// In en, this message translates to:
  /// **'Max effort'**
  String get progEffortCap;

  /// No description provided for @nextTough.
  ///
  /// In en, this message translates to:
  /// **'same weight: last time went past {cap}'**
  String nextTough(String cap);

  /// No description provided for @colorPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Your colour'**
  String get colorPickTitle;

  /// No description provided for @colorPickUse.
  ///
  /// In en, this message translates to:
  /// **'Use this colour'**
  String get colorPickUse;

  /// No description provided for @tplCalisPush.
  ///
  /// In en, this message translates to:
  /// **'5-level bodyweight push progression from negatives to one-arm push-ups'**
  String get tplCalisPush;

  /// No description provided for @tplCalisPull.
  ///
  /// In en, this message translates to:
  /// **'Warm-up plus 5 levels from rows and hangs to strict pull-ups'**
  String get tplCalisPull;

  /// No description provided for @tplCalisSquat.
  ///
  /// In en, this message translates to:
  /// **'Warm-up plus 5 levels from deep squats to unassisted pistol squats'**
  String get tplCalisSquat;

  /// No description provided for @holdToFinish.
  ///
  /// In en, this message translates to:
  /// **'Hold to finish'**
  String get holdToFinish;

  /// No description provided for @arrangeAction.
  ///
  /// In en, this message translates to:
  /// **'Arrange'**
  String get arrangeAction;

  /// No description provided for @arrangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Arrange this routine'**
  String get arrangeTitle;

  /// No description provided for @arrangeSpread.
  ///
  /// In en, this message translates to:
  /// **'Spread the muscles'**
  String get arrangeSpread;

  /// No description provided for @arrangeSpreadHint.
  ///
  /// In en, this message translates to:
  /// **'Reorders so the same muscle doesn\'t come twice in a row'**
  String get arrangeSpreadHint;

  /// No description provided for @arrangePair.
  ///
  /// In en, this message translates to:
  /// **'Make supersets'**
  String get arrangePair;

  /// No description provided for @arrangePairHint.
  ///
  /// In en, this message translates to:
  /// **'Links back-to-back exercises that share no muscle'**
  String get arrangePairHint;

  /// No description provided for @arrangeSpreadDone.
  ///
  /// In en, this message translates to:
  /// **'Routine reordered'**
  String get arrangeSpreadDone;

  /// No description provided for @arrangePairDone.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 superset made} other{{n} supersets made}}'**
  String arrangePairDone(int n);

  /// No description provided for @arrangeNothing.
  ///
  /// In en, this message translates to:
  /// **'Already in good order'**
  String get arrangeNothing;

  /// No description provided for @wearHeartLive.
  ///
  /// In en, this message translates to:
  /// **'Heart rate during workouts'**
  String get wearHeartLive;

  /// No description provided for @bpReadings.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =0{No readings yet} one{1 reading} other{{n} readings}}'**
  String bpReadings(int n);

  /// No description provided for @bpNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get bpNormal;

  /// No description provided for @bpElevated.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get bpElevated;

  /// No description provided for @bpStage1.
  ///
  /// In en, this message translates to:
  /// **'High · stage 1'**
  String get bpStage1;

  /// No description provided for @bpStage2.
  ///
  /// In en, this message translates to:
  /// **'High · stage 2'**
  String get bpStage2;

  /// No description provided for @bpCrisis.
  ///
  /// In en, this message translates to:
  /// **'Very high'**
  String get bpCrisis;

  /// No description provided for @bpInNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal readings'**
  String get bpInNormal;

  /// No description provided for @bpShare.
  ///
  /// In en, this message translates to:
  /// **'{a} of {b}'**
  String bpShare(int a, int b);

  /// No description provided for @bpAvgPulse.
  ///
  /// In en, this message translates to:
  /// **'Average pulse'**
  String get bpAvgPulse;

  /// No description provided for @bpGuide.
  ///
  /// In en, this message translates to:
  /// **'Categories follow the AHA guide: normal is under 120/80.'**
  String get bpGuide;

  /// No description provided for @bpEmpty.
  ///
  /// In en, this message translates to:
  /// **'Log your blood pressure and you\'ll see it here: the latest reading, how it changes and every entry.'**
  String get bpEmpty;

  /// No description provided for @bpDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this reading?'**
  String get bpDeleteTitle;

  /// No description provided for @historyAsRoutine.
  ///
  /// In en, this message translates to:
  /// **'Save as a routine'**
  String get historyAsRoutine;

  /// No description provided for @historyAllWarmup.
  ///
  /// In en, this message translates to:
  /// **'Mark all as warm-up'**
  String get historyAllWarmup;

  /// No description provided for @historyUnmarkWarmup.
  ///
  /// In en, this message translates to:
  /// **'Undo warm-up'**
  String get historyUnmarkWarmup;

  /// No description provided for @openExerciseSettings.
  ///
  /// In en, this message translates to:
  /// **'Exercise settings'**
  String get openExerciseSettings;

  /// No description provided for @suppOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Order supplements'**
  String get suppOrderTitle;

  /// No description provided for @suppOrderHint.
  ///
  /// In en, this message translates to:
  /// **'Drag them into the order you take them.'**
  String get suppOrderHint;

  /// No description provided for @suppOrderByTime.
  ///
  /// In en, this message translates to:
  /// **'Sort by time'**
  String get suppOrderByTime;

  /// No description provided for @suppHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Taken every day since {date}?'**
  String suppHistoryTitle(String date);

  /// No description provided for @suppHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Ticks the 1 day it was due, so your stats start with your history.} other{Ticks the {count} days it was due, so your stats start with your history.}} You can untick any day later.'**
  String suppHistoryBody(int count);

  /// No description provided for @suppHistoryYes.
  ///
  /// In en, this message translates to:
  /// **'Tick them'**
  String get suppHistoryYes;

  /// No description provided for @suppHistoryNo.
  ///
  /// In en, this message translates to:
  /// **'Start empty'**
  String get suppHistoryNo;

  /// No description provided for @suppHistoryDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ticked} other{{count} days ticked}}'**
  String suppHistoryDone(int count);

  /// No description provided for @hcSection.
  ///
  /// In en, this message translates to:
  /// **'Health Connect'**
  String get hcSection;

  /// No description provided for @hcFoodWrite.
  ///
  /// In en, this message translates to:
  /// **'Save your meals'**
  String get hcFoodWrite;

  /// No description provided for @hcFoodWriteHint.
  ///
  /// In en, this message translates to:
  /// **'Each food you log goes to Health Connect with its calories and nutrients, so other apps count it too. Also sends the last 30 days.'**
  String get hcFoodWriteHint;

  /// No description provided for @monthlyAvgTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly average'**
  String get monthlyAvgTitle;

  /// No description provided for @yearlyAvgTitle.
  ///
  /// In en, this message translates to:
  /// **'Yearly average'**
  String get yearlyAvgTitle;

  /// No description provided for @weightDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this weigh-in?'**
  String get weightDeleteTitle;

  /// No description provided for @filterPinHint.
  ///
  /// In en, this message translates to:
  /// **'Hold a filter to pin it to the bar'**
  String get filterPinHint;

  /// No description provided for @filterUnpinned.
  ///
  /// In en, this message translates to:
  /// **'Unpinned from the bar'**
  String get filterUnpinned;

  /// No description provided for @voicePointStart.
  ///
  /// In en, this message translates to:
  /// **'When you start, it tells you the first set. If you don\'t rest, it tells you the next one right away.'**
  String get voicePointStart;

  /// No description provided for @dayStartSetting.
  ///
  /// In en, this message translates to:
  /// **'Day starts'**
  String get dayStartSetting;

  /// No description provided for @dayStartMidnight.
  ///
  /// In en, this message translates to:
  /// **'Midnight'**
  String get dayStartMidnight;

  /// No description provided for @dayStartHint.
  ///
  /// In en, this message translates to:
  /// **'Anything you log before this time (workouts, meals, water) counts for the day before. Handy if you go to bed late.'**
  String get dayStartHint;

  /// No description provided for @voiceLangLabel.
  ///
  /// In en, this message translates to:
  /// **'Voice language'**
  String get voiceLangLabel;

  /// No description provided for @voiceLangSame.
  ///
  /// In en, this message translates to:
  /// **'Same as the app'**
  String get voiceLangSame;

  /// No description provided for @voiceLangHint.
  ///
  /// In en, this message translates to:
  /// **'It can differ from the app\'s'**
  String get voiceLangHint;

  /// No description provided for @platesFrom.
  ///
  /// In en, this message translates to:
  /// **'Plates at {gym}'**
  String platesFrom(String gym);

  /// No description provided for @platesStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard plates'**
  String get platesStandard;

  /// No description provided for @platesSetYours.
  ///
  /// In en, this message translates to:
  /// **'Set yours'**
  String get platesSetYours;

  /// No description provided for @progScheme.
  ///
  /// In en, this message translates to:
  /// **'Set scheme'**
  String get progScheme;

  /// No description provided for @progSchemeStraight.
  ///
  /// In en, this message translates to:
  /// **'Straight'**
  String get progSchemeStraight;

  /// No description provided for @progSchemeTop.
  ///
  /// In en, this message translates to:
  /// **'Top set'**
  String get progSchemeTop;

  /// No description provided for @progSchemePyramid.
  ///
  /// In en, this message translates to:
  /// **'Pyramid'**
  String get progSchemePyramid;

  /// No description provided for @progSchemeTopHint.
  ///
  /// In en, this message translates to:
  /// **'One heavy set, then lighter ones. The heavy one decides when to go up.'**
  String get progSchemeTopHint;

  /// No description provided for @progSchemePyramidHint.
  ///
  /// In en, this message translates to:
  /// **'Each set lighter with 2 more reps. The first one decides when to go up.'**
  String get progSchemePyramidHint;

  /// No description provided for @progSchemeDrop.
  ///
  /// In en, this message translates to:
  /// **'Lighter sets'**
  String get progSchemeDrop;

  /// No description provided for @progSchemeNext.
  ///
  /// In en, this message translates to:
  /// **'Next time'**
  String get progSchemeNext;

  /// No description provided for @shareInstagramStory.
  ///
  /// In en, this message translates to:
  /// **'Share to your Instagram story'**
  String get shareInstagramStory;

  /// No description provided for @progWave.
  ///
  /// In en, this message translates to:
  /// **'5/3/1'**
  String get progWave;

  /// No description provided for @progWaveHint.
  ///
  /// In en, this message translates to:
  /// **'4 weeks: 5s, 3s, 5/3/1 and a light one, on a training max. Hit the last set and it goes up.'**
  String get progWaveHint;

  /// No description provided for @progWaveTm.
  ///
  /// In en, this message translates to:
  /// **'Training max'**
  String get progWaveTm;

  /// No description provided for @progWaveStep.
  ///
  /// In en, this message translates to:
  /// **'Up each cycle'**
  String get progWaveStep;

  /// No description provided for @progWaveExtra.
  ///
  /// In en, this message translates to:
  /// **'Light extra sets'**
  String get progWaveExtra;

  /// No description provided for @progWaveFail.
  ///
  /// In en, this message translates to:
  /// **'Missed it? Lower by'**
  String get progWaveFail;

  /// No description provided for @progWaveWeek.
  ///
  /// In en, this message translates to:
  /// **'Week {n} of 4'**
  String progWaveWeek(int n);

  /// No description provided for @progWaveNoTm.
  ///
  /// In en, this message translates to:
  /// **'Set your training max to start: about 90 % of your best single.'**
  String get progWaveNoTm;

  /// No description provided for @nextWave.
  ///
  /// In en, this message translates to:
  /// **'week {n} of 4 · last set, all you can'**
  String nextWave(int n);

  /// No description provided for @nextWaveLight.
  ///
  /// In en, this message translates to:
  /// **'light week: the cycle closes here'**
  String get nextWaveLight;

  /// No description provided for @repOfN.
  ///
  /// In en, this message translates to:
  /// **'Rep {n} of {total}'**
  String repOfN(int n, int total);

  /// No description provided for @repHold.
  ///
  /// In en, this message translates to:
  /// **'Hold each rep'**
  String get repHold;

  /// No description provided for @repHoldHint.
  ///
  /// In en, this message translates to:
  /// **'For rehab and control'**
  String get repHoldHint;

  /// No description provided for @repHoldOn.
  ///
  /// In en, this message translates to:
  /// **'Counts every hold for you'**
  String get repHoldOn;

  /// No description provided for @startRepHold.
  ///
  /// In en, this message translates to:
  /// **'Start · {reps} × {s} s'**
  String startRepHold(int reps, int s);

  /// No description provided for @rampUsed.
  ///
  /// In en, this message translates to:
  /// **'Your automatic warm-ups use it'**
  String get rampUsed;

  /// No description provided for @rampAdd.
  ///
  /// In en, this message translates to:
  /// **'Add step'**
  String get rampAdd;

  /// No description provided for @rampStep.
  ///
  /// In en, this message translates to:
  /// **'Warm-up step {n}'**
  String rampStep(int n);

  /// No description provided for @rampPct.
  ///
  /// In en, this message translates to:
  /// **'Of your working weight'**
  String get rampPct;

  /// No description provided for @rampReps.
  ///
  /// In en, this message translates to:
  /// **'Reps'**
  String get rampReps;

  /// No description provided for @rampRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove step'**
  String get rampRemove;

  /// No description provided for @rampReset.
  ///
  /// In en, this message translates to:
  /// **'Back to the usual ramp'**
  String get rampReset;

  /// No description provided for @detailTargetPectoralisMajor.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major'**
  String get detailTargetPectoralisMajor;

  /// No description provided for @detailTargetPectoralisMajorClavicular.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major (clavicular part)'**
  String get detailTargetPectoralisMajorClavicular;

  /// No description provided for @detailTargetPectoralisMajorSternocostal.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major (sternocostal part)'**
  String get detailTargetPectoralisMajorSternocostal;

  /// No description provided for @detailTargetPectoralisMajorAbdominal.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis major (abdominal part)'**
  String get detailTargetPectoralisMajorAbdominal;

  /// No description provided for @detailTargetPectoralisMinor.
  ///
  /// In en, this message translates to:
  /// **'Pectoralis minor'**
  String get detailTargetPectoralisMinor;

  /// No description provided for @detailTargetDeltoidAnterior.
  ///
  /// In en, this message translates to:
  /// **'Anterior deltoid'**
  String get detailTargetDeltoidAnterior;

  /// No description provided for @detailTargetDeltoidLateral.
  ///
  /// In en, this message translates to:
  /// **'Lateral deltoid'**
  String get detailTargetDeltoidLateral;

  /// No description provided for @detailTargetDeltoidPosterior.
  ///
  /// In en, this message translates to:
  /// **'Posterior deltoid'**
  String get detailTargetDeltoidPosterior;

  /// No description provided for @detailTargetTrapeziusUpper.
  ///
  /// In en, this message translates to:
  /// **'Upper trapezius'**
  String get detailTargetTrapeziusUpper;

  /// No description provided for @detailTargetTrapeziusMiddle.
  ///
  /// In en, this message translates to:
  /// **'Middle trapezius'**
  String get detailTargetTrapeziusMiddle;

  /// No description provided for @detailTargetTrapeziusLower.
  ///
  /// In en, this message translates to:
  /// **'Lower trapezius'**
  String get detailTargetTrapeziusLower;

  /// No description provided for @detailTargetSerratusAnterior.
  ///
  /// In en, this message translates to:
  /// **'Serratus anterior'**
  String get detailTargetSerratusAnterior;

  /// No description provided for @detailTargetRhomboids.
  ///
  /// In en, this message translates to:
  /// **'Rhomboids'**
  String get detailTargetRhomboids;

  /// No description provided for @detailTargetRhomboidMajor.
  ///
  /// In en, this message translates to:
  /// **'Rhomboid major'**
  String get detailTargetRhomboidMajor;

  /// No description provided for @detailTargetRhomboidMinor.
  ///
  /// In en, this message translates to:
  /// **'Rhomboid minor'**
  String get detailTargetRhomboidMinor;

  /// No description provided for @detailTargetLevatorScapulae.
  ///
  /// In en, this message translates to:
  /// **'Levator scapulae'**
  String get detailTargetLevatorScapulae;

  /// No description provided for @detailTargetLatissimusDorsi.
  ///
  /// In en, this message translates to:
  /// **'Latissimus dorsi'**
  String get detailTargetLatissimusDorsi;

  /// No description provided for @detailTargetTeresMajor.
  ///
  /// In en, this message translates to:
  /// **'Teres major'**
  String get detailTargetTeresMajor;

  /// No description provided for @detailTargetSupraspinatus.
  ///
  /// In en, this message translates to:
  /// **'Supraspinatus'**
  String get detailTargetSupraspinatus;

  /// No description provided for @detailTargetInfraspinatus.
  ///
  /// In en, this message translates to:
  /// **'Infraspinatus'**
  String get detailTargetInfraspinatus;

  /// No description provided for @detailTargetTeresMinor.
  ///
  /// In en, this message translates to:
  /// **'Teres minor'**
  String get detailTargetTeresMinor;

  /// No description provided for @detailTargetSubscapularis.
  ///
  /// In en, this message translates to:
  /// **'Subscapularis'**
  String get detailTargetSubscapularis;

  /// No description provided for @detailTargetBicepsBrachii.
  ///
  /// In en, this message translates to:
  /// **'Biceps brachii'**
  String get detailTargetBicepsBrachii;

  /// No description provided for @detailTargetBicepsBrachiiLong.
  ///
  /// In en, this message translates to:
  /// **'Biceps brachii (long head)'**
  String get detailTargetBicepsBrachiiLong;

  /// No description provided for @detailTargetBicepsBrachiiShort.
  ///
  /// In en, this message translates to:
  /// **'Biceps brachii (short head)'**
  String get detailTargetBicepsBrachiiShort;

  /// No description provided for @detailTargetBrachialis.
  ///
  /// In en, this message translates to:
  /// **'Brachialis'**
  String get detailTargetBrachialis;

  /// No description provided for @detailTargetBrachioradialis.
  ///
  /// In en, this message translates to:
  /// **'Brachioradialis'**
  String get detailTargetBrachioradialis;

  /// No description provided for @detailTargetTricepsBrachii.
  ///
  /// In en, this message translates to:
  /// **'Triceps brachii'**
  String get detailTargetTricepsBrachii;

  /// No description provided for @detailTargetTricepsBrachiiLong.
  ///
  /// In en, this message translates to:
  /// **'Triceps brachii (long head)'**
  String get detailTargetTricepsBrachiiLong;

  /// No description provided for @detailTargetTricepsBrachiiLateral.
  ///
  /// In en, this message translates to:
  /// **'Triceps brachii (lateral head)'**
  String get detailTargetTricepsBrachiiLateral;

  /// No description provided for @detailTargetTricepsBrachiiMedial.
  ///
  /// In en, this message translates to:
  /// **'Triceps brachii (medial head)'**
  String get detailTargetTricepsBrachiiMedial;

  /// No description provided for @detailTargetAnconeus.
  ///
  /// In en, this message translates to:
  /// **'Anconeus'**
  String get detailTargetAnconeus;

  /// No description provided for @detailTargetForearmPronators.
  ///
  /// In en, this message translates to:
  /// **'Forearm pronators'**
  String get detailTargetForearmPronators;

  /// No description provided for @detailTargetPronatorTeres.
  ///
  /// In en, this message translates to:
  /// **'Pronator teres'**
  String get detailTargetPronatorTeres;

  /// No description provided for @detailTargetPronatorQuadratus.
  ///
  /// In en, this message translates to:
  /// **'Pronator quadratus'**
  String get detailTargetPronatorQuadratus;

  /// No description provided for @detailTargetForearmSupinators.
  ///
  /// In en, this message translates to:
  /// **'Forearm supinators'**
  String get detailTargetForearmSupinators;

  /// No description provided for @detailTargetSupinator.
  ///
  /// In en, this message translates to:
  /// **'Supinator'**
  String get detailTargetSupinator;

  /// No description provided for @detailTargetWristFlexors.
  ///
  /// In en, this message translates to:
  /// **'Wrist flexors'**
  String get detailTargetWristFlexors;

  /// No description provided for @detailTargetFlexorCarpiRadialis.
  ///
  /// In en, this message translates to:
  /// **'Flexor carpi radialis'**
  String get detailTargetFlexorCarpiRadialis;

  /// No description provided for @detailTargetFlexorCarpiUlnaris.
  ///
  /// In en, this message translates to:
  /// **'Flexor carpi ulnaris'**
  String get detailTargetFlexorCarpiUlnaris;

  /// No description provided for @detailTargetPalmarisLongus.
  ///
  /// In en, this message translates to:
  /// **'Palmaris longus'**
  String get detailTargetPalmarisLongus;

  /// No description provided for @detailTargetWristExtensors.
  ///
  /// In en, this message translates to:
  /// **'Wrist extensors'**
  String get detailTargetWristExtensors;

  /// No description provided for @detailTargetExtensorCarpiRadialisLongus.
  ///
  /// In en, this message translates to:
  /// **'Extensor carpi radialis longus'**
  String get detailTargetExtensorCarpiRadialisLongus;

  /// No description provided for @detailTargetExtensorCarpiRadialisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Extensor carpi radialis brevis'**
  String get detailTargetExtensorCarpiRadialisBrevis;

  /// No description provided for @detailTargetExtensorCarpiUlnaris.
  ///
  /// In en, this message translates to:
  /// **'Extensor carpi ulnaris'**
  String get detailTargetExtensorCarpiUlnaris;

  /// No description provided for @detailTargetExtrinsicFingerFlexors.
  ///
  /// In en, this message translates to:
  /// **'Extrinsic finger flexors'**
  String get detailTargetExtrinsicFingerFlexors;

  /// No description provided for @detailTargetFlexorDigitorumSuperficialis.
  ///
  /// In en, this message translates to:
  /// **'Flexor digitorum superficialis'**
  String get detailTargetFlexorDigitorumSuperficialis;

  /// No description provided for @detailTargetFlexorDigitorumProfundus.
  ///
  /// In en, this message translates to:
  /// **'Flexor digitorum profundus'**
  String get detailTargetFlexorDigitorumProfundus;

  /// No description provided for @detailTargetFlexorPollicisLongus.
  ///
  /// In en, this message translates to:
  /// **'Flexor pollicis longus'**
  String get detailTargetFlexorPollicisLongus;

  /// No description provided for @detailTargetExtrinsicFingerExtensors.
  ///
  /// In en, this message translates to:
  /// **'Extrinsic finger extensors'**
  String get detailTargetExtrinsicFingerExtensors;

  /// No description provided for @detailTargetExtensorDigitorum.
  ///
  /// In en, this message translates to:
  /// **'Extensor digitorum'**
  String get detailTargetExtensorDigitorum;

  /// No description provided for @detailTargetExtensorIndicis.
  ///
  /// In en, this message translates to:
  /// **'Extensor indicis'**
  String get detailTargetExtensorIndicis;

  /// No description provided for @detailTargetExtensorDigitiMinimi.
  ///
  /// In en, this message translates to:
  /// **'Extensor digiti minimi'**
  String get detailTargetExtensorDigitiMinimi;

  /// No description provided for @detailTargetExtensorPollicisLongus.
  ///
  /// In en, this message translates to:
  /// **'Extensor pollicis longus'**
  String get detailTargetExtensorPollicisLongus;

  /// No description provided for @detailTargetExtensorPollicisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Extensor pollicis brevis'**
  String get detailTargetExtensorPollicisBrevis;

  /// No description provided for @detailTargetThenarMuscles.
  ///
  /// In en, this message translates to:
  /// **'Thenar muscles'**
  String get detailTargetThenarMuscles;

  /// No description provided for @detailTargetHypothenarMuscles.
  ///
  /// In en, this message translates to:
  /// **'Hypothenar muscles'**
  String get detailTargetHypothenarMuscles;

  /// No description provided for @detailTargetHandInterossei.
  ///
  /// In en, this message translates to:
  /// **'Hand interossei'**
  String get detailTargetHandInterossei;

  /// No description provided for @detailTargetHandLumbricals.
  ///
  /// In en, this message translates to:
  /// **'Hand lumbricals'**
  String get detailTargetHandLumbricals;

  /// No description provided for @detailTargetAdductorPollicis.
  ///
  /// In en, this message translates to:
  /// **'Adductor pollicis'**
  String get detailTargetAdductorPollicis;

  /// No description provided for @detailTargetRectusAbdominis.
  ///
  /// In en, this message translates to:
  /// **'Rectus abdominis'**
  String get detailTargetRectusAbdominis;

  /// No description provided for @detailTargetAbdominalObliques.
  ///
  /// In en, this message translates to:
  /// **'Abdominal obliques'**
  String get detailTargetAbdominalObliques;

  /// No description provided for @detailTargetExternalOblique.
  ///
  /// In en, this message translates to:
  /// **'External oblique'**
  String get detailTargetExternalOblique;

  /// No description provided for @detailTargetInternalOblique.
  ///
  /// In en, this message translates to:
  /// **'Internal oblique'**
  String get detailTargetInternalOblique;

  /// No description provided for @detailTargetTransversusAbdominis.
  ///
  /// In en, this message translates to:
  /// **'Transversus abdominis'**
  String get detailTargetTransversusAbdominis;

  /// No description provided for @detailTargetErectorSpinae.
  ///
  /// In en, this message translates to:
  /// **'Erector spinae'**
  String get detailTargetErectorSpinae;

  /// No description provided for @detailTargetIliocostalis.
  ///
  /// In en, this message translates to:
  /// **'Iliocostalis (erector spinae column)'**
  String get detailTargetIliocostalis;

  /// No description provided for @detailTargetLongissimus.
  ///
  /// In en, this message translates to:
  /// **'Longissimus (erector spinae column)'**
  String get detailTargetLongissimus;

  /// No description provided for @detailTargetSpinalis.
  ///
  /// In en, this message translates to:
  /// **'Spinalis (erector spinae column)'**
  String get detailTargetSpinalis;

  /// No description provided for @detailTargetLumbarMultifidus.
  ///
  /// In en, this message translates to:
  /// **'Lumbar multifidus'**
  String get detailTargetLumbarMultifidus;

  /// No description provided for @detailTargetSemispinalisThoracis.
  ///
  /// In en, this message translates to:
  /// **'Semispinalis thoracis'**
  String get detailTargetSemispinalisThoracis;

  /// No description provided for @detailTargetQuadratusLumborum.
  ///
  /// In en, this message translates to:
  /// **'Quadratus lumborum'**
  String get detailTargetQuadratusLumborum;

  /// No description provided for @detailTargetQuadriceps.
  ///
  /// In en, this message translates to:
  /// **'Quadriceps'**
  String get detailTargetQuadriceps;

  /// No description provided for @detailTargetVasti.
  ///
  /// In en, this message translates to:
  /// **'Vasti'**
  String get detailTargetVasti;

  /// No description provided for @detailTargetRectusFemoris.
  ///
  /// In en, this message translates to:
  /// **'Rectus femoris'**
  String get detailTargetRectusFemoris;

  /// No description provided for @detailTargetVastusLateralis.
  ///
  /// In en, this message translates to:
  /// **'Vastus lateralis'**
  String get detailTargetVastusLateralis;

  /// No description provided for @detailTargetVastusMedialis.
  ///
  /// In en, this message translates to:
  /// **'Vastus medialis'**
  String get detailTargetVastusMedialis;

  /// No description provided for @detailTargetVastusIntermedius.
  ///
  /// In en, this message translates to:
  /// **'Vastus intermedius'**
  String get detailTargetVastusIntermedius;

  /// No description provided for @detailTargetHipExtendingHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Hip-extending hamstrings'**
  String get detailTargetHipExtendingHamstrings;

  /// No description provided for @detailTargetKneeFlexingHamstrings.
  ///
  /// In en, this message translates to:
  /// **'Knee-flexing hamstrings'**
  String get detailTargetKneeFlexingHamstrings;

  /// No description provided for @detailTargetBicepsFemorisLong.
  ///
  /// In en, this message translates to:
  /// **'Biceps femoris (long head)'**
  String get detailTargetBicepsFemorisLong;

  /// No description provided for @detailTargetBicepsFemorisShort.
  ///
  /// In en, this message translates to:
  /// **'Biceps femoris (short head)'**
  String get detailTargetBicepsFemorisShort;

  /// No description provided for @detailTargetSemitendinosus.
  ///
  /// In en, this message translates to:
  /// **'Semitendinosus'**
  String get detailTargetSemitendinosus;

  /// No description provided for @detailTargetSemimembranosus.
  ///
  /// In en, this message translates to:
  /// **'Semimembranosus'**
  String get detailTargetSemimembranosus;

  /// No description provided for @detailTargetGluteusMaximus.
  ///
  /// In en, this message translates to:
  /// **'Gluteus maximus'**
  String get detailTargetGluteusMaximus;

  /// No description provided for @detailTargetGluteusMedius.
  ///
  /// In en, this message translates to:
  /// **'Gluteus medius'**
  String get detailTargetGluteusMedius;

  /// No description provided for @detailTargetGluteusMinimus.
  ///
  /// In en, this message translates to:
  /// **'Gluteus minimus'**
  String get detailTargetGluteusMinimus;

  /// No description provided for @detailTargetGlutealAbductors.
  ///
  /// In en, this message translates to:
  /// **'Gluteal abductors'**
  String get detailTargetGlutealAbductors;

  /// No description provided for @detailTargetTricepsSurae.
  ///
  /// In en, this message translates to:
  /// **'Triceps surae'**
  String get detailTargetTricepsSurae;

  /// No description provided for @detailTargetGastrocnemiusMedial.
  ///
  /// In en, this message translates to:
  /// **'Gastrocnemius (medial head)'**
  String get detailTargetGastrocnemiusMedial;

  /// No description provided for @detailTargetGastrocnemiusLateral.
  ///
  /// In en, this message translates to:
  /// **'Gastrocnemius (lateral head)'**
  String get detailTargetGastrocnemiusLateral;

  /// No description provided for @detailTargetSoleus.
  ///
  /// In en, this message translates to:
  /// **'Soleus'**
  String get detailTargetSoleus;

  /// No description provided for @detailRegionChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get detailRegionChest;

  /// No description provided for @detailRegionShoulders.
  ///
  /// In en, this message translates to:
  /// **'Shoulders and upper back'**
  String get detailRegionShoulders;

  /// No description provided for @detailRegionArms.
  ///
  /// In en, this message translates to:
  /// **'Arms and hands'**
  String get detailRegionArms;

  /// No description provided for @detailRegionTrunk.
  ///
  /// In en, this message translates to:
  /// **'Trunk and spine'**
  String get detailRegionTrunk;

  /// No description provided for @detailRegionLegs.
  ///
  /// In en, this message translates to:
  /// **'Glutes and legs'**
  String get detailRegionLegs;

  /// No description provided for @detailTargets.
  ///
  /// In en, this message translates to:
  /// **'Muscles in detail'**
  String get detailTargets;

  /// No description provided for @detailSets.
  ///
  /// In en, this message translates to:
  /// **'Muscles in detail'**
  String get detailSets;

  /// No description provided for @detailEmptySelection.
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get detailEmptySelection;

  /// No description provided for @detailSearchTargets.
  ///
  /// In en, this message translates to:
  /// **'Search muscles'**
  String get detailSearchTargets;

  /// No description provided for @detailClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get detailClear;

  /// No description provided for @detailReset.
  ///
  /// In en, this message translates to:
  /// **'Restore default'**
  String get detailReset;

  /// No description provided for @detailCreate.
  ///
  /// In en, this message translates to:
  /// **'Your own label'**
  String get detailCreate;

  /// No description provided for @detailLabelName.
  ///
  /// In en, this message translates to:
  /// **'New label'**
  String get detailLabelName;

  /// No description provided for @detailDuplicateLabel.
  ///
  /// In en, this message translates to:
  /// **'That name is already in use'**
  String get detailDuplicateLabel;

  /// No description provided for @detailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Removed label'**
  String get detailUnavailable;

  /// No description provided for @detailExplain.
  ///
  /// In en, this message translates to:
  /// **'A set counts for every muscle it works.'**
  String get detailExplain;

  /// No description provided for @detailAnatomy.
  ///
  /// In en, this message translates to:
  /// **'Muscles'**
  String get detailAnatomy;

  /// No description provided for @detailGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get detailGroups;

  /// No description provided for @detailCustom.
  ///
  /// In en, this message translates to:
  /// **'Your labels'**
  String get detailCustom;

  /// No description provided for @detailNoSets.
  ///
  /// In en, this message translates to:
  /// **'No sets in this period yet'**
  String get detailNoSets;

  /// No description provided for @detailNoAssigned.
  ///
  /// In en, this message translates to:
  /// **'Edit your exercises to sort these sets'**
  String get detailNoAssigned;

  /// No description provided for @detailShowZero.
  ///
  /// In en, this message translates to:
  /// **'Show untrained ones'**
  String get detailShowZero;

  /// No description provided for @detailZero.
  ///
  /// In en, this message translates to:
  /// **'No sets'**
  String get detailZero;

  /// No description provided for @detailTargetNeckFlexors.
  ///
  /// In en, this message translates to:
  /// **'Neck flexors'**
  String get detailTargetNeckFlexors;

  /// No description provided for @detailTargetNeckExtensors.
  ///
  /// In en, this message translates to:
  /// **'Neck extensors'**
  String get detailTargetNeckExtensors;

  /// No description provided for @detailTargetNeckLateralFlexors.
  ///
  /// In en, this message translates to:
  /// **'Neck lateral flexors'**
  String get detailTargetNeckLateralFlexors;

  /// No description provided for @detailTargetSternocleidomastoid.
  ///
  /// In en, this message translates to:
  /// **'Sternocleidomastoid'**
  String get detailTargetSternocleidomastoid;

  /// No description provided for @detailTargetScaleneAnterior.
  ///
  /// In en, this message translates to:
  /// **'Anterior scalene'**
  String get detailTargetScaleneAnterior;

  /// No description provided for @detailTargetScaleneMiddle.
  ///
  /// In en, this message translates to:
  /// **'Middle scalene'**
  String get detailTargetScaleneMiddle;

  /// No description provided for @detailTargetScalenePosterior.
  ///
  /// In en, this message translates to:
  /// **'Posterior scalene'**
  String get detailTargetScalenePosterior;

  /// No description provided for @detailTargetLongusColli.
  ///
  /// In en, this message translates to:
  /// **'Longus colli'**
  String get detailTargetLongusColli;

  /// No description provided for @detailTargetLongusCapitis.
  ///
  /// In en, this message translates to:
  /// **'Longus capitis'**
  String get detailTargetLongusCapitis;

  /// No description provided for @detailTargetSpleniusCapitis.
  ///
  /// In en, this message translates to:
  /// **'Splenius capitis'**
  String get detailTargetSpleniusCapitis;

  /// No description provided for @detailTargetSpleniusCervicis.
  ///
  /// In en, this message translates to:
  /// **'Splenius cervicis'**
  String get detailTargetSpleniusCervicis;

  /// No description provided for @detailTargetSemispinalisCapitis.
  ///
  /// In en, this message translates to:
  /// **'Semispinalis capitis'**
  String get detailTargetSemispinalisCapitis;

  /// No description provided for @detailTargetSemispinalisCervicis.
  ///
  /// In en, this message translates to:
  /// **'Semispinalis cervicis'**
  String get detailTargetSemispinalisCervicis;

  /// No description provided for @detailTargetCervicalMultifidus.
  ///
  /// In en, this message translates to:
  /// **'Cervical multifidus'**
  String get detailTargetCervicalMultifidus;

  /// No description provided for @detailTargetHipAdductors.
  ///
  /// In en, this message translates to:
  /// **'Hip adductors'**
  String get detailTargetHipAdductors;

  /// No description provided for @detailTargetAdductorMagnus.
  ///
  /// In en, this message translates to:
  /// **'Adductor magnus'**
  String get detailTargetAdductorMagnus;

  /// No description provided for @detailTargetAdductorMagnusAdductor.
  ///
  /// In en, this message translates to:
  /// **'Adductor magnus (adductor part)'**
  String get detailTargetAdductorMagnusAdductor;

  /// No description provided for @detailTargetAdductorMagnusIschiocondylar.
  ///
  /// In en, this message translates to:
  /// **'Adductor magnus (ischiocondylar part)'**
  String get detailTargetAdductorMagnusIschiocondylar;

  /// No description provided for @detailTargetAdductorLongus.
  ///
  /// In en, this message translates to:
  /// **'Adductor longus'**
  String get detailTargetAdductorLongus;

  /// No description provided for @detailTargetAdductorBrevis.
  ///
  /// In en, this message translates to:
  /// **'Adductor brevis'**
  String get detailTargetAdductorBrevis;

  /// No description provided for @detailTargetGracilis.
  ///
  /// In en, this message translates to:
  /// **'Gracilis'**
  String get detailTargetGracilis;

  /// No description provided for @detailTargetPectineus.
  ///
  /// In en, this message translates to:
  /// **'Pectineus'**
  String get detailTargetPectineus;

  /// No description provided for @detailTargetHipFlexors.
  ///
  /// In en, this message translates to:
  /// **'Hip flexors'**
  String get detailTargetHipFlexors;

  /// No description provided for @detailTargetIliopsoas.
  ///
  /// In en, this message translates to:
  /// **'Iliopsoas'**
  String get detailTargetIliopsoas;

  /// No description provided for @detailTargetIliacus.
  ///
  /// In en, this message translates to:
  /// **'Iliacus'**
  String get detailTargetIliacus;

  /// No description provided for @detailTargetPsoasMajor.
  ///
  /// In en, this message translates to:
  /// **'Psoas major'**
  String get detailTargetPsoasMajor;

  /// No description provided for @detailTargetSartorius.
  ///
  /// In en, this message translates to:
  /// **'Sartorius'**
  String get detailTargetSartorius;

  /// No description provided for @detailTargetTensorFasciaeLatae.
  ///
  /// In en, this message translates to:
  /// **'Tensor fasciae latae'**
  String get detailTargetTensorFasciaeLatae;

  /// No description provided for @detailTargetDeepHipRotators.
  ///
  /// In en, this message translates to:
  /// **'Deep hip rotators'**
  String get detailTargetDeepHipRotators;

  /// No description provided for @detailTargetPiriformis.
  ///
  /// In en, this message translates to:
  /// **'Piriformis'**
  String get detailTargetPiriformis;

  /// No description provided for @detailTargetObturatorInternus.
  ///
  /// In en, this message translates to:
  /// **'Obturator internus'**
  String get detailTargetObturatorInternus;

  /// No description provided for @detailTargetObturatorExternus.
  ///
  /// In en, this message translates to:
  /// **'Obturator externus'**
  String get detailTargetObturatorExternus;

  /// No description provided for @detailTargetGemellusSuperior.
  ///
  /// In en, this message translates to:
  /// **'Superior gemellus'**
  String get detailTargetGemellusSuperior;

  /// No description provided for @detailTargetGemellusInferior.
  ///
  /// In en, this message translates to:
  /// **'Inferior gemellus'**
  String get detailTargetGemellusInferior;

  /// No description provided for @detailTargetQuadratusFemoris.
  ///
  /// In en, this message translates to:
  /// **'Quadratus femoris'**
  String get detailTargetQuadratusFemoris;

  /// No description provided for @detailTargetAnkleDorsiflexors.
  ///
  /// In en, this message translates to:
  /// **'Ankle dorsiflexors'**
  String get detailTargetAnkleDorsiflexors;

  /// No description provided for @detailTargetLateralFibularis.
  ///
  /// In en, this message translates to:
  /// **'Lateral fibularis muscles'**
  String get detailTargetLateralFibularis;

  /// No description provided for @detailTargetTibialisAnterior.
  ///
  /// In en, this message translates to:
  /// **'Tibialis anterior'**
  String get detailTargetTibialisAnterior;

  /// No description provided for @detailTargetTibialisPosterior.
  ///
  /// In en, this message translates to:
  /// **'Tibialis posterior'**
  String get detailTargetTibialisPosterior;

  /// No description provided for @detailTargetFibularisLongus.
  ///
  /// In en, this message translates to:
  /// **'Fibularis longus'**
  String get detailTargetFibularisLongus;

  /// No description provided for @detailTargetFibularisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Fibularis brevis'**
  String get detailTargetFibularisBrevis;

  /// No description provided for @detailTargetFibularisTertius.
  ///
  /// In en, this message translates to:
  /// **'Fibularis tertius'**
  String get detailTargetFibularisTertius;

  /// No description provided for @detailTargetExtrinsicToeFlexors.
  ///
  /// In en, this message translates to:
  /// **'Extrinsic toe flexors'**
  String get detailTargetExtrinsicToeFlexors;

  /// No description provided for @detailTargetExtrinsicToeExtensors.
  ///
  /// In en, this message translates to:
  /// **'Extrinsic toe extensors'**
  String get detailTargetExtrinsicToeExtensors;

  /// No description provided for @detailTargetFlexorHallucisLongus.
  ///
  /// In en, this message translates to:
  /// **'Flexor hallucis longus'**
  String get detailTargetFlexorHallucisLongus;

  /// No description provided for @detailTargetFlexorDigitorumLongus.
  ///
  /// In en, this message translates to:
  /// **'Flexor digitorum longus'**
  String get detailTargetFlexorDigitorumLongus;

  /// No description provided for @detailTargetExtensorHallucisLongus.
  ///
  /// In en, this message translates to:
  /// **'Extensor hallucis longus'**
  String get detailTargetExtensorHallucisLongus;

  /// No description provided for @detailTargetExtensorDigitorumLongus.
  ///
  /// In en, this message translates to:
  /// **'Extensor digitorum longus'**
  String get detailTargetExtensorDigitorumLongus;

  /// No description provided for @detailTargetIntrinsicFootMuscles.
  ///
  /// In en, this message translates to:
  /// **'Intrinsic foot muscles'**
  String get detailTargetIntrinsicFootMuscles;

  /// No description provided for @detailTargetAbductorHallucis.
  ///
  /// In en, this message translates to:
  /// **'Abductor hallucis'**
  String get detailTargetAbductorHallucis;

  /// No description provided for @detailTargetFlexorHallucisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Flexor hallucis brevis'**
  String get detailTargetFlexorHallucisBrevis;

  /// No description provided for @detailTargetAdductorHallucis.
  ///
  /// In en, this message translates to:
  /// **'Adductor hallucis'**
  String get detailTargetAdductorHallucis;

  /// No description provided for @detailTargetAbductorDigitiMinimiFoot.
  ///
  /// In en, this message translates to:
  /// **'Abductor digiti minimi (foot)'**
  String get detailTargetAbductorDigitiMinimiFoot;

  /// No description provided for @detailTargetFlexorDigitiMinimiBrevisFoot.
  ///
  /// In en, this message translates to:
  /// **'Flexor digiti minimi brevis (foot)'**
  String get detailTargetFlexorDigitiMinimiBrevisFoot;

  /// No description provided for @detailTargetFlexorDigitorumBrevis.
  ///
  /// In en, this message translates to:
  /// **'Flexor digitorum brevis'**
  String get detailTargetFlexorDigitorumBrevis;

  /// No description provided for @detailTargetQuadratusPlantae.
  ///
  /// In en, this message translates to:
  /// **'Quadratus plantae'**
  String get detailTargetQuadratusPlantae;

  /// No description provided for @detailTargetFootLumbricals.
  ///
  /// In en, this message translates to:
  /// **'Foot lumbricals'**
  String get detailTargetFootLumbricals;

  /// No description provided for @detailTargetPlantarInterossei.
  ///
  /// In en, this message translates to:
  /// **'Plantar interossei'**
  String get detailTargetPlantarInterossei;

  /// No description provided for @detailTargetDorsalFootInterossei.
  ///
  /// In en, this message translates to:
  /// **'Dorsal foot interossei'**
  String get detailTargetDorsalFootInterossei;

  /// No description provided for @detailTargetExtensorDigitorumBrevis.
  ///
  /// In en, this message translates to:
  /// **'Extensor digitorum brevis'**
  String get detailTargetExtensorDigitorumBrevis;

  /// No description provided for @detailTargetExtensorHallucisBrevis.
  ///
  /// In en, this message translates to:
  /// **'Extensor hallucis brevis'**
  String get detailTargetExtensorHallucisBrevis;

  /// No description provided for @detailRegionNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get detailRegionNeck;

  /// No description provided for @detailRegionHip.
  ///
  /// In en, this message translates to:
  /// **'Hip'**
  String get detailRegionHip;

  /// No description provided for @detailRegionFoot.
  ///
  /// In en, this message translates to:
  /// **'Lower leg and foot'**
  String get detailRegionFoot;

  /// No description provided for @detailNoMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get detailNoMatches;

  /// No description provided for @detailSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get detailSelected;

  /// No description provided for @detailTargetGastrocnemius.
  ///
  /// In en, this message translates to:
  /// **'Gastrocnemius'**
  String get detailTargetGastrocnemius;

  /// No description provided for @detailManageLabel.
  ///
  /// In en, this message translates to:
  /// **'Rename or delete'**
  String get detailManageLabel;

  /// No description provided for @detailDeleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete label?'**
  String get detailDeleteLabel;

  /// No description provided for @detailDeleteLabelBody.
  ///
  /// In en, this message translates to:
  /// **'{name} is removed from every exercise that uses it. Your workouts stay as they are.'**
  String detailDeleteLabelBody(String name);

  /// No description provided for @detailCustomName.
  ///
  /// In en, this message translates to:
  /// **'{name} (yours)'**
  String detailCustomName(String name);

  /// No description provided for @detailDuplicateName.
  ///
  /// In en, this message translates to:
  /// **'{name} ({index})'**
  String detailDuplicateName(String name, String index);

  /// No description provided for @detailLabelHint.
  ///
  /// In en, this message translates to:
  /// **'Grip, mobility…'**
  String get detailLabelHint;

  /// No description provided for @detailCreateNamed.
  ///
  /// In en, this message translates to:
  /// **'Add “{name}”'**
  String detailCreateNamed(String name);

  /// No description provided for @detailUnclassifiedSets.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 set has no detail yet.} other{{count} sets have no detail yet.}}'**
  String detailUnclassifiedSets(int count);

  /// No description provided for @periodTracking.
  ///
  /// In en, this message translates to:
  /// **'Period tracking'**
  String get periodTracking;

  /// No description provided for @periodTrackingHint.
  ///
  /// In en, this message translates to:
  /// **'Opt in to cycle logging; otherwise it stays out of your way.'**
  String get periodTrackingHint;

  /// No description provided for @periodSettingsOpenCalendar.
  ///
  /// In en, this message translates to:
  /// **'Open period calendar'**
  String get periodSettingsOpenCalendar;

  /// No description provided for @periodSlowDownHint.
  ///
  /// In en, this message translates to:
  /// **'Consider an easier session if you need it.'**
  String get periodSlowDownHint;

  /// No description provided for @periodLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Period log'**
  String get periodLogTitle;

  /// No description provided for @periodEstimateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Calendar estimates only. They are not contraception or medical advice.'**
  String get periodEstimateDisclaimer;

  /// No description provided for @periodCalendarIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose a day to log your period and optional daily details.'**
  String get periodCalendarIntro;

  /// No description provided for @periodLegendLogged.
  ///
  /// In en, this message translates to:
  /// **'Logged period'**
  String get periodLegendLogged;

  /// No description provided for @periodLegendProjected.
  ///
  /// In en, this message translates to:
  /// **'Projected period'**
  String get periodLegendProjected;

  /// No description provided for @periodLegendFertile.
  ///
  /// In en, this message translates to:
  /// **'Estimated fertile window'**
  String get periodLegendFertile;

  /// No description provided for @periodLegendDetails.
  ///
  /// In en, this message translates to:
  /// **'Day details logged'**
  String get periodLegendDetails;

  /// No description provided for @periodShowPeriodForecast.
  ///
  /// In en, this message translates to:
  /// **'Show projected period'**
  String get periodShowPeriodForecast;

  /// No description provided for @periodShowFertilityForecast.
  ///
  /// In en, this message translates to:
  /// **'Show estimated fertile window'**
  String get periodShowFertilityForecast;

  /// No description provided for @periodForecastNeedsHistory.
  ///
  /// In en, this message translates to:
  /// **'No personal estimate yet. Log at least two cycle starts and two completed periods.'**
  String get periodForecastNeedsHistory;

  /// No description provided for @periodNextExpected.
  ///
  /// In en, this message translates to:
  /// **'Estimated next period'**
  String get periodNextExpected;

  /// No description provided for @periodEstimatedPhase.
  ///
  /// In en, this message translates to:
  /// **'Estimated phase for this day'**
  String get periodEstimatedPhase;

  /// No description provided for @periodLearnPhases.
  ///
  /// In en, this message translates to:
  /// **'Learn about phases'**
  String get periodLearnPhases;

  /// No description provided for @periodPhasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Cycle phases'**
  String get periodPhasesTitle;

  /// No description provided for @periodPhasesIntro.
  ///
  /// In en, this message translates to:
  /// **'A general guide only. Phase timing varies between people and cycles.'**
  String get periodPhasesIntro;

  /// No description provided for @periodPhaseMenstrual.
  ///
  /// In en, this message translates to:
  /// **'Menstrual phase'**
  String get periodPhaseMenstrual;

  /// No description provided for @periodPhaseFollicular.
  ///
  /// In en, this message translates to:
  /// **'Follicular phase'**
  String get periodPhaseFollicular;

  /// No description provided for @periodPhaseOvulatory.
  ///
  /// In en, this message translates to:
  /// **'Ovulatory phase'**
  String get periodPhaseOvulatory;

  /// No description provided for @periodPhaseLuteal.
  ///
  /// In en, this message translates to:
  /// **'Luteal phase'**
  String get periodPhaseLuteal;

  /// No description provided for @periodPhaseMenstrualInfo.
  ///
  /// In en, this message translates to:
  /// **'The uterine lining is shed during menstrual bleeding.'**
  String get periodPhaseMenstrualInfo;

  /// No description provided for @periodPhaseFollicularInfo.
  ///
  /// In en, this message translates to:
  /// **'Follicles develop and the uterine lining may build again.'**
  String get periodPhaseFollicularInfo;

  /// No description provided for @periodPhaseOvulatoryInfo.
  ///
  /// In en, this message translates to:
  /// **'Ovulation may occur around this phase; a calendar estimate cannot confirm it.'**
  String get periodPhaseOvulatoryInfo;

  /// No description provided for @periodPhaseLutealInfo.
  ///
  /// In en, this message translates to:
  /// **'This phase follows ovulation; its length and symptoms can vary.'**
  String get periodPhaseLutealInfo;

  /// No description provided for @periodPhaseCaveat.
  ///
  /// In en, this message translates to:
  /// **'These descriptions are educational, not a diagnosis or a way to determine fertility. Ask a qualified clinician about health concerns.'**
  String get periodPhaseCaveat;

  /// No description provided for @periodSelectedDay.
  ///
  /// In en, this message translates to:
  /// **'Selected day'**
  String get periodSelectedDay;

  /// No description provided for @periodEndOnSelectedDay.
  ///
  /// In en, this message translates to:
  /// **'Mark period ended on this day'**
  String get periodEndOnSelectedDay;

  /// No description provided for @periodStartOnSelectedDay.
  ///
  /// In en, this message translates to:
  /// **'Mark period started on this day'**
  String get periodStartOnSelectedDay;

  /// No description provided for @periodAlreadyRecorded.
  ///
  /// In en, this message translates to:
  /// **'This day is already within a recorded period.'**
  String get periodAlreadyRecorded;

  /// No description provided for @periodDailyDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily details'**
  String get periodDailyDetailsTitle;

  /// No description provided for @periodDailyWellbeing.
  ///
  /// In en, this message translates to:
  /// **'Daily wellbeing'**
  String get periodDailyWellbeing;

  /// No description provided for @periodDailyWellbeingHint.
  ///
  /// In en, this message translates to:
  /// **'Optional ratings for this day, separate from workout check-ins.'**
  String get periodDailyWellbeingHint;

  /// No description provided for @periodFromHealthConnect.
  ///
  /// In en, this message translates to:
  /// **'From Health Connect'**
  String get periodFromHealthConnect;

  /// No description provided for @periodFlow.
  ///
  /// In en, this message translates to:
  /// **'Flow'**
  String get periodFlow;

  /// No description provided for @periodFlowIntensity.
  ///
  /// In en, this message translates to:
  /// **'Flow intensity'**
  String get periodFlowIntensity;

  /// No description provided for @periodFlowSpotting.
  ///
  /// In en, this message translates to:
  /// **'Spotting'**
  String get periodFlowSpotting;

  /// No description provided for @periodFlowLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get periodFlowLight;

  /// No description provided for @periodFlowMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get periodFlowMedium;

  /// No description provided for @periodFlowHeavy.
  ///
  /// In en, this message translates to:
  /// **'Heavy'**
  String get periodFlowHeavy;

  /// No description provided for @periodClots.
  ///
  /// In en, this message translates to:
  /// **'Clots noticed'**
  String get periodClots;

  /// No description provided for @periodClotsNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get periodClotsNone;

  /// No description provided for @periodClotsSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get periodClotsSmall;

  /// No description provided for @periodClotsMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get periodClotsMedium;

  /// No description provided for @periodClotsLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get periodClotsLarge;

  /// No description provided for @periodPainLevel.
  ///
  /// In en, this message translates to:
  /// **'Pain or cramps (0–10)'**
  String get periodPainLevel;

  /// No description provided for @periodNone.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get periodNone;

  /// No description provided for @periodSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms'**
  String get periodSymptoms;

  /// No description provided for @periodCervicalMucus.
  ///
  /// In en, this message translates to:
  /// **'Cervical mucus'**
  String get periodCervicalMucus;

  /// No description provided for @periodMucusDry.
  ///
  /// In en, this message translates to:
  /// **'Dry'**
  String get periodMucusDry;

  /// No description provided for @periodMucusSticky.
  ///
  /// In en, this message translates to:
  /// **'Sticky'**
  String get periodMucusSticky;

  /// No description provided for @periodMucusCreamy.
  ///
  /// In en, this message translates to:
  /// **'Creamy'**
  String get periodMucusCreamy;

  /// No description provided for @periodMucusWatery.
  ///
  /// In en, this message translates to:
  /// **'Watery'**
  String get periodMucusWatery;

  /// No description provided for @periodMucusEggWhite.
  ///
  /// In en, this message translates to:
  /// **'Egg-white-like'**
  String get periodMucusEggWhite;

  /// No description provided for @periodProduct.
  ///
  /// In en, this message translates to:
  /// **'Period product'**
  String get periodProduct;

  /// No description provided for @periodProductPad.
  ///
  /// In en, this message translates to:
  /// **'Pad'**
  String get periodProductPad;

  /// No description provided for @periodProductTampon.
  ///
  /// In en, this message translates to:
  /// **'Tampon'**
  String get periodProductTampon;

  /// No description provided for @periodProductCup.
  ///
  /// In en, this message translates to:
  /// **'Cup'**
  String get periodProductCup;

  /// No description provided for @periodProductDisc.
  ///
  /// In en, this message translates to:
  /// **'Disc'**
  String get periodProductDisc;

  /// No description provided for @periodProductOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get periodProductOther;

  /// No description provided for @periodProductProfile.
  ///
  /// In en, this message translates to:
  /// **'Product profile'**
  String get periodProductProfile;

  /// No description provided for @periodProductNoProfileSelected.
  ///
  /// In en, this message translates to:
  /// **'No profile selected'**
  String get periodProductNoProfileSelected;

  /// No description provided for @periodProductProfileHistoryHint.
  ///
  /// In en, this message translates to:
  /// **'Reuse a device profile; each event keeps a snapshot so later edits do not change history.'**
  String get periodProductProfileHistoryHint;

  /// No description provided for @periodProductAddProfile.
  ///
  /// In en, this message translates to:
  /// **'Add profile'**
  String get periodProductAddProfile;

  /// No description provided for @periodProductEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get periodProductEditProfile;

  /// No description provided for @periodProductRemoveProfile.
  ///
  /// In en, this message translates to:
  /// **'Remove profile'**
  String get periodProductRemoveProfile;

  /// No description provided for @periodProductRemoveProfileConfirmation.
  ///
  /// In en, this message translates to:
  /// **'This removes the reusable profile only. Saved event snapshots stay in your history.'**
  String get periodProductRemoveProfileConfirmation;

  /// No description provided for @periodProductProfileName.
  ///
  /// In en, this message translates to:
  /// **'Profile name'**
  String get periodProductProfileName;

  /// No description provided for @periodProductCapacityMl.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get periodProductCapacityMl;

  /// No description provided for @periodProductAbsorbency.
  ///
  /// In en, this message translates to:
  /// **'Absorbency'**
  String get periodProductAbsorbency;

  /// No description provided for @periodProductAbsorbencyLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get periodProductAbsorbencyLight;

  /// No description provided for @periodProductAbsorbencyRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get periodProductAbsorbencyRegular;

  /// No description provided for @periodProductAbsorbencySuper.
  ///
  /// In en, this message translates to:
  /// **'Super'**
  String get periodProductAbsorbencySuper;

  /// No description provided for @periodProductAbsorbencySuperPlus.
  ///
  /// In en, this message translates to:
  /// **'Super plus'**
  String get periodProductAbsorbencySuperPlus;

  /// No description provided for @periodProductStop.
  ///
  /// In en, this message translates to:
  /// **'Stop using product'**
  String get periodProductStop;

  /// No description provided for @periodProductStopped.
  ///
  /// In en, this message translates to:
  /// **'Use stopped'**
  String get periodProductStopped;

  /// No description provided for @periodProductReadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Log a product reading'**
  String get periodProductReadingTitle;

  /// No description provided for @periodProductReadingHint.
  ///
  /// In en, this message translates to:
  /// **'This is an observation, not a safety guarantee. Skip the reading if you are unsure.'**
  String get periodProductReadingHint;

  /// No description provided for @periodProductCheckReadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Record a check reading'**
  String get periodProductCheckReadingTitle;

  /// No description provided for @periodProductCheckReadingHint.
  ///
  /// In en, this message translates to:
  /// **'Record what you observed. A check does not restart the current interval.'**
  String get periodProductCheckReadingHint;

  /// No description provided for @periodProductChangeReadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading before replacement'**
  String get periodProductChangeReadingTitle;

  /// No description provided for @periodProductChangeReadingHint.
  ///
  /// In en, this message translates to:
  /// **'If known, record the used product before replacing or emptying it. This change starts a fresh interval.'**
  String get periodProductChangeReadingHint;

  /// No description provided for @periodProductReadingVolume.
  ///
  /// In en, this message translates to:
  /// **'Observed volume'**
  String get periodProductReadingVolume;

  /// No description provided for @periodProductCapacityHint.
  ///
  /// In en, this message translates to:
  /// **'Profile capacity: {capacity} mL'**
  String periodProductCapacityHint(int capacity);

  /// No description provided for @periodProductFullness.
  ///
  /// In en, this message translates to:
  /// **'Approximate saturation'**
  String get periodProductFullness;

  /// No description provided for @periodProductSaveWithoutReading.
  ///
  /// In en, this message translates to:
  /// **'Save without reading'**
  String get periodProductSaveWithoutReading;

  /// No description provided for @periodProductEventVolume.
  ///
  /// In en, this message translates to:
  /// **'Observed {ml} mL'**
  String periodProductEventVolume(int ml);

  /// No description provided for @periodProductEventFullness.
  ///
  /// In en, this message translates to:
  /// **'Approx. {percent}% full'**
  String periodProductEventFullness(int percent);

  /// No description provided for @periodProductRequiredValue.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid value.'**
  String get periodProductRequiredValue;

  /// No description provided for @periodInsightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Workouts on period dates'**
  String get periodInsightsTitle;

  /// No description provided for @periodInsightsIntro.
  ///
  /// In en, this message translates to:
  /// **'Compare average workout volume, working sets, and duration on logged period dates with other workout days.'**
  String get periodInsightsIntro;

  /// No description provided for @periodInsightsOnPeriodDates.
  ///
  /// In en, this message translates to:
  /// **'Logged period dates'**
  String get periodInsightsOnPeriodDates;

  /// No description provided for @periodInsightsOtherDates.
  ///
  /// In en, this message translates to:
  /// **'Other workout dates'**
  String get periodInsightsOtherDates;

  /// No description provided for @periodInsightsSessionDays.
  ///
  /// In en, this message translates to:
  /// **'{sessions} sessions across {days} workout days'**
  String periodInsightsSessionDays(int sessions, int days);

  /// No description provided for @periodInsightsVolume.
  ///
  /// In en, this message translates to:
  /// **'Average workout volume'**
  String get periodInsightsVolume;

  /// No description provided for @periodInsightsSetCount.
  ///
  /// In en, this message translates to:
  /// **'Average working sets'**
  String get periodInsightsSetCount;

  /// No description provided for @periodInsightsDuration.
  ///
  /// In en, this message translates to:
  /// **'Average duration'**
  String get periodInsightsDuration;

  /// No description provided for @periodInsightsValue.
  ///
  /// In en, this message translates to:
  /// **'{value} · {count} observations'**
  String periodInsightsValue(String value, int count);

  /// No description provided for @periodInsightsDailyDays.
  ///
  /// In en, this message translates to:
  /// **'Wellbeing logged: {count, plural, =0{no days} =1{1 unique day} other{{count} unique days}}'**
  String periodInsightsDailyDays(int count);

  /// No description provided for @periodInsightsRatedSessions.
  ///
  /// In en, this message translates to:
  /// **'Workout ratings: {count, plural, =0{no rated sessions} =1{1 rated session} other{{count} rated sessions}}'**
  String periodInsightsRatedSessions(int count);

  /// No description provided for @periodInsightsDailySection.
  ///
  /// In en, this message translates to:
  /// **'Daily wellbeing'**
  String get periodInsightsDailySection;

  /// No description provided for @periodInsightsWorkoutSection.
  ///
  /// In en, this message translates to:
  /// **'Workout sessions'**
  String get periodInsightsWorkoutSection;

  /// No description provided for @periodInsightsWorkoutEnergy.
  ///
  /// In en, this message translates to:
  /// **'Session energy'**
  String get periodInsightsWorkoutEnergy;

  /// No description provided for @periodInsightsWorkoutSleep.
  ///
  /// In en, this message translates to:
  /// **'Session sleep'**
  String get periodInsightsWorkoutSleep;

  /// No description provided for @periodInsightsWorkoutStrain.
  ///
  /// In en, this message translates to:
  /// **'Workout strain'**
  String get periodInsightsWorkoutStrain;

  /// No description provided for @periodInsightsWorkoutFeel.
  ///
  /// In en, this message translates to:
  /// **'Session feel'**
  String get periodInsightsWorkoutFeel;

  /// No description provided for @periodInsightsByPhase.
  ///
  /// In en, this message translates to:
  /// **'By estimated phase'**
  String get periodInsightsByPhase;

  /// No description provided for @periodInsightsByCycleDay.
  ///
  /// In en, this message translates to:
  /// **'By cycle day'**
  String get periodInsightsByCycleDay;

  /// No description provided for @periodInsightsNoData.
  ///
  /// In en, this message translates to:
  /// **'Log period dates and workouts to compare training on period dates with other workout days.'**
  String get periodInsightsNoData;

  /// No description provided for @periodInsightsNoMetric.
  ///
  /// In en, this message translates to:
  /// **'There are no comparable workouts for this measure yet.'**
  String get periodInsightsNoMetric;

  /// No description provided for @periodInsightsNoPhase.
  ///
  /// In en, this message translates to:
  /// **'No phase can be estimated for these records yet. Log a period start to begin a cycle comparison.'**
  String get periodInsightsNoPhase;

  /// No description provided for @periodInsightsNoCycleDays.
  ///
  /// In en, this message translates to:
  /// **'No cycle days can be estimated for these records yet. Log a period start to begin a cycle-day comparison.'**
  String get periodInsightsNoCycleDays;

  /// No description provided for @periodInsightsDailyMetricCount.
  ///
  /// In en, this message translates to:
  /// **'Based on {count, plural, =1{1 unique logged day} other{{count} unique logged days}}'**
  String periodInsightsDailyMetricCount(int count);

  /// No description provided for @periodInsightsWorkoutMetricCount.
  ///
  /// In en, this message translates to:
  /// **'Based on {count, plural, =1{1 rated workout session} other{{count} rated workout sessions}}'**
  String periodInsightsWorkoutMetricCount(int count);

  /// No description provided for @periodInsightsLowSample.
  ///
  /// In en, this message translates to:
  /// **'Early signal only: fewer than three observations. Treat this as a prompt for reflection, not a conclusion.'**
  String get periodInsightsLowSample;

  /// No description provided for @periodInsightsUnassignedPhase.
  ///
  /// In en, this message translates to:
  /// **'{count} observation(s) have no estimated phase because no earlier period start is logged.'**
  String periodInsightsUnassignedPhase(int count);

  /// No description provided for @periodInsightsUnassignedCycleDay.
  ///
  /// In en, this message translates to:
  /// **'{count} observation(s) have no estimated cycle day because no earlier period start is logged.'**
  String periodInsightsUnassignedCycleDay(int count);

  /// No description provided for @periodInsightsEstimatedNote.
  ///
  /// In en, this message translates to:
  /// **'Cycle phases and cycle days are estimates based on recorded period starts and typical cycle assumptions.'**
  String get periodInsightsEstimatedNote;

  /// No description provided for @periodInsightsAssociationNote.
  ///
  /// In en, this message translates to:
  /// **'These are patterns in your records, not evidence that your period caused a change in training.'**
  String get periodInsightsAssociationNote;

  /// No description provided for @periodInsightsCount.
  ///
  /// In en, this message translates to:
  /// **'n = {count}'**
  String periodInsightsCount(int count);

  /// No description provided for @periodInsightsPhasePoint.
  ///
  /// In en, this message translates to:
  /// **'{phase}: average {mean} out of 5 from {count} observations'**
  String periodInsightsPhasePoint(String phase, String mean, int count);

  /// No description provided for @periodInsightsPhasePointEmpty.
  ///
  /// In en, this message translates to:
  /// **'{phase}: no recorded observations'**
  String periodInsightsPhasePointEmpty(String phase);

  /// No description provided for @periodInsightsPhaseScale.
  ///
  /// In en, this message translates to:
  /// **'Average rating on a 1–5 scale · n is the number of observations'**
  String get periodInsightsPhaseScale;

  /// No description provided for @periodInsightsCycleDayScale.
  ///
  /// In en, this message translates to:
  /// **'Average rating on a 1–5 scale · observation counts are shown below each bar'**
  String get periodInsightsCycleDayScale;

  /// No description provided for @periodInsightsCycleDayPoint.
  ///
  /// In en, this message translates to:
  /// **'Cycle day {day}: average {mean} from {count} observations'**
  String periodInsightsCycleDayPoint(int day, String mean, int count);

  /// No description provided for @periodInsightsCycleDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String periodInsightsCycleDayLabel(int day);

  /// No description provided for @periodLegendWellbeing.
  ///
  /// In en, this message translates to:
  /// **'Daily wellbeing'**
  String get periodLegendWellbeing;

  /// No description provided for @periodLegendProduct.
  ///
  /// In en, this message translates to:
  /// **'Product events'**
  String get periodLegendProduct;

  /// No description provided for @periodProductTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Product check estimate'**
  String get periodProductTimerTitle;

  /// No description provided for @periodProductTimerNone.
  ///
  /// In en, this message translates to:
  /// **'Log a product change to start an interval. A check alone will not restart the timer.'**
  String get periodProductTimerNone;

  /// No description provided for @periodProductTimerStopped.
  ///
  /// In en, this message translates to:
  /// **'Use is stopped. There is no active estimate or reminder.'**
  String get periodProductTimerStopped;

  /// No description provided for @periodProductTimerInsufficient.
  ///
  /// In en, this message translates to:
  /// **'There is not enough compatible reading history for an estimate. Log more observations or choose a personal fallback interval.'**
  String get periodProductTimerInsufficient;

  /// No description provided for @periodProductTimerModeled.
  ///
  /// In en, this message translates to:
  /// **'Estimate modeled from {count} measured intervals.'**
  String periodProductTimerModeled(int count);

  /// No description provided for @periodProductTimerFallback.
  ///
  /// In en, this message translates to:
  /// **'Using your personal fallback interval; this is not based on measured fullness.'**
  String get periodProductTimerFallback;

  /// No description provided for @periodProductTimerOverdue.
  ///
  /// In en, this message translates to:
  /// **'The estimated check time has passed. This is not a safety alert.'**
  String get periodProductTimerOverdue;

  /// No description provided for @periodProductDueAt.
  ///
  /// In en, this message translates to:
  /// **'Estimated check time: {time}'**
  String periodProductDueAt(String time);

  /// No description provided for @periodProductCountdown.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min remaining'**
  String periodProductCountdown(int hours, int minutes);

  /// No description provided for @periodProductEstimateCaveat.
  ///
  /// In en, this message translates to:
  /// **'Estimates are uncertain and are not guarantees of product safety. Follow product instructions and your own needs.'**
  String get periodProductEstimateCaveat;

  /// No description provided for @periodProductReminderSettings.
  ///
  /// In en, this message translates to:
  /// **'Product check reminders'**
  String get periodProductReminderSettings;

  /// No description provided for @periodProductReminderHint.
  ///
  /// In en, this message translates to:
  /// **'Optional notifications based on your estimate.'**
  String get periodProductReminderHint;

  /// No description provided for @periodProductReminderLead.
  ///
  /// In en, this message translates to:
  /// **'Reminder lead time'**
  String get periodProductReminderLead;

  /// No description provided for @periodProductLeadMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes before'**
  String periodProductLeadMinutes(int minutes);

  /// No description provided for @periodProductReminderTarget.
  ///
  /// In en, this message translates to:
  /// **'Personal check target: {percent}%'**
  String periodProductReminderTarget(int percent);

  /// No description provided for @periodProductReminderFallback.
  ///
  /// In en, this message translates to:
  /// **'Personal interval fallback'**
  String get periodProductReminderFallback;

  /// No description provided for @periodProductFallbackHint.
  ///
  /// In en, this message translates to:
  /// **'Used only when there is not enough compatible measured history. Choose an interval that fits your product instructions and needs.'**
  String get periodProductFallbackHint;

  /// No description provided for @periodProductNoFallback.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get periodProductNoFallback;

  /// No description provided for @periodProductFallbackHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h after change'**
  String periodProductFallbackHours(int hours);

  /// No description provided for @periodProductReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Product check reminder'**
  String get periodProductReminderTitle;

  /// No description provided for @periodProductReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Your personal estimate suggests checking your product now. This is not a safety guarantee.'**
  String get periodProductReminderBody;

  /// No description provided for @periodProductOverdueTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated product check time passed'**
  String get periodProductOverdueTitle;

  /// No description provided for @periodProductOverdueBody.
  ///
  /// In en, this message translates to:
  /// **'The estimated time has passed. Check or change your product if you need to.'**
  String get periodProductOverdueBody;

  /// No description provided for @periodCheckProduct.
  ///
  /// In en, this message translates to:
  /// **'Check product'**
  String get periodCheckProduct;

  /// No description provided for @periodChangeProduct.
  ///
  /// In en, this message translates to:
  /// **'Changed / emptied'**
  String get periodChangeProduct;

  /// No description provided for @periodProductChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked'**
  String get periodProductChecked;

  /// No description provided for @periodProductChanged.
  ///
  /// In en, this message translates to:
  /// **'Changed or emptied'**
  String get periodProductChanged;

  /// No description provided for @periodPrivateNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get periodPrivateNotes;

  /// No description provided for @periodHealthConnectHint.
  ///
  /// In en, this message translates to:
  /// **'If enabled, supported flow and cervical mucus records can sync to Health Connect.'**
  String get periodHealthConnectHint;

  /// No description provided for @periodOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get periodOptional;

  /// No description provided for @periodNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get periodNotRecorded;

  /// No description provided for @periodDaySaved.
  ///
  /// In en, this message translates to:
  /// **'Daily details saved.'**
  String get periodDaySaved;

  /// No description provided for @periodCycleDetails.
  ///
  /// In en, this message translates to:
  /// **'Cycle details'**
  String get periodCycleDetails;

  /// No description provided for @periodCycleNotes.
  ///
  /// In en, this message translates to:
  /// **'Cycle notes'**
  String get periodCycleNotes;

  /// No description provided for @periodCycleLength.
  ///
  /// In en, this message translates to:
  /// **'Cycle length'**
  String get periodCycleLength;

  /// No description provided for @periodDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String periodDays(int days);

  /// No description provided for @periodCycleRecord.
  ///
  /// In en, this message translates to:
  /// **'Period record'**
  String get periodCycleRecord;

  /// No description provided for @periodStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get periodStarted;

  /// No description provided for @periodEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get periodEnded;

  /// No description provided for @periodEditCycle.
  ///
  /// In en, this message translates to:
  /// **'Edit cycle details'**
  String get periodEditCycle;

  /// No description provided for @periodSymptomCramps.
  ///
  /// In en, this message translates to:
  /// **'Cramps'**
  String get periodSymptomCramps;

  /// No description provided for @periodSymptomBloating.
  ///
  /// In en, this message translates to:
  /// **'Bloating'**
  String get periodSymptomBloating;

  /// No description provided for @periodSymptomHeadache.
  ///
  /// In en, this message translates to:
  /// **'Headache'**
  String get periodSymptomHeadache;

  /// No description provided for @periodSymptomFatigue.
  ///
  /// In en, this message translates to:
  /// **'Fatigue'**
  String get periodSymptomFatigue;

  /// No description provided for @periodSymptomLowMood.
  ///
  /// In en, this message translates to:
  /// **'Low mood'**
  String get periodSymptomLowMood;

  /// No description provided for @periodSymptomNausea.
  ///
  /// In en, this message translates to:
  /// **'Nausea'**
  String get periodSymptomNausea;

  /// No description provided for @periodSymptomBackPain.
  ///
  /// In en, this message translates to:
  /// **'Back pain'**
  String get periodSymptomBackPain;

  /// No description provided for @periodSymptomBreastTenderness.
  ///
  /// In en, this message translates to:
  /// **'Breast tenderness'**
  String get periodSymptomBreastTenderness;

  /// No description provided for @periodSymptomDiarrhea.
  ///
  /// In en, this message translates to:
  /// **'Diarrhea'**
  String get periodSymptomDiarrhea;

  /// No description provided for @periodSymptomCravings.
  ///
  /// In en, this message translates to:
  /// **'Cravings'**
  String get periodSymptomCravings;

  /// No description provided for @periodSymptomInsomnia.
  ///
  /// In en, this message translates to:
  /// **'Sleep difficulty'**
  String get periodSymptomInsomnia;

  /// No description provided for @periodSymptomDizziness.
  ///
  /// In en, this message translates to:
  /// **'Dizziness'**
  String get periodSymptomDizziness;

  /// No description provided for @healthLinkReadPeriods.
  ///
  /// In en, this message translates to:
  /// **'Read period records'**
  String get healthLinkReadPeriods;

  /// No description provided for @healthLinkReadPeriodsHint.
  ///
  /// In en, this message translates to:
  /// **'Import periods recorded by your other health apps.'**
  String get healthLinkReadPeriodsHint;

  /// No description provided for @healthLinkWritePeriods.
  ///
  /// In en, this message translates to:
  /// **'Share periods with Health Connect'**
  String get healthLinkWritePeriods;

  /// No description provided for @healthLinkWritePeriodsHint.
  ///
  /// In en, this message translates to:
  /// **'Send completed periods you log here to Health Connect.'**
  String get healthLinkWritePeriodsHint;

  /// No description provided for @periodHealthPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Health Connect permission was not granted.'**
  String get periodHealthPermissionDenied;

  /// No description provided for @periodHealthReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Import dates only. GymMane will not write period data to Health Connect.'**
  String get periodHealthReadOnly;

  /// No description provided for @periodRecentEntries.
  ///
  /// In en, this message translates to:
  /// **'Recent periods'**
  String get periodRecentEntries;

  /// No description provided for @periodNoEntries.
  ///
  /// In en, this message translates to:
  /// **'No period dates logged yet.'**
  String get periodNoEntries;

  /// No description provided for @periodEntryOngoing.
  ///
  /// In en, this message translates to:
  /// **'No end date recorded'**
  String get periodEntryOngoing;

  /// No description provided for @periodEntryRange.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String periodEntryRange(String start, String end);

  /// No description provided for @periodDeleteEntryBody.
  ///
  /// In en, this message translates to:
  /// **'Remove this period date range? You can add it again later.'**
  String get periodDeleteEntryBody;

  /// No description provided for @healthPeriodSources.
  ///
  /// In en, this message translates to:
  /// **'Jesselicious log · Health Connect'**
  String get healthPeriodSources;

  /// No description provided for @periodMarkOngoing.
  ///
  /// In en, this message translates to:
  /// **'Mark ongoing'**
  String get periodMarkOngoing;

  /// No description provided for @periodAverageCycle.
  ///
  /// In en, this message translates to:
  /// **'Average cycle'**
  String get periodAverageCycle;

  /// No description provided for @periodOptionalDetails.
  ///
  /// In en, this message translates to:
  /// **'Optional details'**
  String get periodOptionalDetails;

  /// No description provided for @periodOngoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get periodOngoing;

  /// No description provided for @periodAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Add a new entry'**
  String get periodAddEntry;

  /// No description provided for @periodAlreadyStarted.
  ///
  /// In en, this message translates to:
  /// **'A period is already recorded as starting on this day.'**
  String get periodAlreadyStarted;

  /// No description provided for @healthPickHintIos.
  ///
  /// In en, this message translates to:
  /// **'Pick what to bring from Apple Health. It\'s only read, and it never leaves your phone.'**
  String get healthPickHintIos;

  /// No description provided for @hrStrapSearching.
  ///
  /// In en, this message translates to:
  /// **'Looking for monitors nearby…'**
  String get hrStrapSearching;

  /// No description provided for @hrStrapNone.
  ///
  /// In en, this message translates to:
  /// **'No monitor found. Put it on and try again.'**
  String get hrStrapNone;

  /// No description provided for @setMoveHint.
  ///
  /// In en, this message translates to:
  /// **'Hold its number to move it'**
  String get setMoveHint;

  /// No description provided for @seeAllCount.
  ///
  /// In en, this message translates to:
  /// **'See all {n}'**
  String seeAllCount(int n);

  /// No description provided for @measureChart.
  ///
  /// In en, this message translates to:
  /// **'Chart'**
  String get measureChart;

  /// No description provided for @measureChartsOver.
  ///
  /// In en, this message translates to:
  /// **'Change over'**
  String get measureChartsOver;

  /// No description provided for @dotsFromWorkouts.
  ///
  /// In en, this message translates to:
  /// **'From your workouts'**
  String get dotsFromWorkouts;

  /// No description provided for @dotsUseLifts.
  ///
  /// In en, this message translates to:
  /// **'Use these lifts'**
  String get dotsUseLifts;

  /// No description provided for @weekOlder.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get weekOlder;

  /// No description provided for @weekNewer.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get weekNewer;

  /// No description provided for @ingredientNew.
  ///
  /// In en, this message translates to:
  /// **'Create ingredient'**
  String get ingredientNew;

  /// No description provided for @ingredientNewHint.
  ///
  /// In en, this message translates to:
  /// **'Type its name and numbers'**
  String get ingredientNewHint;

  /// No description provided for @ingredientSave.
  ///
  /// In en, this message translates to:
  /// **'Save to my foods too'**
  String get ingredientSave;

  /// No description provided for @ingredientSaveHint.
  ///
  /// In en, this message translates to:
  /// **'So you can use it again'**
  String get ingredientSaveHint;

  /// No description provided for @ingredientEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit ingredient'**
  String get ingredientEdit;

  /// No description provided for @addMonthWidget.
  ///
  /// In en, this message translates to:
  /// **'Add month widget'**
  String get addMonthWidget;

  /// No description provided for @widgetHintMonth.
  ///
  /// In en, this message translates to:
  /// **'The days you trained this month'**
  String get widgetHintMonth;

  /// No description provided for @addTodayMiniWidget.
  ///
  /// In en, this message translates to:
  /// **'Today, small (1×1)'**
  String get addTodayMiniWidget;

  /// No description provided for @widgetHintTodayMini.
  ///
  /// In en, this message translates to:
  /// **'Only the tick, in a single square.'**
  String get widgetHintTodayMini;

  /// No description provided for @warmupRest.
  ///
  /// In en, this message translates to:
  /// **'Warm-up rest'**
  String get warmupRest;

  /// No description provided for @warmupRestHint.
  ///
  /// In en, this message translates to:
  /// **'After each warm-up set'**
  String get warmupRestHint;

  /// No description provided for @setKindEdit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{set {sets}: {kind}} other{sets {sets}: {kind}}}'**
  String setKindEdit(int count, String sets, String kind);

  /// No description provided for @placesGear.
  ///
  /// In en, this message translates to:
  /// **'My places and their equipment'**
  String get placesGear;

  /// No description provided for @placesGearHint.
  ///
  /// In en, this message translates to:
  /// **'What your gym has, or what you have at home'**
  String get placesGearHint;

  /// No description provided for @hideSwap.
  ///
  /// In en, this message translates to:
  /// **'Don\'t suggest this exercise again'**
  String get hideSwap;

  /// No description provided for @hideSwapHint.
  ///
  /// In en, this message translates to:
  /// **'Get it back in Exercises › Archived'**
  String get hideSwapHint;

  /// No description provided for @equipBike.
  ///
  /// In en, this message translates to:
  /// **'Stationary bike'**
  String get equipBike;

  /// No description provided for @wattsTitle.
  ///
  /// In en, this message translates to:
  /// **'Average watts'**
  String get wattsTitle;

  /// No description provided for @wattsHint.
  ///
  /// In en, this message translates to:
  /// **'The number your bike shows when you finish'**
  String get wattsHint;

  /// No description provided for @wattsClear.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get wattsClear;

  /// No description provided for @wattsValue.
  ///
  /// In en, this message translates to:
  /// **'{n} W'**
  String wattsValue(int n);

  /// No description provided for @placeFixTitle.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{{n} exercise in your routines can\'t be done here} other{{n} exercises in your routines can\'t be done here}}'**
  String placeFixTitle(int n);

  /// No description provided for @placeFixSee.
  ///
  /// In en, this message translates to:
  /// **'See and swap'**
  String get placeFixSee;

  /// No description provided for @placeFixSheet.
  ///
  /// In en, this message translates to:
  /// **'Not possible here'**
  String get placeFixSheet;

  /// No description provided for @placeFixHint.
  ///
  /// In en, this message translates to:
  /// **'Swap only the ones you want. Nothing changes on its own.'**
  String get placeFixHint;

  /// No description provided for @placeFixNeeds.
  ///
  /// In en, this message translates to:
  /// **'Needs: {gear}'**
  String placeFixNeeds(String gear);

  /// No description provided for @placeFixSwap.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get placeFixSwap;

  /// No description provided for @placeFixOther.
  ///
  /// In en, this message translates to:
  /// **'Pick another'**
  String get placeFixOther;

  /// No description provided for @placeFixNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing similar with this equipment'**
  String get placeFixNone;

  /// No description provided for @placeFixDone.
  ///
  /// In en, this message translates to:
  /// **'Swapped in {routine}'**
  String placeFixDone(String routine);

  /// No description provided for @placeFixClear.
  ///
  /// In en, this message translates to:
  /// **'All set: every routine works here'**
  String get placeFixClear;

  /// No description provided for @placeFixInstead.
  ///
  /// In en, this message translates to:
  /// **'Instead of {name}'**
  String placeFixInstead(String name);

  /// No description provided for @planMuscles.
  ///
  /// In en, this message translates to:
  /// **'Muscles in your week'**
  String get planMuscles;

  /// No description provided for @planMusclesHint.
  ///
  /// In en, this message translates to:
  /// **'What you train if you do your whole weekly plan'**
  String get planMusclesHint;

  /// No description provided for @planMusclesHintRotation.
  ///
  /// In en, this message translates to:
  /// **'What you train in a normal week of your rotation'**
  String get planMusclesHintRotation;

  /// No description provided for @planMusclesMissing.
  ///
  /// In en, this message translates to:
  /// **'Short on {names}'**
  String planMusclesMissing(String names);

  /// No description provided for @planMusclesAnd.
  ///
  /// In en, this message translates to:
  /// **'{first} and {last}'**
  String planMusclesAnd(String first, String last);

  /// No description provided for @planMusclesMore.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{and {n} more muscle} other{and {n} more muscles}}'**
  String planMusclesMore(int n);

  /// No description provided for @planMusclesGood.
  ///
  /// In en, this message translates to:
  /// **'Your week covers every muscle'**
  String get planMusclesGood;

  /// No description provided for @planMusclesShort.
  ///
  /// In en, this message translates to:
  /// **'Falling short'**
  String get planMusclesShort;

  /// No description provided for @planMusclesFine.
  ///
  /// In en, this message translates to:
  /// **'Going well'**
  String get planMusclesFine;

  /// No description provided for @planMusclesNobody.
  ///
  /// In en, this message translates to:
  /// **'No routine in your plan trains it'**
  String get planMusclesNobody;

  /// No description provided for @planMusclesGoals.
  ///
  /// In en, this message translates to:
  /// **'Change my goals'**
  String get planMusclesGoals;

  /// No description provided for @routeWatch.
  ///
  /// In en, this message translates to:
  /// **'Bring the route from your watch'**
  String get routeWatch;

  /// No description provided for @routeWatchHint.
  ///
  /// In en, this message translates to:
  /// **'Android asks you first'**
  String get routeWatchHint;

  /// No description provided for @routeFromFile.
  ///
  /// In en, this message translates to:
  /// **'Or add it from a file'**
  String get routeFromFile;

  /// No description provided for @routeWatchNone.
  ///
  /// In en, this message translates to:
  /// **'The route was not added'**
  String get routeWatchNone;

  /// No description provided for @watchUnnamed.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, one{Your watch sent a workout without saying what it was} other{Your watch sent {n} workouts without saying what they were}}'**
  String watchUnnamed(int n);

  /// No description provided for @watchUnnamedRope.
  ///
  /// In en, this message translates to:
  /// **'It was jump rope'**
  String get watchUnnamedRope;

  /// No description provided for @watchUnnamedSkip.
  ///
  /// In en, this message translates to:
  /// **'Something else, leave it out'**
  String get watchUnnamedSkip;

  /// No description provided for @watchUnnamedHint.
  ///
  /// In en, this message translates to:
  /// **'I will remember it for next time'**
  String get watchUnnamedHint;

  /// No description provided for @watchUnnamedRow.
  ///
  /// In en, this message translates to:
  /// **'Unnamed workouts are jump rope'**
  String get watchUnnamedRow;

  /// No description provided for @watchUnnamedRowHint.
  ///
  /// In en, this message translates to:
  /// **'When your watch only says \"other workout\"'**
  String get watchUnnamedRowHint;

  /// No description provided for @addStepsWidget.
  ///
  /// In en, this message translates to:
  /// **'Add steps widget'**
  String get addStepsWidget;

  /// No description provided for @widgetHintSteps.
  ///
  /// In en, this message translates to:
  /// **'Footprints that light up as you walk. Make it bigger to see your week'**
  String get widgetHintSteps;

  /// No description provided for @stepsWidgetOff.
  ///
  /// In en, this message translates to:
  /// **'Tap to turn on'**
  String get stepsWidgetOff;

  /// No description provided for @widgetSessionDone.
  ///
  /// In en, this message translates to:
  /// **'Done for today'**
  String get widgetSessionDone;

  /// No description provided for @widgetSessionRest.
  ///
  /// In en, this message translates to:
  /// **'Time to recover'**
  String get widgetSessionRest;

  /// No description provided for @addSessionWidget.
  ///
  /// In en, this message translates to:
  /// **'Today\'s workout'**
  String get addSessionWidget;

  /// No description provided for @widgetHintSession.
  ///
  /// In en, this message translates to:
  /// **'What\'s on today and a button to start'**
  String get widgetHintSession;

  /// No description provided for @nutritionCalendarTitle.
  ///
  /// In en, this message translates to:
  /// **'Your calendar'**
  String get nutritionCalendarTitle;

  /// No description provided for @nutritionCalendarHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to see what you ate.'**
  String get nutritionCalendarHint;

  /// No description provided for @goalsInGrams.
  ///
  /// In en, this message translates to:
  /// **'Grams'**
  String get goalsInGrams;

  /// No description provided for @goalsInPercent.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get goalsInPercent;

  /// No description provided for @goalsPercentHint.
  ///
  /// In en, this message translates to:
  /// **'Split your calories: raise one and the other two drop to match. The grams follow.'**
  String get goalsPercentHint;

  /// No description provided for @pinByHand.
  ///
  /// In en, this message translates to:
  /// **'Add it by hand'**
  String get pinByHand;

  /// No description provided for @pinIos.
  ///
  /// In en, this message translates to:
  /// **'Touch and hold the Home Screen, tap Edit and look for GymMane in the widgets'**
  String get pinIos;

  /// No description provided for @notifSoundTones.
  ///
  /// In en, this message translates to:
  /// **'Tones'**
  String get notifSoundTones;

  /// No description provided for @notifSoundHintIos.
  ///
  /// In en, this message translates to:
  /// **'Pick a sound for each kind of reminder: a GymMane tone or your own audio. Long audio plays its first 29 seconds.'**
  String get notifSoundHintIos;

  /// No description provided for @nfcIosStep1.
  ///
  /// In en, this message translates to:
  /// **'Create an automation'**
  String get nfcIosStep1;

  /// No description provided for @nfcIosStep1Body.
  ///
  /// In en, this message translates to:
  /// **'In Shortcuts, open Automation, add a new one and choose NFC. Scan your sticker and give it a name.'**
  String get nfcIosStep1Body;

  /// No description provided for @nfcIosStep2.
  ///
  /// In en, this message translates to:
  /// **'Let it run by itself'**
  String get nfcIosStep2;

  /// No description provided for @nfcIosStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Choose “Run Immediately” so it does not ask every time.'**
  String get nfcIosStep2Body;

  /// No description provided for @nfcIosStep3.
  ///
  /// In en, this message translates to:
  /// **'Add the GymMane action'**
  String get nfcIosStep3;

  /// No description provided for @nfcIosStep3Body.
  ///
  /// In en, this message translates to:
  /// **'Look for GymMane and choose “Today\'s workout” or “Gym pass”.'**
  String get nfcIosStep3Body;

  /// No description provided for @nfcIosOpen.
  ///
  /// In en, this message translates to:
  /// **'Open Shortcuts'**
  String get nfcIosOpen;

  /// No description provided for @nfcIosTip.
  ///
  /// In en, this message translates to:
  /// **'Any NFC sticker works and you do not need to write it. You need an iPhone XS, XR or later.'**
  String get nfcIosTip;

  /// No description provided for @periodForecastTitle.
  ///
  /// In en, this message translates to:
  /// **'Future period estimates'**
  String get periodForecastTitle;

  /// No description provided for @periodForecastSwitch.
  ///
  /// In en, this message translates to:
  /// **'Show estimated periods'**
  String get periodForecastSwitch;

  /// No description provided for @periodForecastHint.
  ///
  /// In en, this message translates to:
  /// **'Based on your logged dates. With limited history, GymMane assumes a 28-day cycle and a 5-day period. Estimates aren\'t medical or contraceptive guidance.'**
  String get periodForecastHint;

  /// No description provided for @periodForecastNoHistory.
  ///
  /// In en, this message translates to:
  /// **'Log a period start to see an estimated future window.'**
  String get periodForecastNoHistory;

  /// No description provided for @periodForecastNextWindow.
  ///
  /// In en, this message translates to:
  /// **'Next estimated period: {start} – {end}'**
  String periodForecastNextWindow(String start, String end);

  /// No description provided for @periodTodayLogged.
  ///
  /// In en, this message translates to:
  /// **'Period logged today'**
  String get periodTodayLogged;

  /// No description provided for @periodTodayEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated period window'**
  String get periodTodayEstimated;

  /// No description provided for @periodForecastCaveat.
  ///
  /// In en, this message translates to:
  /// **'An estimate, not medical or contraceptive guidance.'**
  String get periodForecastCaveat;

  /// No description provided for @periodAdviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Home training note'**
  String get periodAdviceTitle;

  /// No description provided for @periodAdviceSwitch.
  ///
  /// In en, this message translates to:
  /// **'Show period-day training advice'**
  String get periodAdviceSwitch;

  /// No description provided for @periodAdviceHint.
  ///
  /// In en, this message translates to:
  /// **'A gentle reminder to listen to your body and take it easier if you need to.'**
  String get periodAdviceHint;

  /// No description provided for @periodTodayAdvice.
  ///
  /// In en, this message translates to:
  /// **'You\'re on your period. Listen to your body and take it easier if you need to.'**
  String get periodTodayAdvice;

  /// No description provided for @periodTodayEstimatedAdvice.
  ///
  /// In en, this message translates to:
  /// **'Your period may be starting. Listen to your body and take it easier if you need to.'**
  String get periodTodayEstimatedAdvice;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fa',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'nl',
    'pl',
    'pt',
    'ru',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
