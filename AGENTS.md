# Repository Guidelines

Maintained by **Daniel G. Cosenza from FNX Labs**.

## Scope & Architecture
- Hardened, source-built OCI container image (`dgcosenza/zerotier`) published with identical signed digests (`linux/amd64`, `linux/arm64`) to Docker Hub, GHCR, and GitLab Container Registry.
- Multi-stage Debian 13 (`trixie-slim`) build compiles `zerotier/ZeroTierOne` from verified source tarballs (`ZT_SSO_SUPPORTED=0`, `-fstack-protector-strong`, stripped binary) and flattens the minimal runtime rootfs into `FROM scratch` for zero layer waste.
- Runtime requires `root` with `CAP_NET_ADMIN` and `/dev/net/tun` to create and manage virtual Ethernet TAP interfaces and routes; drop all other capabilities (`--cap-drop ALL --cap-add NET_ADMIN`) and never require `--privileged`.

## Non-Negotiable Security & Supply-Chain Rules
- **Zero fixable CVEs:** Both Trivy and Grype (on SPDX SBOM) must report `0` fixable findings of any severity before release. Never weaken or bypass security gates.
- **Image efficiency:** Dive efficiency must remain `>= 95%` (keep rootfs layers lean and waste-free).
- **Cryptographic provenance:** Verify pushed GHCR rootfs layers match the scanned local image; stage by commit tag, Cosign OIDC sign, attach SPDX/CycloneDX SBOMs + SLSA Build L3 provenance, and run `cosign verify` before promoting `:latest` or version tags.
- **Pinned tooling:** Pin all GitHub Actions to full 40-char commit SHAs and verify downloaded release binaries/archives with SHA-256 checksums.
- **Least privilege:** Never weaken capability scoping (`--cap-drop ALL --cap-add NET_ADMIN`, `no-new-privileges:true`, `umask 077` for secrets) or reintroduce compilers into the runtime stage.

## Local Validation
Run before opening a PR or pushing changes:
```bash
.github/scripts/public-check.sh
hadolint --config .hadolint.yaml Dockerfile
shellcheck -S warning $(git ls-files '*.sh')
zizmor --offline .github/workflows
```

## Public Content & Attribution
- Preserve maintainer attribution (`Daniel G. Cosenza from FNX Labs`), dual MIT packaging / upstream BUSL-1.1 license badges, and the `<!-- versions:start -->` / `<!-- versions:end -->` README markers.
- Never commit secrets, personal emails, private hostnames, or deployment-specific details; `.github/scripts/public-check.sh` is mandatory and blocking.
