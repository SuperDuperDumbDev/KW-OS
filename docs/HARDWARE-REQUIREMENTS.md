# KW OS hardware requirements

These are **project target requirements**, not a claim that every listed device has
already been tested. KW OS is an early x86_64 preview. Check the release notes and
hardware compatibility notes before installing it on a primary computer.

## At a glance

| Component | Minimum target | Recommended target |
|---|---|---|
| Processor | 64-bit x86_64 / AMD64 CPU, 2 cores | Recent 4-core or better AMD or Intel CPU |
| Memory | 4 GB RAM | 8 GB or more; 16 GB for heavier multitasking and gaming |
| Storage | 40 GB available disk space | 80 GB or more on an SSD; games need additional space |
| Graphics | Supported Intel, AMD, or NVIDIA GPU/iGPU with working Linux display driver | Recent GPU with working Vulkan driver for gaming |
| Display | 1280×720 | 1920×1080 or higher |
| Firmware | 64-bit UEFI strongly preferred | UEFI with GPT |
| Network | Internet connection recommended for installation and updates | Ethernet or Linux-supported Wi-Fi |

The minimum values above are conservative KW OS targets for a graphical KDE system,
not the much lower theoretical minimums of a basic Arch Linux installation.
Performance depends on the exact CPU, GPU, drivers, memory, and workload.

## Processor and architecture

- The primary preview ISO is for **x86_64 (AMD64)** PCs.
- A 64-bit Intel or AMD processor is required. 32-bit-only CPUs and ARM-based PCs
  cannot boot this x86_64 image natively.
- Two CPU cores are the minimum target; four or more modern cores are recommended.
- Hardware virtualization extensions are useful for running virtual machines, but
  are not required to install KW OS on physical hardware.
- ARM64 support is a separate future project. Raspberry Pi 4, Raspberry Pi 5, and
  ThinkPad X13s are roadmap targets, not supported by this x86_64 ISO.

## Memory

- **4 GB:** minimum target for trying the graphical live environment; expect limited
  headroom, especially with a browser or games.
- **8 GB:** recommended for everyday desktop use.
- **16 GB or more:** recommended for modern games, large games, multitasking, and
  development workloads.

Integrated graphics reserve some system RAM, leaving less memory available to Linux.
A live session and an installed system can also have different memory use.

## Storage

- Plan for at least **40 GB of free space** for a basic KW OS installation target.
- **80 GB or more** is recommended, preferably on an SSD.
- Games, shader caches, compatibility data, updates, and user files can require
  hundreds of gigabytes. Keep game-library capacity separate from the OS minimum.
- An SSD is strongly recommended. A hard drive can work but will make startup,
  updates, and game loading slower.
- For UEFI installation, the disk needs an EFI System Partition. If another OS already
  has one, the installer must preserve and reuse it when appropriate; never format it
  casually.
- These capacity figures are planning guidance, not a validated partition recipe.
  The final installer must show the exact disk operations before asking for approval.

## Graphics and gaming

KW OS targets Intel, AMD, and NVIDIA graphics on compatible x86_64 hardware, but
driver support varies by GPU generation and kernel version.

- Basic desktop use needs a GPU or integrated GPU with a working Linux graphics driver.
- Mesa provides OpenGL support for supported Intel and AMD graphics; Vulkan support
  requires the matching Vulkan driver/ICD.
- AMD users generally need the appropriate Mesa/RADV Vulkan packages for their GPU.
- Intel users need the appropriate Intel Mesa/Vulkan driver for their GPU generation.
- NVIDIA users may need a compatible proprietary NVIDIA driver, or may choose the
  Nouveau/NVK open-source stack where it supports their card. Driver choice must match
  the GPU and kernel.
- Steam/Proton gaming commonly needs 32-bit graphics libraries as well as 64-bit
  drivers. A 64-bit Vulkan driver alone does not guarantee every game will work.
- A GPU that can display the desktop is not necessarily powerful enough for a game.
  Check each game's own GPU, VRAM, and performance requirements.

For a gaming-focused machine, choose a recent discrete GPU with supported Vulkan
drivers and adequate VRAM. There is no single universal GPU minimum because game
requirements differ widely.

## Firmware, boot, and security

- Use 64-bit UEFI firmware where possible. GPT is recommended for UEFI systems.
- The current Arch-based installation media does not provide a signed Secure Boot
  chain by default. Secure Boot may need to be disabled to boot the preview ISO.
  Do not disable security features on a managed or work computer without permission.
- Legacy BIOS/CSM boot may be possible depending on the image build, but UEFI is the
  preferred target and actual device compatibility must be tested.
- Update firmware only by following the computer manufacturer's instructions.
- Keep backups and recovery keys before changing firmware settings or disk layouts.

## Installation media and connectivity

- Use a USB flash drive of **8 GB or larger** for the ISO. Writing the image erases
  the selected USB drive, so double-check the target device.
- A wired Ethernet connection is the easiest installation option. Wi-Fi works only
  when the adapter and its firmware are supported by the live image.
- Internet access is recommended for package downloads, updates, and installing
  optional drivers or gaming software.
- Verify the downloaded ISO using the checksum published with that exact release.

## Laptops and handheld PCs

Laptop and handheld support depends on more than the processor. Before calling a
model supported, KW OS must be tested for graphics acceleration, Wi-Fi, Bluetooth,
audio, keyboard, touchpad or touchscreen, brightness, suspend/resume, battery
reporting, and firmware/boot behavior.

For handheld PCs, additional testing is required for built-in controls, controller
mapping, on-screen keyboard, sleep/resume, power profiles, and screen rotation.
A device may boot successfully while some of these features remain unavailable.

## Dual-boot warning

The preview ISO must not be treated as dual-boot-ready. Calamares configuration,
partition workflows, bootloader integration, and end-to-end Windows/Linux
preservation tests are still under development. Do not use it to resize or modify
a disk containing important data. Back up first and wait for a release explicitly
marked as installer-tested.

## Virtual machines

For a first boot test, use an x86_64 virtual machine with UEFI firmware, at least
4 GB RAM, 2 virtual CPU cores, and a 40 GB disposable virtual disk. 8 GB RAM and
4 virtual CPU cores are preferable for testing KDE. Enable 3D acceleration if the
hypervisor supports it. VM graphics and gaming performance do not represent
physical GPU performance.

## Compatibility status

A device should only be listed as officially supported after the project has tested
booting, installation, graphics acceleration, networking, audio, storage, updates,
and recovery on that hardware. These requirements are initial planning guidance;
they are not a compatibility certification.
