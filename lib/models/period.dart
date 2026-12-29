class PeriodEntry {
  const PeriodEntry({required this.id, required this.startDate, this.endDate});

  final String id;
  final DateTime startDate;
  final DateTime? endDate;

  int get duration => endDate == null ? 0 : endDate!.difference(startDate).inDays;

  Map<String, dynamic> toJson() => {
    'id': id,
    's': startDate.toIso8601String().substring(0, 10),
    if (endDate != null) 'e': endDate!.toIso8601String().substring(0, 10),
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
    );
  }
}
