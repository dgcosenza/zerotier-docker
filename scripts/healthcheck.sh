#!/usr/bin/env bash
set -euo pipefail

HOME_DIR="${ZEROTIER_HOME:-/var/lib/zerotier-one}"
OUT="$(/usr/sbin/zerotier-cli "-D${HOME_DIR}" info 2>/dev/null)" || exit 1
grep -qE '^200 info [0-9a-f]{10} [0-9]+\.[0-9]+\.[0-9]+ ' <<< "${OUT}"
