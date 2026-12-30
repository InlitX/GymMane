import Foundation

struct StepsState {
  let days: [Int?]
  let goal: Int
  let on: Bool
  let locale: Locale
  let under: String
  let clock: String

  var known: Bool { on && days.last.flatMap { $0 } != nil }
  var today: Int { days.last.flatMap { $0 } ?? 0 }
  var share: CGFloat { goal <= 0 ? 0 : min(1, max(0, CGFloat(today) / CGFloat(goal))) }
  var done: Bool { goal > 0 && today >= goal }
  var line: String { clock.isEmpty ? under : "\(under) · \(clock)" }

  var count: String {
    guard known else { return "–" }
    let format = NumberFormatter()
    format.numberStyle = .decimal
    format.locale = locale
    return format.string(from: NSNumber(value: today)) ?? "\(today)"
  }
}

struct StepsArt: Art {
  let pen: Pen
  let facts: Facts
  let state: StepsState?

  var spoken: String { state.map { "\($0.count) \($0.line)" } ?? "" }

  func draw() {
    guard let state else { return }
    switch pen.shape {
    case .box:
      badge(state, w / 2, h / 2, min(w, h) / 2 - 20)
    case .wide:
      let r = min(h / 2 - 17, w * 0.21)
      badge(state, 17 + r, h / 2, r)
      bars(state, 49 + r * 2, w - 22, 24, h - 18)
    case .big:
      let used = label(state.count, 22, 52, 38, w * 0.55, c.text)
      label(state.line, 31 + used, 52, 14, w - 53 - used, c.soft)
      let foot = min(h * 0.4, 120)
      let low = h - foot - 12
      let steps = min(36, max(18, Int((w / 12.5).rounded())))
      trail(state, 30, w - 30, (70 + low) / 2, (low - 70) * 0.3, steps)
      bars(state, 22, w - 22, h - foot + 4, h - 18)
    }
  }

  @discardableResult
  private func label(
    _ value: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ room: CGFloat, _ tint: Tint, _ side: Side = .start
  ) -> CGFloat {
    let used = pen.wide(value, size)
    return pen.text(value, x, y, used > room && room > 0 ? size * room / used * 0.995 : size, room, tint, side)
  }

  private func badge(_ state: StepsState, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat) {
    let size = min(24, max(13, r * 0.33))
    ring(state, x, y, r, Int((.pi * r / (size * 0.86)).rounded()) * 2, size)
    let inner = r * 1.3
    label(state.count, x, y + r * 0.08, r * 0.5, inner, c.text, .middle)
    label(state.under, x, y + r * 0.36, min(16, max(10, r * 0.21)), inner * 0.86, c.soft, .middle)
    if !state.clock.isEmpty {
      label(state.clock, x, y + r * 0.6, min(13, max(9, r * 0.17)), inner * 0.6, c.faint, .middle)
    }
  }

  private func ring(_ state: StepsState, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ n: Int, _ size: CGFloat) {
    for i in 0..<n {
      let turn = 360 * (CGFloat(i) + 0.5) / CGFloat(n)
      let angle = (turn - 90) * .pi / 180
      let off = r + size * 0.19 * (i % 2 == 0 ? 1 : -1)
      stamp(state, x + cos(angle) * off, y + sin(angle) * off, turn + 90, size, i, n)
    }
  }

  private func trail(_ state: StepsState, _ from: CGFloat, _ to: CGFloat, _ y: CGFloat, _ lift: CGFloat, _ n: Int) {
    let size: CGFloat = 21
    let waves: CGFloat = 1.5
    for i in 0..<n {
      let part = (CGFloat(i) + 0.5) / CGFloat(n)
      let phase = part * waves * 2 * .pi
      let angle = atan2(-cos(phase) * lift * waves * 2 * .pi, to - from)
      let off = size * 0.24 * (i % 2 == 0 ? -1 : 1)
      let x = from + (to - from) * part - sin(angle) * off
      stamp(state, x, y - sin(phase) * lift + cos(angle) * off, angle * 180 / .pi + 90, size, i, n)
    }
  }

  private func stamp(
    _ state: StepsState, _ x: CGFloat, _ y: CGFloat, _ turn: CGFloat, _ size: CGFloat, _ i: Int, _ n: Int
  ) {
    let now = state.known && state.today > 0 ? max(state.share * CGFloat(n), 0.6) : 0
    let part = min(1, max(0, now - CGFloat(i)))
    func sole(_ tint: Tint) {
      let left = i % 2 == 0
      pen.ink.path(
        StepsArt.sole, at: CGPoint(x: pen.flip(x), y: y), turn: pen.rtl ? -turn : turn,
        scale: CGSize(width: left == pen.rtl ? size : -size, height: size), tint: tint)
    }
    if part < 1 { sole(c.off) }
    guard part > 0 else { return }
    let fade = state.done ? 1 : 0.5 + 0.5 * min(1, CGFloat(i + 1) / max(now, 1))
    sole((state.done ? c.done : c.accent).fade(fade * part))
  }

  private func bars(_ state: StepsState, _ from: CGFloat, _ to: CGFloat, _ top: CGFloat, _ bottom: CGFloat) {
    let counts = state.days.map { $0 ?? 0 }
    let floor = bottom - 18
    let tall = floor - top
    let most = CGFloat(max(state.goal, counts.max() ?? 1, 1))
    let slot = (to - from) / CGFloat(max(counts.count, 1))
    let thick = min(slot * 0.46, 15)
    goalLine(from + slot / 2 - thick / 2, to - slot / 2 + thick / 2, floor - tall * CGFloat(state.goal) / most)
    for (i, count) in counts.enumerated() {
      let last = i == counts.count - 1
      let x = from + slot * (CGFloat(i) + 0.5)
      let size = max(tall * CGFloat(count) / most, min(thick, 4))
      let met = state.goal > 0 && count >= state.goal
      let tint = count <= 0 ? c.off : met ? c.done : last ? c.accent : c.faint
      pen.box(x - thick / 2, floor - size, x + thick / 2, floor, min(thick, size) / 2, tint)
      let name = facts.initial((facts.index + i + 1) % 7)
      pen.text(name, x, bottom, 11, slot, last ? c.text : c.soft, .middle)
    }
  }

  private static let sole: [Move] = [
    .to(CGPoint(x: -0.03, y: -0.5)),
    .cubic(CGPoint(x: 0.12, y: -0.52), CGPoint(x: 0.24, y: -0.38), CGPoint(x: 0.24, y: -0.2)),
    .cubic(CGPoint(x: 0.24, y: -0.07), CGPoint(x: 0.17, y: 0), CGPoint(x: 0.15, y: 0.1)),
    .cubic(CGPoint(x: 0.06, y: 0.13), CGPoint(x: -0.05, y: 0.13), CGPoint(x: -0.13, y: 0.1)),
    .cubic(CGPoint(x: -0.14, y: 0), CGPoint(x: -0.22, y: -0.1), CGPoint(x: -0.22, y: -0.24)),
    .cubic(CGPoint(x: -0.22, y: -0.4), CGPoint(x: -0.14, y: -0.49), CGPoint(x: -0.03, y: -0.5)),
    .close,
    .to(CGPoint(x: -0.12, y: 0.19)),
    .cubic(CGPoint(x: -0.04, y: 0.22), CGPoint(x: 0.06, y: 0.22), CGPoint(x: 0.15, y: 0.19)),
    .cubic(CGPoint(x: 0.18, y: 0.36), CGPoint(x: 0.14, y: 0.5), CGPoint(x: 0.02, y: 0.5)),
    .cubic(CGPoint(x: -0.11, y: 0.5), CGPoint(x: -0.15, y: 0.36), CGPoint(x: -0.12, y: 0.19)),
    .close,
  ]
}
