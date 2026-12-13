#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
# This removes only the optional FaceLess installer settings directory.
TARGET="$HOME/.faceless-terminal"
if [[ -d "$TARGET" ]]; then
  rm -rf -- "$TARGET"
  echo "[FT] Removed $TARGET"
else
  echo "[FT] No FaceLess settings directory exists."
fi
echo "[FT] No Termux packages, home files, or Android app data were removed."
