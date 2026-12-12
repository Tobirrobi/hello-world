#!/bin/sh
# Baut ../Stimmgeraet.apk aus ../index.html, ohne Gradle.
# Ubuntu/Debian: sudo apt install aapt dalvik-exchange zipalign apksigner android-sdk-platform-23 default-jdk
# Signiert mit $KEYSTORE (Passwort in $KS_PASS); fehlt der Keystore, wird keystore.jks angelegt.
set -e
cd "$(dirname "$0")"
JAR=/usr/lib/android-sdk/platforms/android-23/android.jar
KS=${KEYSTORE:-keystore.jks}
export KS_PASS="${KS_PASS:-stimmgeraet}"

rm -rf build
mkdir -p build/assets build/obj
cp ../index.html build/assets/index.html

if [ ! -f "$KS" ]; then
  keytool -genkeypair -keystore "$KS" -alias stimmgeraet -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$KS_PASS" -dname "CN=Stimmgeraet" >/dev/null 2>&1
fi

aapt package -f -0 arsc -M AndroidManifest.xml -S res -A build/assets -I "$JAR" -F build/app.unaligned.apk
javac -Xlint:-options -source 8 -target 8 -bootclasspath "$JAR" -d build/obj $(find src -name '*.java')
dalvik-exchange --dex --min-sdk-version=23 --output=build/classes.dex build/obj
(cd build && aapt add app.unaligned.apk classes.dex >/dev/null)
zipalign -f 4 build/app.unaligned.apk build/app.aligned.apk
apksigner sign --ks "$KS" --ks-pass env:KS_PASS --ks-key-alias stimmgeraet --out ../Stimmgeraet.apk build/app.aligned.apk
apksigner verify ../Stimmgeraet.apk
echo "fertig: $(cd .. && pwd)/Stimmgeraet.apk"
