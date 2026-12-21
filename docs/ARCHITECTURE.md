# KW OS architecture

KW OS is a multi-architecture project with x86_64 as its primary platform and AArch64 (64-bit ARM) as a planned secondary platform.

## Platform targets

### x86_64 — primary
- Desktops, laptops, and handheld PCs.
- Arch Linux base and Archiso-based image.
- KDE Plasma on Wayland.
- Standard Linux kernel with Linux LTS fallback.
- AMD, Intel, and NVIDIA graphics support planned, subject to driver and hardware testing.

### AArch64 / ARM64 — secondary
- Supported Raspberry Pi boards.
- Compatible ARM laptops and desktop computers, including selected Snapdragon-based devices only where firmware, bootloader, graphics, Wi-Fi, and other drivers are available.
- Separate ARM build profiles and package manifests.
- Device-specific kernel, firmware, boot configuration, and image variants may be required.
- KDE Plasma is the desktop goal, but the session and feature set depend on graphics-driver maturity on each device.

ARM images must be built and tested per supported device family. A generic ARM64 image must not be advertised as compatible with every Raspberry Pi or ARM PC.

## Shared product decisions
- Desktop: KDE Plasma
- Visual identity: minimal graphite/black and silver, restrained accent
- Gaming: desktop experience plus controller-friendly gaming mode
- Updates: curated rolling release; signing, staging, and testing infrastructure remain to be implemented
- Filesystem: Btrfs proposal, subject to device and installer support
- Installer: Calamares planned; not production-ready

## Architecture-specific engineering rules
- Keep x86_64 and AArch64 package lists separate.
- Do not assume x86_64-only gaming software, drivers, or kernel modules exist on ARM.
- Track firmware and boot requirements for each supported device.
- Publish a device as supported only after boot, graphics, networking, audio, suspend/resume, installation, and update tests pass.

KW OS is currently a scaffold. No platform should be described as release-ready until its images and hardware support have been tested.
