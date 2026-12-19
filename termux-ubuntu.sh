#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${PREFIX:-}" || ! -x "$(command -v proot-distro 2>/dev/null || true)" ]]; then
    echo "Run this script from Termux after setup-termux.sh." >&2
    exit 1
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
proot-distro login --bind "$ROOT:/opt/strata-colab-cli-termux" ubuntu
