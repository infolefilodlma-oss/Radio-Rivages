# Radio Rivages

Radio Rivages est une Trusted Web Activity Android pour la webradio du Fil.

## Configuration

- **Identifiant:** `net.lefil.radio`
- **Nom:** Radio Rivages
- **Version:** 1.0.0
- **URL de lancement:** https://radio.le-fil.net/
- **Technologie:** Trusted Web Activity (TWA) avec Android Browser Helper

## Compilation

### Prérequis
- Java 17
- Android SDK 35
- Gradle 8.11.1

### Build

```bash
./gradlew assembleRelease
```

L'APK générée sera disponible dans `app/build/outputs/apk/release/`.

## Signature

La signature est gérée par le workflow GitHub Actions. Les artefacts signés sont disponibles dans les releases GitHub.

## Tests

L'APK peut être testée sur un émulateur Android 26+ ou sur un appareil physique.

```bash
./gradlew installDebug
```

## Ressources

- [Android Browser Helper Documentation](https://github.com/GoogleChromeLabs/android-browser-helper)
- [Trusted Web Activities](https://web.dev/trusted-web-activity/)
