# GymMane+

Personal fork of [GymMane](https://github.com/InlitX/GymMane) by InlitX.
Based on GymMane by InlitX. Licensed under GPL-3.0, like the original.

## What is different from the original

- It installs **next to** the original GymMane: app id
  `com.gymmane.app.plus`, name "GymMane+".
- Every push to `main` builds the APKs with GitHub Actions
  ([build-fork.yml](.github/workflows/build-fork.yml)) and publishes them
  under [Releases](../../releases/latest).
- The full list of improvements is in [IMPROVEMENTS.md](IMPROVEMENTS.md).

## How we work

Every improvement goes in its own branch with a pull request into `main` of
this fork, never into the original repository. The PR builds and runs the
tests; merging it publishes the release. Every PR updates
[IMPROVEMENTS.md](IMPROVEMENTS.md).

## Why a separate app and not an update of the original

Android only installs an APK as an update when it has the same app id **and**
is signed with the same key as the installed app. The original GymMane is
signed with its author's (or F-Droid's) private key, which nobody else has, so
no build of this fork can update it in place.

Move once with a full backup instead, then keep a single app:

1. In the original GymMane: Settings → "Exportar copia (ZIP)" (Export backup).
   It includes workouts, routines, nutrition, photos and settings.
2. Install GymMane+ and import that ZIP: Settings → "Importar copia"
   (Import backup).
3. Check that everything is there, then uninstall the original.

From then on every new GymMane+ release installs as an update over the
previous one, keeping all data, because every build is signed with the same
fork key. The separate id also lets both apps coexist while testing and keeps
F-Droid or Obtainium updates of the original from clashing with this one.

## Install on the phone

1. Open the latest release and download `GymManePlus-arm64-v8a.apk`.
2. Open it and allow installs from the browser if Android asks.

To get updates automatically, add this repository to
[Obtainium](https://github.com/ImranR98/Obtainium).

## Install on the watch (Wear OS 3 or later, e.g. Pixel Watch 3)

From the phone, without a computer:

1. On the watch: Settings → System → About (on some watches inside
   "Versions") → tap "Build number" 7 times to enable developer options. Then,
   in Developer options, turn on "Wireless debugging" (watch and phone on the
   same Wi-Fi).
2. On the phone, download `GymManePlus-WearOS.apk` from the latest release and
   install an app that sends APKs to the watch, such as **Wear Installer 2** or
   **Bugjaeger**.
3. In that app enter the IP address and port shown on the watch under
   "Wireless debugging"; the first time, pair with the code from "Pair new
   device".
4. Install `GymManePlus-WearOS.apk` and turn wireless debugging off.

To sync: on the phone, Settings → Data & backup → Wear OS watch → turn on
sync; on the watch, Settings → allow Bluetooth. GymMane+ uses its own
Bluetooth link, so it never talks to the original GymMane: install GymMane+
on both the phone and the watch.

With GymMane+ on the watch there is no need to also start the workout in the
watch's Exercise app; if you do, Health Connect will hold two overlapping
workouts.

## Live phone ↔ watch sync

GymMane+ on the phone and on the watch stay connected all the time through
the Wear OS Data Layer. Start a workout on either one and it opens on the
other; sets, rest, the current exercise, pause and finishing are mirrored
within about a second, and the watch's heart rate shows live on the phone.
Both devices need GymMane+ from the same release. Details:
[PEER_SYNC.md](PEER_SYNC.md).

## Heart rate and calories

- On the watch, heart rate is measured with Wear OS **Health Services** inside
  a foreground service, so it keeps measuring with the screen off. If Health
  Services is missing or fails, the plain sensor is used, as in the original.
- On the first watch workout GymMane+ asks for the heart-rate permission and
  the **physical activity** permission. Physical activity enables the
  watch's own calorie count; without it calories are estimated from heart
  rate.
- When the workout ends it stores the heart-rate series (every 10 s) and the
  **active calories** of the workout and of each exercise:
  - the watch total minus your resting energy, or
  - from heart rate (Keytel equation) with age, sex and weight, minus resting
    energy (Mifflin-St Jeor).
- They show on the finish screen, in the history and on each exercise, and
  nutrition's "Sumar lo quemado" (add burned calories) uses them instead of
  the fixed estimate.
- On the phone, with Health Connect writing turned on, the workout is written
  with its active calories, including workouts that arrive from the watch.

## Cardio, steps and finishing

- **Track a cardio set on the watch:** on a walk, run, treadmill, bike,
  elliptical, rowing or stairs set, tap **Track**. Time, steps and distance
  are measured live; **Stop** writes them into the set, where you can still
  adjust them before **Set done**.
  - While tracking, the watch's Health Services exercise switches to that
    activity (walking, treadmill running, stationary bike, …), so the watch
    measures the distance itself when it can; heart rate and calories keep
    going.
  - Otherwise the distance is estimated from your steps and height (walking
    and running only).
  - GPS is not used.
- **Steps:** the steps of the workout are counted with the step counter and
  shown on the watch (under the header) and on the phone (next to the heart
  rate). They are stored with the workout and shown in the summary, the
  history and the workout view. The phone uses the larger of its own count
  and the watch's.
- **Finish automatically** (Settings, on both devices): on by default, as in
  the original. Turn it off to keep the workout open after the last set, to
  adjust a value or add something, and finish it yourself with "Finish
  workout".
- Spec: [CARDIO_STEPS.md](CARDIO_STEPS.md).

## Nutrition units

With weights in lb, upstream switches food to oz / fl oz. GymMane+ keeps
food in **g or ml** and water in **liters** by default; the **Metric food
units** switch in the nutrition settings brings back oz / fl oz.

## Signing

APKs are signed with the fork's own key, kept in the repository secrets
(`KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD`, `KEY_ALIAS`). It is
always the same key, so every version installs over the previous one. Without
those secrets the build uses a temporary key and publishes no release.

## Pulling changes from the original

On GitHub: the **Sync fork** button on the repository page. Or locally:

```sh
git fetch upstream
git merge upstream/main
git push origin main
```
