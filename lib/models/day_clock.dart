const int kMaxDayCutoff = 6;

int dayCutoffHour = 0;

bool _isDayValue(DateTime t) =>
    t.hour == 0 && t.minute == 0 && t.second == 0 && t.millisecond == 0 && t.microsecond == 0;

DateTime dayOf(DateTime t) {
  final early = dayCutoffHour > 0 && t.hour < dayCutoffHour && !_isDayValue(t);
  return DateTime(t.year, t.month, early ? t.day - 1 : t.day);
}

DateTime todayDate() => dayOf(DateTime.now());

DateTime atClock(DateTime day, int hour, int minute) {
  final at = DateTime(day.year, day.month, day.day, hour, minute);
  return dayCutoffHour > 0 && hour < dayCutoffHour ? DateTime(day.year, day.month, day.day + 1, hour, minute) : at;
}
