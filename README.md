# Spheradian Cinnamon — Workstation OS Edition

> **Daily-driver Cinnamon desktop experience bridging Rudy Pagnel's *Workstation OS* FUI aesthetic with [Spheradian](https://github.com/spheradian/spheradian) spatial & trust-domain workflows.**

## Vision & Roadmap

This project lets you live in the Spheradian design language every day on **Cinnamon (6.x)** while finding the sweet spot between **performance**, **productivity**, and **innovation**:

1. **Phase 1 — Workstation OS Aesthetic (Current):**
   - Deep obsidian/slate dark mode (`#0B1020` canvas, `#141B2D` panels) inspired by Rudy Pagnel's *Beyond the Screen: Designing Fictional User Interfaces for Film & Games* (**Workstation OS** / *Directorate of Strategic Intelligence*).
   - Crisp `1 px` `#23304D` hairlines, zero-blur sharp tactical geometry (`4 px`–`6 px` radii), monospace telemetry headers, and high-contrast `#4FD1C5` / `#4C8DFF` active accents.
   - Styled **Cinnamon Shell** (`36 px` Top Orientation Strip), **GTK 3 / GTK 4** (Nemo file explorer, dialogs, headerbars), **Muffin/Metacity** window borders, and **GNOME Terminal** profile.
   - **`workstation-telemetry@spheradian.org` Desklet**: Calm-when-idle tactical HUD panel (CPU, RAM, load average, uptime, and Trust Domain quick reference).

2. **Phase 2 — Spheradian Daily-Driver Bridge (Included & Evolving):**
   - **`spheradian-hud@spheradian.org` Applet**: Top Orientation Strip telemetry pill showing active **Galaxy (Workspace)**, open window count, and active **Trust Domain** badge (`■ TRUSTED // WORK`, `● ISOLATED // APP`, `◆ UNTRUSTED // NET`, `▲ DISP // RED`, `★ CORE // VAULT`) with click/hotkey cycling.
   - **Planisphere-inspired 2D workflow**: Snappy `<= 120 ms` Cinnamon transitions, keyboard-first workspace/galaxy switching (`Ctrl+1..4`), quick Expo/Overview (`Super+W`), and zero-clutter top bar.

## Quick Start

```sh
# 1. Build the Spheradian-Workstation theme from design tokens
python3 scripts/build_theme.py

# 2. Run tests
python3 -m unittest discover -s tests -v

# 3. Apply theme, applet, desklet, terminal profile, and performance tweaks (backs up dconf first!)
./scripts/apply.sh
```

To revert to your exact previous Cinnamon configuration at any time:

```sh
./scripts/restore.sh
```

## Design Tokens

Tokens in [`tokens/spheradian-workstation.json`](tokens/spheradian-workstation.json) are synchronized with Spheradian's [`15-visual-system.md`](https://github.com/spheradian/spheradian/blob/main/docs/design/15-visual-system.md) and adapted for Cinnamon's GTK/St/Metacity stack.

## License

Apache-2.0
