import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/rolling_text.dart';

void main() {
  testWidgets('la coma de un número grande se pinta entera', (tester) async {
    final bytes = File('assets/fonts/Nunito-ExtraBold.ttf').readAsBytesSync();
    final font = FontLoader(AppTheme.round)..addFont(Future.value(ByteData.sublistView(bytes)));
    await font.load();
    final key = GlobalKey();

    Future<int> lowestInk(Widget child) async {
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: RepaintBoundary(
            key: key,
            child: ColoredBox(
              color: const Color(0xFF000000),
              child: Padding(padding: const EdgeInsets.all(40), child: child),
            ),
          ),
        ),
      ));
      await tester.pumpAndSettle();
      final box = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      return (await tester.runAsync(() async {
        final image = await box.toImage();
        final data = (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;
        for (var y = image.height - 1; y >= 0; y--) {
          for (var x = 0; x < image.width; x++) {
            if (data.getUint8((y * image.width + x) * 4) > 100) return y;
          }
        }
        return -1;
      }))!;
    }

    for (final height in [1.0, 1.1, 1.2]) {
      final style = TextStyle(
          fontFamily: AppTheme.round,
          fontSize: 54,
          fontWeight: FontWeight.w800,
          color: const Color(0xFFFFFFFF),
          height: height);
      final digits = await lowestInk(RollingText('275', style: style));
      final comma = await lowestInk(RollingText('27,5', style: style));
      final plain = await lowestInk(Text('275', style: style));
      final plainComma = await lowestInk(Text('27,5', style: style));
      expect(comma - digits, plainComma - plain, reason: 'altura $height');
    }
  });
}
