# 01 — System Architecture

## 1. Single Source of Truth (`tokens/`)
All visual artifacts (Niri borders, Waybar, Fuzzel, Mako, Cinnamon, GTK3/GTK4, Metacity, and SVG/PNG wallpaper) derive from [`tokens/spheradian-workstation.json`](../tokens/spheradian-workstation.json).

```
tokens/spheradian-workstation.json
   ├── scripts/build_theme.py ──▶ dist/Spheradian-Workstation/ (GTK3, GTK4, Cinnamon, Metacity, wallpaper.svg)
   └── niri/ (config.kdl, waybar/, fuzzel/, mako/)
```

## 2. Runtime Stack

| Layer | Primary (Wayland / Planisphere) | Fallback (X11) |
|---|---|---|
| **Compositor / WM** | `niri` (`v26.04`, Rust + Smithay) | Cinnamon / Muffin |
| **Top Orientation Strip** | `waybar` (`36 px`, IPC-driven) | `spheradian-hud@spheradian.org` applet |
| **Command Palette** | `fuzzel` (`Alt+Space` / `Super+Space`) | Cinnamon Menu |
| **Notifications** | `mako` (`1px #23304D`, `#FF2938` critical) | Cinnamon OSD |
| **Background** | `swaybg` (`wallpaper.png`) | `nemo-desktop` |
| **Test Isolation** | QEMU/KVM (`debian:trixie`, SDL2 GL) + Podman builder | — |

## 3. Performance Principles
- **Calm When Idle:** `swaybg` is static; `waybar` polls CPU/MEM at `5 s` intervals; Niri renders only on damage/input.
- **Fast App Activation:** `dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP` runs at session startup to prevent 25 s `xdg-desktop-portal` DBus timeouts.
- **Clean Code:** Python generators and tests are modular, typed, linted with `ruff` (including Bandit `S` rules), and shell scripts pass `shellcheck` + `shfmt`.
