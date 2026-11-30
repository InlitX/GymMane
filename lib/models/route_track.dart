import 'dart:math' as math;

class RoutePoint {
  const RoutePoint(this.lat, this.lon, {this.t, this.ele});
  final double lat;
  final double lon;
  final int? t;
  final double? ele;
}

class RouteSample {
  const RouteSample(this.lat, this.lon, {this.time, this.ele, this.hr, this.seg = 0});
  final double lat;
  final double lon;
  final DateTime? time;
  final double? ele;
  final int? hr;
  final int seg;
}

class RouteBuild {
  RouteBuild(this.track, this.meters, this.movingSec, this.elapsedSec, this.start, this.end, this.hrAvg, this.hrMax);
  final RouteTrack track;
  final double meters;
  final int movingSec;
  final int elapsedSec;
  final DateTime? start;
  final DateTime? end;
  final int? hrAvg;
  final int? hrMax;
}

const kKmPerMile = 1.609344;

double geoMeters(double lat1, double lon1, double lat2, double lon2) {
  const r = 6371008.8;
  final p1 = lat1 * math.pi / 180;
  final p2 = lat2 * math.pi / 180;
  final dp = p2 - p1;
  final dl = (lon2 - lon1) * math.pi / 180;
  final a = math.sin(dp / 2) * math.sin(dp / 2) + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) * math.sin(dl / 2);
  return 2 * r * math.asin(math.min(1, math.sqrt(a)));
}

class RouteTrack {
  RouteTrack(this.points, {this.climb = 0, this.kmSplits = const [], this.miSplits = const []});

  final List<RoutePoint> points;
  final int climb;
  final List<int> kmSplits;
  final List<int> miSplits;

  static const maxPoints = 500;

  bool get hasTime => points.isNotEmpty && points.every((p) => p.t != null);
  bool get hasEle => points.isNotEmpty && points.every((p) => p.ele != null);

  bool get isLoop {
    if (points.length < 3) return false;
    final a = points.first, b = points.last;
    final gap = geoMeters(a.lat, a.lon, b.lat, b.lon);
    return gap < math.max(60, length * 0.03);
  }

  double get length {
    var m = 0.0;
    for (var i = 1; i < points.length; i++) {
      m += geoMeters(points[i - 1].lat, points[i - 1].lon, points[i].lat, points[i].lon);
    }
    return m;
  }

  List<int> splitsFor(bool miles) => miles ? miSplits : kmSplits;

  Map<String, dynamic> toJson() => {
        'p': _encode(this),
        if (hasTime || hasEle) 'f': '${hasTime ? 't' : ''}${hasEle ? 'e' : ''}',
        if (climb > 0) 'c': climb,
        if (kmSplits.isNotEmpty) 'sk': kmSplits,
        if (miSplits.isNotEmpty) 'sm': miSplits,
      };

  static RouteTrack? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final p = raw['p'];
    if (p is! String || p.isEmpty) return null;
    try {
      final flags = raw['f'] is String ? raw['f'] as String : '';
      final points = _decode(p, flags.contains('t'), flags.contains('e'));
      if (points.length < 2) return null;
      List<int> ints(Object? v) => v is List ? [for (final x in v) if (x is num) x.toInt()] : const [];
      return RouteTrack(points,
          climb: (raw['c'] as num?)?.toInt() ?? 0, kmSplits: ints(raw['sk']), miSplits: ints(raw['sm']));
    } catch (_) {
      return null;
    }
  }

  static RouteBuild? fromSamples(List<RouteSample> raw, {int? climb}) {
    final samples = [
      for (final s in raw)
        if (s.lat.isFinite && s.lon.isFinite && s.lat.abs() <= 90 && s.lon.abs() <= 180 && !(s.lat == 0 && s.lon == 0)) s,
    ];
    if (samples.length < 2) return null;
    final timed = samples.every((s) => s.time != null);
    final start = timed ? samples.first.time : null;
    final dist = List<double>.filled(samples.length, 0);
    final moving = List<double>.filled(samples.length, 0);
    for (var i = 1; i < samples.length; i++) {
      final a = samples[i - 1], b = samples[i];
      final d = geoMeters(a.lat, a.lon, b.lat, b.lon);
      final sameSeg = a.seg == b.seg;
      dist[i] = dist[i - 1] + (sameSeg ? d : 0);
      var dt = 0.0;
      if (timed && sameSeg) {
        final sec = b.time!.difference(a.time!).inMilliseconds / 1000;
        if (sec > 0 && sec <= 120 && d / sec >= 0.4) dt = sec;
      }
      moving[i] = moving[i - 1] + dt;
    }
    final meters = dist.last;
    if (meters < 20) return null;
    final elapsed = timed ? samples.last.time!.difference(samples.first.time!).inSeconds : 0;

    List<int> splits(double unit) {
      if (!timed) return const [];
      final out = <int>[];
      var next = unit;
      var last = 0.0;
      for (var i = 1; i < samples.length && out.length < 400; i++) {
        while (dist[i] >= next && dist[i] > dist[i - 1]) {
          final f = (next - dist[i - 1]) / (dist[i] - dist[i - 1]);
          final at = moving[i - 1] + (moving[i] - moving[i - 1]) * f;
          out.add((at - last).round());
          last = at;
          next += unit;
        }
      }
      return out;
    }

    final hrs = [for (final s in samples) if (s.hr != null && s.hr! > 30 && s.hr! < 240) s.hr!];
    final withEle = samples.every((s) => s.ele != null);
    final smooth = _smooth(samples, dist);
    final keep = _simplify(smooth);
    final points = [
      for (final i in keep)
        RoutePoint(smooth[i].lat, smooth[i].lon,
            t: timed ? samples[i].time!.difference(start!).inSeconds : null, ele: withEle ? samples[i].ele : null),
    ];
    final track = RouteTrack(points,
        climb: climb ?? (withEle ? _climb(samples, dist) : 0),
        kmSplits: splits(1000),
        miSplits: splits(1000 * kKmPerMile));
    return RouteBuild(
      track,
      meters,
      moving.last.round(),
      elapsed,
      start,
      timed ? samples.last.time : null,
      hrs.isEmpty ? null : (hrs.reduce((a, b) => a + b) / hrs.length).round(),
      hrs.isEmpty ? null : hrs.reduce(math.max),
    );
  }

  static List<RouteSample> _smooth(List<RouteSample> s, List<double> dist) {
    const reach = 9.0;
    final out = <RouteSample>[];
    for (var i = 0; i < s.length; i++) {
      if (i == 0 || i == s.length - 1) {
        out.add(s[i]);
        continue;
      }
      var lat = 0.0, lon = 0.0, wsum = 0.0;
      for (var j = i; j >= 0 && s[j].seg == s[i].seg && dist[i] - dist[j] <= reach; j--) {
        final w = 1 - (dist[i] - dist[j]) / (reach * 1.2);
        lat += s[j].lat * w;
        lon += s[j].lon * w;
        wsum += w;
      }
      for (var j = i + 1; j < s.length && s[j].seg == s[i].seg && dist[j] - dist[i] <= reach; j++) {
        final w = 1 - (dist[j] - dist[i]) / (reach * 1.2);
        lat += s[j].lat * w;
        lon += s[j].lon * w;
        wsum += w;
      }
      out.add(RouteSample(lat / wsum, lon / wsum, time: s[i].time, ele: s[i].ele, hr: s[i].hr, seg: s[i].seg));
    }
    return out;
  }

  static int _climb(List<RouteSample> s, List<double> dist) {
    final smooth = <double>[];
    var j0 = 0, j1 = 0;
    var sum = 0.0;
    for (var i = 0; i < s.length; i++) {
      while (j1 < s.length && dist[j1] - dist[i] <= 40) {
        sum += s[j1].ele!;
        j1++;
      }
      while (dist[i] - dist[j0] > 40) {
        sum -= s[j0].ele!;
        j0++;
      }
      smooth.add(sum / (j1 - j0));
    }
    var up = 0.0;
    var base = smooth.first;
    for (final e in smooth) {
      if (e - base >= 2) {
        up += e - base;
        base = e;
      } else if (base - e >= 2) {
        base = e;
      }
    }
    return up.round();
  }

  static List<int> _simplify(List<RouteSample> s) {
    final lat0 = s.first.lat * math.pi / 180;
    final kx = 111320 * math.cos(lat0);
    const ky = 110540.0;
    final xs = [for (final p in s) (p.lon - s.first.lon) * kx];
    final ys = [for (final p in s) (p.lat - s.first.lat) * ky];

    List<int> run(double eps) {
      final keep = List<bool>.filled(s.length, false);
      keep[0] = true;
      keep[s.length - 1] = true;
      final stack = <(int, int)>[(0, s.length - 1)];
      while (stack.isNotEmpty) {
        final (a, b) = stack.removeLast();
        if (b - a < 2) continue;
        final dx = xs[b] - xs[a], dy = ys[b] - ys[a];
        final len = math.sqrt(dx * dx + dy * dy);
        var worst = -1.0;
        var at = -1;
        for (var i = a + 1; i < b; i++) {
          final d = len < 1e-9
              ? math.sqrt(math.pow(xs[i] - xs[a], 2) + math.pow(ys[i] - ys[a], 2))
              : ((dy * xs[i] - dx * ys[i] + xs[b] * ys[a] - ys[b] * xs[a]).abs() / len);
          if (d > worst) {
            worst = d;
            at = i;
          }
        }
        if (worst > eps) {
          keep[at] = true;
          stack.add((a, at));
          stack.add((at, b));
        }
      }
      return [for (var i = 0; i < s.length; i++) if (keep[i]) i];
    }

    var eps = 1.5;
    var out = run(eps);
    while (out.length > maxPoints) {
      eps *= 1.5;
      out = run(eps);
    }
    return out;
  }
}

void _put(StringBuffer b, int v) {
  var x = v < 0 ? ~(v << 1) : v << 1;
  while (x >= 0x20) {
    b.writeCharCode((0x20 | (x & 0x1f)) + 63);
    x >>= 5;
  }
  b.writeCharCode(x + 63);
}

String _encode(RouteTrack r) {
  final b = StringBuffer();
  final time = r.hasTime, ele = r.hasEle;
  var pLat = 0, pLon = 0, pT = 0, pE = 0;
  for (final p in r.points) {
    final lat = (p.lat * 1e5).round(), lon = (p.lon * 1e5).round();
    _put(b, lat - pLat);
    _put(b, lon - pLon);
    pLat = lat;
    pLon = lon;
    if (time) {
      _put(b, p.t! - pT);
      pT = p.t!;
    }
    if (ele) {
      final e = p.ele!.round();
      _put(b, e - pE);
      pE = e;
    }
  }
  return b.toString();
}

List<RoutePoint> _decode(String s, bool time, bool ele) {
  var i = 0;
  int next() {
    var shift = 0, result = 0, c = 0;
    do {
      c = s.codeUnitAt(i++) - 63;
      result |= (c & 0x1f) << shift;
      shift += 5;
    } while (c >= 0x20);
    return (result & 1) != 0 ? ~(result >> 1) : result >> 1;
  }

  final out = <RoutePoint>[];
  var lat = 0, lon = 0, t = 0, e = 0;
  while (i < s.length) {
    lat += next();
    lon += next();
    if (time) t += next();
    if (ele) e += next();
    out.add(RoutePoint(lat / 1e5, lon / 1e5, t: time ? t : null, ele: ele ? e.toDouble() : null));
  }
  return out;
}
