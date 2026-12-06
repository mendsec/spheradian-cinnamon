# Changelog

All notable changes to **Spheradian Workstation** are documented in this file.
Versioning follows [Semantic Versioning](https://semver.org/) and advances only when milestone exit gates in [`docs/00-VISION-AND-ROADMAP.md`](docs/00-VISION-AND-ROADMAP.md) are met.

## [Unreleased]
### Added
- Complete 2D Planisphere design, architecture, UI/UX, and least-privilege security documentation (`docs/00..03`).
- `VERSION` (`0.1.0-alpha.1`), `SECURITY.md`, `pyproject.toml`, `.pre-commit-config.yaml`, and gated CI/Release GitHub Actions workflows.

## [0.1.0-alpha.1] - 2026-12-06
### Added
- Design tokens (`tokens/spheradian-workstation.json`) synchronized with Spheradian `15-visual-system.md` + Workstation OS FUI.
- Theme generator (`scripts/build_theme.py`) for GTK3, GTK4, Cinnamon, Metacity, and `wallpaper.svg`.
- Niri (`v26.04`) Planisphere configuration (`niri/config.kdl`) with `br` `pc105` keymap, `Alt`/`Super`/`F1`/`F2` bindings, and Trust Domain borders.
- Waybar, Fuzzel, and Mako Workstation OS configurations.
- Isolated Debian 13 (`trixie`) QEMU/KVM VM lab (`vm/`) with SDL2 GL (`--gl`) and Podman Niri builder (`vm/build-niri-trixie.sh`).
