#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${PREFIX:-}" || ! -x "$(command -v pkg 2>/dev/null || true)" ]]; then
    echo "Run this script from Termux on Android." >&2
    exit 1
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
UBUNTU_DIR=/opt/strata-colab-cli-termux

echo "Installing proot-distro in Termux..."
pkg install -y proot-distro

if ! proot-distro login ubuntu -- true >/dev/null 2>&1; then
    echo "Installing Ubuntu..."
    proot-distro install ubuntu
fi

echo "Setting up Colab CLI inside Ubuntu..."
proot-distro login --bind "$ROOT:$UBUNTU_DIR" ubuntu -- \
    bash -lc 'cd /opt/strata-colab-cli-termux && bash ./setup-wsl.sh'

cat <<EOF

Setup complete. Enter Ubuntu with:
  bash "$ROOT/termux-ubuntu.sh"

Then authenticate Colab once with:
  colab usage
EOF
