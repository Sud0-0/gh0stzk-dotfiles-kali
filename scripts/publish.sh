#!/usr/bin/env bash
# Publica en GitHub: push + descripción + topics. En UNA sola ejecución.
# El token se pide aquí, en TU terminal (oculto). No se guarda ni se comparte.
# Uso:  bash scripts/publish.sh
set -u
GH_USER="Sud0-0"
GH_REPO="gh0stzk-dotfiles-kali"
DESC="Entorno BSPWM de gh0stzk adaptado a Kali/Debian, en español: 18 temas con selector, logo de Kali, autoinstalador y desinstalador. Basado en gh0stzk/dotfiles."
TOPICS='["kali-linux","bspwm","rice","dotfiles","ricing","unixporn","polybar","eww","rofi","picom","gh0stzk","kali","debian","window-manager","linux-customization","espanol"]'

cd "$(cd "$(dirname "$0")/.." && pwd)" || exit 1
printf 'Pega tu token de GitHub (empieza por ghp_; no se mostrará): '
read -rs TOKEN; echo
[ -z "$TOKEN" ] && { echo "Sin token, cancelado."; exit 1; }

echo "▸ Subiendo cambios (git push)..."
git push "https://${GH_USER}:${TOKEN}@github.com/${GH_USER}/${GH_REPO}.git" HEAD:main \
  && echo "  ✔ push hecho" || { echo "  ✖ push falló (¿token con permiso 'repo'?)"; }

echo "▸ Poniendo la descripción..."
curl -s -o /dev/null -w "  HTTP %{http_code}\n" -X PATCH \
  -H "Authorization: token ${TOKEN}" -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/${GH_USER}/${GH_REPO}" \
  -d "{\"description\":\"${DESC}\"}"

echo "▸ Poniendo los topics..."
curl -s -o /dev/null -w "  HTTP %{http_code}\n" -X PUT \
  -H "Authorization: token ${TOKEN}" -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/${GH_USER}/${GH_REPO}/topics" \
  -d "{\"names\":${TOPICS}}"

unset TOKEN
echo "▸ Listo. (HTTP 200 = correcto)"
echo "  Revisa: https://github.com/${GH_USER}/${GH_REPO}"
