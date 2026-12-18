import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/gymmane_app.dart';
import 'services/alarm_store.dart';
import 'services/auto_backup.dart';
import 'services/device_kind.dart';
import 'services/home_widget_bridge.dart';
import 'services/nutrition_widgets.dart';
import 'services/live_recovery.dart';
import 'services/librepods_hrm.dart';
import 'services/live_workout.dart';
import 'services/local_store.dart';
import 'services/media_store.dart';
import 'services/motion.dart';
import 'services/app_icon.dart';
import 'services/nfc_tags.dart';
import 'services/peer_link.dart';
import 'services/graphics_mode.dart';
import 'services/heart_rate.dart';
import 'services/rest_alarm.dart';
import 'services/screen_awake.dart';
import 'state/fit_state.dart';
import 'services/quick_tiles.dart';
import 'services/watch_phone.dart';
import 'wear/wear_app.dart';
import 'wear/wear_surfaces.dart';
import 'wear/wear_sync.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarDividerColor: Colors.transparent,
    systemNavigationBarContrastEnforced: false,
    systemStatusBarContrastEnforced: false,
  ));

  final watchCheck = DeviceKind.isWatch();
  await Future.wait([
    initializeDateFormatting(),
    Store.instance.init(),
    MediaStore.init(),
    AlarmStore.init(),
    RestAlarm.instance.init(),
  ]);
  GraphicsMode.load();
  AppIcon.load();
  fit.loadFromStore();
  NfcTags.load();
  fit.syncPhotoReminder();
  fit.syncMeasureReminder();
  fit.syncTrainReminder();
  fit.syncRecoveryNotice();

  final watch = await watchCheck;
  _onWatch = watch;
  fit.addListener(_sessionSideEffects);
  _sessionSideEffects();
  unawaited(PeerLink.instance.init(watch: watch));

  if (watch) {
    WearSurfaces.watch();
    unawaited(WearSync.instance.init());
    runApp(const WearApp());
    GraphicsMode.watchFirstFrame();
    return;
  }

  fit.onWidgetsShouldUpdate = HomeWidgetBridge.update;
  NutritionWidgets.watch(HomeWidgetBridge.update);
  AutoBackup.instance.init();
  unawaited(WatchPhone.init());
  unawaited(QuickTiles.init());
  unawaited(HeartStrap.init());
  LibrePodsHrm.init();
  runApp(const GymManeApp());

  GraphicsMode.watchFirstFrame();
  WidgetsBinding.instance.addPostFrameCallback((_) => Timer(const Duration(seconds: 4), HomeWidgetBridge.update));
}

bool _onWatch = false;

void _sessionSideEffects() {
  if (!_onWatch) {
    LiveWorkout.sync();
    LiveRecovery.sync();
    unawaited(LibrePodsHrm.sync(fit.librePodsHrm && fit.isWorkoutRunning));
  }
  final live = fit.trackingWorkout;
  ScreenAwake.keepOn(fit.screenStaysOn);
  if (_onWatch) {
    ScreenAwake.ongoing(live ? (fit.session!.name ?? 'GymMane') : null);
    _syncHeart();
  } else {
    _syncStrap();
    _syncPeerHeart();
  }
  _syncMotion();
}

void _syncHeart() {
  final heart = HeartRate.instance;
  final s = fit.session;
  heart.sync(
    owner: s?.liveKey,
    live: s != null && !s.complete && s.manual == false,
    allowed: fit.wearHeart,
    onDenied: () => fit.setWearHeart(false),
  );
  final live = s != null && !s.complete && s.manual == false;
  if (live) unawaited(heart.activity(fit.heartActivity));
  final summary = heart.summary;
  if (summary != null && s != null && s.complete) fit.fileHeart(summary);
}

/// Counts the workout steps and files them when the workout is complete.
void _syncMotion() {
  final motion = Motion.instance;
  final s = fit.session;
  unawaited(motion.sync(
    owner: s?.liveKey,
    lid: s?.liveId,
    live: s != null && !s.complete && s.manual == false,
    allowed: true,
  ));
  final steps = fit.workoutSteps;
  if (s != null && s.complete && steps != null && steps > 0 && (motion.ownedBy(s.liveKey) || Motion.peer.ownedBy(s.liveKey))) {
    fit.fileSteps(steps);
  }
}

void _syncPeerHeart() {
  final s = fit.session;
  final summary = HeartRate.peer.summary;
  if (summary != null && s != null && s.complete && HeartRate.peer.ownedBy(s.liveKey)) fit.fileHeart(summary);
}

void _syncStrap() {
  final heart = HeartRate.strap;
  final s = fit.session;
  heart.sync(
    owner: s?.liveKey,
    live: s != null && !s.complete && s.manual == false,
    allowed: fit.strapId.isNotEmpty,
    args: fit.strapId,
  );
  final summary = heart.summary;
  if (summary != null && s != null && s.complete) fit.fileHeart(summary);
}
