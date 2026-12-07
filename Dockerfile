# Image that only carries the Orca macOS arm64 installer.
FROM scratch
COPY orca-macos-arm64.dmg /
LABEL org.opencontainers.image.source="https://github.com/aston668334/orca-mac-arm" \
      org.opencontainers.image.description="Orca (stablyai/orca) macOS arm64 installer"
