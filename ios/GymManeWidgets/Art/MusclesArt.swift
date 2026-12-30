import Foundation

struct MusclesArt: Art {
  let pen: Pen
  let facts: Facts
  private let share: CGFloat?

  init(pen: Pen, facts: Facts) {
    self.pen = pen
    self.facts = facts
    let aimed = facts.muscles.filter { $0.target > 0 }
    let need = aimed.map(\.target).reduce(0, +)
    let have = aimed.map { min($0.sets, $0.target) }.reduce(0, +)
    share = need > 0 ? have / need : nil
  }

  private var percent: String { share.map { "\(Int(($0 * 100).rounded()))%" } ?? "" }

  var spoken: String {
    facts.muscles.isEmpty ? facts.word("empty") : [percent, facts.word("sets")].filter { !$0.isEmpty }.joined(separator: " ")
  }

  func draw() {
    let rows = facts.muscles
    guard !rows.isEmpty else { return notice(facts.word("empty")) }
    switch pen.shape {
    case .box:
      table(17, 12, w - 17, h - 12, min(6, max(3, Int((h - 24) / 28))), 1)
    case .wide:
      head(20, 32, 15)
      table(20, 40, w - 20, h - 12, min(7, max(2, Int((h - 52) / 24))), 2)
    case .big:
      head(22, 36, 17)
      let fit = max(4, Int((h - 62) / 30))
      let single = fit >= rows.count
      table(22, 48, w - 22, h - 14, min(fit, single ? rows.count : (rows.count + 1) / 2), single ? 1 : 2)
    }
  }

  private func head(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat) {
    let tint = (share ?? 0) >= 1 ? c.done : c.accent
    let used = pen.text(percent, w - x, y, size * 0.9, 60, tint, .end)
    pen.text(facts.word("sets"), x, y, size, w - x * 2 - used - 10, c.text)
  }

  private func table(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ most: Int, _ cols: Int) {
    let shown = Array(facts.muscles.prefix(most * cols))
    let tall = min(most, (shown.count + cols - 1) / cols)
    let row = min((b - t) / CGFloat(tall), 52)
    let top = tall < most ? t : (t + b - row * CGFloat(tall)) / 2
    let gap: CGFloat = 18
    let wide = (r - l - gap * CGFloat(cols - 1)) / CGFloat(cols)
    let size = min(13.5, max(10.5, row * 0.42))
    for (i, muscle) in shown.enumerated() {
      let x = l + CGFloat(i / tall) * (wide + gap)
      let base = top + row * (CGFloat(i % tall) + 0.5) + size * 0.1
      let goal = muscle.target > 0 ? "/\(muscle.goal)" : ""
      let tint = muscle.done ? c.done : c.text
      let used = pen.duo(muscle.label, goal, x + wide, base, size, size * 0.86, 0, tint, c.faint, .end)
      pen.text(muscle.name, x, base, size, wide - used - 8, c.text)
      pen.bar(x, base + size * 0.62, x + wide, min(5.5, max(3.5, row * 0.13)), muscle.share, c.off, tint)
    }
  }
}
