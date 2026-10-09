#!/usr/bin/env bash
# Install (or replace) the launchd agent that auto-switches Revon with macOS
# light/dark appearance. Uses dark-notify to watch for changes.
#
# Usage: install-launchd.sh          install/replace
#        install-launchd.sh --uninstall
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LABEL="com.mipecx.revon-auto"
PLIST="$HOME/Library/LaunchAgents/$LABEL.plist"

unload() { launchctl unload "$PLIST" 2>/dev/null || true; }

if [ "${1:-}" = "--uninstall" ]; then
  unload
  rm -f "$PLIST"
  echo "uninstalled $LABEL"
  exit 0
fi

BIN="$(command -v dark-notify || true)"
[ -n "$BIN" ] || { echo "dark-notify not found (brew install dark-notify)" >&2; exit 1; }

mkdir -p "$(dirname "$PLIST")"
cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>$LABEL</string>
  <key>ProgramArguments</key>
  <array>
    <string>$BIN</string>
    <string>-c</string>
    <string>$REPO/scripts/auto.sh</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
  <key>KeepAlive</key>
  <true/>
  <key>StandardOutPath</key>
  <string>/tmp/revon-auto.log</string>
  <key>StandardErrorPath</key>
  <string>/tmp/revon-auto.err</string>
</dict>
</plist>
EOF

unload
launchctl load "$PLIST"
echo "installed $LABEL -> $REPO/scripts/auto.sh"
