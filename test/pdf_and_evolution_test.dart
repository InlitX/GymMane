import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/report_doc.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/plan_pdf.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/body_map.dart';
import 'package:gymmane/widgets/pdf_preview.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.startCountdown = false;
    setAppLanguage('en');
  });

  Future<void> frames(WidgetTester tester, [int n = 14]) async {
    for (var i = 0; i < n; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
  }

  void train(int days) {
    final id = fit.createRoutine('Push');
    fit.toggleRoutineExercise(id, 'EIeI8Vf');
    for (var i = 0; i < days; i++) {
      fit.startRoutine(fit.routines.firstWhere((r) => r.id == id), on: shiftDays(todayDate(), -i));
      fit.session!.exercises.first.sets.first.weight = 60;
      fit.toggleSet(0, 0);
      fit.finishSession();
      fit.saveAndExit();
    }
  }

  testWidgets('the PDF is shown before sharing, and the file is the same one', (tester) async {
    tester.view.physicalSize = const Size(784, 1740);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    train(30);
    final range = fit.rangeReport(shiftDays(todayDate(), -29), todayDate());
    late PdfDraft draft;
    String? shared;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('miguelruivo.flutter.plugins.filepicker'), (call) async {
      shared = (call.arguments as Map)['fileName'] as String?;
      return '/tmp/x.pdf';
    });
    await tester.runAsync(() async => draft = await draftReportPdf(range, kind: ReportKind.training));
    expect(draft.pages, greaterThan(1));
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: PdfPreview(make: () async => draft)));
    await frames(tester);
    expect(find.text('1 / ${draft.pages}'), findsOneWidget);
    final viewer = find.byType(InteractiveViewer);
    await tester.drag(viewer, const Offset(0, -700));
    await frames(tester);
    expect(find.text('1 / ${draft.pages}'), findsNothing);
    expect(tester.takeException(), isNull);
    final bytes = await tester.runAsync(draft.bytes);
    expect(String.fromCharCodes(bytes!.take(5)), '%PDF-');
    expect(await tester.runAsync(draft.bytes), same(bytes));
    expect(draft.name, endsWith('.pdf'));
    await tester.pumpWidget(const SizedBox());
    expect(shared, isNull);
  });

  testWidgets('evolution shows the body and stops asking for photos when the body is chosen', (tester) async {
    tester.view.physicalSize = const Size(784, 8000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    train(3);
    Future<void> open() async {
      fit.resetRoute('progress');
      await tester.pumpWidget(const GymManeApp());
      await frames(tester, 20);
    }

    await open();
    expect(find.text(t.setupPhoto), findsOneWidget);
    expect(find.text(t.timeline), findsNothing);
    final bodies = find.byType(BodyHeatArt).evaluate().length;
    fit.setBodyTimeline(true);
    await frames(tester, 20);
    expect(find.text(t.timeline), findsOneWidget);
    expect(find.text(t.timelineHint), findsNothing);
    expect(find.text(t.setupPhoto), findsNothing);
    expect(find.byType(BodyHeatArt).evaluate().length, bodies + 1);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 1));
  });

  testWidgets('a list that hides only a little still fades out completely', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Center(
        child: SizedBox(height: 300, child: SheetScroll(child: SizedBox(height: 312, width: 200))),
      ),
    ));
    await tester.pump();
    await tester.pump();
    expect(find.byType(ShaderMask), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
