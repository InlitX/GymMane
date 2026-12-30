import Foundation

enum Vessel: String {
  case water, protein

  var icon: Icon { self == .water ? .drop : .bolt }

  func tone(_ tones: Tones) -> Tint { self == .water ? tones.water : tones.protein }
}

struct VesselState {
  let vessel: Vessel
  let value: Int
  let goal: Int
  let step: Int
  let label: String
  let card: FoodCard

  var share: CGFloat { goal <= 0 ? 0 : min(1, max(0, CGFloat(value) / CGFloat(goal))) }
  var done: Bool { goal > 0 && value >= goal }
  var pace: CGFloat { goal <= 0 ? 0 : CGFloat(step) / CGFloat(goal) }
}

struct VesselArt: Art {
  let pen: Pen
  let facts: Facts
  let state: VesselState?
  let frame: Picture?

  var spoken: String { state.map { "\($0.label) \($0.card.goal)" } ?? facts.notice }

  var tap: Tap? {
    guard let state, state.step > 0, let frame else { return nil }
    let bottle = pen.area(0, 0, start(frame), h)
    let at = pill(frame)
    return Tap(action: .add, areas: [bottle, pen.area(at.minX - 5, at.minY - 5, at.maxX + 5, at.maxY + 14)])
  }

  func draw() {
    guard let state, let frame else { return notice(facts.notice) }
    let tint = state.vessel.tone(c)
    let ink = state.done ? c.done : c.text
    let x = start(frame)
    let at = pill(frame)
    switch pen.shape {
    case .box, .wide:
      pen.fit(frame, inset, 11, inset + wide(frame), h - 11)
      side(state, x, at.maxX, tint, ink)
      if w > 270 { columns(week(state), w * 0.6 + 22, 24, w - 18, h - 17, tint) }
    case .big:
      pen.fit(frame, inset, 16, inset + wide(frame), low)
      pen.icon(state.vessel.icon, x + 6, 36, 16, tint)
      pen.text(state.card.title, x + 18, 41, 14, w - x - 40, c.soft)
      pen.pair(state.label, state.card.goal, x, 86, 42, w - x - 22, ink)
      pips(state, x, 105, w - 22, 8, tint)
      if h > 330 {
        columns(week(state), 20, low + 16, w - 20, h - 16, tint)
      } else {
        columns(week(state), x - 4, 172, w - 18, h - 15, tint)
      }
    }
    pill(state, at, tint)
  }

  private var inset: CGFloat { pen.shape == .box ? 12 : pen.shape == .wide ? 18 : 20 }

  private var low: CGFloat { h > 330 ? h * 0.6 : h - 16 }

  private func wide(_ frame: Picture) -> CGFloat {
    let tall = pen.shape == .big ? low - 16 : h - 22
    return frame.size.height > 0 ? tall * frame.size.width / frame.size.height : 0
  }

  private func start(_ frame: Picture) -> CGFloat {
    inset + wide(frame) + (pen.shape == .box ? 8 : pen.shape == .wide ? 14 : 20)
  }

  private func pill(_ frame: Picture) -> CGRect {
    let x = start(frame)
    if pen.shape == .big { return CGRect(x: x, y: 120, width: w - 22 - x, height: 36) }
    let tall = min(30, h * 0.2)
    let right = pen.shape == .box ? w - 15 : w > 270 ? w * 0.6 : w - 20
    return CGRect(x: x, y: h - 14 - tall, width: right - x, height: tall)
  }

  private func week(_ state: VesselState) -> [CGFloat] {
    let now = state.goal <= 0 ? 0 : CGFloat(state.value) / CGFloat(state.goal)
    return facts.trail(state.vessel.rawValue).dropLast() + [now]
  }

  private func side(_ state: VesselState, _ l: CGFloat, _ r: CGFloat, _ tint: Tint, _ ink: Tint) {
    pen.icon(state.vessel.icon, l + 5.5, 24, 14, tint)
    pen.text(state.card.title, l + 15, 28.5, 12, r - l - 15, c.soft)
    let big = min(37, h * 0.225)
    let line = h - 27 - min(30, h * 0.2)
    if r - l > 100 {
      pen.pair(state.label, state.card.goal, l, line - 17, big, r - l, ink)
    } else {
      pen.text(state.label, l, line - 28, big, r - l, ink)
      pen.text(state.card.goal, l, line - 10, 12, r - l, c.soft)
    }
    pips(state, l, line, r, 6.5, tint)
  }

  private func pips(
    _ state: VesselState, _ l: CGFloat, _ y: CGFloat, _ r: CGFloat, _ thick: CGFloat, _ tint: Tint
  ) {
    let color = state.done ? c.done : tint
    let n = state.pace > 0 ? Int(min(99, (1 / state.pace - 0.05).rounded(.up))) : 0
    let gap: CGFloat = 3
    let slot = n > 0 ? (r - l + gap) / CGFloat(n) : 0
    guard (2...16).contains(n), slot - gap >= thick else {
      return pen.bar(l, y, r, thick, state.share, c.off, color)
    }
    for i in 0..<n {
      let x = l + slot * CGFloat(i)
      let part = state.done ? 1 : min(1, max(0, state.share / state.pace - CGFloat(i)))
      pen.bar(x, y, x + slot - gap, thick, part > 0.05 ? part : 0, c.off, color)
    }
  }

  private func pill(_ state: VesselState, _ at: CGRect, _ tint: Tint) {
    pen.box(at.minX, at.minY, at.maxX, at.maxY, at.height / 2, tint.fade(0.18))
    let size = min(14, at.height * 0.46)
    let room = at.width - 16
    if pen.wide(state.card.pill, size * Pen.tight) > room {
      pen.icon(state.step > 0 ? .plus : state.vessel.icon, at.midX, at.midY, size * 1.3, tint)
    } else {
      pen.mid(state.card.pill, at.midX, at.midY, size, room, tint, .middle)
    }
  }
}
