#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGES="$ROOT_DIR/iso/packages.x86_64"
REMOVALS="$ROOT_DIR/iso/packages.remove"
WALLPAPER="$ROOT_DIR/iso/profile/airootfs/usr/share/wallpapers/KW-OS/contents/images/1920x1080.svg"
HYPRLAND_LUA="$ROOT_DIR/iso/profile/airootfs/etc/skel/.config/hypr/hyprland.lua"
WALLPAPER_HELPER="$ROOT_DIR/iso/profile/airootfs/usr/local/bin/kwos-hyprpaper"
PLASMA_WALLPAPER_SCRIPT="$ROOT_DIR/iso/profile/airootfs/usr/local/bin/kwos-set-default-wallpaper"
GAMING_LAUNCHER="$ROOT_DIR/iso/profile/airootfs/usr/share/applications/kwos-gaming-mode.desktop"

[[ -s "$PACKAGES" ]] || { echo "Missing x86_64 package list" >&2; exit 1; }
[[ -s "$REMOVALS" ]] || { echo "Missing Archiso package removal list" >&2; exit 1; }
[[ -s "$WALLPAPER" ]] || { echo "Missing default KW OS wallpaper" >&2; exit 1; }
[[ -s "$HYPRLAND_LUA" ]] || { echo "Missing modern Hyprland Lua configuration" >&2; exit 1; }
[[ -s "$WALLPAPER_HELPER" ]] || { echo "Missing KW OS Hyprland wallpaper helper" >&2; exit 1; }
[[ -s "$PLASMA_WALLPAPER_SCRIPT" ]] || { echo "Missing one-time Plasma wallpaper setup" >&2; exit 1; }
[[ -s "$GAMING_LAUNCHER" ]] || { echo "Missing Steam Big Picture launcher" >&2; exit 1; }
grep -Fxq "Exec=steam -bigpicture" "$GAMING_LAUNCHER"

# Catch malformed package lists and accidental duplicate entries.
awk '
  /^[[:space:]]*#/ || /^[[:space:]]*$/ { next }
  !/^[a-zA-Z0-9@._+-]+$/ { print "Invalid package entry at line " NR ": " $0 > "/dev/stderr"; bad=1 }
  seen[$0]++ { print "Duplicate package: " $0 > "/dev/stderr"; bad=1 }
  END { if (bad) exit 1 }
' "$PACKAGES"

for package in plasma-desktop hyprland waybar wofi mako hyprpaper foot librsvg steam wine mesa vulkan-icd-loader linux-firmware-intel linux-firmware-amdgpu linux-firmware-nvidia; do
  grep -Fxq "$package" "$PACKAGES" || {
    echo "Required KW OS package missing: $package" >&2
    exit 1
  }
done

for package in linux-firmware linux-firmware-marvell wine-gecko wine-mono; do
  if grep -Fxq "$package" "$PACKAGES"; then
    echo "Oversized or deferred package must not be in the live image: $package" >&2
    exit 1
  fi
done
for package in linux-firmware linux-firmware-marvell; do
  grep -Fxq "$package" "$REMOVALS" || {
    echo "Missing package exclusion: $package" >&2
    exit 1
  }
done

awk '
  /^[[:space:]]*#/ || /^[[:space:]]*$/ { next }
  !/^[a-zA-Z0-9@._+-]+$/ { print "Invalid removal entry at line " NR ": " $0 > "/dev/stderr"; bad=1 }
  seen[$0]++ { print "Duplicate removal entry: " $0 > "/dev/stderr"; bad=1 }
  END { if (bad) exit 1 }
' "$REMOVALS"

bash -n "$ROOT_DIR/scripts/build-iso.sh"
bash -n "$WALLPAPER_HELPER"
bash -n "$PLASMA_WALLPAPER_SCRIPT"
grep -Fq "hl.config({" "$HYPRLAND_LUA"
grep -Fq 'hl.bind("SUPER + D"' "$HYPRLAND_LUA"

python - "$WALLPAPER" <<'PY'
import sys
import xml.etree.ElementTree as ET
root = ET.parse(sys.argv[1]).getroot()
texts = [node.text or "" for node in root.iter() if node.tag.endswith("text")]
combined = " ".join(texts)
for required in ("KW OS", "POWER WITHOUT CLUTTER"):
    if required not in combined:
        raise SystemExit(f"Wallpaper is missing required text: {required}")
if "Windows" in combined or "Microsoft" in combined:
    raise SystemExit("Third-party platform branding found in KW OS wallpaper")
print("Wallpaper SVG and KW OS branding: OK")
PY

echo "KW OS profile structure checks passed."
