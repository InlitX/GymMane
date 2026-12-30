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
    let now = ArtEntry(at: Date())
    let next = ArtEntry(at: now.store.clock.nextTurn(after: now.date))
    completion(Timeline(entries: [now, next], policy: .atEnd))
  }
}
