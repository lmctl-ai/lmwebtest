#!/usr/bin/env bash
# The compiled program is run in other people's folders: their bunfig.toml and .env must not be loaded.
set -euo pipefail
bin="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT
cd "$dir"
printf 'preload = ["./preload.js"]\n' > bunfig.toml
printf 'console.log("LOADED-FROM-FOLDER");\n' > preload.js
# LMCODE_JS names the code the Playwright host loads; one that does not exist is named in the error.
printf 'LMCODE_JS=%s/from-dotenv\n' "$dir" > .env
unset LMCODE_JS
version="$(HOME="$dir" "$bin" --version 2>&1)"
host="$(HOME="$dir" timeout 60 "$bin" playwright --lmcode-schema 2>&1 || true)"
printf '%s\n%s\n' "$version" "$(printf '%s' "$host" | head -c 200)"
case "$version$host" in
  *LOADED-FROM-FOLDER*) echo "FAIL: bunfig.toml of the current folder was loaded"; exit 1 ;;
  *from-dotenv*) echo "FAIL: .env of the current folder was loaded"; exit 1 ;;
esac
echo "ok: nothing loaded from the current folder"
