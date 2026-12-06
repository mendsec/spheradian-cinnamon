#!/usr/bin/env bash
set -euo pipefail

STATE_FILE="${XDG_RUNTIME_DIR:-/tmp}/spheradian-domain.idx"
DOMAINS=(
  "■ TRUSTED // WORK|trusted|#2EFF85"
  "● ISOLATED // APP|isolated|#24C7FF"
  "◆ UNTRUSTED // NET|untrusted|#FFAD1F"
  "▲ DISP // RED|disposable|#FF2938"
  "★ CORE // VAULT|core|#C252FF"
)

idx=0
if [[ -f "${STATE_FILE}" ]]; then
  idx="$(cat "${STATE_FILE}" 2>/dev/null || echo 0)"
fi
if ! [[ "${idx}" =~ ^[0-9]+$ ]] || (( idx >= ${#DOMAINS[@]} )); then
  idx=0
fi

if [[ "${1:-}" == "--next" ]]; then
  idx=$(( (idx + 1) % ${#DOMAINS[@]} ))
  printf '%s\n' "${idx}" > "${STATE_FILE}"
  IFS='|' read -r label cls _color <<< "${DOMAINS[${idx}]}"
  if command -v notify-send >/dev/null 2>&1; then
    notify-send -u low "Trust Domain" "${label}" || true
  fi
  pkill -RTMIN+8 waybar 2>/dev/null || true
  exit 0
fi

IFS='|' read -r label cls _color <<< "${DOMAINS[${idx}]}"
printf '{"text":"%s  ·  PLANISPHERE","class":"%s"}\n' "${label}" "${cls}"
