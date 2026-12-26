# orca-mac-arm

Mirror of the installers of [Orca](https://github.com/stablyai/orca) by stablyai.
Orca runs a fleet of coding agents (Claude Code, Codex, Grok, Agy) with your own subscriptions.

All copyrights belong to the Orca authors. This repository only mirrors official release files.

## Files

| System | File | Image tag |
|---|---|---|
| macOS arm64 (Apple Silicon) | `orca-macos-arm64.dmg` | `v1.4.318` |
| Windows x64 | `orca-windows-setup.exe` | `v1.4.318-windows` |
| Linux x64 (Ubuntu, Debian) | `orca-ide_1.4.318_amd64.deb` | `v1.4.318-linux-deb` |

The SHA-256 of each file is in `v1.4.318/SHA256SUMS`. The values come from the official release.

v1.4.318 is available as images (Way 2) and from the Release (Way 3). The newest version in git (Way 1) is v1.4.305.
The `latest`, `latest-windows` and `latest-linux-deb` tags point to v1.4.318.

Older versions stay in their own folders, for example `v1.4.294/`, and keep their image tags.

## Way 1: git pull

GitHub refuses files larger than 100 MB in a repository.
So each installer is stored as parts of 45 MB each.

```sh
git clone https://github.com/aston668334/orca-mac-arm.git   # or: git pull
cd orca-mac-arm/v1.4.305
```

**macOS:**

```sh
./merge.sh orca-macos-arm64.dmg
open orca-macos-arm64.dmg
```

**Linux:**

```sh
./merge.sh orca-ide_1.4.305_amd64.deb
sudo apt install ./orca-ide_1.4.305_amd64.deb
```

**Windows:** double-click `merge.cmd`, or run it in `cmd`.
It joins the parts into `orca-windows-setup.exe` and shows two SHA-256 values.
The two values must be the same. Then run `orca-windows-setup.exe`.

`./merge.sh` with no file name merges all installers.

## Way 2: docker pull

Each image holds only one installer file. It needs no login.
Change `TAG` and `FILE` to the values in the table above.

```sh
TAG=v1.4.318-linux-deb
FILE=orca-ide_1.4.318_amd64.deb
docker pull ghcr.io/aston668334/orca-mac-arm:$TAG
id=$(docker create ghcr.io/aston668334/orca-mac-arm:$TAG x)
docker cp "$id":/$FILE .
docker rm "$id"
```

Windows PowerShell:

```powershell
docker pull ghcr.io/aston668334/orca-mac-arm:v1.4.318-windows
$id = docker create ghcr.io/aston668334/orca-mac-arm:v1.4.318-windows x
docker cp "${id}:/orca-windows-setup.exe" .
docker rm $id
Get-FileHash orca-windows-setup.exe
```

To build a new version, run the **Build installer image** workflow with the new tag.

## Way 3: Release

Download the files from the [v1.4.318 Release](https://github.com/aston668334/orca-mac-arm/releases/tag/v1.4.318). It needs no login.
Older versions are on the [Releases page](https://github.com/aston668334/orca-mac-arm/releases).
