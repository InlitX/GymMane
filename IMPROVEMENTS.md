# GymMane+ improvements over GymMane

Base: [GymMane](https://github.com/InlitX/GymMane) 2.9.0 by InlitX
(commit `782a996`, 2026-12-15). Everything in this list is specific to this
fork.

**How we work:** every improvement lands through a pull request into `main`
of this fork, never into the original repository. The PR builds and runs the
tests in GitHub Actions; merging it publishes the release. Every PR adds or
updates its row in this table.

**Status:**
- "CI ✓": builds and passes analysis and tests in Actions.
- "Device": tried on the phone or the watch. "pending" means not tried yet.

| # | Improvement | Landed in | CI | Device |
|---|---|---|---|---|
| 1 | Installs next to the original GymMane | [`b766b95`](https://github.com/fernando-pcg/GymMane-Plus/commit/b766b95) | ✓ | pending |
| 2 | Builds and releases with GitHub Actions, own signing key | [`b766b95`](https://github.com/fernando-pcg/GymMane-Plus/commit/b766b95) | ✓ | — |
| 3 | APK for the watch (Wear OS) | [`51dc5a4`](https://github.com/fernando-pcg/GymMane-Plus/commit/51dc5a4) | ✓ | pending |
| 4 | Own Bluetooth link with the watch | [`51dc5a4`](https://github.com/fernando-pcg/GymMane-Plus/commit/51dc5a4) | ✓ | pending |
| 5 | Watch heart rate with Health Services | [`b0b9e47`](https://github.com/fernando-pcg/GymMane-Plus/commit/b0b9e47) | ✓ | pending |
| 6 | Active calories per workout and per exercise | [`b0b9e47`](https://github.com/fernando-pcg/GymMane-Plus/commit/b0b9e47) | ✓ | pending |
| 7 | Health Connect: workout calories and workouts from the watch | [`b0b9e47`](https://github.com/fernando-pcg/GymMane-Plus/commit/b0b9e47) | ✓ | pending |
| 8 | Nutrition: burned calories use measured calories | [`b0b9e47`](https://github.com/fernando-pcg/GymMane-Plus/commit/b0b9e47) | ✓ | pending |
| 9 | Calories on the finish screen, history and each exercise | [`b0b9e47`](https://github.com/fernando-pcg/GymMane-Plus/commit/b0b9e47) | ✓ | pending |
| 10 | MCP: max heart rate and active calories | [`b0b9e47`](https://github.com/fernando-pcg/GymMane-Plus/commit/b0b9e47) | ✓ | — |
| 11 | Real time of each watch heart-rate sample | [#1](https://github.com/fernando-pcg/GymMane-Plus/pull/1) | ✓ | pending |
| 12 | Pull requests build and test, without a release | [#1](https://github.com/fernando-pcg/GymMane-Plus/pull/1) | ✓ | — |
| 13 | Documentation in English | [#1](https://github.com/fernando-pcg/GymMane-Plus/pull/1) | ✓ | — |
| 14 | Live phone ↔ watch workout sync, always connected | [#2](https://github.com/fernando-pcg/GymMane-Plus/pull/2) | ✓ | ✓ |
| 15 | Watch heart rate shown live on the phone | [#2](https://github.com/fernando-pcg/GymMane-Plus/pull/2) | ✓ | pending |
| 16 | Heart-rate and connection status on the session screens | [#2](https://github.com/fernando-pcg/GymMane-Plus/pull/2) | ✓ | pending |
| 17 | CI stops at the first failing check and shows the errors | [#2](https://github.com/fernando-pcg/GymMane-Plus/pull/2) | ✓ | — |
| 18 | Cardio sets tracked by the watch (time, steps, distance) | [#3](https://github.com/fernando-pcg/GymMane-Plus/pull/3) | ✓ | pending |
| 19 | Workout step counter on the watch and the phone | [#3](https://github.com/fernando-pcg/GymMane-Plus/pull/3) | ✓ | pending |
| 20 | "Finish automatically" setting (manual finish) | [#3](https://github.com/fernando-pcg/GymMane-Plus/pull/3) | ✓ | pending |
| 21 | Fix: heart rate and steps no longer reset when the other device changes the workout | [#3](https://github.com/fernando-pcg/GymMane-Plus/pull/3) | ✓ | pending |
| 22 | Metric food units with weights in lb (food in g or ml, water in liters) | this PR | — | pending |

## Details

### 1. Installs next to the original GymMane
- App id `com.gymmane.app.plus` and the name "GymMane+" on the launcher, the
  alternative icons and the watch tile.
- The "start workout" launcher shortcut points to the new id.
- An APK can only update an installed app signed with the same key, and the
  original is signed with its author's key, so moving over is done once with
  a backup ZIP (see [FORK.md](FORK.md#why-a-separate-app-and-not-an-update-of-the-original)).
- Files: `android/app/build.gradle.kts`, `AndroidManifest.xml`,
  `res/xml/shortcuts.xml`, `res/values*/wear.xml`.

### 2. Builds and releases with GitHub Actions
- `.github/workflows/build-fork.yml`: every push to `main` builds the
  per-architecture APKs, signs them with the fork key (secrets `KEYSTORE_*`)
  and publishes the release `v<version>-plus.<n>`.
- The version code is upstream's × 1000 + build number, so every version
  installs over the previous one.
- Without the secrets it signs with a temporary key and publishes no release.
- Translations are regenerated (`flutter gen-l10n`) before analysis and
  build.
- A separate job runs `flutter analyze` and `flutter test`.

### 3. APK for the watch
- `GymManePlus-WearOS.apk` with both ARM ABIs, installs on any Wear OS watch.
  Its version code ends in 9, above the phone ones.

### 4. Own Bluetooth link with the watch
- New RFCOMM UUIDs and service name "GymMane+" in `WatchLinkBridge.kt`, so
  GymMane+ never talks to the original GymMane.
- The `wear/sync.*` scripts use the new id.

### 5. Watch heart rate with Health Services
- **How it measures:** `HealthServicesHeart.kt` uses the Wear OS
  `ExerciseClient` (strength training) inside `HeartExerciseService`, a
  foreground service of type health, so it keeps measuring with the screen
  off.
- **Fallback:** the sensor (`SensorManager`, as in the original) when Health
  Services is missing, does not support it, another app has an active
  exercise, or it fails.
- **Permissions:** heart rate and physical activity are asked together;
  physical activity enables the watch's own calories.
- **To Dart:** sends `bpm`, `kcal` (the watch's cumulative total) and `lost`.
  `HeartRate` keeps timestamped samples and returns a `HeartSummary`.
- Dependency `androidx.health:health-services-client:1.1.0`.

### 6. Active calories per workout and per exercise
- **Set times:** every set stores when it was ticked (`doneAt`), and every
  exercise its window in the session (`fromSec`/`toSec`).
- **Stored at the end:** the heart-rate series (every 10 s, `hrSeries`), the
  active calories (`kcalActive`) and their source (`kcalSource`).
- **How they are computed** (`lib/services/energy.dart`):
  - From the watch total minus resting energy (Mifflin-St Jeor).
  - Or from heart rate: Keytel equation with age, sex and weight, minus
    resting energy. Needs heart rate for at least half of the workout.
- **Per exercise** (`kcalHr`): from each exercise's window, scaled to the
  total when it comes from the watch.
- Tests: `test/energy_test.dart`.

### 7. Health Connect
- An `ActiveCaloriesBurnedRecord` is written with the workout; re-sending
  updates it and deleting the workout deletes it.
- Turning on Health Connect writing also asks for the active-calories
  permission.
- Workouts that arrive from the watch on the phone are now written to Health
  Connect too.

### 8. Nutrition
- "Sumar lo quemado" (add burned calories) uses the workout's measured
  calories instead of the fixed 5 MET × duration estimate.

### 9. Screens
- **Finish screen:** an "Active calories" card with its source ("Measured by
  the watch" or "From your heart rate").
- **History and workout view:** "≈ N kcal".
- **Each exercise:** its own calories.
- New strings in English and Spanish; other languages are listed as pending
  (`test/pending_translation_keys.txt`).

### 10. MCP
- `list_workouts` and the summaries print each workout's max heart rate and
  active calories.

### 11. Real time of each heart-rate sample
- With the screen off, Health Services delivers heart rate in batches.
- Each sample now travels with its real measurement time (`hrs` message with
  `[epoch ms, bpm]` pairs) instead of the arrival time.
- This keeps per-exercise calories in order.

### 12. Pull requests in Actions
- Pull requests into `main` build and run the tests without publishing a
  release; the APK is kept as a run artifact to try before merging.
- Each PR runs in its own concurrency group, so it never cancels the `main`
  build.

### 13. Documentation in English
- `FORK.md`, `IMPROVEMENTS.md` (formerly `MEJORAS.md`), the workflow comments
  and job names, and the release notes are in English.

### 14. Live phone ↔ watch workout sync, always connected
- Uses the Wear OS Data Layer (`play-services-wearable`), which the system
  keeps connected between the phone and the watch and which wakes the app
  when a message arrives. Spec: [PEER_SYNC.md](PEER_SYNC.md).
- Starting a workout on either device opens it on the other; ticking sets,
  rest, the current exercise, pause and finishing are mirrored within about a
  second. The finished workout reaches the other device's history right away.
- Snapshots carry relative times (elapsed, rest left), so clock differences
  between devices do not matter; a Lamport revision keeps the latest change
  and stops echoes.
- If the other app is closed, a notification ("Workout in progress") opens it
  and it catches up from the stored latest state.
- Native: `PeerBridge.kt`, `PeerListenerService.kt`; Dart:
  `lib/services/peer_link.dart`, `FitState.peerSnapshot`/`applyPeerSnapshot`/
  `endPeerSession`/`upsertPeerLogged`. The Bluetooth RFCOMM sync of history
  and routines is unchanged.

### 15. Watch heart rate on the phone
- While a workout runs, the watch streams its heart-rate samples (with their
  measurement times) and its calories to the phone every ~2 s. The phone shows
  them live and files them when it finishes the workout.

### 16. Status on the session screens
- Phone: a watch icon while the watch is connected.
- Watch: a phone icon while the phone is connected, and a visible heart-rate
  state (a warning heart-break icon when the setting is off, "♥ --" while
  searching). The header scales down instead of overflowing on small round
  screens.

### 17. CI stops at the first failing check
- "Build APK" needs "Analyze and test": if the analysis or a test fails, the
  run stops there instead of compiling for ~10 minutes. Tests still run when
  the analysis fails, so one run reports both.
- The first analyzer errors and failing tests are added to the run as an
  annotation, readable from the PR's Checks tab without opening the logs.
- Upstream's `build-apk.yml` runs only in `InlitX/GymMane`, so the fork has a
  single workflow.
- Each fix is a new commit on the PR branch, which starts a new run; a run
  can also be retried from the failed job with "Re-run failed jobs".

### 18. Cardio sets tracked by the watch
- On a pending cardio set the watch offers **Track**. A live panel shows the
  time, distance and steps; **Stop** writes time and distance into the set
  without ticking it, so they can be adjusted before **Set done**.
- While tracking, the Health Services exercise switches to the matching
  type (walking, running, treadmill, hiking, biking, stationary bike,
  elliptical, rowing machine, stair machine), so the watch measures the
  distance when the type supports it. Calories and distance carry over
  between the switches and heart rate never stops.
- Without sensor distance, walking and running use steps × stride (from your
  height and sex). GPS is not used.
- Native: `MotionBridge.kt` (channel `gymmane/motion`), the `activity` method
  in `HealthServicesHeart.kt`; Dart: `CardioState`, `Motion`. Spec:
  [CARDIO_STEPS.md](CARDIO_STEPS.md).

### 19. Workout step counter
- Counted with the device's step counter (`ACTIVITY_RECOGNITION`), and kept
  across app restarts during the workout.
- Shown under the watch header and next to the heart rate on the phone; the
  watch sends its count to the phone over the live link.
- Stored as `LoggedSession.steps` and shown in the summary, the history and
  the workout view.

### 20. Finish automatically
- New setting, on by default (the original behavior). When off, the workout
  stays open after the last set so a value can be fixed or a set added; the
  watch and the phone already show "Finish workout" for that moment.

### 21. Heart rate kept across live sync changes
- Applying a change from the other device makes a new copy of the workout.
  The heart rate (watch and phone) and the steps were tied to the workout
  *object*, so every change from the other device cleared the samples
  collected so far, and the filed average, peak and calories only covered
  the last stretch. They are now tied to the workout's live id
  (`WorkoutSession.liveKey`), which every copy shares.

### 22. Metric food units with weights in lb
- Upstream shows food in oz / fl oz and water in fl oz whenever the weight
  unit is lb. Nutrition now has its own switch, **Metric food units**
  (Nutrition settings, shown when weights are in lb), on by default: food
  in g or ml and water in liters, while the gym keeps lb.
- Water is always shown and typed in liters (0.25 L, 2 L): the daily goal,
  the glass size, the quick-add chips and the custom amount. A drink's water
  per serving stays in ml, like the rest of the food.
- Turning the switch off brings back oz / fl oz.

