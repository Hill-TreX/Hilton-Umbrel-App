# Adding an app to Hilton

Follow the official Umbrel community store convention: one top-level directory per app, named `hilton-<app-name>`. Do not nest apps inside an `apps/` directory.

1. Copy the examples from `.github/app-template/` into a new top-level app directory.
2. Replace all placeholders in the manifest and Compose file. The manifest ID must equal the directory name; APP_HOST must match the app ID and service name.
3. Choose an unused host port, pin a verified upstream image version or digest, and verify architecture support.
4. Include `data/` and optional `hooks/` only when required. Never commit runtime data or secrets. Use Umbrel-provided variables and per-app credentials.
5. Validate Compose and YAML, test installation, restart, upgrade and uninstall on umbrelOS, and update the README app index.

Reference: https://github.com/getumbrel/umbrel-community-app-store
