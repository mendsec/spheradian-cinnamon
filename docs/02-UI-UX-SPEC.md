# 02 — UI/UX Specification (2D Planisphere + Workstation OS)

## 1. Visual Language (`15-visual-system.md` + Workstation OS)
- **Surfaces:** `bg.canvas` `#0B1020`, `bg.panel` `#141B2D`, `bg.elevated` `#16284C`, `border.hairline` `#23304D`.
- **Typography:** `Inter` (UI) + `JetBrains Mono` (telemetry, badges, launcher, `foot`), with `Ubuntu` / `Ubuntu Mono` fallbacks.
- **Geometry:** Sharp tactical radii (`4 px`–`6 px`), `1 px` solid borders, zero heavy blur.

## 2. Spatial Navigation Model (Niri Planisphere)
- **Default Horizontal Ribbon:** Windows open side-by-side (`50%` default, toggleable `33% / 50% / 67%` via `⚙ LAYOUT` or `Super+R`), stretching smoothly to the right as new columns open.
- **Hot-Edge Panning (`0001-hot-edge-panning.patch`):** Moving the cursor to the left or right `4 px` screen edge pans along the horizontal ribbon (`380 ms` cooldown).
- **Vertical Galaxies (Workspaces):** `G1..G4` stacked vertically (`Ctrl+1..4`, `Super+1..4`, or `Super+Shift+Scroll`).
- **Cosmic Overview:** `F2` / `Super+F2` / `Super+O` / `Alt+O` zooms out to show all Galaxies and allows drag-and-drop across Galaxies.
- **Floating / Overlap Toggle:** `Super+V` / `Alt+V` (or `⚙ LAYOUT`) switches any window between side-by-side ribbon and free-floating overlap (`Super+Left-Click` drag).

## 3. ChromeOS-Inspired Productivity Shelf (`waybar`)
Bottom `42 px` persistent Shelf:
- **Left:** `◎ APPS` (`fuzzel`), `❯_ TERM` (`foot`), `▤ FILES` (`nemo`), `⊞ GALAXIES [F2]`
- **Center:** Interactive Trust Domain switcher (`■ TRUSTED // WORK  ·  PLANISPHERE`)
- **Right:** `⚙ LAYOUT` (`layout-menu.sh`), `? ATALHOS [F1]`, `CPU`, `MEM`, `CLOCK`

## 4. Trust Domain Visual Encoding
Compositor-drawn `2 px` borders (clients cannot forge or overwrite them):

| Domain | Color | Motif | Example Apps |
|---|---|---|---|
| `CoreVault` | `#C252FF` | `★` | Credential/key managers |
| `TrustedWork` | `#2EFF85` | `■` | `foot`, `gnome-terminal`, editors |
| `IsolatedApp` | `#24C7FF` | `●` | `nemo`, file managers |
| `UntrustedNet` | `#FFAD1F` | `◆` | Browsers (`firefox`, `chromium`) |
| `DisposableRed` | `#FF2938` | `▲` | Ephemeral / critical alerts |

## 5. Keyboard-First Parity (`pc105` / `br` ABNT2)
- `F1` / `Super+F1` / `Super+/` — Native Hotkey Overlay
- `F2` / `Super+F2` / `Alt+O` / `Super+O` — Planisphere Overview
- `Alt+Tab` / `Super+Tab` — MRU Window Switcher (`CMP-03`)
- `Alt+Space` / `Super+Space` — Fuzzel Command Palette
- `Alt+Enter` / `Super+Enter` — `foot` Terminal
- `Alt+E` / `Super+E` — File Manager (`nemo`)
- `Super+Shift+←/→` — Reorder/swap column in ribbon
- `Super+Shift+1..4` / `Ctrl+Shift+1..4` — Teleport window to Galaxy
- `Alt+Q` / `Alt+F4` / `Super+Q` — Close Window
