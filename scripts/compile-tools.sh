#!/usr/bin/env bash
# Compila e instala eww, yazi, xwinwrap, xcolor y clipcat en ~/.local/bin.
# Lo llama install.sh con --compile (o como respaldo si el binario no ejecuta).
set -u
BIN="$HOME/.local/bin"; SRC="$HOME/.local/share"; mkdir -p "$BIN"
export PATH="$HOME/.cargo/bin:$PATH"
J="$(nproc)"; export CARGO_BUILD_JOBS="$J" CARGO_INCREMENTAL=0
say(){ printf '\e[1;34m    ▸ %s\e[0m\n' "$*"; }
command -v cargo >/dev/null || { echo "Falta cargo/rustc"; exit 1; }

say "Compilando eww (backend X11)... (tarda)"
rm -rf "$SRC/eww-src"; git clone --depth 1 https://github.com/elkowar/eww "$SRC/eww-src" >/dev/null 2>&1
( cd "$SRC/eww-src" && cargo build --release --no-default-features --features x11 >/dev/null 2>&1 \
  && cp -f target/release/eww "$BIN/eww" && rm -rf target ) && echo "    ✔ eww" || echo "    ✖ eww"

say "Compilando yazi... (tarda)"
rm -rf "$SRC/yazi-src"
# etiqueta compatible con rustc estable de Kali
git clone --depth 1 --branch v26.5.6 https://github.com/sxyazi/yazi "$SRC/yazi-src" >/dev/null 2>&1 \
  || git clone --depth 1 https://github.com/sxyazi/yazi "$SRC/yazi-src" >/dev/null 2>&1
( cd "$SRC/yazi-src" && cargo build --release >/dev/null 2>&1 \
  && cp -f target/release/yazi "$BIN/yazi" && cp -f target/release/ya "$BIN/ya" && rm -rf target ) \
  && echo "    ✔ yazi" || echo "    ✖ yazi"

say "Compilando xwinwrap (fondo de vídeo)..."
rm -rf "$SRC/xwinwrap-src"; git clone --depth 1 https://github.com/mmhobi7/xwinwrap "$SRC/xwinwrap-src" >/dev/null 2>&1
( cd "$SRC/xwinwrap-src" && make >/dev/null 2>&1 && cp -f xwinwrap "$BIN/xwinwrap" ) && echo "    ✔ xwinwrap" || echo "    ✖ xwinwrap"

say "Compilando xcolor (cuentagotas)..."
cargo install --root "$HOME/.local" xcolor >/dev/null 2>&1 && echo "    ✔ xcolor" || echo "    ✖ xcolor"

say "Compilando clipcat (portapapeles)... (el más largo)"
rm -rf "$SRC/clipcat-src"; git clone https://github.com/xrelkd/clipcat "$SRC/clipcat-src" >/dev/null 2>&1
( cd "$SRC/clipcat-src"
  cargo build --release >/dev/null 2>&1
  if [ ! -f target/release/clipcatd ]; then
     git fetch --tags --depth 1 >/dev/null 2>&1; T=$(git tag -l 'v*' | sort -V | tail -1)
     [ -n "$T" ] && git checkout -q "$T" && cargo build --release >/dev/null 2>&1
  fi
  for b in clipcatd clipcatctl clipcat-menu clipcat-notify; do [ -f "target/release/$b" ] && cp -f "target/release/$b" "$BIN/$b"; done
  rm -rf target ) && echo "    ✔ clipcat" || echo "    ✖ clipcat"

chmod +x "$BIN/"* 2>/dev/null
echo "    Compilación terminada."
