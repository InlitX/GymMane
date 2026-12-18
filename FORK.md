# GymMane+

Versión personal de [GymMane](https://github.com/InlitX/GymMane) de InlitX.
Based on GymMane by InlitX. Código bajo GPL-3.0, igual que el original.

## Qué cambia respecto al original

- Se instala **junto** a la GymMane original: id `com.gymmane.app.plus` y
  nombre "GymMane+".
- Cada push a `main` compila el APK con GitHub Actions
  ([build-fork.yml](.github/workflows/build-fork.yml)) y lo publica en
  [Releases](../../releases/latest).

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
