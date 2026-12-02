# Hilton Community App Store

An independent, general-purpose community app store for umbrelOS, maintained by Hill-TreX. New applications can be added independently without changing the store URL.

## Add the store

Open Umbrel → App Store → Community App Stores and add:

```
https://github.com/Hill-TreX/Hilton-Umbrel-App
```

## Available apps

| App | Category | Port | Upstream |
| --- | --- | --- | --- |
| AIOStreams | Media | 39170 | [Source](https://github.com/Viren070/AIOStreams) |
| Telegram Bot API | Developer | 39171 | [Source](https://github.com/tdlib/telegram-bot-api) |
| TG Bot Studio | Developer | 39172 | [Source](https://github.com/sametcn99/tg-bot-studio) |
| Qdrant | Developer | 39173 | [Source](https://github.com/qdrant/qdrant) |
| OpenShorts | Media | 39177 | [Source](https://github.com/mutonby/openshorts) |
| Camofox Browser | Developer | 39178 | [Source](https://github.com/jo-inc/camofox-browser) |
| Chatwoot | Productivity | 39179 | [Source](https://github.com/chatwoot/chatwoot) |
| OpenCut | Media | 39181 | [Source](https://github.com/OpenCut-app/opencut-classic) |
| Kdenlive | Media | 39182 | [Source](https://github.com/KDE/kdenlive) |

## Repository layout

```
README.md
CONTRIBUTING.md
.gitignore
.github/app-template/
umbrel-app-store.yml
hilton-aiostreams/
  umbrel-app.yml
  docker-compose.yml
  data/
```

## Adding more apps

Create a separate `hilton-<app-name>/` directory for each application. Include its own `umbrel-app.yml`, `docker-compose.yml`, and any required data directories or supporting files. Match the manifest ID to the directory name, use a unique host port, and keep app-specific secrets and persistent data separate. Update the app index above. The root store manifest and repository URL remain unchanged.

Use the reusable examples in `.github/app-template/` and the [contribution guide](CONTRIBUTING.md) when packaging another app.

See the [official community app store template](https://github.com/getumbrel/umbrel-community-app-store) for packaging conventions.

## App-specific notes

### AIOStreams

Uses the upstream container, Umbrel per-app secret and persistent SQLite storage. Keep on a trusted local network; use authorized media sources only. Umbrel proxy authentication is retained; external API clients may need additional configuration. Installation and playback have not yet been tested on physical Umbrel hardware.

### Telegram Bot API

Set `TELEGRAM_API_ID` and `TELEGRAM_API_HASH` in the app’s Umbrel settings. This requires umbrelOS with support for app environment settings. The app opens a setup page. The API listens on `127.0.0.1:39174` on the Umbrel host. Move an existing bot using the [upstream migration steps](https://github.com/tdlib/telegram-bot-api#moving-a-bot-to-a-local-server). A client using `getFile` in local mode must be able to read the files returned by the server.

### TG Bot Studio

Sign in with the app password shown by Umbrel and add your BotFather tokens. The first install builds the pinned upstream source on your Umbrel because the project does not publish a container image. Studio uses Telegram’s cloud Bot API by default. Mini Apps used from Telegram need a reachable HTTPS URL.

### Qdrant

Umbrel opens the dashboard at `/dashboard`. Paste the app password shown by Umbrel into the dashboard when it asks for an API key. Host-local clients can connect directly at `127.0.0.1:39175` (HTTP) or `127.0.0.1:39176` (gRPC) with that key. The app uses the [upstream brandmark](https://qdrant.tech/brand-resources/) and [dashboard screenshot](https://qdrant.tech/documentation/web-ui/).

### OpenShorts

Open the app and add your Gemini API key in OpenShorts Settings to select highlights. Start with a short source video on an 8 GB Umbrel. The pinned OpenShorts v8 community image runs on x86-64, downloads about 5.7 GB before extraction, and processes one job at a time with CPU transcription. The first transcription downloads a Whisper model. Uploads, generated clips, and the model cache use Umbrel app storage. OpenShorts expires jobs after 24 hours by default, so download any clips you want to keep.

### Camofox Browser

Opening the app shows its health status. For an automation client on your local network, use `http://umbrel.local:39178` with your Umbrel hostname and send the app password as `Authorization: Bearer <app password>`. Treat the password as a secret. The API handles authentication directly, and browser profiles persist in Umbrel app storage. The package skips the optional uBlock Origin download on first launch.

To enable the visual browser, open **Camofox Browser → Settings → Advanced → Environment variables**. Set `VNC_PASSWORD` to a separate random eight-character password, select `on` for `ENABLE_VNC`, and click **Apply and restart**. From your computer, run `ssh -N -L 6080:127.0.0.1:39180 umbrel@umbrel.local`, then open `http://localhost:6080/vnc.html` and enter the viewer password. Set `ENABLE_VNC` to `off` and apply again to stop the viewer.

### Chatwoot

Wait for the first startup to prepare the database, then open Chatwoot through Umbrel and complete the first-admin wizard. The local URL defaults to your Umbrel hostname on port 39179. For customer-facing widgets or webhooks, finish onboarding first, set `FRONTEND_URL` in the Umbrel app settings to a reachable HTTPS URL, and turn off **Require Umbrel login** for Chatwoot so customers and integrations can reach it. Chatwoot authenticates staff through its own login. Configure SMTP if you want email invitations or password resets.

### OpenCut

OpenCut uses the archived Classic editor while upstream develops the rewrite. The first install builds a pinned copy of the Classic web editor on your Umbrel. Open it over HTTPS so browser storage and media APIs work. The editor opens on Projects. Use the same browser profile and URL to access previous projects. Umbrel stores the app database, while projects and imported media stay in your browser.

### Kdenlive

Open Kdenlive over HTTPS from Umbrel. Sign in with username `kdenlive` and the app password shown by Umbrel. Upload footage through the session's **Files** panel or drag it into the session. Save projects and exports in **Desktop** so you can download them from the Files panel. The editor renders on Umbrel. This package uses the [LinuxServer image](https://docs.linuxserver.io/images/docker-kdenlive/).

## Support

Report packaging issues through this repository's Issues tab. For upstream application issues, consult the respective app's source repository.
