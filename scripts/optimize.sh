#!/usr/bin/env bash
# Optimisations légères. Usage: ./optimize.sh
set -euo pipefail
command -v adb >/dev/null || { echo "adb introuvable" >&2; exit 1; }
adb get-state >/dev/null 2>&1 || { echo "Aucun appareil autorisé" >&2; exit 1; }
for s in window_animation_scale transition_animation_scale animator_duration_scale; do
  adb shell settings put global "$s" 0.5
done
echo "Recompilation ART (peut durer plusieurs minutes)..."
adb shell cmd package compile -m speed-profile -a
echo "Terminé."
