import Foundation

private typealias Json = [String: Any]

struct PlanItem {
  let name: String
  let sets: String
  let art: String?
}

struct PlanDay {
  let title: String
  let detail: String
  let done: Bool
  let items: [PlanItem]
}

struct MuscleRow {
  let name: String
  let sets: CGFloat
  let target: CGFloat
  let label: String
  let goal: String
  let level: Int

  var share: CGFloat { target <= 0 ? 0 : min(1, max(0, sets / target)) }
  var done: Bool { target > 0 && sets >= target - 0.01 }
}

struct Macro {
  let name: String
  let value: String
  let goal: String
  let share: CGFloat
}

struct FoodDay {
  let left: String
  let over: Bool
  let eaten: String
  let goal: String
  let share: CGFloat
  let macros: [Macro]
  let week: [CGFloat]
}

struct FoodCard {
  let title: String
  let goal: String
  let pill: String
}

struct Facts {
  let clock: DayClock
  let today: Date
  let rtl: Bool
  let streak: Int
  let goal: Int
  let index: Int
  let muscles: [MuscleRow]
  let body: [MuscleRow]
  let planned: Bool
  let notice: String
  let food: FoodDay?

  private let first: Int
  private let shift: Int
  private let levels: [Int]
  private let states: [Int]
  private let names: [String]
  private let shorts: [String]
  private let months: [String]
  private let counts: [String]
  private let words: [String: String]
  private let plan: Json
  private let meals: Json

  init?(_ raw: String?, clock: DayClock, at date: Date) {
    guard let data = raw?.data(using: .utf8),
          let json = (try? JSONSerialization.jsonObject(with: data)) as? Json
    else { return nil }
    self.clock = clock
    today = clock.day(date)
    rtl = json["rtl"] as? Bool ?? false
    streak = json.int("streak")
    goal = json["goal"] == nil ? 4 : json.int("goal")
    first = json["first"] == nil ? 1 : json.int("first")
    shift = clock.between(json.text("end"), today)
    index = (clock.weekday(today) - (first - 1) + 7) % 7
    levels = json.text("levels").compactMap(\.wholeNumberValue)
    states = json.text("states").compactMap(\.wholeNumberValue)
    names = json["names"] as? [String] ?? []
    shorts = json["shorts"] as? [String] ?? []
    months = json["months"] as? [String] ?? []
    counts = json["counts"] as? [String] ?? []
    words = json["words"] as? [String: String] ?? [:]
    plan = json["plan"] as? Json ?? [:]
    planned = !plan.isEmpty
    muscles = json.list("muscles").map(Facts.muscle)
    body = json.list("body").map(Facts.muscle)
    meals = json["food"] as? Json ?? [:]
    notice = meals.text("off")
    food = Facts.food(meals, shift: shift)
  }

  func word(_ key: String) -> String { words[key] ?? "" }

  func initial(_ slot: Int) -> String { names.at((first - 1 + slot) % 7) ?? "" }

  func month(_ i: Int) -> String { months.at((i % 12 + 12) % 12) ?? "" }

  func shortMonth(_ i: Int) -> String { word("m\((i % 12 + 12) % 12)") }

  func days(_ n: Int) -> String { counts.at(n) ?? "\(n)" }

  func level(_ back: Int) -> Int { levels.at(levels.count - 1 - (back - shift)) ?? 0 }

  func done(_ back: Int) -> Bool { states.at(states.count - 1 - (back - shift)) == 1 }

  func ago(_ back: Int) -> Date { clock.shift(today, -back) }

  func week(_ back: Int) -> [Bool] {
    (0..<7).map { i in
      let far = index - i + back * 7
      return far >= 0 && done(far)
    }
  }

  func weekday(_ ahead: Int) -> String { shorts.at(clock.weekday(ago(-ahead))) ?? "" }

  func plan(_ ahead: Int) -> PlanDay? {
    guard let day = plan[clock.stamp(ago(-ahead))] as? Json else { return nil }
    return PlanDay(
      title: day.text("title"),
      detail: day.text("detail"),
      done: day["done"] as? Bool ?? false,
      items: day.list("items").map {
        PlanItem(name: $0.text("name"), sets: $0.text("sets"), art: $0["art"] as? String)
      })
  }

  func coming(_ most: Int) -> [(day: String, plan: PlanDay)] {
    var out: [(day: String, plan: PlanDay)] = []
    for ahead in 1...13 where out.count < most {
      if let next = plan(ahead) { out.append((ahead == 1 ? word("tomorrow") : weekday(ahead), next)) }
    }
    return out
  }

  func trail(_ key: String) -> [CGFloat] { Facts.trail(meals, key, shift: shift) }

  func card(_ key: String) -> FoodCard? {
    guard let card = meals["\(key)Card"] as? Json else { return nil }
    return FoodCard(title: card.text("title"), goal: card.text("goal"), pill: card.text("pill"))
  }

  private static func muscle(_ row: Json) -> MuscleRow {
    MuscleRow(
      name: row.text("name"), sets: row.number("sets"), target: row.number("target"), label: row.text("label"),
      goal: row.text("goal"), level: row.int("level"))
  }

  private static func trail(_ meals: Json, _ key: String, shift: Int) -> [CGFloat] {
    let list = meals[key] as? [NSNumber] ?? []
    return (0..<7).map { i in list.at(i + shift).map { CGFloat($0.doubleValue) } ?? 0 }
  }

  private static func food(_ meals: Json, shift: Int) -> FoodDay? {
    guard let now = meals[shift == 0 ? "today" : "empty"] as? Json else { return nil }
    return FoodDay(
      left: now.text("left"),
      over: now["over"] as? Bool ?? false,
      eaten: now.text("eaten"),
      goal: now.text("goal"),
      share: now.number("share"),
      macros: now.list("macros").map {
        Macro(name: $0.text("name"), value: $0.text("value"), goal: $0.text("goal"), share: $0.number("share"))
      },
      week: trail(meals, "kcal", shift: shift))
  }
}

extension Array {
  func at(_ index: Int) -> Element? { indices.contains(index) ? self[index] : nil }
}

extension Dictionary where Key == String, Value == Any {
  fileprivate func text(_ key: String) -> String { self[key] as? String ?? "" }

  fileprivate func int(_ key: String) -> Int { (self[key] as? NSNumber)?.intValue ?? 0 }

  fileprivate func number(_ key: String) -> CGFloat { CGFloat((self[key] as? NSNumber)?.doubleValue ?? 0) }

  fileprivate func list(_ key: String) -> [[String: Any]] { self[key] as? [[String: Any]] ?? [] }
}
