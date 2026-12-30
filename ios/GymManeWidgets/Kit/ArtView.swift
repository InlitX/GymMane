import SwiftUI
import WidgetKit

struct ArtView: View {
  let kind: ArtKind
  let store: WidgetStore
  @Environment(\.colorScheme) private var scheme

  private var night: Bool { store.followsSystem ? scheme == .dark : store.dark }

  private var card: Color {
    store.card(night: night).map { Color($0) } ?? (night ? Color(white: 0.11) : .white)
  }

  var body: some View {
    GlassReader { glass in
      GeometryReader { box in
        ArtCanvas(kind: kind, store: store, night: night, glass: glass, size: box.size)
      }
    }
    .environment(\.layoutDirection, .leftToRight)
    .widgetBackground(card)
  }
}

private struct ArtCanvas: View {
  let kind: ArtKind
  let store: WidgetStore
  let night: Bool
  let glass: Bool
  let size: CGSize
  @Environment(\.displayScale) private var scale
  @Environment(\.widgetFamily) private var family

  private var tones: Tones? { store.tones(night: night || glass).map { glass ? $0.onGlass : $0 } }

  var body: some View {
    if let facts = store.facts, let tones, size.width > 0, size.height > 0 {
      let drawn = draw(facts, tones)
      ZStack {
        WidgetImage(image: drawn.image)
          .frame(width: size.width, height: size.height)
          .accessibilityLabel(Text(LocalizedStringKey(kind.name)))
          .accessibilityValue(Text(verbatim: drawn.spoken))
        if let tap = drawn.tap { taps(tap) }
      }
      .widgetURL(family == .systemSmall && drawn.tap?.action == .play ? ArtKind.url("play") : kind.route)
    } else {
      EmptyState(night: night || glass)
    }
  }

  private func draw(_ facts: Facts, _ tones: Tones) -> (image: UIImage, tap: Tap?, spoken: String) {
    let format = UIGraphicsImageRendererFormat()
    format.opaque = false
    format.scale = min(scale, 1000 / max(size.width, size.height))
    var tap: Tap?
    var spoken = ""
    let image = UIGraphicsImageRenderer(size: size, format: format).image { context in
      let ink = CanvasInk(canvas: context.cgContext)
      let pen = Pen(ink: ink, w: size.width, h: size.height, tones: tones, rtl: facts.rtl)
      let art = kind.art(pen, facts, store, night: night || glass)
      art.draw()
      tap = art.tap
      spoken = art.spoken
    }
    return (image, tap, spoken)
  }

  private func taps(_ tap: Tap) -> some View {
    ForEach(tap.areas.indices, id: \.self) { i in
      target(tap.action)
        .frame(width: tap.areas[i].width, height: tap.areas[i].height)
        .position(x: tap.areas[i].midX, y: tap.areas[i].midY)
        .accessibilityHidden(i < tap.areas.count - 1)
    }
  }

  @ViewBuilder
  private func target(_ action: Tap.Action) -> some View {
    let spot = Color.clear.contentShape(Rectangle())
    switch action {
    case .play:
      if family != .systemSmall, let url = ArtKind.url("play") {
        Link(destination: url) { spot }
          .accessibilityLabel(Text(verbatim: store.facts?.word("start") ?? ""))
      }
    case .add:
      if #available(iOS 17.0, *) {
        let vessel: Vessel = kind == .water ? .water : .protein
        Button(intent: AddNutritionIntent(vessel: vessel)) { spot }
          .buttonStyle(.plain)
          .accessibilityLabel(Text(verbatim: store.facts?.card(vessel.rawValue)?.pill ?? ""))
      }
    }
  }
}

private struct GlassReader<Content: View>: View {
  @ViewBuilder let content: (Bool) -> Content

  var body: some View {
    if #available(iOS 17.0, *) {
      GlassReader17(content: content)
    } else {
      content(false)
    }
  }
}

@available(iOS 17.0, *)
private struct GlassReader17<Content: View>: View {
  let content: (Bool) -> Content
  @Environment(\.showsWidgetContainerBackground) private var framed
  @Environment(\.widgetRenderingMode) private var mode

  var body: some View { content(!framed || mode != .fullColor) }
}

private struct WidgetImage: View {
  let image: UIImage

  var body: some View {
    if #available(iOS 18.0, *) {
      Image(uiImage: image)
        .resizable()
        .widgetAccentedRenderingMode(.fullColor)
    } else {
      Image(uiImage: image)
        .resizable()
    }
  }
}

private struct EmptyState: View {
  let night: Bool

  var body: some View {
    VStack(spacing: 6) {
      Text(verbatim: "GymMane")
        .font(.system(size: 15, weight: .bold, design: .rounded))
        .foregroundColor(night ? .white : .black)
      Text("widget_open_app")
        .font(.system(size: 12))
        .foregroundColor(night ? .white.opacity(0.65) : .black.opacity(0.65))
        .multilineTextAlignment(.center)
    }
    .padding(16)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}

extension Color {
  init(_ tint: Tint) {
    self.init(
      .sRGB, red: Double(tint.red), green: Double(tint.green), blue: Double(tint.blue), opacity: Double(tint.alpha))
  }
}

extension View {
  @ViewBuilder
  fileprivate func widgetBackground(_ color: Color) -> some View {
    if #available(iOS 17.0, *) {
      containerBackground(for: .widget) { color }
    } else {
      background(color)
    }
  }
}
