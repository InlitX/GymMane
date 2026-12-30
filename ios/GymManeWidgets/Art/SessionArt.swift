import Foundation

struct SessionArt: Art {
  let pen: Pen
  let facts: Facts
  let load: (String) -> Picture?
  private let plan: PlanDay?
  private let done: Bool
  private let coming: [(day: String, plan: PlanDay)]

  init(pen: Pen, facts: Facts, load: @escaping (String) -> Picture?) {
    self.pen = pen
    self.facts = facts
    self.load = load
    plan = facts.plan(0)
    done = plan?.done ?? facts.done(0)
    coming = facts.coming(7)
  }

  private var open: Bool { !done && (plan != nil || !facts.planned) }
  private var alone: Bool { plan == nil && coming.isEmpty }
  private var name: String { plan?.title ?? facts.word(done ? "ready" : open ? "choose" : "rest") }
  private var soon: String { coming.first.map { "\($0.day) · \($0.plan.title)" } ?? "" }
  private var ending: String {
    done ? (plan == nil ? soon : facts.word("ready")) : facts.word("recover")
  }
  private var detail: String {
    if open { return plan?.detail ?? "" }
    return pen.shape == .big ? ending : soon
  }

  var spoken: String { [name, detail].filter { !$0.isEmpty }.joined(separator: ", ") }

  var tap: Tap? { open ? Tap(action: .play, areas: [play]) : nil }

  func draw() {
    if alone {
      let r = min(min(w, h) * 0.24, 50)
      return titled(name, radius: r, middle: w / 2, room: w - 30) { knob(w / 2, $0, r) }
    }
    switch pen.shape {
    case .box:
      heading(18, 31, w - 34)
      foot()
    case .wide:
      let split = w * 0.45
      heading(22, 34, split - 26)
      foot()
      if let plan {
        list(plan.items, split + 18, 12, w - 18, h - 12, 1)
      } else {
        later(split + 18, 14, w - 20, h - 14)
      }
    case .big:
      if open { button() } else { knob(w - 43, 41, 23) }
      let room = w - (open ? button(for: .big).width : 46) - 52
      pen.text(facts.word("today"), 22, 28, 12, room, c.faint)
      pen.text(name, 22, 51, 22, room, c.text)
      pen.text(detail, 22, 68, 12.5, room, c.soft)
      if let items = plan?.items, !items.isEmpty {
        list(items, 20, 80, w - 18, h - 13, items.count > Int((h - 94) / 34) && w > 320 ? 2 : 1)
      } else {
        later(22, 84, w - 22, h - 16)
      }
    }
  }

  private func button(for shape: Shape) -> CGRect {
    let tall: CGFloat = h < 145 ? 34 : 40
    switch shape {
    case .box: return CGRect(x: 14, y: h - 14 - tall, width: w - 28, height: tall)
    case .wide: return CGRect(x: 18, y: h - 14 - tall, width: w * 0.45 - 18, height: tall)
    case .big:
      let wide = min(w * 0.4, pen.wide(facts.word("start"), 14.5) + 54)
      return CGRect(x: w - 18 - wide, y: 20, width: wide, height: 42)
    }
  }

  private var play: CGRect {
    if alone { return CGRect(x: 0, y: 0, width: w, height: h) }
    let at = button(for: pen.shape)
    return pen.area(at.minX - 6, at.minY - 6, at.maxX + 6, at.maxY + 8)
  }

  private func heading(_ x: CGFloat, _ y: CGFloat, _ room: CGFloat) {
    pen.text(facts.word("today"), x, y, 12, room, c.faint)
    let size: CGFloat = pen.wide(name, 20) <= room * 1.1 ? 20 : 16
    let used = pen.lines(name, x, y + 4 + size, size, room, h > 145 ? 2 : 1, c.text)
    let low = y + 4 + size + CGFloat(used) * size * 1.16 - (size > 16 ? 4 : 2)
    if low < h - 58 { pen.text(detail, x, low, 12, room, c.soft) }
  }

  private func later(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat) {
    let rows = coming.prefix(min(7, max(1, Int((b - t) / 26))))
    guard !rows.isEmpty else { return }
    let row = min((b - t) / CGFloat(rows.count), 42)
    let tight = r - l < 180
    let side: CGFloat = tight ? 46 : 58
    for (i, next) in rows.enumerated() {
      let y = t + row * (CGFloat(i) + 0.5)
      pen.mid(next.day, l, y, 12, side, c.faint)
      let used = r - l < 215 ? 0 : pen.mid(next.plan.detail, r, y, 11.5, (r - l) * 0.32, c.faint, .end) + 10
      pen.mid(next.plan.title, l + side + 9, y, tight ? 13 : 14.5, r - l - side - 9 - used, i == 0 ? c.text : c.soft)
    }
  }

  private func knob(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat) {
    if done {
      pen.dot(x, y, r, c.done)
      pen.icon(.check, x, y, r * 1.05, c.shade)
    } else if open {
      pen.dot(x, y, r, c.ember)
      pen.icon(.play, x + r * 0.07, y, r * 0.86, c.onEmber)
    } else {
      pen.dot(x, y, r, c.done.fade(0.2))
      pen.icon(.cup, x, y, r * 0.98, c.done)
    }
  }

  private func button() {
    let at = button(for: pen.shape)
    let word = facts.word("start")
    pen.box(at.minX, at.minY, at.maxX, at.maxY, at.height / 2, c.ember)
    let room = at.width - 44
    let from = at.midX - (min(room, pen.wide(word, 14.5)) + 18) / 2
    pen.icon(.play, from + 5, at.midY, 14, c.onEmber)
    pen.mid(word, from + 18, at.midY, 14.5, room, c.onEmber)
  }

  private func foot() {
    guard !open else { return button() }
    let at = button(for: pen.shape)
    pen.icon(done ? .check : .cup, at.minX + 16, at.midY, 18, c.done)
    pen.mid(ending, at.minX + 33, at.midY, 13, at.width - 38, c.done)
  }

  private func list(
    _ all: [PlanItem], _ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ cols: Int
  ) {
    let most = Int((b - t) / 30)
    guard most > 0, !all.isEmpty else { return }
    let gap: CGFloat = 16
    let wide = (r - l - gap * CGFloat(cols - 1)) / CGFloat(cols)
    let shown = Array(all.prefix(most * cols))
    let tall = (shown.count + cols - 1) / cols
    let row = min((b - t) / CGFloat(tall), cols == 1 && wide > 200 ? 72 : 46)
    let spare = (b - t - row * CGFloat(tall)) / 2
    let top = t + (cols == 1 && tall < most ? min(6, spare) : spare)
    let side = min(row - (row > 50 ? 12 : 4), 56)
    for (i, item) in shown.enumerated() {
      let x = l + CGFloat(i / tall) * (wide + gap)
      let y = top + row * (CGFloat(i % tall) + 0.5)
      pen.box(x, y - side / 2, x + side, y + side / 2, side * 0.3, c.off.fade(0.6))
      if let image = item.art.flatMap(load) {
        pen.fit(image, x + 3, y - side / 2 + 3, x + side - 3, y + side / 2 - 3, tint: c.text)
      } else {
        pen.icon(.barbell, x + side / 2, y, side * 0.5, c.soft)
      }
      let from = x + side + (side > 44 ? 13 : 9)
      if wide < 200 {
        pen.text(item.name, from, y - 1, 12.5, x + wide - from, c.text)
        pen.text(item.sets, from, y + 12, 10.5, x + wide - from, c.soft)
      } else {
        let used = pen.mid(item.sets, x + wide, y, 11.5, wide * 0.34, c.soft, .end)
        pen.mid(item.name, from, y, 13, x + wide - from - (used > 0 ? used + 8 : 0), c.text)
      }
    }
  }
}
