import Foundation

struct MonthArt: Art {
  let pen: Pen
  let facts: Facts
  private let month: Int
  private let date: Int
  private let length: Int
  private let lead: Int
  private let rows: Int
  private let count: Int

  init(pen: Pen, facts: Facts) {
    self.pen = pen
    self.facts = facts
    month = facts.clock.month(facts.today)
    date = facts.clock.date(facts.today)
    length = facts.clock.length(facts.today)
    lead = (facts.index - (date - 1) % 7 + 7) % 7
    rows = (lead + length + 6) / 7
    count = (0..<date).filter(facts.done).count
  }

  var spoken: String { "\(facts.month(month)), \(facts.days(count))" }

  func draw() {
    switch pen.shape {
    case .box:
      head(18, 30, 14)
      grid(14, 41, w - 14, h - 13, numbers: false)
    case .wide:
      let split = w * 0.36
      pen.text(facts.month(month), 22, 36, 16, split - 26, c.text)
      pen.pair("\(count)", facts.word("days"), 22, h * 0.61, min(50, h * 0.33), split - 22)
      before(22, h - 22, split - 24)
      grid(split + 14, 14, w - 16, h - 12, numbers: true)
    case .big:
      head(22, 36, 17)
      let year = h > 330
      grid(15, 48, w - 15, year ? h - 104 : h - 12, numbers: true)
      if year { history(20, h - 88, w - 20, h - 15) }
    }
  }

  private func head(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat) {
    let used = pen.text(facts.days(count), w - x, y, size * 0.88, w * 0.4, c.accent, .end)
    let room = w - x * 2 - used - 10
    let fits = pen.wide(facts.month(month), size * Pen.tight) <= room
    pen.text(fits ? facts.month(month) : facts.shortMonth(month), x, y, size, room, c.text)
  }

  private func past(_ back: Int) -> Int {
    let clock = facts.clock
    let start = clock.shift(facts.today, 1 - date)
    let from = clock.calendar.date(byAdding: .month, value: -back, to: start) ?? start
    let far = clock.between(clock.stamp(from), facts.today)
    return (0..<clock.length(from)).filter { far - $0 >= 0 && facts.done(far - $0) }.count
  }

  private func before(_ x: CGFloat, _ y: CGFloat, _ room: CGFloat) {
    let used = pen.text(facts.month(month - 1), x, y, 11.5, room * 0.72, c.soft)
    pen.text("\(past(1))", x + used + 6, y, 11.5, room * 0.25, c.faint)
  }

  private func history(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat) {
    let n = 12
    let slot = (r - l) / CGFloat(n)
    let totals = (0..<n).map { past(n - 1 - $0) }
    let most = CGFloat(max(1, totals.max() ?? 1))
    let thick = min(slot * 0.56, 17)
    let floor = b - 14
    for (i, total) in totals.enumerated() {
      let x = l + slot * (CGFloat(i) + 0.5)
      let last = i == n - 1
      let tall = max(4, (floor - t - 13) * CGFloat(total) / most)
      pen.box(x - thick / 2, floor - tall, x + thick / 2, floor, 5, total == 0 ? c.off : last ? c.accent : c.faint)
      if total > 0 { pen.text("\(total)", x, floor - tall - 4, 10, slot, last ? c.text : c.soft, .middle) }
      pen.text(facts.shortMonth(month - (n - 1 - i)), x, b, 10, slot - 2, last ? c.text : c.faint, .middle)
    }
  }

  private func grid(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, numbers: Bool) {
    let names = numbers && b - t > 120
    let head: CGFloat = names ? 15 : 0
    let col = (r - l) / 7
    let row = (b - t - head) / CGFloat(rows)
    let tight = min(col, row)
    let cell = tight - (tight > 16 ? 3 : tight * 0.22)
    let half = cell / 2
    if names {
      for i in 0..<7 { pen.text(facts.initial(i), l + col * (CGFloat(i) + 0.5), t + 9, 10, col, c.faint, .middle) }
    }
    for d in 1...length {
      let slot = lead + d - 1
      let x = l + col * (CGFloat(slot % 7) + 0.5)
      let y = t + head + row * (CGFloat(slot / 7) + 0.5)
      let on = d <= date && facts.done(date - d)
      if on {
        pen.box(x - half, y - half, x + half, y + half, cell * 0.32, c.ember)
      } else if d == date {
        pen.frame(x - half, y - half, x + half, y + half, cell * 0.32, max(1.4, cell * 0.07), c.ember)
      } else if !numbers {
        pen.box(x - half, y - half, x + half, y + half, cell * 0.32, d > date ? c.off.fade(0.5) : c.off)
      }
      if numbers {
        let tint = on ? c.onEmber : d == date ? c.text : d > date ? c.faint : c.soft
        pen.mid("\(d)", x, y, min(cell * 0.56, 14), cell, tint, .middle)
      }
    }
  }
}
