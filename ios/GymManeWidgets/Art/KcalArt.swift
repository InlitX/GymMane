import Foundation

struct KcalArt: Art {
  let pen: Pen
  let facts: Facts

  private let icons: [Icon] = [.egg, .grains, .drop]
  private var tints: [Tint] { [c.protein, c.carbs, c.fat] }

  var spoken: String {
    guard let food = facts.food else { return facts.notice }
    return "\(food.left) \(state(food)), \(food.eaten) / \(food.goal)"
  }

  func draw() {
    guard let food = facts.food else { return notice(facts.notice) }
    switch pen.shape {
    case .box:
      let r = min(h * 0.32, w * 0.34)
      hero(food, w / 2, 16 + r, r, 9)
      let slot = (w - 28) / 3
      for (i, macro) in food.macros.prefix(3).enumerated() {
        let x = 14 + slot * CGFloat(i)
        pen.icon(icons[i], x + 9, h - 18, 11, tints[i])
        pen.bar(x + 19, h - 18, x + slot - 5, 5, macro.share, c.off, tints[i])
      }
    case .wide:
      wide(food, 0, h)
    case .big:
      let top = min(h * 0.6, 205)
      wide(food, 4, top)
      columns(food.week, 20, max(top + 12, h - 170), w - 20, h - 14, c.accent, met: c.accent)
    }
  }

  private func state(_ food: FoodDay) -> String { facts.word(food.over ? "over" : "left") }

  private func hero(_ food: FoodDay, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ thick: CGFloat) {
    pen.ring(x, y, r, thick, food.share, c.off, food.over ? c.danger : c.accent)
    pen.text(food.left, x, y + r * 0.13, r * 0.56, r * 1.42, food.over ? c.danger : c.text, .middle)
    pen.text(state(food), x, y + r * 0.42, min(13, max(9.5, r * 0.22)), r * 1.25, c.soft, .middle)
  }

  private func wide(_ food: FoodDay, _ t: CGFloat, _ b: CGFloat) {
    let r = min((b - t) / 2 - 18, w * 0.2)
    hero(food, 20 + r, (t + b) / 2, r, 10)
    let x = 44 + r * 2
    let tall = min(b - t - 24, 140)
    let top = (t + b - tall) / 2
    pen.icon(.flame, x + 7, top + 13, 17, c.warn)
    pen.pair(food.eaten, "/ \(food.goal)", x + 20, top + 20, 20, w - x - 42)
    macros(food, x, top + 28, w - 22, top + tall)
  }

  private func macros(_ food: FoodDay, _ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat) {
    let row = min((b - t) / 3, 42)
    let top = (t + b - row * 3) / 2
    let tight = r - l < 125
    for (i, macro) in food.macros.prefix(3).enumerated() {
      let y = top + row * (CGFloat(i) + 0.46)
      pen.icon(icons[i], l + 5.5, y - 4, 13, tints[i])
      let goal = tight ? "/\(macro.goal)" : "/ \(macro.goal) g"
      let used = pen.duo(macro.value, goal, r, y, tight ? 11.5 : 12.5, tight ? 10 : 11, tight ? 1 : 3, c.text, c.faint, .end)
      pen.text(macro.name, l + 16, y, tight ? 11 : 12, r - l - used - 22, c.soft)
      pen.bar(l, y + min(9, row * 0.27), r, 5.5, macro.share, c.off, tints[i])
    }
  }
}
