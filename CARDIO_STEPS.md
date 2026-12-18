# Cardio tracking, steps and manual finish (GymMane+)

Contract for three additions. The phone and the watch run the same APK;
"watch" means `_onWatch` is true.

1. **Cardio sets measured by the sensors.** A cardio set (walk, run,
   treadmill, bike, …) can be *tracked*: time, steps and distance are
   measured live and filled into the set when it stops. The values stay
   editable before ticking the set.
2. **Workout step counter.** Steps taken during the workout are counted
   live, shown on the session screens and stored with the logged workout.
3. **Manual finish.** A setting decides whether the workout closes
   automatically after the last set (default, as upstream) or stays open
   until the user finishes it.

## 1. Native

### Channel `gymmane/motion` (new, phone and watch) — `MotionBridge.kt`

Dart → native:

| Method | Returns | Meaning |
|---|---|---|
| `available` | bool | the device has a `TYPE_STEP_COUNTER` sensor |
| `granted` | bool | `ACTIVITY_RECOGNITION` granted (always true below API 29) |
| `permission` | bool | asks for `ACTIVITY_RECOGNITION`; true when granted |
| `start` | bool | registers the step counter listener |
| `stop` | null | unregisters it |

Native → Dart:

| Method | Argument | Meaning |
|---|---|---|
| `counter` | int | raw `TYPE_STEP_COUNTER` value (steps since boot), at most once per second |
| `meters` | double | distance in meters measured by Health Services since the heart-rate exercise started, summed over activity segments (watch only, only while the active exercise type supports `DISTANCE_TOTAL`) |

### Channel `gymmane/heart` — new method `activity`

`activity(kind: String) → bool` switches the running Health Services
exercise to the type of `kind`; true when that type (or a fallback) is
active. If no exercise runs yet, the kind is remembered and used by the next
`start`. Switching ends the current exercise and starts the new one; calories
and distance are carried over (the `kcal` and `meters` values keep growing,
they do not restart at zero), and the switch must not send `lost`.

| kind | Health Services types, in order of preference |
|---|---|
| `strength` | STRENGTH_TRAINING, WEIGHTLIFTING, WORKOUT (as today) |
| `walk` | WALKING |
| `run` | RUNNING |
| `run_treadmill` | RUNNING_TREADMILL, RUNNING |
| `hike` | HIKING, WALKING |
| `bike` | BIKING |
| `bike_stationary` | BIKING_STATIONARY, BIKING |
| `elliptical` | ELLIPTICAL |
| `rowing` | ROWING_MACHINE, ROWING |
| `stairs` | STAIR_CLIMBING_MACHINE, STAIR_CLIMBING |
| `cardio` | WORKOUT |

Every chain ends with the `strength` chain, so heart rate never stops.
Requested data types: `HEART_RATE_BPM` (required), plus `CALORIES_TOTAL` and
`DISTANCE_TOTAL` when the type supports them. GPS stays off (no location
permission): outdoor distance comes from the watch's step model.

## 2. Dart

### `lib/services/motion.dart` — `Motion`

- `Motion.instance` (channel `gymmane/motion`) and `Motion.peer` (fed by
  `PeerLink` with the watch's steps on the phone).
- `ValueNotifier<int?> steps`: steps taken in the current workout on that
  device (null = unknown).
- `ValueNotifier<double?> meters`: last `meters` value (null = no sensor
  distance).
- `sync({owner, lid, live, allowed})`: like `HeartRate.sync`, starts or
  stops the sensor and asks for the permission once per workout. The base
  counter is saved in SharedPreferences (`gm_motion`: `{lid, base, steps}`), so
  the count survives an app restart. A counter lower than the base (reboot)
  re-bases without losing the steps already counted.
- `feedSteps(int)`, `feedMeters(double)`, `own(Object?)`, `@visibleForTesting reset()`.

### `lib/state/cardio_state.dart` — `CardioState` (FitState mixin)

| Member | Meaning |
|---|---|
| `int cardioEx`, `int cardioSet` | the set being tracked, or -1 |
| `bool get cardioTracking` | a set is being tracked |
| `bool isTrackingSet(int exIdx, int setIdx)` | that set is being tracked |
| `void startCardio(int exIdx, int setIdx)` | starts tracking (stops any other); records the baselines (session elapsed, steps, meters) |
| `void stopCardio()` | writes `sec` and `km` into the set (rounded to 0.01 km), does **not** tick it |
| `void cancelCardio()` | stops without writing |
| `int get cardioLiveSec` | seconds tracked (session pauses are not counted) |
| `int? get cardioLiveSteps` | steps since tracking started |
| `double get cardioLiveKm` | distance since tracking started |
| `bool get cardioLiveBySensor` | the distance comes from the watch sensors (else from steps) |
| `String cardioKindFor(String exerciseId)` | the `activity` kind for an exercise |
| `String get heartActivity` | kind to send to `HeartRate.activity`: the tracked exercise's kind, else `strength` |
| `int? get workoutSteps` | steps of the current workout: the larger of `Motion.instance` and `Motion.peer` |
| `void fileSteps(int steps)` | stores the steps on the filed workout (keeps the larger value) |

- **Distance:** sensor `meters` delta when it is above zero. Otherwise, for
  walking kinds (`walk`, `hike`), `steps × stride`, with
  `stride = heightCm / 100 × 0.415` (male), `× 0.413` (female), else `× 0.414`.
  For `run` and `run_treadmill`, `stride = heightCm / 100 × 0.65`. For
  other kinds (`bike`, `rowing`, …) there is no step distance: the km stay as
  they were.
- Tracking is local to the device (not in the live snapshot); the values
  reach the other device when they are written into the set.
- Finishing or leaving the workout cancels tracking.

### Other Dart changes

- `HeartRate.activity(String kind)`: sends `activity` when the kind changes.
- `LoggedSession.steps` (`'sp'`).
- `SettingsState.autoFinish` (default true; saved as `autoFinish: false`
  only when off) and `toggleAutoFinish()`. When off, the workout never
  finishes by itself; the screens already offer "Finish workout".
- `PeerLink`: the watch adds `"steps"` to its `hr` messages and also sends
  them when only the steps changed; the phone feeds them to `Motion.peer`.
- `main.dart`: syncs `Motion.instance` with the session like the heart rate,
  sends `fit.heartActivity` to `HeartRate.instance` on the watch, and files
  `workoutSteps` when the workout is complete.

## 3. Screens

- **Watch:**
  - On a pending cardio set the main action is **Track**. While tracking, a
    live panel shows the time, distance, steps and where the distance comes
    from, and the main action is **Stop**. After Stop, the steppers show the
    measured values and the main action is **Set done**.
  - The session page shows the workout steps under the header.
  - The settings page has the **Finish automatically** switch.
  - The summary shows the steps.
- **Phone:**
  - **Finish automatically** sits next to "Auto-advance" in the settings,
    and in the settings search.
  - The workout steps show on the session screen next to the heart rate.
  - The steps also show in the summary, the workout view and the history.

## 4. Strings (en / es)

`autoFinish`, `autoFinishHint`, `cardioTrack`, `stepsCount` (plural),
`stepsLabel`, `distanceBySteps`, `distanceByWatch`.
