#!/usr/bin/env bash
set -euo pipefail
echo "[INFO] Rollback para estado anterior (20260209_143128)"

cp -a "/home2/joao.gerd/HOME_LEGACY_BACKUP/20260209_143128"/.bash* "/home2/joao.gerd/" 2>/dev/null || true
cp -a "/home2/joao.gerd/HOME_LEGACY_BACKUP/20260209_143128"/.profile "/home2/joao.gerd/" 2>/dev/null || true
cp -a "/home2/joao.gerd/HOME_LEGACY_BACKUP/20260209_143128"/.condarc "/home2/joao.gerd/" 2>/dev/null || true

echo "[INFO] Rollback concluido. Relogue."
