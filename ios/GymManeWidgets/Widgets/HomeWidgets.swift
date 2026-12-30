import SwiftUI
import WidgetKit

extension ArtKind {
  fileprivate var configuration: some WidgetConfiguration {
    StaticConfiguration(kind: rawValue, provider: ArtProvider(kind: self)) { entry in
      ArtView(kind: self, store: entry.store)
    }
    .configurationDisplayName(LocalizedStringKey(name))
    .description(LocalizedStringKey(about))
    .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    .edgeToEdge()
  }
}

extension WidgetConfiguration {
  fileprivate func edgeToEdge() -> some WidgetConfiguration {
    if #available(iOS 17.0, *) {
      return contentMarginsDisabled()
    } else {
      return self
    }
  }
}

struct HeatmapWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.activity.configuration }
}

struct StatsWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.stats.configuration }
}

struct BodyWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.body.configuration }
}

struct TodayWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.today.configuration }
}

struct WeekWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.week.configuration }
}

struct MonthWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.month.configuration }
}

struct MusclesWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.muscles.configuration }
}

struct SessionWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.session.configuration }
}

struct StepsWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.steps.configuration }
}

struct WaterWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.water.configuration }
}

struct ProteinWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.protein.configuration }
}

struct KcalWidget: Widget {
  var body: some WidgetConfiguration { ArtKind.kcal.configuration }
}
