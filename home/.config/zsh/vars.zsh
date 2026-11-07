# bash configurational variables
HISTSIZE=10000
HISTFILESIZE=10000

LESS="$LESS --mouse --wheel-lines=3"
export MANPAGER="nvim +Man!"

# vim
VIM='nvim'
export EDITOR='nvim'
# tools
export VOLTA_HOME="$HOME/.volta"
# fzf
# used `pacman -Ql fzf` to figure out where this was
[ -f /usr/share/fzf/key-bindings.zsh ] && source /usr/share/fzf/key-bindings.zsh
export FZF_DEFAULT_OPTS='--layout=reverse-list --info=inline-right --info-command="echo -e \"$FZF_POS/$FZF_INFO\"" --no-separator --no-scrollbar --bind "ctrl-d:half-page-down" --bind "ctrl-u:half-page-up"'
export FZF_DEFAULT_COMMAND='rg --hidden --files -g !node_modules -g !.git -g !.Trash\* .'
# PATH
export PATH="$PATH":"$HOME/bin"
export PATH="$PATH":"$VOLTA_HOME/bin"
export PATH="$HOME/.local/bin":"$PATH"

export DIR_SHORTCUTS="u:$HOME/mzd/media/unseen;m:$HOME/mzd/music;c:$HOME/mzd/code;b:$HOME/mzd/doc/book;o:$HOME/mzd/os;s:$HOME/mzd/media/series;f:$HOME/mzd/media/personal/family/;d:$HOME/Downloads/;p:$HOME/mzd/media/picture/"

# lf
[ -n "$LF_LEVEL" ] && PS1="L$LF_LEVEL $PS1"

# rust
source "$HOME/.cargo/env"

# google cloud cli
source /etc/profile.d/google-cloud-cli.sh
