import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../l10n/l10n.dart';
import 'notif_sound.dart';
import 'period_product_reminder_plan.dart';
import 'train_reminder.dart';

class TrackingReminder {
  TrackingReminder._();
  static final TrackingReminder instance = TrackingReminder._();

  static const _periodId = 1121;
  static const _periodProductPreDueId = 1122;
  static const _periodProductOverdueId = 1123;

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;

  Future<void> cancelPeriod() async {
    try {
      await _plugin.cancel(id: _periodId);
    } catch (_) {}
  }

  Future<void> schedulePeriod(DateTime at) => _schedule(
    id: _periodId,
    at: at,
    title: 'Period log',
    body: 'Review or update your cycle log if anything changed.',
    channel: 'period_reminder',
  );

  Future<void> cancelPeriodProduct() async {
    try {
      await _plugin.cancel(id: _periodProductPreDueId);
    } catch (_) {}
    try {
      await _plugin.cancel(id: _periodProductOverdueId);
    } catch (_) {}
  }

  Future<void> schedulePeriodProduct({required DateTime dueAt, required int leadMinutes}) async {
    await cancelPeriodProduct();
    final plan = PeriodProductReminderPlan.calculate(
      dueAt: dueAt,
      now: DateTime.now(),
      leadMinutes: leadMinutes,
    );
    final preDueAt = plan.preDueAt;
    if (preDueAt != null) {
      await _schedule(
        id: _periodProductPreDueId,
        at: preDueAt,
        title: t.periodProductReminderTitle,
        body: t.periodProductReminderBody,
        channel: 'period_product_reminder',
      );
    }
    final overdueAt = plan.overdueAt;
    if (overdueAt != null) {
      await _schedule(
        id: _periodProductOverdueId,
        at: overdueAt,
        title: t.periodProductOverdueTitle,
        body: t.periodProductOverdueBody,
        channel: 'period_product_reminder',
      );
    }
  }

  Future<void> _schedule({
    required int id,
    required DateTime at,
    required String title,
    required String body,
    required String channel,
  }) async {
    if (!enabled || !at.isAfter(DateTime.now())) return;
    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: atLocal(at),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            NotifSound.channelOf(channel, SoundGroup.other),
            'Tracking reminders',
            channelDescription: 'Optional reminders for tracking logs.',
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
            playSound: NotifSound.plays(SoundGroup.other),
            sound: NotifSound.soundOf(SoundGroup.other),
          ),
          iOS: const DarwinNotificationDetails(presentAlert: true, presentBanner: true, presentList: true),
        ),
        androidScheduleMode: await reminderMode(_plugin),
      );
    } catch (e) {
      debugPrint('Could not schedule tracking reminder: $e');
    }
  }
}
