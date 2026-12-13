#!/data/data/com.termux/files/usr/bin/bash
set -Eeuo pipefail
# Keep this list to common Termux repository packages. Add optional packages separately.
pkg install -y jq tree htop tmux screen rsync aria2 dnsutils iproute2 net-tools nmap ffmpeg imagemagick sqlite
printf '[FT] Utility packages installed.\n'
