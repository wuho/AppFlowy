#!/usr/bin/env bash
# Idempotent bootstrap for the AppFlowy (Flutter + Rust) development environment.
# The heavy, stable toolchains (Flutter SDK, Rust toolchains, cargo-make, duckscript,
# diesel_cli, system libraries) are provided by the base image. This script prepares
# the checked-out source: it installs the Rust target and Dart protobuf plugin, then
# builds the Rust FFI SDK, generates bindings, and builds the Flutter Linux desktop app.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

export PATH="$HOME/flutter-sdk/flutter/bin:$HOME/flutter-sdk/flutter/bin/cache/dart-sdk/bin:$HOME/.pub-cache/bin:${CARGO_HOME:-$HOME/.cargo}/bin:$PATH"

# Flutter refuses to run inside a git repo it does not "own".
git config --global --add safe.directory "$HOME/flutter-sdk/flutter" || true

# GitHub no longer serves the unencrypted git:// protocol, but the pinned
# `window_size` pub dependency still references a git:// URL. Rewrite it to https.
git config --global url."https://github.com/".insteadOf "git://github.com/"

cd "$REPO_ROOT/frontend"

# Installs: rustup target, diesel_cli (sqlite), and the Dart protoc plugin. Idempotent.
cargo make flowy_dev

# Builds the Rust dart-ffi SDK, runs protobuf/dart_event/build_runner code generation,
# and produces the Flutter Linux debug bundle under app_flowy/build/linux and
# app_flowy/product/.
cargo make --profile development-linux-x86 appflowy-dev

echo "AppFlowy environment ready. Run the desktop app with: bash .cursor/run-app.sh"
