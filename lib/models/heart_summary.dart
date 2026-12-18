class HeartSample {
  const HeartSample(this.at, this.bpm);
  final int at;
  final int bpm;
}

class HeartSummary {
  const HeartSummary({required this.avg, required this.max, this.samples = const [], this.watchKcal});

  final int avg;
  final int max;
  final List<HeartSample> samples;
  final double? watchKcal;

  static const int bucketSec = 10;

  List<List<int>> seriesFrom(DateTime start) {
    final origin = start.millisecondsSinceEpoch;
    final buckets = <int, List<int>>{};
    for (final s in samples) {
      final sec = (s.at - origin) ~/ 1000;
      if (sec < 0) continue;
      buckets.putIfAbsent(sec ~/ bucketSec, () => []).add(s.bpm);
    }
    final keys = buckets.keys.toList()..sort();
    return [
      for (final k in keys)
        [k * bucketSec, (buckets[k]!.reduce((a, b) => a + b) / buckets[k]!.length).round()],
    ];
  }
}
