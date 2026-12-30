import Foundation

struct HeatArt: Art {
  let pen: Pen
  let facts: Facts

  var spoken: String { "\(facts.word("yearDays")), \(facts.word("streak")) \(facts.streak)" }

  func draw() {
    switch pen.shape {
    case .box:
      head(17, 30, 14)
      weave(16, 42, w - 16, h - 15, 1, names: false)
    case .wide:
      head(20, 32, 16)
      weave(18, 42, w - 18, h - 14, 1, names: true)
    case .big:
      head(22, 36, 18)
      weave(20, 48, w - 20, h - 14, blocks(), names: true)
    }
  }

  private func blocks() -> Int {
    let room = h - 62
    func cell(_ n: Int) -> CGFloat { min((room / CGFloat(n) - 20) / 7, (w - 40) * CGFloat(n) / 53) }
    return (2...5).reduce(1) { cell($1) > cell($0) ? $1 : $0 }
  }

  private func head(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat) {
    let used = pen.text("\(facts.streak)", w - x, y, size * 0.95, w * 0.25, c.accent, .end)
    pen.icon(.flame, w - x - used - size * 0.65, y - size * 0.34, size * 1.15, c.accent)
    let name = facts.word(w < 210 ? "activity" : "yearDays")
    pen.text(name, x, y, size, w - x * 2 - used - size * 1.6 - 8, c.text)
  }

  private func weave(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ blocks: Int, names: Bool) {
    let part = (b - t) / CGFloat(blocks)
    let head: CGFloat = names ? 14 : 0
    let foot: CGFloat = blocks > 1 ? 8 : 0
    let step = (part - head - foot + 2.5) / 7
    guard step > 0 else { return }
    let gap = min(3, step * 0.2)
    let cell = step - gap
    let cols = min(53 / blocks + 1, max(1, Int((r - l + gap) / step)))
    let pace = cols > 1 ? min((r - l - cell) / CGFloat(cols - 1), step * 1.35) : step
    for k in 0..<blocks {
      let top = t + part * CGFloat(k) + head
      var last = -1
      var free = l
      for col in 0..<cols {
        let weeks = (blocks - 1 - k) * cols + cols - 1 - col
        let x = l + pace * CGFloat(col)
        let month = facts.clock.month(facts.ago(facts.index + weeks * 7))
        if names, month != last {
          let word = facts.shortMonth(month)
          if last != -1 || col == 0, x >= free, x + pen.wide(word, 10) <= r {
            free = x + pen.text(word, x, top - 5, 10, 40, c.faint) + 8
          }
          last = month
        }
        for i in 0..<7 {
          let far = facts.index - i + weeks * 7
          guard far >= 0 else { continue }
          let y = top + step * CGFloat(i)
          pen.box(x, y, x + cell, y + cell, cell * 0.28, c.heat[min(4, max(0, facts.level(far)))])
        }
      }
    }
  }
}
