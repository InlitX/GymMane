import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/places_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _host(Widget Function() screen) => MaterialApp(
      theme: AppTheme.dark,
      home: AnimatedBuilder(
        animation: fit,
        builder: (_, _) => Scaffold(body: screen()),
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    setAppLanguage('es');
    fit.places.clear();
    fit.activePlaceId = '';
    fit.exNoGearOnly = false;
    fit.clearExFilters();
    fit.onboarded = true;
  });

  tearDown(() {
    fit.places.clear();
    fit.activePlaceId = '';
    fit.exNoGearOnly = false;
    fit.persistNow();
  });

  test('with no place picked the whole library is on the table', () {
    final all = fit.exercisesFiltered.length;
    expect(all, greaterThan(400));
    expect(fit.activePlace, isNull);
    expect(fit.fitsHere(fit.allExercises.firstWhere((e) => e.equipment == 'Machine')), true);
  });

  test('a place only shows what its kit can do, and bodyweight always fits', () {
    final id = fit.addPlace('Casa', equipment: {'Dumbbell'});
    fit.setActivePlace(id);

    final list = fit.exercisesFiltered;
    expect(list, isNotEmpty);
    expect(list.every((e) => e.equipment == 'Dumbbell' || e.equipment == 'Bodyweight'), true);
    expect(list.any((e) => e.equipment == 'Bodyweight'), true,
        reason: 'sin material siempre se puede');
    expect(list.length, lessThan(fit.allExercises.length));
  });

  test('the kettlebell preset brings the kettlebell work in', () {
    final id = fit.addPlace('Casa', equipment: {'Kettlebell'});
    fit.setActivePlace(id);
    final list = fit.exercisesFiltered;

    expect(list.where((e) => e.equipment == 'Kettlebell').length, greaterThanOrEqualTo(15));
    expect(list.any((e) => e.equipment == 'Barbell'), false);
  });

  test('the no-kit toggle leaves bodyweight only', () {
    fit.toggleNoGearFilter();
    expect(fit.exercisesFiltered.every((e) => e.equipment == 'Bodyweight'), true);

    fit.toggleNoGearFilter();
    expect(fit.exercisesFiltered.any((e) => e.equipment != 'Bodyweight'), true);
  });

  test('clearing the filters also drops the no-kit toggle but keeps the place', () {
    final id = fit.addPlace('Casa', equipment: {'Dumbbell'});
    fit.setActivePlace(id);
    fit.toggleNoGearFilter();
    fit.clearExFilters();

    expect(fit.exNoGearOnly, false);
    expect(fit.activePlaceId, id, reason: 'el sitio es un modo, no un filtro de la lista');
  });

  test('a program template swaps what the place cannot do for something it can', () {
    fit.resetAllData();
    final id = fit.addPlace('Casa', equipment: {'Dumbbell'});
    fit.setActivePlace(id);
    fit.applyTemplate(kProgramTemplates.firstWhere((x) => x.id == 'stronglifts'));
    final used = {for (final r in fit.routines) ...r.exerciseIds};
    expect(used, isNotEmpty);
    for (final ex in used.map(fit.exerciseById)) {
      expect(fit.fitsHere(ex!) || fit.alternativesHere(ex, 1).isEmpty, true, reason: ex.name);
    }
    expect(used.map(fit.exerciseById).any((e) => e!.equipment == 'Barbell'), false);
  });

  test('the workout picker only suggests what the place can do', () {
    final id = fit.addPlace('Parque', equipment: {'Bodyweight'});
    fit.setActivePlace(id);

    final picks = fit.getFilteredExercises(['chest']);
    expect(picks, isNotEmpty);
    expect(picks.every((e) => e.equipment == 'Bodyweight'), true);
  });

  test('the count of a place includes your own exercises, like its list', () {
    final id = fit.addPlace('Parque', equipment: {'Bodyweight'});
    fit.setActivePlace(id);
    final before = fit.placeExerciseCount(fit.places.single);
    fit.addCustomExercise(name: 'Mi press raro', primary: 'chest', equipment: 'Barbell', difficulty: 'Beginner');
    expect(fit.placeExerciseCount(fit.places.single), before + 1);
    expect(fit.placeExerciseCount(fit.places.single), fit.allExercises.where(fit.fitsHere).length);
  });

  test('plates saved in the other unit stay in the editor', () {
    final id = fit.addPlace('Casa', equipment: {'Barbell'});
    fit.setUnits('kg');
    fit.setPlatePairs(id, 20, 2);
    fit.setPlatePairs(id, 1.25, 1);
    expect(fit.plateSizesAt(fit.places.single), fit.plateSizes);
    fit.setUnits('lb');
    final sizes = fit.plateSizesAt(fit.places.single);
    expect(sizes, hasLength(fit.plateSizes.length + 2));
    for (final kg in [20.0, 1.25]) {
      expect(sizes.any((s) => fit.platePairs(fit.places.single, fit.fromDisplayWeight(s)) > 0 && (fit.fromDisplayWeight(s) - kg).abs() < 0.05), isTrue);
    }
    fit.setUnits('kg');
  });

  test('presets land with their own kit', () {
    final id = fit.addPresetPlace('home');
    final place = fit.places.single;

    expect(place.id, id);
    expect(place.equipment, contains('Kettlebell'));
    expect(place.equipment.contains('Machine'), false);
    expect(fit.placeExerciseCount(place), greaterThan(50));
  });

  test('places survive a save and a reload, and the active one with them', () {
    final id = fit.addPlace('Gimnasio', equipment: {'Barbell', 'Machine'});
    fit.setActivePlace(id);
    fit.persistNow();

    fit.places.clear();
    fit.activePlaceId = '';
    fit.loadFromStore();

    expect(fit.places.single.name, 'Gimnasio');
    expect(fit.places.single.equipment, {'Barbell', 'Machine'});
    expect(fit.activePlaceId, id);
  });

  test('deleting the place you are at puts you back everywhere', () {
    final id = fit.addPlace('Casa', equipment: {'Dumbbell'});
    fit.setActivePlace(id);
    fit.deletePlace(id);

    expect(fit.places, isEmpty);
    expect(fit.activePlaceId, '');
    expect(fit.exercisesFiltered.length, fit.allExercises.length);
  });

  test('the dumbbells you own steer the weights of dumbbell work here, and only here', () {
    final id = fit.addPlace('Casa', equipment: {'Dumbbell', 'Barbell'});
    for (final kg in [12.5, 5.0, 10.0, 7.5]) {
      fit.toggleDumbbell(id, kg);
    }
    fit.toggleDumbbell(id, 7.5);
    expect(fit.places.single.dumbbells, [5.0, 10.0, 12.5]);
    final curl = fit.allExercises.firstWhere((e) => e.equipment == 'Dumbbell' && !fit.isAssisted(e.id)).id;
    final bar = fit.allExercises.firstWhere((e) => e.equipment == 'Barbell').id;
    expect(fit.stackFor(curl), isNull, reason: 'sin estar en el sitio no manda');
    fit.setActivePlace(id);
    expect(fit.stackFor(curl), [5.0, 10.0, 12.5]);
    expect(fit.ownStackFor(curl), isNull);
    expect(fit.stackFor(bar), isNull);
    expect(fit.snapToStack(curl, 10, dir: 1), 12.5);
    fit.persistNow();
    fit.places.clear();
    fit.loadFromStore();
    expect(fit.places.single.dumbbells, [5.0, 10.0, 12.5]);
    fit.clearDumbbells(id);
    expect(fit.stackFor(curl), isNull);
  });

  test('an exercise you cannot do here offers what you can', () {
    final id = fit.addPlace('Casa', equipment: {'Dumbbell'});
    fit.setActivePlace(id);
    final barbell = fit.allExercises.firstWhere((e) => e.equipment == 'Barbell');

    final alts = fit.alternativesHere(barbell, 3);
    expect(alts, isNotEmpty);
    expect(alts.every((e) => e.primary == barbell.primary), true);
    expect(alts.every(fit.fitsHere), true);

    final dumbbell = fit.allExercises.firstWhere((e) => e.equipment == 'Dumbbell');
    expect(fit.alternativesHere(dumbbell, 3), isEmpty, reason: 'ese sí se puede hacer aquí');
  });

  testWidgets('picking a place on its screen switches where you train', (tester) async {
    fit.addPlace('Casa', equipment: {'Dumbbell'});
    fit.goPlaces();
    await tester.pumpWidget(_host(PlacesScreen.new));
    await tester.pumpAndSettle();

    expect(find.text('Casa'), findsOneWidget);
    await tester.tap(find.text('Casa'));
    await tester.pumpAndSettle();

    expect(fit.activePlace?.name, 'Casa');
    fit.persistNow();
  });

  testWidgets('the empty screen offers the three starters', (tester) async {
    fit.goPlaces();
    await tester.pumpWidget(_host(PlacesScreen.new));
    await tester.pumpAndSettle();

    expect(find.text(t.placeEmptyTitle), findsOneWidget);
    await tester.tap(find.text(t.placeHome));
    await tester.pumpAndSettle();

    expect(fit.places.single.name, t.placeHome);
    expect(fit.activePlaceId, fit.places.single.id);
    fit.persistNow();
  });

  testWidgets('the library screen carries the place chips', (tester) async {
    fit.addPlace('Casa', equipment: {'Dumbbell'});
    fit.route = 'exercises';
    await tester.pumpWidget(const GymManeApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text(t.filters));
    await tester.pumpAndSettle();

    expect(find.text(t.placeAll), findsOneWidget);
    await tester.ensureVisible(find.text('Casa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Casa'));
    await tester.pumpAndSettle();
    expect(fit.activePlace?.name, 'Casa');

    await tester.tap(find.text(t.placeAll));
    await tester.pumpAndSettle();
    expect(fit.activePlaceId, '');
    fit.persistNow();
  });

  test('la bici estática se puede tener en casa sin tener máquinas #630', () {
    final bike = fit.exerciseById('cycling')!;
    final id = fit.addPlace('Casa', equipment: {...?kPlacePresetGear['home']});
    fit.setActivePlace(id);
    expect(fit.fitsHere(bike), isTrue);
    expect(fit.allExercises.where((e) => e.equipment == 'Machine' && fit.fitsHere(e) && !fit.isCustom(e.id)).map((e) => e.id),
        ['cycling']);
    fit.togglePlaceGear(id, kBikeGear);
    expect(fit.fitsHere(bike), isFalse);
    fit.togglePlaceGear(id, 'Machine');
    expect(fit.fitsHere(bike), isTrue);
    expect(placeGearChoices({'Machine'}, kEquipment), isNot(contains(kBikeGear)));
    expect(placeGearChoices({}, kEquipment), contains(kBikeGear));
  });

  group('rutinas que no caben en el sitio #696', () {
    late String rid;
    final bench = fit.matchExerciseByName('Bench Press')!;

    setUp(() {
      fit.routines.clear();
      rid = fit.createRoutine('Pecho');
      fit.toggleRoutineExercise(rid, bench.id);
    });

    tearDown(() => fit.routines.clear());

    test('salen solo los que no se pueden hacer y nada cambia solo', () {
      expect(fit.routineMisfits, isEmpty, reason: 'sin sitio no hay nada que avisar');
      fit.setActivePlace(fit.addPlace('Casa', equipment: {'Dumbbell'}));
      expect(fit.routineMisfits.map((m) => m.ex.id), [bench.id]);
      expect(fit.routines.single.exerciseIds, [bench.id]);
    });

    test('cambiar pone uno que cabe y deshacer lo devuelve', () {
      fit.setActivePlace(fit.addPlace('Casa', equipment: {'Dumbbell'}));
      final m = fit.routineMisfits.single;
      final to = fit.replacementsHere(m.routine, m.ex).first;
      expect(fit.fitsHere(to), isTrue);
      expect(to.primary, bench.primary);
      final undo = fit.swapInRoutine(m.routine.id, m.slot, to.id)!;
      expect(fit.routineMisfits, isEmpty);
      expect(fit.routines.single.hasExercise(to.id), isTrue);
      undo();
      expect(fit.routines.single.exerciseIds, [bench.id]);
      expect(fit.routineMisfits, hasLength(1));
    });

    test('los archivados no se proponen #693', () {
      fit.setActivePlace(fit.addPlace('Casa', equipment: {'Dumbbell'}));
      final m = fit.routineMisfits.single;
      final to = fit.replacementsHere(m.routine, m.ex).first;
      fit.toggleArchived(to.id);
      addTearDown(() => fit.toggleArchived(to.id));
      expect(fit.replacementsHere(m.routine, m.ex).map((e) => e.id), isNot(contains(to.id)));
      expect(fit.alternativesHere(bench, 40).map((e) => e.id), isNot(contains(to.id)));
    });
  });
}
