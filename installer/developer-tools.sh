#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
pkg install -y python nodejs-lts php ruby golang clang make cmake openssl pkg-config
for tool in python node npm php ruby go clang git; do
  if command -v "$tool" >/dev/null 2>&1; then printf '[OK] %s: ' "$tool"; "$tool" --version 2>/dev/null | head -n 1 || true
  else printf '[WARN] %s was not found after installation\n' "$tool"; fi
done
