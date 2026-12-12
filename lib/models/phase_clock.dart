import 'dart:math' as math;

({int index, int left, int into}) phaseAt(List<(String, int)> plan, int elapsed) {
  var at = 0;
  for (var i = 0; i < plan.length; i++) {
    final len = plan[i].$2;
    if (elapsed < at + len) return (index: i, left: at + len - elapsed, into: elapsed - at);
    at += len;
  }
  return (index: plan.length, left: 0, into: elapsed - at);
}

class PhaseClock {
  const PhaseClock({
    required this.plan,
    required this.startedAt,
    this.openEnd = false,
    this.pausedMs = 0,
    this.pausedAt,
    this.skipSec = 0,
  });

  final List<(String, int)> plan;
  final DateTime startedAt;
  final bool openEnd;
  final int pausedMs;
  final DateTime? pausedAt;
  final int skipSec;

  bool get paused => pausedAt != null;

  int get total => plan.fold(0, (a, p) => a + p.$2);

  int elapsedAt(DateTime now) {
    final ms = (pausedAt ?? now).difference(startedAt).inMilliseconds - pausedMs;
    final sec = math.max(0, ms ~/ 1000 + skipSec);
    return openEnd ? sec : math.min(sec, total);
  }

  ({int index, int left, int into}) phase(DateTime now) => phaseAt(plan, elapsedAt(now));

  bool endedAt(DateTime now) => !openEnd && elapsedAt(now) >= total;

  DateTime _after(int sec) => startedAt.add(Duration(milliseconds: (sec - skipSec) * 1000 + pausedMs));

  DateTime? get end => paused ? null : _after(total);

  DateTime? get countFrom => paused ? null : _after(0);

  List<({DateTime at, int index})> endsAt(DateTime now) {
    if (paused) return const [];
    final out = <({DateTime at, int index})>[];
    var sum = 0;
    for (var i = 0; i < plan.length; i++) {
      sum += plan[i].$2;
      final at = _after(sum);
      if (at.isAfter(now)) out.add((at: at, index: i));
    }
    return out;
  }

  PhaseClock _with({int? pausedMs, DateTime? pausedAt, bool resume = false, int? skipSec}) => PhaseClock(
    plan: plan,
    startedAt: startedAt,
    openEnd: openEnd,
    pausedMs: pausedMs ?? this.pausedMs,
    pausedAt: resume ? null : pausedAt ?? this.pausedAt,
    skipSec: skipSec ?? this.skipSec,
  );

  PhaseClock pause(DateTime at) => paused ? this : _with(pausedAt: at);

  PhaseClock resume(DateTime at) {
    final since = pausedAt;
    if (since == null) return this;
    return _with(pausedMs: pausedMs + math.max(0, at.difference(since).inMilliseconds), resume: true);
  }

  PhaseClock skip(DateTime at) {
    final now = phase(at);
    if (now.index >= plan.length) return this;
    return _with(skipSec: skipSec + now.left);
  }

  Map<String, dynamic> toJson() => {
    'p': [
      for (final (kind, sec) in plan) [kind, sec],
    ],
    's': startedAt.toIso8601String(),
    if (openEnd) 'o': true,
    if (pausedMs > 0) 'pm': pausedMs,
    if (pausedAt != null) 'pa': pausedAt!.toIso8601String(),
    if (skipSec > 0) 'sk': skipSec,
  };

  static PhaseClock? fromJson(Map<String, dynamic> j) {
    DateTime? time(Object? v) => v is String ? DateTime.tryParse(v) : null;
    int count(Object? v) => v is num ? math.max(0, v.toInt()) : 0;
    final started = time(j['s']);
    final plan = <(String, int)>[
      for (final p in j['p'] is List ? j['p'] as List : const [])
        if (p is List && p.length == 2 && p[0] is String && count(p[1]) > 0) (p[0] as String, count(p[1])),
    ];
    if (started == null || plan.isEmpty) return null;
    return PhaseClock(
      plan: plan,
      startedAt: started,
      openEnd: j['o'] == true,
      pausedMs: count(j['pm']),
      pausedAt: time(j['pa']),
      skipSec: count(j['sk']),
    );
  }
}
