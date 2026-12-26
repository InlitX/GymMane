import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/widgets/ui_kit.dart';

void main() {
  testWidgets('el contenido que encoge a media inercia no repinta durante el layout', (tester) async {
    final height = ValueNotifier(4000.0);
    addTearDown(height.dispose);
    await tester.pumpWidget(MaterialApp(
      home: SizedBox(
        height: 400,
        child: ScrollFade(
          child: SingleChildScrollView(
            child: ValueListenableBuilder(valueListenable: height, builder: (_, h, _) => SizedBox(height: h, width: 300)),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.fling(find.byType(SingleChildScrollView), const Offset(0, -300), 2500);
    await tester.pump(const Duration(milliseconds: 60));
    height.value = 200;
    await tester.pump(const Duration(milliseconds: 16));
    expect(tester.takeException(), isNull);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(ShaderMask), findsNothing);
  });
}
