import Foundation

struct BodyArt: Art {
  let pen: Pen
  let facts: Facts
  let front: Picture?
  let back: Picture?

  var spoken: String {
    let top = facts.body.prefix(5).map { "\($0.name) \($0.label)" }
    return top.isEmpty ? facts.word("empty") : top.joined(separator: ", ")
  }

  func draw() {
    guard let front, let back else { return notice(facts.word("body")) }
    let both = [front, back]
    switch pen.shape {
    case .box:
      figures(both, 14, 13, w - 14, h - 13)
    case .wide:
      let split = min(w * 0.47, h * 1.05)
      figures(both, 16, 13, 14 + split, h - 13)
      list(split + 28, 14, w - 20, h - 14, 5)
    case .big:
      head(22, 36)
      if h > w {
        let low = min(h - 120, 50 + w * 0.92)
        let rows = min(7, max(1, Int((h - 20 - low) / 23)))
        figures(both, 20, 50, w - 20, low)
        list(22, low + 6, w / 2 - 10, h - 14, rows)
        list(w / 2 + 10, low + 6, w - 22, h - 14, rows, skip: rows)
      } else {
        let right = min(w * 0.56, 18 + (h - 64) * 1.05)
        figures(both, 20, 50, right, h - 14)
        list(right + 16, 50, w - 22, h - 14, min(8, max(3, Int((h - 64) / 25))))
      }
    }
  }

  private func head(_ x: CGFloat, _ y: CGFloat) {
    let used = pen.text(facts.word("window"), w - x, y - 1, 12, 40, c.soft, .end)
    let from = w - x - used - 74
    for i in 1...4 {
      let at = from + CGFloat(i - 1) * 16
      pen.box(at, y - 9, at + 13, y - 3, 2.5, c.heat[i])
    }
    pen.text(facts.word("body"), x, y, 17, from - x - 12, c.text)
  }

  private func figures(_ images: [Picture], _ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat) {
    let tall = images.map(\.size.height).max() ?? 0
    let wide = images.map(\.size.width).reduce(0, +)
    guard tall > 0, wide > 0 else { return }
    let gap = (r - l) * 0.04
    let k = min((r - l - gap) / wide, (b - t) / tall)
    let space = min(r - l - wide * k, max(gap, wide * k * 0.1))
    let y = (t + b - tall * k) / 2
    var x = (l + r - wide * k - space) / 2
    for image in images {
      pen.picture(image, x, y, x + image.size.width * k, y + image.size.height * k)
      x += image.size.width * k + space
    }
  }

  private func list(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ most: Int, skip: Int = 0) {
    let rows = Array(facts.body.dropFirst(skip).prefix(most))
    guard !rows.isEmpty else {
      if skip == 0 { empty(l, (t + b) / 2, (l < 30 ? w - 22 : r) - l) }
      return
    }
    let row = min((b - t) / CGFloat(rows.count), 28)
    let top = (t + b - row * CGFloat(rows.count)) / 2
    for (i, muscle) in rows.enumerated() {
      let y = top + row * (CGFloat(i) + 0.5)
      pen.box(l, y - 4.5, l + 9, y + 4.5, 3, c.heat[min(4, max(0, muscle.level))])
      let used = pen.mid(muscle.label, r, y, 12.2, 40, c.soft, .end)
      pen.mid(muscle.name, l + 17, y, 13, r - l - 17 - used - 8, c.text)
    }
  }

  private func empty(_ x: CGFloat, _ y: CGFloat, _ room: CGFloat) {
    let rows = pen.split(facts.word("empty"), 12, room, 6).count
    pen.lines(facts.word("empty"), x, y + 4 - CGFloat(rows - 1) * 7, 12, room, 6, c.soft)
  }
}
