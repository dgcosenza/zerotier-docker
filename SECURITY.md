# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and a clean source compilation of the latest stable `zerotier/ZeroTierOne` release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/zerotier-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, entrypoint, healthcheck, smoke tests, CI workflows, and published tags. Vulnerabilities in ZeroTier One itself should also be reported upstream via <https://github.com/zerotier/ZeroTierOne/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Hardened build and minimal runtime:** compiled from source with `-fstack-protector-strong`, `-fPIE`, full RELRO, and non-executable stack; debug symbols are stripped and all compilers remain strictly in the builder stage.

## Runtime privilege model

ZeroTier One creates and manages Linux TAP network interfaces and routing entries via `/dev/net/tun` and netlink, so the daemon must run as `root` with `CAP_NET_ADMIN` and `/dev/net/tun` (matching standard Linux VPN containers). Minimize host privileges by dropping all other capabilities and avoiding `--privileged`.

## Hardening recommendations

* Pin CI/CD and production references by `@sha256:<digest>`.
* Drop all capabilities (`--cap-drop ALL`) and grant only `--cap-add NET_ADMIN` with `--device /dev/net/tun:/dev/net/tun` and `--security-opt no-new-privileges:true`.
* Keep `/var/lib/zerotier-one` on a dedicated private volume; `identity.secret` and `authtoken.secret` are created with `0600` permissions.
