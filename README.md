# orca-mac-arm

Mirror of the macOS arm64 (Apple Silicon) installer of
[Orca](https://github.com/stablyai/orca) by stablyai.
Orca runs a fleet of coding agents (Claude Code, Codex, Grok, Agy) with your own subscriptions.

All copyrights belong to the Orca authors. This repository only mirrors the official release file.

## Way 1: git pull

GitHub refuses files larger than 100 MB in a repository.
So the installer is stored as parts of 45 MB each.

```sh
git clone https://github.com/aston668334/orca-mac-arm.git   # or: git pull
cd orca-mac-arm/v1.4.294
./merge.sh
open orca-macos-arm64.dmg
```

`merge.sh` joins the parts and checks the SHA-256 against the official value.

## Way 2: docker pull

The image `ghcr.io/aston668334/orca-mac-arm` holds only the `.dmg` file. It needs no login.

```sh
docker pull ghcr.io/aston668334/orca-mac-arm:v1.4.294
id=$(docker create ghcr.io/aston668334/orca-mac-arm:v1.4.294 x)
docker cp "$id":/orca-macos-arm64.dmg .
docker rm "$id"
shasum -a 256 orca-macos-arm64.dmg
```

To build a new version, run the **Build installer image** workflow with the new tag.

## Way 3: Release

Download `orca-macos-arm64.dmg` from the Releases page.

## Versions

| Version | Folder | SHA-256 |
|---|---|---|
| v1.4.294 | `v1.4.294/` | `84e5ed855b6e0e4526aeb115d54fcc136bea31360a96c98e5f3c94847d267833` |
