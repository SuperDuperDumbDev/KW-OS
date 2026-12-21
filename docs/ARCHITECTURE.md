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
Initial development targets:
- Raspberry Pi 4 Model B — first ARM board target.
- Raspberry Pi 5 — separate board target with independently validated boot and kernel configuration.
- Lenovo ThinkPad X13s — experimental ARM laptop target; support depends on verified boot, graphics, Wi-Fi, audio, storage, and input drivers.

These are roadmap targets, not validated or officially supported devices. Raspberry Pi boards and ARM PCs may require distinct images, firmware, device trees, kernels, and boot configuration.

## Shared product decisions
- Desktop: KDE Plasma
- Visual identity: minimal graphite/black and silver, restrained accent
- Gaming: desktop experience plus controller-friendly gaming mode
- Updates: curated rolling release; signing, staging, and testing infrastructure remain to be implemented
- Filesystem: Btrfs proposal, subject to device and installer support
- Installer: Calamares planned; not production-ready

## Operating modes\n\nKW OS defines three software modes on one installation: Normal (default KDE Plasma desktop), Lite (a reversible low-resource KDE profile), and Gaming (Steam Big Picture, preferably in a Gamescope session, with an explicit return to Plasma). These modes are a product specification only; the selector, session integration, and validation are not implemented yet. See [MODE requirements](MODES.md).\n\n## Architecture-specific engineering rules
- Keep x86_64 and AArch64 package lists separate.
- Do not assume x86_64-only gaming software, drivers, or kernel modules exist on ARM.
- Track firmware and boot requirements for each supported device.
- Publish a device as supported only after boot, graphics, networking, audio, suspend/resume, installation, and update tests pass.

KW OS is currently a scaffold. No platform should be described as release-ready until its images and hardware support have been tested.
