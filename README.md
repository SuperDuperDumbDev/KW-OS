# KW OS

**Power without clutter.**

KW OS is an early-stage Arch Linux-based operating-system project for x86_64
desktops, laptops, and handheld PCs. Its goal is a minimal KDE Plasma system
with a polished, controller-friendly gaming experience.

## Design principles

- **Minimal by default:** only the desktop, hardware essentials, networking,
  audio, and core utilities in the base install. Optional apps and gaming tools
  should be opt-in rather than bundled bloat.
- **Calm interface:** graphite/near-black surfaces, restrained silver accents,
  clear typography, and no cluttered setup screens.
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
- KDE Plasma with Wayland where supported.
- Linux kernel and firmware appropriate to the hardware.
- AMD, NVIDIA, and Intel graphics support on compatible x86_64 systems.
- PipeWire audio and NetworkManager.
- Btrfs support, with filesystem choice presented clearly during installation.
- Three planned operating modes: Normal KDE desktop, reversible Lite desktop for low-end devices, and Gaming mode with Steam Big Picture plus a return-to-Plasma path. See [operating modes](docs/MODES.md).\n- Curated rolling-release update model.
- Calamares is the intended graphical installer; its branded UI, partition
  workflows, bootloader integration, and dual-boot behavior are not implemented
  or validated yet.
- Steam, Proton, Gamescope, MangoHud, GameMode, Lutris, and other gaming tools
  are optional planned additions, not part of the minimal base install.

## Current status

A preview x86_64 ISO has been built and published. It is an early development
image, not a production-ready OS. The live-image package selection is being
trimmed. The graphical installer and dual-boot support remain under development;
do not use this preview to modify important disks or assume Windows/another OS
will be preserved.

See [hardware requirements](docs/HARDWARE-REQUIREMENTS.md) for minimum and recommended
PC specifications, and [the installer requirements](docs/INSTALLER.md) for the
welcome-screen, minimal-install, and dual-boot safety specification.

## Motto

Power without clutter.
