# TubeHaus for Home Assistant (unofficial)

[![Open the TubeHaus app in your Home Assistant][app-badge]][app-link]
[![Add this repository to your Home Assistant][repo-badge]][repo-link]

A Home Assistant app for [TubeHaus](https://github.com/biolend83/tubehaus): ad-free YouTube
for the whole household, self-hosted, without a Google account. Subscriptions, history and
playlists are shared by every device, in the browser or in the TubeHaus apps for Android,
Android TV, Windows, macOS and Linux.

The app runs the official TubeHaus server and web images in a single Home Assistant app.
It is **not** made by the TubeHaus project. Problems with this app: open an issue
[here](https://github.com/v-knalltuete/tubehaus-ha/issues). Problems with TubeHaus itself:
[upstream](https://github.com/biolend83/tubehaus/issues).

## Install

1. Click **Open app** above. Home Assistant adds this repository and opens the TubeHaus app.
   Or add `https://github.com/v-knalltuete/tubehaus-ha` yourself under
   **Settings → Apps → App store → ⋮ → Repositories**.
2. Click **Install**, then **Start**, and follow the **Documentation** tab.

Supported: Home Assistant OS or Supervised on `amd64` and `aarch64` (e.g. Raspberry Pi 4/5).
The first install builds the app from the TubeHaus images and takes a few minutes.

## Updates

A daily GitHub Action watches the TubeHaus server releases. As soon as a new release and
its images are published, the app version here is raised and Home Assistant offers the
update. With **Auto update** turned on in the app, it installs by itself.

## Deutsch

Inoffizielle Home-Assistant-App für TubeHaus, werbefreies YouTube für den ganzen Haushalt.

1. Oben auf **„Open app“** klicken. Home Assistant fügt das Repository hinzu und öffnet
   die TubeHaus-App. Alternativ unter **Einstellungen → Apps → App Store → ⋮ → Repositorys**
   die Adresse `https://github.com/v-knalltuete/tubehaus-ha` eintragen.
2. **Installieren**, dann **Starten**. Die ausführliche deutsche Anleitung, auch für den
   Zugriff von unterwegs, steht in [ANLEITUNG.md](ANLEITUNG.md).

Updates kommen automatisch, wenn in der App **Automatische Updates** eingeschaltet ist.

## License

AGPL-3.0, like TubeHaus itself. The icon is the TubeHaus project's own.

[app-badge]: https://my.home-assistant.io/badges/supervisor_addon.svg
[app-link]: https://my.home-assistant.io/redirect/supervisor_addon/?addon=b0dd5cbb_tubehaus&repository_url=https%3A%2F%2Fgithub.com%2Fv-knalltuete%2Ftubehaus-ha
[repo-badge]: https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg
[repo-link]: https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fv-knalltuete%2Ftubehaus-ha
