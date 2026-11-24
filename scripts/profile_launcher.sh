#!/usr/bin/env bash
# Run on an unlocked test phone with a debuggable profile APK and onboarding complete.
set -eu
device=${1:?Pass the adb device serial}
pkg=com.sukoon.launcher
phone() { adb -s "$device" shell "$@"; }
start() { phone am start -W -a android.intent.action.MAIN -c android.intent.category.HOME -n "$pkg/.MainActivity"; }
background() { phone am start -W -a android.settings.APPLICATION_DETAILS_SETTINGS -d "package:$pkg" >/dev/null; }
phone getprop ro.product.model
phone getprop ro.build.version.sdk
phone wm size
for sample in 1 2 3 4 5; do
  background
  pid=$(phone pidof "$pkg" | tr -d '\r') || true
  if [ -n "$pid" ]; then phone run-as "$pkg" kill -9 "$pid"; fi
  sleep 1
  start
  sleep 2
  background
  start
  sleep 1
done
sleep 5
phone dumpsys meminfo "$pkg" | grep -E 'TOTAL PSS:|TOTAL RSS:'
# Portrait, coordinates proportional to the phone's logical resolution.
size=$(phone wm size | tail -1 | tr -d '\r' | awk '{print $NF}')
w=${size%x*}
h=${size#*x}
swipe() { phone input swipe "$(($1*w/100))" "$(($2*h/100))" "$(($3*w/100))" "$(($4*h/100))" "$5"; sleep 0.5; }
for sample in 1 2 3; do
  swipe 85 50 15 50 250
  swipe 45 80 45 25 100
  swipe 45 25 45 80 500
  swipe 15 50 85 50 250
done
# SurfaceFlinger presentation intervals are sampled separately by profile_drawer_frames.py.
