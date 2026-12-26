# Changelog

All notable changes to `dgcosenza/zerotier` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [1.16.2] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, source-built multi-arch (`linux/amd64`, `linux/arm64`) ZeroTier One (`1.16.2`) image on Debian 13 (`trixie-slim`).
- Compiled `zerotier-one` cleanly from verified upstream C++ source (`ZT_SSO_SUPPORTED=0`, `-fstack-protector-strong`, stripped binary) with all compilers removed from the flattened runtime stage.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
