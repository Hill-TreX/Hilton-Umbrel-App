#!/bin/sh
set -eu

# noVNC listens on the container network so Docker can forward it to loopback.
# Require a separate VNC password before starting the viewer.
if [ -z "${VNC_PASSWORD:-}" ]; then
  if [ "${ENABLE_VNC:-off}" = "on" ]; then
    printf '%s\n' 'Set VNC_PASSWORD in Umbrel app settings to start noVNC.' >&2
  fi
  export ENABLE_VNC=off
fi

exec node "--max-old-space-size=${MAX_OLD_SPACE_SIZE:-128}" server.js
