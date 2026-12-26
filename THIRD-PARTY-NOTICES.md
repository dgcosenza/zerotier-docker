# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image compiles and distributes the following third-party software under its respective upstream licenses:

## Upstream Application

- **ZeroTier One** (`zerotier/ZeroTierOne`)
  - Project URL: https://github.com/zerotier/ZeroTierOne
  - Upstream License: Source-available (`BUSL-1.1` / ZeroTier upstream license terms; see `LICENSE.txt`, `LICENSE-MPL.txt`, and `nonfree/LICENSE.md` in upstream source and bundled inside `/usr/share/doc/zerotier-notices/` in the container image).
  - Build configuration: Compiled from source with `ZT_SSO_SUPPORTED=0` (standard C++ ZeroTier One agent, `zerotier-cli`, and `zerotier-idtool`, without optional Rust OIDC SSO or nonfree controller modules).

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `iproute2`, `iptables`, `libssl3t64`, `libstdc++6`, `tini`, `tzdata`, and glibc runtime): Various open-source licenses (MIT, Apache-2.0, BSD, ISC, GPL, LGPL); full package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
