# TubeHaus

Ad-free YouTube for the whole household, without a Google account: shared subscriptions,
history, playlists and resume points, in the browser or in the TubeHaus apps (Android,
Android TV, Windows, macOS, Linux).

This app packages the official TubeHaus images from
[biolend83/tubehaus](https://github.com/biolend83/tubehaus). It is not made by the
TubeHaus project; questions about TubeHaus itself belong there, questions about this
app in [this repository](https://github.com/v-knalltuete/tubehaus-ha/issues).

## First start

1. Start the app and open the **Log** tab. Wait for the line
   `TubeHaus setup code: 123456`.
2. Click **Open web UI** (or open `http://<your-home-assistant>:8796`).
3. Enter the code and choose how TubeHaus will be used:
   - **Just me** or **Family** (one account per person): the right choice as soon as
     TubeHaus should be reachable from outside your home.
   - **No sign-in**: only if TubeHaus stays inside your home network.
4. Account names use 3 to 24 characters: lowercase letters, digits and `_`.

Everything else (accounts, invites, guests, quality, name) is in TubeHaus under
**Settings → Server settings**. If others can reach the address, turn on
**invite only**, so nobody can create an account on their own.

## Connecting the apps

In the TubeHaus app go to **Settings → TubeHaus server**, enter the address
(e.g. `http://192.168.1.10:8796`) and sign in with your account.

## Configuration

| Option | Meaning |
|---|---|
| `public_url` | The address TubeHaus is reached at. Used for invite links and QR codes. Empty is fine for home use. |
| `trusted_proxies` | Only behind your own reverse proxy: the addresses it connects from (e.g. `172.30.32.0/23`). Otherwise every visitor looks like the proxy and they share one sign-in limit. |
| `youtube_proxy` | Optional `host:port` of a proxy for YouTube traffic. Normally empty. |

The web port is **8796**; change it under **Network** if it is taken.

## Using it away from home

TubeHaus streams every video through your home connection. Three ways to reach it:

- **Tailscale** (easiest, nothing open to the internet): install the Tailscale app in
  Home Assistant and on your phone, then use `http://<tailscale-ip>:8796`.
- **Your own domain with port forwarding**: a DNS-only record (no CDN proxy) pointing at
  your home address, kept current by Home Assistant's Cloudflare or another DynDNS
  integration, router port 443 forwarded to a reverse proxy with a Let's Encrypt
  certificate (e.g. the Caddy 2 app with `https_port 8443` and
  `reverse_proxy 127.0.0.1:8796`). Set `public_url` and `trusted_proxies`
  (usually `172.30.32.0/23`), use a long password and turn on invite only. The German
  guide (ANLEITUNG.md in the repository) walks through every click.
- **Not recommended: a Cloudflare Tunnel.** Cloudflare's free plans do not allow serving
  video through tunnel hostnames, and other services on the same domain could be
  affected.

## Updates

New TubeHaus server releases appear in Home Assistant as an update for this app,
usually within a day. Your library stays in the app's storage and is part of your
Home Assistant backups. Videos saved on the server (`dl` folder) are left out of
backups because they can be large.

## Storage

Everything lives in the app's own data folder: `tubehaus/` holds the library and
settings, `tubehaus/dl/` videos kept on the server.
