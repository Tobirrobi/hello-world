# Stimmgerät

Minimalistisches chromatisches Stimmgerät für die Gitarre: Ton mit Oktave, Frequenz in Hz und ob der Ton zu hoch oder zu tief ist (Cent-Anzeige, grün ab ±4 Cent). Läuft komplett offline.

- **Im Browser:** https://tobirrobi.github.io/hello-world/ (GitHub Pages aus dem Branch `gh-pages`)
- **Android-App:** [Stimmgeraet.apk](Stimmgeraet.apk), eine WebView-Hülle um dieselbe Seite, die nur das Mikrofon braucht

## Technik

- Tonerkennung nach der McLeod-Pitch-Methode (normalisierte Autokorrelation) mit Bandpass 40–800 Hz
- Kammerton A4 = 440 Hz, Bereich 50–1500 Hz, Notennamen international (B = H)
- Eine einzige Datei `index.html` ohne Abhängigkeiten

## APK selbst bauen

Unter Ubuntu/Debian:

```sh
sudo apt install aapt dalvik-exchange zipalign apksigner android-sdk-platform-23 default-jdk
android/build.sh
```

Das Skript signiert mit `android/keystore.jks` und legt ihn an, falls er fehlt. Der Keystore gehört nicht ins Repo.
