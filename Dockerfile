# Image that only carries one Orca installer file.
FROM scratch
ARG FILE=orca-macos-arm64.dmg
COPY ${FILE} /
LABEL org.opencontainers.image.source="https://github.com/aston668334/orca-mac-arm" \
      org.opencontainers.image.description="Orca (stablyai/orca) installer mirror"
