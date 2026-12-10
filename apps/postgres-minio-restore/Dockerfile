FROM docker.io/library/alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc

ARG TARGETPLATFORM
ARG VERSION
ARG CHANNEL

# renovate: datasource=github-releases depName=peak/s5cmd
ARG S5CMD_VERSION="v2.3.0"

#hadolint ignore=DL3018
RUN apk add --no-cache bash ca-certificates curl postgresql18-client~"${VERSION}"

RUN addgroup -g 568 kah && \
    adduser -u 568 -D -G kah kah

RUN set -eux; \
    case "${TARGETPLATFORM}" in \
        linux/arm64) S5CMD_ARCH=Linux-arm64 ;; \
        *) S5CMD_ARCH=Linux-64bit ;; \
    esac; \
    curl -fL "https://github.com/peak/s5cmd/releases/download/${S5CMD_VERSION}/s5cmd_${S5CMD_VERSION#v}_${S5CMD_ARCH}.tar.gz" -o /tmp/s5cmd.tar.gz; \
    tar -xzf /tmp/s5cmd.tar.gz -C /tmp s5cmd; \
    mv /tmp/s5cmd /usr/local/bin/s5cmd; \
    chmod +x /usr/local/bin/s5cmd; \
    rm -f /tmp/s5cmd.tar.gz; \
    s5cmd version

USER kah

COPY ./apps/postgres-minio-restore/entrypoint.sh /entrypoint.sh

CMD ["/entrypoint.sh"]

LABEL org.opencontainers.image.source="https://github.com/postgres/postgres"
