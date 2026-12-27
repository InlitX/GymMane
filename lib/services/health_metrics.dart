import 'package:flutter/services.dart';

import 'host.dart';

enum HealthGroup { heart, vitals, sleep, activity }

class HealthPeriodRecord {
  const HealthPeriodRecord({
    required this.id,
    required this.start,
    required this.end,
  });

  final String id;
  final DateTime start;
  final DateTime end;
}

class HealthPeriodDetailRecord {
  const HealthPeriodDetailRecord({
    required this.id,
    required this.date,
    required this.kind,
    required this.value,
  });

  final String id;
  final DateTime date;
  final String kind;
  final String value;
}

enum HealthMetric {
  restingHr(HealthGroup.heart),
  heartRate(HealthGroup.heart),
  hrv(HealthGroup.heart),
  spo2(HealthGroup.vitals),
  respiration(HealthGroup.vitals),
  bloodPressure(HealthGroup.vitals),
  temperature(HealthGroup.vitals),
  sleep(HealthGroup.sleep),
  distance(HealthGroup.activity),
  floors(HealthGroup.activity),
  elevation(HealthGroup.activity),
  activeKcal(HealthGroup.activity);

  const HealthMetric(this.group);

  final HealthGroup group;

  bool get daily => switch (this) {
    restingHr ||
    heartRate ||
    distance ||
    floors ||
    elevation ||
    activeKcal => true,
    _ => false,
  };

  bool get summed => switch (this) {
    sleep || distance || floors || elevation || activeKcal => true,
    _ => false,
  };
}

class HealthMetrics {
  const HealthMetrics._();

  static const _channel = MethodChannel('gymmane/health');
  static bool get supportsPeriodSync => onAndroid;

  static Future<Set<HealthMetric>> granted() async {
    if (!onMobile) return {};
    try {
      final keys =
          await _channel.invokeListMethod<String>('metricsGranted') ?? const [];
      final byName = HealthMetric.values.asNameMap();
      return {for (final k in keys) ?byName[k]};
    } on PlatformException {
      return {};
    } on MissingPluginException {
      return {};
    }
  }

  static Future<bool> request(Iterable<HealthMetric> metrics) async {
    if (!onMobile) return false;
    try {
      return await _channel.invokeMethod<bool>('requestMetrics', {
            'metrics': [for (final m in metrics) m.name],
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<Set<String>> grantedKeys() async {
    if (!onMobile) return {};
    try {
      return {...?await _channel.invokeListMethod<String>('metricsGranted')};
    } on PlatformException {
      return {};
    } on MissingPluginException {
      return {};
    }
  }

  static Future<bool> requestKeys(List<String> keys) async {
    if (!onMobile) return false;
    try {
      return await _channel.invokeMethod<bool>('requestMetrics', {
            'metrics': keys,
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<List<List<double>>?> workoutRoute(
    DateTime start,
    DateTime end, {
    required bool ask,
  }) async {
    if (!onAndroid) return null;
    try {
      final rows = await _channel.invokeListMethod<Object?>('workoutRoute', {
        'start': start.millisecondsSinceEpoch,
        'end': end.millisecondsSinceEpoch,
        'ask': ask,
      });
      if (rows == null) return null;
      return [
        for (final r in rows)
          if (r is List && r.length >= 4)
            [for (final v in r) (v as num).toDouble()],
      ];
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  static Future<List<HealthPeriodRecord>?> readPeriods(
    DateTime from,
    DateTime to,
  ) async {
    if (!supportsPeriodSync) return null;
    try {
      final rows = await _channel.invokeListMethod<Object?>('readPeriods', {
        'from': from.millisecondsSinceEpoch,
        'to': to.millisecondsSinceEpoch,
      });
      if (rows == null) return null;
      return [
        for (final row in rows)
          if (row is Map &&
              row['id'] is String &&
              row['start'] is num &&
              row['end'] is num)
            HealthPeriodRecord(
              id: row['id'] as String,
              start: DateTime.fromMillisecondsSinceEpoch(
                (row['start'] as num).toInt(),
              ),
              end: DateTime.fromMillisecondsSinceEpoch(
                (row['end'] as num).toInt(),
              ),
            ),
      ];
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  static Future<List<HealthPeriodDetailRecord>?> readPeriodDetails(
    DateTime from,
    DateTime to,
  ) async {
    if (!supportsPeriodSync) return null;
    try {
      final rows = await _channel.invokeListMethod<Object?>(
        'readPeriodDetails',
        {'from': from.millisecondsSinceEpoch, 'to': to.millisecondsSinceEpoch},
      );
      if (rows == null) return null;
      return [
        for (final row in rows)
          if (row is Map &&
              row['id'] is String &&
              row['date'] is num &&
              row['kind'] is String &&
              row['value'] is String)
            HealthPeriodDetailRecord(
              id: row['id'] as String,
              date: DateTime.fromMillisecondsSinceEpoch(
                (row['date'] as num).toInt(),
              ),
              kind: row['kind'] as String,
              value: row['value'] as String,
            ),
      ];
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  static Future<bool> writePeriodDetail({
    required String id,
    required DateTime date,
    required String kind,
    required String value,
  }) async {
    if (!supportsPeriodSync || id.isEmpty) return false;
    try {
      return await _channel.invokeMethod<bool>('writePeriodDetail', {
            'id': id,
            'date': date.millisecondsSinceEpoch,
            'kind': kind,
            'value': value,
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> writePeriod({
    required String id,
    required DateTime start,
    required DateTime end,
  }) async {
    if (!supportsPeriodSync || id.isEmpty || !end.isAfter(start)) return false;
    try {
      return await _channel.invokeMethod<bool>('writePeriod', {
            'id': id,
            'start': start.millisecondsSinceEpoch,
            'end': end.millisecondsSinceEpoch,
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> writeWorkout({
    required String id,
    required DateTime start,
    required DateTime end,
    required String type,
    required String title,
    String notes = '',
    bool manual = false,
    List<Map<String, Object>> segments = const [],
  }) async {
    if (!onMobile) return false;
    try {
      return await _channel.invokeMethod<bool>('writeWorkout', {
            'id': id,
            'start': start.millisecondsSinceEpoch,
            'end': end.millisecondsSinceEpoch,
            'type': type,
            'title': title,
            'notes': notes,
            'manual': manual,
            'segments': segments,
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> writeFoods(List<Map<String, Object>> foods) async {
    if (!onMobile) return false;
    try {
      return await _channel.invokeMethod<bool>('writeFoods', {
            'foods': foods,
          }) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> deleteFoods(List<String> ids) async {
    if (!onMobile) return false;
    try {
      return await _channel.invokeMethod<bool>('deleteFoods', {'ids': ids}) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<bool> deleteWorkout(String id) async {
    if (!onMobile) return false;
    try {
      return await _channel.invokeMethod<bool>('deleteWorkout', {'id': id}) ??
          false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static Future<List<List<double>>?> read(
    HealthMetric metric,
    DateTime from,
    DateTime to,
  ) => readKey(metric.name, from, to);

  static Future<List<List<double>>?> readKey(
    String key,
    DateTime from,
    DateTime to,
  ) async {
    if (!onMobile) return null;
    try {
      final rows = await _channel.invokeListMethod<Object?>('readMetric', {
        'metric': key,
        'from': from.millisecondsSinceEpoch,
        'to': to.millisecondsSinceEpoch,
      });
      if (rows == null) return null;
      return [
        for (final r in rows)
          if (r is List && r.length >= 2)
            [for (final v in r) (v as num).toDouble()],
      ];
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  static List<List<double>> mergeSleep(List<List<double>> rows) {
    final spans = [
      for (final r in rows)
        if (r[1] > 0) [r[0] - r[1] * 60000, r[0]],
    ]..sort((a, b) => a[0].compareTo(b[0]));
    final merged = <List<double>>[];
    for (final s in spans) {
      final last = merged.isEmpty ? null : merged.last;
      if (last != null && s[0] <= last[1]) {
        if (s[1] > last[1]) last[1] = s[1];
      } else {
        merged.add([...s]);
      }
    }
    return [
      for (final m in merged) [m[1], (m[1] - m[0]) / 60000],
    ];
  }

  static Map<String, List<double>> byDay(
    HealthMetric metric,
    List<List<double>> rows,
  ) {
    if (metric == HealthMetric.sleep) rows = mergeSleep(rows);
    final sums = <String, List<double>>{};
    final counts = <String, int>{};
    for (final r in rows) {
      final t = DateTime.fromMillisecondsSinceEpoch(r[0].round());
      final key = dayKey(t);
      final values = r.sublist(1);
      final acc = sums[key];
      if (acc == null) {
        sums[key] = [...values];
      } else {
        for (var i = 0; i < acc.length && i < values.length; i++) {
          acc[i] += values[i];
        }
      }
      counts[key] = (counts[key] ?? 0) + 1;
    }
    if (metric.daily || metric.summed) return sums;
    return {
      for (final e in sums.entries)
        e.key: [for (final v in e.value) v / counts[e.key]!],
    };
  }

  static String dayKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}
