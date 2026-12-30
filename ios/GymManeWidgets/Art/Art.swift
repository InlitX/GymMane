import Foundation

protocol Art {
  var pen: Pen { get }
  var facts: Facts { get }
  var spoken: String { get }
  var tap: Tap? { get }
  func draw()
}

struct Tap {
  enum Action { case play, add }

  let action: Action
  let areas: [CGRect]
}

extension Art {
  var w: CGFloat { pen.w }
  var h: CGFloat { pen.h }
  var c: Tones { pen.tones }
  var tap: Tap? { nil }

  func chain(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ weeks: Int) {
    let head: CGFloat = 14
    let slot = (r - l) / 7
    let row = (b - t - head) / CGFloat(weeks)
    let size = min(min(slot, row) * 0.82, 34)
    for i in 0..<7 {
      let tint = i == facts.index ? c.text : c.faint
      pen.text(facts.initial(i), l + slot * (CGFloat(i) + 0.5), t + 9, 10, slot, tint, .middle)
    }
    for k in 0..<weeks {
      let back = weeks - 1 - k
      let y = t + head + row * (CGFloat(k) + 0.5)
      let on = facts.week(back)
      for run in runs(on) {
        let from = l + slot * (CGFloat(run.lowerBound) + 0.5) - size / 2
        let to = l + slot * (CGFloat(run.upperBound) + 0.5) + size / 2
        pen.box(from, y - size / 2, to, y + size / 2, size / 2, c.accent)
      }
      for i in 0..<7 {
        let x = l + slot * (CGFloat(i) + 0.5)
        let far = facts.index - i + back * 7
        if on[i] {
          if size > 13 { pen.icon(.check, x, y, size * 0.5, c.accent == c.ember ? c.onEmber : c.shade) }
        } else if far == 0 {
          pen.hoop(x, y, size / 2, max(1.6, size * 0.09), c.accent)
        } else if far < 0 {
          pen.dot(x, y, max(1.6, size * 0.12), c.off)
        } else {
          pen.dot(x, y, size / 2, c.off)
        }
      }
    }
  }

  private func runs(_ on: [Bool]) -> [ClosedRange<Int>] {
    var out: [ClosedRange<Int>] = []
    for i in on.indices where on[i] {
      if let last = out.last, last.upperBound == i - 1 {
        out[out.count - 1] = last.lowerBound...i
      } else {
        out.append(i...i)
      }
    }
    return out
  }

  func columns(
    _ values: [CGFloat], _ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ tint: Tint, met: Tint? = nil
  ) {
    let floor = b - 13
    let slot = (r - l) / 7
    let thick = min(slot * 0.46, 15)
    let most = max(1, values.max() ?? 1)
    goalLine(l + slot / 2 - thick / 2, r - slot / 2 + thick / 2, floor - (floor - t) / most)
    for (i, share) in values.enumerated() {
      let at = l + slot * (CGFloat(i) + 0.5)
      let last = i == values.count - 1
      let tall = max((floor - t) * share / most, 4)
      let color = share <= 0 ? c.off : share >= 1 ? met ?? c.done : last ? tint : tint.fade(0.55)
      pen.box(at - thick / 2, floor - tall, at + thick / 2, floor, thick / 2, color)
      pen.text(facts.initial((facts.index + i + 1) % 7), at, b, 10, slot, last ? c.text : c.faint, .middle)
    }
  }

  func goalLine(_ from: CGFloat, _ to: CGFloat, _ y: CGFloat) {
    for x in stride(from: from, to: to, by: 7) {
      pen.box(x, y - 0.75, x + 3, y + 0.75, 0.75, c.off)
    }
  }

  func notice(_ value: String) {
    let size: CGFloat = 12.5
    let room = w - 32
    let most = min(5, max(1, Int((h - 16) / (size * 1.16))))
    let rows = pen.split(value, size, room, most)
    let top = h / 2 - CGFloat(rows.count - 1) * size * 0.58 + size * 0.355
    for (i, row) in rows.enumerated() {
      pen.text(row, w / 2, top + CGFloat(i) * size * 1.16, size, room, c.soft, .middle)
    }
  }

  func titled(_ value: String, radius r: CGFloat, middle x: CGFloat, room: CGFloat, badge: (CGFloat) -> Void) {
    let rows = pen.split(value, 16, room, 2)
    let top = h / 2 - (r * 2 + 14 + CGFloat(rows.count) * 18.5) / 2
    badge(top + r)
    for (i, row) in rows.enumerated() {
      pen.text(row, x, top + r * 2 + 27 + CGFloat(i) * 18.5, 16, room, c.text, .middle)
    }
  }
}
