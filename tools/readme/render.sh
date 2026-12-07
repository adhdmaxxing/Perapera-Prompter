#!/bin/sh
# Renders docs/images/banner.png and screens.png from images.html with headless Chrome.
# CHROME overrides the browser path.
set -e
cd "$(dirname "$0")/../.."
CHROME="${CHROME:-/c/Program Files/Google/Chrome/Application/chrome.exe}"
ROOT="$(pwd -W 2>/dev/null || pwd)"
PROFILE="$(mktemp -d)"
command -v cygpath >/dev/null && PROFILE="$(cygpath -m "$PROFILE")"
for i in banner:620 screens:860; do
  "$CHROME" --headless=new --disable-gpu --allow-file-access-from-files --hide-scrollbars \
    --default-background-color=00000000 --user-data-dir="$PROFILE" --window-size="1600,${i#*:}" \
    --screenshot="$ROOT/docs/images/${i%:*}.png" "file:///$ROOT/tools/readme/images.html#${i%:*}"
done
