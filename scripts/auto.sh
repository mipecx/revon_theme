#!/usr/bin/env bash
# Revon auto — entry point called by dark-notify on macOS appearance changes.
# Installed via scripts/install-launchd.sh.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
exec "$REPO/scripts/switch.sh"
