import Foundation

struct TodayArt: Art {
  let pen: Pen
  let facts: Facts
  private let plan: PlanDay?
  private let done: Bool

  init(pen: Pen, facts: Facts) {
    self.pen = pen
    self.facts = facts
    plan = facts.plan(0)
    done = plan?.done ?? facts.done(0)
  }

  private var name: String { plan?.title ?? facts.word(done ? "ready" : "rest") }

  var spoken: String { done && plan != nil ? "\(name), \(facts.word("ready"))" : name }

  func draw() {
    switch facts.coming(1).isEmpty ? .box : pen.shape {
    case .box:
      titled(name, radius: min(min(w, h) * 0.22, 46), middle: w / 2, room: w - 30) {
        mark(w / 2, $0, min(min(w, h) * 0.22, 46))
      }
    case .wide:
      let split = w * 0.44
      let r = min(h * 0.22, 36)
      titled(name, radius: r, middle: split / 2 + 4, room: split - 30) { mark(split / 2 + 4, $0, r) }
      next(split + 14, 16, w - 20, h - 16, 14)
    case .big:
      let r: CGFloat = 26
      mark(22 + r, 22 + r, r)
      pen.text(facts.word("today"), 38 + r * 2, 15.3 + r, 15.5, w - 60 - r * 2, c.faint)
      pen.text(name, 38 + r * 2, 39.6 + r, 21, w - 60 - r * 2, c.text)
      next(24, 88, w - 24, h - 14, 14.5)
    }
  }

  private func mark(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat) {
    if done {
      pen.dot(x, y, r, c.accent)
      pen.icon(.check, x, y, r * 1.1, c.shade)
    } else if plan == nil {
      pen.dot(x, y, r, c.done.fade(0.2))
      pen.icon(.cup, x, y, r * 0.98, c.done)
    } else {
      pen.hoop(x, y, r, max(2, r * 0.11), c.accent)
      pen.icon(.barbell, x, y, r * 1.05, c.accent)
    }
  }

  private func next(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ size: CGFloat) {
    let rows = facts.coming(min(7, max(1, Int((b - t) / (size * 1.75)))))
    guard !rows.isEmpty else { return }
    let row = min((b - t) / CGFloat(rows.count), size * 2.9)
    let top = (t + b - row * CGFloat(rows.count)) / 2
    let side = min((r - l) * 0.42, rows.map { pen.wide($0.day, size * 0.84) }.max() ?? 0)
    for (i, next) in rows.enumerated() {
      let y = top + row * (CGFloat(i) + 0.5)
      pen.mid(next.day, l, y, size * 0.84, side, c.faint)
      let more = r - l > 215 ? pen.mid(next.plan.detail, r, y, size * 0.82, (r - l) * 0.34, c.faint, .end) + 10 : 0
      pen.mid(next.plan.title, l + side + 12, y, size, r - l - side - 12 - more, i == 0 ? c.text : c.soft)
    }
  }
}
