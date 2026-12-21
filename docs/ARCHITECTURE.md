# KW OS architecture

KW OS is a multi-architecture project with x86_64 as its primary platform and
AArch64 (64-bit ARM) as a planned secondary platform.

## Platform targets

### x86_64 — primary
- Desktops, laptops, and handheld PCs.
- Arch Linux base and Archiso-based image.
- KDE Plasma as the default desktop; Hyprland is an additional session.
- Standard Linux kernel with Linux LTS fallback.
- AMD, Intel, and NVIDIA graphics support planned, subject to driver and
  hardware testing.

### AArch64 / ARM64 — secondary
Initial development targets:
- Raspberry Pi 4 Model B — first ARM board target.
- Raspberry Pi 5 — separate board target with independently validated boot and
  kernel configuration.
- Lenovo ThinkPad X13s — experimental ARM laptop target; support depends on
  verified boot, graphics, Wi-Fi, audio, storage, and input drivers.

These are roadmap targets, not validated or officially supported devices.
Raspberry Pi boards and ARM PCs may require distinct images, firmware, device
trees, kernels, and boot configuration.

## Shared product decisions
- Default desktop: KDE Plasma
- Additional desktop session: Hyprland for Hipster mode
- Visual identity: minimal graphite/black and silver, with a restrained purple
  accent
- Gaming: controller-friendly Steam Big Picture mode
- Updates: curated rolling release; signing, staging, and testing infrastructure
  remain to be implemented
- Filesystem: Btrfs proposal, subject to device and installer support
- Installer: Calamares planned; not production-ready

## Operating modes

KW OS defines four software modes on one installation:
1. Normal — default KDE Plasma desktop.
2. Lite — reversible low-resource KDE profile.
3. Gaming — Steam Big Picture, preferably in a Gamescope session, with a return
   to Plasma.
4. Hipster — separate Hyprland Wayland session with a curated companion desktop
   setup and a return path to Plasma.

The selector, profiles, session integration, and validation are not implemented
yet. See [mode requirements](MODES.md).

## Architecture-specific engineering rules
- Keep x86_64 and AArch64 package lists separate.
- Do not assume x86_64-only gaming software, drivers, or kernel modules exist
  on ARM.
- Track firmware and boot requirements for each supported device.
- Publish a device as supported only after boot, graphics, networking, audio,
  suspend/resume, installation, and update tests pass.

KW OS is currently a scaffold. No platform should be described as release-ready
until its images and hardware support have been tested.
