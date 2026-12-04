import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_aliases.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/exercise_match.dart';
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

  test('every progression chain references real exercises with unique steps', () {
    final ids = kExercises.map((e) => e.id).toSet();
    expect(kProgressions.length, greaterThanOrEqualTo(13));
    for (final chain in kProgressions) {
      expect(chain.length, greaterThanOrEqualTo(2));
      expect(chain.toSet().length, chain.length, reason: 'duplicate step in $chain');
      for (final id in chain) {
        expect(ids.contains(id), isTrue, reason: 'missing exercise id $id');
      }
    }
    expect(nextStepOf('planche-lean'), 'frog-stand');
    expect(nextStepOf('high-pull-up'), 'band-muscle-up');
    expect(nextStepOf('narrow-stance-squat'), 'deep-squat');
    expect(nextStepOf('I4hDWkc'), 'wide-push-up');
  });

  test('calisthenics kinds, slow reps and timed skills are registered', () {
    expect(
      kSlowReps,
      containsAll(['negative-push-up', 'negative-dip', 'negative-pull-up', 'eccentric-pistol-squat']),
    );
    for (final id in [
      'planche-lean',
      'frog-stand',
      'tuck-planche',
      'full-planche',
      'tuck-front-lever',
      'full-front-lever',
      'tuck-back-lever',
      'full-back-lever',
      'wall-handstand-hold',
      'freestanding-handstand',
      'tuck-human-flag',
      'human-flag-hold',
    ]) {
      expect(fit.modeOf(id), 'time', reason: '$id should use time mode');
    }
    expect(fit.exerciseById('band-muscle-up')?.kind, 'calisthenics');
    expect(fit.exerciseById('band-muscle-up')?.art, 'band-muscle-up');
    expect(fit.exerciseById('negative-push-up')?.kind, 'calisthenics');
  });

  test('calisthenics skill aliases match exact catalog names and resolve in search', () {
    final names = kExercises.map((e) => e.name).toSet();
    for (final key in kExerciseAliases.keys) {
      expect(names.contains(key), isTrue, reason: 'unknown alias target "$key"');
    }
    List<String> search(String q) => kExercises.where(exerciseSearch(q)).map((e) => e.name).toList();
    expect(search('muscle up'), contains('Bar Muscle-up'));
    expect(search('planche'), contains('Full Planche'));
    expect(search('crow pose'), contains('Frog Stand'));
    expect(search('human flag'), contains('Human Flag Hold'));
    expect(search('weighted dip'), contains('Weighted Tricep Dips'));
    expect(search('back lever'), isNot(contains('Dead Hang')));
  });

  test('former dip.txt exercises all point to dedicated art slugs', () {
    const expected = {
      'X6C6i5Y': 'bench-dip',
      '7xeukSt': 'scapula-dips',
      'rNG1dip': 'ring-dip',
      'rNGdsup': 'ring-support-hold',
      'parallel-bar-support-hold': 'parallel-bar-support-hold',
      'negative-dip': 'negative-dip',
    };
    for (final entry in expected.entries) {
      final ex = fit.exerciseById(entry.key);
      expect(ex, isNotNull, reason: 'missing ${entry.key}');
      expect(ex!.art, entry.value);
    }
  });

  test('weighted tricep dips instructions match parallel bar dip across languages', () {
    final ex = fit.exerciseById('bZq4bwK')!;
    expect(ex.art, 'weighted-dip');
    expect(ex.steps.length, 5);
    expect(ex.steps.first.toLowerCase(), contains('dip belt'));
    expect(ex.steps[1].toLowerCase(), contains('parallel bars'));
    for (final lang in ['en', 'es', 'it', 'pt', 'zh', 'vi']) {
      setAppLanguage(lang);
      final steps = t.catalogSteps('bZq4bwK', ex.steps);
      expect(steps.length, 5, reason: 'step count mismatch for $lang');
    }
  });
}
