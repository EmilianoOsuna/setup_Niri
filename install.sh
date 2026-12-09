#!/usr/bin/env bash
# Instala el setup niri + noctalia. Uso: ./install.sh
set -euo pipefail
cd "$(dirname "$0")"

[[ $EUID -ne 0 ]] || { echo "No lo corras como root; pide sudo cuando lo necesita."; exit 1; }
command -v pacman >/dev/null || { echo "Solo funciona en distros basadas en Arch."; exit 1; }

ask() { read -rp "$1 [s/N] " r; [[ $r =~ ^[sSyY]$ ]]; }
ts=$(date +%Y%m%d-%H%M%S)

# ── 1. Paquetes: repos con pacman, el resto del AUR ─────────────────────────
repo=() aur=()
while read -r p; do
  [[ -z $p || $p == \#* ]] && continue
  if pacman -Si "$p" &>/dev/null; then repo+=("$p")
  elif [[ $p == noctalia ]]; then aur+=(noctalia-git)   # fuera de CachyOS solo está en el AUR
  else aur+=("$p"); fi
done < packages.txt

sudo pacman -S --needed "${repo[@]}"
if ((${#aur[@]})); then
  helper=$(command -v paru || command -v yay || true)
  [[ -n $helper ]] || { echo "Instala paru o yay y vuelve a correrlo. Faltan del AUR: ${aur[*]}"; exit 1; }
  "$helper" -S --needed "${aur[@]}"
fi

# ── 2. Configs: respalda cada archivo que ya tengas y copia el del repo ─────
put() {
  if [[ -e $2 || -L $2 ]]; then mv "$2" "$2.bak.$ts" && echo "respaldo: $2.bak.$ts"; fi
  mkdir -p "$(dirname "$2")" && cp "$1" "$2"
}
while IFS= read -r -d '' f; do put "$f" "$HOME/.$f"; done < <(find config -type f -print0)
put home/.zshrc "$HOME/.zshrc"

mkdir -p ~/Pictures/Wallpapers ~/Pictures/Screenshots
cp --update=none wallpapers/* ~/Pictures/Wallpapers/

gsettings set org.gnome.desktop.interface gtk-theme adw-gtk3-dark || true
gsettings set org.gnome.desktop.interface color-scheme prefer-dark || true
gsettings set org.gnome.desktop.interface icon-theme Yaru || true

[[ $SHELL == */zsh ]] || ! ask "¿Cambiar tu shell a zsh?" || chsh -s /usr/bin/zsh

# ── 3. Login (sddm + tema Silent): toca /etc y /usr/share ───────────────────
if ask "¿Instalar la pantalla de login? Reemplaza tu login manager actual."; then
  t=/usr/share/sddm/themes/silent
  sudo install -Dm644 sddm/silent.conf "$t/configs/dotfiles.conf"
  sudo install -Dm644 wallpapers/4.png "$t/backgrounds/dotfiles.png"
  sudo sed -i 's|^ConfigFile=.*|ConfigFile=configs/dotfiles.conf|' "$t/metadata.desktop"
  sudo install -Dm644 -t /etc/sddm.conf.d sddm/10-wayland.conf sddm/20-silent.conf
  # /etc/sddm.conf gana sobre sddm.conf.d: si fija otro tema, lo cambiamos.
  [[ -f /etc/sddm.conf ]] && sudo sed -i 's/^Current=.*/Current=silent/' /etc/sddm.conf
  sudo systemctl enable --force sddm
fi

echo
echo "Listo. Cierra sesión (o reinicia) y entra a la sesión 'niri'."
