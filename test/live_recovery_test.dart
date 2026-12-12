import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/recovery.dart';
import 'package:gymmane/screens/recovery_screen.dart';
import 'package:gymmane/services/live_channel.dart';
import 'package:gymmane/services/live_recovery.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final t0 = DateTime(2026, 3, 1, 10);
  DateTime at(int sec) => t0.add(Duration(seconds: sec));
  final sauna = recoveryPlan('sauna', heat: 600, rest: 120, rounds: 2);

  RecoverySession session(String kind, List<(String, int)> plan, {DateTime? from}) =>
      RecoverySession.start(kind, plan, from ?? t0);

  List<String> ids(Object? actions) => [for (final a in actions as List) (a as Map)['id'] as String];

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    setAppLanguage('en');
    ProgressReminder.instance.enabled = false;
    fit.resetAllData();
    fit.onboarded = true;
  });

  tearDown(() => ProgressReminder.instance.enabled = true);

  group('#565 lo que enseña la pantalla de bloqueo', () {
    test('en una fase cuenta atrás hasta su final y ofrece saltar, pausar y terminar', () {
      final c = LiveRecovery.content(session('sauna', sauna), at(650));
      expect(c['title'], recoveryKindName('sauna'));
      expect(c['detail'], '${recoveryPhaseName('rest')} · ${t.liveUpNext(recoveryPhaseName('heat'))}');
      expect(c['resting'], true);
      expect(c['restEnd'], at(720).millisecondsSinceEpoch);
      expect(c['startedAt'], t0.millisecondsSinceEpoch);
      expect(c['index'], 1);
      expect(c['total'], 3);
      expect(c['segments'], [600, 120, 600]);
      expect(c['done'], [true, false, false]);
      expect(c['progress'], 650);
      expect(ids(c['actions']), ['skip', 'pause', 'done']);
      expect(ids(c['afterRest']), ['pause', 'done']);
      expect(c['session'], '${t0.millisecondsSinceEpoch}');
      expect(c['channel'], t.notifRecoveryLiveChannel);
    });

    test('la última fase no ofrece saltar', () {
      final c = LiveRecovery.content(session('sauna', sauna), at(800));
      expect(c['detail'], recoveryPhaseName('heat'));
      expect(ids(c['actions']), ['pause', 'done']);
    });

    test('en pausa se congela y ofrece seguir', () {
      final s = session('sauna', sauna);
      final c = LiveRecovery.content(s.withClock(s.clock.pause(at(100))), at(400));
      expect(c['paused'], true);
      expect(c['resting'], false);
      expect(c['elapsed'], 100);
      expect(c['chip'], '❚❚');
      expect(ids(c['actions']), ['resume', 'done']);
    });

    test('el frío pasada la meta cuenta hacia arriba el tiempo total', () {
      final c = LiveRecovery.content(session('cold', recoveryPlan('cold', heat: 120)), at(300));
      expect(c['detail'], t.recoveryOvertime);
      expect(c['resting'], false);
      expect(c['startedAt'], t0.millisecondsSinceEpoch);
      expect(c['total'], 0);
      expect(ids(c['actions']), ['pause', 'done']);
    });

    test('un plan acabado ya no cuenta, enseña lo hecho y solo deja terminar', () {
      final c = LiveRecovery.content(session('sauna', sauna), at(5000));
      expect(c['detail'], '${t.recoveryHeat} 20:00 · ${t.recoveryRoundsCount(2)}');
      expect(c['resting'], false);
      expect(c['startedAt'], 0);
      expect(c['elapsed'], 1320);
      expect(ids(c['actions']), ['done']);
    });
  });

  group('#565 botones pulsados con la app muerta', () {
    test('se aplican con la hora en que se pulsaron', () {
      final start = DateTime.fromMillisecondsSinceEpoch(DateTime.now().millisecondsSinceEpoch - 600000);
      fit.recoveryLive = session('cold', recoveryPlan('cold', heat: 120), from: start);
      DateTime after(int sec) => start.add(Duration(seconds: sec));
      LiveRecovery.replayPending({
        'session': '${start.millisecondsSinceEpoch}',
        'ids': ['pause', 'resume', 'done'],
        'at': [for (final sec in [60, 120, 300]) after(sec).millisecondsSinceEpoch],
      });
      expect(fit.recoveryLive, isNull);
      expect(fit.recovery.single.sec, 240);
      expect(fit.recovery.single.date, after(300));
    });

    test('saltar mueve a la fase siguiente desde el momento del toque', () {
      final start = DateTime.now().subtract(const Duration(seconds: 30, microseconds: 500));
      fit.recoveryLive = session('sauna', sauna, from: start);
      LiveRecovery.replayPending({
        'session': '${start.millisecondsSinceEpoch}',
        'ids': ['skip'],
        'at': [start.add(const Duration(seconds: 20)).millisecondsSinceEpoch],
      });
      final clock = fit.recoveryLive!.clock;
      expect(clock.phase(start.add(const Duration(seconds: 20))), (index: 1, left: 120, into: 0));
    });

    test('los toques de otra sesión o sin sesión no hacen nada', () {
      LiveRecovery.replayPending({'session': '1', 'ids': ['done'], 'at': [1]});
      expect(fit.recovery, isEmpty);
      fit.recoveryLive = session('cold', recoveryPlan('cold', heat: 120), from: DateTime.now());
      LiveRecovery.replayPending({'session': '1', 'ids': ['done'], 'at': [1]});
      expect(fit.recoveryLive, isNotNull);
    });

    test('un toque sin hora usa la de ahora', () {
      expect(LiveChannel.taps({'ids': ['pause', 'done'], 'at': [5]}), [
        (id: 'pause', at: DateTime.fromMillisecondsSinceEpoch(5)),
        (id: 'done', at: null),
      ]);
      expect(LiveChannel.taps({}), isEmpty);
    });
  });

  group('#565 el canal compartido', () {
    const name = 'test/live';
    late List<MethodCall> calls;
    late LiveChannel live;

    setUp(() {
      calls = [];
      live = LiveChannel(name);
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel(name),
        (call) async {
          calls.add(call);
          return call.method == 'takePending'
              ? {
                  'session': 's',
                  'ids': ['pause'],
                  'at': [7],
                }
              : null;
        },
      );
    });

    tearDown(() => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel(name), null));

    test('recoge lo pendiente una sola vez y entrega los toques en vivo', () async {
      final pending = <Map<String, dynamic>>[];
      final taps = <String>[];
      await live.listen(taps.add, pending.add);
      await live.listen(taps.add, pending.add);
      expect(pending.single['ids'], ['pause']);
      await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.handlePlatformMessage(
        name,
        const StandardMethodCodec().encodeMethodCall(const MethodCall('action', 'skip')),
        (_) {},
      );
      expect(taps, ['skip']);
    });

    test('no repite el mismo contenido y vuelve a enviarlo tras un fallo', () {
      expect(live.changed('a'), isTrue);
      expect(live.changed('a'), isFalse);
      expect(live.forget(), isTrue);
      expect(live.changed('a'), isTrue);
    });

    test('lo que llega mientras envía se junta en un envío más', () async {
      var pushes = 0;
      Future<void> push() async {
        pushes++;
        await Future<void>.delayed(Duration.zero);
      }

      final first = live.run(push);
      await live.run(push);
      await live.run(push);
      await first;
      expect(pushes, 2);
    });

    test('termina una vez aunque se pida muchas', () async {
      await live.end();
      await live.end();
      expect(calls.where((c) => c.method == 'end').length, 1);
      live.changed('x');
      await live.end();
      expect(calls.where((c) => c.method == 'end').length, 2);
      var cleared = 0;
      live.changed('y');
      await live.end(() async => cleared++);
      expect(cleared, 1);
    });
  });

  group('#565 terminar desde la pantalla de bloqueo', () {
    testWidgets('cierra el temporizador abierto y la sesión queda guardada', (tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      addTearDown(tester.view.resetPhysicalSize);
      final start = DateTime.now().subtract(const Duration(seconds: 90));
      fit.recoveryLive = session('cold', recoveryPlan('cold', heat: 120), from: start);
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(body: Builder(builder: (context) {
          return TextButton(onPressed: () => showRecoverySheet(context, 'cold'), child: const Text('open'));
        })),
      ));
      await tester.tap(find.text('open'));
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text(t.recoveryFinish), findsOneWidget);
      LiveRecovery.replayPending({
        'session': '${start.millisecondsSinceEpoch}',
        'ids': ['pause'],
        'at': [DateTime.now().millisecondsSinceEpoch],
      });
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text(t.recoveryResume), findsOneWidget);
      LiveRecovery.replayPending({
        'session': '${start.millisecondsSinceEpoch}',
        'ids': ['done'],
        'at': [DateTime.now().millisecondsSinceEpoch],
      });
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text(t.recoveryFinish), findsNothing);
      expect(find.text('open'), findsOneWidget);
      expect(fit.recovery.single.kind, 'cold');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
    });
  });
}
