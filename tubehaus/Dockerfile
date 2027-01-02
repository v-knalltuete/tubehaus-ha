# TubeHaus as one Home Assistant app: the TubeHaus server and its web front (Caddy) in one
# container, both taken from the project's own prebuilt images. TUBEHAUS_VERSION is the server
# release they come from; the update workflow keeps it in step with config.yaml.
ARG TUBEHAUS_VERSION=3.1.2

FROM ghcr.io/biolend83/tubehaus-web:${TUBEHAUS_VERSION} AS web

FROM ghcr.io/biolend83/tubehaus:${TUBEHAUS_VERSION}

COPY --from=web /usr/bin/caddy /usr/bin/caddy
COPY --from=web /srv/web /srv/web
COPY --from=web /etc/caddy/Caddyfile /etc/caddy/Caddyfile
COPY run.sh /run.sh
RUN chmod +x /run.sh

# healthy when the web front answers and the server behind it reports ok
HEALTHCHECK --interval=30s --timeout=5s --start-period=90s --retries=3 \
  CMD curl -fs http://127.0.0.1:8080/api/p/health | grep -q '"ok": *true' || exit 1

LABEL \
  org.opencontainers.image.source="https://github.com/v-knalltuete/tubehaus-ha" \
  org.opencontainers.image.licenses="AGPL-3.0"

ENTRYPOINT ["/run.sh"]
