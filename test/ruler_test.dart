import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/rolling_text.dart';
import 'package:gymmane/widgets/ruler_picker.dart';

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

  group('tocar la regla', () {
    Future<List<double>> open(WidgetTester tester, {Axis axis = Axis.horizontal, double value = 27.5}) async {
      final seen = <double>[];
      var now = value;
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Center(
          child: SizedBox(
            width: axis == Axis.horizontal ? 330 : 130,
            child: StatefulBuilder(
              builder: (context, set) => RulerPicker(
                value: now,
                min: 0,
                max: 300,
                step: 0.5,
                axis: axis,
                height: axis == Axis.horizontal ? 86 : 300,
                onChanged: (v) => set(() {
                  now = v;
                  seen.add(v);
                }),
              ),
            ),
          ),
        ),
      ));
      return seen;
    }

    double offset(WidgetTester tester) =>
        tester.state<ScrollableState>(find.byType(Scrollable)).position.pixels;

    testWidgets('una marca la deja en el centro', (tester) async {
      final seen = await open(tester);
      final top = tester.getRect(find.byType(RulerPicker)).topCenter;
      await tester.tapAt(top + const Offset(-44, 10));
      await tester.pumpAndSettle();
      expect(seen, [25.5]);
      expect(offset(tester), 51 * 11);

      await tester.tapAt(top + const Offset(0, 10));
      await tester.pumpAndSettle();
      expect(seen, [25.5]);
    });

    testWidgets('un número va a ese número aunque no se acierte en el centro', (tester) async {
      final seen = await open(tester);
      await tester.tapAt(tester.getCenter(find.text('30')) + const Offset(9, 0));
      await tester.pumpAndSettle();
      expect(seen, [30]);
      await tester.tapAt(tester.getCenter(find.text('25')) - const Offset(9, 0));
      await tester.pumpAndSettle();
      expect(seen, [30, 25]);
    });

    testWidgets('dos toques seguidos acaban en el segundo', (tester) async {
      final seen = await open(tester);
      final top = tester.getRect(find.byType(RulerPicker)).topCenter;
      await tester.tapAt(top + const Offset(66, 10));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tapAt(top + const Offset(66, 10));
      await tester.pumpAndSettle();
      expect(seen.last, greaterThan(30.5));
      expect(seen.last, offset(tester) / 11 * 0.5);
    });

    testWidgets('en vertical también', (tester) async {
      final seen = await open(tester, axis: Axis.vertical);
      await tester.tapAt(tester.getCenter(find.text('30')));
      await tester.pumpAndSettle();
      expect(seen, [30]);
    });

    testWidgets('en los extremos no se sale', (tester) async {
      final seen = await open(tester, value: 1);
      await tester.tapAt(tester.getRect(find.byType(RulerPicker)).topLeft + const Offset(40, 10));
      await tester.pumpAndSettle();
      expect(seen, [0]);
      expect(offset(tester), 0);
    });

    testWidgets('deslizar sigue igual y un toque para frenar no salta', (tester) async {
      final seen = await open(tester, value: 100);
      await tester.drag(find.byType(RulerPicker), const Offset(-60, 0));
      await tester.pumpAndSettle();
      expect(seen.last, greaterThan(100));

      await tester.fling(find.byType(RulerPicker), const Offset(-120, 0), 1500);
      await tester.pump(const Duration(milliseconds: 60));
      final before = offset(tester);
      await tester.tapAt(tester.getRect(find.byType(RulerPicker)).topLeft + const Offset(30, 10));
      await tester.pumpAndSettle();
      expect(offset(tester), greaterThan(before - 12));
      expect(seen.last, offset(tester) / 11 * 0.5);
    });
  });
}
