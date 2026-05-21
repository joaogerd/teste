# ================= BASH PROFILE ROUTER =================
HOST=$(hostname -s)

if [[ "$HOST" == ian* || "$HOST" == jaci* ]]; then
  export JACI_ENV=1
  [[ -f "$HOME/.profile.jaci" ]] && . "$HOME/.profile.jaci"
  [[ -f "$HOME/.bashrc.jaci"  ]] && . "$HOME/.bashrc.jaci"
else
  export JACI_ENV=0
  [[ -f "$HOME/.profile.legacy" ]] && . "$HOME/.profile.legacy"
  [[ -f "$HOME/.bashrc.legacy"  ]] && . "$HOME/.bashrc.legacy"
fi
