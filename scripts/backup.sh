#!/usr/bin/env bash
# Sauvegarde. Usage: ./backup.sh
set -euo pipefail
command -v adb >/dev/null || { echo "adb introuvable" >&2; exit 1; }
adb get-state >/dev/null 2>&1 || { echo "Aucun appareil autorisé" >&2; exit 1; }
DEST="backups/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$DEST"
adb shell pm list packages -f > "$DEST/packages.txt"
adb shell settings list global > "$DEST/settings_global.txt"
adb shell settings list secure > "$DEST/settings_secure.txt"
adb pull /sdcard/DCIM "$DEST/DCIM" || echo "DCIM non copié"
echo "Sauvegarde dans $DEST"
