#!/usr/bin/env bash
# ============================================================================
#  install.sh — Entorno BSPWM de gh0stzk adaptado a Kali/Debian (apt)
#  18 temas · logo Kali · interfaz en español · todo en uno
#
#  Uso:   bash install.sh            (binarios precompilados, rápido)
#         bash install.sh --compile  (compila eww/yazi/clipcat/xwinwrap)
#         bash install.sh --no-greeter --no-grub   (omite login/GRUB)
#
#  NO lo ejecutes como root. Pedirá sudo cuando haga falta.
#  Hace copia de seguridad en ~/.gh0stzk-backup/<fecha> (para desinstalar).
# ============================================================================
set -u
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
BK="$HOME/.gh0stzk-backup/$STAMP"
LATEST="$HOME/.gh0stzk-backup/latest"
COMPILE=0; DO_GREETER=1; DO_GRUB=1; DEFAULT_RICE="z0mbi3"
for a in "$@"; do case "$a" in
  --compile) COMPILE=1;; --no-greeter) DO_GREETER=0;; --no-grub) DO_GRUB=0;;
  --rice=*) DEFAULT_RICE="${a#*=}";; esac; done

c_g=$'\e[1;32m'; c_r=$'\e[1;31m'; c_y=$'\e[1;33m'; c_b=$'\e[1;34m'; c_0=$'\e[0m'
say(){ printf '%s▸ %s%s\n' "$c_b" "$*" "$c_0"; }
ok(){ printf '%s  ✔ %s%s\n' "$c_g" "$*" "$c_0"; }
warn(){ printf '%s  ! %s%s\n' "$c_y" "$*" "$c_0"; }
die(){ printf '%s✖ %s%s\n' "$c_r" "$*" "$c_0"; exit 1; }

[ "$(id -u)" -eq 0 ] && die "No lo ejecutes como root. Usa: bash install.sh"
command -v apt-get >/dev/null || die "Esto es para Debian/Kali (apt)."
mkdir -p "$BK"; ln -sfn "$BK" "$LATEST"
bk(){ for t in "$@"; do [ -e "$t" ] && { mkdir -p "$BK$(dirname "$t")"; cp -a "$t" "$BK$(dirname "$t")/" 2>/dev/null; }; done; }

# ─── 1. Paquetes de apt ───────────────────────────────────────────────────
say "[1/9] Instalando dependencias de apt (pide sudo)..."
PKGS="bspwm sxhkd polybar picom rofi alacritty kitty dunst jgmenu \
feh maim xdotool xdo xclip x11-utils x11-xserver-utils imagemagick xsettingsd \
playerctl mpd mpc ncmpcpp mpv cava pamixer brightnessctl redshift \
jq bat eza thunar tumbler gvfs-backends lxsession i3lock-color \
fonts-jetbrains-mono fonts-terminus fonts-inconsolata fonts-font-awesome fonts-noto-color-emoji \
zsh git curl unzstd zstd papirus-icon-theme pass"
sudo apt-get update -qq || warn "apt update falló (seguimos)"
MISSING=""
for p in $PKGS; do sudo apt-get install -y --no-install-recommends "$p" >/dev/null 2>&1 || MISSING="$MISSING $p"; done
[ -n "$MISSING" ] && warn "No se instalaron:$MISSING" || ok "Paquetes instalados"
# compiladores solo si se va a compilar
if [ "$COMPILE" -eq 1 ]; then
  sudo apt-get install -y --no-install-recommends cargo rustc build-essential pkg-config \
     libgtk-3-dev libgtk-layer-shell-dev libx11-xcb-dev protobuf-compiler >/dev/null 2>&1 \
     && ok "Dependencias de compilación listas" || warn "Faltan deps de compilación"
fi

# ─── 2. Fuentes ───────────────────────────────────────────────────────────
say "[2/9] Fuentes..."
mkdir -p "$HOME/.local/share/fonts"
cp -rf "$REPO_DIR/misc/fonts/." "$HOME/.local/share/fonts/" 2>/dev/null
# FiraCode Nerd Font (dragón Kali U+F327) si no está
if ! fc-list | grep -qi "FiraCode Nerd Font"; then
  say "    Descargando FiraCode Nerd Font..."
  tmp=$(mktemp -d)
  if curl -fsSL -o "$tmp/f.tar.xz" https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/FiraCode.tar.xz; then
    mkdir -p "$HOME/.local/share/fonts/FiraCodeNerdFont"
    tar -xJf "$tmp/f.tar.xz" -C "$HOME/.local/share/fonts/FiraCodeNerdFont" 'FiraCodeNerdFont-*.ttf' 'FiraCodeNerdFontMono-*.ttf' 2>/dev/null
  else warn "No se pudo bajar FiraCode Nerd Font (el dragón podría no verse)"; fi
  rm -rf "$tmp"
fi
fc-cache -f >/dev/null 2>&1; ok "Fuentes listas"

# ─── 3. Temas GTK, iconos y cursor (del repo del autor) ───────────────────
say "[3/9] Temas GTK, iconos y cursor..."
PKGS_URL="https://raw.githubusercontent.com/gh0stzk/pkgs/main/x86_64"
dl_extract(){ # $1 = nombre de paquete .pkg.tar.zst ; $2 = destino
  local f="$1" dst="$2" tmp; tmp=$(mktemp -d)
  if curl -fsSL -o "$tmp/p.zst" "$PKGS_URL/$f"; then
    tar --use-compress-program=unzstd -xf "$tmp/p.zst" -C "$tmp" 2>/dev/null
    [ -d "$tmp/usr/share/themes" ] && cp -rf "$tmp/usr/share/themes/." "$HOME/.local/share/themes/" 2>/dev/null
    [ -d "$tmp/usr/share/icons" ]  && cp -rf "$tmp/usr/share/icons/."  "$dst/" 2>/dev/null
  else warn "No se pudo descargar $f"; fi
  rm -rf "$tmp"
}
mkdir -p "$HOME/.local/share/themes" "$HOME/.local/share/icons"
dl_extract "gh0stzk-gtk-themes-1.0-1-any.pkg.tar.zst" "$HOME/.local/share/icons"
for ic in beautyline candy catppuccin-mocha dracula gruvbox-plus-dark sweet-rainbow tokyo-night vimix-white zafiro-purple; do
  dl_extract "gh0stzk-icons-${ic}-1.0-0-any.pkg.tar.zst" "$HOME/.local/share/icons"
done
dl_extract "gh0stzk-cursor-qogirr-1.0-1-any.pkg.tar.zst" "$HOME/.local/share/icons"
gtk-update-icon-cache -q -f "$HOME/.local/share/icons/"* >/dev/null 2>&1
ok "Temas e iconos instalados"

# ─── 4. Configuración del rice ────────────────────────────────────────────
say "[4/9] Copiando la configuración (con backup)..."
for d in bspwm alacritty kitty dunst picom rofi jgmenu mpd mpv ncmpcpp cava geany zathura yazi gtk-3.0; do bk "$HOME/.config/$d"; done
bk "$HOME/.gtkrc-2.0" "$HOME/.icons"
mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/.local/share/applications" "$HOME/.local/share/asciiart" "$HOME/.icons"
cp -rf "$REPO_DIR/config/." "$HOME/.config/"
cp -rf "$REPO_DIR/misc/bin/." "$HOME/.local/bin/" 2>/dev/null || true
cp -rf "$REPO_DIR/misc/applications/." "$HOME/.local/share/applications/" 2>/dev/null || true
cp -rf "$REPO_DIR/misc/asciiart/." "$HOME/.local/share/asciiart/" 2>/dev/null || true
cp -rf "$REPO_DIR/home/.icons/." "$HOME/.icons/" 2>/dev/null || true
cp -f  "$REPO_DIR/home/.gtkrc-2.0" "$HOME/.gtkrc-2.0" 2>/dev/null || true
find "$HOME/.config/bspwm" -type f \( -name '*.sh' -o -name '*.bash' -o -name 'bspwmrc' \) -exec chmod +x {} \; 2>/dev/null
chmod +x "$HOME/.config/bspwm/bin/"* "$HOME/.local/bin/"* 2>/dev/null || true
printf '%s\n' "$DEFAULT_RICE" > "$HOME/.config/bspwm/.rice"
ok "Configuración copiada (tema por defecto: $DEFAULT_RICE)"

# ─── 5. Hardware → system.ini ─────────────────────────────────────────────
say "[5/9] Detectando tu hardware..."
INI="$HOME/.config/bspwm/config/system.ini"
if [ -f "$INI" ]; then
  BAT=$(ls -1 /sys/class/power_supply/ 2>/dev/null | grep -i '^BAT' | head -1)
  ADP=$(ls -1 /sys/class/power_supply/ 2>/dev/null | grep -iE '^(AC|ADP)' | head -1)
  BL=$(ls -1 /sys/class/backlight/ 2>/dev/null | head -1)
  NET=$(ip -o link 2>/dev/null | awk -F': ' '$2!="lo"{print $2}' | head -1)
  [ -n "$BAT" ] && sed -i "s/^sys_battery *=.*/sys_battery = $BAT/" "$INI"
  [ -n "$ADP" ] && sed -i "s/^sys_adapter *=.*/sys_adapter = $ADP/" "$INI"
  [ -n "$BL" ]  && sed -i "s/^sys_graphics_card *=.*/sys_graphics_card = $BL/" "$INI"
  [ -n "$NET" ] && sed -i "s/^sys_network_interface *=.*/sys_network_interface = $NET/" "$INI"
  ok "Hardware: bat=${BAT:-?} adp=${ADP:-?} backlight=${BL:-?} red=${NET:-?}"
fi

# ─── 6. Binarios (eww, yazi, clipcat, xwinwrap, xcolor) ───────────────────
say "[6/9] Herramientas compiladas (eww, yazi, clipcat, xwinwrap, xcolor)..."
install_prebuilt(){ cp -f "$REPO_DIR/prebuilt/"* "$HOME/.local/bin/" 2>/dev/null && chmod +x "$HOME/.local/bin/"* 2>/dev/null; }
need_compile=0
if [ "$COMPILE" -eq 1 ]; then need_compile=1
elif [ -d "$REPO_DIR/prebuilt" ] && [ -n "$(ls -A "$REPO_DIR/prebuilt" 2>/dev/null)" ]; then
  install_prebuilt
  if "$HOME/.local/bin/eww" --version >/dev/null 2>&1; then ok "Binarios precompilados instalados"
  else warn "Los precompilados no ejecutan aquí; compilando..."; need_compile=1; fi
else need_compile=1; fi
if [ "$need_compile" -eq 1 ]; then
  command -v cargo >/dev/null || sudo apt-get install -y cargo rustc build-essential pkg-config libgtk-3-dev libgtk-layer-shell-dev libx11-xcb-dev protobuf-compiler >/dev/null 2>&1
  bash "$REPO_DIR/scripts/compile-tools.sh" || warn "Alguna compilación falló (ver arriba)"
fi

# ─── 7. Shell (zsh + p10k + plugins + kit) ────────────────────────────────
say "[7/9] Terminal/shell (zsh, prompt, plugins, kit de pentest)..."
export ZSH="$HOME/.oh-my-zsh"
[ -d "$ZSH" ] || sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended >/dev/null 2>&1
P="$ZSH/custom/plugins"
clone(){ [ -d "$2" ] || git clone --depth 1 "$1" "$2" >/dev/null 2>&1; }
clone https://github.com/romkatv/powerlevel10k "$ZSH/custom/themes/powerlevel10k"
clone https://github.com/zsh-users/zsh-autosuggestions "$P/zsh-autosuggestions"
clone https://github.com/zsh-users/zsh-syntax-highlighting "$P/zsh-syntax-highlighting"
clone https://github.com/zsh-users/zsh-completions "$P/zsh-completions"
clone https://github.com/zsh-users/zsh-history-substring-search "$P/zsh-history-substring-search"
clone https://github.com/Aloxaf/fzf-tab "$P/fzf-tab"
bk "$HOME/.zshrc" "$HOME/.p10k.zsh"
cp -f "$REPO_DIR/shell/zshrc" "$HOME/.zshrc"
cp -f "$REPO_DIR/shell/p10k.zsh" "$HOME/.p10k.zsh"
cp -f "$REPO_DIR/shell/omz-custom/." "$ZSH/custom/" 2>/dev/null || cp -f "$REPO_DIR/shell/omz-custom/"*.zsh "$ZSH/custom/"
# QTerminal (opcional, por si lo usan)
if [ -f "$REPO_DIR/terminal/Hacker-Red.colorscheme" ]; then
  mkdir -p "$HOME/.local/share/qtermwidget6/color-schemes"
  cp -f "$REPO_DIR/terminal/Hacker-Red.colorscheme" "$HOME/.local/share/qtermwidget6/color-schemes/" 2>/dev/null
fi
ok "Shell configurado (cambia tu shell a zsh con: chsh -s \$(which zsh))"

# ─── 8. Sesión + servicios ────────────────────────────────────────────────
say "[8/9] Sesión BSPWM y servicios..."
sudo tee /usr/share/xsessions/bspwm.desktop >/dev/null <<EOF
[Desktop Entry]
Name=bspwm
Comment=Binary space partitioning WM (gh0stzk rice)
Exec=bspwm
Type=Application
EOF
systemctl --user enable --now mpd >/dev/null 2>&1 || true
ok "Sesión 'bspwm' disponible en el login"

# ─── 9. GRUB y Login (opcionales) ─────────────────────────────────────────
say "[9/9] Extras opcionales..."
if [ "$DO_GRUB" -eq 1 ] && [ -d "$REPO_DIR/misc/grub" ]; then
  sudo install -d -m755 /boot/grub/themes/gh0stzk
  sudo cp -f "$REPO_DIR/misc/grub/"* /boot/grub/themes/gh0stzk/
  bk /etc/default/grub
  if grep -q '^GRUB_THEME=' /etc/default/grub 2>/dev/null; then
    sudo sed -i 's|^GRUB_THEME=.*|GRUB_THEME="/boot/grub/themes/gh0stzk/theme.txt"|' /etc/default/grub
  else echo 'GRUB_THEME="/boot/grub/themes/gh0stzk/theme.txt"' | sudo tee -a /etc/default/grub >/dev/null; fi
  # Kali usa un drop-in que manda sobre /etc/default/grub
  [ -f /etc/default/grub.d/kali-themes.cfg ] && sudo sed -i 's|^GRUB_THEME=.*|GRUB_THEME="/boot/grub/themes/gh0stzk/theme.txt"|' /etc/default/grub.d/kali-themes.cfg
  sudo update-grub >/dev/null 2>&1 && ok "GRUB gh0stzk aplicado" || warn "update-grub falló"
fi
if [ "$DO_GREETER" -eq 1 ] && command -v web-greeter >/dev/null 2>&1 && [ -d "$REPO_DIR/misc/greeter" ]; then
  sudo install -d -m755 /usr/share/web-greeter/themes/rice-login
  sudo cp -f "$REPO_DIR/misc/greeter/"* /usr/share/web-greeter/themes/rice-login/
  sudo chown -R "$USER":"$USER" /usr/share/web-greeter/themes/rice-login
  sudo sed -i 's/^\(\s*\)theme:.*/\1theme: rice-login/' /etc/lightdm/web-greeter.yml 2>/dev/null
  echo -e "[Seat:*]\ngreeter-session=web-greeter" | sudo tee /etc/lightdm/lightdm.conf.d/99-web-greeter.conf >/dev/null
  "$HOME/.config/bspwm/bin/LoginSync" 2>/dev/null || true
  ok "Login animado activado (web-greeter)"
elif [ "$DO_GREETER" -eq 1 ]; then warn "web-greeter no instalado; omito el login (opcional)"; fi

echo
ok "¡Instalación completada!"
echo "  • Cierra sesión y elige 'bspwm' en el login."
echo "  • Cambia de tema con Alt+Espacio · Ayuda con Alt+F1 · Terminal con Win+Enter"
echo "  • Backup para desinstalar: $BK"
echo "  • Para volver atrás:  bash $REPO_DIR/uninstall.sh"
echo
printf '%s  Rice original de gh0stzk → https://github.com/gh0stzk/dotfiles  ⭐%s\n' "$c_b" "$c_0"
