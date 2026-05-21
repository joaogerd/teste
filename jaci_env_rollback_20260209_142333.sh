#!/usr/bin/env bash
set -euo pipefail

ts="20260209_142333"
echo "[INFO] Rolling back Jaci env changes from 20260209_142333"

# Restore originals from backup directory
backup_dir="/home2/joao.gerd/HOME_LEGACY_BACKUP/20260209_142333"

restore() {
  local f="$1"
  if [[ -f "$backup_dir/$f" ]]; then
    echo "[INFO] Restoring $f"
    cp -a "$backup_dir/$f" "$HOME/$f"
  fi
}

restore ".bash_profile"
restore ".bash_login"
restore ".bashrc"
restore ".profile"
restore ".condarc"

echo "[INFO] Rollback done. Re-login to apply."
