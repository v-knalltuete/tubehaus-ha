#!/bin/bash
# Starts the TubeHaus server and, in front of it, Caddy with the web app on port 8080.
# If either of them stops, the app stops, and Home Assistant's watchdog can start it again.
set -u

opt() {
  python3 -c 'import json,sys; v=json.load(open("/data/options.json")).get(sys.argv[1]); print("" if v is None else v)' "$1" 2>/dev/null || true
}

PUBLIC_URL=$(opt public_url)
TRUSTED_PROXIES=$(opt trusted_proxies)
YOUTUBE_PROXY=$(opt youtube_proxy)

# The server: reachable only inside the container, data in the app's own storage (part of HA
# backups), no Cloudflare WARP (a home connection needs no detour, so no extra capabilities).
export HT_WARP=0
export HT_PROXY="$YOUTUBE_PROXY"
export HT_BIND=127.0.0.1
export HT_PORT=3010
export HT_STATE=/data/tubehaus
export HT_DOWNLOAD_DIR=/data/tubehaus/dl
if [ -n "$PUBLIC_URL" ]; then export HT_PUBLIC_URL="$PUBLIC_URL"; fi

# Only Caddy gets TUBEHAUS_AUTH: when the server sees it, it takes itself as set up already
# and skips the first-start setup code.
unset TUBEHAUS_AUTH
export TUBEHAUS_SITE=:8080
export TUBEHAUS_SERVER=127.0.0.1:3010
export TUBEHAUS_TRUSTED_PROXIES="$TRUSTED_PROXIES"
export XDG_DATA_HOME=/data/caddy
export XDG_CONFIG_HOME=/data/caddy-config

mkdir -p "$HT_STATE" "$HT_DOWNLOAD_DIR" "$XDG_DATA_HOME" "$XDG_CONFIG_HOME"

echo "Starting TubeHaus (public address: ${PUBLIC_URL:-not set})"
echo "On the very first start, the 6-digit setup code appears further down in this log."

/entrypoint.sh &
SERVER=$!
TUBEHAUS_AUTH=auto caddy run --config /etc/caddy/Caddyfile --adapter caddyfile &
CADDY=$!

# shellcheck disable=SC2329  # called by the trap below
stop() {
  kill -TERM "$SERVER" "$CADDY" 2>/dev/null
  wait
  exit 0
}
trap stop TERM INT

wait -n "$SERVER" "$CADDY"
echo "Part of TubeHaus stopped, so the app stops too."
kill -TERM "$SERVER" "$CADDY" 2>/dev/null
wait
exit 1
