import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/ui_kit.dart';

void main() {
  for (final direction in TextDirection.values) {
    testWidgets('la opción elegida queda resaltada también en ${direction.name}', (tester) async {
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Directionality(
          textDirection: direction,
          child: Center(
            child: SegToggle([
              SegOption('Uno', true, () {}),
              SegOption('Dos', false, () {}),
            ]),
          ),
        ),
      ));
      final mark = tester.getRect(find.descendant(of: find.byType(FractionallySizedBox), matching: find.byType(DecoratedBox)));
      expect(mark.contains(tester.getCenter(find.text('Uno'))), isTrue);
      expect(mark.contains(tester.getCenter(find.text('Dos'))), isFalse);
    });
  }
}
