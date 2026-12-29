# GymMane period-port showcase

This folder contains a synthetic demo backup and screenshots from the isolated `GymMane Period Test` build on the Samsung A35. The data belongs to a fictional demo profile and is for product review only; the phase patterns are illustrative associations, not medical guidance or evidence that a cycle causes a change.

## Demo dataset

- 91 dated period/wellbeing logs across three months, with optional daily energy and sleep.
- 39 strength workouts, with workout-session ratings kept separate from daily ratings.
- Five cycle starts for phase estimates, two reusable pad profiles, and timestamped check/change/stop events with fullness readings.
- Product reminders enabled with a 30-minute lead, a 75% personal check target, and a 12-hour fallback interval.
- `gymmane-periodport-demo.json` is the full-state backup. `scripts/periodport_showcase_seed.dart` regenerates and validates it.

## Screenshot index

### Entry point and daily logging

- [Home with estimated phase and period entry](showcase-27-home-reseeded.png)
- [Training summary: 39 workouts and session volume](showcase-29-training-summary.png)
- [Period calendar, modeled check time, and reminder settings](01-period-calendar.png)
- [Calendar markers and legend](showcase-23-calendar-markers-legend.png)
- [Selected-day flow, symptoms, and daily wellbeing](showcase-03-daily-wellbeing.png)
- [Daily wellbeing controls](showcase-25-daily-wellbeing-controls.png)

### Pad profiles, measurements, and product use

- [Pad profile, measured event timeline, and check/change/stop actions](showcase-06-pad-measurements.png)
- [Product fullness measurement entry](showcase-07-product-measurement-dialog.png)
- [Pad replacement/change entry](showcase-08-pad-change-dialog.png)
- [Stop-use confirmation](showcase-09-stop-product-dialog.png)

### Progress insights

- [Progress overview with 91 wellbeing days and workout-session count](showcase-12-progress-overview.png)
- [Daily energy by estimated cycle phase](showcase-13-progress-cycle-patterns.png)
- [Daily sleep by estimated cycle phase](showcase-14-daily-sleep-phase.png)
- [Daily wellbeing by cycle day](showcase-15-cycle-day-heatmap.png)
- [Workout-session energy by cycle day](showcase-16-session-energy-cycle-day.png)
- [Workout-session energy by estimated phase](showcase-17-session-energy-phase.png)
- [Workout-session sleep by estimated phase](showcase-18-session-sleep-phase.png)
- [Workout strain by estimated phase](showcase-19-workout-strain-phase.png)
- [Session feel by estimated phase](showcase-20-session-feel-phase.png)