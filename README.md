# KW OS

**Power without clutter.**

KW OS is an early-stage Arch Linux-based operating-system project for x86_64
desktops, laptops, and handheld PCs. Its goal is a minimal, polished desktop
with a controller-friendly gaming experience and a customizable Hyprland session.

## Design principles

- **Minimal by default:** only the desktop, hardware essentials, networking,
  audio, and core utilities in the base install. Optional apps and gaming tools
  should be opt-in rather than bundled bloat.
- **Calm interface:** graphite/near-black surfaces, restrained silver accents,
  clear typography, and KW OS's purple visual identity.
- **User choice:** a branded installer should offer safe install-alongside and
  manual partitioning paths for users who want to keep Windows or another OS.
- **Safety first:** never silently format or overwrite an existing OS or
  partition. Show all proposed disk changes and require explicit confirmation.

## Platforms

- **x86_64:** primary target for desktops, laptops, and handheld PCs.
- **AArch64 / ARM64:** future targets include Raspberry Pi 4 Model B,
  Raspberry Pi 5, and Lenovo ThinkPad X13s. These are roadmap targets, not
  validated or officially supported yet.

## System direction

- Arch Linux base on x86_64.
- KDE Plasma as the default desktop, with Wayland where supported.
- Hyprland as the separate desktop session for Hipster mode.
- Linux kernel and firmware appropriate to the hardware.
- AMD, NVIDIA, and Intel graphics support on compatible x86_64 systems.
- PipeWire audio and NetworkManager.
- Btrfs support, with filesystem choice presented clearly during installation.
- Four planned operating modes: Normal (KDE Plasma), Lite (low-resource KDE
  profile), Gaming (Steam Big Picture), and Hipster (Hyprland). The preview live
  image now includes a Big Picture launcher and a starter Hyprland session; the
  unified selector and reversible Lite profile are still under development.
  See the [KW OS Learning Center guide](docs/LEARNING-CENTER.md), [operating modes](docs/MODES.md), and the
  [Hipster mode guide](docs/HIPSTER-MODE.md).
- Curated rolling-release update model.
- Calamares is the intended graphical installer; its branded UI, partition
  workflows, bootloader integration, and dual-boot behavior are not implemented
  or validated yet.
- Gaming tools such as Steam, Proton, Gamescope, MangoHud, GameMode, and Lutris
  remain subject to packaging and testing decisions.

## Current status

A preview x86_64 ISO has been built and published. It is an early development
image, not a production-ready OS. The live-image package selection is being
trimmed. The graphical installer and dual-boot support remain under development;
do not use this preview to modify important disks or assume Windows/another OS
will be preserved.

See [hardware requirements](docs/HARDWARE-REQUIREMENTS.md) for minimum and
recommended PC specifications, [installer requirements](docs/INSTALLER.md) for
the welcome-screen and dual-boot safety specification, and [ISO size policy](docs/ISO-SIZE.md)
for live-image package and firmware trade-offs.

## Motto

Power without clutter.
