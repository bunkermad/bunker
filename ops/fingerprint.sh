#!/usr/bin/env bash
# Shows the fingerprint of the code you are rolling out: one hash per file and one hash for the whole.
# Put it in the release notes (for example on GitHub), so anyone can check that a server runs the same code.
set -euo pipefail
cd "$(dirname "$0")/.."
FILES="$(ls server.py public/app.js public/style.css public/theme.js public/sw.js public/changes.json)"
shasum -a 256 $FILES
echo
echo "Whole: $(shasum -a 256 $FILES | shasum -a 256 | cut -d' ' -f1)"
