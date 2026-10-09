#!/usr/bin/env bash
# Revon bootstrap — symlink hand-written configs into place.
#
# Usage: bootstrap.sh [dark|light] [--dry-run]
#   dark|light   which variant to activate for mode=variant entries
#                (default: current macOS appearance)
#   --dry-run    print what would be linked, change nothing
#
# Reads links.tsv (next to this script) and creates/updates symlinks.
# Idempotent: safe to run repeatedly.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MANIFEST="$REPO/links.tsv"
DRY=0
VARIANT=""

for arg in "$@"; do
  case "$arg" in
    dark|light) VARIANT="$arg" ;;
    --dry-run)  DRY=1 ;;
    -h|--help)  sed -n '2,10p' "$0"; exit 0 ;;
    *) echo "bootstrap: unknown argument: $arg" >&2; exit 1 ;;
  esac
done

if [ -z "$VARIANT" ]; then
  if [ "$(defaults read -g AppleInterfaceStyle 2>/dev/null || true)" = "Dark" ]; then
    VARIANT=dark
  else
    VARIANT=light
  fi
fi

[ -f "$MANIFEST" ] || { echo "bootstrap: manifest not found: $MANIFEST" >&2; exit 1; }

linked=0
skipped=0

while IFS=$'\t' read -r repo_path dest mode _reload; do
  case "$repo_path" in
    ""|\#*) continue ;;
  esac
  mode="${mode:-static}"
  target="$REPO/$repo_path"
  [ "$mode" = variant ] && target="$REPO/$repo_path.$VARIANT"
  full="$HOME/$dest"

  if [ ! -e "$target" ]; then
    printf '  skip  %-40s (missing %s)\n' "$dest" "${target#"$REPO"/}"
    skipped=$((skipped + 1))
    continue
  fi

  if [ "$DRY" = 1 ]; then
    printf '  link  %-40s -> %s\n' "$dest" "${target#"$REPO"/}"
  else
    mkdir -p "$(dirname "$full")"
    ln -sfn "$target" "$full"
  fi
  linked=$((linked + 1))
done < "$MANIFEST"

echo "Revon [$VARIANT]: linked $linked, skipped $skipped"
