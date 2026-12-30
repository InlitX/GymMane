import Foundation

struct DayClock {
  let calendar: Calendar
  private let cutoff: Int

  init(cutoff: String?, zone: TimeZone = .current) {
    var gregorian = Calendar(identifier: .gregorian)
    gregorian.timeZone = zone
    calendar = gregorian
    self.cutoff = min(6, max(0, Int(cutoff ?? "") ?? 0))
  }

  func day(_ date: Date) -> Date {
    let noon = calendar.date(bySettingHour: 12, minute: 0, second: 0, of: date) ?? date
    return calendar.component(.hour, from: date) < cutoff ? shift(noon, -1) : noon
  }

  func shift(_ date: Date, _ days: Int) -> Date {
    calendar.date(byAdding: .day, value: days, to: date) ?? date
  }

  func stamp(_ day: Date) -> String {
    let parts = calendar.dateComponents([.year, .month, .day], from: day)
    func pad(_ value: Int?, _ size: Int) -> String {
      let digits = String(value ?? 0)
      return String(repeating: "0", count: max(0, size - digits.count)) + digits
    }
    return "\(pad(parts.year, 4))-\(pad(parts.month, 2))-\(pad(parts.day, 2))"
  }

  func weekday(_ day: Date) -> Int { (calendar.component(.weekday, from: day) + 5) % 7 }

  func month(_ day: Date) -> Int { calendar.component(.month, from: day) - 1 }

  func date(_ day: Date) -> Int { calendar.component(.day, from: day) }

  func length(_ day: Date) -> Int { calendar.range(of: .day, in: .month, for: day)?.count ?? 30 }

  func between(_ stamp: String, _ day: Date) -> Int {
    let at = stamp.split(separator: "-").compactMap { Int($0) }
    guard at.count == 3,
          let from = calendar.date(from: DateComponents(year: at[0], month: at[1], day: at[2], hour: 12))
    else { return 0 }
    return max(0, Int((day.timeIntervalSince(from) / 86_400).rounded()))
  }

  func nextTurn(after now: Date) -> Date {
    let next = calendar.startOfDay(for: shift(day(now), 1))
    return calendar.date(bySettingHour: cutoff, minute: 0, second: 0, of: next) ?? next
  }
}
