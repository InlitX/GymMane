# GymMane+

Versión personal de [GymMane](https://github.com/InlitX/GymMane) de InlitX.
Based on GymMane by InlitX. Código bajo GPL-3.0, igual que el original.

## Qué cambia respecto al original

- Se instala **junto** a la GymMane original: id `com.gymmane.app.plus` y
  nombre "GymMane+".
- Cada push a `main` compila el APK con GitHub Actions
  ([build-fork.yml](.github/workflows/build-fork.yml)) y lo publica en
  [Releases](../../releases/latest).
- La lista completa de mejoras está en [MEJORAS.md](MEJORAS.md).

## Cómo se trabaja

Cada mejora va en su propia rama con un pull request hacia `main` de este
fork, nunca hacia el original. El PR compila y corre los tests; al fusionarlo
se publica la release. Cada PR actualiza [MEJORAS.md](MEJORAS.md).

## Instalar en el teléfono

1. Abre la última release y descarga `GymManePlus-arm64-v8a.apk`.
2. Ábrelo y permite instalar desde el navegador si Android lo pide.
3. Para pasar tus datos: en la GymMane original, Ajustes → "Exportar copia
   (ZIP)"; en GymMane+, Ajustes → "Importar copia".

Para recibir las actualizaciones solo, agrega este repositorio en
[Obtainium](https://github.com/ImranR98/Obtainium).

## Instalar en el reloj (Wear OS 3 o superior, como el Pixel Watch 3)

Sin computadora, desde el teléfono:

1. En el reloj: Ajustes → Sistema → Acerca de (en algunos, dentro de
   "Versiones") → toca 7 veces "Número de compilación" para activar las
   opciones de desarrollador. Luego, en
   Opciones de desarrollador, activa "Depuración inalámbrica" (reloj y
   teléfono en la misma Wi-Fi).
2. En el teléfono, descarga `GymManePlus-WearOS.apk` de la última release e
   instala una app que mande APK al reloj, como **Wear Installer 2** o
   **Bugjaeger**.
3. En esa app pon la IP y el puerto que muestra el reloj en "Depuración
   inalámbrica"; la primera vez, empareja con el código de "Vincular
   dispositivo nuevo".
4. Instala `GymManePlus-WearOS.apk` y apaga la depuración inalámbrica.

Para sincronizar: en el teléfono, Ajustes → Datos y copia → reloj Wear OS →
activa la sincronización; en el reloj, Ajustes → permitir Bluetooth. GymMane+
usa su propio enlace Bluetooth, así que no se cruza con la GymMane original:
pon GymMane+ en los dos (teléfono y reloj).

Con GymMane+ en el reloj no hace falta iniciar el entreno también en la app de
Ejercicio del reloj; si lo haces, Health Connect tendrá dos entrenos
superpuestos.

## Pulso y calorías

- En el reloj, el pulso se mide con **Health Services** de Wear OS dentro de
  un servicio en primer plano, así sigue midiendo con la pantalla apagada. Si
  Health Services no está o falla, usa el sensor como el original.
- Al empezar el primer entreno en el reloj, GymMane+ pide el permiso de pulso
  y el de **actividad física**. El de actividad física habilita las calorías
  que calcula el reloj; sin él se estiman con tu pulso.
- Al terminar se guarda la serie de pulso (cada 10 s) y las **calorías
  activas** del entreno y de cada ejercicio:
  - con el total del reloj menos tu gasto en reposo, o
  - con tu pulso (ecuación de Keytel), edad, sexo y peso, menos el gasto en
    reposo (Mifflin-St Jeor).
- Se ven en el resumen al terminar, en el historial y en cada ejercicio, y
  cuentan en "Sumar lo quemado" de nutrición en lugar de la estimación fija.
- En el teléfono, con la escritura en Health Connect activada, el entreno se
  escribe con sus calorías activas, también los que llegan del reloj.

## Firma

Los APK se firman con una clave propia guardada en los secretos del
repositorio (`KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD`,
`KEY_ALIAS`). Siempre la misma clave: así cada versión se instala encima de la
anterior. Sin esos secretos el build usa una clave temporal y no publica
release.

## Traer cambios del original

En GitHub: botón **Sync fork** en la página del repositorio. O en local:

```sh
git fetch upstream
git merge upstream/main
git push origin main
```
