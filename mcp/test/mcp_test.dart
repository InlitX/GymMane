import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:gymmane_mcp/gymmane_mcp.dart';
import 'package:test/test.dart';

final _now = DateTime(2026, 12, 4, 20);

Map<String, dynamic> _session(DateTime d, String name, List<Map<String, dynamic>> sets, {String muscle = 'chest'}) => {
      'd': d.toIso8601String(),
      'dur': 3600,
      'n': 'Push',
      'sl': 4,
      'ex': [
        {'id': name.toLowerCase(), 'n': name, 'p': muscle, 's': sets},
      ],
    };

Map<String, dynamic> _state({List<Map<String, dynamic>>? sessions, String units = 'kg'}) => {
      'units': units,
      'profile': {'name': 'Alex', 'sex': 'male', 'born': 1996, 'h': 180, 'w': 80, 'goal': 2},
      'bodyweight': [
        {'d': DateTime(2026, 11, 20).toIso8601String(), 'kg': 81.0},
        {'d': DateTime(2026, 12, 3).toIso8601String(), 'kg': 80.2},
      ],
      'sessions': sessions ??
          [
            _session(DateTime(2026, 12, 3, 18), 'Bench Press', [
              {'r': 10, 'w': 40, 'k': 1},
              {'r': 8, 'w': 80},
              {'r': 6, 'w': 85, 'e': 9},
            ]),
            _session(DateTime(2026, 12, 1, 18), 'Bench Press', [
              {'r': 8, 'w': 77.5},
            ]),
            _session(DateTime(2026, 11, 26, 18), 'Treadmill Run', [
              {'r': 0, 'w': 0, 't': 1800, 'km': 5.2},
            ], muscle: 'cardio'),
            _session(DateTime(2026, 11, 24, 18), 'Bench Press', [
              {'r': 5, 'w': 80},
            ]),
          ],
    };

List<int> _zip(Map<String, dynamic> state) =>
    ZipEncoder().encode(Archive()..addFile(ArchiveFile.string('gymmane.json', jsonEncode(state))));

void main() {
  late Directory dir;

  setUp(() => dir = Directory.systemTemp.createTempSync('gymmane_mcp'));
  tearDown(() => dir.deleteSync(recursive: true));

  GymManeMcp server(DataSource source) => GymManeMcp(source, clock: () => _now);

  Future<String> call(GymManeMcp mcp, String tool, [Map<String, Object?> args = const {}]) async {
    final reply = await mcp.handle({
      'jsonrpc': '2.0',
      'id': 1,
      'method': 'tools/call',
      'params': {'name': tool, 'arguments': args},
    });
    final result = reply!['result'] as Map;
    return ((result['content'] as List).single as Map)['text'] as String;
  }

  test('the handshake answers with the asked version and lists read-only tools', () async {
    final mcp = server(DataSource(SourceKind.state, '${dir.path}/state.json'));
    final init = await mcp.handle({
      'jsonrpc': '2.0',
      'id': 0,
      'method': 'initialize',
      'params': {'protocolVersion': '2025-03-26', 'capabilities': {}},
    });
    expect((init!['result'] as Map)['protocolVersion'], '2025-03-26');
    expect(await mcp.handle({'jsonrpc': '2.0', 'method': 'notifications/initialized'}), isNull);
    final list = await mcp.handle({'jsonrpc': '2.0', 'id': 2, 'method': 'tools/list'});
    final tools = ((list!['result'] as Map)['tools'] as List).cast<Map>();
    expect(tools.map((t) => t['name']), contains('list_workouts'));
    expect(tools.every((t) => (t['annotations'] as Map)['readOnlyHint'] == true), isTrue);
    final unknown = await mcp.handle({'jsonrpc': '2.0', 'id': 3, 'method': 'resources/list'});
    expect((unknown!['error'] as Map)['code'], -32601);
  });

  test('workouts, history and records read the state file', () async {
    File('${dir.path}/state.json').writeAsStringSync(jsonEncode(_state()));
    final mcp = server(DataSource(SourceKind.state, '${dir.path}/state.json'));
    final overview = await call(mcp, 'get_overview');
    expect(overview, contains('Age: 30'));
    expect(overview, contains('Body weight: 80.2 kg'));
    expect(overview, contains('2 in the last 7 days'));
    expect(overview, contains('Last workout: 2026-12-03 Thu (yesterday)'));
    final week = await call(mcp, 'list_workouts');
    expect(week, contains('Bench Press: 10×40 (warm-up), 8×80, 6×85 @RPE 9'));
    expect(week, isNot(contains('Treadmill')));
    final month = await call(mcp, 'list_workouts', {'days': 30});
    expect(month, contains('Treadmill Run: 5.2 km in 30:00'));
    final history = await call(mcp, 'exercise_history', {'exercise': 'bench'});
    expect(history.split('\n'), hasLength(4));
    expect(history, contains('est. 1RM 102 kg'));
    final records = await call(mcp, 'personal_records');
    expect(records, startsWith('Bench Press: heaviest 6×85 kg (2026-12-03 Thu)'));
    final weeks = await call(mcp, 'weekly_summary', {'weeks': 2});
    expect(weeks.split('\n').first, startsWith('Week of 2026-11-30 Mon · 2 workouts'));
    expect(await call(mcp, 'body_weight'), contains('Change: -0.8 kg'));
  });

  test('pounds are shown when the user picked pounds', () async {
    File('${dir.path}/state.json').writeAsStringSync(jsonEncode(_state(units: 'lb')));
    final mcp = server(DataSource(SourceKind.state, '${dir.path}/state.json'));
    expect(await call(mcp, 'list_workouts'), contains('8×176.4'));
  });

  test('the sync folder merges the newest backup of every device', () async {
    final phone = _state(sessions: [
      _session(DateTime(2026, 12, 3, 18), 'Bench Press', [
        {'r': 8, 'w': 80},
      ]),
    ]);
    final tablet = _state(sessions: [
      _session(DateTime(2026, 12, 2, 9), 'Squat', [
        {'r': 5, 'w': 100},
      ], muscle: 'quads'),
    ]);
    File('${dir.path}/gymmane-auto-abcdef-2026-12-01-100000.zip').writeAsBytesSync(_zip(_state(sessions: [])));
    File('${dir.path}/gymmane-auto-abcdef-2026-12-03-200000.zip').writeAsBytesSync(_zip(phone));
    File('${dir.path}/gymmane-auto-ghijkl-2026-12-02-100000.zip').writeAsBytesSync(_zip(tablet));
    final mcp = server(DataSource(SourceKind.sync, dir.path));
    final text = await call(mcp, 'list_workouts');
    expect(text, contains('Bench Press'));
    expect(text, contains('Squat'));
  });

  test('a missing source is a tool error, not a crash', () async {
    final mcp = server(DataSource(SourceKind.sync, '${dir.path}/nope'));
    final reply = await mcp.handle({
      'jsonrpc': '2.0',
      'id': 1,
      'method': 'tools/call',
      'params': {'name': 'get_overview'},
    });
    expect((reply!['result'] as Map)['isError'], isTrue);
  });

  test('a backup zip works and stdio answers one line per request', () async {
    final file = File('${dir.path}/backup.zip')..writeAsBytesSync(_zip(_state()));
    final mcp = server(DataSource(SourceKind.backup, file.path));
    final lines = <String>[];
    final input = Stream.value(utf8.encode('${jsonEncode({'jsonrpc': '2.0', 'id': 7, 'method': 'ping'})}\nnot json\n'));
    await mcp.serve(input, lines.add);
    expect(lines, hasLength(2));
    expect(jsonDecode(lines.first), {'jsonrpc': '2.0', 'id': 7, 'result': {}});
    expect((jsonDecode(lines.last) as Map)['error'], containsPair('code', -32700));
    expect(await call(mcp, 'personal_records'), contains('Bench Press'));
  });

  test('weeks add up across the change to winter time', () {
    final log = TrainingLog({
      'profile': {'goal': 1},
      'sessions': [
        for (final day in [19, 26, 33, 40]) _session(DateTime(2026, 10, day, 0, 30), 'Squat', [
          {'r': 5, 'w': 100},
        ]),
      ],
    }, now: DateTime(2026, 11, 10, 20));
    expect(log.goalStreak, 4);
    expect([for (final row in log.weeks(count: 4).split('\n')) row.split(' · ')[1]], List.filled(4, '1 workout'));
  });

  test('a broken state file is a tool error, not a crash', () async {
    final file = File('${dir.path}/state.json')..writeAsStringSync('{"units":');
    final mcp = server(DataSource(SourceKind.state, file.path));
    expect(await call(mcp, 'get_overview'), contains('Could not read'));
  });
}
