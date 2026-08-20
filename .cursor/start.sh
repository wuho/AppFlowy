#!/usr/bin/env bash
# Per-boot runtime initialisation for the AppFlowy dev environment.
# AppFlowy is a desktop app (no long-running server), so this only reconciles the
# small runtime services its Linux plugins expect. It must be safe to run repeatedly.
set -euo pipefail

# connectivity_plus / device_info query the system D-Bus. Missing D-Bus is non-fatal
# but produces noisy runtime errors, so start it when available.
if command -v service >/dev/null 2>&1; then
  sudo service dbus start >/dev/null 2>&1 || true
fi

# Ensure XDG user directories exist so path_provider can resolve the documents dir.
if command -v xdg-user-dirs-update >/dev/null 2>&1; then
  xdg-user-dirs-update >/dev/null 2>&1 || true
fi
mkdir -p "$HOME/Documents"

exit 0
