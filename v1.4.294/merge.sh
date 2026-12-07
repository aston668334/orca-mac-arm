#!/bin/sh
# Merge the parts into the installer and check the SHA-256.
set -e
cd "$(dirname "$0")"
cat orca-macos-arm64.dmg.part* > orca-macos-arm64.dmg
shasum -a 256 -c orca-macos-arm64.dmg.sha256
