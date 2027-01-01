import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.loadFromStore();
    fit.resetAllData();
    fit.goHome();
  });

  test('defaults to home, progress, and exercises', () {
    expect(fit.navShortcuts, ['home', 'progress', 'exercises']);
    expect(fit.navShortcutsShown, ['home', 'progress', 'exercises']);
    expect(fit.navShortcutsCustom, isFalse);
  });

  Map<String, dynamic> backup() => Store.decodeState(fit.exportJson());

  test('setNavShortcuts saves valid unique entries and omits default from backup', () {
    expect(backup().containsKey('navShortcuts'), isFalse);

    fit.setNavShortcuts(['routines', 'tools', 'routines', 'unknown', 'history']);
    expect(fit.navShortcuts, ['routines', 'tools', 'history']);
    expect(fit.navShortcutsCustom, isTrue);
    expect(backup()['navShortcuts'], ['routines', 'tools', 'history']);

    fit.resetNavShortcuts();
    expect(fit.navShortcuts, kDefaultNavShortcuts);
    expect(fit.navShortcutsCustom, isFalse);
    expect(backup().containsKey('navShortcuts'), isFalse);
  });

  test('setNavShortcutAt swaps duplicates without losing entries', () {
    fit.setNavShortcutAt(0, 'progress');
    expect(fit.navShortcutsShown, ['progress', 'home', 'exercises']);

    fit.setNavShortcutAt(2, 'tools');
    expect(fit.navShortcutsShown, ['progress', 'home', 'tools']);
  });

  test('legacy and malformed backup values fall back safely', () {
    final legacy = backup()..remove('navShortcuts');
    fit.applyBackup(legacy);
    expect(fit.navShortcutsShown, kDefaultNavShortcuts);

    final invalid = backup()..['navShortcuts'] = ['nope', 42, null];
    fit.applyBackup(invalid);
    expect(fit.navShortcutsShown, kDefaultNavShortcuts);

    final partial = backup()..['navShortcuts'] = ['history', 'history', 'bad'];
    fit.applyBackup(partial);
    expect(fit.navShortcuts, ['history']);
    expect(fit.navShortcutsShown, ['history', 'home', 'progress']);
  });

  test('feature gating filters navShortcutsShown non-destructively', () {
    fit.setNavShortcuts(['nutrition', 'passes', 'awards']);
    expect(fit.navShortcutsShown, ['nutrition', 'passes', 'awards']);

    fit.setNutritionBeta(false);
    fit.togglePass();
    fit.toggleGamification();
    expect(fit.navShortcuts, ['nutrition', 'passes', 'awards']);
    expect(fit.navShortcutsShown, ['home', 'progress', 'exercises']);
    expect(fit.availableNavDestinations, isNot(contains('nutrition')));
    expect(fit.availableNavDestinations, isNot(contains('passes')));
    expect(fit.availableNavDestinations, isNot(contains('awards')));

    fit.setNutritionBeta(true);
    fit.togglePass();
    fit.toggleGamification();
    expect(fit.navShortcutsShown, ['nutrition', 'passes', 'awards']);
  });

  test('recovery and routes gating restores saved shortcuts', () {
    fit.setNavShortcuts(['recovery', 'routes', 'tools']);
    fit.setRecoveryOn(false);
    fit.setRoutesOn(false);
    expect(fit.navShortcuts, ['recovery', 'routes', 'tools']);
    expect(fit.navShortcutsShown, ['tools', 'home', 'progress']);

    fit.setRecoveryOn(true);
    fit.setRoutesOn(true);
    expect(fit.navShortcutsShown, ['recovery', 'routes', 'tools']);
  });

  test('pinned shortcuts switch cleanly without growing the route stack', () {
    fit.setNavShortcuts(['history', 'tools', 'routines']);
    fit.goNavShortcut('history');
    expect(fit.route, 'history');
    expect(fit.routeDepth, 0);
    expect(fit.showNav, isTrue);

    fit.goNavShortcut('tools');
    expect(fit.route, 'tools');
    expect(fit.routeDepth, 0);
    expect(fit.showNav, isTrue);

    fit.goNavShortcut('history');
    expect(fit.route, 'history');
    expect(fit.routeDepth, 0);

    fit.goHome();
    fit.goRoutines();
    expect(fit.route, 'routines');
    expect(fit.routeDepth, 1);
    fit.backFromRoutines();
    expect(fit.route, 'home');
  });

  test('unpinned secondary routes hide nav bar when pushed', () {
    fit.goHome();
    fit.goTools();
    expect(fit.showNav, isFalse);
    fit.goMoments();
    expect(fit.showNav, isFalse);
    fit.setNavShortcutAt(2, 'moments');
    fit.goNavShortcut('moments');
    expect(fit.showNav, isTrue);
    fit.goHome();
    expect(fit.showNav, isTrue);
  });

  test('resetAllData resets navShortcuts to default', () {
    fit.setNavShortcuts(['measures', 'notes', 'settings']);
    fit.resetAllData();
    expect(fit.navShortcuts, kDefaultNavShortcuts);
    expect(fit.navShortcutsCustom, isFalse);
  });

  test('persists navShortcuts across reload', () async {
    fit.setNavShortcuts(['routines', 'nutrition', 'settings']);
    fit.persistNow();
    fit.navShortcuts = List.of(kDefaultNavShortcuts);
    fit.loadFromStore();
    expect(fit.navShortcuts, ['routines', 'nutrition', 'settings']);
  });

  test('goNavShortcut clears stale notes, history, and moments filters', () {
    fit.setNavShortcuts(['notes', 'history', 'moments']);

    fit.noteScope = 'ex1';
    fit.noteFolderScope = 'f1';
    fit.notesAllView = false;
    fit.goNavShortcut('notes');
    expect(fit.route, 'notes');
    expect(fit.noteScope, isEmpty);
    expect(fit.noteFolderScope, isEmpty);
    expect(fit.noteFilter, isNull);
    expect(fit.notesAllView, isTrue);

    fit.historyMonth = DateTime(2024, 1);
    fit.goNavShortcut('history');
    expect(fit.historyMonth, DateTime(todayDate().year, todayDate().month));

    fit.momentPicks.add('shot.jpg');
    fit.goNavShortcut('moments');
    expect(fit.momentPicks, isEmpty);
  });

  test('navMoreOrder and navMoreHidden default, persist, sanitize, and omit defaults on export', () {
    expect(fit.navMoreOrder, kDefaultNavMoreOrder);
    expect(fit.navMoreHidden, isEmpty);
    expect(fit.navCustom, isFalse);
    expect(backup().containsKey('navMoreOrder'), isFalse);
    expect(backup().containsKey('navMoreHidden'), isFalse);

    fit.setNavMoreOrder(['tools', 'history', 'tools', 'bogus']);
    expect(fit.navMoreOrder.take(2), ['tools', 'history']);
    expect(fit.navMoreOrder.length, kDefaultNavMoreOrder.length);
    expect(fit.navMoreOrderCustom, isTrue);

    fit.setNavMoreHidden(['notes', 'settings', 'preferences', 'bogus', 'notes']);
    expect(fit.navMoreHidden, ['notes']);
    expect(fit.navMoreHiddenCustom, isTrue);
    expect(fit.navMoreShown, isNot(contains('notes')));
    expect(fit.navMoreShown, contains('settings'));
    expect(fit.navMoreShown, contains('preferences'));
    expect(fit.navMoreHiddenShown, ['notes']);

    expect(backup()['navMoreOrder'], fit.navMoreOrder);
    expect(backup()['navMoreHidden'], ['notes']);

    fit.persistNow();
    fit.navMoreOrder = List.of(kDefaultNavMoreOrder);
    fit.navMoreHidden = [];
    fit.loadFromStore();
    expect(fit.navMoreOrder.take(2), ['tools', 'history']);
    expect(fit.navMoreHidden, ['notes']);

    fit.resetNavShortcuts();
    expect(fit.navMoreOrder, kDefaultNavMoreOrder);
    expect(fit.navMoreHidden, isEmpty);
    expect(fit.navCustom, isFalse);
    expect(backup().containsKey('navMoreOrder'), isFalse);
    expect(backup().containsKey('navMoreHidden'), isFalse);
  });

  test('legacy and malformed More backup values cannot hide Profile or Settings', () {
    final legacy = backup()
      ..remove('navMoreOrder')
      ..remove('navMoreHidden');
    fit.applyBackup(legacy);
    expect(fit.navMoreOrder, kDefaultNavMoreOrder);
    expect(fit.navMoreHidden, isEmpty);

    final bad = backup()
      ..['navMoreOrder'] = ['unknown', 7, null, 'routines']
      ..['navMoreHidden'] = ['settings', 'preferences', 'awards', 'awards', 'invalid'];
    fit.applyBackup(bad);
    expect(fit.navMoreOrder.first, 'routines');
    expect(fit.navMoreOrder.length, kDefaultNavMoreOrder.length);
    expect(fit.navMoreHidden, ['awards']);
    expect(fit.navMoreShown, contains('settings'));
    expect(fit.navMoreShown, contains('preferences'));
  });

  test('feature gating filters navMoreShown and navMoreHiddenShown non-destructively', () {
    fit.setNavMoreHidden(['nutrition', 'passes', 'recovery', 'routes', 'awards']);
    fit.setNutritionBeta(false);
    fit.togglePass();
    fit.setRecoveryOn(false);
    fit.setRoutesOn(false);
    fit.toggleGamification();

    expect(fit.navMoreHidden, ['nutrition', 'passes', 'recovery', 'routes', 'awards']);
    expect(fit.navMoreHiddenShown, isEmpty);
    expect(fit.navMoreShown, isNot(contains('nutrition')));

    fit.setNutritionBeta(true);
    fit.togglePass();
    fit.setRecoveryOn(true);
    fit.setRoutesOn(true);
    fit.toggleGamification();

    expect(fit.navMoreHiddenShown, ['nutrition', 'passes', 'recovery', 'routes', 'awards']);
  });

  test('resetAllData resets navMoreOrder and navMoreHidden', () {
    fit.setNavMoreOrder(['awards', 'history']);
    fit.setNavMoreHidden(['moments', 'tools']);
    fit.resetAllData();
    expect(fit.navMoreOrder, kDefaultNavMoreOrder);
    expect(fit.navMoreHidden, isEmpty);
    expect(fit.navCustom, isFalse);
  });

  test('goNavShortcut ignores non-pinnable action ids', () {
    fit.goHome();
    fit.goNavShortcut('weight');
    expect(fit.route, 'home');
    fit.goNavShortcut('preferences');
    expect(fit.route, 'home');
  });
}
