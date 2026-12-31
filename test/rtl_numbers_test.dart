import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/widgets/rolling_text.dart';
import 'package:gymmane/widgets/ui_kit.dart';

void main() {
  Future<void> rtl(WidgetTester tester, Widget child) async {
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(extensions: const [GymColors.dark]),
      home: Directionality(textDirection: TextDirection.rtl, child: Scaffold(body: Center(child: child))),
    ));
    await tester.pump(const Duration(seconds: 1));
  }

  double x(WidgetTester tester, String text) => tester.getTopLeft(find.text(text).first).dx;

  testWidgets('el reloj sigue de izquierda a derecha en árabe', (tester) async {
    Future<List<int>> pixels(TextDirection direction) async {
      final key = GlobalKey();
      await tester.pumpWidget(Directionality(
        textDirection: direction,
        child: Center(
          child: RepaintBoundary(
            key: key,
            child: const RollingText('1234 5', style: TextStyle(fontSize: 20, fontFamily: 'Nunito')),
          ),
        ),
      ));
      return (await tester.runAsync(() async {
        final image = await (key.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage();
        return (await image.toByteData())!.buffer.asUint8List().toList();
      }))!;
    }

    await tester.runAsync(() async {
      final font = FontLoader('Nunito')
        ..addFont(File('assets/fonts/Nunito-Bold.ttf').readAsBytes().then((b) => ByteData.view(b.buffer)));
      await font.load();
    });
    final normal = await pixels(TextDirection.ltr);
    expect(normal.any((b) => b != 0), isTrue);
    expect(await pixels(TextDirection.rtl), normal);
  });

  testWidgets('el contador con signos mas y menos no se invierte en árabe', (tester) async {
    await rtl(tester, StepperControl(value: '60', onDec: () {}, onInc: () {}));
    final number = tester.getCenter(find.byType(RollingText)).dx;
    expect(x(tester, '–'), lessThan(number));
    expect(number, lessThan(x(tester, '+')));
  });

  testWidgets('Ltr deja la cifra antes que la unidad', (tester) async {
    await rtl(
      tester,
      const Ltr(
        child: Row(mainAxisSize: MainAxisSize.min, children: [Text('60'), SizedBox(width: 4), Text('kg')]),
      ),
    );
    expect(x(tester, '60'), lessThan(x(tester, 'kg')));
  });
}
