import Foundation

enum Shape { case box, wide, big }

enum Side { case start, middle, end }

struct Tint: Equatable {
  let argb: UInt32

  init(_ argb: UInt32) { self.argb = argb }

  init?(hex: String) {
    guard hex.hasPrefix("#"), hex.count == 9, let value = UInt32(hex.dropFirst(), radix: 16) else { return nil }
    argb = value
  }

  var alpha: CGFloat { CGFloat(argb >> 24) / 255 }
  var red: CGFloat { CGFloat((argb >> 16) & 0xFF) / 255 }
  var green: CGFloat { CGFloat((argb >> 8) & 0xFF) / 255 }
  var blue: CGFloat { CGFloat(argb & 0xFF) / 255 }
  var light: Bool { red + green + blue > 1.5 }

  func fade(_ by: CGFloat) -> Tint {
    let strength = min(255, max(0, (alpha * 255 * by).rounded()))
    return Tint((argb & 0xFFFFFF) | (UInt32(strength) << 24))
  }

  func lift(_ by: CGFloat) -> Tint {
    func up(_ part: CGFloat) -> UInt32 { UInt32(((part + (1 - part) * by) * 255).rounded()) }
    return Tint((argb & 0xFF00_0000) | (up(red) << 16) | (up(green) << 8) | up(blue))
  }
}

struct Tones {
  var text: Tint
  var soft: Tint
  var faint: Tint
  var off: Tint
  var accent: Tint
  var done: Tint
  let ember: Tint
  let onEmber: Tint
  var danger: Tint
  var water: Tint
  var protein: Tint
  var carbs: Tint
  var fat: Tint
  var warn: Tint
  var heat: [Tint]

  init?(_ raw: String?) {
    let all = (raw ?? "").split(separator: ",").compactMap { Tint(hex: String($0)) }
    guard all.count >= 19 else { return nil }
    text = all[0]
    soft = all[1]
    faint = all[2]
    off = all[3]
    accent = all[4]
    done = all[5]
    ember = all[6]
    onEmber = all[7]
    danger = all[8]
    water = all[9]
    protein = all[10]
    carbs = all[11]
    fat = all[12]
    warn = all[13]
    heat = Array(all[14..<19])
  }

  var onGlass: Tones {
    var glass = self
    glass.text = Tint(0xFFFF_FFFF)
    glass.soft = Tint(0xB8FF_FFFF)
    glass.faint = Tint(0x80FF_FFFF)
    glass.off = Tint(0x2EFF_FFFF)
    glass.heat[0] = glass.off
    for color in [\Tones.accent, \.done, \.danger, \.water, \.protein, \.carbs, \.fat, \.warn] {
      glass[keyPath: color] = self[keyPath: color].lift(0.6)
    }
    return glass
  }

  var shade: Tint { text.light ? Tint(0xFF1C_1512) : Tint(0xFFFF_FFFF) }
}

enum Move: Equatable {
  case to(CGPoint)
  case line(CGPoint)
  case quad(CGPoint, CGPoint)
  case cubic(CGPoint, CGPoint, CGPoint)
  case close
}

protocol Picture {
  var size: CGSize { get }
}

protocol Ink {
  func width(_ value: String, size: CGFloat) -> CGFloat
  func text(_ value: String, at: CGPoint, size: CGFloat, tint: Tint)
  func fill(_ area: CGRect, radius: CGFloat, tint: Tint)
  func stroke(_ area: CGRect, radius: CGFloat, thick: CGFloat, tint: Tint)
  func arc(_ middle: CGPoint, radius: CGFloat, thick: CGFloat, from: CGFloat, sweep: CGFloat, tint: Tint)
  func path(_ moves: [Move], at: CGPoint, turn: CGFloat, scale: CGSize, tint: Tint)
  func picture(_ image: Picture, in area: CGRect, tint: Tint?)
}

struct Pen {
  static let tight: CGFloat = 0.8

  let ink: Ink
  let w: CGFloat
  let h: CGFloat
  let tones: Tones
  let rtl: Bool

  var shape: Shape { w < 210 ? .box : h < 200 ? .wide : .big }

  func flip(_ x: CGFloat) -> CGFloat { rtl ? w - x : x }

  func area(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat) -> CGRect {
    CGRect(x: rtl ? w - r : l, y: t, width: max(0, r - l), height: max(0, b - t))
  }

  func wide(_ value: String, _ size: CGFloat) -> CGFloat { ink.width(value, size: size) }

  @discardableResult
  func text(
    _ value: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ room: CGFloat, _ tint: Tint, _ side: Side = .start
  ) -> CGFloat {
    guard !value.isEmpty, room > 0 else { return 0 }
    var shown = value
    var real = size
    var used = wide(shown, real)
    if used > room {
      real = max(size * room / used, size * Pen.tight)
      used = wide(shown, real)
      var kept = value.count
      while used > room * 1.01, kept > 1 {
        kept -= 1
        shown = value.prefix(kept).trimmingCharacters(in: .whitespaces) + "…"
        used = wide(shown, real)
      }
    }
    let at: CGFloat
    switch side {
    case .middle: at = flip(x) - used / 2
    case .start: at = rtl ? flip(x) - used : x
    case .end: at = rtl ? flip(x) : x - used
    }
    ink.text(shown, at: CGPoint(x: at, y: y), size: real, tint: tint)
    return used
  }

  @discardableResult
  func mid(
    _ value: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ room: CGFloat, _ tint: Tint, _ side: Side = .start
  ) -> CGFloat {
    let used = wide(value, size)
    let real = used > room && used > 0 ? max(size * room / used, size * Pen.tight) : size
    return text(value, x, y + real * 0.355, size, room, tint, side)
  }

  @discardableResult
  func duo(
    _ big: String, _ small: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ less: CGFloat, _ gap: CGFloat,
    _ tint: Tint, _ soft: Tint, _ side: Side = .start
  ) -> CGFloat {
    let a = wide(big, size)
    let b = wide(small, less)
    let full = a + gap + b
    let start: CGFloat
    switch side {
    case .start: start = x
    case .middle: start = x - full / 2
    case .end: start = x - full
    }
    let swap = rtl && small.hasPrefix("/")
    text(big, swap ? start + b + gap : start, y, size, a + 1, tint)
    text(small, swap ? start : start + a + gap, y, less, b + 1, soft)
    return full
  }

  @discardableResult
  func pair(
    _ big: String, _ small: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ room: CGFloat, _ tint: Tint? = nil
  ) -> CGFloat {
    let close = small.hasPrefix("/") && !small.hasPrefix("/ ")
    let part: CGFloat = close ? 0.54 : 0.46
    let space: CGFloat = close ? 0.03 : 0.14
    let full = wide(big, size) + size * space + wide(small, size * part)
    let real = full > room && full > 0 ? size * room / full : size
    return duo(big, small, x, y, real, real * part, real * space, tint ?? tones.text, tones.soft)
  }

  @discardableResult
  func lines(
    _ value: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ room: CGFloat, _ most: Int, _ tint: Tint,
    _ side: Side = .start
  ) -> Int {
    let rows = split(value, size, room, most)
    for (i, row) in rows.enumerated() {
      text(row, x, y + CGFloat(i) * size * 1.16, size, room, tint, side)
    }
    return rows.count
  }

  func split(_ value: String, _ size: CGFloat, _ room: CGFloat, _ most: Int) -> [String] {
    guard most > 1, wide(value, size) > room else { return [value] }
    var out: [String] = []
    var row = ""
    for word in value.split(separator: " ").map(String.init) {
      let next = row.isEmpty ? word : "\(row) \(word)"
      if row.isEmpty || out.count == most - 1 || wide(next, size) <= room {
        row = next
      } else {
        out.append(row)
        row = word
      }
    }
    if !row.isEmpty { out.append(row) }
    return out
  }

  func box(_ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ radius: CGFloat, _ tint: Tint) {
    guard r > l, b > t else { return }
    ink.fill(area(l, t, r, b), radius: min(radius, min(r - l, b - t) / 2), tint: tint)
  }

  func frame(
    _ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, _ radius: CGFloat, _ thick: CGFloat, _ tint: Tint
  ) {
    let inside = area(l + thick / 2, t + thick / 2, r - thick / 2, b - thick / 2)
    ink.stroke(inside, radius: min(radius, min(inside.width, inside.height) / 2), thick: thick, tint: tint)
  }

  func dot(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ tint: Tint) {
    box(x - r, y - r, x + r, y + r, r, tint)
  }

  func hoop(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ thick: CGFloat, _ tint: Tint) {
    frame(x - r, y - r, x + r, y + r, r, thick, tint)
  }

  func arc(
    _ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ thick: CGFloat, _ from: CGFloat, _ sweep: CGFloat, _ tint: Tint
  ) {
    let turn: CGFloat = rtl ? -1 : 1
    ink.arc(
      CGPoint(x: flip(x), y: y), radius: r, thick: thick, from: from * turn - 90, sweep: sweep * turn, tint: tint)
  }

  func ring(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ thick: CGFloat, _ share: CGFloat, _ off: Tint, _ tint: Tint) {
    arc(x, y, r, thick, 0, 360, off)
    if share > 0 { arc(x, y, r, thick, 0, 360 * min(1, max(0.02, share)), tint) }
  }

  func parts(
    _ x: CGFloat, _ y: CGFloat, _ r: CGFloat, _ thick: CGFloat, _ done: Int, _ total: Int, _ off: Tint, _ tint: Tint
  ) {
    guard (2...14).contains(total) else {
      ring(x, y, r, thick, total <= 0 ? 0 : min(1, CGFloat(done) / CGFloat(total)), off, tint)
      return
    }
    let cap = thick / r * 180 / .pi
    let slot = 360 / CGFloat(total)
    let gap = cap + max(3, cap * 0.45)
    for i in 0..<total {
      arc(x, y, r, thick, slot * CGFloat(i) + gap / 2, max(0.1, slot - gap), i < done ? tint : off)
    }
  }

  func bar(_ l: CGFloat, _ y: CGFloat, _ r: CGFloat, _ thick: CGFloat, _ share: CGFloat, _ off: Tint, _ tint: Tint) {
    box(l, y - thick / 2, r, y + thick / 2, thick / 2, off)
    guard share > 0 else { return }
    box(l, y - thick / 2, l + max(thick, (r - l) * min(1, share)), y + thick / 2, thick / 2, tint)
  }

  func icon(_ icon: Icon, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ tint: Tint) {
    ink.path(
      icon.moves, at: CGPoint(x: flip(x), y: y), turn: 0, scale: CGSize(width: size / 256, height: size / 256),
      tint: tint)
  }

  func picture(_ image: Picture, _ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, tint: Tint? = nil) {
    ink.picture(image, in: area(l, t, r, b), tint: tint)
  }

  func fit(_ image: Picture, _ l: CGFloat, _ t: CGFloat, _ r: CGFloat, _ b: CGFloat, tint: Tint? = nil) {
    guard image.size.width > 0, image.size.height > 0 else { return }
    let k = min((r - l) / image.size.width, (b - t) / image.size.height)
    let x = (l + r - image.size.width * k) / 2
    let y = (t + b - image.size.height * k) / 2
    picture(image, x, y, x + image.size.width * k, y + image.size.height * k, tint: tint)
  }
}
