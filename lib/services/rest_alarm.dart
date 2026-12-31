import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../l10n/l10n.dart';
import '../models/recovery.dart';
import 'headphones.dart';
import 'notif_sound.dart';
import 'supplement_reminder.dart';
import 'host.dart';

class RestAlarm {
  RestAlarm._();
  static final RestAlarm instance = RestAlarm._();

  static const _id = 1001;
  static const _haptics = MethodChannel('gymmane/haptics');
  static final _pattern = Int64List.fromList([0, 350, 180, 350, 180, 600]);

  String style = 'loud';

  AndroidNotificationDetails get _android =>
      _alarmDetails('rest_timer', t.notifRestChannel, t.notifRestChannelWhy);

  AndroidNotificationDetails _recoveryAndroid(int? timeoutAfter) => _alarmDetails(
    'recovery_timer',
    t.notifRecoveryChannel,
    t.notifRecoveryChannelWhy,
    timeoutAfter: timeoutAfter,
  );

  static const _androidSound = RawResourceAndroidNotificationSound('rest_over');
  static const _legacyChannels = ['rest_timer', 'rest_timer_quiet', 'recovery_timer', 'recovery_timer_quiet'];

  AndroidNotificationDetails _alarmDetails(String channel, String name, String why, {int? timeoutAfter}) =>
      switch (style) {
        'quiet' => AndroidNotificationDetails(
          '${channel}_quiet_v2',
          name,
          channelDescription: why,
          importance: Importance.max,
          priority: Priority.high,
          category: AndroidNotificationCategory.reminder,
          playSound: true,
          sound: _androidSound,
          enableVibration: true,
          vibrationPattern: _pattern,
          audioAttributesUsage: AudioAttributesUsage.notification,
          visibility: NotificationVisibility.public,
          timeoutAfter: timeoutAfter,
        ),
        'vibrate' => AndroidNotificationDetails(
          '${channel}_vibrate',
          name,
          channelDescription: why,
          importance: Importance.max,
          priority: Priority.high,
          category: AndroidNotificationCategory.reminder,
          playSound: false,
          enableVibration: true,
          vibrationPattern: _pattern,
          visibility: NotificationVisibility.public,
          timeoutAfter: timeoutAfter,
        ),
        _ => AndroidNotificationDetails(
          '${channel}_v2',
          name,
          channelDescription: why,
          importance: Importance.max,
          priority: Priority.high,
          category: AndroidNotificationCategory.alarm,
          playSound: true,
          sound: _androidSound,
          enableVibration: true,
          audioAttributesUsage: AudioAttributesUsage.alarm,
          fullScreenIntent: true,
          visibility: NotificationVisibility.public,
          timeoutAfter: timeoutAfter,
        ),
      };

  AndroidNotificationDetails get _androidAlert => AndroidNotificationDetails(
    'rest_timer_alert',
    t.notifAlertChannel,
    channelDescription: t.notifAlertChannelWhy,
    importance: Importance.max,
    priority: Priority.high,
    category: AndroidNotificationCategory.alarm,
    playSound: false,
    enableVibration: false,
    visibility: NotificationVisibility.public,
  );

  DarwinNotificationDetails get _darwin => DarwinNotificationDetails(
    presentAlert: true,
    presentBanner: true,
    presentList: true,
    presentSound: style != 'vibrate',
    sound: style == 'vibrate' ? null : _customSound ?? 'rest_over.wav',
    interruptionLevel: InterruptionLevel.timeSensitive,
  );

  DarwinNotificationDetails get _darwinAlert => const DarwinNotificationDetails(
    presentAlert: true,
    presentBanner: true,
    presentList: true,
    presentSound: false,
  );

  final _plugin = FlutterLocalNotificationsPlugin();

  AudioPlayer? _player;
  AudioPlayer? _warm;
  bool _phones = false;
  String? _customSoundPath;
  String? _customSound;

  String? get customSoundPath => _customSoundPath;

  set customSoundPath(String? path) {
    _customSoundPath = path;
    _customSound = null;
    if (path == null || path.isEmpty) return;
    NotifSound.alarm(path).then((name) {
      if (_customSoundPath == path) _customSound = name;
    });
  }

  Source get _source {
    final p = customSoundPath;
    if (p != null && p.isNotEmpty) return DeviceFileSource(p);
    return AssetSource('audio/rest_over.wav');
  }

  bool _ready = false;
  bool _permissionAsked = false;
  int _generation = 0;

  Future<void> init() async {
    if (_ready) return;

    try {
      tzdata.initializeTimeZones();
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@drawable/ic_stat_gymmane'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestSoundPermission: false,
            requestBadgePermission: false,
          ),
        ),
        onDidReceiveNotificationResponse: (r) => SupplementReminder.instance.tapped(r.payload),
        onDidReceiveBackgroundNotificationResponse: supplementActionInBackground,
      );
      _ready = true;
      if (onAndroid) {
        for (final id in _legacyChannels) {
          try {
            await _androidPlugin?.deleteNotificationChannel(channelId: id);
          } catch (_) {}
        }
      }
    } catch (e) {
      debugPrint('RestAlarm (notificaciones) no disponible: $e');
    }
    try {
      final player = AudioPlayer();
      await player.setReleaseMode(ReleaseMode.stop);
      await player.setPlayerMode(PlayerMode.mediaPlayer);
      _player = player;
      final warm = AudioPlayer();
      await warm.setReleaseMode(ReleaseMode.stop);
      await warm.setPlayerMode(PlayerMode.mediaPlayer);
      _warm = warm;
      await _applyAudioContext();
    } catch (e) {
      debugPrint('RestAlarm (audio) no disponible: $e');
    }
  }

  String? _contextFor;

  Future<void> _applyAudioContext() async {
    final player = _player;
    if (player == null) return;
    final phones = await Headphones.connected();
    _phones = phones;
    final key = '$style/$phones';
    if (_contextFor == key) return;
    final loud = style == 'loud';
    try {
      final context = AudioContext(
        android: AudioContextAndroid(
          isSpeakerphoneOn: false,
          stayAwake: true,
          contentType: AndroidContentType.sonification,
          usageType: phones
              ? AndroidUsageType.media
              : loud
              ? AndroidUsageType.alarm
              : AndroidUsageType.notification,
          audioFocus: AndroidAudioFocus.gainTransientMayDuck,
        ),
        iOS: AudioContextIOS(
          category: loud ? AVAudioSessionCategory.playback : AVAudioSessionCategory.ambient,
          options: const {},
        ),
      );
      await player.setAudioContext(context);
      await _warm?.setAudioContext(context);
      _contextFor = key;
    } catch (e) {
      debugPrint('RestAlarm (contexto de audio): $e');
    }
  }

  Future<void> _buzz() async {
    try {
      await _haptics.invokeMethod<void>('buzz');
    } catch (_) {
      try {
        HapticFeedback.heavyImpact();
      } catch (_) {}
    }
  }

  AndroidFlutterLocalNotificationsPlugin? get _androidPlugin =>
      _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  IOSFlutterLocalNotificationsPlugin? get _iosPlugin =>
      _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();

  Future<bool> notificationsAllowed() async {
    if (!_ready) return true;
    try {
      if (onIOS) {
        final options = await _iosPlugin?.checkPermissions();
        return options?.isEnabled ?? true;
      }
      return await _androidPlugin?.areNotificationsEnabled() ?? true;
    } catch (_) {
      return true;
    }
  }

  Future<bool> requestPermission() async {
    if (!_ready) return true;
    try {
      if (onIOS) {
        return await _iosPlugin?.requestPermissions(alert: true, sound: true) ?? true;
      }
      final granted = await _androidPlugin?.requestNotificationsPermission() ?? true;
      await _androidPlugin?.requestExactAlarmsPermission();
      return granted;
    } catch (e) {
      debugPrint('No se pudo pedir permiso de notificaciones: $e');
      return false;
    }
  }

  Future<void> ensurePermission() async {
    if (!_ready || _permissionAsked) return;
    _permissionAsked = true;
    await requestPermission();
  }

  Future<void> fireNow() async {
    final visible = WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
    final custom = customSoundPath?.isNotEmpty ?? false;
    if (_ready && !visible && !custom && onAndroid) {
      _generation++;
      return;
    }
    await cancel();

    if (_ready && !visible) {
      try {
        await _plugin.show(
          id: _id,
          title: t.restOverTitle,
          body: t.restOverBody,
          notificationDetails: NotificationDetails(android: _androidAlert, iOS: _darwinAlert),
        );
      } catch (e) {
        debugPrint('No se pudo mostrar el aviso: $e');
      }
    }
    if (style == 'loud') {
      try {
        HapticFeedback.heavyImpact();
      } catch (_) {}
    } else {
      await _buzz();
    }
    if (style == 'vibrate') return;
    final player = _player;
    if (player == null) return;
    try {
      await _sound(player);
    } catch (e) {
      debugPrint('No se pudo reproducir el aviso: $e');
    }
  }

  Future<void> preview() async {
    final player = _player;
    if (player == null) return;
    try {
      await _sound(player);
    } catch (e) {
      debugPrint('No se pudo reproducir la vista previa: $e');
    }
  }

  Future<void> _sound(AudioPlayer player) async {
    await _applyAudioContext();
    await player.stop();
    final warm = _warm;
    if (_phones && warm != null) {
      try {
        await warm.stop();
        await warm.play(AssetSource('audio/silence.wav'), volume: 1.0);
        await Future<void>.delayed(const Duration(milliseconds: 450));
      } catch (_) {}
    }
    await player.play(_source, volume: 1.0);
  }

  Future<Duration?> probeDuration(String path) async {
    AudioPlayer? probe;
    try {
      probe = AudioPlayer();
      await probe.setReleaseMode(ReleaseMode.stop);
      await probe.setSource(DeviceFileSource(path));

      for (var i = 0; i < 10; i++) {
        final d = await probe.getDuration();
        if (d != null && d > Duration.zero) return d;
        await Future<void>.delayed(const Duration(milliseconds: 120));
      }
      return null;
    } catch (e) {
      debugPrint('No se pudo leer la duración del audio: $e');
      return null;
    } finally {
      try {
        await probe?.release();
        await probe?.dispose();
      } catch (_) {}
    }
  }

  Future<void> stopSound() async {
    try {
      await _player?.stop();
    } catch (_) {}
  }

  Future<void> schedule(Duration after) async {
    if (!_ready) return;
    final mine = ++_generation;

    await ensurePermission();
    if (mine != _generation) return;
    await _clear();
    if (mine != _generation) return;
    try {
      await _plugin.zonedSchedule(
        id: _id,
        title: t.restOverTitle,
        body: t.restOverBody,
        scheduledDate: tz.TZDateTime.now(tz.local).add(after),
        notificationDetails: NotificationDetails(android: _android, iOS: _darwin),
        androidScheduleMode: AndroidScheduleMode.alarmClock,
      );
    } catch (e) {
      debugPrint('No se pudo programar el aviso: $e');
    }
  }

  Future<void> cancel() async {
    _generation++;
    await _clear();
  }

  Future<void> _clear() async {
    if (!_ready) return;
    try {
      await _plugin.cancel(id: _id);
    } catch (_) {}
  }

  static const _recoveryId = 1201;
  static const _recoverySlots = 40;
  int _recoveryGeneration = 0;

  Future<void> scheduleRecovery(RecoverySession session) async {
    if (!_ready) return;
    final mine = ++_recoveryGeneration;
    await ensurePermission();
    if (mine != _recoveryGeneration) return;
    await _clearRecovery();
    if (mine != _recoveryGeneration) return;
    final plan = session.clock.plan;
    for (final end in session.clock.endsAt(DateTime.now())) {
      if (mine != _recoveryGeneration) return;
      if (end.index >= _recoverySlots) continue;
      final last = end.index == plan.length - 1;
      try {
        await _plugin.zonedSchedule(
          id: _recoveryId + end.index,
          title: recoveryKindName(session.kind),
          body: !last
              ? t.notifRecoveryPhaseNow(
                  recoveryPhaseName(plan[end.index].$1),
                  recoveryPhaseName(plan[end.index + 1].$1),
                )
              : session.kind == 'cold'
              ? t.notifRecoveryGoal
              : t.breathDone,
          scheduledDate: tz.TZDateTime.from(end.at, tz.local),
          notificationDetails: NotificationDetails(
            android: _recoveryAndroid(last ? null : plan[end.index + 1].$2 * 1000),
            iOS: _darwin,
          ),
          androidScheduleMode: AndroidScheduleMode.alarmClock,
        );
      } catch (e) {
        debugPrint('No se pudo programar el aviso de recuperación: $e');
      }
    }
  }

  Future<void> cancelRecovery() async {
    _recoveryGeneration++;
    await _clearRecovery();
  }

  Future<void> cancelRecoveryPhase(int index) async {
    if (!_ready || index >= _recoverySlots) return;
    try {
      await _plugin.cancel(id: _recoveryId + index);
    } catch (_) {}
  }

  Future<void> _clearRecovery() async {
    if (!_ready) return;
    try {
      final ids = {
        for (final p in await _plugin.pendingNotificationRequests()) p.id,
        for (final a in await _plugin.getActiveNotifications()) a.id,
      };
      for (final id in ids) {
        if (id == null || id < _recoveryId || id >= _recoveryId + _recoverySlots) continue;
        await _plugin.cancel(id: id);
      }
    } catch (_) {}
  }
}
