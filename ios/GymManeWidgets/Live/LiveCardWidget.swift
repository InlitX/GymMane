import ActivityKit
import SwiftUI
import WidgetKit

@available(iOS 16.2, *)
struct LiveCardWidget: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: LiveCard.self) { context in
      LockCard(live: Live(context))
        .activityBackgroundTint(LiveColors.card)
        .activitySystemActionForegroundColor(LiveColors.text)
    } dynamicIsland: { context in
      let live = Live(context)
      return DynamicIsland {
        DynamicIslandExpandedRegion(.bottom) {
          VStack(spacing: 7) {
            HStack(spacing: 10) {
              LiveIcon(size: 34)
              LiveNames(live: live, size: 15)
                .frame(maxWidth: .infinity, alignment: .leading)
              LiveClock(live: live, size: 20)
            }
            LiveProgress(live: live, knob: 16)
            LiveButtons(live: live, height: 34)
          }
          .padding(.horizontal, 4)
        }
      } compactLeading: {
        LiveRunner(size: 20)
          .foregroundColor(live.tint)
          .padding(.leading, 2)
      } compactTrailing: {
        LiveChip(live: live)
      } minimal: {
        LiveRunner(size: 18)
          .foregroundColor(live.tint)
      }
      .keylineTint(LiveColors.accent)
    }
  }
}

@available(iOS 16.2, *)
struct Live {
  let kind: String
  let state: LiveCard.ContentState
  let stale: Bool

  init(_ context: ActivityViewContext<LiveCard>) {
    kind = context.attributes.kind
    state = context.state
    stale = context.isStale
  }

  var rest: ClosedRange<Date>? {
    guard !stale, !state.paused, let end = state.restEnd, end > Date() else { return nil }
    return min(state.restStart ?? Date(), end)...end
  }

  var tint: Color { state.paused ? LiveColors.pause : LiveColors.accent }

  var detail: String? {
    let label = rest == nil ? "" : state.restLabel
    let shown = [label, state.detail].filter { !$0.isEmpty }.joined(separator: " · ")
    return shown.isEmpty || shown == state.title ? nil : shown
  }

  var actions: [LiveCard.Action] {
    state.restEnd != nil && rest == nil && !state.paused ? state.afterRest : state.actions
  }
}

@available(iOS 16.2, *)
private struct LockCard: View {
  let live: Live

  var body: some View {
    VStack(spacing: 12) {
      HStack(spacing: 12) {
        LiveIcon(size: 42)
        LiveNames(live: live)
          .frame(maxWidth: .infinity, alignment: .leading)
        LiveClock(live: live, size: 26)
      }
      LiveProgress(live: live)
      LiveButtons(live: live)
    }
    .padding(14)
  }
}

@available(iOS 16.2, *)
private struct LiveNames: View {
  let live: Live
  var size: CGFloat = 16

  var body: some View {
    VStack(alignment: .leading, spacing: 1) {
      Text(verbatim: live.state.title)
        .font(LiveFont.heavy(size))
        .foregroundColor(LiveColors.text)
      if let detail = live.detail {
        Text(verbatim: detail)
          .font(LiveFont.medium(size - 3))
          .foregroundColor(LiveColors.soft)
      }
    }
    .lineLimit(1)
    .minimumScaleFactor(0.8)
  }
}

@available(iOS 16.2, *)
private struct LiveClock: View {
  let live: Live
  let size: CGFloat

  private var fill: Color {
    if live.state.paused { return LiveColors.pause }
    return live.rest == nil ? LiveColors.track : LiveColors.accent
  }

  var body: some View {
    Text(verbatim: room)
      .hidden()
      .overlay { clock.multilineTextAlignment(.center) }
      .font(LiveFont.heavy(size))
      .monospacedDigit()
      .lineLimit(1)
      .fixedSize()
      .foregroundColor(live.state.paused || live.rest != nil ? LiveColors.ink : LiveColors.text)
      .padding(.horizontal, size * 0.5)
      .padding(.vertical, size * 0.2)
      .background(Capsule().fill(fill))
  }

  private var room: String {
    if live.state.paused { return LiveClock.stamp(live.state.elapsed) }
    if let rest = live.rest { return rest.upperBound.timeIntervalSinceNow < 600 ? "0:00" : "00:00" }
    guard let start = live.state.startedAt else { return live.state.chip.isEmpty ? "0:00" : live.state.chip }
    return Date().timeIntervalSince(start) < 1800 ? "00:00" : "0:00:00"
  }

  @ViewBuilder
  private var clock: some View {
    if live.state.paused {
      Text(verbatim: LiveClock.stamp(live.state.elapsed))
    } else if let rest = live.rest {
      Text(timerInterval: rest, countsDown: true)
    } else if let start = live.state.startedAt {
      Text(timerInterval: start...start.addingTimeInterval(8 * 3600), countsDown: false)
    } else {
      Text(verbatim: live.state.chip)
    }
  }

  private static func stamp(_ seconds: Int) -> String {
    let (hours, minutes) = (seconds / 3600, seconds / 60 % 60)
    let tail = seconds % 60 < 10 ? "0\(seconds % 60)" : "\(seconds % 60)"
    guard hours > 0 else { return "\(minutes):\(tail)" }
    return "\(hours):\(minutes < 10 ? "0" : "")\(minutes):\(tail)"
  }
}

@available(iOS 16.2, *)
private struct LiveChip: View {
  let live: Live

  var body: some View {
    Group {
      if live.state.paused {
        Image(systemName: "pause.fill")
          .foregroundColor(LiveColors.pause)
          .accessibilityHidden(true)
      } else if let rest = live.rest {
        Text(timerInterval: rest, countsDown: true)
          .monospacedDigit()
          .multilineTextAlignment(.trailing)
          .foregroundColor(LiveColors.accent)
          .frame(width: 44, alignment: .trailing)
      } else if !live.state.chip.isEmpty {
        Text(verbatim: live.state.chip)
          .monospacedDigit()
          .foregroundColor(LiveColors.text)
      } else if let start = live.state.startedAt {
        Text(timerInterval: start...start.addingTimeInterval(8 * 3600), countsDown: false)
          .monospacedDigit()
          .multilineTextAlignment(.trailing)
          .foregroundColor(LiveColors.text)
          .frame(width: 48, alignment: .trailing)
      }
    }
    .font(LiveFont.heavy(15))
    .lineLimit(1)
    .minimumScaleFactor(0.7)
  }
}

@available(iOS 16.2, *)
private struct LiveProgress: View {
  let live: Live
  var knob: CGFloat = 20

  var body: some View {
    if live.kind == "live_recovery", let rest = live.rest {
      ProgressView(timerInterval: rest, countsDown: true) {
        EmptyView()
      } currentValueLabel: {
        EmptyView()
      }
      .progressViewStyle(.linear)
      .tint(LiveColors.accent)
      .frame(height: 6)
      .accessibilityHidden(true)
    } else if live.state.segments.contains(where: { $0 > 0 }) {
      LiveTrack(live: live, knob: knob)
        .accessibilityHidden(true)
    }
  }
}

@available(iOS 16.2, *)
private struct LiveTrack: View {
  let live: Live
  let knob: CGFloat

  private struct Piece {
    let size: Int
    let from: Int
    let finished: Bool
  }

  private var pieces: [Piece] {
    var from = 0
    return live.state.segments.enumerated().compactMap { i, size in
      guard size > 0 else { return nil }
      defer { from += size }
      return Piece(size: size, from: from, finished: live.state.done.indices.contains(i) && live.state.done[i])
    }
  }

  var body: some View {
    let pieces = self.pieces
    let total = pieces.reduce(0) { $0 + $1.size }
    let gap: CGFloat = pieces.count > 14 ? 1.5 : 3
    GeometryReader { box in
      let room = box.size.width - gap * CGFloat(pieces.count - 1)
      ZStack(alignment: .leading) {
        HStack(spacing: gap) {
          ForEach(pieces.indices, id: \.self) { i in
            segment(pieces[i], width: max(1, room * CGFloat(pieces[i].size) / CGFloat(total)))
          }
        }
        LiveRunner(size: knob * 0.64)
          .foregroundColor(LiveColors.ink)
          .frame(width: knob, height: knob)
          .background(Circle().fill(live.tint))
          .offset(x: (box.size.width - knob) * min(1, CGFloat(live.state.progress) / CGFloat(total)))
      }
      .frame(height: knob)
    }
    .frame(height: knob)
  }

  private func segment(_ piece: Piece, width: CGFloat) -> some View {
    let tint = piece.finished ? LiveColors.done : live.tint
    let part = min(1, max(0, CGFloat(live.state.progress - piece.from) / CGFloat(piece.size)))
    return Capsule()
      .fill(tint.opacity(0.28))
      .overlay(alignment: .leading) { Rectangle().fill(tint).frame(width: width * part) }
      .clipShape(Capsule())
      .frame(width: width, height: 7)
  }
}

@available(iOS 16.2, *)
private struct LiveButtons: View {
  let live: Live
  var height: CGFloat = 38

  var body: some View {
    if #available(iOS 17.0, *), !live.actions.isEmpty {
      HStack(spacing: 8) {
        ForEach(live.actions, id: \.id) { action in
          Button(intent: LiveActionIntent(kind: live.kind, action: action.id)) {
            LiveButton(action: action, look: look(action), waiting: live.state.waiting == action.id, height: height)
          }
          .buttonStyle(.plain)
          .disabled(live.state.waiting != nil)
          .accessibilityLabel(Text(verbatim: action.name))
        }
      }
    }
  }

  private var main: LiveCard.Action? {
    live.actions.first { $0.id != "add" && $0.id != "pause" }
  }

  private func look(_ action: LiveCard.Action) -> LiveButton.Look {
    if action == main { return .main }
    if action.id == "add" { return .short }
    return action.id == "pause" && main != nil ? .icon : .plain
  }
}

@available(iOS 16.2, *)
private struct LiveButton: View {
  enum Look { case main, plain, short, icon }

  let action: LiveCard.Action
  let look: Look
  let waiting: Bool
  let height: CGFloat

  private var icon: String? {
    if waiting { return "clock" }
    switch action.id {
    case "done": return "checkmark"
    case "next", "skip": return "forward.end.fill"
    case "pause": return "pause.fill"
    case "resume": return "play.fill"
    default: return nil
    }
  }

  private var width: CGFloat? {
    switch look {
    case .short: return 68
    case .icon: return 52
    case .main, .plain: return nil
    }
  }

  var body: some View {
    HStack(spacing: 6) {
      if let icon {
        Image(systemName: icon)
          .font(.system(size: 13, weight: .heavy))
      }
      if look != .icon, !(look == .short && waiting) {
        Text(verbatim: action.name)
          .font(LiveFont.heavy(15))
          .lineLimit(1)
          .minimumScaleFactor(0.75)
      }
    }
    .foregroundColor(look == .main ? LiveColors.ink : LiveColors.text)
    .padding(.horizontal, look == .icon ? 0 : 8)
    .frame(width: width, height: height)
    .frame(maxWidth: width == nil ? .infinity : nil)
    .background(Capsule().fill(look == .main ? LiveColors.accent : LiveColors.track))
  }
}

private struct LiveRunner: View {
  let size: CGFloat

  var body: some View {
    Image("LiveRunner")
      .renderingMode(.template)
      .resizable()
      .scaledToFit()
      .frame(width: size, height: size)
      .accessibilityHidden(true)
  }
}

private struct LiveIcon: View {
  let size: CGFloat

  var body: some View {
    Image("LiveIcon")
      .resizable()
      .scaledToFit()
      .frame(width: size, height: size)
      .clipShape(RoundedRectangle(cornerRadius: size * 0.28, style: .continuous))
      .accessibilityHidden(true)
  }
}

private enum LiveFont {
  static func heavy(_ size: CGFloat) -> Font { .custom("Nunito-ExtraBold", fixedSize: size) }
  static func medium(_ size: CGFloat) -> Font { .custom("Nunito-SemiBold", fixedSize: size) }
}

private enum LiveColors {
  static let card = Color(red: 0x1C / 255, green: 0x1C / 255, blue: 0x1C / 255)
  static let text = Color(red: 0xF4 / 255, green: 0xF1 / 255, blue: 0xEC / 255)
  static let soft = Color(red: 0x9A / 255, green: 0x95 / 255, blue: 0x8E / 255)
  static let track = Color.white.opacity(0.14)
  static let ink = Color(red: 0x0C / 255, green: 0x0B / 255, blue: 0x0A / 255)
  static let done = Color(red: 0x8F / 255, green: 0xA3 / 255, blue: 0x77 / 255)
  static let pause = Color(red: 0xE0 / 255, green: 0xB1 / 255, blue: 0x5A / 255)
  static let accent = Color(red: 0xD9 / 255, green: 0xA1 / 255, blue: 0x84 / 255)
}
