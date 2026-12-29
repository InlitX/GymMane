part of 'fit_state.dart';

mixin PeriodState on FitCore {
  bool periodTrackingEnabled = false;
  bool hcPeriodsRead = false;
  bool hcPeriodsWrite = false;
  bool periodForecastEnabled = false;
  bool fertilityForecastEnabled = false;
  bool periodProductRemindersEnabled = false;
  int periodProductReminderLeadMinutes = 30;
  int periodProductReminderTargetPercent = 80;
  int? periodProductFallbackIntervalHours;
  final List<PeriodEntry> periodEntries = [];
  final List<PeriodDayLog> periodDayLogs = [];
  final List<PeriodProductProfile> periodProductProfiles = [];
  int _periodSeq = 0;

  void loadPeriod(Map<String, dynamic>? json) {
    periodTrackingEnabled = json?['on'] as bool? ?? false;
    hcPeriodsRead = json?['hcRead'] as bool? ?? false;
    hcPeriodsWrite = json?['hcWrite'] as bool? ?? false;
    periodForecastEnabled = json?['showPeriodForecast'] as bool? ?? false;
    fertilityForecastEnabled = json?['showFertilityForecast'] as bool? ?? false;
    periodProductRemindersEnabled = json?['productReminderOn'] as bool? ?? false;
    final configuredLeadMinutes =
        ((json?['productReminderLeadMinutes'] as num?)?.toInt() ?? 30)
            .clamp(15, 60)
            .toInt();
    periodProductReminderLeadMinutes = const [15, 30, 45, 60].reduce(
      (nearest, value) => (value - configuredLeadMinutes).abs() <
              (nearest - configuredLeadMinutes).abs()
          ? value
          : nearest,
    );
    periodProductReminderTargetPercent =
        ((json?['productReminderTargetPercent'] as num?)?.toInt() ?? 80)
            .clamp(50, 100)
            .toInt();
    final fallbackHours =
        (json?['productFallbackIntervalHours'] as num?)?.toInt();
    periodProductFallbackIntervalHours =
        fallbackHours != null && fallbackHours > 0 && fallbackHours <= 24
        ? fallbackHours
        : null;
    periodEntries
      ..clear()
      ..addAll([
        for (final entry in (json?['log'] as List?) ?? const [])
          if (entry is Map) PeriodEntry.fromJson(entry.cast<String, dynamic>()),
      ])
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    periodDayLogs
      ..clear()
      ..addAll([
        for (final entry in (json?['daily'] as List?) ?? const [])
          if (entry is Map)
            PeriodDayLog.fromJson(entry.cast<String, dynamic>()),
      ])
      ..sort((a, b) => a.date.compareTo(b.date));
    periodProductProfiles
      ..clear()
      ..addAll([
        for (final profile in (json?['productProfiles'] as List?) ?? const [])
          if (profile is Map)
            PeriodProductProfile.fromJson(profile.cast<String, dynamic>()),
      ])
      ..sort((a, b) {
        final productOrder = a.product.index.compareTo(b.product.index);
        return productOrder == 0 ? a.name.compareTo(b.name) : productOrder;
      });
    _periodSeq = periodEntries.length;
  }

  Map<String, dynamic> periodJson() => {
    if (periodTrackingEnabled) 'on': true,
    if (hcPeriodsRead) 'hcRead': true,
    if (hcPeriodsWrite) 'hcWrite': true,
    if (periodForecastEnabled) 'showPeriodForecast': true,
    if (fertilityForecastEnabled) 'showFertilityForecast': true,
    if (periodProductRemindersEnabled) 'productReminderOn': true,
    if (periodProductReminderLeadMinutes != 30)
      'productReminderLeadMinutes': periodProductReminderLeadMinutes,
    if (periodProductReminderTargetPercent != 80)
      'productReminderTargetPercent': periodProductReminderTargetPercent,
    if (periodProductFallbackIntervalHours != null)
      'productFallbackIntervalHours': periodProductFallbackIntervalHours,
    if (periodEntries.isNotEmpty)
      'log': periodEntries.map((entry) => entry.toJson()).toList(),
    if (periodDayLogs.isNotEmpty)
      'daily': periodDayLogs.map((entry) => entry.toJson()).toList(),
    if (periodProductProfiles.isNotEmpty)
      'productProfiles': periodProductProfiles
          .map((profile) => profile.toJson())
          .toList(),
  };

  PeriodProductTimerResult get periodProductTimer =>
      PeriodProductTimer.calculate(
        logs: periodDayLogs,
        now: DateTime.now(),
        targetFullnessPercent: periodProductReminderTargetPercent,
        fallbackIntervalHours: periodProductFallbackIntervalHours,
      );

  void syncPeriodProductReminder() {
    if (!periodTrackingEnabled || !periodProductRemindersEnabled) {
      unawaited(TrackingReminder.instance.cancelPeriodProduct());
      return;
    }
    final dueAt = periodProductTimer.dueAt;
    if (dueAt == null) {
      unawaited(TrackingReminder.instance.cancelPeriodProduct());
      return;
    }
    unawaited(
      TrackingReminder.instance.schedulePeriodProduct(
        dueAt: dueAt,
        leadMinutes: periodProductReminderLeadMinutes,
      ),
    );
  }

  void setPeriodProductRemindersEnabled(bool enabled) {
    if (periodProductRemindersEnabled == enabled) return;
    periodProductRemindersEnabled = enabled;
    _persist();
    notifyListeners();
    syncPeriodProductReminder();
  }

  void setPeriodProductReminderLeadMinutes(int minutes) {
    if (![15, 30, 45, 60].contains(minutes)) {
      throw ArgumentError.value(minutes, 'minutes');
    }
    if (periodProductReminderLeadMinutes == minutes) return;
    periodProductReminderLeadMinutes = minutes;
    _persist();
    notifyListeners();
    syncPeriodProductReminder();
  }

  void setPeriodProductReminderTargetPercent(int percent) {
    if (percent < 50 || percent > 100) {
      throw ArgumentError.value(percent, 'percent');
    }
    if (periodProductReminderTargetPercent == percent) return;
    periodProductReminderTargetPercent = percent;
    _persist();
    notifyListeners();
    syncPeriodProductReminder();
  }

  void setPeriodProductFallbackIntervalHours(int? hours) {
    if (hours != null && (hours < 1 || hours > 24)) {
      throw ArgumentError.value(hours, 'hours');
    }
    if (periodProductFallbackIntervalHours == hours) return;
    periodProductFallbackIntervalHours = hours;
    _persist();
    notifyListeners();
    syncPeriodProductReminder();
  }

  void setPeriodForecastEnabled(bool on) {
    if (periodForecastEnabled == on) return;
    periodForecastEnabled = on;
    _persist();
    notifyListeners();
  }

  void setFertilityForecastEnabled(bool on) {
    if (fertilityForecastEnabled == on) return;
    fertilityForecastEnabled = on;
    _persist();
    notifyListeners();
  }

  PeriodDayLog? localPeriodDayLog(DateTime date) {
    final day = _periodDate(date);
    for (final entry in periodDayLogs) {
      if (entry.source == PeriodDayLogSource.local &&
          _periodDate(entry.date) == day) {
        return entry;
      }
    }
    return null;
  }

  List<PeriodDayLog> periodDayLogsFor(DateTime date) {
    final day = _periodDate(date);
    return [
      for (final entry in periodDayLogs)
        if (_periodDate(entry.date) == day) entry,
    ];
  }

  void savePeriodDayLog(PeriodDayLog log) {
    if (log.source != PeriodDayLogSource.local) return;
    final date = _periodDate(log.date);
    final existingIndex = periodDayLogs.indexWhere(
      (entry) =>
          entry.source == PeriodDayLogSource.local &&
          _periodDate(entry.date) == date,
    );
    final saved = PeriodDayLog(
      id: existingIndex < 0 ? log.id : periodDayLogs[existingIndex].id,
      date: date,
      flow: log.flow,
      estimatedBleedingMl: log.estimatedBleedingMl,
      clotLevel: log.clotLevel,
      painLevel: log.painLevel,
      energy: log.energy,
      sleep: log.sleep,
      symptoms: log.symptoms,
      cervicalMucus: log.cervicalMucus,
      product: log.product,
      productEvents: log.productEvents,
      notes: log.notes,
    );
    if (existingIndex < 0) {
      periodDayLogs.add(saved);
    } else {
      periodDayLogs[existingIndex] = saved;
    }
    periodDayLogs.sort((a, b) => a.date.compareTo(b.date));
    _persist();
    notifyListeners();
    if (hcPeriodsWrite) unawaited(sharePeriodDayLog(saved));
    syncPeriodProductReminder();
  }

  void removePeriodDayLog(String id) {
    periodDayLogs.removeWhere(
      (entry) => entry.id == id && entry.source == PeriodDayLogSource.local,
    );
    _persist();
    notifyListeners();
    syncPeriodProductReminder();
  }

  void savePeriodProductProfile(PeriodProductProfile profile) {
    final name = profile.name.trim();
    if (name.isEmpty) throw ArgumentError('Product profile name is required');
    final saved = PeriodProductProfile(
      id: profile.id,
      product: profile.product,
      name: name,
      capacityMl: profile.capacityMl,
      absorbency: profile.absorbency,
    );
    final index = periodProductProfiles.indexWhere(
      (current) => current.id == saved.id,
    );
    if (index < 0) {
      periodProductProfiles.add(saved);
    } else {
      periodProductProfiles[index] = saved;
    }
    periodProductProfiles.sort((a, b) {
      final productOrder = a.product.index.compareTo(b.product.index);
      return productOrder == 0 ? a.name.compareTo(b.name) : productOrder;
    });
    _persist();
    notifyListeners();
    syncPeriodProductReminder();
  }

  void removePeriodProductProfile(String id) {
    final previousLength = periodProductProfiles.length;
    periodProductProfiles.removeWhere((profile) => profile.id == id);
    if (periodProductProfiles.length == previousLength) return;
    _persist();
    notifyListeners();
    syncPeriodProductReminder();
  }

  void setPeriodTrackingEnabled(bool on) {
    if (periodTrackingEnabled == on) return;
    periodTrackingEnabled = on;
    _persist();
    notifyListeners();
    syncPeriodReminder();
    syncPeriodProductReminder();
  }

  PeriodEntry addPeriodEntry({
    required DateTime startDate,
    DateTime? endDate,
    int? cycleLength,
    String notes = '',
    List<String> symptoms = const [],
  }) {
    final entry = PeriodEntry(
      id: 'p${startDate.microsecondsSinceEpoch}-${_periodSeq++}',
      startDate: startDate,
      endDate: endDate,
      cycleLength: cycleLength,
      notes: notes.trim(),
      symptoms: symptoms,
    );
    periodEntries
      ..add(entry)
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    _persist();
    notifyListeners();
    syncPeriodReminder();
    if (hcPeriodsWrite) unawaited(sharePeriodEntry(entry));
    return entry;
  }

  void updatePeriodEntry(PeriodEntry entry) {
    final index = periodEntries.indexWhere((current) => current.id == entry.id);
    if (index < 0) return;
    periodEntries[index] = entry;
    _persist();
    notifyListeners();
    syncPeriodReminder();
    if (hcPeriodsWrite) unawaited(sharePeriodEntry(entry));
  }

  void removePeriodEntry(String id) {
    periodEntries.removeWhere((entry) => entry.id == id);
    _persist();
    notifyListeners();
    syncPeriodReminder();
  }

  PeriodEntry? get lastPeriod =>
      periodEntries.isEmpty ? null : periodEntries.last;

  PeriodEntry? get previousPeriod =>
      periodEntries.length < 2 ? null : periodEntries[periodEntries.length - 2];

  Future<bool> setHcPeriodsRead(bool on) async {
    if (hcPeriodsRead == on) return true;
    if (on) {
      var keys = await HealthMetrics.grantedKeys();
      const readKeys = ['menstruation', 'cervicalMucus'];
      if (!readKeys.every(keys.contains)) {
        await HealthMetrics.requestKeys([
          for (final key in readKeys)
            if (!keys.contains(key)) key,
        ]);
        keys = await HealthMetrics.grantedKeys();
      }
      if (!readKeys.any(keys.contains)) {
        notifyListeners();
        return false;
      }
    }
    hcPeriodsRead = on;
    _persist();
    notifyListeners();
    if (on) {
      await syncHealthConnectPeriods();
      await syncHealthConnectPeriodDetails();
    }
    return true;
  }

  Future<bool> setHcPeriodsWrite(bool on) async {
    if (hcPeriodsWrite == on) return true;
    if (on) {
      var keys = await HealthMetrics.grantedKeys();
      const writeKeys = ['writeMenstruation', 'writeCervicalMucus'];
      if (!writeKeys.every(keys.contains)) {
        await HealthMetrics.requestKeys([
          for (final key in writeKeys)
            if (!keys.contains(key)) key,
        ]);
        keys = await HealthMetrics.grantedKeys();
      }
      if (!writeKeys.any(keys.contains)) {
        notifyListeners();
        return false;
      }
    }
    hcPeriodsWrite = on;
    _persist();
    notifyListeners();
    if (on) {
      for (final entry in periodEntries.toList()) {
        await sharePeriodEntry(entry);
      }
      for (final entry in periodDayLogs.where(
        (log) => log.source == PeriodDayLogSource.local,
      )) {
        await sharePeriodDayLog(entry);
      }
    }
    return true;
  }

  Future<void> syncHealthConnectPeriods() async {
    if (!hcPeriodsRead || !HealthMetrics.supportsPeriodSync) return;
    final keys = await HealthMetrics.grantedKeys();
    if (!keys.contains('menstruation')) return;
    final now = DateTime.now();
    final records = await HealthMetrics.readPeriods(
      DateTime(now.year, now.month, now.day - 30),
      DateTime(now.year, now.month, now.day + 1),
    );
    if (records == null || !importHealthConnectPeriods(records)) return;
    _persist();
    notifyListeners();
    syncPeriodReminder();
  }

  Future<void> syncHealthConnectPeriodDetails() async {
    if (!hcPeriodsRead || !HealthMetrics.supportsPeriodSync) return;
    final keys = await HealthMetrics.grantedKeys();
    if (!keys.contains('menstruation') && !keys.contains('cervicalMucus')) {
      return;
    }
    final now = DateTime.now();
    final records = await HealthMetrics.readPeriodDetails(
      DateTime(now.year - 2, now.month, now.day),
      DateTime(now.year, now.month, now.day + 1),
    );
    if (records == null || !importHealthConnectPeriodDetails(records)) return;
    _persist();
    notifyListeners();
  }

  bool importHealthConnectPeriods(Iterable<HealthPeriodRecord> records) {
    var changed = false;
    for (final record in records) {
      if (record.id.isEmpty || !record.end.isAfter(record.start)) continue;
      final start = _periodDate(record.start.toLocal());
      final end = _periodDate(
        record.end.toLocal().subtract(const Duration(microseconds: 1)),
      );
      if (end.isBefore(start)) continue;
      final id = 'hc-period-${record.id}';
      final existingIndex = periodEntries.indexWhere((entry) => entry.id == id);
      if (existingIndex >= 0) {
        final existing = periodEntries[existingIndex];
        if (_periodDate(existing.startDate) == start &&
            existing.endDate != null &&
            _periodDate(existing.endDate!) == end) {
          continue;
        }
        periodEntries[existingIndex] = PeriodEntry(
          id: id,
          startDate: start,
          endDate: end,
          cycleLength: existing.cycleLength,
          notes: existing.notes,
          symptoms: existing.symptoms,
        );
        changed = true;
        continue;
      }
      final overlapsExisting = periodEntries.any((entry) {
        final existingStart = _periodDate(entry.startDate);
        final existingEnd = entry.endDate == null
            ? _periodDate(DateTime.now())
            : _periodDate(entry.endDate!);
        return !end.isBefore(existingStart) && !start.isAfter(existingEnd);
      });
      if (overlapsExisting) continue;
      periodEntries.add(PeriodEntry(id: id, startDate: start, endDate: end));
      changed = true;
    }
    if (changed) {
      periodEntries.sort((a, b) => a.startDate.compareTo(b.startDate));
    }
    return changed;
  }

  bool importHealthConnectPeriodDetails(
    Iterable<HealthPeriodDetailRecord> records,
  ) {
    var changed = false;
    for (final record in records) {
      if (record.id.isEmpty) continue;
      final kind = switch (record.kind) {
        'flow' => PeriodHealthRecordKind.flow,
        'cervicalMucus' => PeriodHealthRecordKind.cervicalMucus,
        _ => null,
      };
      if (kind == null) continue;
      final flow = kind == PeriodHealthRecordKind.flow
          ? switch (record.value) {
              'light' => PeriodFlow.light,
              'medium' => PeriodFlow.medium,
              'heavy' => PeriodFlow.heavy,
              _ => null,
            }
          : null;
      final mucus = kind == PeriodHealthRecordKind.cervicalMucus
          ? switch (record.value) {
              'dry' => PeriodCervicalMucus.dry,
              'sticky' => PeriodCervicalMucus.sticky,
              'creamy' => PeriodCervicalMucus.creamy,
              'watery' => PeriodCervicalMucus.watery,
              'eggWhite' => PeriodCervicalMucus.eggWhite,
              _ => null,
            }
          : null;
      if (flow == null && mucus == null) continue;
      final id = 'hc-period-detail-${kind.name}-${record.id}';
      final date = _periodDate(record.date.toLocal());
      final imported = PeriodDayLog(
        id: id,
        date: date,
        flow: flow,
        cervicalMucus: mucus,
        source: PeriodDayLogSource.healthConnect,
        sourceRecordId: record.id,
        sourceRecordKind: kind,
      );
      final existingIndex = periodDayLogs.indexWhere((entry) => entry.id == id);
      if (existingIndex >= 0) {
        if (periodDayLogs[existingIndex].toJson().toString() ==
            imported.toJson().toString()) {
          continue;
        }
        periodDayLogs[existingIndex] = imported;
      } else {
        periodDayLogs.add(imported);
      }
      changed = true;
    }
    if (changed) periodDayLogs.sort((a, b) => a.date.compareTo(b.date));
    return changed;
  }

  Future<bool> sharePeriodEntry(PeriodEntry entry) {
    if (!hcPeriodsWrite ||
        entry.id.startsWith('hc-period-') ||
        entry.endDate == null) {
      return Future.value(false);
    }
    final start = _periodDate(entry.startDate);
    final end = _periodDate(entry.endDate!).add(const Duration(days: 1));
    return HealthMetrics.writePeriod(
      id: 'jesselicious-period-${entry.id}',
      start: start,
      end: end,
    );
  }

  Future<void> sharePeriodDayLog(PeriodDayLog entry) async {
    if (!hcPeriodsWrite || entry.source != PeriodDayLogSource.local) return;
    final keys = await HealthMetrics.grantedKeys();
    final date = _periodDate(entry.date);
    final dayKey =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    if (keys.contains('writeMenstruation') &&
        entry.flow != null &&
        entry.flow != PeriodFlow.spotting) {
      await HealthMetrics.writePeriodDetail(
        id: 'jesselicious-period-flow-$dayKey',
        date: date,
        kind: 'flow',
        value: entry.flow!.name,
      );
    }
    if (keys.contains('writeCervicalMucus') && entry.cervicalMucus != null) {
      await HealthMetrics.writePeriodDetail(
        id: 'jesselicious-period-mucus-$dayKey',
        date: date,
        kind: 'cervicalMucus',
        value: entry.cervicalMucus!.name,
      );
    }
  }

  static DateTime _periodDate(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static DateTime _addPeriodDays(DateTime date, int days) =>
      DateTime(date.year, date.month, date.day + days);

  static int _periodDaysBetween(DateTime start, DateTime end) => DateTime.utc(
    end.year,
    end.month,
    end.day,
  ).difference(DateTime.utc(start.year, start.month, start.day)).inDays;

  int? get avgCycleLength {
    if (periodEntries.length < 2) return null;
    final recent = periodEntries.length > 4
        ? periodEntries.sublist(periodEntries.length - 4)
        : periodEntries;
    var total = 0;
    var count = 0;
    for (var index = 1; index < recent.length; index++) {
      final days = _periodDaysBetween(
        recent[index - 1].startDate,
        recent[index].startDate,
      );
      if (days > 0) {
        total += days;
        count++;
      }
    }
    return count == 0 ? null : (total / count).round();
  }

  int? get avgPeriodDuration {
    final complete = periodEntries
        .where((entry) => entry.endDate != null)
        .toList();
    if (complete.length < 2) return null;
    final recent = complete.length > 4
        ? complete.sublist(complete.length - 4)
        : complete;
    final durations = [
      for (final entry in recent)
        if (!_periodDate(entry.endDate!).isBefore(_periodDate(entry.startDate)))
          _periodDaysBetween(entry.startDate, entry.endDate!) + 1,
    ];
    if (durations.length < 2) return null;
    return (durations.reduce((a, b) => a + b) / durations.length).round();
  }

  ({DateTime start, DateTime end})? get projectedPeriod {
    final start = lastPeriod?.startDate;
    final cycleLength = avgCycleLength;
    final duration = avgPeriodDuration;
    if (start == null || cycleLength == null || duration == null) return null;
    final projectedStart = _addPeriodDays(start, cycleLength);
    return (
      start: projectedStart,
      end: _addPeriodDays(projectedStart, duration - 1),
    );
  }

  ({DateTime start, DateTime end})? get estimatedFertileWindow =>
      avgCycleLength == null ? null : fertileWindow;

  PeriodPhase? phaseOn(DateTime date) {
    final day = _periodDate(date);
    PeriodEntry? cycle;
    for (final entry in periodEntries.reversed) {
      if (!_periodDate(entry.startDate).isAfter(day)) {
        cycle = entry;
        break;
      }
    }
    if (cycle == null) return null;
    final cycleDay = _periodDaysBetween(cycle.startDate, day) + 1;
    return phaseForDay(
      cycleDay,
      cycleLength: cycle.cycleLength ?? avgCycleLength ?? 28,
      periodLength: avgPeriodDuration ?? 5,
    );
  }

  int? cycleDayOn(DateTime date) {
    final day = _periodDate(date);
    for (final entry in periodEntries.reversed) {
      if (!_periodDate(entry.startDate).isAfter(day)) {
        return _periodDaysBetween(entry.startDate, day) + 1;
      }
    }
    return null;
  }

  int? get currentCycleDay {
    final last = lastPeriod;
    if (last == null) return null;
    final days = _periodDaysBetween(last.startDate, DateTime.now());
    return days < 0 ? null : days + 1;
  }

  PeriodPhase? get currentPhase {
    final day = currentCycleDay;
    return day == null
        ? null
        : phaseForDay(day, cycleLength: avgCycleLength ?? 28);
  }

  DateTime? get nextExpectedPeriod {
    final last = lastPeriod;
    return last == null
        ? null
        : _addPeriodDays(last.startDate, avgCycleLength ?? 28);
  }

  ({DateTime start, DateTime end})? get fertileWindow {
    final next = nextExpectedPeriod;
    if (next == null) return null;
    final cycle = avgCycleLength ?? 28;
    final ovulation = _addPeriodDays(next, -(cycle - (cycle / 2).round()));
    return (
      start: _addPeriodDays(ovulation, -5),
      end: _addPeriodDays(ovulation, 1),
    );
  }

  void syncPeriodReminder() {
    if (!periodTrackingEnabled) {
      TrackingReminder.instance.cancelPeriod();
      return;
    }
    final expected = nextExpectedPeriod;
    if (expected == null) return;
    final when = DateTime(expected.year, expected.month, expected.day - 2, 19);
    if (when.isAfter(DateTime.now())) {
      TrackingReminder.instance.schedulePeriod(when);
    }
  }

  bool isPeriodDay(DateTime date) => periodEntries.any((entry) {
    final day = _periodDate(date);
    final start = _periodDate(entry.startDate);
    final end = _periodDate(entry.endDate ?? DateTime.now());
    return !day.isBefore(start) && !day.isAfter(end);
  });

  String? get takeItSlowerHint {
    final cycleDay = currentCycleDay;
    if (!periodTrackingEnabled || !isPeriodDay(DateTime.now())) return null;
    return cycleDay == null
        ? 'Period logged today: consider an easier session if you need it.'
        : 'Cycle day $cycleDay: consider an easier session if you need it.';
  }
}
