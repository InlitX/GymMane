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
