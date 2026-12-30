import SwiftUI
import WidgetKit

@main
struct GymManeWidgets: WidgetBundle {
  var body: some Widget {
    if #available(iOS 18.0, *) {
      return WidgetBundleBuilder.buildBlock(
        TrainingWidgets().body, FoodWidgets().body, LiveCardWidget(), ControlWidgets().body)
    }
    if #available(iOS 16.2, *) {
      return WidgetBundleBuilder.buildBlock(TrainingWidgets().body, FoodWidgets().body, LiveCardWidget())
    }
    return WidgetBundleBuilder.buildBlock(TrainingWidgets().body, FoodWidgets().body)
  }
}

struct TrainingWidgets: WidgetBundle {
  var body: some Widget {
    SessionWidget()
    TodayWidget()
    WeekWidget()
    MonthWidget()
    StatsWidget()
    HeatmapWidget()
    BodyWidget()
    MusclesWidget()
    StepsWidget()
  }
}

struct FoodWidgets: WidgetBundle {
  var body: some Widget {
    WaterWidget()
    ProteinWidget()
    KcalWidget()
  }
}

@available(iOS 18.0, *)
struct ControlWidgets: WidgetBundle {
  var body: some Widget {
    StartControl()
    PassControl()
  }
}
