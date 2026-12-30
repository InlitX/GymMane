import WidgetKit

struct ArtEntry: TimelineEntry {
  let date: Date
  let store: WidgetStore

  init(at date: Date) {
    self.date = date
    store = WidgetStore(at: date)
  }
}

struct ArtProvider: TimelineProvider {
  let kind: ArtKind

  func placeholder(in context: Context) -> ArtEntry { ArtEntry(at: Date()) }

  func getSnapshot(in context: Context, completion: @escaping (ArtEntry) -> Void) {
    completion(ArtEntry(at: Date()))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<ArtEntry>) -> Void) {
    guard kind == .steps else { return completion(timeline(every: nil)) }
    StepsReader.refresh(WidgetStore(at: Date())) { completion(timeline(every: 30 * 60)) }
  }

  private func timeline(every seconds: TimeInterval?) -> Timeline<ArtEntry> {
    let now = ArtEntry(at: Date())
    let next = ArtEntry(at: now.store.clock.nextTurn(after: now.date))
    let refresh = seconds.map { TimelineReloadPolicy.after(now.date.addingTimeInterval($0)) }
    return Timeline(entries: [now, next], policy: refresh ?? .atEnd)
  }
}
