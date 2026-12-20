#!/usr/bin/env bash
# Désactive des apps préinstallées (réversible). Usage: ./debloat.sh [--dry-run]
set -euo pipefail
command -v adb >/dev/null || { echo "adb introuvable" >&2; exit 1; }
adb get-state >/dev/null 2>&1 || { echo "Aucun appareil autorisé" >&2; exit 1; }
DRY=0; [[ "${1:-}" == "--dry-run" ]] && DRY=1
PACKAGES=(
  com.facebook.appmanager
  com.facebook.services
  com.facebook.system
  com.netflix.partner.activation
)
for p in "${PACKAGES[@]}"; do
  if adb shell pm list packages | grep -q "package:${p}$"; then
    if (( DRY )); then echo "[dry-run] $p"; else
      adb shell pm uninstall -k --user 0 "$p" && echo "OK $p"
    fi
  else
    echo "Absent : $p"
  fi
done
echo "Restaurer : adb shell cmd package install-existing <paquet>"
