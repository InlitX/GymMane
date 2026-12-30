import Foundation

struct StreakArt: Art {
  let pen: Pen
  let facts: Facts

  private var count: String { "\(facts.streak)" }
  private var unit: String { facts.word("days") }
  private var flame: Tint { facts.streak > 0 ? c.accent : c.faint }
  private var trained: Int { facts.week(0).filter { $0 }.count }

  var spoken: String { "\(count) \(unit), \(trained)/\(facts.goal)" }

  func draw() {
    switch pen.shape {
    case .box:
      title(20, 30)
      pen.pair(count, unit, 20, h * 0.53, min(50, h * 0.31), w - 36)
      chain(13, h * 0.64, w - 13, h - 13, 1)
    case .wide:
      let half = w * 0.4
      title(22, 34)
      pen.pair(count, unit, 22, h * 0.6, min(58, h * 0.38), half - 24)
      foot(22, h - 22, half - 26)
      chain(half + 10, 18, w - 16, h - 14, 4)
    case .big:
      pen.icon(.flame, 38, 44, 44, flame)
      let left = w - 102 - pen.pair(count, unit, 66, 59, 46, w * 0.6 - 60)
      let tint = trained >= facts.goal ? c.done : c.text
      pen.text("\(trained)/\(facts.goal)", w - 24, 42, 19, w * 0.26, tint, .end)
      pen.text(facts.word("week"), w - 24, 59, 12, min(w * 0.28, left), c.soft, .end)
      let weeks = Int(((h - 108) / 31).rounded())
      chain(18, 80, w - 18, h - 14, min(9, max(3, weeks)))
    }
  }

  private func title(_ x: CGFloat, _ y: CGFloat) {
    pen.icon(.flame, x + 7, y - 5, 20, flame)
    pen.text(facts.word("streak"), x + 21, y, 14, (w < 210 ? w : w * 0.4) - x - 36, c.text)
  }

  private func foot(_ x: CGFloat, _ y: CGFloat, _ room: CGFloat) {
    let tint = trained >= facts.goal ? c.done : c.text
    let used = pen.text("\(trained)/\(facts.goal)", x, y, 14, room * 0.4, tint)
    pen.text(facts.word("week"), x + used + 6, y, 11.5, room - used - 6, c.soft)
  }
}
