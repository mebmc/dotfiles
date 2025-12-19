#!/usr/bin/env bash

VERSION="1.2.3"
ARCH="$(arch)"

# Download the latest AppImage package from releases
wget -O /tmp/Ghostty-${VERSION}-${ARCH}.AppImage https://github.com/pkgforge-dev/ghostty-appimage/releases/download/v${VERSION}/Ghostty-${VERSION}-${ARCH}.AppImage

# Make the AppImage executable
chmod +x /tmp/Ghostty-${VERSION}-${ARCH}.AppImage

# Create bin folder
# [ -d "~/.local/bin" ] || mkdir ~/.local/bin/

# Without sudo, XDG base spec mandate
install /tmp/Ghostty-${VERSION}-${ARCH}.AppImage $HOME/.local/bin/ghostty
