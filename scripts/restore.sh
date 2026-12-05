#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LATEST="${ROOT_DIR}/backups/latest-cinnamon.dconf"

if [[ ! -f "${LATEST}" ]]; then
  echo "No backup found at ${LATEST}" >&2
  exit 1
fi

echo "Restoring Cinnamon dconf from ${LATEST}..."
dconf load /org/cinnamon/ < "${LATEST}"
echo "Restored! Reload Cinnamon (Alt+F2 -> r -> Enter) to apply."
