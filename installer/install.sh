#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail

RED='\033[0;31m'; GREEN='\033[0;32m'; CYAN='\033[0;36m'; RESET='\033[0m'
log(){ printf "${CYAN}[FT]${RESET} %s\n" "$*"; }
ok(){ printf "${GREEN}[OK]${RESET} %s\n" "$*"; }
die(){ printf "${RED}[ERROR]${RESET} %s\n" "$*" >&2; exit 1; }

[[ -n "${PREFIX:-}" && "$PREFIX" == *com.termux* ]] || die "Run this script inside the official Termux app or a compatible Termux build."
command -v pkg >/dev/null 2>&1 || die "Termux pkg command is unavailable."

log "Updating Termux package indexes..."
pkg update -y
log "Upgrading existing packages..."
pkg upgrade -y
log "Installing essential command-line tools..."
pkg install -y bash coreutils curl wget git nano vim less tar unzip zip openssh procps grep sed findutils termux-tools
log "Installing developer environments..."
bash "$(dirname "$0")/developer-tools.sh"
log "Installing optional utilities..."
bash "$(dirname "$0")/packages.sh"

printf "\n"
read -r -p "Request Android shared-storage access now? [y/N] " answer
if [[ "$answer" =~ ^[Yy]$ ]]; then
  bash "$(dirname "$0")/storage.sh"
fi

ok "FACELESS TECH setup finished."
printf "Check: python --version | node --version | git --version\n"
