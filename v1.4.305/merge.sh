#!/bin/sh
# Merge the parts into installers and check each SHA-256.
# Usage: ./merge.sh                      (all installers)
#        ./merge.sh orca-macos-arm64.dmg (one installer)
set -e
cd "$(dirname "$0")"
files="$*"
[ -n "$files" ] || files=$(awk '{print $2}' SHA256SUMS)
for f in $files; do
  cat "$f".part* > "$f"
  grep "  $f\$" SHA256SUMS | shasum -a 256 -c -
done
