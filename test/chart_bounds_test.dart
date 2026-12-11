import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/charts.dart';

void main() {
  group('#549 chart axis labels', () {
    const cases = [
      [61.9, 62.6],
      [61.8, 62.5],
      [62.2, 62.6],
      [70.3, 71.1],
      [0.31, 0.47],
      [1.2, 1.9],
      [80.0, 80.0],
      [4500.0, 12800.0],
    ];

    bool clean(String s) {
      final parts = s.split(RegExp('[.,]'));
      return parts.length == 1 || parts.last.length <= 3;
    }

    test('bounds and middle mark have no floating point noise', () {
      for (final values in cases) {
        final (lo, hi) = niceBounds(values);
        final mid = tidyNumber((lo + hi) / 2);
        for (final v in [lo, hi, mid]) {
          expect(clean(fmt(v)), isTrue, reason: '$values gave ${fmt(v)}');
        }
      }
    });

    test('bounds still contain every value', () {
      for (final values in cases) {
        final (lo, hi) = niceBounds(values);
        expect(lo, lessThanOrEqualTo(values.first));
        expect(hi, greaterThanOrEqualTo(values.last));
      }
    });

    test('the weight from the report reads 61.8, not 61.800000000000004', () {
      final (lo, hi) = niceBounds([61.9, 62.6]);
      expect(fmt(lo), '61.8');
      expect(fmt(hi), '62.6');
      expect(fmt(tidyNumber((lo + hi) / 2)), '62.2');
    });
  });
}
