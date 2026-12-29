import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/health_steps.dart';
import 'package:gymmane/services/host.dart';
import 'package:gymmane/services/steps_widget.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Map<String, String> values() => StepsWidget.values(day: GymColors.light, night: GymColors.dark);

  setUp(() {
    setAppLanguage('es');
    fit.stepsOn = true;
    fit.stepsGoal = 8000;
    fit.stepsLiveAsked = false;
    fit.stepsReadAt = null;
    fit.stepsByDay.clear();
  });
  tearDown(() {
    setAppLanguage('en');
    fit.stepsOn = false;
    fit.stepsAccess = HealthAccess.unsupported;
  });

  test('sin haber leído los pasos no pisa lo que ya leyó el widget', () {
    expect(values().containsKey('steps_days'), isFalse);
    expect(values().containsKey('steps_at'), isFalse);
  });

  test('manda los siete días con su fecha, la meta en su idioma y seis colores por tema', () {
    final today = todayDate();
    fit.stepsReadAt = DateTime.now();
    fit.stepsByDay['${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}'] = 5230;
    final v = values();
    final days = v['steps_days']!.split(',');
    expect(days, hasLength(7));
    expect(days.last, matches(RegExp(r'^\d{4}-\d\d-\d\d=5230$')));
    expect(v['steps_of'], 'de 8.000');
    expect(v['steps_names']!.split(','), hasLength(7));
    expect(v['steps_rtl'], '0');
    expect(v['steps_tones']!.split(','), hasLength(6));
    expect(v['steps_tones'], isNot(v['steps_tones_night']));
    expect(v['steps_tones']!.split(',').first, '#${const Color(0xFF211B15).toARGB32().toRadixString(16).toUpperCase()}');
  });

  test('en árabe el rastro va al revés', () {
    setAppLanguage('ar');
    expect(values()['steps_rtl'], '1');
  });

  test('el permiso en segundo plano se pide una sola vez al tocar el widget', () async {
    if (!onAndroid) return;
    final asked = <bool>[];
    const channel = MethodChannel('gymmane/health');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method != 'stepsBackground') return null;
      asked.add((call.arguments as Map)['ask'] as bool);
      return false;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    fit.stepsAccess = HealthAccess.granted;
    await fit.allowLiveSteps();
    await fit.allowLiveSteps();
    expect(asked, [false, true]);
    await fit.allowLiveSteps(again: true);
    expect(asked, [false, true, false, true]);
  });
}
