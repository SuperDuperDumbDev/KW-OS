# KW OS AArch64 / ARM64 edition

## Scope

The ARM edition is a separate build target. It does not replace the x86_64 desktop ISO.

Initial hardware roadmap:
- Generic AArch64 UEFI computers, with the Lenovo ThinkPad X13s as a device-specific validation target.
- Raspberry Pi 4 Model B.
- Raspberry Pi 5.

These are targets, not claims of working hardware support. Raspberry Pi 4, Raspberry Pi 5, and generic UEFI laptops need different boot firmware, kernel/device-tree handling, and sometimes different kernels. They must not share one supposedly universal image.

## Distribution base

The intended ISO base is the community-maintained Arch Linux Ports AArch64 package repositories, built with native AArch64 Archiso. This is closer to the x86_64 Arch packaging model than using Arch Linux ARM as the image base, and current Archiso AArch64 work already uses this approach. It is still an unofficial community port: packages are not built, signed, or hosted by Arch Linux staff, and package freshness/support are not guaranteed.

Arch Linux ARM remains useful as a separate bootstrap/reference source, but it is not the selected ISO base. Its generic kernel exposes EFI-stubbed `Image` / `Image.gz`, while Archiso expects its normal AArch64 kernel/profile layout; do not paper over that difference by renaming files.

The upstream Archiso project supports native AArch64 image creation but not cross-architecture builds. The ARM image must therefore be built on a native ARM64 runner. The first generic image target is UEFI-capable hardware with mainline-kernel support, with the ThinkPad X13s as a real-device validation candidate. Raspberry Pi 5 needs its own `linux-rpi5` kernel/boot path. Raspberry Pi 4 needs a separate ARMv8-compatible package repository and device-specific boot path; do not use an ARMv8.2-only repository for its Cortex-A53 CPU.

## Desktop and mode plan

- KDE Plasma remains the default desktop.
- Hyprland is the optional Hipster mode after package and device validation.
- Lite mode should be the low-memory profile.
- Gaming mode on ARM is a separate compatibility project. The x86_64 Steam/Proton/Wine stack is not copied onto ARM; Steam's x86_64 Linux client and game compatibility cannot be assumed to work natively on AArch64.
- Vulkan/OpenGL support depends on the GPU and its kernel/userspace driver. Mesa packages alone do not guarantee acceleration on every ARM device.
- Current ARM image scope is the Plasma desktop plus the Hyprland session packages. The low-memory Lite tuning/profile and a user-facing mode selector still need implementation and testing; the x86 Steam/Proton Gaming Mode is intentionally not shipped on ARM.

## Phone compatibility warning

A generic AArch64 ISO is not a phone image. The Moto G Stylus 5G (2022) uses a device-specific Android boot chain, kernel, device tree, firmware, and partition layout. It cannot be expected to boot a generic UEFI ARM ISO. A Moto-specific port would require a verified device tree/kernel and an explicitly supported bootloader-unlock/install path; no phone partitions should be flashed during development.

## Current build status

As of 2026-12-25, the native GitHub ARM64 runner has passed the package-baseline audit for the complete live-image manifest and the Learning Center's temporary build dependencies. The Arch Linux Ports repositories resolved the generic kernel, Archiso initramfs utilities, KDE Plasma, SDDM, NetworkManager, Mesa, PipeWire, Hyprland, and the KCM build toolchain. The reported generic kernel package is AArch64-native.

The first 1.7 GiB KW OS AArch64 UEFI ISO has been produced and uploaded as a GitHub Actions artifact. Its first build exposed missing x86-only MEMDISK and network-boot initramfs utilities; the ARM profile now removes MEMDISK/microcode hooks and includes the required NBD/NFS/PXE tools. The current pipeline also rejects mkinitcpio errors instead of accepting a partial image.

A separate QEMU UEFI boot workflow is configured to test the branded desktop from the uploaded ISO. A successful package audit or ISO upload is not by itself a boot test; do not advertise the image as bootable until that QEMU run and real-device gates below pass.

The Arch Linux ARM bootstrap currently serves only as the native ARM build environment. The intended live image package base is Arch Linux Ports, with its community signing key explicitly trusted. This distinction must remain clear in build and release metadata.

## Board-specific roadmap

- Generic UEFI: first target, for modern ARMv8.2-A+ systems with suitable mainline kernel support.
- ThinkPad X13s: candidate device-specific validation target; Snapdragon platform support and DTB/firmware still require hardware validation.
- Raspberry Pi 5: separate image using the `linux-rpi5` package and its firmware/configuration path.
- Raspberry Pi 4: separate ARMv8 image and repository/kernel path. The ARMv8.2+ package repository is not compatible with its Cortex-A53 CPU.

## Release gates

An ARM preview must not be published as bootable until:
1. Native ARM64 package resolution succeeds.
2. The image contains a valid AArch64 kernel and initramfs in the paths expected by its bootloader.
3. The generic UEFI image boots in AArch64 QEMU.
4. Device-specific images have their own boot tests and documented firmware requirements.
5. The live desktop, networking, graphics acceleration, suspend/resume, and input are checked on real target hardware.

Until then, ARM CI output is development validation only, not a user-ready installer.
