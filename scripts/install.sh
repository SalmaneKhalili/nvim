#!/usr/bin/env bash
# One-shot installer for this Neovim config.
#
# Installs:
#   1. c_formatter_42 (pip --user; it is not in the Mason registry)
#   2. lazy.nvim plugins
#   3. every Mason package from M.mason.pkgs (see lua/chadrc.lua)
#   4. the tree-sitter parsers used by this config
#
# Usage: ./scripts/install.sh [--dry-run]
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"

log() { printf '\n\033[1;34m==>\033[0m %s\n' "$*"; }
die() { printf '\033[1;31merror:\033[0m %s\n' "$*" >&2; exit 1; }

case "${1:-}" in
  --dry-run)
    log "Dry run: nothing will be installed"
    echo "  1. python3 -m pip install --user --upgrade c_formatter_42"
    echo "  2. nvim --headless '+Lazy! install' +qa"
    echo "  3. nvim --headless -c 'lua dofile(scripts/install.lua)' +qa"
    exit 0
    ;;
  "") ;;
  *) die "unknown option: $1 (usage: $0 [--dry-run])" ;;
esac

# nvim must load this config for the installer to see the plugin list, so the
# repo has to live at the standard config path.
[[ "$ROOT" == "$CONFIG_DIR" ]] ||
  die "run this after cloning to $CONFIG_DIR (config found at $ROOT)"

need() { command -v "$1" >/dev/null 2>&1 || die "missing dependency: $1"; }
need git
need nvim
need python3
command -v tree-sitter >/dev/null 2>&1 ||
  die "missing dependency: tree-sitter CLI (required by nvim-treesitter 'main')"
{ command -v cc || command -v gcc || command -v clang; } >/dev/null 2>&1 ||
  die "missing a C compiler (required to build tree-sitter parsers)"

# c_formatter_42 installs here; options.lua prepends it for nvim too.
export PATH="$HOME/.local/bin:$PATH"

log "Installing c_formatter_42 (pip --user)"
python3 -m pip install --user --upgrade c_formatter_42 ||
  die "pip install failed; try 'pipx install c_formatter_42'"

log "Installing lazy.nvim plugins"
nvim --headless '+Lazy! install' +qa

log "Installing Mason packages and tree-sitter parsers"
export NVIM_CONFIG_INSTALL_SCRIPT="$ROOT/scripts/install.lua"
nvim --headless -c "lua dofile(vim.env.NVIM_CONFIG_INSTALL_SCRIPT)" +qa

log "Done. Open nvim and run :checkhealth to verify."
