# ===== powerlevel10k instant prompt（必须靠近顶部）=====
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ===== oh-my-zsh =====
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
  git
  sudo
  z
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# ===== 常用别名 =====
alias ll='ls -alhF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'

# ===== 历史 =====
setopt HIST_IGNORE_ALL_DUPS SHARE_HISTORY
HISTSIZE=10000
SAVEHIST=10000
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"

# ===== powerlevel10k 外观配置 =====
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# ===== Mac 风格命令 =====
# open: 像 macOS 一样打开（open . 开当前文件夹；open 文件 用默认程序打开）
open() { explorer.exe "${@:-.}" >/dev/null 2>&1; return 0; }

# 剪贴板：像 macOS 的 pbcopy / pbpaste
alias pbcopy='clip.exe'
pbpaste() { powershell.exe -NoProfile -NoLogo -Command Get-Clipboard | sed 's/\r$//'; }

# ls 默认彩色（macOS 风格）
alias ls='ls --color=auto'
# 顺手的小命令
alias cls='clear'
alias myip='curl -s ifconfig.me; echo'
