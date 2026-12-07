#!/bin/bash
set -euo pipefail

MODE="${1:-lite}"
SOURCE="${2:?Provide the extracted HP package Payload path}"

REPO="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="$(mktemp -d)"
trap 'rm -rf "$BUILD"' EXIT

HP="$SOURCE/Library/Printers/hp"
ROOT="$BUILD/root"
DEST="$ROOT/Library/Printers/hp"
PPDS="$ROOT/Library/Printers/PPDs/Contents/Resources"

mkdir -p "$DEST" "$PPDS" "$REPO/releases"

case "$MODE" in
    full)
        ditto "$HP" "$DEST"
        VERSION="1.0"
        EDITION="Full"
        ID="local.hp.m1136.custom"
        ;;

    lite)
        mkdir -p "$DEST/laserjet" "$DEST/Icons"

        ditto "$HP/laserjet/M1130_1210series" \
        "$DEST/laserjet/M1130_1210series"

        cp "$HP/Icons/hp1130.icns" \
        "$DEST/Icons/"

        VERSION="2.0"
        EDITION="Lite"
        ID="local.hp.m1136.lite"
        ;;

    *)
        echo "Usage: $0 full|lite PAYLOAD_PATH"
        exit 1
        ;;
esac

ORIGINAL="$SOURCE/Library/Printers/PPDs/Contents/Resources/hp1130.ppd.gz"

gunzip -c "$ORIGINAL" > "$BUILD/original.ppd"

python3 "$REPO/scripts/patch_ppd.py" \
"$BUILD/original.ppd" \
"$PPDS/HP_M1136_Custom.ppd"

chmod -R go-w "$ROOT"

OUTPUT="$REPO/releases/HP_M1136_v${VERSION}_${EDITION}.pkg"

pkgbuild \
--root "$ROOT" \
--scripts "$REPO/scripts" \
--ownership recommended \
--identifier "$ID" \
--version "$VERSION" \
--install-location / \
"$OUTPUT"

ls -lh "$OUTPUT"
