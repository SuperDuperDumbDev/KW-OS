# KW OS gaming compatibility

## Windows game compatibility

The x86_64 live image includes Steam and Wine:

- **Steam** provides Valve's Steam Play interface.
- **Proton** is managed and downloaded by the Steam client; it is not a separate system-wide Arch package that KW OS should bundle manually. Steam's Proton Experimental compatibility tool is enabled by default in the client.
- **Wine** is included for Windows applications and non-Steam games. Wine Gecko and Wine Mono are optional compatibility components; to keep the live ISO smaller, they are not prebundled and can be installed when needed.

The KDE application menu includes **KW OS Gaming Mode**, which starts `steam -bigpicture`. Closing Big Picture returns to the regular KDE desktop because Steam runs as a desktop application rather than replacing the Plasma session.\n\nSteam requires the Arch Linux `multilib` repository. The ISO build enables that repository in its isolated Archiso profile; it does not change the user's host system.

## Performance and compatibility

Installing Proton or Wine does not guarantee that every Windows game will run or achieve native performance. Results depend on the game, GPU, Vulkan driver, CPU, kernel, anti-cheat support, and game-specific configuration.

The x86_64 live image includes Mesa OpenGL support, the Vulkan loader and diagnostic tools, plus AMD (`vulkan-radeon`) and Intel (`vulkan-intel`) Vulkan drivers in both 64-bit and 32-bit variants for Steam compatibility. NVIDIA proprietary Vulkan support is intentionally not bundled as a fixed driver: `nvidia-utils` and its 32-bit counterpart must match the NVIDIA kernel driver selected for the target system. Nouveau/NVK is a separate open-source NVIDIA path and is not treated as equivalent to the proprietary driver.

Steam downloads its Proton runtime when the user enables or selects Steam Play and launches a compatible game. An internet connection and sufficient storage are required. Proton versions should be updated through Steam rather than frozen into the ISO.

## Image scope

These packages currently belong to the x86_64 live-image package selection. The repository still does not have a production-ready installer or installed-system package profile, so this must not be described as proof that a completed installation already exists.
