#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
DESTDIR="${1:?Usage: build.sh /path/to/airootfs}"

if [[ ! -d "$DESTDIR" ]]; then
  echo "Target airootfs directory does not exist: $DESTDIR" >&2
  exit 1
fi

# Build-only dependencies stay in the cloud builder, not in the installed ISO.
pacman -S --needed --noconfirm \
  gcc make binutils pkgconf cmake extra-cmake-modules qt6-base qt6-declarative qt6-tools \
  kcmutils kirigami

BUILD_DIR="$(mktemp -d)"
trap 'rm -rf "$BUILD_DIR"' EXIT

cmake -S "$ROOT_DIR/learning-center" -B "$BUILD_DIR" \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=/usr
cmake --build "$BUILD_DIR" --parallel "$(nproc)"
DESTDIR="$DESTDIR" cmake --install "$BUILD_DIR"

plugin="$DESTDIR/usr/lib/qt6/plugins/plasma/kcms/systemsettings/kcm_kwos_learningcenter.so"
metadata="$DESTDIR/usr/share/applications/kcm_kwos_learningcenter.desktop"
if [[ ! -s "$plugin" || ! -s "$metadata" ]]; then
  echo "Learning Center KCM installation is incomplete." >&2
  exit 1
fi

echo "KW OS Learning Center installed into live image:"
printf '  %s\n  %s\n' "$plugin" "$metadata"
