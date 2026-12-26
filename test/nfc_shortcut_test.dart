import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/nfc_sheet.dart';

void main() {
  for (final size in const [Size(320, 568), Size(390, 844)]) {
    testWidgets('the iPhone sticker sheet fits ${size.width.round()} wide', (tester) async {
      tester.view.physicalSize = size * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: const Scaffold(body: Align(alignment: Alignment.bottomCenter, child: NfcShortcutSheet())),
      ));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      expect(find.text(t.nfcIosStep3), findsOneWidget);
      await tester.ensureVisible(find.text(t.nfcIosOpen));
      expect(find.text(t.nfcIosTip), findsOneWidget);
    });
  }
}
