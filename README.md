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

## Support

Report packaging issues through this repository's Issues tab. For upstream application issues, consult the respective app's source repository.
