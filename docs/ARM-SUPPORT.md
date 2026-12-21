# ARM64 support plan

KW OS plans AArch64 (64-bit ARM) support for selected Raspberry Pi boards and compatible ARM laptops/desktops.

## Initial hardware roadmap

These are development targets, not yet officially supported devices:

1. **Raspberry Pi 4 Model B** — first ARM board target.
2. **Raspberry Pi 5** — second board target; validate its kernel, firmware, graphics, and boot requirements independently.
3. **Lenovo ThinkPad X13s** — experimental ARM laptop target. Validate its UEFI/boot chain, graphics acceleration, Wi-Fi, audio, storage, suspend/resume, and input before claiming support.

## Important distinction

AArch64 is an instruction-set architecture, not a guarantee that one image boots on every ARM device. Raspberry Pi boards and ARM PCs often use different firmware, bootloaders, device trees, kernels, and hardware drivers.

## Build strategy

- Maintain ARM-specific package manifests and build configuration separately from x86_64.
- Produce and test device-specific Raspberry Pi images; do not assume Pi 4 and Pi 5 images are interchangeable.
- Treat ARM PC support as a compatibility list, not a universal promise. Snapdragon-based devices require verified boot support and working graphics, Wi-Fi, audio, storage, and input drivers.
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

The three devices above are **planned development targets only**. No ARM image or device compatibility has been validated yet. Do not describe any ARM target as release-ready until its hardware tests pass.
