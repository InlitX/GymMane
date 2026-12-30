import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/screens/sticker_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/heavy_seed.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('la pegatina no corta la duración ni el volumen de un entreno largo', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
    final font = FontLoader('Nunito');
    for (final cut in ['Regular', 'Bold', 'ExtraBold', 'Black']) {
      font.addFont(rootBundle.load('assets/fonts/Nunito-$cut.ttf'));
    }
    await font.load();
    tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('gymmane/open'), (_) async => null);
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    seedHeavy(14);
    fit.resetRoute('home');
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    final s = fit.sessions.last;
    s.durationSec = 4680;
    showStickerEditor(tester.element(find.byType(Scaffold).first), s, prs: 10);
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
    for (final value in ['1:18:00', fit.volumeLabel(s.volume)]) {
      final drawn = tester
          .renderObjectList<RenderParagraph>(find.byType(RichText, skipOffstage: false))
          .where((p) => p.text.toPlainText() == value)
          .toList();
      expect(drawn, isNotEmpty);
      for (final p in drawn) {
        expect(p.didExceedMaxLines, isFalse, reason: '«$value» sale cortado');
      }
    }
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
