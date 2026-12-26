import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/note.dart';
import 'package:gymmane/screens/note_edit_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _host() => MaterialApp(
      theme: AppTheme.dark,
      home: AnimatedBuilder(
        animation: fit,
        builder: (_, _) => Scaffold(body: fit.route == 'note-edit' ? const NoteEditScreen() : const Text('fuera')),
      ),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    setAppLanguage('es');
    fit.notes.clear();
    fit.goNotes();
  });

  tearDown(() {
    fit.notes.clear();
    fit.persistNow();
  });

  Finder back() => find.descendant(of: find.byType(ScreenHeader), matching: find.byType(GestureDetector)).first;

  testWidgets('salir de una nota a medias pregunta antes de tirarla', (tester) async {
    fit.openNoteEditor();
    await tester.pumpWidget(_host());
    await tester.enterText(find.byType(TextField).first, 'agarre más cerrado');
    await tester.pump();
    await tester.tap(back());
    await tester.pumpAndSettle();
    expect(find.text(t.planDiscardTitle), findsOneWidget);
    await tester.tap(find.text(t.cancel));
    await tester.pumpAndSettle();
    expect(find.text('agarre más cerrado'), findsOneWidget);

    await tester.tap(back());
    await tester.pumpAndSettle();
    await tester.tap(find.text(titleCase(t.planDiscard)));
    await tester.pumpAndSettle();
    expect(find.text('fuera'), findsOneWidget);
    fit.persistNow();
  });

  testWidgets('sin cambios se sale sin preguntar', (tester) async {
    fit.saveNote(exerciseId: '', date: DateTime(2026, 3, 1), kind: NoteKind.note, text: 'hola');
    fit.openNoteEditor(id: fit.notes.single.id);
    await tester.pumpWidget(_host());
    await tester.pump();
    await tester.tap(back());
    await tester.pumpAndSettle();
    expect(find.text('fuera'), findsOneWidget);
    fit.persistNow();
  });

  testWidgets('la fecha se puede cambiar aunque la nota esté a más de un año', (tester) async {
    fit.openNoteEditor(date: DateTime(DateTime.now().year + 3, 1, 10));
    await tester.pumpWidget(_host());
    await tester.pump();
    await tester.tap(find.text(sentenceCase(t.noteDateLabel)));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(DatePickerDialog), findsOneWidget);
    fit.persistNow();
  });
}
