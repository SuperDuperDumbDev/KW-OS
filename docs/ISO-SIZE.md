# KW OS ISO size and package policy

GitHub Releases rejects individual assets at or above 2 GiB. The ISO build now
keeps the live image focused on the desktop and the hardware targets KW OS
intends to support.

## Included in the live image

- KDE Plasma and the additional Hyprland session.
- Steam and Wine; Steam manages Proton downloads itself.
- OpenGL, Vulkan loader/tools, and AMD/Intel 64-bit and 32-bit Vulkan drivers.
- A curated set of common x86_64 firmware packages for AMD, Intel, NVIDIA,
  and widely used Wi-Fi vendors.
- Partitioning and filesystem tools retained from Archiso for future installer
  work.

## Left out or deferred

- Wine Gecko and Wine Mono are optional Wine components and are downloaded when
  required, rather than bundled into every live ISO.
- The all-vendor `linux-firmware` meta package is replaced by explicit common
  firmware packages. Optional Marvell, TI, Qualcomm, Mellanox, QLogic, and
  miscellaneous firmware may need to be installed for particular hardware.
- Rescue/virtualization utilities not needed by a normal desktop live session
  are excluded from the inherited Archiso releng package set. This includes
  Clonezilla, cloud-init, ddrescue, fsarchiver, memtest, and guest-agent tools.

This is a deliberate live-image size trade-off, not a claim that every device
has firmware preinstalled. Hardware detection and a post-install firmware
selection mechanism remain future installer work.

## Release size gate

The build workflow checks the final ISO size before uploading or publishing it.
The target is strictly below 2 GiB so the file can be attached directly to a
GitHub Release without splitting it into parts.
