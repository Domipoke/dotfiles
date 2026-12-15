#!/usr/bin/env bash

# @raycast.schemaVersion 1
# @raycast.title Stop Phone Audio (scrcpy)
# @raycast.mode silent
# @raycast.packageName Android
# @raycast.icon 🔇

pkill -f "scrcpy.*--no-video" && echo "Stopped" || echo "Not running"
