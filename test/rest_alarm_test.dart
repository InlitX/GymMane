import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/recovery.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/services/rest_alarm.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('dexterous.com/flutter/local_notifications');
  late List<MethodCall> calls;
  late bool platformSaysEnabled;
  late List<Map<String, Object?>> pending;
  late List<Map<String, Object?>> active;

  setUp(() {
    calls = [];
    platformSaysEnabled = true;
    pending = [];
    active = [];
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      calls.add(call);
      switch (call.method) {
        case 'areNotificationsEnabled':
          return platformSaysEnabled;
        case 'requestNotificationsPermission':
          return platformSaysEnabled;
        case 'initialize':
          return true;
        case 'pendingNotificationRequests':
          return pending;
        case 'getActiveNotifications':
          return active;
        default:
          return null;
      }
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  List<String> methods() => calls.map((c) => c.method).toList();

  Map<String, dynamic> scheduleArgs() =>
      (calls.firstWhere((c) => c.method == 'zonedSchedule').arguments as Map).cast<String, dynamic>();

  Future<void> ready() async {
    await RestAlarm.instance.init();
    calls.clear();
  }

  test('init reaches the platform', () async {
    await RestAlarm.instance.init();
    expect(methods(), contains('initialize'));
  });

  test('scheduling actually reaches the platform', () async {
    await ready();
    await RestAlarm.instance.schedule(const Duration(seconds: 90));
    expect(methods(), contains('zonedSchedule'), reason: 'si esto falta, para Android el aviso no existe');
  });

  test('it schedules even when the platform claims notifications are off', () async {
    await ready();
    platformSaysEnabled = false;
    await RestAlarm.instance.schedule(const Duration(seconds: 90));
    expect(methods(), contains('zonedSchedule'), reason: 'no nos negamos la alarma a nosotros mismos');
  });

  test('the permission is asked once, not on every set', () async {
    await ready();
    await RestAlarm.instance.schedule(const Duration(seconds: 90));
    await RestAlarm.instance.schedule(const Duration(seconds: 90));
    await RestAlarm.instance.schedule(const Duration(seconds: 90));
    expect(methods().where((m) => m == 'requestNotificationsPermission').length, lessThanOrEqualTo(1));
  });

  test('it uses alarmClock — the mode Doze and MIUI cannot defer', () async {
    await ready();
    await RestAlarm.instance.schedule(const Duration(seconds: 90));
    final specifics = (scheduleArgs()['platformSpecifics'] as Map).cast<String, dynamic>();
    expect(specifics['scheduleMode'], 'alarmClock');
  });

  test('the alarm lands in the future, in real time', () async {
    await ready();
    final before = DateTime.now();
    await RestAlarm.instance.schedule(const Duration(seconds: 90));

    final when = DateTime.parse(scheduleArgs()['scheduledDateTimeISO8601'] as String);
    final delta = when.difference(before).inSeconds;
    expect(delta, closeTo(90, 5), reason: 'un instante mal calculado = no suena');
  });

  test('the notification is an alarm, so it is loud', () async {
    await ready();
    await RestAlarm.instance.schedule(const Duration(seconds: 90));
    final specifics = (scheduleArgs()['platformSpecifics'] as Map).cast<String, dynamic>();
    expect(specifics['importance'], Importance.max.value);
    expect(specifics['playSound'], true);
    expect(specifics['sound'], 'rest_over');
    expect(specifics['soundSource'], 0, reason: 'AndroidNotificationSoundSource.rawResource');
    expect(specifics['fullScreenIntent'], true);
    expect(specifics['channelId'], 'rest_timer_v2');
  });

  test('quiet uses the bundled sound on its own channel and vibrate has no sound', () async {
    await ready();
    RestAlarm.instance.style = 'quiet';
    try {
      await RestAlarm.instance.schedule(const Duration(seconds: 90));
      final quiet = (scheduleArgs()['platformSpecifics'] as Map).cast<String, dynamic>();
      expect(quiet['channelId'], 'rest_timer_quiet_v2');
      expect(quiet['playSound'], true);
      expect(quiet['sound'], 'rest_over');
      expect(quiet['soundSource'], 0, reason: 'AndroidNotificationSoundSource.rawResource');

      calls.clear();
      RestAlarm.instance.style = 'vibrate';
      await RestAlarm.instance.schedule(const Duration(seconds: 90));
      final vibrate = (scheduleArgs()['platformSpecifics'] as Map).cast<String, dynamic>();
      expect(vibrate['channelId'], 'rest_timer_vibrate');
      expect(vibrate['playSound'], false);
      expect(vibrate['sound'], isNull);
    } finally {
      RestAlarm.instance.style = 'loud';
    }
  });

  test('cancel reaches the platform', () async {
    await ready();
    await RestAlarm.instance.cancel();
    expect(methods(), contains('cancel'));
  });

  test('skipping the rest wins the race against a pending schedule', () async {
    await ready();
    final pending = RestAlarm.instance.schedule(const Duration(seconds: 90));
    await RestAlarm.instance.cancel();
    await pending;

    final scheduledAfterCancel = calls
        .skipWhile((c) => c.method != 'cancel')
        .any((c) => c.method == 'zonedSchedule');
    expect(scheduledAfterCancel, false);
  });

  group('#565 avisos de sauna y baño de hielo', () {
    List<Map<String, dynamic>> args(String method) => [
      for (final c in calls.where((c) => c.method == method)) (c.arguments as Map).cast<String, dynamic>(),
    ];

    Map<String, dynamic> android(Map<String, dynamic> a) =>
        (a['platformSpecifics'] as Map).cast<String, dynamic>();

    RecoverySession saunaAgo(int sec) => RecoverySession(
      kind: 'sauna',
      clock: PhaseClock(
        plan: recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2),
        startedAt: DateTime.now().subtract(Duration(seconds: sec)),
      ),
    );

    setUp(() => setAppLanguage('es'));

    test('programa un aviso por cada final de fase que queda, como alarma', () async {
      await ready();
      final before = DateTime.now();
      await RestAlarm.instance.scheduleRecovery(saunaAgo(650));
      final alerts = args('zonedSchedule');
      expect(alerts.map((a) => a['id']), [1202, 1203]);
      expect(alerts.map((a) => android(a)['channelId']).toSet(), {'recovery_timer_v2'});
      expect(alerts.map((a) => android(a)['sound']).toSet(), {'rest_over'});
      expect(alerts.map((a) => android(a)['scheduleMode']).toSet(), {'alarmClock'});
      final first = DateTime.parse(alerts.first['scheduledDateTimeISO8601'] as String);
      expect(first.difference(before).inSeconds, closeTo(70, 3));
      expect(alerts.last['body'], t.breathDone);
    });

    test('el aviso dice la fase que empieza y se quita solo cuando esta acaba', () async {
      await ready();
      await RestAlarm.instance.scheduleRecovery(saunaAgo(650));
      final alerts = args('zonedSchedule');
      expect(alerts.first['body'], t.notifRecoveryPhaseNow(t.recoveryRest, t.recoveryHeat));
      expect(android(alerts.first)['timeoutAfter'], 600000);
      expect(android(alerts.last)['timeoutAfter'], isNull);
    });

    test('el frío avisa al llegar a la meta y nada más', () async {
      await ready();
      final cold = RecoverySession.start('cold', recoveryPlan('cold', heat: 120), DateTime.now());
      await RestAlarm.instance.scheduleRecovery(cold);
      expect(args('zonedSchedule').single['body'], t.notifRecoveryGoal);
      calls.clear();
      final past = RecoverySession.start(
        'cold',
        recoveryPlan('cold', heat: 120),
        DateTime.now().subtract(const Duration(minutes: 3)),
      );
      await RestAlarm.instance.scheduleRecovery(past);
      expect(args('zonedSchedule'), isEmpty);
    });

    test('en pausa no queda ningún aviso pendiente', () async {
      await ready();
      final s = saunaAgo(10);
      await RestAlarm.instance.scheduleRecovery(s.withClock(s.clock.pause(DateTime.now())));
      expect(args('zonedSchedule'), isEmpty);
      expect(methods(), contains('pendingNotificationRequests'));
    });

    test('silenciar el descanso no silencia la sauna', () async {
      await ready();
      RestAlarm.instance.style = 'vibrate';
      await RestAlarm.instance.scheduleRecovery(saunaAgo(0));
      await RestAlarm.instance.schedule(const Duration(seconds: 90));
      RestAlarm.instance.style = 'loud';
      final channels = args('zonedSchedule').map((a) => android(a)['channelId']).toSet();
      expect(channels, {'recovery_timer_vibrate', 'rest_timer_vibrate'});
    });

    test('cancelar gana la carrera a un aviso que se estaba programando', () async {
      await ready();
      final pending = RestAlarm.instance.scheduleRecovery(saunaAgo(0));
      await RestAlarm.instance.cancelRecovery();
      await pending;
      expect(args('zonedSchedule'), isEmpty);
    });

    test('cancelar a mitad de programar no deja más avisos', () async {
      await ready();
      var first = true;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
        call,
      ) async {
        calls.add(call);
        if (call.method == 'zonedSchedule' && first) {
          first = false;
          unawaited(RestAlarm.instance.cancelRecovery());
        }
        return switch (call.method) {
          'pendingNotificationRequests' => pending,
          'getActiveNotifications' => active,
          'areNotificationsEnabled' || 'requestNotificationsPermission' || 'initialize' => true,
          _ => null,
        };
      });
      await RestAlarm.instance.scheduleRecovery(saunaAgo(0));
      await pumpEventQueue();
      expect(args('zonedSchedule'), hasLength(1));
    });

    test('terminar quita los avisos pendientes y los que ya sonaron, y solo esos', () async {
      await ready();
      pending = [
        {'id': 1203},
        {'id': 1001},
      ];
      active = [
        {'id': 1201},
        {'id': 1200},
        {'id': 1004},
      ];
      await RestAlarm.instance.cancelRecovery();
      final cancelled = calls
          .where((c) => c.method == 'cancel')
          .map((c) => (c.arguments as Map)['id'])
          .toSet();
      expect(cancelled, {1201, 1203});
    });

    test('la notificación en curso cuenta hacia arriba y no hacia atrás', () async {
      final s = saunaAgo(100);
      await ProgressReminder.instance.showRecovery(s);
      final shown = args('show').single;
      expect(shown['id'], 1200);
      expect(shown['title'], recoveryKindName('sauna'));
      final a = android(shown);
      expect(a['channelId'], 'recovery_live');
      expect(a['ongoing'], true);
      expect(a['usesChronometer'], true);
      expect(a['chronometerCountDown'], false);
      expect(a['when'], s.clock.startedAt.millisecondsSinceEpoch);
    });

    test('en pausa la notificación no lleva reloj', () async {
      final s = saunaAgo(100);
      await ProgressReminder.instance.showRecovery(s.withClock(s.clock.pause(DateTime.now())));
      final a = android(args('show').single);
      expect(a['usesChronometer'], false);
    });

    test('el ayuno sigue igual', () async {
      final start = DateTime.now();
      final end = start.add(const Duration(hours: 16));
      await ProgressReminder.instance.showFast(start, end);
      final live = android(args('show').single);
      expect(live['channelId'], 'fasting_live');
      expect(live['usesChronometer'], true);
      expect(live['chronometerCountDown'], true);
      expect(live['ongoing'], true);
      expect(live['when'], end.millisecondsSinceEpoch);
      final done = android(args('zonedSchedule').single);
      expect(done['ongoing'], false);
      expect(done['autoCancel'], true);
      expect(done['usesChronometer'], false);
      expect(done['enableVibration'], true);
    });
  });
}
