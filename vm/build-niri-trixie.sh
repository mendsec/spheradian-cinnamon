#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="${ROOT_DIR}/dist/niri-trixie"
PATCH_DIR="${ROOT_DIR}/patches/niri"
NIRI_TAG="${NIRI_TAG:-v26.04}"

mkdir -p "${OUT_DIR}"

echo "Building Spheradian-patched niri (${NIRI_TAG}) inside Podman debian:trixie container..."
podman run --rm \
  -v "${OUT_DIR}:/out:Z" \
  -v "${PATCH_DIR}:/patches:ro,Z" \
  debian:trixie \
  bash -euo pipefail -c "
    apt-get update
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      ca-certificates curl git pkg-config clang \
      libudev-dev libgbm-dev libxkbcommon-dev libegl1-mesa-dev \
      libwayland-dev libinput-dev libdbus-1-dev libsystemd-dev \
      libseat-dev libpipewire-0.3-dev libpango1.0-dev libcairo2-dev \
      libdisplay-info-dev
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal
    export PATH=\"/root/.cargo/bin:\$PATH\"
    git clone --depth 1 --branch '${NIRI_TAG}' https://github.com/niri-wm/niri.git /tmp/niri
    cd /tmp/niri
    for p in /patches/*.patch; do
      [ -e \"\$p\" ] && git apply \"\$p\"
    done
    cargo build --release --locked
    cp target/release/niri /out/niri
    cp resources/niri.desktop /out/niri.desktop
    cp resources/niri-session /out/niri-session
    cp resources/niri-portals.conf /out/niri-portals.conf || true
    strip /out/niri || true
  "

echo "Built niri artifacts in ${OUT_DIR}:"
ls -lh "${OUT_DIR}"
