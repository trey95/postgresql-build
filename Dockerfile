ARG PG_VERSION=18
FROM postgres:${PG_VERSION}-trixie

ARG TARGETARCH
ARG VCHORD_VERSION=1.5.0

# PG_MAJOR ist im offiziellen postgres-Image bereits als ENV gesetzt
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl "postgresql-${PG_MAJOR}-pgvector"; \
    cd /tmp; \
    deb="postgresql-${PG_MAJOR}-vchord_${VCHORD_VERSION}-1_${TARGETARCH}.deb"; \
    url="https://github.com/pgsty/vchord/releases/download/${VCHORD_VERSION}"; \
    curl -fsSLO "${url}/${deb}"; \
    curl -fsSLO "${url}/${deb}.sha256"; \
    sha256sum -c "${deb}.sha256"; \
    apt-get install -y "./${deb}"; \
    rm -rf /tmp/*.deb* /var/lib/apt/lists/*

CMD ["postgres", "-c", "shared_preload_libraries=vchord"]
