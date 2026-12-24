# Enable Powerlevel10k instant prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
HIST_STAMPS="mm/dd/yyyy"

export EDITOR=nvim

# export SUDO_PROMPT=$'\033[1;31m  [sudo]\033[0m \033[1;33mParolă\033[0m \033[0;90m(%p)\033[0m ❯ '
# export SUDO_PROMPT=$'\033[1;30;46m    SUDO \033[0m\033[36m\033[0m Parolă (%p): '
# export SUDO_PROMPT=$'\n\033[1;36m╭─[    AUTENTIFICARE ROOT ]\033[0m \033[0;90m(%p@%h)\033[0m\n\033[1;36m╰─\033[1;35m❯\033[0m \033[1;37mPassword:\033[0m '
export SUDO_PROMPT=$'\033[1;31m┃\033[0m \033[1;33m   PRIVILEGED ACCESS\033[0m \033[0;90m• user: %p\033[0m\n\033[1;31m┃\033[0m \033[1;36m Enter password ❯\033[0m '


# Istoric Zsh
export HISTFILE=~/.histfile
export HISTSIZE=1000000
export SAVEHIST=1000000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY_TIME

# Plugin-uri
fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src
plugins=(git gh man fzf history archlinux colorize colored-man-pages zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# Setări NNN
export NNN_PLUG="y:.cbcp;o:fzopen;m:nmount;x:!chmod +x $nnn;t:preview-tui"
export NNN_BMS="D:$HOME/Downloads;H:$HOME/"
export NNN_FIFO="/tmp/nnn.fifo"

# Culori pentru man și less
export MANPAGER="less -R --use-color -Dd+g -Du+b"
export MANROFFOPT="-P -c"
export LESS="--RAW-CONTROL-CHARS"
[[ -f ~/.LESS_TERMCAP ]] && . ~/.LESS_TERMCAP
export LESS_TERMCAP_mb=$'\e[1;33m'
export LESS_TERMCAP_md=$'\e[1;32m'
export LESS_TERMCAP_me=$'\e[1;36m'
export LESS_TERMCAP_se=$'\e[1;37m'
export LESS_TERMCAP_so=$'\e[1;31m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;4;34m'

# Alias-uri și iconițe
ttyctl -f
[[ -f ~/.bash_alias ]] && source ~/.bash_alias
if [[ -f ~/.local/share/icons-in-terminal/icons_zsh.sh ]]; then
  source ~/.local/share/icons-in-terminal/icons_zsh.sh
elif [[ -f ~/.local/share/icons-in-terminal/icons_bash.sh ]]; then
  source ~/.local/share/icons-in-terminal/icons_bash.sh
fi

alias exit='pwd > ~/.lwd && exit;'
test -f ~/.lwd && export OLDPWD=$(head -1 ~/.lwd)

# Funcție extracție arhive
ex () {
  if [ -f "$1" ] ; then
    case "$1" in
      *.tar.bz2)   tar xjf "$1"   ;;
      *.tar.gz)    tar xzf "$1"   ;;
      *.bz2)       bunzip2 "$1"   ;;
      *.rar)       unrar x "$1"   ;;
      *.gz)        gunzip "$1"    ;;
      *.tar)       tar xf "$1"    ;;
      *.tbz2)      tar xjf "$1"   ;;
      *.tgz)       tar xzf "$1"   ;;
      *.zip)       unzip "$1"     ;;
      *.Z)         uncompress "$1";;
      *.7z)        7z x "$1"      ;;
      *.deb)       ar x "$1"      ;;
      *.tar.xz)    tar xf "$1"    ;;
      *.tar.zst)   unzstd "$1"    ;;
      *)           echo "'$1' cannot be extracted via ex()" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Configurare Powerlevel10k (trebuie incarcata inainte de orice afisare text)
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Comenzi vizuale rulate DOAR in terminale grafice (nu in TTY1 la pornirea Hyprland)
if [[ -n "$WAYLAND_DISPLAY" || -n "$DISPLAY" ]]; then
  echo -e -n "\x1b[\x35 q"
  export THEME_HISTFILE=~/.theme_history
  [ -e "$THEME_HISTFILE" ] && ~/.local/shell/theme "$(~/.local/shell/theme -l | tail -n1)"
  pfetch
fi
 typeset -g POWERLEVEL9K_INSTANT_PROMPT=off
