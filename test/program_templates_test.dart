import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    setAppLanguage('en');
  });

  tearDown(() {
    setAppLanguage('en');
  });

  test('all calisthenics progression template exercise names resolve in catalog', () {
    final calis = kProgramTemplates
        .where((p) => p.id == 'calis-push' || p.id == 'calis-pull' || p.id == 'calis-squat')
        .toList();
    expect(calis.length, 3);
    for (final tpl in calis) {
      expect(tpl.name.toLowerCase(), isNot(contains('playbook')));
      for (final day in tpl.days) {
        expect(day.name.toLowerCase(), isNot(contains('playbook')));
        for (final entry in day.entries) {
          final found = fit.matchExerciseByName(entry.name);
          expect(found, isNotNull, reason: 'Unresolved exercise "${entry.name}" in ${day.name}');
          expect(entry.note.toLowerCase(), isNot(contains('playbook')));
          expect(entry.note.trim(), isNotEmpty, reason: 'Missing note on ${entry.name} in ${day.name}');
          expect(
            entry.note.codeUnits.every((c) => c >= 32),
            isTrue,
            reason: 'Invalid character in note for ${entry.name}',
          );
        }
      }
    }
  });

  test('applyTemplate populates planned reps, sec, rest, supersets, notes and ladders', () {
    final tpl = kProgramTemplates.firstWhere((p) => p.id == 'calis-pull');
    fit.applyTemplate(tpl);
    final l4 = fit.routines.firstWhere((r) => r.name == 'Pull-ups · Level 4');
    expect(l4.exerciseIds, ['negative-pull-up', 'kiJ4Z2K', 'incline-row', 'dead-hang-hold', 'uTBt1HV']);
    final negPlan = l4.plan['negative-pull-up']!;
    expect(negPlan.length, 5);
    expect(negPlan.first.reps, 1);
    expect(l4.rest['negative-pull-up'], 60);

    final assistPlan = l4.plan['kiJ4Z2K']!;
    expect(assistPlan.length, 3);
    expect(assistPlan.first.reps, 4);
    expect(assistPlan.first.repsMax, 6);
    expect(assistPlan.first.repsLabel, '4-6');

    final hangPlan = l4.plan['dead-hang-hold']!;
    expect(hangPlan.first.sec, 30);

    expect(l4.chained, {'incline-row', 'dead-hang-hold'});
    expect(l4.exerciseNotes['negative-pull-up'], contains('Level 5'));
    expect(l4.ladders.single, [
      'eZyBC3j',
      'dead-hang-hold',
      'uTBt1HV',
      'incline-row',
      'kiJ4Z2K',
      'negative-pull-up',
      'lBDjFxJ',
    ]);
  });

  test('Full Body stays first and all 3 calisthenics progression templates sit at the end', () {
    expect(kProgramTemplates.first.id, 'fullbody');
    final ids = kProgramTemplates.map((p) => p.id).toList();
    expect(ids.sublist(ids.length - 3), ['calis-push', 'calis-pull', 'calis-squat']);

    for (final id in const ['calis-push', 'calis-pull', 'calis-squat']) {
      fit.resetAllData();
      fit.onboarded = true;
      final tpl = kProgramTemplates.firstWhere((p) => p.id == id);
      final made = fit.applyTemplate(tpl);
      final expected = id == 'calis-push' ? 5 : 6;
      expect(made, expected, reason: '$id should create $expected routines');
      expect(fit.routines.length, expected);
      for (var i = 0; i < expected; i++) {
        expect(
          fit.routines[i].exerciseIds.length,
          tpl.days[i].entries.length,
          reason: 'Missing exercise in ${tpl.days[i].name}',
        );
      }
    }
  });

  test('progressionLevelUpHint suggests next level when benchmark is met across locales', () {
    fit.applyTemplate(kProgramTemplates.firstWhere((p) => p.id == 'calis-push'));
    final l1 = fit.routines.firstWhere((r) => r.name == 'Push-ups · Level 1');
    fit.startRoutine(l1);
    for (final s in fit.session!.exercises.first.sets) {
      s.reps = 7;
      s.done = true;
    }
    fit.finishSession();
    expect(fit.progressionLevelUpHint(), isNull);
    fit.saveAndExit();

    fit.startRoutine(l1);
    for (final s in fit.session!.exercises.first.sets) {
      s.reps = 8;
      s.done = true;
    }
    fit.finishSession();

    setAppLanguage('en');
    final enHint = fit.progressionLevelUpHint();
    expect(enHint, isNotNull);
    expect(enHint!.title, contains('Push-ups · Level 2'));
    expect(enHint.body, contains('Push-ups · Level 1'));

    setAppLanguage('es');
    final esHint = fit.progressionLevelUpHint();
    expect(esHint, isNotNull);
    expect(esHint!.title, 'Listo para Push-ups · Level 2');

    setAppLanguage('vi');
    final viHint = fit.progressionLevelUpHint();
    expect(viHint, isNotNull);
    expect(viHint!.title, 'Sẵn sàng lên Push-ups · Level 2');
    fit.saveAndExit();
  });

  test('progressionLevelUpHint returns mastered hint on level 5 completion', () {
    fit.applyTemplate(kProgramTemplates.firstWhere((p) => p.id == 'calis-pull'));
    final l5 = fit.routines.firstWhere((r) => r.name == 'Pull-ups · Level 5');
    fit.startRoutine(l5);
    for (final s in fit.session!.exercises.first.sets) {
      s.reps = 2;
      s.done = true;
    }
    fit.finishSession();

    final hint = fit.progressionLevelUpHint();
    expect(hint, isNotNull);
    expect(hint!.title, 'Pull-ups · Level 5 complete');
    expect(hint.body, isNotEmpty);
    fit.saveAndExit();
  });

  test('templateBlurbs for calis-push, calis-pull and calis-squat exist in en, es and vi', () {
    for (final lang in const ['en', 'es', 'vi']) {
      setAppLanguage(lang);
      final enFallback = lang == 'en';
      final blurbs = [
        t.templateBlurb('calis-push'),
        t.templateBlurb('calis-pull'),
        t.templateBlurb('calis-squat'),
      ];
      expect(blurbs.toSet().length, 3);
      for (final b in blurbs) {
        expect(b.trim(), isNotEmpty);
        if (!enFallback) {
          expect(b, isNot(equals(t.tplHome)));
        }
      }
    }
  });
}
