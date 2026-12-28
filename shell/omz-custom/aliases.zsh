# ls con iconos (lsd), solo si está instalado
if command -v lsd >/dev/null; then
  alias ls='lsd --group-dirs=first'
  alias ll='lsd -lh --group-dirs=first'
  alias la='lsd -lha --group-dirs=first'
  alias lt='lsd --tree --depth=2'
fi
