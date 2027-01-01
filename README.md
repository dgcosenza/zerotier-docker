# ZeroTier One for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/zerotier-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/zerotier-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/zerotier-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/zerotier-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/zerotier-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/zerotier-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/zerotier-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/zerotier-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/zerotier-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/zerotier-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/zerotier-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/zerotier-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18810/badge)](https://www.bestpractices.dev/projects/18810)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzerotier%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzerotier%2Fsupply-chain.json)](https://github.com/dgcosenza/zerotier-docker/attestations)
[![Runtime Privileges](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fzerotier%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/zerotier-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/zerotier-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/zerotier-docker?label=version&logo=github)](https://github.com/dgcosenza/zerotier-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/zerotier-docker?label=released&logo=github)](https://github.com/dgcosenza/zerotier-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/zerotier-docker?logo=github)](https://github.com/dgcosenza/zerotier-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/zerotier?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/zerotier)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/zerotier/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/zerotier)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/pkgs/container/zerotier)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/zerotier-docker/blob/main/LICENSE)
[![Upstream License: BUSL-1.1](https://img.shields.io/badge/upstream-BUSL--1.1-orange?logo=opensourceinitiative&logoColor=white)](https://github.com/zerotier/ZeroTierOne/blob/dev/LICENSE.txt)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/zerotier-docker?logo=github)](https://github.com/dgcosenza/zerotier-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Networking, DNS & VPN):** Software-defined virtual LAN and peer-to-peer mesh VPN daemon (ZeroTier One) that connects distributed servers and devices over an encrypted layer-2 network.

A hardened, source-built, multi-arch **Debian 13 (`trixie-slim`)** container image of [ZeroTier One](https://github.com/zerotier/ZeroTierOne) (`zerotier-one`, `zerotier-cli`, and `zerotier-idtool`) for encrypted Layer 2 virtual Ethernet VPN networking. Compiled cleanly from verified upstream C++ source (`ZT_SSO_SUPPORTED=0`) with compilers excluded from the flattened runtime stage. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/zerotier`](https://hub.docker.com/r/dgcosenza/zerotier)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/zerotier`](https://github.com/dgcosenza/zerotier-docker/pkgs/container/zerotier) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/zerotier`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/zerotier-docker`](https://github.com/dgcosenza/zerotier-docker)
- **Upstream Application:** [`zerotier/ZeroTierOne`](https://github.com/zerotier/ZeroTierOne) (`BUSL-1.1` / source-available)

---

## Overview

`dgcosenza/zerotier` compiles the latest stable `zerotier/ZeroTierOne` release from a SHA-256-verified source archive on Debian 13 (`trixie-slim`) for `linux/amd64` and `linux/arm64`, strips debug symbols, and copies only the minimal runtime rootfs into a flattened final image:

- **Source-built hardened binary:** Compiled with `-O3 -fstack-protector-strong`, `-fPIE`, full RELRO (`-Wl,-z,relro,-z,now`), and non-executable stack (`-Wl,-z,noexecstack`), using `ZT_SSO_SUPPORTED=0` to avoid bundling unnecessary Rust/OIDC dependencies.
- **Minimal runtime surface:** Build compilers and headers stay strictly in the builder stage; the runtime retains only `ca-certificates`, `iproute2`, `iptables`, `libssl3t64`, `libstdc++6`, `tini`, `tzdata`, `/usr/sbin/zerotier-one` (plus `zerotier-cli` and `zerotier-idtool` symlinks), and upstream license notices under `/usr/share/doc/zerotier-notices/`.
- **Clean container entrypoint:** Verifies `/dev/net/tun` before launching the daemon, supports automatic network enrollment via `ZEROTIER_NETWORKS`, preserves direct CLI/idtool passthrough, enforces `umask 077` for identity and auth token files, and runs under `tini` for proper PID 1 signal handling.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| ZeroTier One | `1.16.2` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 36.3 MB, arm64: 36.9 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/zerotier@sha256:448a7e6f0c90bde0bce46c19ac6251a421be61cd3b7105041fa086635cfe187f` |
| GHCR mirror | `ghcr.io/dgcosenza/zerotier@sha256:448a7e6f0c90bde0bce46c19ac6251a421be61cd3b7105041fa086635cfe187f` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/zerotier@sha256:448a7e6f0c90bde0bce46c19ac6251a421be61cd3b7105041fa086635cfe187f` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (20 upstream-unfixed) |

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-137717`, `CVE-2026-144713`, `CVE-2026-144715`, `CVE-2026-146838`, `CVE-2026-154739` (+10 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/zerotier`), **GHCR** (`ghcr.io/dgcosenza/zerotier`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/zerotier`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/zerotier-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `1.16.2-20261226`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `1.16.2`) | Moving | Latest Debian 13 rebuild of that ZeroTier One release. |
| `latest` | Moving | Latest verified ZeroTier One build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/zerotier:1.16.2@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/zerotier:1.16.2@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/zerotier:1.16.2@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (version check, symlinks, offline `zerotier-idtool` identity generation/validation, fail-fast without `/dev/net/tun`, live daemon with `ZEROTIER_NETWORKS`, and `HEALTHCHECK`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (version check, symlinks, offline `zerotier-idtool` identity generation/validation, fail-fast without `/dev/net/tun`, live daemon with `ZEROTIER_NETWORKS`, and `HEALTHCHECK`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Run ZeroTier One Daemon (Host Networking)

ZeroTier One manages virtual Ethernet TAP interfaces and routing rules via `/dev/net/tun` and netlink, so the container runs as `root` with `NET_ADMIN` capability and `/dev/net/tun` mapped (identical to standard Linux VPN containers such as WireGuard):

```bash
docker run -d \
  --name zerotier \
  --restart unless-stopped \
  --network host \
  --cap-drop ALL \
  --cap-add NET_ADMIN \
  --security-opt no-new-privileges:true \
  --device /dev/net/tun:/dev/net/tun \
  -e ZEROTIER_NETWORKS="8056c2e21c000001" \
  -v zerotier_data:/var/lib/zerotier-one \
  dgcosenza/zerotier:latest
```

### Manage Networks and Inspect Node Status

```bash
docker exec zerotier zerotier-cli info
docker exec zerotier zerotier-cli listnetworks
docker exec zerotier zerotier-cli join <16-hex-network-id>
docker exec zerotier zerotier-cli leave <16-hex-network-id>
```

### Generate an Identity Offline

```bash
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  dgcosenza/zerotier:latest zerotier-idtool generate
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/zerotier-docker/blob/main/docker-compose.example.yml) for a complete Compose stack with `cap_drop: [ALL]`, `cap_add: [NET_ADMIN]`, `/dev/net/tun`, and persistent volume storage:

```bash
docker compose -f docker-compose.example.yml up -d
```

---

## Configuration

### Paths, Ports & Environment

| Resource | Default | Purpose |
| --- | --- | --- |
| `/var/lib/zerotier-one` | `VOLUME` (`0700`) | Persistent node identity (`identity.secret`, `identity.public`), `authtoken.secret`, `networks.d/`, `moons.d/`, and `local.conf` |
| `9993/udp` | `EXPOSE` | ZeroTier primary peer-to-peer UDP transport port |
| `ZEROTIER_NETWORKS` | *(empty)* | Optional comma- or space-separated list of 16-character hex network IDs pre-seeded into `networks.d/` before startup |
| `ZEROTIER_PORT` | *(empty, defaults to `9993`)* | Optional port override passed as `-p<port>` to `zerotier-one` |
| `ZEROTIER_HOME` | `/var/lib/zerotier-one` | Custom ZeroTier home directory path |
| `TZ` | `Etc/UTC` | Container timezone |

**Privileges:** Requires `root` with `CAP_NET_ADMIN` and `/dev/net/tun` to create TAP interfaces and configure managed routes. Drop all other Linux capabilities (`--cap-drop ALL --cap-add NET_ADMIN`) and enable `no-new-privileges:true`. **PID 1:** `tini`.

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/zerotier-healthcheck"]
```

Runs `zerotier-cli info` against the local control plane and verifies a valid `200 info <node-id> <version>` response. Verified live on both `amd64` and `arm64`; do not disable in Compose.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/zerotier-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/zerotier:latest

gh attestation verify oci://ghcr.io/dgcosenza/zerotier:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/zerotier-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/zerotier-docker.git
cd zerotier-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/zerotier:local \
  .

./tests/smoke.sh dgcosenza/zerotier:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/zerotier-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** ZeroTier One (`BUSL-1.1` / source-available upstream repository; in `1.16.x`, upstream `LICENSE.txt` designates the ZeroTier Agent under `MPL-2.0` and `nonfree/` controller components under the ZeroTier Source-Available License 1.0) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/zerotier-docker/blob/main/THIRD-PARTY-NOTICES.md) and [ZeroTier One upstream license](https://github.com/zerotier/ZeroTierOne/blob/dev/LICENSE.txt).
