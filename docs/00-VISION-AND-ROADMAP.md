# 00 — Vision, Roadmap & Release Governance

## 1. Mission
**Spheradian Workstation** is the daily-driver 2D (**Planisphere**) desktop environment and test lab for [Spheradian](https://github.com/spheradian/spheradian). It validates ergonomics, keyboard-first spatial navigation, visual hierarchy, and performance on real Linux workloads before and alongside the 3D `wgpu`/Smithay compositor.

It combines:
- **Workstation OS FUI** (Rudy Pagnel): deep obsidian/slate surfaces (`#0B1020` / `#141B2D`), `1 px` `#23304D` hairlines, sharp tactical geometry, and monospace telemetry.
- **Spheradian Visual & Interaction System**: `36 px` Top Orientation Strip, **Scrollable Ribbon + Vertical Galaxies** (Niri), compositor-owned **Trust Domain** borders, and **Calm-When-Idle** rendering.

---

## 2. Milestones & Gated Release Schedule

Releases **never** auto-increment on every commit. A new tag (`vX.Y.Z`) is cut **only** when every exit criterion of the target milestone is verified green in CI and tested in the isolated QEMU/KVM lab:

| Version | Milestone | Scope | Exit Criteria |
|---|---|---|---|
| **`v0.1.0`** | **Foundation & VM Lab** | Token generator, Cinnamon/GTK/Metacity theme, Niri Planisphere base, Waybar/Fuzzel/Mako, Debian 13 QEMU/KVM lab | All unit tests + `shellcheck` + CI green; Niri boots cleanly with `virgl` SDL2 GL and `br` ABNT2 keymap |
| **`v0.2.0`** | **Planisphere Ergonomics** | Full Spheradian keymap parity (`04-interaction-specification.md`), interactive Trust Domain switcher in Waybar/IPC, `xwayland-satellite` isolated X11 bridge | `<= 2` keystrokes to focus any window; zero DBus activation stalls (`< 300 ms` app launch); documented usability notes |
| **`v0.3.0`** | **Daily-Driver Polish** | Light & High-Contrast accessibility variants (`15-visual-system.md`), `reduced-motion` profile, complete `niri-portals` + screen-sharing/audio validation | WCAG AA contrast verified by test; `reduced-motion` mode tested; reproducible install on bare-metal Debian/Ubuntu |
| **`v1.0.0`** | **Production 2D Planisphere** | Stable daily-driver release aligned with Spheradian `M3` | Full CI + release checksums + zero open high/critical security findings |
