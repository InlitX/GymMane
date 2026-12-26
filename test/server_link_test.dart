import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/note.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/server/server_link.dart';
import 'package:gymmane/services/server/transport.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final link = ServerLink.instance;
  var rev = 0;
  var stored = '';

  Future<Reply> server(String method, String path, {Uint8List? body, Map<String, String> headers = const {}}) async {
    Reply json(int status, Object v) => Reply(status, Uint8List.fromList(utf8.encode(jsonEncode(v))), const {});
    if (path == 'api/rev') return json(200, {'rev': rev});
    if (method == 'PUT') {
      if (headers['x-gymmane-base-rev'] != '$rev') return json(409, {'rev': rev});
      stored = utf8.decode(body!);
      return json(200, {'rev': ++rev});
    }
    return Reply(200, Uint8List.fromList(utf8.encode(stored)), {'x-gymmane-rev': '$rev'});
  }

  Set<String> onServer() => {for (final n in (jsonDecode(stored) as Map)['notes'] as List) (n as Map)['id'] as String};
  Set<String> onApp() => {for (final n in fit.notes) n.id};

  GymNote note(String id) => GymNote(
      id: id,
      exerciseId: '',
      date: DateTime(2026, 12, 20),
      kind: NoteKind.values.first,
      text: id,
      createdAt: DateTime(2026, 12, 20));

  void otherDeviceAdds(String id) {
    final state = jsonDecode(stored) as Map<String, dynamic>;
    (state['notes'] as List).add(note(id).toJson());
    stored = jsonEncode(state);
    rev++;
  }

  void write(String id) {
    fit.notes.add(note(id));
    fit.persistNow();
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.notes.clear();
    link
      ..send = server
      ..available = true
      ..onRemote = (text, {required conflict, required fromPhone}) => fit.applyBackup(Store.decodeState(text));
    write('n1');
    await pumpEventQueue();
    expect(onServer(), {'n1'});
  });

  tearDown(() {
    link
      ..available = false
      ..onRemote = null;
    fit.route = 'home';
    fit.session = null;
  });

  test('a save that arrives late joins the other device instead of being dropped', () async {
    otherDeviceAdds('other');
    write('mine');
    await pumpEventQueue();
    expect(onServer(), {'n1', 'other', 'mine'});
    expect(onApp(), {'n1', 'other', 'mine'});
  });

  test('saving during a workout keeps what another device added', () async {
    fit.sessionPicks
      ..clear()
      ..add(fit.allExercises.first.id);
    fit.startSession();
    expect(fit.isSessionActive, isTrue);
    fit.persistNow();
    await pumpEventQueue();
    otherDeviceAdds('other');
    await link.check();
    write('mine');
    await pumpEventQueue();
    expect(onServer(), {'n1', 'other', 'mine'});
    expect(onApp(), {'n1', 'mine'});
    fit.session = null;
    fit.route = 'home';
    await link.check();
    await pumpEventQueue();
    expect(onApp(), {'n1', 'other', 'mine'});
    expect(onServer(), {'n1', 'other', 'mine'});
  });

  test('a note deleted here stays deleted when another device saved first', () async {
    otherDeviceAdds('other');
    fit.notes.removeWhere((n) => n.id == 'n1');
    fit.persistNow();
    await pumpEventQueue();
    expect(onServer(), {'other'});
    expect(onApp(), {'other'});
  });
}
