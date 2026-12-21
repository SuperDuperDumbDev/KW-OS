# KW OS Hipster mode

Hipster mode is the optional Hyprland Wayland session. It lives alongside KDE
Plasma; it does not replace or uninstall the default desktop.

## Included starter environment

- **Hyprland:** tiling Wayland compositor.
- **Waybar:** status bar with workspaces, clock, audio, network, battery, and tray.
- **Wofi:** application launcher.
- **Mako:** notification daemon.
- **Foot:** terminal with the KW OS purple palette.
- **Hyprpaper:** wallpaper daemon, using a PNG rendered from the original KW OS
  SVG wallpaper.
- **XDG portals:** Hyprland portal for screen capture and GTK/KDE portal backends
  for desktop integration.
- **Utilities:** grim, slurp, wl-clipboard, brightnessctl, playerctl, and
  pavucontrol.

The default user configuration is installed from `/etc/skel` for the live user.
The Hyprland configuration uses the current Lua format in
`~/.config/hypr/hyprland.lua`; the legacy `hyprland.conf` file is retained only
as a reference for older Hyprland releases.

## Default keyboard shortcuts

| Shortcut | Action |
|---|---|
| Super + Enter | Open Foot terminal |
| Super + D | Open Wofi app launcher |
| Super + E | Open Dolphin |
| Super + Q | Close active window |
| Super + M | Exit Hyprland |
| Super + V | Toggle floating window |
| Super + P | Toggle pseudotile |
| Super + J | Toggle split |
| Super + Arrow keys | Move focus |
| Super + 1–0 | Switch workspace 1–10 |
| Super + Shift + 1–0 | Move active window to workspace |
| Print | Capture screen to clipboard |
| Super + Print | Select region and copy screenshot |

Audio and brightness keys are mapped where the device exposes those key events.

## Graphics compatibility

Hyprland depends on a working Wayland graphics stack. Intel and AMD systems are
the initial targets for validation. NVIDIA configurations can require additional
driver-specific setup and may be less reliable; users must be able to return to
the Normal KDE session if Hipster mode fails. Do not promise universal NVIDIA
compatibility before hardware testing.

## Current status

The x86_64 live image includes the Hyprland package stack and starter dotfiles.
The Lua configuration is syntax-checked by the profile validation workflow.
This does not yet prove the session boots correctly on physical GPUs or that all
portal, suspend/resume, multi-monitor, and input behavior works. The final mode
selector and end-to-end session switching still need implementation and testing.
