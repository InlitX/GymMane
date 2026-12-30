import Foundation

enum ArtKind: String, CaseIterable {
  case activity = "HeatmapWidget"
  case stats = "StatsWidget"
  case body = "BodyWidget"
  case today = "TodayWidget"
  case week = "WeekWidget"
  case month = "MonthWidget"
  case muscles = "MusclesWidget"
  case session = "SessionWidget"
  case steps = "StepsWidget"
  case water = "WaterWidget"
  case protein = "ProteinWidget"
  case kcal = "KcalWidget"

  var name: String {
    switch self {
    case .activity: return "widget_activity_name"
    case .stats: return "widget_stats_name"
    case .body: return "widget_body_name"
    case .today: return "widget_today_name"
    case .week: return "widget_week_name"
    case .month: return "widget_month_name"
    case .muscles: return "widget_muscles_name"
    case .session: return "widget_session_name"
    case .steps: return "widget_steps_name"
    case .water: return "widget_water_name"
    case .protein: return "widget_protein_name"
    case .kcal: return "widget_kcal_name"
    }
  }

  var about: String { name.replacingOccurrences(of: "_name", with: "_desc") }

  var route: URL? {
    switch self {
    case .steps: return ArtKind.url("steps")
    case .water, .protein, .kcal: return ArtKind.url("nutrition")
    default: return nil
    }
  }

  static func url(_ route: String) -> URL? { URL(string: "gymmane://\(route)") }

  func art(_ pen: Pen, _ facts: Facts, _ store: WidgetStore, night: Bool) -> Art {
    switch self {
    case .activity: return HeatArt(pen: pen, facts: facts)
    case .stats: return StreakArt(pen: pen, facts: facts)
    case .today: return TodayArt(pen: pen, facts: facts)
    case .week: return WeekArt(pen: pen, facts: facts)
    case .month: return MonthArt(pen: pen, facts: facts)
    case .muscles: return MusclesArt(pen: pen, facts: facts)
    case .session: return SessionArt(pen: pen, facts: facts, load: store.exercise)
    case .steps: return StepsArt(pen: pen, facts: facts, state: store.steps)
    case .water: return vessel(.water, pen, facts, store)
    case .protein: return vessel(.protein, pen, facts, store)
    case .kcal: return KcalArt(pen: pen, facts: facts)
    case .body:
      let tail = night ? "_night" : ""
      return BodyArt(
        pen: pen, facts: facts, front: store.picture("body_front\(tail)"), back: store.picture("body_back\(tail)"))
    }
  }

  private func vessel(_ vessel: Vessel, _ pen: Pen, _ facts: Facts, _ store: WidgetStore) -> Art {
    let state = store.vessel(vessel)
    return VesselArt(pen: pen, facts: facts, state: state, frame: store.frame(vessel, state))
  }
}
