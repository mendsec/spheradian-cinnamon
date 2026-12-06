#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR="${ROOT_DIR}/backups"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_FILE="${BACKUP_DIR}/cinnamon-raw-${STAMP}.dconf"

mkdir -p "${BACKUP_DIR}"
echo "[1/5] Backing up current Cinnamon dconf state -> ${BACKUP_FILE}"
if command -v dconf >/dev/null 2>&1 && dconf dump /org/cinnamon/ > "${BACKUP_FILE}" 2>/dev/null; then
  ln -sfn "cinnamon-raw-${STAMP}.dconf" "${BACKUP_DIR}/latest-cinnamon.dconf"
else
  echo "Warning: could not dump dconf (dconf-cli missing or no active DBus session); continuing."
fi

echo "[2/5] Building Spheradian-Workstation theme..."
python3 "${ROOT_DIR}/scripts/build_theme.py"

echo "[3/5] Installing theme, applet, and desklet..."
mkdir -p "${HOME}/.themes" "${HOME}/.local/share/cinnamon/applets" "${HOME}/.local/share/cinnamon/desklets"
rm -rf "${HOME}/.themes/Spheradian-Workstation"
cp -r "${ROOT_DIR}/dist/Spheradian-Workstation" "${HOME}/.themes/Spheradian-Workstation"
rm -rf "${HOME}/.local/share/cinnamon/applets/spheradian-hud@spheradian.org"
cp -r "${ROOT_DIR}/applets/spheradian-hud@spheradian.org" "${HOME}/.local/share/cinnamon/applets/"
rm -rf "${HOME}/.local/share/cinnamon/desklets/workstation-telemetry@spheradian.org"
cp -r "${ROOT_DIR}/desklets/workstation-telemetry@spheradian.org" "${HOME}/.local/share/cinnamon/desklets/"

echo "[4/5] Applying Workstation OS + Spheradian Cinnamon settings..."
gsettings set org.cinnamon.theme name "Spheradian-Workstation"
gsettings set org.cinnamon.desktop.interface gtk-theme "Spheradian-Workstation"
gsettings set org.cinnamon.desktop.wm.preferences theme "Spheradian-Workstation"
gsettings set org.cinnamon.desktop.background picture-uri "file://${HOME}/.themes/Spheradian-Workstation/wallpaper.svg"
gsettings set org.cinnamon.desktop.background picture-options "zoom"

# Top Orientation Strip (36px top panel)
gsettings set org.cinnamon panels-enabled "['1:0:top']"
gsettings set org.cinnamon panels-height "['1:36']"

# Snappy performance transitions (<= 120ms)
gsettings set org.cinnamon desktop-effects-close-time 100 2>/dev/null || true
gsettings set org.cinnamon desktop-effects-map-time 100 2>/dev/null || true
gsettings set org.cinnamon desktop-effects-minimize-time 100 2>/dev/null || true

# Inject spheradian-hud@spheradian.org into enabled-applets if not already present
CURRENT_APPLETS="$(gsettings get org.cinnamon enabled-applets)"
if [[ "${CURRENT_APPLETS}" != *"spheradian-hud@spheradian.org"* ]]; then
  NEW_APPLETS="${CURRENT_APPLETS%]}, 'panel1:center:0:spheradian-hud@spheradian.org:99']"
  gsettings set org.cinnamon enabled-applets "${NEW_APPLETS}"
fi

# Enable workstation-telemetry@spheradian.org desklet if not already present
CURRENT_DESKLETS="$(gsettings get org.cinnamon enabled-desklets 2>/dev/null || echo '@as []')"
if [[ "${CURRENT_DESKLETS}" != *"workstation-telemetry@spheradian.org"* ]]; then
  if [[ "${CURRENT_DESKLETS}" == "@as []" || "${CURRENT_DESKLETS}" == "[]" ]]; then
    gsettings set org.cinnamon enabled-desklets "['workstation-telemetry@spheradian.org:0:960:72']"
  else
    NEW_DESKLETS="${CURRENT_DESKLETS%]}, 'workstation-telemetry@spheradian.org:0:960:72']"
    gsettings set org.cinnamon enabled-desklets "${NEW_DESKLETS}"
  fi
fi

echo "[5/5] Configuring GNOME Terminal Workstation OS palette..."
TERM_PROFILE="$(gsettings get org.gnome.Terminal.ProfilesList default 2>/dev/null | tr -d "'")" || true
if [[ -n "${TERM_PROFILE}" ]] && command -v dconf >/dev/null 2>&1; then
  TERM_PATH="/org/gnome/terminal/legacy/profiles:/:${TERM_PROFILE}/"
  dconf write "${TERM_PATH}use-theme-colors" "false"
  dconf write "${TERM_PATH}background-color" "'#0B1020'"
  dconf write "${TERM_PATH}foreground-color" "'#E8EDF5'"
  dconf write "${TERM_PATH}bold-color-same-as-fg" "false"
  dconf write "${TERM_PATH}bold-color" "'#4FD1C5'"
fi

echo "Done! Reload Cinnamon (Alt+F2 -> r -> Enter) to activate all shell & applet changes."
