# ═══ Autocompletado bonito e intuitivo ═══
# (se carga después de los plugins de Oh My Zsh)

CUSTOM_PLUGINS="$ZSH/custom/plugins"

# ── zsh-completions: más definiciones de autocompletado ──
if [[ -d $CUSTOM_PLUGINS/zsh-completions/src ]]; then
  fpath=($CUSTOM_PLUGINS/zsh-completions/src $fpath)
  autoload -Uz compinit && compinit -C -d "${ZSH_COMPDUMP:-$HOME/.zcompdump}"
fi

# ── Estilo del menú de autocompletado ──
zstyle ':completion:*' menu no                       # fzf-tab se encarga del menú
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'l:|=* r:|=*'  # ignora mayúsc/minúsc
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:descriptions' format '%F{203}%B-- %d --%b%f'
zstyle ':completion:*:warnings'     format '%F{196}sin coincidencias%f'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' verbose yes
zstyle ':completion:*:*:*:*:processes' command "ps -u $USER -o pid,user,comm -w -w"

# ── fzf-tab: menú de Tab con búsqueda difusa y vista previa ──
if [[ -f $CUSTOM_PLUGINS/fzf-tab/fzf-tab.plugin.zsh ]]; then
  source $CUSTOM_PLUGINS/fzf-tab/fzf-tab.plugin.zsh
  # Colores rojos para el menú
  zstyle ':fzf-tab:*' fzf-flags --height=45% --layout=reverse --border=rounded \
    --color=bg+:#1f0b0e,fg:#e6dcdc,fg+:#ffffff,hl:#e61e28,hl+:#ff3b47,border:#5a3c40,pointer:#ff3b47,marker:#ff3b47,prompt:#e61e28,info:#8a6a6e
  zstyle ':fzf-tab:*' fzf-pad 2
  zstyle ':fzf-tab:*' prefix '  '
  zstyle ':fzf-tab:*' continuous-trigger 'tab'
  # Vista previa al navegar carpetas con cd
  zstyle ':fzf-tab:complete:cd:*' fzf-preview 'lsd -1 --color=always $realpath 2>/dev/null || ls -1 $realpath'
  # Vista previa de archivos
  zstyle ':fzf-tab:complete:*:*' fzf-preview '[[ -d $realpath ]] && (lsd -1 --color=always $realpath 2>/dev/null) || (batcat --color=always --line-range :60 $realpath 2>/dev/null)'
fi

# ── Buscar en el historial con las flechas (escribe algo y pulsa ↑) ──
if [[ -f $CUSTOM_PLUGINS/zsh-history-substring-search/zsh-history-substring-search.zsh ]]; then
  source $CUSTOM_PLUGINS/zsh-history-substring-search/zsh-history-substring-search.zsh
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
  bindkey '^P'   history-substring-search-up
  bindkey '^N'   history-substring-search-down
  HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND='bg=#3a0e14,fg=#ff3b47,bold'
  HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND='bg=#2a0d11,fg=#8a6a6e'
fi
