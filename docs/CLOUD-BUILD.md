# Cloud ISO build

The GitHub Actions workflow builds the x86_64 ISO with Archiso inside an Arch
Linux container. It downloads the source tarball rather than using
`actions/checkout` because this repository uses Git's SHA-256 object format.

## Automated checks

- **Validate KW OS profile** checks package names against the enabled Arch
  repositories, validates package-list hygiene, parses the default wallpaper
  SVG, checks the KW OS branding, and syntax-checks the Hyprland Lua config.
- **QEMU ISO boot smoke test** runs after a successful build. It verifies the
  SHA-256 checksum, boots the ISO in a UEFI virtual machine, and looks for the
  KW OS desktop branding in a captured screen.

A successful QEMU smoke test proves only that the image reached the live
desktop in that virtual environment. It does not prove compatibility with every
physical GPU, Wi-Fi adapter, laptop, handheld, installer target, or game.
Hardware validation and safe installer tests remain separate release gates.

You can inspect the workflow runs from the GitHub Actions tab on a phone. A
release is published only if the ISO fits GitHub's per-asset size limit and the
build/checksum steps succeed.
