# Live phone ↔ watch sync (GymMane+)

GymMane+ on the phone and on the Wear OS watch stay connected all the time
through the **Wear OS Data Layer** (Google Play services,
`com.google.android.gms:play-services-wearable`). A live workout started on
either device appears on the other, and every change (sets, rest, current
exercise, pause, finish) is mirrored within about a second. The watch streams
its heart rate to the phone while a workout runs.

Both devices run the same APK with the same app id and signing key, which the
Data Layer requires. The older Bluetooth RFCOMM link (`WatchLinkBridge`) still
syncs history and routines when both apps are open; this link does not
replace it.

## Native bridge — channel `gymmane/peer`

Kotlin: `PeerBridge.kt` (MethodChannel) and `PeerListenerService.kt`
(`WearableListenerService`). Capability advertised in
`res/values/wear.xml`: `android_wear_capabilities` = `gymmane_plus`.

Dart → native

| Method | Arguments | Result |
|---|---|---|
| `available` | — | `bool`: Play services Wearable API usable |
| `send` | `{path: String, data: String}` | `int`: reachable peer nodes the message was sent to |
| `put` | `{path: String, data: String}` | `bool`: DataItem stored (urgent) |
| `items` | `{path: String}` | `List<String>`: every DataItem payload at that path, all nodes |
| `pending` | — | `List<Map>` of `{path, data}` received while Flutter was not running; cleared after reading |
| `peers` | — | `int`: reachable nodes that advertise `gymmane_plus` |

Native → Dart (invokeMethod on the same channel, main thread)

| Method | Arguments |
|---|---|
| `message` | `{path: String, data: String, from: String}` |
| `data` | `{path: String, data: String}` |
| `peers` | `int` (reachable peer count changed) |

Paths: messages use `/gm/peer`; the persistent latest state uses the DataItem
`/gm/live`. When Flutter is not running, `PeerListenerService` stores
messages for `pending` and, for a `live` message, shows a notification
("Workout in progress — started on your other device. Tap to follow.") that
opens the app; an `end` message cancels it.

## Messages (UTF-8 JSON in `data`)

Every message: `{"v": 1, "kind": ..., "dev": <device id>, "rev": <int>, "at": <epoch ms>, "lid": <live session id>}`.

| kind | Extra fields | Sent by | Effect on the receiver |
|---|---|---|---|
| `live` | `snap`: `FitState.peerSnapshot()` | either | `applyPeerSnapshot(snap)`; adopts the session if none is open locally |
| `end` | `logged`: `LoggedSession.toJson()` or absent (discarded) | either | `endPeerSession(lid)`, then `upsertPeerLogged(logged)` |
| `logged` | `logged`: `LoggedSession.toJson()` | either | `upsertPeerLogged(logged)` (e.g. heart rate filed after finishing) |
| `hr` | `s`: `[[epoch ms, bpm], ...]` new samples, `kcal`: double or absent | watch | `HeartRate.peer` gets the samples and the watch kcal |
| `hello` | — | either, on start/resume | the receiver answers with `live` if it has an open session |

`snap` = `{"lid", "session": WorkoutSession.toJson(), "elapsed": seconds, "paused": bool, "restLeft": seconds or null}`.
Times are relative (`elapsed`, `restLeft`), so clock skew between devices does
not matter; the receiver adds the message age (`now - at`) to `elapsed` and
subtracts it from `restLeft` (unless paused) before applying, so a snapshot
read late from the DataItem is still on time.

Every `live` and `end` message is also stored in the `/gm/live` DataItem, so
a device that joins late (app closed, screen off, out of range) reads the
latest state when it starts or resumes.

## Ordering and conflicts

- `rev` is a Lamport counter kept by `PeerLink`: a local change sends
  `rev = max(own, last seen) + 1`.
- A `live` message is applied only if its `rev` is higher than the highest
  rev known for that `lid` — sent *or* applied by this device — so a stale
  remote state never overwrites a newer local change; on a tie the higher
  `dev` wins. Exact duplicates (same `dev` and `rev`, e.g. the message and its
  DataItem copy) are applied once.
- While applying a remote message `PeerLink` does not re-broadcast.
- A device with a *different* open session ignores `live` messages for
  another `lid`.

## Dart pieces

| File | Role |
|---|---|
| `lib/services/peer_link.dart` | `PeerLink.instance`: channel wrapper, device id, rev, outbound diffing of `fit` changes, inbound dispatch, `connected` notifier, HR streaming |
| `lib/state/workout_state.dart` | `liveId`, `peerSnapshot`, `applyPeerSnapshot`, `endPeerSession`, `upsertPeerLogged` |
| `lib/services/heart_rate.dart` | `HeartRate.peer`: the watch heart rate on the phone |
| `lib/screens/session_screen.dart`, `lib/wear/wear_shell.dart` | connected indicator, watch heart rate on the phone, heart-rate status on the watch |
