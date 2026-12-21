# KW OS operating modes

KW OS has three user-selectable operating modes. These are software profiles on
one installed system, not three separate distributions or separate installations.
The user can switch modes without reinstalling or losing files.

## 1. Normal mode — everyday desktop

**Purpose:** daily use, web browsing, school/work, communication, media, and general
computing.

- Starts the standard KDE Plasma desktop session.
- Uses the normal desktop visual effects and balanced power behavior supported by
  the device.
- Keeps background services limited to useful system functions.
- Gaming utilities and launchers remain optional; normal mode does not force a
  gaming-first interface.
- This is the default mode after installation and at login.

## 2. Lite mode — low-resource desktop

**Purpose:** older PCs, low-memory devices, and users who prefer responsiveness over
desktop effects.

- Keeps KDE Plasma for a familiar desktop, but applies a lightweight settings
  profile.
- Turns off or reduces animations, blur, transparency, and other nonessential
  visual effects.
- Uses a simpler compositor/effects configuration where supported.
- Avoids starting optional gaming launchers, overlays, and nonessential autostart
  applications.
- Uses conservative background-service and power settings without disabling
  essential security, networking, audio, update, or hardware services.
- Does not promise to make unsupported hardware compatible or compensate for
  inadequate RAM/graphics hardware.

Lite mode must be reversible. It must not uninstall packages, change user data,
or permanently alter the user's normal desktop settings. The implementation
should save and restore the user's previous KDE settings cleanly.

## 3. Gaming mode — Steam Big Picture

**Purpose:** controller-first gaming on desktops, laptops, and handheld PCs.

- Starts Steam directly in Big Picture mode, ideally through a Gamescope session
  when the GPU, driver, display server, and device support it.
- Provides controller-friendly navigation and supports keyboard/mouse fallback.
- Keeps the normal KDE Plasma desktop installed and available.
- Offers an obvious **Return to KDE Desktop** action. Exiting Steam or selecting
  that action returns to the normal Plasma session; it must not log the user out
  unexpectedly or strand them at a blank screen.
- Uses the correct GPU/Vulkan driver and 32-bit graphics libraries for Steam
  compatibility. Optional overlays such as MangoHud and GameMode should be
  opt-in, not forced on every game.
- On unsupported hardware or if Gamescope fails, provide a safe fallback to
  Steam Big Picture inside the normal Plasma session.

Gaming mode is a session choice, not a promise that every game, anti-cheat system,
controller, or GPU is compatible. Proton is managed by Steam and should be
downloaded/updated through the Steam client.

## Mode selection and switching

The intended user experience:

- A simple **Choose your mode** step during first-run setup, with Normal selected
  by default.
- A mode switcher available from the desktop's application menu or a KW OS
  settings panel.
- A clear session choice at login: Normal (KDE Plasma), Lite (KDE Plasma), or
  Gaming (Steam Big Picture).
- Switching modes should not require a reboot where the session architecture
  allows it. Switching between graphical sessions may require logging out and
  starting the other session; explain this before switching.
- Always provide a reliable route back to Normal KDE Plasma from Lite and Gaming.
- Mode selection must never change partitions, remove applications, or delete
  user data.

## Implementation status

These three modes are the approved product specification. They are **not yet
implemented or validated** in the current preview ISO. The repository still needs:

- A reversible Lite profile for KDE settings and optional autostart behavior.
- A proper Gaming session/launcher, Steam Big Picture startup, Gamescope
  integration, and a tested return-to-Plasma path.
- A small mode selector and login/session integration.
- Tests on real Intel, AMD, and NVIDIA hardware, plus laptop and handheld input.
- Safe fallbacks when Gamescope, a Vulkan driver, Steam, or a controller is
  unavailable.

Do not advertise the three modes as available in a release until those pieces
have been built and tested. Keep Normal mode as the reliable default.
