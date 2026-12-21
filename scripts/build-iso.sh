#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE_SOURCE="/usr/share/archiso/configs/releng"
WORK_DIR="${ROOT_DIR}/.work/archiso"
OUTPUT_DIR="${ROOT_DIR}/out"
PROFILE_DIR="${ROOT_DIR}/.work/profile"

if [[ "$(uname -m)" != "x86_64" ]]; then
  echo "KW OS x86_64 images must be built on an x86_64 runner." >&2
  exit 1
fi

if [[ ! -d "$PROFILE_SOURCE" ]]; then
  echo "Archiso releng profile not found. Install the archiso package first." >&2
  exit 1
fi

rm -rf "$WORK_DIR" "$PROFILE_DIR"
mkdir -p "$WORK_DIR" "$OUTPUT_DIR"
# Remove stale images so a failed build cannot leave an old ISO looking current.
rm -f "$OUTPUT_DIR"/*.iso "$OUTPUT_DIR"/SHA256SUMS
cp -a "$PROFILE_SOURCE" "$PROFILE_DIR"

# Enable multilib in the isolated image profile so Steam and its 32-bit
# runtime dependencies can be resolved. Do not alter the build host.
if grep -qE '^[[:space:]]*#\[multilib\]' "$PROFILE_DIR/pacman.conf"; then
  sed -i '/^[[:space:]]*#\[multilib\]/,/^[[:space:]]*#Include[[:space:]]*=/ s/^[[:space:]]*#//' "$PROFILE_DIR/pacman.conf"
elif ! grep -qE '^[[:space:]]*\[multilib\]' "$PROFILE_DIR/pacman.conf"; then
  cat >> "$PROFILE_DIR/pacman.conf" <<'EOF'

[multilib]
Include = /etc/pacman.d/mirrorlist
EOF
fi

# Give the official Archiso releng profile KW OS identity.
sed -i 's/^iso_name=.*/iso_name="kwos"/' "$PROFILE_DIR/profiledef.sh"
sed -i 's/^iso_publisher=.*/iso_publisher="KW OS Project"/' "$PROFILE_DIR/profiledef.sh"
sed -i 's/^iso_application=.*/iso_application="KW OS Live Environment"/' "$PROFILE_DIR/profiledef.sh"

# Add the KW OS package selection without discarding Archiso's required packages.
cat "$ROOT_DIR/iso/packages.x86_64" >> "$PROFILE_DIR/packages.x86_64"
# Remove large optional rescue/VM packages inherited from Archiso releng.
# Keep the desktop, firmware, graphics, networking, and disk tools needed by KW OS.
if [[ -f "$ROOT_DIR/iso/packages.remove" ]]; then
  awk '
    NR == FNR { if (NF && $1 !~ /^#/) remove[$1] = 1; next }
    NF && $1 !~ /^#/ && !remove[$1] && !seen[$1]++ { print }
  ' "$ROOT_DIR/iso/packages.remove" "$PROFILE_DIR/packages.x86_64" > "$PROFILE_DIR/packages.x86_64.tmp"
else
  awk 'NF && !/^#/ && !seen[$0]++ { print }' "$PROFILE_DIR/packages.x86_64" > "$PROFILE_DIR/packages.x86_64.tmp"
fi
mv "$PROFILE_DIR/packages.x86_64.tmp" "$PROFILE_DIR/packages.x86_64"
echo "Effective live-image package count: $(grep -cEv '^(#|$)' "$PROFILE_DIR/packages.x86_64")"

# Apply the repository's live-root filesystem overlay.
if [[ -d "$ROOT_DIR/iso/profile/airootfs" ]]; then
  cp -a "$ROOT_DIR/iso/profile/airootfs/." "$PROFILE_DIR/airootfs/"
fi

# Compile and install the KDE System Settings Learning Center into the live image.
# The helper installs explicit GCC, Make, and KDE build tools only in this cloud container;
# only the KCM plugin and its desktop metadata enter the live-image overlay.
if [[ -f "$ROOT_DIR/learning-center/build.sh" ]]; then
  bash "$ROOT_DIR/learning-center/build.sh" "$PROFILE_DIR/airootfs"
fi

# Enable services in the image without relying on deprecated Archiso hooks.
WANTS_DIR="$PROFILE_DIR/airootfs/etc/systemd/system/multi-user.target.wants"
mkdir -p "$WANTS_DIR"
ln -sfn ../kwos-live-setup.service "$WANTS_DIR/kwos-live-setup.service"
ln -sfn /usr/lib/systemd/system/NetworkManager.service "$WANTS_DIR/NetworkManager.service"
ln -sfn /usr/lib/systemd/system/sddm.service "$WANTS_DIR/sddm.service"

echo "Starting KW OS x86_64 ISO build..."
mkarchiso -v -w "$WORK_DIR" -o "$OUTPUT_DIR" "$PROFILE_DIR"

echo "Build finished. Output files:"
find "$OUTPUT_DIR" -maxdepth 1 -type f -name '*.iso' -printf '%f (%s bytes)\n'
