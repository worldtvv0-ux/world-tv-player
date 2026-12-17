#!/bin/bash
set -e
export JAVA_HOME=${JAVA_HOME:-$HOME/workspace/tools/jdk-17.0.21.1+2}
export PATH=$JAVA_HOME/bin:$PATH
SDK=${ANDROID_SDK_ROOT:-$HOME/workspace/tools/android-sdk}
BT=$SDK/build-tools/34.0.0
JAR=$SDK/platforms/android-34/android.jar
APP="$(cd "$(dirname "$0")" && pwd)"
B=$APP/build
rm -rf $B && mkdir -p $B/{compiled,classes,dex}
$BT/aapt2 compile --dir $APP/res -o $B/compiled/res.zip
$BT/aapt2 link -o $B/base.apk -I $JAR --manifest $APP/AndroidManifest.xml -A $APP/assets \
  --min-sdk-version 24 --target-sdk-version 34 $B/compiled/res.zip
javac -source 17 -target 17 -cp $JAR -d $B/classes $(find $APP/src -name '*.java')
$BT/d8 --lib $JAR --output $B/dex $(find $B/classes -name '*.class')
cp $B/base.apk $B/unsigned.apk
cd $B/dex && zip -q $B/unsigned.apk classes.dex
$BT/zipalign -f 4 $B/unsigned.apk $B/aligned.apk
if [ ! -f $APP/debug.keystore ]; then
  keytool -genkeypair -keystore $APP/debug.keystore -storepass android -keypass android \
    -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 \
    -dname "CN=World TV Debug,O=World TV,C=MA" >/dev/null 2>&1
fi
$BT/apksigner sign --ks $APP/debug.keystore --ks-pass pass:android --key-pass pass:android \
  --out "$APP/world-tv-player.apk" $B/aligned.apk
$BT/apksigner verify --verbose "$APP/world-tv-player.apk"
$BT/aapt2 dump badging "$APP/world-tv-player.apk" | head -8
ls -lh "$APP/world-tv-player.apk"
