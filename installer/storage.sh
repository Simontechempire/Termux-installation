#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
command -v termux-setup-storage >/dev/null 2>&1 || {
  echo "[ERROR] termux-setup-storage is missing. Install/update the termux-tools package."
  exit 1
}
termux-setup-storage
echo "[FT] Approve the Android permission prompt, then check ~/storage."
