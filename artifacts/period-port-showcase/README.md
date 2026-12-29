# GymMane period-port showcase

This folder contains a synthetic demo backup for the reduced, date-only GymMane period feature and archived screenshots from the earlier advanced PeriodPort build on the Samsung A35. The screenshots are historical references, not evidence of the current branch; several show product tracking and daily wellbeing features that are out of scope for GymMane. The data belongs to a fictional demo profile.

## Demo dataset

- 39 strength workouts across 91 calendar days, with existing workout-session energy and sleep ratings.
- Five logged period start/end ranges, including one ongoing range; period state contains only the opt-in flag and date ranges.
- No daily wellbeing ratings, product profiles/events, fullness readings, phase forecasts, or period reminders.
- `gymmane-periodport-demo.json` is the full-state backup. `scripts/periodport_showcase_seed.dart` regenerates and validates it.

## Archived screenshot index

These captures predate the maintainer-scope reduction. Do not use them to describe or validate the current GymMane period feature or attach them as current-scope PR screenshots.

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