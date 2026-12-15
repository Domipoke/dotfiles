#!/usr/bin/env bash

# @raycast.schemaVersion 1
# @raycast.title Phone Audio (scrcpy)
# @raycast.mode silent
# @raycast.packageName Android
# @raycast.icon 🔊

# Avoid starting a second instance
if pgrep -f "scrcpy.*--no-video" >/dev/null; then
  echo "Already running"
  exit 0
fi

setsid nohup scrcpy -w --audio-codec=raw --audio-buffer=50 \
  --audio-output-buffer=5 --no-video --no-window \
  --kill-adb-on-close >/tmp/scrcpy-audio.log 2>&1 &

echo "Phone audio started"
