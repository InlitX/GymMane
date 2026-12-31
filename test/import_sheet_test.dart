import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/import_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    setAppLanguage('es');
  });

  Future<List<String>> open(WidgetTester tester, Size size, double text, {bool rtl = false}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final log = <String>[];
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(text)),
        child: Directionality(textDirection: rtl ? TextDirection.rtl : TextDirection.ltr, child: child!),
      ),
      home: Builder(
        builder: (context) => Scaffold(
          backgroundColor: context.gc.bg,
          body: ImportCard(
            onTap: () => showImportSheet(context,
                onFile: () => log.add('file'), onPaste: () => log.add('paste'), onAsk: () => log.add('ask')),
          ),
        ),
      ),
    ));
    await tester.tap(find.text(t.importCardTitle));
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
    expect(tester.takeException(), isNull);
    return log;
  }

  testWidgets('the file button is there without scrolling', (tester) async {
    final log = await open(tester, const Size(392, 850), 1);
    expect(find.text(t.hevyPasteRow).hitTestable(), findsNothing);
    await tester.tap(find.text(t.chooseFile));
    await tester.pump(const Duration(milliseconds: 600));
    expect(log, ['file']);
  });

  for (final (name, size, text, rtl) in [
    ('small phone', const Size(320, 540), 1.0, false),
    ('large text', const Size(360, 740), 2.0, false),
    ('right to left', const Size(392, 850), 1.0, true),
  ]) {
    testWidgets('everything can be reached: $name', (tester) async {
      final log = await open(tester, size, text, rtl: rtl);
      await tester.dragUntilVisible(
          find.text(t.importAskApp).hitTestable(), find.byType(SingleChildScrollView), const Offset(0, -120));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(t.chooseFile), findsOneWidget);
      await tester.tap(find.text(t.hevyPasteRow));
      await tester.pump(const Duration(milliseconds: 600));
      expect(log, ['paste']);
      expect(tester.takeException(), isNull);
    });
  }
}
