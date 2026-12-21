# KW OS operating modes

KW OS has four user-selectable operating modes. These are software profiles and
sessions on one installed system, not four separate distributions or separate
installations. Switching modes must not remove applications or affect personal
files.

## 1. Normal mode — everyday desktop

**Purpose:** daily use, web browsing, school/work, communication, media, and general
computing.

- Starts the standard KDE Plasma desktop session.
- Uses balanced visual effects and power behavior supported by the device.
- Keeps background services limited to useful system functions.
- Gaming utilities and launchers remain optional.
- This is the default mode after installation and at login.

## 2. Lite mode — low-resource desktop

**Purpose:** older PCs, low-memory devices, and users who prefer responsiveness over
desktop effects.

- Keeps KDE Plasma for a familiar desktop, but applies a lightweight settings
  profile.
- Turns off or reduces animations, blur, transparency, and other nonessential
  visual effects.
- Avoids starting optional gaming launchers, overlays, and nonessential autostart
  applications.
- Uses conservative background-service and power settings without disabling
  essential security, networking, audio, update, or hardware services.
- Does not promise to make unsupported hardware compatible or compensate for
  inadequate RAM/graphics hardware.

Lite mode must be reversible. It must not uninstall packages, change user data,
or permanently alter the user's normal desktop settings. Save and restore the
user's previous KDE settings cleanly.

## 3. Gaming mode — Steam Big Picture

**Purpose:** controller-first gaming on desktops, laptops, and handheld PCs.

- Starts Steam directly in Big Picture mode, ideally through a Gamescope session
  when the GPU, driver, display server, and device support it.
- Provides controller-friendly navigation and supports keyboard/mouse fallback.
- Keeps normal KDE Plasma installed and available.
- Offers an obvious **Return to KDE Desktop** action.
- Uses suitable GPU/Vulkan drivers and 32-bit graphics libraries for Steam.
- If Gamescope fails, provide a safe fallback to Steam Big Picture inside Plasma.

Gaming mode does not guarantee every game, anti-cheat system, controller, or GPU
will be compatible. Proton is managed by Steam.

## 4. Hipster mode — Hyprland

**Purpose:** a keyboard-driven, highly customizable Wayland desktop for users who
want a modern tiling workflow and a distinct visual style.

- Starts **Hyprland** as its own Wayland session.
- Includes a practical companion setup: Waybar panel, Wofi app launcher,
  Mako notifications, Hyprpaper wallpaper support, Foot terminal, and the
  Hyprland XDG desktop portal.
- Ships with a coherent KW OS configuration and restrained purple visual identity,
  while allowing users to customize keybinds, layouts, animations, and themes.
- Provides working network, audio, Bluetooth (when hardware is present), screen
  sharing, polkit authentication, and file-picker integration.
- Includes a clear way to log out of Hipster mode and select Normal KDE Plasma.
- Does not replace or uninstall KDE Plasma; both sessions coexist.

Hyprland is a separate desktop session, not a KDE theme. It requires compatible
Wayland graphics drivers and may behave differently across GPUs. Provide a
documented fallback to the Normal session if Hyprland cannot start.

## Mode selection and switching

The intended user experience:

- A simple **Choose your mode** step during first-run setup, with Normal selected
  by default.
- A mode switcher available from the desktop's application menu or KW OS settings.
- Login/session choices: Normal (KDE Plasma), Lite (KDE Plasma), Gaming (Steam Big
  Picture), and Hipster (Hyprland).
- Switching graphical sessions may require logging out and starting another
  session; explain this before switching.
- Always provide a reliable route back to Normal KDE Plasma.
- Mode selection must never change partitions, remove applications, or delete
  user data.

See [Hipster mode details](HIPSTER-MODE.md) for its starter applications, shortcuts, and hardware caveats.

## Implementation status

These four modes are the approved product specification. They are **not yet
implemented or validated** as complete user-selectable modes in the current
preview ISO. The repository still needs:

- A reversible Lite profile for KDE settings and optional autostart behavior.
- A Gaming session/launcher, Steam Big Picture startup, Gamescope integration,
  and tested return-to-Plasma path.
- A Hipster Hyprland session, packaged companion tools, KW OS configuration,
  portal/polkit integration, and tested fallback to Plasma. A starter Lua
  configuration and Waybar/Wofi/Mako settings now ship in the live-image
  skeleton; this is not yet a tested, complete session integration.
- A mode selector and login/session integration.
- Tests on real Intel, AMD, and NVIDIA hardware, plus laptop and handheld input.
- Safe fallbacks when a selected session or required graphics component is
  unavailable.

Do not advertise these modes as fully available until they have been built and
tested. Keep Normal mode as the reliable default.
