#!/usr/bin/env bash
# ============================================================================
#  uninstall.sh — Revierte la instalación del rice y vuelve al punto de partida.
#  Restaura las copias de ~/.gh0stzk-backup/latest y quita lo añadido.
#  NO lo ejecutes como root. Pedirá sudo cuando haga falta.
# ============================================================================
set -u
BK="$HOME/.gh0stzk-backup/latest"
c_g=$'\e[1;32m'; c_y=$'\e[1;33m'; c_b=$'\e[1;34m'; c_0=$'\e[0m'
say(){ printf '%s▸ %s%s\n' "$c_b" "$*" "$c_0"; }
ok(){ printf '%s  ✔ %s%s\n' "$c_g" "$*" "$c_0"; }
warn(){ printf '%s  ! %s%s\n' "$c_y" "$*" "$c_0"; }
[ "$(id -u)" -eq 0 ] && { echo "No lo ejecutes como root."; exit 1; }

printf '%sEsto quitará el rice y restaurará tu configuración anterior.%s\n' "$c_y" "$c_0"
printf 'Escribe "si" para continuar: '; read -r r; [ "$r" = "si" ] || { echo "Cancelado."; exit 0; }

# ─── 1. Quitar binarios instalados ──────────────────────────────────────────
say "[1/6] Quitando binarios (~/.local/bin)..."
for b in eww yazi ya xwinwrap xcolor clipcatd clipcatctl clipcat-menu clipcat-notify bat; do
  rm -f "$HOME/.local/bin/$b"
done
ok "Binarios quitados"

# ─── 2. Quitar sesión y login ───────────────────────────────────────────────
say "[2/6] Quitando sesión BSPWM y login animado..."
sudo rm -f /usr/share/xsessions/bspwm.desktop
sudo rm -f /etc/lightdm/lightdm.conf.d/99-web-greeter.conf
sudo rm -rf /usr/share/web-greeter/themes/rice-login
# restaurar greeter gtk por defecto si existía backup del yml
[ -f "$BK/etc/lightdm/web-greeter.yml" ] && sudo cp -a "$BK/etc/lightdm/web-greeter.yml" /etc/lightdm/web-greeter.yml
ok "Sesión y login revertidos"

# ─── 3. Revertir GRUB ───────────────────────────────────────────────────────
say "[3/6] Revirtiendo GRUB..."
sudo rm -rf /boot/grub/themes/gh0stzk
if [ -f "$BK/etc/default/grub" ]; then sudo cp -a "$BK/etc/default/grub" /etc/default/grub; fi
if [ -f "$BK/etc/default/grub.d/kali-themes.cfg" ]; then sudo cp -a "$BK/etc/default/grub.d/kali-themes.cfg" /etc/default/grub.d/kali-themes.cfg
else sudo sed -i '/gh0stzk\/theme.txt/d' /etc/default/grub /etc/default/grub.d/kali-themes.cfg 2>/dev/null; fi
sudo update-grub >/dev/null 2>&1 && ok "GRUB restaurado" || warn "update-grub falló"

# ─── 4. Quitar configuración del rice ───────────────────────────────────────
say "[4/6] Quitando configuración del rice..."
rm -rf "$HOME/.config/bspwm"
# dirs que el rice trae; si existían antes, se restaurarán en el paso 5
for d in alacritty kitty dunst picom rofi jgmenu mpd mpv ncmpcpp cava geany zathura yazi; do
  # solo quitar si NO había backup (no existían antes)
  [ -e "$BK/home/$USER/.config/$d" ] || rm -rf "$HOME/.config/$d"
done
ok "Configuración del rice quitada"

# ─── 5. Restaurar tus archivos originales ───────────────────────────────────
say "[5/6] Restaurando tu configuración anterior..."
if [ -d "$BK/home/$USER" ]; then
  cp -a "$BK/home/$USER/." "$HOME/" 2>/dev/null
  ok "Configuración anterior restaurada desde el backup"
else warn "No se encontró backup de HOME (nada que restaurar)"; fi

# ─── 6. Shell ───────────────────────────────────────────────────────────────
say "[6/6] Shell..."
# si había backup de .zshrc/.p10k.zsh ya se restauró en el paso 5.
[ -f "$BK/home/$USER/.zshrc" ] || warn "No había .zshrc previo (quizá uses bash). Revisa con: chsh -s \$(which bash)"
ok "Listo"

echo
ok "Desinstalación completada. Reinicia o cierra sesión."
echo "  • El backup sigue en: $BK  (bórralo tú si ya no lo necesitas)"
echo "  • Los temas/iconos/fuentes instalados en ~/.local/share se conservan;"
echo "    bórralos a mano si quieres: rm -rf ~/.local/share/themes/*-zk"
