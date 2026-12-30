import CoreText
import ImageIO
import UIKit

struct CanvasPicture: Picture {
  let image: CGImage

  var size: CGSize { CGSize(width: image.width, height: image.height) }

  init?(_ url: URL?) {
    guard let url,
          let source = CGImageSourceCreateWithURL(url as CFURL, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil)
    else { return nil }
    self.image = image
  }
}

struct CanvasInk: Ink {
  let canvas: CGContext

  private static let face: CTFontDescriptor? = {
    guard let url = Bundle.main.url(forResource: "Nunito-ExtraBold", withExtension: "ttf"),
          let found = CTFontManagerCreateFontDescriptorsFromURL(url as CFURL) as? [CTFontDescriptor]
    else { return nil }
    return found.first
  }()

  private func line(_ value: String, _ size: CGFloat, _ color: CGColor? = nil) -> CTLine {
    let font = CanvasInk.face.map { CTFontCreateWithFontDescriptor($0, size, nil) }
      ?? UIFont.systemFont(ofSize: size, weight: .heavy) as CTFont
    var style: [NSAttributedString.Key: Any] = [NSAttributedString.Key(kCTFontAttributeName as String): font]
    if let color { style[NSAttributedString.Key(kCTForegroundColorAttributeName as String)] = color }
    return CTLineCreateWithAttributedString(NSAttributedString(string: value, attributes: style))
  }

  func width(_ value: String, size: CGFloat) -> CGFloat {
    CGFloat(CTLineGetTypographicBounds(line(value, size), nil, nil, nil))
  }

  func text(_ value: String, at: CGPoint, size: CGFloat, tint: Tint) {
    canvas.saveGState()
    canvas.textMatrix = CGAffineTransform(scaleX: 1, y: -1)
    canvas.textPosition = at
    CTLineDraw(line(value, size, tint.cgColor), canvas)
    canvas.restoreGState()
  }

  func fill(_ area: CGRect, radius: CGFloat, tint: Tint) {
    canvas.setFillColor(tint.cgColor)
    canvas.addPath(round(area, radius))
    canvas.fillPath()
  }

  func stroke(_ area: CGRect, radius: CGFloat, thick: CGFloat, tint: Tint) {
    canvas.setStrokeColor(tint.cgColor)
    canvas.setLineWidth(thick)
    canvas.addPath(round(area, radius))
    canvas.strokePath()
  }

  func arc(_ middle: CGPoint, radius: CGFloat, thick: CGFloat, from: CGFloat, sweep: CGFloat, tint: Tint) {
    let path = CGMutablePath()
    path.addRelativeArc(center: middle, radius: radius, startAngle: from * .pi / 180, delta: sweep * .pi / 180)
    canvas.setStrokeColor(tint.cgColor)
    canvas.setLineWidth(thick)
    canvas.setLineCap(.round)
    canvas.addPath(path)
    canvas.strokePath()
  }

  func path(_ moves: [Move], at: CGPoint, turn: CGFloat, scale: CGSize, tint: Tint) {
    let path = CGMutablePath()
    for move in moves {
      switch move {
      case let .to(point): path.move(to: point)
      case let .line(point): path.addLine(to: point)
      case let .quad(bend, point): path.addQuadCurve(to: point, control: bend)
      case let .cubic(first, second, point): path.addCurve(to: point, control1: first, control2: second)
      case .close: path.closeSubpath()
      }
    }
    canvas.saveGState()
    canvas.translateBy(x: at.x, y: at.y)
    canvas.rotate(by: turn * .pi / 180)
    canvas.scaleBy(x: scale.width, y: scale.height)
    canvas.setFillColor(tint.cgColor)
    canvas.addPath(path)
    canvas.fillPath()
    canvas.restoreGState()
  }

  func picture(_ image: Picture, in area: CGRect, tint: Tint?) {
    guard let image = image as? CanvasPicture else { return }
    canvas.saveGState()
    canvas.translateBy(x: area.minX, y: area.maxY)
    canvas.scaleBy(x: 1, y: -1)
    canvas.interpolationQuality = .high
    let inside = CGRect(origin: .zero, size: area.size)
    if let tint {
      canvas.beginTransparencyLayer(in: inside, auxiliaryInfo: nil)
      canvas.draw(image.image, in: inside)
      canvas.setBlendMode(.sourceIn)
      canvas.setFillColor(tint.cgColor)
      canvas.fill(inside)
      canvas.endTransparencyLayer()
    } else {
      canvas.draw(image.image, in: inside)
    }
    canvas.restoreGState()
  }

  private func round(_ area: CGRect, _ radius: CGFloat) -> CGPath {
    let most = min(area.width, area.height) / 2
    let corner = min(max(0, radius), most)
    return CGPath(roundedRect: area, cornerWidth: corner, cornerHeight: corner, transform: nil)
  }
}

extension Tint {
  var cgColor: CGColor { CGColor(srgbRed: red, green: green, blue: blue, alpha: alpha) }
}
