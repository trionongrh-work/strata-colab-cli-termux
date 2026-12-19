#!/usr/bin/env bash
# WSL の Ubuntu に必要なものを入れる。最初に 1 回だけ実行する。
set -euo pipefail

# shellcheck source=lib/messages.sh
source "$(dirname "$0")/lib/messages.sh"

msg sw_apt; echo
if [[ "$(id -u)" -eq 0 ]]; then
    APT=(apt-get)
else
    APT=(sudo apt-get)
fi
"${APT[@]}" update -qq
"${APT[@]}" install -y -qq openssh-client curl iproute2 python3 python3-venv

export PATH="$HOME/.local/bin:$PATH"

msg sw_uv; echo
if ! command -v uv >/dev/null 2>&1; then
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
fi
uv --version

msg sw_colab; echo
COLAB_PYTHON=/usr/bin/python3
COLAB_PYTHON_PLATFORM="$("$COLAB_PYTHON" -c 'import sysconfig; print(sysconfig.get_platform())')"
if [[ "$COLAB_PYTHON_PLATFORM" == *android* ]]; then
    echo "Ubuntu Python at $COLAB_PYTHON reports an Android platform; cannot install Colab CLI." >&2
    exit 1
fi
if command -v colab >/dev/null 2>&1; then
    uv tool upgrade --python "$COLAB_PYTHON" google-colab-cli
else
    uv tool install --python "$COLAB_PYTHON" google-colab-cli
fi

msg sw_key; echo
if [[ ! -f "$HOME/.ssh/id_ed25519" ]]; then
    mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
    ssh-keygen -t ed25519 -N "" -f "$HOME/.ssh/id_ed25519" -C "strata-colab-cli"
else
    msg sw_key_exists; echo
fi

msg sw_done
