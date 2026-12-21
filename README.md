# KW OS

**Power without clutter.**

KW OS is an early-stage Arch Linux-based gaming operating-system project. Its primary target is x86_64 desktops, laptops, and handheld PCs, with AArch64 (64-bit ARM) support planned for selected Raspberry Pi boards and ARM PCs.

The project is designed around KDE Plasma, Wayland where supported, a minimal graphite-and-silver visual identity, and a controller-friendly gaming experience.

## Planned platforms

- **x86_64:** Primary edition for desktops, laptops, and handheld PCs.
- **AArch64 / ARM64:** Separate platform effort with these initial development targets:
  - Raspberry Pi 4 Model B
  - Raspberry Pi 5
  - Lenovo ThinkPad X13s (experimental laptop target)

These ARM devices are roadmap targets, not validated or officially supported yet. Device-specific firmware, boot methods, drivers, and package availability must be tested. Raspberry Pi and ARM PC hardware may require distinct images and configuration.

## Planned system

- Arch Linux base for x86_64; ARM platform will use a compatible ARM Linux package/build ecosystem.
- KDE Plasma desktop, with Wayland where the device's graphics stack supports it.
- Linux kernel choices appropriate to each platform; device-specific kernels may be required on ARM.
- AMD, NVIDIA, and Intel graphics support on compatible x86_64 systems; ARM graphics support depends on device drivers.
- Btrfs filesystem proposal where supported.
- Curated rolling-release update model.
- Calamares graphical installer (planned; not production-ready).
- Gaming stack: Steam, Proton, Gamescope, MangoHud, GameMode, and Lutris where architecture and hardware support allow.

## Current status

This repository is an engineering scaffold, not yet a tested or production-ready operating system. The ISO build workflow and profiles still require validation, and the graphical installer is not complete. Any generated image must be tested in an emulator/virtual machine or on supported test hardware before being considered bootable or installable.

## Motto

Power without clutter.
