# KW OS Learning Center

**Power without clutter.** A friendly in-system guide should be available from
System Settings as **KW OS Learning Center**. This document is the content
specification for that module and the online reference until the module ships.

## Start here

1. **Normal mode** is the default KDE Plasma desktop for everyday work.
2. Open the application launcher to find installed apps; use Dolphin for files.
3. Open System Settings to personalize display, network, sound, keyboard, and
   appearance.
4. Use the KW OS Learning Center whenever you need shortcuts or mode guidance.

## Operating modes

| Mode | What it is | How to switch |
|---|---|---|
| Normal | KDE Plasma daily desktop; default session. | Choose **Plasma** at the login screen. |
| Lite | Planned low-resource KDE profile. | Not available yet; do not claim it can be enabled. |
| Gaming | Steam Big Picture launched from KDE. | Open **KW OS Gaming Mode** from the application launcher. Exit Big Picture to return to KDE. |
| Hipster | Separate Hyprland Wayland session. | Log out, choose **Hyprland** in the SDDM session selector, then log in. Log out and choose **Plasma** to return to Normal. |

Mode switching does not mean reinstalling the OS. Switching between Plasma and
Hyprland requires ending the current graphical session. Gaming mode currently
opens Steam Big Picture as an application, not a separate Gamescope session.
Lite mode and a unified mode selector are still under development.

## Keyboard shortcuts — Hipster / Hyprland

The following are the default shortcuts in the shipped starter Lua config.
**Super** means the Windows/Command-style modifier key on most keyboards.

| Shortcut | Action |
|---|---|
| Super + Enter | Open Foot terminal |
| Super + D | Open Wofi application launcher |
| Super + E | Open Dolphin file manager |
| Super + Q | Close the active window |
| Super + M | Exit Hyprland session |
| Super + V | Toggle floating window |
| Super + P | Toggle pseudotile |
| Super + J | Toggle split layout |
| Super + Left / Right / Up / Down | Move window focus |
| Super + 1–9, 0 | Switch to workspaces 1–10 |
| Super + Shift + 1–9, 0 | Move active window to workspaces 1–10 |
| Print | Capture full screen to clipboard |
| Super + Print | Select a screen region and copy it |
| Volume keys | Raise/lower/mute audio |
| Brightness keys | Raise/lower screen brightness |
| Media play / next / previous | Control media playback |

Some laptop media and brightness keys depend on hardware support. Shortcuts may
be customized in `~/.config/hypr/hyprland.lua`.

## Keyboard shortcuts — KDE Plasma

Plasma's global shortcuts can vary by release and user customization. Open
**System Settings → Keyboard → Shortcuts** to see the exact active bindings on
your installation. The Learning Center should link directly to this page rather
than publish a potentially stale duplicate list.

## Gaming basics

- **Steam Big Picture:** controller-friendly Steam interface; launch it with
  **KW OS Gaming Mode**.
- **Proton:** Steam downloads and manages Proton compatibility tools per game.
- **Wine:** compatibility layer for Windows applications; not every program or
  game works.
- **Controllers:** connect a supported controller, then configure it in Steam.
- **Compatibility:** anti-cheat, launchers, DRM, and individual games may not
  work. No universal compatibility guarantee is made.

## Troubleshooting and safe habits

- If Hipster mode does not start, log out and choose the Plasma session.
- If a game does not launch, check its Steam compatibility settings and the
  game's ProtonDB/community reports before changing system files.
- Keep backups before partitioning, resizing, or installing another OS.
- The preview image's installer and dual-boot safety are not yet validated.
- Never run random terminal commands from the internet without understanding
  what they do.

## Learning Center interface requirements

The in-System-Settings module should provide:
- A searchable shortcut reference, grouped by desktop and task.
- Mode cards with availability labels and explicit switching instructions.
- A first-run walkthrough with short, skippable steps.
- Gaming, file management, personalization, updates, and troubleshooting guides.
- A progress indicator stored per user, with reset/replay controls.
- Keyboard navigation, screen-reader labels, and readable high-contrast text.
- Content that reflects actual installed features; unfinished modes must be
  clearly marked **Coming soon**.

## Implementation status

The guide and KDE Frameworks 6 QML KCM source are committed under
`learning-center/`. The module now compiles successfully in GitHub Actions, and
`learning-center/build.sh` installs its plugin and desktop metadata into the
Archiso airootfs overlay. The ISO build pipeline now calls this script; the next
image build and live-session verification are pending. The first version includes searchable
Hipster shortcuts, mode guidance, and a five-step quick-start tour. Tour
completion is saved per user and can be replayed. More detailed topic-by-topic
learning progress remains future work. Do not advertise the module as available
until it is integrated into the image and verified in System Settings.
