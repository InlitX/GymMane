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

  int get duration =>
      endDate == null ? 0 : endDate!.difference(startDate).inDays;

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

enum PeriodProductAction { checked, changed }

enum PeriodDayLogSource { local, healthConnect }

enum PeriodHealthRecordKind { flow, cervicalMucus }

class PeriodProductEvent {
  const PeriodProductEvent({
    required this.id,
    required this.at,
    required this.product,
    required this.action,
  });

  final String id;
  final DateTime at;
  final PeriodProduct product;
  final PeriodProductAction action;

  Map<String, dynamic> toJson() => {
    'id': id,
    'at': at.toIso8601String(),
    'product': product.name,
    'action': action.name,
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
    if (symptoms.isNotEmpty) 'symptoms': symptoms,
    if (cervicalMucus != null) 'mucus': cervicalMucus!.name,
    if (product != null) 'product': product!.name,
    if (productEvents.isNotEmpty)
      'productEvents': productEvents.map((event) => event.toJson()).toList(),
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
      symptoms: (json['symptoms'] as List?)?.cast<String>() ?? const [],
      cervicalMucus: _periodEnum(PeriodCervicalMucus.values, json['mucus']),
      product: _periodEnum(PeriodProduct.values, json['product']),
      productEvents: [
        for (final event in (json['productEvents'] as List?) ?? const [])
          if (event is Map)
            PeriodProductEvent.fromJson(event.cast<String, dynamic>()),
      ],
      notes: json['notes'] as String? ?? '',
      source:
          _periodEnum(PeriodDayLogSource.values, json['source']) ??
          PeriodDayLogSource.local,
      sourceRecordId: json['sourceRecordId'] as String?,
      sourceRecordKind: _periodEnum(
        PeriodHealthRecordKind.values,
        json['sourceRecordKind'],
      ),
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
