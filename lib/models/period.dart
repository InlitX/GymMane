enum PeriodPhase { menstrual, follicular, ovulatory, luteal }

class PeriodEntry {
  const PeriodEntry({
    required this.id,
    required this.startDate,
    this.endDate,
    this.cycleLength,
    this.notes = '',
    this.symptoms = const [],
  });

  final String id;
  final DateTime startDate;
  final DateTime? endDate;
  final int? cycleLength;
  final String notes;
  final List<String> symptoms;

  int get duration => endDate == null ? 0 : endDate!.difference(startDate).inDays;

  Map<String, dynamic> toJson() => {
    'id': id,
    's': startDate.toIso8601String().substring(0, 10),
    if (endDate != null) 'e': endDate!.toIso8601String().substring(0, 10),
    if (cycleLength != null) 'c': cycleLength,
    if (notes.isNotEmpty) 'n': notes,
    if (symptoms.isNotEmpty) 'sy': symptoms,
  };

  factory PeriodEntry.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as String? ?? '';
    final start = json['s'] as String? ?? '';
    if (id.isEmpty || start.isEmpty) {
      throw ArgumentError('Invalid period entry');
    }
    return PeriodEntry(
      id: id,
      startDate: DateTime.parse(start),
      endDate: json['e'] == null ? null : DateTime.parse(json['e'] as String),
      cycleLength: (json['c'] as num?)?.toInt(),
      notes: json['n'] as String? ?? '',
      symptoms: (json['sy'] as List?)?.cast<String>() ?? const [],
    );
  }
}

enum PeriodFlow { spotting, light, medium, heavy }

enum PeriodClotLevel { none, small, medium, large }

enum PeriodCervicalMucus { dry, sticky, creamy, watery, eggWhite }

enum PeriodProduct { pad, tampon, cup, disc, other }

enum PeriodProductAction { checked, changed, stopped }

enum PeriodProductAbsorbency { light, regular, superAbsorbency, superPlus }

class PeriodProductProfile {
  const PeriodProductProfile({
    required this.id,
    required this.product,
    required this.name,
    this.capacityMl,
    this.absorbency,
  });

  final String id;
  final PeriodProduct product;
  final String name;
  final double? capacityMl;
  final PeriodProductAbsorbency? absorbency;

  Map<String, dynamic> toJson() => {
    'id': id,
    'product': product.name,
    'name': name,
    if (capacityMl != null) 'capacityMl': capacityMl,
    if (absorbency != null) 'absorbency': absorbency!.name,
  };

  factory PeriodProductProfile.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as String? ?? '';
    final product = _periodEnum(PeriodProduct.values, json['product']);
    final name = (json['name'] as String? ?? '').trim();
    if (id.isEmpty || name.isEmpty || product == null) {
      throw ArgumentError('Invalid period product profile');
    }
    return PeriodProductProfile(
      id: id,
      product: product,
      name: name,
      capacityMl: (json['capacityMl'] as num?)?.toDouble(),
      absorbency: _periodEnum(PeriodProductAbsorbency.values, json['absorbency']),
    );
  }
}

enum PeriodDayLogSource { local, healthConnect }

enum PeriodHealthRecordKind { flow, cervicalMucus }

class PeriodProductEvent {
  const PeriodProductEvent({
    required this.id,
    required this.at,
    required this.product,
    required this.action,
    this.fullnessPercent,
    this.measuredMl,
    this.profileId,
    this.profileName,
    this.profileCapacityMl,
    this.profileAbsorbency,
  });

  final String id;
  final DateTime at;
  final PeriodProduct product;
  final PeriodProductAction action;
  final double? fullnessPercent;
  final double? measuredMl;
  final String? profileId;
  final String? profileName;
  final double? profileCapacityMl;
  final PeriodProductAbsorbency? profileAbsorbency;

  Map<String, dynamic> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'product': product.name,
    'action': action.name,
    if (fullnessPercent != null) 'fullnessPercent': fullnessPercent,
    if (measuredMl != null) 'measuredMl': measuredMl,
    if (profileId != null) 'profileId': profileId,
    if (profileName != null) 'profileName': profileName,
    if (profileCapacityMl != null) 'profileCapacityMl': profileCapacityMl,
    if (profileAbsorbency != null) 'profileAbsorbency': profileAbsorbency!.name,
  };

  factory PeriodProductEvent.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as String? ?? '';
    final at = json['at'] as String? ?? '';
    final product = _periodEnum(PeriodProduct.values, json['product']);
    final action = _periodEnum(PeriodProductAction.values, json['action']);
    if (id.isEmpty || at.isEmpty || product == null || action == null) {
      throw ArgumentError('Invalid period product event');
    }
    return PeriodProductEvent(
      id: id,
      at: DateTime.parse(at),
      product: product,
      action: action,
      fullnessPercent: (json['fullnessPercent'] as num?)?.toDouble().clamp(0, 100).toDouble(),
      measuredMl: (json['measuredMl'] as num?)?.toDouble(),
      profileId: json['profileId'] as String?,
      profileName: json['profileName'] as String?,
      profileCapacityMl: (json['profileCapacityMl'] as num?)?.toDouble(),
      profileAbsorbency: _periodEnum(PeriodProductAbsorbency.values, json['profileAbsorbency']),
    );
  }
}

class PeriodDayLog {
  const PeriodDayLog({
    required this.id,
    required this.date,
    this.flow,
    this.estimatedBleedingMl,
    this.clotLevel,
    this.painLevel,
    this.energy,
    this.sleep,
    this.symptoms = const [],
    this.cervicalMucus,
    this.product,
    this.productEvents = const [],
    this.notes = '',
    this.source = PeriodDayLogSource.local,
    this.sourceRecordId,
    this.sourceRecordKind,
  });

  final String id;
  final DateTime date;
  final PeriodFlow? flow;
  final int? estimatedBleedingMl;
  final PeriodClotLevel? clotLevel;
  final int? painLevel;
  final int? energy;
  final int? sleep;
  final List<String> symptoms;
  final PeriodCervicalMucus? cervicalMucus;
  final PeriodProduct? product;
  final List<PeriodProductEvent> productEvents;
  final String notes;
  final PeriodDayLogSource source;
  final String? sourceRecordId;
  final PeriodHealthRecordKind? sourceRecordKind;

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String().substring(0, 10),
    if (flow != null) 'flow': flow!.name,
    if (estimatedBleedingMl != null) 'bleedMl': estimatedBleedingMl,
    if (clotLevel != null) 'clots': clotLevel!.name,
    if (painLevel != null) 'pain': painLevel,
    if (energy != null) 'energy': energy,
    if (sleep != null) 'sleep': sleep,
    if (symptoms.isNotEmpty) 'symptoms': symptoms,
    if (cervicalMucus != null) 'mucus': cervicalMucus!.name,
    if (product != null) 'product': product!.name,
    if (productEvents.isNotEmpty) 'productEvents': productEvents.map((event) => event.toJson()).toList(),
    if (notes.isNotEmpty) 'notes': notes,
    if (source != PeriodDayLogSource.local) 'source': source.name,
    if (sourceRecordId != null) 'sourceRecordId': sourceRecordId,
    if (sourceRecordKind != null) 'sourceRecordKind': sourceRecordKind!.name,
  };

  factory PeriodDayLog.fromJson(Map<String, dynamic> json) {
    final id = json['id'] as String? ?? '';
    final date = json['date'] as String? ?? '';
    if (id.isEmpty || date.isEmpty) {
      throw ArgumentError('Invalid period day log');
    }
    return PeriodDayLog(
      id: id,
      date: DateTime.parse(date),
      flow: _periodEnum(PeriodFlow.values, json['flow']),
      estimatedBleedingMl: (json['bleedMl'] as num?)?.toInt(),
      clotLevel: _periodEnum(PeriodClotLevel.values, json['clots']),
      painLevel: (json['pain'] as num?)?.toInt(),
      energy: (json['energy'] as num?)?.toInt().clamp(1, 5),
      sleep: (json['sleep'] as num?)?.toInt().clamp(1, 5),
      symptoms: (json['symptoms'] as List?)?.cast<String>() ?? const [],
      cervicalMucus: _periodEnum(PeriodCervicalMucus.values, json['mucus']),
      product: _periodEnum(PeriodProduct.values, json['product']),
      productEvents: [
        for (final event in (json['productEvents'] as List?) ?? const [])
          if (event is Map) PeriodProductEvent.fromJson(event.cast<String, dynamic>()),
      ],
      notes: json['notes'] as String? ?? '',
      source: _periodEnum(PeriodDayLogSource.values, json['source']) ?? PeriodDayLogSource.local,
      sourceRecordId: json['sourceRecordId'] as String?,
      sourceRecordKind: _periodEnum(PeriodHealthRecordKind.values, json['sourceRecordKind']),
    );
  }
}

T? _periodEnum<T extends Enum>(Iterable<T> values, Object? name) {
  if (name is! String) {
    return null;
  }
  for (final value in values) {
    if (value.name == name) return value;
  }
  return null;
}

PeriodPhase phaseForDay(int day, {int cycleLength = 28, int periodLength = 5}) {
  if (day <= 0 || day <= periodLength) {
    return PeriodPhase.menstrual;
  }
  final ovulationDay = (cycleLength / 2).round();
  if (day >= ovulationDay - 2 && day <= ovulationDay + 1) {
    return PeriodPhase.ovulatory;
  }
  if (day > ovulationDay + 1) {
    return PeriodPhase.luteal;
  }
  return PeriodPhase.follicular;
}
