#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
[[ -n "${PREFIX:-}" && "$PREFIX" == *com.termux* ]] || { echo "[ERROR] Run inside Termux."; exit 1; }
pkg update
apt --fix-broken install
dpkg --configure -a
echo "[FT] Package repair commands completed."
