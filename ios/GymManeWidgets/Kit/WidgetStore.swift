import Foundation

struct WidgetStore {
  static let pendingKey = "nutri_pending"

  let date: Date
  let clock: DayClock
  let facts: Facts?
  private let defaults: UserDefaults?

  init(at date: Date) {
    let defaults = AppGroup.defaults
    let clock = DayClock(cutoff: defaults?.string(forKey: "day_cutoff"))
    self.date = date
    self.defaults = defaults
    self.clock = clock
    facts = Facts(defaults?.string(forKey: "art_facts"), clock: clock, at: date)
  }

  var followsSystem: Bool { defaults?.string(forKey: "widget_theme") == "system" }

  var dark: Bool { (defaults?.object(forKey: "widget_dark") as? Bool) ?? true }

  func tones(night: Bool) -> Tones? {
    Tones(defaults?.string(forKey: night ? "art_tones_night" : "art_tones"))
  }

  func card(night: Bool) -> Tint? {
    Tint(hex: defaults?.string(forKey: night ? "widget_card_night" : "widget_card") ?? "")
  }

  func picture(_ name: String) -> CanvasPicture? {
    CanvasPicture(AppGroup.container?.appendingPathComponent("home_widget/frames/\(name).png"))
  }

  func exercise(_ path: String) -> CanvasPicture? {
    picture(((path as NSString).lastPathComponent as NSString).deletingPathExtension)
  }

  func vessel(_ vessel: Vessel) -> VesselState? {
    guard text("nutri_on") == "1", let card = facts?.card(vessel.rawValue) else { return nil }
    let value = total(vessel)
    return VesselState(
      vessel: vessel, value: value, goal: number("\(vessel)_goal"), step: number("\(vessel)_step"),
      label: label(value, text("\(vessel)_mode")), card: card)
  }

  func frame(_ vessel: Vessel, _ state: VesselState?) -> CanvasPicture? {
    let count = number("\(vessel)_frames_n")
    guard let state, count > 0 else { return nil }
    return picture("\(vessel)_\(Int((state.share * CGFloat(count)).rounded()))")
  }

  func add(_ vessel: Vessel) {
    let step = number("\(vessel)_step")
    guard let defaults, text("nutri_on") == "1", step > 0 else { return }
    let now = Int(Date().timeIntervalSince1970 * 1000)
    let entry = vessel == .water ? "w,\(now),\(step)" : "s,\(now),\(text("protein_food"))"
    let pending = text(WidgetStore.pendingKey)
    defaults.set(pending.isEmpty ? entry : "\(pending);\(entry)", forKey: WidgetStore.pendingKey)
  }

  var steps: StepsState? {
    guard let facts, defaults?.string(forKey: "steps_goal") != nil else { return nil }
    let on = text("steps_on") == "1"
    let locale = Locale(identifier: text("steps_locale"))
    let saved = savedSteps
    let days = (0..<7).map { saved[clock.stamp(facts.ago(6 - $0))] }
    let read = Date(timeIntervalSince1970: (Double(text("steps_at")) ?? 0) / 1000)
    let late = on && days[6] != nil && date.timeIntervalSince(read) > 90 * 60
    return StepsState(
      days: days, goal: number("steps_goal"), on: on, locale: locale, under: text(on ? "steps_of" : "steps_off"),
      clock: late ? time(read, locale) : "")
  }

  var stepsOn: Bool { text("steps_on") == "1" }

  func save(steps fresh: [String: Int]) {
    let saved = savedSteps
    let days = fresh.map { day, count in "\(day)=\(count > 0 ? count : saved[day] ?? 0)" }
    defaults?.set(days.sorted().joined(separator: ","), forKey: "steps_days")
    defaults?.set("\(Int(Date().timeIntervalSince1970 * 1000))", forKey: "steps_at")
  }

  private var savedSteps: [String: Int] {
    var out: [String: Int] = [:]
    for part in text("steps_days").split(separator: ",") {
      let pair = part.split(separator: "=")
      if pair.count == 2 { out[String(pair[0])] = Int(pair[1]) }
    }
    return out
  }

  private func text(_ key: String) -> String { defaults?.string(forKey: key) ?? "" }

  private func number(_ key: String) -> Int { Int(text(key)) ?? 0 }

  private func total(_ vessel: Vessel) -> Int {
    let today = clock.stamp(clock.day(date))
    let step = number("\(vessel)_step")
    var value = text("nutri_day") == today ? number("\(vessel)_value") : 0
    for item in text(WidgetStore.pendingKey).split(separator: ";") {
      let parts = item.split(separator: ",", omittingEmptySubsequences: false).map(String.init)
      guard parts.count == 3, parts[0] == (vessel == .water ? "w" : "s"), let at = Double(parts[1]),
            clock.stamp(clock.day(Date(timeIntervalSince1970: at / 1000))) == today
      else { continue }
      value += vessel == .water ? Int(parts[2]) ?? 0 : step
    }
    return value
  }

  private func label(_ value: Int, _ mode: String) -> String {
    switch mode {
    case "L":
      let tenths = Int((Double(value) / 100).rounded())
      let point = text("nutri_dec").isEmpty ? "." : text("nutri_dec")
      return tenths % 10 == 0 ? "\(tenths / 10)" : "\(tenths / 10)\(point)\(tenths % 10)"
    case "oz":
      return "\(Int((Double(value) / 29.5735).rounded()))"
    default:
      return "\(value)"
    }
  }

  private func time(_ date: Date, _ locale: Locale) -> String {
    let format = DateFormatter()
    format.locale = locale
    format.dateStyle = .none
    format.timeStyle = .short
    return format.string(from: date)
  }
}
