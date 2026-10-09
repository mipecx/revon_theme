#!/usr/bin/env bash
# Revon switch — activate a variant and reload the apps that watch their config.
#
# Usage: switch.sh [dark|light]
#   (default: current macOS appearance)
#
# Calls bootstrap.sh to repoint symlinks, then reloads running apps whose
# reload id appears in links.tsv.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$REPO/links.tsv"

VARIANT="${1:-}"
if [ -z "$VARIANT" ]; then
  if [ "$(defaults read -g AppleInterfaceStyle 2>/dev/null || true)" = "Dark" ]; then
    VARIANT=dark
  else
    VARIANT=light
  fi
fi

case "$VARIANT" in
  dark|light) ;;
  *) echo "switch: usage: switch.sh [dark|light]" >&2; exit 1 ;;
esac

reload_app() {
  case "$1" in
    ghostty)
      # Ghostty watches ~/.config/ghostty/config and reloads on change.
      touch "$HOME/.config/ghostty/config" 2>/dev/null || true
      ;;
    tmux)
      if command -v tmux >/dev/null 2>&1 && tmux ls >/dev/null 2>&1; then
        tmux source-file "$HOME/.config/tmux/.tmux.conf" >/dev/null 2>&1 || true
      fi
      ;;
    nvim)
      # Theme files are read at startup; running instances refresh on next reload.
      ;;
    *)
      ;;
  esac
}

"$REPO/bootstrap.sh" "$VARIANT"

if [ -f "$MANIFEST" ]; then
  while read -r app; do
    [ -n "$app" ] && reload_app "$app"
  done < <(awk -F'\t' '!/^#/ && NF>=4 && $4!="" {print $4}' "$MANIFEST" | sort -u)
fi

echo "Revon: active = $VARIANT"
