# Mejoras de GymMane+ respecto a GymMane

Base: [GymMane](https://github.com/InlitX/GymMane) 2.9.0 de InlitX
(commit `782a996`, 2026-12-15). Todo lo de esta lista es propio de este fork.

**Cómo se trabaja:** cada mejora entra por un pull request hacia `main` de
este fork, nunca hacia el original. El PR compila y corre los tests en
GitHub Actions; al fusionarlo se publica la release. Cada PR agrega o
actualiza su fila en esta tabla.

**Estado:**
- "CI ✓": compila y pasa análisis y tests en Actions.
- "Dispositivo": probado en el teléfono o el reloj. Si dice "pendiente", aún
  no se ha probado.

| # | Mejora | Entró en | CI | Dispositivo |
|---|---|---|---|---|
| 1 | Se instala junto a la GymMane original | [`b766b95`](https://github.com/fernando-pcg/GymMane/commit/b766b95) | ✓ | pendiente |
| 2 | Compilación y releases con GitHub Actions, firma propia | [`b766b95`](https://github.com/fernando-pcg/GymMane/commit/b766b95) | ✓ | — |
| 3 | APK para el reloj (Wear OS) | [`51dc5a4`](https://github.com/fernando-pcg/GymMane/commit/51dc5a4) | ✓ | pendiente |
| 4 | Enlace Bluetooth propio con el reloj | [`51dc5a4`](https://github.com/fernando-pcg/GymMane/commit/51dc5a4) | ✓ | pendiente |
| 5 | Pulso en el reloj con Health Services | [`b0b9e47`](https://github.com/fernando-pcg/GymMane/commit/b0b9e47) | ✓ | pendiente |
| 6 | Calorías activas por entreno y por ejercicio | [`b0b9e47`](https://github.com/fernando-pcg/GymMane/commit/b0b9e47) | ✓ | pendiente |
| 7 | Health Connect: calorías del entreno y entrenos del reloj | [`b0b9e47`](https://github.com/fernando-pcg/GymMane/commit/b0b9e47) | ✓ | pendiente |
| 8 | Nutrición: "Sumar lo quemado" con calorías medidas | [`b0b9e47`](https://github.com/fernando-pcg/GymMane/commit/b0b9e47) | ✓ | pendiente |
| 9 | Calorías en el resumen, historial y cada ejercicio | [`b0b9e47`](https://github.com/fernando-pcg/GymMane/commit/b0b9e47) | ✓ | pendiente |
| 10 | MCP: pulso máximo y calorías activas | [`b0b9e47`](https://github.com/fernando-pcg/GymMane/commit/b0b9e47) | ✓ | — |
| 11 | Hora real de cada muestra de pulso del reloj | este PR | — | pendiente |
| 12 | PRs compilan y corren tests, sin release | este PR | — | — |

## Detalle

### 1. Se instala junto a la GymMane original
- Id `com.gymmane.app.plus` y nombre "GymMane+" en el lanzador, los íconos
  alternativos y la tarjeta del reloj.
- El acceso directo "Empezar entreno" apunta al id nuevo.
- Archivos: `android/app/build.gradle.kts`, `AndroidManifest.xml`,
  `res/xml/shortcuts.xml`, `res/values*/wear.xml`.

### 2. Compilación y releases con GitHub Actions
- `.github/workflows/build-fork.yml`: cada push a `main` compila los APK
  divididos por arquitectura, los firma con la clave del fork (secretos
  `KEYSTORE_*`) y publica la release `v<versión>-plus.<n>`.
- El versionCode es el de upstream × 1000 + número de build, así cada versión
  instala encima de la anterior.
- Sin secretos firma con una clave temporal y no publica release.
- Regenera las traducciones (`flutter gen-l10n`) antes de analizar y compilar.
- Un trabajo aparte corre `flutter analyze` y `flutter test`.

### 3. APK para el reloj
- `GymManePlus-WearOS.apk` con los dos ABI ARM, que instala en cualquier
  reloj Wear OS. Su versionCode termina en 9, por encima de los de teléfono.

### 4. Enlace Bluetooth propio con el reloj
- UUIDs RFCOMM y nombre de servicio "GymMane+" nuevos en
  `WatchLinkBridge.kt`, para que GymMane+ no hable con la GymMane original.
- Los scripts `wear/sync.*` usan el id nuevo.

### 5. Pulso en el reloj con Health Services
- **Cómo mide:** `HealthServicesHeart.kt` usa `ExerciseClient` de Wear OS
  (entrenamiento de fuerza) dentro de `HeartExerciseService`, un servicio en
  primer plano de tipo salud, así sigue midiendo con la pantalla apagada.
- **Respaldo:** usa el sensor (`SensorManager`, como el original) si Health
  Services no está, no lo soporta, otra app tiene un ejercicio activo o falla.
- **Permisos:** pide el de pulso y el de actividad física juntos; el de
  actividad física habilita las calorías del reloj.
- **Hacia Dart:** envía `bpm`, `kcal` (acumulado del reloj) y `lost`.
  `HeartRate` guarda las muestras con hora y entrega un `HeartSummary`.
- Dependencia `androidx.health:health-services-client:1.1.0`.

### 6. Calorías activas por entreno y por ejercicio
- **Hora de cada serie:** cada serie guarda cuándo se marcó como hecha
  (`doneAt`), y cada ejercicio su ventana en la sesión (`fromSec`/`toSec`).
- **Qué se guarda al terminar:** la serie de pulso (cada 10 s, `hrSeries`),
  las calorías activas (`kcalActive`) y su origen (`kcalSource`).
- **Cómo se calculan** (`lib/services/energy.dart`):
  - Con el total del reloj menos el gasto en reposo (Mifflin-St Jeor).
  - O con el pulso: ecuación de Keytel con edad, sexo y peso, menos el reposo.
    Exige pulso en al menos la mitad del entreno.
- **Por ejercicio** (`kcalHr`): según la ventana de cada uno, ajustado al
  total cuando el valor viene del reloj.
- Tests: `test/energy_test.dart`.

### 7. Health Connect
- Junto con el entreno se escribe un `ActiveCaloriesBurnedRecord`, que se
  actualiza al reenviar y se borra con el entreno.
- Al activar la escritura en Health Connect pide también el permiso de
  calorías activas.
- Los entrenos que llegan del reloj al teléfono ahora también se escriben en
  Health Connect.

### 8. Nutrición
- "Sumar lo quemado" usa las calorías medidas del entreno en lugar de la
  estimación fija de 5 MET por la duración.

### 9. Pantallas
- **Al terminar:** tarjeta "Calorías activas" con el origen ("Medidas por el
  reloj" o "Según tu pulso").
- **En el historial y la vista de entreno:** "≈ N kcal".
- **En cada ejercicio:** sus calorías.
- Textos nuevos en inglés y español; los demás idiomas quedan como pendientes
  (`test/pending_translation_keys.txt`).

### 10. MCP
- `list_workouts` y los resúmenes imprimen el pulso máximo y las calorías
  activas de cada entreno.

### 11. Hora real de cada muestra de pulso
- Con la pantalla apagada, Health Services entrega el pulso en tandas.
- Ahora cada muestra viaja con su hora real de medición (aviso `hrs` con
  pares `[epoch ms, bpm]`) en lugar de la hora de llegada.
- Así las calorías por ejercicio no se desordenan.

### 12. PRs en Actions
- Los pull requests hacia `main` compilan y corren los tests sin publicar
  release; el APK queda como artefacto del run para probarlo antes de fusionar.
- Cada PR tiene su propio grupo de ejecución, así no cancela el build de `main`.
