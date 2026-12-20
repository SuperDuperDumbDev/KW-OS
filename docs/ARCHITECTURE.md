# KW OS architecture

KW OS targets x86_64 desktops, laptops, and handheld PCs. The planned system uses Arch Linux, KDE Plasma on Wayland, and a minimal graphite-and-silver visual identity.

## Decisions
- Desktop: KDE Plasma
- Session: Wayland
- Kernels: standard Linux and Linux LTS fallback
- Graphics: AMD, Intel, and NVIDIA support planned
- Filesystem: Btrfs proposal
- Updates: curated rolling release (signing, staging, and testing infrastructure still to be implemented)
- Installer: Calamares planned; not production-ready

KW OS is currently a scaffold. Hardware support and installation behavior must be tested before release.
