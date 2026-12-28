# 🐉 gh0stzk-dotfiles-kali — BSPWM para Kali, en español

Port para **Kali / Debian (apt)** del entorno [**BSPWM de gh0stzk**](https://github.com/gh0stzk/dotfiles):
**18 temas** con selector al vuelo, **logo de Kali** (dragón) en todas las barras,
**interfaz en español**, y un **autoinstalador** con todas las dependencias.

> [!IMPORTANT]
> ## 🙏 Basado en el trabajo de [**gh0stzk/dotfiles**](https://github.com/gh0stzk/dotfiles)
> Todo el mérito del diseño, los 18 temas y el sistema de rices es de **gh0stzk**.
> Este repositorio **no es oficial**: solo **adapta su rice de Arch a Kali/Debian**,
> traduce la interfaz al español y cambia el logo de Arch por el dragón de Kali.
> Si te gusta, **dale una estrella al repo original** ⭐ → https://github.com/gh0stzk/dotfiles
> Licencia **GPL-3.0**, igual que el original.

---

## ⚡ Instalación rápida
```bash
git clone https://github.com/TU_USUARIO/gh0stzk-dotfiles-kali
cd gh0stzk-dotfiles-kali
bash install.sh
```
Luego **cierra sesión y elige "bspwm"** en la pantalla de login. ¡Ya está!

---

## 📸 Capturas (algunos de los 18 temas)

| h4ck3r | cristina |
|:---:|:---:|
| ![h4ck3r](screenshots/01-h4ck3r.png) | ![cristina](screenshots/02-cristina.png) |
| **emilia** | **z0mbi3** |
| ![emilia](screenshots/03-emilia.png) | ![z0mbi3](screenshots/04-z0mbi3.png) |

> Cambia entre los 18 temas al vuelo con **Alt + Espacio**.

### 🖼️ Fondos de pantalla incluidos
![Fondos de pantalla](screenshots/wallpapers.jpg)

> Cada tema trae varios fondos; cámbialos con el selector de fondos del rice.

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
