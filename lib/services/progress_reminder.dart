import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../l10n/l10n.dart';
import '../models/recovery.dart';
import '../widgets/ui_kit.dart';
import 'notif_sound.dart';
import 'train_reminder.dart';

class ProgressReminder {
  ProgressReminder._();
  static final ProgressReminder instance = ProgressReminder._();

  static const _id = 1002;
  static const _measureId = 1003;

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;

  AndroidNotificationDetails get _android => AndroidNotificationDetails(
        NotifSound.channelOf('progress_photo', SoundGroup.other),
        t.notifPhotoChannel,
        channelDescription: t.notifPhotoChannelWhy,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        playSound: NotifSound.plays(SoundGroup.other),
        sound: NotifSound.soundOf(SoundGroup.other),
      );

  DarwinNotificationDetails get _darwin => const DarwinNotificationDetails(
        presentAlert: true,
        presentBanner: true,
        presentList: true,
        presentSound: true,
      );

  Future<void> scheduleFor(DateTime day, int intervalDays) async {
    if (!enabled) return;
    await cancel();
    if (intervalDays <= 0) return;

    try {
      final when = atLocal(DateTime(day.year, day.month, day.day, 10));
      if (!when.isAfter(tz.TZDateTime.now(tz.local))) return;
      await _plugin.zonedSchedule(
        id: _id,
        title: t.notifPhotoTitle,
        body: t.notifPhotoBody(intervalDays),
        scheduledDate: when,
        notificationDetails: NotificationDetails(android: _android, iOS: _darwin),
        androidScheduleMode: await reminderMode(_plugin),
      );
    } catch (e) {
      debugPrint('No se pudo programar el recordatorio de fotos: $e');
    }
  }

  Future<void> scheduleMeasure(DateTime day, int intervalDays) async {
    if (!enabled) return;
    await cancelMeasure();
    if (intervalDays <= 0) return;
    try {
      final when = atLocal(DateTime(day.year, day.month, day.day, 10, 30));
      if (!when.isAfter(tz.TZDateTime.now(tz.local))) return;
      await _plugin.zonedSchedule(
        id: _measureId,
        title: t.notifMeasureTitle,
        body: t.notifMeasureBody(intervalDays),
        scheduledDate: when,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            NotifSound.channelOf('measures', SoundGroup.other),
            t.notifMeasureChannel,
            channelDescription: t.notifMeasureChannelWhy,
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
            playSound: NotifSound.plays(SoundGroup.other),
            sound: NotifSound.soundOf(SoundGroup.other),
          ),
          iOS: _darwin,
        ),
        androidScheduleMode: await reminderMode(_plugin),
      );
    } catch (e) {
      debugPrint('No se pudo programar el recordatorio de medidas: $e');
    }
  }

  static const _fastId = 1004;
  static const _fastDoneId = 1005;

  AndroidNotificationDetails _liveAndroid(String channel, String name, String why,
          {DateTime? when, bool countDown = false}) =>
      AndroidNotificationDetails(
        channel,
        name,
        channelDescription: why,
        importance: Importance.low,
        priority: Priority.low,
        playSound: false,
        enableVibration: false,
        ongoing: true,
        autoCancel: false,
        onlyAlertOnce: true,
        showWhen: when != null,
        when: when?.millisecondsSinceEpoch,
        usesChronometer: when != null,
        chronometerCountDown: countDown,
        category: AndroidNotificationCategory.stopwatch,
      );

  AndroidNotificationDetails get _fastDoneAndroid => AndroidNotificationDetails(
        NotifSound.channelOf('fasting', SoundGroup.food),
        t.notifFastChannel,
        channelDescription: t.notifFastChannelWhy,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        playSound: NotifSound.plays(SoundGroup.food),
        sound: NotifSound.soundOf(SoundGroup.food),
        showWhen: false,
        category: AndroidNotificationCategory.reminder,
      );

  Future<void> showFast(DateTime start, DateTime end) async {
    if (!enabled) return;
    await cancelFast();
    try {
      if (end.isAfter(DateTime.now())) {
        await _plugin.show(
          id: _fastId,
          title: t.notifFastLiveTitle,
          body: t.notifFastLiveBody(t.clockTime(end)),
          notificationDetails: NotificationDetails(
              android: _liveAndroid('fasting_live', t.notifFastLiveChannel, t.notifFastLiveChannelWhy,
                  when: end, countDown: true)),
        );
        await _plugin.zonedSchedule(
          id: _fastDoneId,
          title: t.notifFastDoneTitle,
          body: t.notifFastDoneBody(end.difference(start).inHours),
          scheduledDate: tz.TZDateTime.from(end, tz.local),
          notificationDetails: NotificationDetails(android: _fastDoneAndroid, iOS: _darwin),
          androidScheduleMode: await reminderMode(_plugin),
        );
      }
    } catch (e) {
      debugPrint('No se pudo programar el aviso del ayuno: $e');
    }
  }

  static const _recoveryId = 1200;

  Future<void> showRecovery(RecoverySession session) async {
    if (!enabled) return;
    final clock = session.clock;
    final end = clock.end;
    final body = end == null
        ? titleCase(t.paused)
        : clock.openEnd
            ? t.notifRecoveryGoalAt(t.clockTime(end))
            : t.fastEndsAt(t.clockTime(end));
    try {
      await _plugin.show(
        id: _recoveryId,
        title: recoveryKindName(session.kind),
        body: body,
        notificationDetails: NotificationDetails(
            android: _liveAndroid('recovery_live', t.notifRecoveryLiveChannel, t.notifRecoveryLiveChannelWhy,
                when: clock.countFrom)),
      );
    } catch (e) {
      debugPrint('No se pudo mostrar el aviso de recuperación: $e');
    }
  }

  Future<void> cancelRecovery() async {
    if (!enabled) return;
    try {
      await _plugin.cancel(id: _recoveryId);
    } catch (_) {}
  }

  Future<void> cancelFast() async {
    if (!enabled) return;
    try {
      await _plugin.cancel(id: _fastId);
      await _plugin.cancel(id: _fastDoneId);
    } catch (_) {}
  }

  Future<void> cancelMeasure() async {
    if (!enabled) return;
    try {
      await _plugin.cancel(id: _measureId);
    } catch (_) {}
  }

  Future<void> cancel() async {
    if (!enabled) return;
    try {
      await _plugin.cancel(id: _id);
    } catch (_) {}
  }
}
