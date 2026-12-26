#!/usr/bin/env bash
# Smoke test for dgcosenza/zerotier.
# Verifies:
#   1. zerotier-one -v and zerotier-cli -v match EXPECTED_VERSION, symlinks and
#      upstream notices exist, and build compilers are absent from the runtime image.
#   2. zerotier-idtool generates, validates, and derives a public identity completely
#      offline under --network none --read-only --cap-drop ALL.
#   3. Starting the daemon without /dev/net/tun fails fast with a clear message.
#   4. Live daemon startup under --network none with NET_ADMIN + /dev/net/tun and
#      ZEROTIER_NETWORKS pre-seeding reaches Docker HEALTHCHECK status=healthy,
#      responds to zerotier-cli info and listnetworks, locks down secret file modes,
#      and fails the healthcheck probe when pointed at an uninitialized home directory.
set -euo pipefail

IMAGE="${1:?Usage: $0 <image-ref>}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
CTR="zt-smoke-$$"
VOL="zt-smoke-vol-$$"
TEST_NWID="8056c2e21c000001"

cleanup() {
  docker rm -f "${CTR}" >/dev/null 2>&1 || true
  docker volume rm -f "${VOL}" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "==> 1. Verify version, symlinks, notices, and stripped build tooling (--network none)"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  -e EXPECTED_VERSION="${EXPECTED_VERSION}" \
  --entrypoint bash \
  "${IMAGE}" -euxc '
    ONE_VER="$(/usr/sbin/zerotier-one -v | tr -d "\r\n")"
    CLI_VER="$(/usr/sbin/zerotier-cli -v | tr -d "\r\n")"
    echo "zerotier-one=${ONE_VER} zerotier-cli=${CLI_VER}"
    test "${ONE_VER}" = "${CLI_VER}"
    if [ -n "${EXPECTED_VERSION}" ]; then
      test "${ONE_VER}" = "${EXPECTED_VERSION#v}"
    else
      printf "%s\n" "${ONE_VER}" | grep -qE "^[0-9]+\.[0-9]+\.[0-9]+$"
    fi

    test -L /usr/sbin/zerotier-cli
    test -L /usr/sbin/zerotier-idtool
    test -s /usr/share/doc/zerotier-notices/LICENSE.txt

    for tool in gcc g++ make cargo rustc; do
      if command -v "${tool}" >/dev/null 2>&1; then
        echo "ERROR: build tool ${tool} must not be installed in runtime image" >&2
        exit 1
      fi
    done
  '

echo "==> 2. Verify entrypoint passthrough for -v and offline zerotier-idtool identity generation"
EP_VER="$(docker run --rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges:true "${IMAGE}" -v | tr -d '\r\n')"
if [ -n "${EXPECTED_VERSION}" ]; then
  test "${EP_VER}" = "${EXPECTED_VERSION#v}"
else
  grep -qE '^[0-9]+\.[0-9]+\.[0-9]+$' <<< "${EP_VER}"
fi

docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:size=16m \
  --entrypoint bash \
  "${IMAGE}" -euxc '
    /usr/sbin/zerotier-idtool generate /tmp/id.secret /tmp/id.public
    test -s /tmp/id.secret
    test -s /tmp/id.public
    /usr/sbin/zerotier-idtool validate /tmp/id.secret | grep -qF "is a valid identity"
    /usr/sbin/zerotier-idtool validate /tmp/id.public | grep -qF "is a valid identity"
    PUB_DERIVED="$(/usr/sbin/zerotier-idtool getpublic /tmp/id.secret)"
    PUB_FILE="$(cat /tmp/id.public)"
    test "${PUB_DERIVED}" = "${PUB_FILE}"
    printf "%s\n" "${PUB_FILE}" | grep -qE "^[0-9a-f]{10}:0:[0-9a-f]+$"
  '

echo "==> 3. Verify fail-fast when /dev/net/tun is unavailable"
if docker run --rm --network none --cap-drop ALL --security-opt no-new-privileges:true "${IMAGE}" >/dev/null 2>&1; then
  echo "ERROR: daemon unexpectedly started without /dev/net/tun" >&2
  exit 1
fi

echo "==> 4. Start live ZeroTier One daemon offline (--network none) and verify HEALTHCHECK"
docker volume create "${VOL}" >/dev/null
docker run -d --name "${CTR}" \
  --network none \
  --cap-drop ALL \
  --cap-add NET_ADMIN \
  --security-opt no-new-privileges:true \
  --device /dev/net/tun:/dev/net/tun \
  -e ZEROTIER_NETWORKS="${TEST_NWID}" \
  -v "${VOL}:/var/lib/zerotier-one" \
  "${IMAGE}" >/dev/null

for _ in $(seq 1 40); do
  st="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "${CTR}")"
  [ "${st}" = "healthy" ] && break
  [ "${st}" = "unhealthy" ] && { docker logs "${CTR}" || true; exit 1; }
  sleep 1
done

if [ "$(docker inspect -f '{{.State.Health.Status}}' "${CTR}")" != "healthy" ]; then
  docker logs "${CTR}" || true
  exit 1
fi

INFO_OUT="$(docker exec "${CTR}" zerotier-cli info)"
echo "Daemon status: ${INFO_OUT}"
if [ -n "${EXPECTED_VERSION}" ]; then
  grep -qE "^200 info [0-9a-f]{10} ${EXPECTED_VERSION#v} " <<< "${INFO_OUT}"
else
  grep -qE '^200 info [0-9a-f]{10} [0-9]+\.[0-9]+\.[0-9]+ ' <<< "${INFO_OUT}"
fi

NETS_OUT="$(docker exec "${CTR}" zerotier-cli -j listnetworks)"
grep -qF "${TEST_NWID}" <<< "${NETS_OUT}"

docker exec "${CTR}" bash -euxc '
  test -s /var/lib/zerotier-one/identity.secret
  test -s /var/lib/zerotier-one/identity.public
  test -s /var/lib/zerotier-one/authtoken.secret
  test "$(stat -c %a /var/lib/zerotier-one/identity.secret)" = "600"
  test "$(stat -c %a /var/lib/zerotier-one/authtoken.secret)" = "600"
'

echo "==> 5. Negative healthcheck verification"
if docker exec -e ZEROTIER_HOME=/tmp/nonexistent-zt "${CTR}" /usr/local/bin/zerotier-healthcheck >/dev/null 2>&1; then
  echo "ERROR: healthcheck passed for nonexistent ZEROTIER_HOME" >&2
  exit 1
fi

docker stop -t 10 "${CTR}" >/dev/null
echo "==> ZeroTier One smoke test PASSED."
