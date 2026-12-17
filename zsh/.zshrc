
# ---- GNU tools first (Linux-like) ----
for d in $HOMEBREW_PREFIX/opt/*/libexec/gnubin(N); do PATH="$d:$PATH"; done
for d in $HOMEBREW_PREFIX/opt/*/libexec/gnuman(N); do MANPATH="$d:$MANPATH"; done
PATH="$HOMEBREW_PREFIX/opt/gnu-getopt/bin:$HOMEBREW_PREFIX/opt/util-linux/bin:$HOMEBREW_PREFIX/opt/util-linux/sbin:$PATH"
export PATH MANPATH
alias ls='ls --color=auto --group-directories-first'
alias ll='ls -alFh'
alias grep='grep --color=auto'


# --- Prompt ---
eval "$(starship init zsh)"

# --- Smarter cd (zoxide) ---
eval "$(zoxide init zsh --cmd cd)"

# --- fzf: Ctrl+R history, Ctrl+T files ---
source <(fzf --zsh)
export FZF_DEFAULT_OPTS="--color=bg+:#24283b,fg:#eef1fb,fg+:#eef1fb,hl:#f7a8d0,hl+:#f7a8d0,info:#c8b6ff,prompt:#8fd3fe,pointer:#f7a8d0,marker:#a6e8c8,spinner:#f7a8d0,header:#8fd3fe,border:#3a3f5e --border=rounded --layout=reverse"

# --- Better ls / cat ---
alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --git --group-directories-first'
alias tree='eza --tree --icons --level=2'
alias cat='bat --paging=never --theme=ansi'

# --- Plugins (syntax highlighting must stay last) ---
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6b7394'
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
setopt interactive_comments
