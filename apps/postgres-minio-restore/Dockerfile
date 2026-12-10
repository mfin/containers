FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

ARG TARGETPLATFORM
ARG VERSION
ARG CHANNEL

# renovate: datasource=github-releases depName=minio/mc
ARG MINIO_VERSION="RELEASE.2025-08-13T08-35-41Z"

#hadolint ignore=DL3018
RUN apk add --no-cache bash ca-certificates curl postgresql18-client~"${VERSION}"

RUN addgroup -g 568 kah && \
    adduser -u 568 -D -G kah kah

RUN set -eux; \
    case "${TARGETPLATFORM}" in \
        linux/arm64) MC_ARCH=arm64 ;; \
        *) MC_ARCH=amd64 ;; \
    esac; \
    curl -fL "https://github.com/minio/mc/releases/download/${MINIO_VERSION}/mc.linux-${MC_ARCH}.${MINIO_VERSION}" -o /usr/local/bin/mc; \
    chmod +x /usr/local/bin/mc

USER kah

COPY ./apps/postgres-minio-restore/entrypoint.sh /entrypoint.sh

CMD ["/entrypoint.sh"]

LABEL org.opencontainers.image.source="https://github.com/postgres/postgres"
