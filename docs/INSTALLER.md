# KW OS installer

## Product direction

The installer should feel calm, premium, and beginner-friendly: graphite/near-black
surfaces, restrained silver accents, clear typography, generous spacing, and the
KW OS identity. Avoid promotional panels, bundled offers, telemetry prompts, and
unnecessary animations.

The first screen should be a welcome page with:
- KW OS wordmark and "Power without clutter."
- A short explanation that this installs KW OS alongside or instead of another OS.
- Language and keyboard selection.
- A clear "Install KW OS" action and an "Try KW OS" / live-session route.
- A concise warning that partition changes can erase data.

## Minimal installation

The default installed system should contain only:
- The base operating system and kernel/firmware required for the detected hardware.
- KDE Plasma desktop and its display manager.
- NetworkManager and the Plasma network applet.
- Audio via PipeWire.
- Essential graphics userspace for supported hardware.
- File manager, terminal, sudo, and filesystem/boot support.

Do not install a web browser, office suite, media library, development toolchain,
multiple editors, game launchers, game overlays, or optional gaming utilities by
default. Offer optional software after installation or through a clearly optional
selection step.

## Dual-boot and partition safety

Dual-boot support is a core requirement, not an afterthought.

- Detect existing operating systems and show their names and partitions before
  proposing any disk changes.
- Offer "Install alongside" only when the partition layout can be safely resized
  and the existing OS is positively identified.
- Offer manual partitioning for advanced users.
- Never silently format, delete, resize, or repurpose an existing partition.
- Show a final human-readable summary of every partition operation and require
  explicit confirmation before writing changes.
- In UEFI mode, preserve the existing EFI System Partition and add KW OS boot
  files without formatting that partition.
- Keep existing Windows/Linux boot entries where possible; provide a boot menu
  entry for each detected OS and explain firmware boot-menu recovery.
- If encryption, BitLocker, dynamic disks, unsupported filesystems, RAID, or an
  uncertain partition layout prevents safe automation, stop the automatic
  alongside path and explain that manual preparation is required.
- Never promise that another OS can be preserved until the proposed operations
  have been reviewed and tested on that exact disk layout.

For Windows dual-boot guidance, explain that users should back up important data,
save their BitLocker recovery key, disable Windows Fast Startup, and fully shut
down Windows before resizing partitions. Do not attempt to disable BitLocker or
change Windows settings automatically.

## Implementation status

Calamares remains the intended installer framework. The current repository does
not yet contain a configured Calamares application, branded welcome module,
partitioning configuration, bootloader integration, or end-to-end installation
tests. These requirements are the implementation contract; do not label the ISO
dual-boot-ready until automated and manual tests cover UEFI/GPT installs,
Windows 10/11 alongside installs, Linux alongside installs, manual partitioning,
and failure/recovery paths.

## Visual acceptance criteria

- One primary action per screen; plain-language labels.
- No cluttered sidebars or unnecessary setup questions.
- Consistent dark graphite palette with subtle silver accents.
- Progress and errors are visible and understandable.
- Keyboard navigation, readable contrast, and sensible scaling on laptop and
  handheld displays.
