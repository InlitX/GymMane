import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/gym_pass.dart';
import 'package:gymmane/screens/gym_pass_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _shots = String.fromEnvironment('shots');
final _edge = GlobalKey();
final _card = find.byKey(const ValueKey('pass-code'));

Future<void> _shoot(WidgetTester tester, String name) async {
  if (_shots.isEmpty) return;
  await tester.runAsync(() async {
    final image = await (_edge.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage();
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$_shots/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

Future<void> _open(WidgetTester tester) async {
  await tester.pumpWidget(RepaintBoundary(
    key: _edge,
    child: MaterialApp(
      theme: AppTheme.dark,
      home: Builder(
        builder: (context) => Center(
          child: TextButton(onPressed: () => showGymPass(context, fit.gymPasses.single), child: const Text('abrir')),
        ),
      ),
    ),
  ));
  await tester.tap(find.text('abrir'));
  await tester.pumpAndSettle();
}

Future<void> _close(WidgetTester tester) async {
  await tester.tapAt(const Offset(5, 400));
  await tester.pumpAndSettle();
  expect(_card, findsNothing);
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    setAppLanguage('es');
    fit.resetAllData();
  });

  test('el sitio del código se guarda con el pase', () {
    const p = GymPass(id: 'a', name: 'Gym', code: '123', spot: -0.5);
    expect(GymPass.fromJson(p.toJson()).spot, -0.5);
    expect(p.copyWith(name: 'Otro').spot, -0.5);
    expect(const GymPass(id: 'a', name: 'Gym', code: '123').toJson().containsKey('s'), isFalse);
    expect(GymPass.fromJson({'id': 'a', 'c': '1', 's': 9}).spot, 1);
  });

  testWidgets('el pase se cierra sin error aunque no se haya movido', (tester) async {
    fit.addGymPass(name: 'Gimnasio', code: '123', format: PassFormat.qr);
    await _open(tester);
    await tester.pumpWidget(const SizedBox());
    expect(tester.takeException(), isNull);
    await tester.pump(const Duration(seconds: 1));
  });

  for (final format in [PassFormat.qr, PassFormat.code128]) {
    testWidgets('el código se arrastra arriba y abajo y se queda donde lo dejas (${format.name}) #703', (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      tester.view.padding = const FakeViewPadding(top: 32, bottom: 20);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final font = FontLoader('Nunito');
      for (final cut in ['Regular', 'SemiBold', 'Bold', 'ExtraBold']) {
        font.addFont(rootBundle.load('assets/fonts/Nunito-$cut.ttf'));
      }
      await font.load();
      fit.addGymPass(name: 'Gimnasio del barrio', code: 'BF22108834', format: format);

      await _open(tester);
      final middle = tester.getRect(_card);
      expect(find.text(t.gymPassMoveHint), findsOneWidget);
      await _shoot(tester, '${format.name}-centro');

      await tester.drag(_card, const Offset(0, -28));
      await tester.pumpAndSettle();
      expect(tester.getRect(_card).top, closeTo(middle.top, 0.5), reason: 'cerca del centro vuelve al centro');

      await tester.drag(_card, const Offset(0, -900));
      await tester.pumpAndSettle();
      expect(tester.getRect(_card).top, closeTo(32, 0.5));
      expect(fit.gymPasses.single.spot, -1);
      await _shoot(tester, '${format.name}-arriba');
      await _close(tester);

      await _open(tester);
      expect(tester.getRect(_card).top, closeTo(32, 0.5), reason: 'se acuerda');
      expect(find.text(t.gymPassMoveHint), findsNothing, reason: 'ya sabe moverlo');
      await tester.drag(_card, const Offset(0, 1500));
      await tester.pumpAndSettle();
      expect(tester.getRect(_card).bottom, closeTo(760, 0.5));
      await _shoot(tester, '${format.name}-abajo');
      await _close(tester);
      expect(fit.gymPasses.single.spot, 1);
    });
  }
}
