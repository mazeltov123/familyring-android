#!/usr/bin/env bash
set -e
M=android/app/src/main/AndroidManifest.xml
sed -i 's#</manifest>#    <uses-permission android:name="android.permission.RECORD_AUDIO" />\n    <uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />\n    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />\n</manifest>#' "$M"
if [ -f scripts/icon.png ]; then
  for d in android/app/src/main/res/mipmap-*; do
    for f in ic_launcher.png ic_launcher_round.png ic_launcher_foreground.png; do
      if [ -f "$d/$f" ]; then cp scripts/icon.png "$d/$f"; fi
    done
  done
  rm -rf android/app/src/main/res/mipmap-anydpi-v26 || true
fi
