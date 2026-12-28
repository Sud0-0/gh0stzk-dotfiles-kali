# 🐉 Kali gh0stzk Rice — BSPWM en español

Port para **Kali / Debian (apt)** del entorno [**BSPWM de gh0stzk**](https://github.com/gh0stzk/dotfiles):
**18 temas** con selector al vuelo, **logo de Kali** (dragón) en todas las barras,
**interfaz en español**, y un **autoinstalador** con todas las dependencias.

> El proyecto original es para Arch Linux. Este repo lo adapta a apt, traduce la
> interfaz y sustituye lo específico de Arch (actualizaciones con `pacman` → `apt`,
> logo de Arch → dragón de Kali, etc.).

---

## ✨ Qué incluye
- **18 temas** (aline, andrea, brenda, cristina, cynthia, daniela, emilia, h4ck3r,
  isabel, jan, karla, marisol, melissa, pamela, silvia, varinka, yael, z0mbi3).
- Barras **polybar** y **eww**, compositor **picom**, lanzador **rofi**, notificaciones **dunst**.
- Widgets **eww**, gestor de archivos **yazi**, portapapeles **clipcat**, cuentagotas **xcolor**,
  fondo de vídeo **xwinwrap**.
- **Temas GTK, iconos y cursor** que cambian con cada rice.
- **Shell**: zsh + Powerlevel10k + fzf-tab + autocompletado + kit de pentest
  (`settarget`, `mkt`, `serve`, `listen`, `scan`, `myvpn`).
- **GRUB** oscuro minimalista y **login animado** (web-greeter) que sigue al tema activo.
- Todo en **español**.

## 📦 Instalación
```bash
git clone https://github.com/TU_USUARIO/kali-gh0stzk-rice
cd kali-gh0stzk-rice
bash install.sh
```
Opciones:
- `--compile` → compila eww/yazi/clipcat/xwinwrap en vez de usar los binarios incluidos.
- `--no-greeter` → no toca la pantalla de login.
- `--no-grub` → no toca el GRUB.
- `--rice=emilia` → tema por defecto (por defecto: z0mbi3).

Después: **cierra sesión y elige "bspwm"** en el login. Cambia tu shell a zsh con
`chsh -s $(which zsh)`.

## ⌨️ Atajos básicos
| Atajo | Acción |
|---|---|
| Win + Enter | Terminal |
| Alt + Espacio | Selector de temas |
| Win + Espacio | Lanzador de apps |
| Win + x | Cerrar ventana |
| Alt + F1 | Ayuda (todos los atajos) |
| Win + 1..0 | Escritorios |

## 🗑️ Desinstalar (volver al punto de partida)
```bash
bash uninstall.sh
```
Restaura tus configuraciones anteriores desde `~/.gh0stzk-backup/` y quita lo instalado.

## ⚙️ Requisitos
- Kali Linux / Debian con `apt`.
- Arquitectura **x86_64** (para los binarios precompilados; con `--compile` da igual).
- Conexión a internet (descarga fuentes, temas de iconos y, si compilas, dependencias).

## 🔧 Notas
- El instalador **autodetecta tu hardware** (batería, brillo, red) para `system.ini`.
- `simple-mtpfs` (montar Android por ese método) no está en apt; puedes montar el móvil por Thunar.
- El gestor de contraseñas (RofiPass) necesita una clave GPG: `gpg --full-generate-key` y `pass init <id>`.

## 🙏 Créditos
- Entorno original: **[gh0stzk/dotfiles](https://github.com/gh0stzk/dotfiles)** (GPL-3.0).
- Temas GTK, iconos y cursor: **[gh0stzk/pkgs](https://github.com/gh0stzk/pkgs)**.
- Adaptación a Kali, traducción al español y empaquetado: este repo.

## 📄 Licencia
GPL-3.0 (igual que el proyecto original).
