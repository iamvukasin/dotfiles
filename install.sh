#!/usr/bin/env zsh

source "${0:A:h}/.path"
if ! command -v brew >/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || return 1
    source "${0:A:h}/.path"
    command -v brew >/dev/null || return 1
fi

# Bun
curl -fsSL https://bun.sh/install | bash

# pnpm
curl -fsSL https://get.pnpm.io/install.sh | sh -

# Rustup
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Foundry
curl -L https://foundry.paradigm.xyz | bash

# uv
curl -LsSf https://astral.sh/uv/install.sh | sh

# Claude Code
curl -fsSL https://claude.ai/install.sh | bash
