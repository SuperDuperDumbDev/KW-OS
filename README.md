# KW OS

**Power without clutter.**

KW OS is an early-stage Arch Linux-based gaming desktop project for x86_64 desktops, laptops, and handheld PCs. It is designed around KDE Plasma, Wayland, a minimal graphite-and-silver visual identity, and a controller-friendly gaming experience.

## Current status

This repository is an engineering scaffold, not yet a tested or production-ready operating system. The ISO build workflow and profile still require validation, and the graphical installer is not complete. Any generated ISO must be tested in a virtual machine before being considered bootable or installable.

## Planned platform

- Arch Linux base
- x86_64 hardware
- KDE Plasma on Wayland
- Linux default kernel with Linux LTS fallback
- AMD, NVIDIA, and Intel graphics support
- Btrfs filesystem proposal
- Curated rolling-release update model
- Calamares graphical installer (planned)
- Gaming stack: Steam, Proton, Gamescope, MangoHud, GameMode, and Lutris

## Build

The cloud build workflow is intended to run through GitHub Actions using Archiso in an Arch Linux container. Build instructions and the profile will be added as the project scaffold is completed.

## Motto

Power without clutter.
