#!/usr/bin/env bash
set -euo pipefail

HOME_DIR="${ZEROTIER_HOME:-/var/lib/zerotier-one}"

# Allow utility and version/help invocations without requiring /dev/net/tun.
if [ "$#" -gt 0 ]; then
  case "$1" in
    zerotier-idtool|/usr/sbin/zerotier-idtool)
      shift
      exec /usr/sbin/zerotier-idtool "$@"
      ;;
    zerotier-cli|/usr/sbin/zerotier-cli)
      shift
      exec /usr/sbin/zerotier-cli "$@"
      ;;
    zerotier-one|/usr/sbin/zerotier-one)
      shift
      if [ "$#" -gt 0 ]; then
        case "$1" in
          -v|-h|-\?)
            exec /usr/sbin/zerotier-one "$@"
            ;;
        esac
      fi
      ;;
    -v|-h|-\?)
      exec /usr/sbin/zerotier-one "$@"
      ;;
  esac
fi

if [ ! -e /dev/net/tun ]; then
  echo "FATAL: /dev/net/tun is not present. Run container with --device /dev/net/tun:/dev/net/tun and --cap-add NET_ADMIN." >&2
  exit 1
fi

umask 077
mkdir -p "${HOME_DIR}" "${HOME_DIR}/networks.d"
chmod 700 "${HOME_DIR}" "${HOME_DIR}/networks.d"

# Pre-seed networks.d/<nwid>.conf entries so zerotier-one joins them automatically on boot.
if [ -n "${ZEROTIER_NETWORKS:-}" ]; then
  raw_networks="${ZEROTIER_NETWORKS//,/ }"
  for raw_id in ${raw_networks}; do
    nwid="${raw_id,,}"
    if ! [[ "${nwid}" =~ ^[0-9a-f]{16}$ ]]; then
      echo "ERROR: Invalid ZeroTier network ID '${raw_id}' in ZEROTIER_NETWORKS (expected 16 hex characters)." >&2
      exit 1
    fi
    conf_path="${HOME_DIR}/networks.d/${nwid}.conf"
    if [ ! -e "${conf_path}" ]; then
      : > "${conf_path}"
      chmod 600 "${conf_path}"
    fi
  done
fi

ARGS=("$@")
has_port_arg=false
has_home_arg=false
for arg in "${ARGS[@]}"; do
  case "$arg" in
    -p*) has_port_arg=true ;;
    -*) ;;
    *) has_home_arg=true ;;
  esac
done

if [ -n "${ZEROTIER_PORT:-}" ] && [ "${has_port_arg}" = "false" ]; then
  if ! [[ "${ZEROTIER_PORT}" =~ ^[0-9]+$ ]] || [ "${ZEROTIER_PORT}" -lt 1 ] || [ "${ZEROTIER_PORT}" -gt 65535 ]; then
    echo "ERROR: Invalid ZEROTIER_PORT '${ZEROTIER_PORT}' (expected integer 1-65535)." >&2
    exit 1
  fi
  ARGS=("-p${ZEROTIER_PORT}" "${ARGS[@]}")
fi

if [ "${has_home_arg}" = "false" ] && [ "${HOME_DIR}" != "/var/lib/zerotier-one" ]; then
  ARGS+=("${HOME_DIR}")
fi

exec /usr/sbin/zerotier-one "${ARGS[@]}"
