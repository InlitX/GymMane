import 'dart:async';
import 'dart:convert';

import 'log.dart';
import 'source.dart';

const _versions = ['2025-06-18', '2025-03-26', '2024-11-05'];

class RpcError implements Exception {
  RpcError(this.code, this.message);

  final int code;
  final String message;
}

Map<String, Object?> _tool(String name, String description, Map<String, Object?> props) => {
      'name': name,
      'description': description,
      'inputSchema': {'type': 'object', 'properties': props},
      'annotations': {'readOnlyHint': true, 'openWorldHint': false},
    };

Map<String, Object?> _int(String description) => {'type': 'integer', 'minimum': 1, 'description': description};

final tools = [
  _tool('get_overview',
      'Who the user is (age, height, body weight, units), weekly goal, how many workouts lately, goal streak and the last workout.', {}),
  _tool('list_workouts', 'Workouts from the last days, newest first, with every exercise and set.', {
    'days': _int('How many days back to look. Default 7.'),
    'limit': _int('Most workouts to return. Default 20.'),
  }),
  _tool('exercise_history', 'Every logged session of one exercise, newest first, with sets, estimated 1RM and volume.', {
    'exercise': {'type': 'string', 'description': 'Exercise name or part of it, as logged in GymMane.'},
    'limit': _int('Most sessions to return. Default 20.'),
  }),
  _tool('personal_records', 'Heaviest set and best estimated 1RM for each exercise.', {
    'limit': _int('Most exercises to return, the most recently trained first. Default 30.'),
  }),
  _tool('weekly_summary', 'Workouts, minutes, sets, volume and most trained muscles per week.', {
    'weeks': _int('How many weeks, counting this one. Default 8.'),
  }),
  _tool('body_weight', 'Logged body weight over the last days and the change.', {
    'days': _int('How many days back to look. Default 90.'),
  }),
];

class GymManeMcp {
  GymManeMcp(this.source, {this.clock});

  final DataSource source;
  final DateTime Function()? clock;

  Future<Map<String, Object?>?> handle(Object? message) async {
    if (message is! Map) return _error(null, -32600, 'Invalid request');
    final id = message['id'];
    final method = message['method'];
    if (method is! String) return id == null ? null : _error(id, -32600, 'Invalid request');
    if (id == null) return null;
    try {
      final result = switch (method) {
        'initialize' => _initialize(message['params']),
        'ping' => <String, Object?>{},
        'tools/list' => {'tools': tools},
        'tools/call' => await _call(message['params']),
        _ => throw RpcError(-32601, 'Method not found: $method'),
      };
      return {'jsonrpc': '2.0', 'id': id, 'result': result};
    } on RpcError catch (e) {
      return _error(id, e.code, e.message);
    }
  }

  Map<String, Object?> _error(Object? id, int code, String message) => {
        'jsonrpc': '2.0',
        'id': id,
        'error': {'code': code, 'message': message},
      };

  Map<String, Object?> _initialize(Object? params) {
    final asked = params is Map ? params['protocolVersion'] : null;
    return {
      'protocolVersion': _versions.contains(asked) ? asked : _versions.first,
      'capabilities': {'tools': <String, Object?>{}},
      'serverInfo': {'name': 'gymmane', 'version': '1.0.0'},
      'instructions': 'Read-only access to the GymMane training log of this user. Weights are in the units the '
          'user picked in the app. Data is as fresh as the last backup the phone wrote.',
    };
  }

  Future<Map<String, Object?>> _call(Object? params) async {
    if (params is! Map || params['name'] is! String) throw RpcError(-32602, 'Missing tool name');
    final name = params['name'] as String;
    final args = params['arguments'] is Map ? params['arguments'] as Map : const {};
    if (!tools.any((t) => t['name'] == name)) throw RpcError(-32602, 'Unknown tool: $name');
    int count(String key, int fallback) {
      final v = args[key];
      return v is num && v >= 1 ? v.toInt() : fallback;
    }

    try {
      final log = TrainingLog(await source.load(), now: clock?.call());
      final text = switch (name) {
        'get_overview' => log.overview(),
        'list_workouts' => log.listWorkouts(days: count('days', 7), limit: count('limit', 20)),
        'exercise_history' => args['exercise'] is String && (args['exercise'] as String).trim().isNotEmpty
            ? log.exerciseHistory(args['exercise'] as String, limit: count('limit', 20))
            : 'Say which exercise. Logged ones: ${log.exerciseNames().join(', ')}',
        'personal_records' => log.records(limit: count('limit', 30)),
        'weekly_summary' => log.weeks(count: count('weeks', 8)),
        _ => log.bodyWeight(days: count('days', 90)),
      };
      return {
        'content': [
          {'type': 'text', 'text': text},
        ],
      };
    } on DataError catch (e) {
      return {
        'content': [
          {'type': 'text', 'text': e.message},
        ],
        'isError': true,
      };
    } on Exception {
      return {
        'content': [
          {'type': 'text', 'text': 'Could not read the ${source.label}.'},
        ],
        'isError': true,
      };
    }
  }

  Future<void> serve(Stream<List<int>> input, void Function(String line) output) async {
    await for (final line in const LineSplitter().bind(utf8.decoder.bind(input))) {
      if (line.trim().isEmpty) continue;
      Object? message;
      try {
        message = jsonDecode(line);
      } catch (_) {
        output(jsonEncode(_error(null, -32700, 'Parse error')));
        continue;
      }
      final reply = await handle(message);
      if (reply != null) output(jsonEncode(reply));
    }
  }
}
