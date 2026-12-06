# 02 — UI/UX Specification (2D Planisphere + Workstation OS)

## 1. Visual Language (`15-visual-system.md` + Workstation OS)
- **Surfaces:** `bg.canvas` `#0B1020`, `bg.panel` `#141B2D`, `bg.elevated` `#16284C`, `border.hairline` `#23304D`.
- **Typography:** `Inter` (UI) + `JetBrains Mono` (telemetry, badges, launcher), with `Ubuntu` / `Ubuntu Mono` fallbacks.
- **Geometry:** Sharp tactical radii (`4 px`–`6 px`), `1 px` solid borders, zero heavy blur.

## 2. Spatial Navigation Model (Niri)
- **Horizontal Ribbon (Planisphere):** Windows open as side-by-side columns (`50%` default, toggleable `33% / 50% / 67%` via `Super+R`, maximize via `F11` / `Super+F`).
- **Vertical Galaxies (Workspaces):** `G1..G4` stacked vertically (`Ctrl+1..4` or `Ctrl+Alt+Up/Down`).
- **Cosmic Overview:** `F2` / `Super+O` / `Alt+O` zooms out to show all Galaxies and open windows.

## 3. Trust Domain Visual Encoding
Compositor-drawn `2 px` borders (clients cannot forge or overwrite them):

| Domain | Color | Motif | Example Apps |
|---|---|---|---|
| `CoreVault` | `#C252FF` | `★` | Credential/key managers |
| `TrustedWork` | `#2EFF85` | `■` | `gnome-terminal`, editors |
| `IsolatedApp` | `#24C7FF` | `●` | `nemo`, file managers |
| `UntrustedNet` | `#FFAD1F` | `◆` | Browsers (`firefox`, `chromium`) |
| `DisposableRed` | `#FF2938` | `▲` | Ephemeral / critical alerts |

## 4. Keyboard-First Parity (`pc105` / `br` ABNT2)
All core flows work with **both** `Super` (native/grabbed) and `Alt`/`F`-keys (nested VM friendly):
- `F1` / `Super+/` — Native Hotkey Overlay (also clickable `? ATALHOS [F1]` in Waybar)
- `F2` / `Alt+O` / `Super+O` — Planisphere Overview
- `Alt+Space` / `Super+Space` — Fuzzel Command Palette
- `Alt+Enter` / `Super+Enter` — Terminal
- `Alt+E` / `Super+E` — File Manager (`nemo`)
- `Alt+Q` / `Alt+F4` / `Super+Q` — Close Window
