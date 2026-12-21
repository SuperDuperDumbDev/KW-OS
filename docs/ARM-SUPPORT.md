# ARM64 support plan

KW OS plans AArch64 (64-bit ARM) support for both selected Raspberry Pi boards and compatible ARM laptops/desktops.

## Important distinction

AArch64 is an instruction-set architecture, not a guarantee that one image boots on every ARM device. Raspberry Pi boards and ARM PCs often use different firmware, bootloaders, device trees, kernels, and hardware drivers.

## Build strategy

- Maintain ARM-specific package manifests and build configuration separately from x86_64.
- Select and document exact Raspberry Pi board models before producing board images.
- Treat ARM PC support as a compatibility list, not a universal promise. Snapdragon-based devices require verified UEFI/boot support and working graphics, Wi-Fi, audio, storage, and input drivers.
- Use an ARM-compatible Linux package ecosystem and build pipeline. Do not assume the x86_64 Archiso profile can produce ARM images unchanged.
- Keep optional gaming components conditional on ARM package availability and performance.

## Support qualification checklist

A device family is not officially supported until testing covers:
- Boot and installer startup
- Display, GPU acceleration, and Wayland session
- Wi-Fi, Bluetooth, audio, storage, and input
- Suspend/resume and power management where applicable
- Installation, updates, and recovery
- Gaming-mode/controller behavior where supported

## Current status

This is a planning document only. No ARM image or device compatibility has been validated yet.
