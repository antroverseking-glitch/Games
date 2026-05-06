#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACKS_DIR="$ROOT_DIR/packs"
DIST_DIR="$ROOT_DIR/dist"

BP_DIR="$PACKS_DIR/OneDaySurfaceRuins_BP"
RP_DIR="$PACKS_DIR/OneDaySurfaceRuins_RP"

mkdir -p "$DIST_DIR"
rm -f "$DIST_DIR"/*.mcpack "$DIST_DIR"/*.mcaddon

(
  cd "$BP_DIR"
  zip -qr "$DIST_DIR/OneDaySurfaceRuins_BP.mcpack" .
)

(
  cd "$RP_DIR"
  zip -qr "$DIST_DIR/OneDaySurfaceRuins_RP.mcpack" .
)

TMP_DIR="$(mktemp -d)"
cp "$DIST_DIR/OneDaySurfaceRuins_BP.mcpack" "$TMP_DIR/"
cp "$DIST_DIR/OneDaySurfaceRuins_RP.mcpack" "$TMP_DIR/"
(
  cd "$TMP_DIR"
  zip -qr "$DIST_DIR/OneDaySurfaceRuins.mcaddon" ./*.mcpack
)
rm -rf "$TMP_DIR"

echo "Built files in: $DIST_DIR"
ls -1 "$DIST_DIR"/*.mcpack "$DIST_DIR"/*.mcaddon
