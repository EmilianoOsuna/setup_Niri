HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history

setopt HIST_IGNORE_DUPS
setopt HIST_FIND_NO_DUPS
setopt SHARE_HISTORY
setopt correct
setopt autocd

bindkey "^[[1;5A" history-beginning-search-backward

# ── Completado (menú navegable, case-insensitive) ────────────────────
zmodload zsh/complist
autoload -Uz compinit && compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{blue}%B%d%b%f'

# ── Autosuggestions (el texto gris "intellisense") ───────────────────
# Debe ir DESPUÉS de compinit para que la estrategia 'completion' funcione.
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
bindkey '^ ' autosuggest-accept   # Ctrl+Espacio acepta la sugerencia completa

# ── fzf: Ctrl+R historial fuzzy, Ctrl+T archivos, Alt+C cd ───────────
source <(fzf --zsh)

alias ls='eza --icons always'
alias v='nvim'
# alias nvim='nvim --clean --cmd "set notermguicolors"'

export PATH="$HOME/.local/bin:$PATH"
export EDITOR="nvim"

eval "$(starship init zsh)"

# ── Syntax highlighting: SIEMPRE al final del archivo ────────────────
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
