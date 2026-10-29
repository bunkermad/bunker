#!/usr/bin/env bash
# Fetches the files a running bunker serves and compares them with this folder.
#   ./ops/verify-live.sh https://your-address
# "yes" means: the server serves you the same files right now. An honest server does that for everyone; a server that means
# harm can give you and others different files. So let more people run this once in a while.
set -euo pipefail
URL="${1:?Give the address: ./ops/verify-live.sh https://your-address}"
cd "$(dirname "$0")/.."
ok=1
for f in app.js style.css theme.js sw.js changes.json; do
  if [ "$(curl -fsS "$URL/$f" | shasum -a 256 | cut -d' ' -f1)" = "$(shasum -a 256 "public/$f" | cut -d' ' -f1)" ]; then echo "yes   $f"; else echo "NO    $f"; ok=0; fi
done
[ "$ok" = 1 ] && echo "Everything matches this folder." || { echo "Difference found."; exit 1; }
