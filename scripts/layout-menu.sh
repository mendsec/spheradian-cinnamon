#!/usr/bin/env bash
set -euo pipefail

CHOICE="$(printf '%s\n' \
  '1. Fita Meia-Tela (50%)' \
  '2. Fita Compacta (33%)' \
  '3. Fita Ampla (67%)' \
  '4. Alternar Janela Sobreposta (Floating)' \
  '5. Maximizar Coluna (Tela Cheia)' \
  '6. Overview / Galaxies [F2]' \
  '7. Editar Config (config.kdl)' \
  | fuzzel --dmenu --prompt='⚙ Layout ❯ ')" || exit 0

case "${CHOICE}" in
  1.*)
    niri msg action move-window-to-tiling 2>/dev/null || true
    niri msg action set-column-width "50%"
    ;;
  2.*)
    niri msg action move-window-to-tiling 2>/dev/null || true
    niri msg action set-column-width "33.333%"
    ;;
  3.*)
    niri msg action move-window-to-tiling 2>/dev/null || true
    niri msg action set-column-width "66.667%"
    ;;
  4.*) niri msg action toggle-window-floating ;;
  5.*) niri msg action maximize-column ;;
  6.*) niri msg action toggle-overview ;;
  7.*) niri msg action spawn -- foot -e nano "${HOME}/.config/niri/config.kdl" ;;
esac
