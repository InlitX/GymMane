part of 'fit_state.dart';

mixin PeriodState on FitCore {
  bool periodTrackingEnabled = false;
  bool periodForecastEnabled = false;
  bool periodAdviceEnabled = true;
  bool hcPeriodsRead = false;
  final List<PeriodEntry> periodEntries = [];
  int _periodSeq = 0;

  void loadPeriod(Map<String, dynamic>? json) {
    periodTrackingEnabled = json?['on'] as bool? ?? false;
    periodForecastEnabled = json?['cycleForecastsOn'] as bool? ?? false;
    periodAdviceEnabled = json?['trainingAdviceOn'] as bool? ?? true;
    hcPeriodsRead = json?['hcRead'] as bool? ?? false;
    periodEntries.clear();
    final storedEntries = json?['log'];
    if (storedEntries is List) {
      for (final entry in storedEntries) {
        if (entry is! Map) continue;
        try {
          periodEntries.add(PeriodEntry.fromJson(entry.cast<String, dynamic>()));
        } on FormatException {
          continue;
        } on ArgumentError {
          continue;
        }
      }
    }
    periodEntries.sort((a, b) => a.startDate.compareTo(b.startDate));
    _periodSeq = periodEntries.length;
  }

  Map<String, dynamic> periodJson() => {
    if (periodTrackingEnabled) 'on': true,
    if (periodForecastEnabled) 'cycleForecastsOn': true,
    if (!periodAdviceEnabled) 'trainingAdviceOn': false,
    if (hcPeriodsRead) 'hcRead': true,
    if (periodEntries.isNotEmpty) 'log': periodEntries.map((entry) => entry.toJson()).toList(),
  };

  void setPeriodTrackingEnabled(bool enabled) {
    if (periodTrackingEnabled == enabled) return;
    periodTrackingEnabled = enabled;
    if (!enabled) {
      _routeStack.removeWhere((entry) => entry == 'period');
      if (route == 'period') route = 'home';
    }
    _persist();
    notifyListeners();
    if (enabled && hcPeriodsRead) unawaited(syncHealthConnectPeriods());
  }

  void setPeriodForecastEnabled(bool enabled) {
    if (periodForecastEnabled == enabled) return;
    periodForecastEnabled = enabled;
    _persist();
    notifyListeners();
  }

  void setPeriodAdviceEnabled(bool enabled) {
    if (periodAdviceEnabled == enabled) return;
    periodAdviceEnabled = enabled;
    _persist();
    notifyListeners();
  }

  PeriodEntry addPeriodEntry({required DateTime startDate, DateTime? endDate}) {
    if (endDate != null && _dateOnly(endDate).isBefore(_dateOnly(startDate))) {
      throw ArgumentError.value(endDate, 'endDate', 'Must not precede the start date');
    }
    final entry = PeriodEntry(
      id: 'p${startDate.microsecondsSinceEpoch}-${_periodSeq++}',
      startDate: _dateOnly(startDate),
      endDate: endDate == null ? null : _dateOnly(endDate),
    );
    periodEntries
      ..add(entry)
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    _persist();
    notifyListeners();
    return entry;
  }

  void updatePeriodEntry(PeriodEntry entry) {
    if (entry.endDate != null && _dateOnly(entry.endDate!).isBefore(_dateOnly(entry.startDate))) return;
    final index = periodEntries.indexWhere((current) => current.id == entry.id);
    if (index < 0) return;
    periodEntries[index] = entry;
    periodEntries.sort((a, b) => a.startDate.compareTo(b.startDate));
    _persist();
    notifyListeners();
  }

  void removePeriodEntry(String id) {
    periodEntries.removeWhere((entry) => entry.id == id);
    _persist();
    notifyListeners();
  }

  Future<bool> setHcPeriodsRead(bool enabled) async {
    if (hcPeriodsRead == enabled) return true;
    if (enabled) {
      var keys = await HealthMetrics.grantedKeys();
      if (!keys.contains('menstruation')) {
        await HealthMetrics.requestKeys(['menstruation']);
        keys = await HealthMetrics.grantedKeys();
      }
      if (!keys.contains('menstruation')) return false;
    }
    hcPeriodsRead = enabled;
    _persist();
    notifyListeners();
    if (enabled) await syncHealthConnectPeriods();
    return true;
  }

  Future<void> syncHealthConnectPeriods() async {
    if (!periodTrackingEnabled || !hcPeriodsRead || !HealthMetrics.supportsPeriodSync) return;
    final keys = await HealthMetrics.grantedKeys();
    if (!keys.contains('menstruation')) return;
    final today = _dateOnly(DateTime.now());
    final records = await HealthMetrics.readPeriods(
      DateTime(today.year - 2, today.month, today.day),
      today.add(const Duration(days: 1)),
    );
    if (records == null || !importHealthConnectPeriods(records)) return;
    _persist();
    notifyListeners();
  }

  bool importHealthConnectPeriods(Iterable<HealthPeriodRecord> records) {
    var changed = false;
    for (final record in records) {
      if (record.id.isEmpty || !record.end.isAfter(record.start)) continue;
      final start = _dateOnly(record.start.toLocal());
      final end = _dateOnly(record.end.toLocal().subtract(const Duration(microseconds: 1)));
      if (end.isBefore(start)) continue;
      final id = 'hc-period-${record.id}';
      final existingIndex = periodEntries.indexWhere((entry) => entry.id == id);
      if (existingIndex >= 0) {
        final existing = periodEntries[existingIndex];
        if (_dateOnly(existing.startDate) == start &&
            existing.endDate != null &&
            _dateOnly(existing.endDate!) == end) {
          continue;
        }
        periodEntries[existingIndex] = PeriodEntry(id: id, startDate: start, endDate: end);
        changed = true;
        continue;
      }
      final overlapsExisting = periodEntries.any((entry) {
        final existingStart = _dateOnly(entry.startDate);
        final existingEnd = _dateOnly(entry.endDate ?? DateTime.now());
        return !end.isBefore(existingStart) && !start.isAfter(existingEnd);
      });
      if (overlapsExisting) continue;
      periodEntries.add(PeriodEntry(id: id, startDate: start, endDate: end));
      changed = true;
    }
    if (changed) periodEntries.sort((a, b) => a.startDate.compareTo(b.startDate));
    return changed;
  }

  bool isPeriodDay(DateTime date) => periodEntries.any((entry) {
    final day = _dateOnly(date);
    final start = _dateOnly(entry.startDate);
    final end = _dateOnly(entry.endDate ?? DateTime.now());
    return !day.isBefore(start) && !day.isAfter(end);
  });

  static DateTime _dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);
}
