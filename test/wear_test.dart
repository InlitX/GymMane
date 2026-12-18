import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/heart_summary.dart';
import 'package:gymmane/models/note.dart';
import 'package:gymmane/services/heart_rate.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/watch_link.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/wear/wear_app.dart';
import 'package:gymmane/wear/wear_shell.dart';
import 'package:gymmane/wear/wear_sync.dart';
import 'package:gymmane/wear/wear_weight_picker.dart';
import 'package:gymmane/widgets/ui_kit.dart' show sentenceCase;
import 'package:sync/detailed_muscles.dart';
import 'package:sync/sync.dart';

const _detailFixture = {
  'assignments': [
    {'id': 'bench', 'targets': ['custom:grip']},
  ],
  'labels': [
    {'id': 'custom:grip', 'name': 'Grip emphasis'},
  ],
};

void _reset() {
  fit.saveAndExit();
  fit.sessions.clear();
  fit.routines.clear();
  fit.notes.clear();
  fit.weeklyPlan.clear();
  fit.setUnits('kg');
  fit.setRestSeconds(90);
  fit.keepScreenOn = true;
  fit.startCountdown = true;
}

Finder _label(String text) => find.text(sentenceCase(text));

Future<void> _pump(WidgetTester tester) async {
  tester.view.physicalSize = const Size(454, 454);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const WearApp());
  await tester.pump();
}

Future<void> _reveal(WidgetTester tester, Finder finder, {double delta = 40}) async {
  for (var i = 0; i < 60 && finder.evaluate().isEmpty; i++) {
    final p = tester.state<ScrollableState>(find.byType(Scrollable).last).position;
    p.jumpTo((p.pixels + delta).clamp(p.minScrollExtent, p.maxScrollExtent));
    await tester.pump();
  }
  await tester.ensureVisible(finder.first);
  await tester.pump();
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

String _push() {
  final id = fit.createRoutine('Push');
  fit.toggleRoutineExercise(id, 'EIeI8Vf');
  return id;
}

Future<void> _openSession(WidgetTester tester) async {
  await _reveal(tester, _label(t.routines));
  await tester.tap(_label(t.routines));
  await _settle(tester);
  await tester.tap(find.text('Push'));
  await _settle(tester);
}

void main() {
  setUp(_reset);
  tearDown(_reset);

  testWidgets('the watch home offers to start and to browse routines', (tester) async {
    await _pump(tester);
    expect(tester.takeException(), isNull);
    expect(_label(t.startWorkout), findsOneWidget);

    await _reveal(tester, _label(t.routines));
    await tester.tap(_label(t.routines));
    await _settle(tester);
    expect(fit.route, 'routines');
    expect(find.text(t.templates), findsOneWidget);

    await tester.tap(find.text('Push Pull Legs'));
    await _settle(tester);
    expect(fit.routines, isNotEmpty);
    expect(find.text(t.templates), findsNothing);
  });

  testWidgets('a routine runs on the wrist: sets, rest and finish', (tester) async {
    _push();
    await _pump(tester);
    await _openSession(tester);
    expect(fit.route, 'session');
    expect(fit.session, isNotNull);
    expect(tester.takeException(), isNull);

    expect(_label(t.setDone), findsOneWidget, reason: 'el botón principal se ve sin bajar');
    await tester.tap(_label(t.setDone));
    await tester.pump();
    expect(fit.session!.exercises.first.sets.first.done, isTrue);
    expect(fit.session!.restRemaining, isNotNull);
    await _reveal(tester, _label(t.rest), delta: -40);
    expect(_label(t.rest), findsOneWidget);

    await tester.tap(_label(t.skip));
    await tester.pump();
    expect(fit.session!.restRemaining, isNull);

    await _reveal(tester, _label(t.finishSession));
    await tester.tap(_label(t.finishSession).last);
    await tester.pump(const Duration(milliseconds: 300));
    expect(fit.isSessionComplete, isFalse, reason: 'un toque suelto no termina el entreno');
    expect(_label(t.holdToFinish), findsOneWidget);

    final hold = await tester.startGesture(tester.getCenter(_label(t.holdToFinish).last));
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await hold.up();
    await tester.pump();
    expect(fit.isSessionComplete, isTrue);

    await _reveal(tester, _label(t.done));
    await tester.tap(_label(t.done));
    await tester.pump();
    expect(fit.session, isNull);
    expect(fit.sessions.length, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a cardio set on the watch offers Track and then Stop', (tester) async {
    final run = fit.addCustomExercise(name: 'Mi carrera', primary: 'quads', equipment: 'Bodyweight', mode: 'cardio');
    final id = fit.createRoutine('Push');
    fit.toggleRoutineExercise(id, run);
    await _pump(tester);
    await _openSession(tester);
    expect(fit.modeOf(run), 'cardio');
    expect(_label(t.cardioTrack), findsOneWidget);
    expect(_label(t.setDone), findsOneWidget, reason: 'a hand-typed set can still be ticked');
    expect(tester.takeException(), isNull);

    await tester.tap(_label(t.cardioTrack));
    await tester.pump(const Duration(seconds: 1));
    expect(fit.isTrackingSet(0, 0), isTrue);
    expect(_label(t.stopLabel), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(_label(t.stopLabel));
    await tester.pump(const Duration(seconds: 1));
    expect(fit.cardioTracking, isFalse);
    expect(_label(t.setDone), findsOneWidget);
    expect(_label(t.cardioTrack), findsOneWidget, reason: 'it can be tracked again');
    expect(tester.takeException(), isNull);

    fit.discardSession();
    fit.customExercises.clear();
    await _settle(tester);
  });

  testWidgets('with auto finish off the workout stays open until it is finished by hand', (tester) async {
    _push();
    fit.autoFinish = false;
    await _pump(tester);
    await _openSession(tester);
    final sets = fit.session!.exercises.first.sets.length;
    for (var i = 0; i < sets; i++) {
      fit.toggleSet(0, i);
      fit.skipRest();
    }
    await _settle(tester);
    expect(fit.isSessionComplete, isFalse, reason: 'no cierra solo');
    expect(fit.session!.exercises.first.hasUndone, isFalse);

    await _reveal(tester, _label(t.finishSession));
    await tester.tap(_label(t.finishSession).first);
    await _settle(tester);
    expect(fit.isSessionComplete, isTrue);
    expect(tester.takeException(), isNull);

    fit.autoFinish = true;
    fit.saveAndExit();
    await _settle(tester);
  });

  test('live heart rate keeps the workout average and peak, and files them once (#521)', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final heart = HeartRate.instance..reset();
    final id = _push();
    fit.startRoutine(fit.routineById(id)!);
    final s = fit.session!;
    await heart.sync(owner: s, live: true, allowed: true);
    final later = DateTime.now().millisecondsSinceEpoch + 1000;
    for (final v in [12, 96, 110, 300, 124, 130]) {
      heart.add(v, at: later);
    }
    expect(heart.bpm.value, 130);
    expect(heart.stats, (avg: 115, max: 130));
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.handlePlatformMessage(
        'gymmane/heart', const StandardMethodCodec().encodeMethodCall(const MethodCall('kcal', 42.5)), (_) {});
    expect(heart.summary!.watchKcal, 42.5);
    expect(heart.summary!.samples.length, 4);

    fit.toggleSet(0, 0);
    fit.skipRest();
    fit.finishSession();
    await heart.sync(owner: s, live: false, allowed: true);
    expect(heart.bpm.value, isNull);
    fit.fileHeart(heart.summary!);
    expect(fit.filedSession!.hrAvg, 115);
    expect(fit.filedSession!.hrMax, 130);
    expect(fit.filedSession!.hrSeries, isNotEmpty);
    fit.fileHeart(const HeartSummary(avg: 1, max: 2));
    expect(fit.filedSession!.hrAvg, 115, reason: 'no pisa lo ya guardado');
    fit.saveAndExit();
    expect(fit.sessions.first.hrMax, 130);

    await heart.sync(owner: Object(), live: true, allowed: true);
    expect(heart.stats, isNull, reason: 'otro entreno empieza de cero');
    heart.reset();
  });

  test('heart rate batches keep the time each beat was measured', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final heart = HeartRate.instance..reset();
    await heart.sync(owner: Object(), live: true, allowed: true);
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.handlePlatformMessage(
        'gymmane/heart',
        const StandardMethodCodec().encodeMethodCall(const MethodCall('hrs', [
          [1000, 100],
          [2000, 110],
          [3000, 20],
          [4000, 120],
        ])),
        (_) {});
    final summary = heart.summary!;
    expect(summary.samples.map((x) => x.at), [1000, 2000, 4000]);
    expect(summary.avg, 110);
    expect(heart.bpm.value, 120);
    heart.reset();
  });

  test('the heart rate switch on the watch is saved', () {
    expect(fit.wearHeart, isTrue);
    fit.setWearHeart(false);
    expect(fit.toJson()['wearHeart'], false);
    fit.setWearHeart(true);
    expect(fit.toJson().containsKey('wearHeart'), isFalse);
  });

  test('the weight picker splits and rebuilds values to its steps (#481)', () {
    expect(WearWeightPicker.split(82.5, false), (82, 2));
    expect(WearWeightPicker.split(82.3, false), (82, 1));
    expect(WearWeightPicker.split(82.9, false), (83, 0));
    expect(WearWeightPicker.split(45.5, true), (45, 1));
    expect(WearWeightPicker.valueOf(82, 75), 82.75);
  });

  testWidgets('tapping the weight on the wrist opens the wheels and sets an exact weight (#481)', (tester) async {
    _push();
    fit.setUnits('kg');
    await _pump(tester);
    await _openSession(tester);
    final before = fit.session!.exercises.first.sets.first.weight;
    final shown = find.text(fit.weightValue(before));
    await _reveal(tester, shown);
    await tester.tap(shown.first);
    await _settle(tester);
    expect(find.byType(WearWeightPicker), findsOneWidget);

    final wheels = find.byType(ListWheelScrollView);
    await tester.drag(wheels.first, const Offset(0, -68 - 18.0));
    await _settle(tester);
    await tester.drag(wheels.last, const Offset(0, -34 - 18.0));
    await _settle(tester);
    await tester.tap(_label(t.done).last);
    await _settle(tester);
    expect(find.byType(WearWeightPicker), findsNothing);
    final after = fit.session!.exercises.first.sets.first.weight;
    expect(before, 20);
    expect(after, closeTo(22.25, 0.01));
    expect(tester.takeException(), isNull);
    fit.discardSession();
    await _settle(tester);
  });

  testWidgets('the routine note and the pinned note show under the exercise name', (tester) async {
    final id = _push();
    fit.setRoutineExerciseNote(id, 'EIeI8Vf', 'Asiento en 4');
    fit.saveNote(
        exerciseId: 'EIeI8Vf', date: DateTime.now(), kind: NoteKind.note, text: 'Agarre ancho', pinned: true);
    await _pump(tester);
    await _openSession(tester);
    expect(find.textContaining('Asiento en 4', findRichText: true), findsOneWidget);
    expect(find.textContaining('Agarre ancho', findRichText: true), findsOneWidget);
    expect(tester.takeException(), isNull);
    fit.saveAndExit();
    await _settle(tester);
  });

  testWidgets('a mistaken finish can be undone from the summary', (tester) async {
    _push();
    await _pump(tester);
    await _openSession(tester);
    await tester.tap(_label(t.setDone));
    await tester.pump();
    fit.finishSession();
    await _settle(tester);
    await _reveal(tester, find.text(t.keepTraining));
    await tester.tap(find.text(t.keepTraining));
    await _settle(tester);
    expect(fit.isSessionActive, isTrue);
    expect(fit.sessions, isEmpty);
    fit.saveAndExit();
    await _settle(tester);
  });

  testWidgets('backing out parks the workout and home offers to continue', (tester) async {
    _push();
    fit.startRoutine(fit.routines.first);
    await _pump(tester);
    expect(fit.route, 'session');

    fit.parkSession();
    await _settle(tester);
    expect(fit.route, 'home');
    expect(fit.session, isNotNull);
    expect(_label(t.continueBtn), findsOneWidget);

    await tester.tap(_label(t.continueBtn));
    await _settle(tester);
    expect(fit.route, 'session');
    fit.saveAndExit();
    await _settle(tester);
  });

  testWidgets('settings on the watch change units, rest, goal and screen', (tester) async {
    await _pump(tester);
    await _reveal(tester, _label(t.settings));
    await tester.tap(_label(t.settings));
    await _settle(tester);
    expect(fit.route, 'settings');

    await tester.tap(find.text('lb'));
    await tester.pump();
    expect(fit.units, 'lb');

    final rest = fit.restSeconds;
    await tester.tap(find.bySemanticsLabel(t.increase).first);
    await tester.pump();
    expect(fit.restSeconds, rest + 15);

    final goal = fit.profile.weeklyGoal;
    await _reveal(tester, find.bySemanticsLabel(t.increase).last);
    await tester.tap(find.bySemanticsLabel(t.increase).last);
    await tester.pump();
    expect(fit.profile.weeklyGoal, goal < 7 ? goal + 1 : goal);

    await _reveal(tester, find.text(t.keepScreenOn));
    await tester.tap(find.text(t.keepScreenOn));
    await tester.pump();
    expect(fit.keepScreenOn, isFalse);
    await _settle(tester);
  });

  testWidgets('the crown scrolls the page', (tester) async {
    await _pump(tester);
    await tester.tap(_label(t.startWorkout));
    await _settle(tester);
    fit.applyTemplate(kProgramTemplates.firstWhere((p) => p.id == 'ppl'));
    await _settle(tester);
    final list = tester.state<ScrollableState>(find.byType(Scrollable).last);
    final before = list.position.pixels;
    WearRotary.turn(60);
    await tester.pump();
    expect(list.position.pixels, greaterThan(before));
  });

  testWidgets('the screen dims after a while and wakes on touch', (tester) async {
    _push();
    fit.startRoutine(fit.routines.first);
    fit.endCountdown();
    await _pump(tester);
    expect(find.byType(WearDim), findsNothing);

    await tester.pump(const Duration(seconds: 16));
    expect(find.byType(WearDim), findsOneWidget);

    await tester.tap(find.byType(WearDim));
    await tester.pump();
    expect(find.byType(WearDim), findsNothing);
    fit.saveAndExit();
    await _settle(tester);
  });

  test('a plan that repeats the same day makes a single routine', () {
    fit.applyTemplate(kProgramTemplates.firstWhere((p) => p.id == 'fullbody'));
    expect(fit.routines, hasLength(1));
    expect(fit.weeklyPlan.values.toSet(), {fit.routines.single.id});
    expect(fit.weeklyPlan.keys, containsAll([1, 3, 5]));
  });

  group('datos entre el móvil y el reloj', () {
    Map<String, dynamic> session(String d) => {
          'd': d,
          'dur': 1800,
          'ex': [
            {
              'id': 'EIeI8Vf',
              'n': 'Bench',
              's': [
                {'r': 8, 'w': 60},
              ],
            },
          ],
        };

    test('el reloj copia lo del móvil, guarda sus entrenos y no carga con fotos ni notas sueltas', () {
      final watch = {
        'units': 'lb',
        'keepAwake': false,
        'routines': [
          {'id': 'old', 'name': 'Borrada en el móvil'},
        ],
        'sessions': [session('2026-11-10T10:00:00.000'), session('2026-11-12T10:00:00.000')],
      };
      final phone = {
        'units': 'kg',
        'keepAwake': true,
        'profile': {'name': 'Ana', 'photo': 'AAAA', 'banner': 'BBBB', 'goal': 4},
        'routines': [
          {'id': 'r1', 'name': 'Push'},
        ],
        'sessions': [session('2026-11-10T10:00:00.000'), session('2026-11-11T10:00:00.000')],
        'notes': [
          {'id': 'n1'},
          {'id': 'n2', 'x': 'bench', 'k': 0, 't': 'Asiento en 4', 'p': true, 'm': ['a.jpg'], 'f': 'gym'},
          {'id': 'n3', 'x': 'bench', 'k': 1, 't': 'Subir a 82,5'},
          {'id': 'n4', 'x': 'bench', 'k': 0, 't': 'Molestia leve'},
          {'id': 'n5', 'x': '', 'k': 0, 't': 'Nota suelta', 'p': true},
        ],
        'nutrition': {'x': 1},
        detailedMusclesKey: _detailFixture,
        'noteMedia': {'a.jpg': 'media/notes/a.jpg'},
      };
      final out = mirrorPhone(watch, phone);
      expect(out['units'], 'kg');
      expect(out['keepAwake'], false, reason: 'la pantalla encendida es cosa del reloj');
      expect((out['routines'] as List).map((r) => (r as Map)['id']), ['r1'], reason: 'lo borrado en el móvil se va');
      expect((out['sessions'] as List).map(sessionKey),
          ['2026-11-10T10:00:00.000', '2026-11-11T10:00:00.000', '2026-11-12T10:00:00.000']);
      expect(out['profile'], {'name': 'Ana', 'goal': 4});
      expect(out['notes'], [
        {'id': 'n2', 'x': 'bench', 'k': 0, 't': 'Asiento en 4', 'p': true},
        {'id': 'n3', 'x': 'bench', 'k': 1, 't': 'Subir a 82,5'},
      ], reason: 'al reloj solo van las notas fijadas y las de la próxima vez, sin fotos');
      expect(out.containsKey('nutrition'), isFalse);
      expect(out, isNot(contains(detailedMusclesKey)));
      expect(slimForWatch(phone), isNot(contains(detailedMusclesKey)));
      expect(phone[detailedMusclesKey], isNotNull);
      expect(out.containsKey('noteMedia'), isFalse);
      expect(out['onboarded'], true);
    });

    test('al móvil solo van los entrenos hechos en el reloj', () {
      final watch = {
        'units': 'kg',
        'routines': [
          {'id': 'r1'},
        ],
        'sessions': [session('2026-11-10T10:00:00.000'), session('2026-11-12T10:00:00.000')],
      };
      final out = watchExport(watch, ['2026-11-12T10:00:00.000']);
      expect(out.keys, ['sessions']);
      expect((out['sessions'] as List).map(sessionKey), ['2026-11-12T10:00:00.000']);
    });

    test('el móvil junta el entreno del reloj sin tocar nada más', () {
      final phone = {
        'units': 'kg',
        'routines': [
          {'id': 'r1', 'name': 'Push'},
        ],
        'sessions': [session('2026-11-10T10:00:00.000')],
        detailedMusclesKey: _detailFixture,
      };
      final fromWatch = watchExport({
        'sessions': [session('2026-11-10T10:00:00.000'), session('2026-11-12T10:00:00.000')],
      }, ['2026-11-12T10:00:00.000']);
      for (final newer in [true, false]) {
        final merged = mergeStates(phone, fromWatch, incomingNewer: newer);
        expect((merged['sessions'] as List).map(sessionKey), ['2026-11-10T10:00:00.000', '2026-11-12T10:00:00.000']);
        expect(merged['units'], 'kg');
        expect(merged[detailedMusclesKey], phone[detailedMusclesKey]);
        expect((merged['routines'] as List).single, {'id': 'r1', 'name': 'Push'});
      }
    });

    test('lo que el reloj copia del móvil se puede cargar', () {
      _reset();
      final id = _push();
      fit.persistNow();
      final phone = fit.toJson();
      fit.routines.clear();
      final next = mirrorPhone(fit.toJson(), jsonDecode(jsonEncode(Store.finite(phone))) as Map<String, dynamic>);
      expect(fit.tryApplyBackup(next), isTrue);
      expect(fit.routines.single.id, id);
      expect(fit.onboarded, isTrue);
    });

    test('lo que viaja por Bluetooth va comprimido, sin fotos ni notas sueltas, y llega igual', () {
      final phone = {
        'units': 'kg',
        'profile': {'name': 'Ana', 'photo': 'AAAA'},
        'routines': [
          {'id': 'r1', 'name': 'Push'},
        ],
        'sessions': [for (var i = 1; i <= 9; i++) session('2026-11-0${i}T10:00:00.000')],
        'notes': [
          {'id': 'n1'},
        ],
        'noteMedia': {'a': 'b'},
        'live': {'x': 1},
      };
      final message = {'role': 'phone', 'state': slimForWatch(phone)};
      final bytes = packLink(message);
      expect(bytes.length, lessThan(utf8.encode(jsonEncode(message)).length));
      final back = unpackLink(bytes)!;
      expect(back['role'], 'phone');
      final state = back['state'] as Map<String, dynamic>;
      expect(state['profile'], {'name': 'Ana'});
      expect(state['notes'], isEmpty);
      expect(state.containsKey('noteMedia'), isFalse);
      expect(state.containsKey('live'), isFalse);
      expect((state['sessions'] as List).length, 9);
      expect(unpackLink(Uint8List.fromList([1, 2, 3])), isNull);
    });
  });
}
