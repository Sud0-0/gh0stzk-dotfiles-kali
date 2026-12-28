# ── Historial ─────────────────────────────────────────────
HISTSIZE=50000; SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE SHARE_HISTORY

# ── Autosugerencias en gris rojizo ────────────────────────
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#7a5a5e'

# ── fzf: Ctrl+R historial, Ctrl+T archivos, Alt+C carpetas ─
if command -v fzf >/dev/null; then
  export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border=rounded \
    --color=bg+:#1f0b0e,fg:#e6dcdc,fg+:#ffffff,hl:#e61e28,hl+:#ff3b47,prompt:#e61e28,pointer:#ff3b47,marker:#ff3b47,border:#5a3c40,info:#8a6a6e"
  export FZF_CTRL_T_OPTS="--preview 'batcat --color=always --style=numbers --line-range :200 {} 2>/dev/null || lsd --tree --depth 2 {}'"
  source <(fzf --zsh) 2>/dev/null || {
    [ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && source /usr/share/doc/fzf/examples/key-bindings.zsh
  }
fi

# ── zoxide: "z carpeta" salta a carpetas que ya visitaste ──
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# ── Alias útiles ──────────────────────────────────────────
alias ..='cd ..'
alias ...='cd ../..'
alias c='clear'
alias grep='grep --color=auto'
alias ports='ss -tulpn'
alias myip='curl -s ifconfig.me; echo'
alias update='sudo apt update && sudo apt full-upgrade -y'
alias catn='/usr/bin/cat'   # cat original (cat ya es batcat)

# mkcd carpeta → crea y entra
mkcd(){ mkdir -p "$1" && cd "$1"; }
alias ff='fastfetch'
