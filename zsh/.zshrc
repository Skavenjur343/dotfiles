
# ---- GNU tools first (Linux-like) ----
for d in $HOMEBREW_PREFIX/opt/*/libexec/gnubin(N); do PATH="$d:$PATH"; done
for d in $HOMEBREW_PREFIX/opt/*/libexec/gnuman(N); do MANPATH="$d:$MANPATH"; done
PATH="$HOMEBREW_PREFIX/opt/gnu-getopt/bin:$HOMEBREW_PREFIX/opt/util-linux/bin:$HOMEBREW_PREFIX/opt/util-linux/sbin:$PATH"
export PATH MANPATH
alias ls='ls --color=auto --group-directories-first'
alias ll='ls -alFh'
alias grep='grep --color=auto'

