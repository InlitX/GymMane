class PeriodProductReminderPlan {
  const PeriodProductReminderPlan({this.preDueAt, this.overdueAt});

  final DateTime? preDueAt;
  final DateTime? overdueAt;

  static PeriodProductReminderPlan calculate({
    required DateTime dueAt,
    required DateTime now,
    required int leadMinutes,
  }) {
    DateTime? preDueAt;
    if (dueAt.isAfter(now)) {
      final proposed = dueAt.subtract(Duration(minutes: leadMinutes.clamp(0, 1440).toInt()));
      preDueAt = proposed.isAfter(now) ? proposed : now.add(const Duration(seconds: 1));
    }
    final proposedOverdue = dueAt.add(const Duration(hours: 1));
    final overdueAt = proposedOverdue.isAfter(now) ? proposedOverdue : null;
    return PeriodProductReminderPlan(preDueAt: preDueAt, overdueAt: overdueAt);
  }
}
