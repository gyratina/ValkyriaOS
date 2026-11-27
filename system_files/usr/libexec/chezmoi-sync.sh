#!/usr/bin/env bash
set -e

DOTFILES_REPO="https://github.com/gyratina/dotfiles.git"

# Assicura che la configurazione Niri + DMS di ValkyriaOS sia presente anche per utenti migrati da Bluefin
if [ ! -f "$HOME/.config/niri/config.kdl" ] && [ -d "/etc/skel/.config/niri" ]; then
  mkdir -p "$HOME/.config"
  cp -rn /etc/skel/.config/niri "$HOME/.config/niri" 2>/dev/null || true
fi

if ! command -v chezmoi >/dev/null 2>&1; then
  exit 0
fi

# Primo avvio: inizializza e applica dal repository
if [ ! -d "$HOME/.local/share/chezmoi" ]; then
  chezmoi init --apply "$DOTFILES_REPO" || true
else
  # Avvii successivi: sincronizza da GitHub
  chezmoi update --apply || true
fi
