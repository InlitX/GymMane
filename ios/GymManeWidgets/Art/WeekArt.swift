import Foundation

struct WeekArt: Art {
  let pen: Pen
  let facts: Facts
  private let on: [Bool]
  private let count: Int

  init(pen: Pen, facts: Facts) {
    self.pen = pen
    self.facts = facts
    on = facts.week(0)
    count = on.filter { $0 }.count
  }

  private var tint: Tint { count >= facts.goal ? c.done : c.accent }

  var spoken: String { "\(count)/\(facts.goal)" }

  func draw() {
    switch pen.shape {
    case .box:
      let r = min(h * 0.29, w * 0.31)
      badge(w / 2, 17 + r, r, 8)
      let slot = (w - 28) / 7
      for i in 0..<7 { mark(14 + slot * (CGFloat(i) + 0.5), h - 21, min(slot * 0.36, 7), i) }
    case .wide:
      pen.text(facts.word("week"), 22, 32, 13, w * 0.6, c.soft)
      pen.pair("\(count)", "/\(facts.goal)", 22, 66, 36, w * 0.4)
      pen.parts(w - 44, 43, 21, 6, count, facts.goal, c.off, tint)
      days(14, h - 69, w - 14, h - 13)
    case .big:
      pen.text(facts.word("week"), 22, 36, 17, w * 0.5, c.text)
      pen.pair("\(count)", "/\(facts.goal)", w - 90, 38, 25, 40)
      pen.parts(w - 34, 30, 12, 4.5, count, facts.goal, c.off, tint)
      agenda(54, h - 12, 22)
    }
  }

  private func badge(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ thick: CGFloat) {
    pen.parts(x, y, r, thick, count, facts.goal, c.off, tint)
    let size = r * 0.92
    pen.duo("\(count)", "/\(facts.goal)", x, y + size * 0.355, size, size * 0.52, 0, c.text, c.soft, .middle)
  }

  private func mark(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ i: Int) {
    if on[i] {
      pen.dot(x, y, r, c.ember)
      if r > 6 { pen.icon(.check, x, y, r * 1.05, c.onEmber) }
    } else if i == facts.index {
      pen.hoop(x, y, r, max(1.6, r * 0.13), c.ember)
    } else {
      pen.dot(x, y, r, c.off)
    }
  }

  private func days(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat) {
    let slot = (r - l) / 7
    let size = min(slot * 0.4, (b - t - 14) / 2)
    for i in 0..<7 {
      let x = l + slot * (CGFloat(i) + 0.5)
      pen.text(facts.initial(i), x, t + 9, 10.5, slot, i == facts.index ? c.text : c.faint, .middle)
      mark(x, b - size, size, i)
    }
  }

  private func agenda(_ t: CGFloat, _ b: CGFloat, _ x: CGFloat) {
    let row = (b - t) / 7
    let r = min(row * 0.36, 13)
    for i in 0..<7 {
      let y = t + row * (CGFloat(i) + 0.5)
      let now = i == facts.index
      mark(x + r, y, r, i)
      pen.mid(facts.initial(i), x + r * 2 + 16, y, 12, 18, now ? c.text : c.faint, .middle)
      let from = x + r * 2 + 32
      if let plan = facts.plan(i - facts.index) {
        let used = pen.mid(plan.detail, w - 22, y, 11, w * 0.34, c.faint, .end) + 12
        pen.mid(plan.title, from, y, 13, w - from - 18 - used, now ? c.text : c.soft)
      } else if facts.planned, !on[i], i >= facts.index {
        pen.mid(facts.word("rest"), from, y, 13, w - from - 18, c.faint)
      }
    }
  }
}
