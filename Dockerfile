# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG ZEROTIER_VERSION=1.16.2
ARG ZEROTIER_COMMIT=fc5c3ec22090b5b2a0f274e863651fe9ca489bf4
ARG ZEROTIER_TARBALL_SHA256=5f48e6a9492cc2a31f28f9f15e7fad5e1b4a82e95fe451464ff2b32d6bed9fa4

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/zerotier-docker"

# ---- Stage 1: compile ZeroTier One from verified upstream source -----------
FROM ${DEBIAN_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive
ARG ZEROTIER_VERSION
ARG ZEROTIER_COMMIT
ARG ZEROTIER_TARBALL_SHA256

WORKDIR /src

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl; \
    rm -rf /var/lib/apt/lists/*; \
    if [ -n "${ZEROTIER_COMMIT}" ]; then \
        TAR_URL="https://github.com/zerotier/ZeroTierOne/archive/${ZEROTIER_COMMIT}.tar.gz"; \
    else \
        TAR_URL="https://github.com/zerotier/ZeroTierOne/archive/refs/tags/${ZEROTIER_VERSION}.tar.gz"; \
    fi; \
    curl --retry 4 --retry-delay 5 --retry-all-errors --connect-timeout 15 --max-time 180 \
        -fsSL "${TAR_URL}" -o /tmp/zerotier.tar.gz; \
    if [ -n "${ZEROTIER_TARBALL_SHA256}" ]; then \
        printf '%s  %s\n' "${ZEROTIER_TARBALL_SHA256}" /tmp/zerotier.tar.gz | sha256sum -c -; \
    fi; \
    tar --strip-components=1 -xzf /tmp/zerotier.tar.gz -C /src; \
    rm -f /tmp/zerotier.tar.gz; \
    make -j"$(nproc)" \
        ZT_SSO_SUPPORTED=0 \
        CFLAGS="-O3 -fstack-protector-strong" \
        CXXFLAGS="-O3 -fstack-protector-strong" \
        one; \
    BUILT_VER="$(./zerotier-one -v | tr -d '\r\n')"; \
    test "${BUILT_VER}" = "${ZEROTIER_VERSION}"; \
    strip --strip-unneeded ./zerotier-one; \
    install -d /out/usr/sbin /out/notices; \
    install -m 0755 ./zerotier-one /out/usr/sbin/zerotier-one; \
    install -m 0644 ./LICENSE.txt /out/notices/LICENSE.txt; \
    if [ -f ./LICENSE-MPL.txt ]; then \
        install -m 0644 ./LICENSE-MPL.txt /out/notices/LICENSE-MPL.txt; \
    fi; \
    if [ -f ./nonfree/LICENSE.md ]; then \
        install -m 0644 ./nonfree/LICENSE.md /out/notices/NONFREE-LICENSE.md; \
    fi

# ---- Stage 2: lean hardened Debian 13 runtime ------------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        iproute2 \
        iptables \
        libssl3t64 \
        libstdc++6 \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /var/cache/apt/archives/*; \
    install -d -m 0700 /var/lib/zerotier-one /var/lib/zerotier-one/networks.d

COPY --from=builder /out/usr/sbin/zerotier-one /usr/sbin/zerotier-one
COPY --from=builder /out/notices/ /usr/share/doc/zerotier-notices/
COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/zerotier-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/zerotier-healthcheck

RUN set -eux; \
    ln -sf zerotier-one /usr/sbin/zerotier-cli; \
    ln -sf zerotier-one /usr/sbin/zerotier-idtool; \
    /usr/sbin/zerotier-one -v; \
    /usr/sbin/zerotier-cli -v

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch AS runtime

ARG ZEROTIER_VERSION
ARG ZEROTIER_COMMIT
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    ZEROTIER_HOME=/var/lib/zerotier-one \
    ZEROTIER_NETWORKS="" \
    ZEROTIER_PORT=""

EXPOSE 9993/udp
VOLUME ["/var/lib/zerotier-one"]

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/zerotier-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/zerotier-entrypoint"]

LABEL org.opencontainers.image.title="ZeroTier One (Debian 13)" \
      org.opencontainers.image.description="Hardened, source-built multi-arch ZeroTier One virtual Ethernet VPN image on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/zerotier" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${ZEROTIER_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.zerotier.upstream_version="${ZEROTIER_VERSION}" \
      io.github.dgcosenza.zerotier.upstream_commit="${ZEROTIER_COMMIT}"
