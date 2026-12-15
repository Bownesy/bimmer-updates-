#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DASH_DIR="${DASH_DIR:-/home/bones/BimmerDash}"
OS_DIR="${OS_DIR:-/home/bones/BimmerOS}"

NOTES_DASH="v2.0.0: Built-in Tuner Datalogger (high-rate CSV with Boost/Rail Act & Target, AirMass Act/Exp, Charge IAT & EGS Oil), SAE J1349 Road Dyno & Vector PDF Sheet generator, xHP WOT Shift-Point Advisor, tap-to-plot saved CSV replay, stationary Demo Dyno, and :8765 Local Wi-Fi File Share."
NOTES_OS="v0.3.3: Reliable Now Playing Track ID across Phone BT, ZLink Android Auto & head-unit apps (fixes HiFi/LoFi pill overwrite, goc_serial resume race, stale MediaSession hijack & ZLink album-art bleed)."
DO_PUSH=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --notes-dash) NOTES_DASH="$2"; shift 2 ;;
    --notes-os)   NOTES_OS="$2"; shift 2 ;;
    --push)       DO_PUSH=1; shift ;;
    *) echo "Unknown arg: $1" >&2; exit 1 ;;
  esac
done

mkdir -p "$REPO_DIR/apks" "$REPO_DIR/docs/screenshots"

# Sync latest showcase screenshots from both projects
cp -f "$DASH_DIR/docs/screenshots/"*.png "$REPO_DIR/docs/screenshots/" 2>/dev/null || true
cp -f "$OS_DIR/docs/screenshots/"*.png "$REPO_DIR/docs/screenshots/" 2>/dev/null || true

DASH_VER="$(sed -n 's/.*android:versionName="\([^"]*\)".*/\1/p' "$DASH_DIR/AndroidManifest.xml" | head -n 1)"
DASH_CODE="$(sed -n 's/.*android:versionCode="\([^"]*\)".*/\1/p' "$DASH_DIR/AndroidManifest.xml" | head -n 1)"
DASH_SRC="$DASH_DIR/dist/BimmerDash-v${DASH_VER}.apk"
[ -f "$DASH_SRC" ] || DASH_SRC="$DASH_DIR/dist/BimmerDash.apk"

OS_VER="$(sed -n 's/.*android:versionName="\([^"]*\)".*/\1/p' "$OS_DIR/app/AndroidManifest.xml" | head -n 1)"
OS_CODE="$(sed -n 's/.*android:versionCode="\([^"]*\)".*/\1/p' "$OS_DIR/app/AndroidManifest.xml" | head -n 1)"
OS_SRC="$OS_DIR/dist/BimmerOS-v${OS_VER}.apk"

if [ ! -f "$DASH_SRC" ]; then echo "Missing BimmerDash APK: $DASH_SRC" >&2; exit 1; fi
if [ ! -f "$OS_SRC" ]; then echo "Missing Bimmer-OS APK: $OS_SRC" >&2; exit 1; fi

DASH_FILE="BimmerDash-v${DASH_VER}.apk"
OS_FILE="BimmerOS-v${OS_VER}.apk"

# Keep only the latest signed APKs in apks/ so the CDN repo stays tiny & fast
rm -f "$REPO_DIR/apks/"*.apk
cp "$DASH_SRC" "$REPO_DIR/apks/$DASH_FILE"
cp "$OS_SRC" "$REPO_DIR/apks/$OS_FILE"

DASH_SHA="$(sha256sum "$REPO_DIR/apks/$DASH_FILE" | awk '{print $1}')"
DASH_SIZE="$(stat -c%s "$REPO_DIR/apks/$DASH_FILE")"
OS_SHA="$(sha256sum "$REPO_DIR/apks/$OS_FILE" | awk '{print $1}')"
OS_SIZE="$(stat -c%s "$REPO_DIR/apks/$OS_FILE")"
NOW_UTC="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

BASE_URL="https://raw.githubusercontent.com/Bownesy/bimmer-updates-/main/apks"

python3 - "$REPO_DIR/manifest.json" \
  "$NOW_UTC" \
  "$DASH_VER" "$DASH_CODE" "$BASE_URL/$DASH_FILE" "$DASH_SHA" "$DASH_SIZE" "$NOTES_DASH" \
  "$OS_VER" "$OS_CODE" "$BASE_URL/$OS_FILE" "$OS_SHA" "$OS_SIZE" "$NOTES_OS" <<'PY'
import json, sys
out_path, now_utc, d_ver, d_code, d_url, d_sha, d_sz, d_notes, o_ver, o_code, o_url, o_sha, o_sz, o_notes = sys.argv[1:]
data = {
    "schema": 1,
    "updatedAt": now_utc,
    "apps": {
        "bimmerdash": {
            "packageName": "com.bimmerdash.app",
            "versionName": d_ver,
            "versionCode": int(d_code),
            "apkUrl": d_url,
            "sha256": d_sha,
            "sizeBytes": int(d_sz),
            "notes": d_notes,
        },
        "bimmeros": {
            "packageName": "com.bimmeros.launcher",
            "versionName": o_ver,
            "versionCode": int(o_code),
            "apkUrl": o_url,
            "sha256": o_sha,
            "sizeBytes": int(o_sz),
            "notes": o_notes,
        },
    },
}
with open(out_path, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
print("Wrote", out_path)
PY

if [ "$DO_PUSH" -eq 1 ]; then
  cd "$REPO_DIR"
  git add README.md publish-update.sh manifest.json apks/ docs/
  git commit -m "Release BimmerDash v${DASH_VER} & Bimmer-OS v${OS_VER}" || true
  git push -u origin main
fi
