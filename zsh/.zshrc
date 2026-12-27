# Environment

export PATH="/opt/homebrew/bin:/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:$PATH"

# Added by Antigravity IDE
export PATH="/Users/heisenberg/.antigravity-ide/antigravity-ide/bin:$PATH"

# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

export PATH="/opt/homebrew/bin:$PATH"
export PATH="/opt/homebrew/opt/llvm/bin:$PATH"

export CPLUS_INCLUDE_PATH="$HOME/.local/include:$CPLUS_INCLUDE_PATH"
export CPATH="$HOME/.local/include:$CPATH"

export PATH="/Library/PostgreSQL/19/bin:$PATH"

alias pg19='pgcli -h localhost -p 5432 -U postgres'

# Zsh Autosuggestions
source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# FZF

export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'

source <(fzf --zsh)

# FZF appearance - Catppuccin Mocha
export FZF_DEFAULT_OPTS="
--height 80%
--layout=reverse
--border=rounded

--color=bg:#1e1e2e
--color=fg:#cdd6f4
--color=hl:#fab387
--color=fg+:#cdd6f4
--color=bg+:#45475a
--color=hl+:#fab387
--color=info:#a6e3a1
--color=prompt:#cba6f7
--color=pointer:#f5c2e7
--color=marker:#a6e3a1
--color=spinner:#f5c2e7
--color=header:#89b4fa
--color=border:#89b4fa
--color=label:#cba6f7
--color=query:#cdd6f4
"

# File preview - Ctrl + T
export FZF_CTRL_T_OPTS="
--preview 'bat --color=always --style=numbers --line-range=:200 {}'
--preview-window=right,60%,border-left
"

# Directory preview - Alt + C
export FZF_ALT_C_OPTS="
--preview 'eza --tree --level=2 --color=always --icons --group-directories-first {} | head -200'
--preview-window=right,60%,border-left
"

# FZF + Neovim file picker
alias nf='fzf --multi \
    --preview "bat --color=always --style=numbers --line-range=:200 {}" \
    --preview-window=right,60%,border-left \
    --bind "enter:become(nvim {+})"'

# Starship
eval "$(starship init zsh)"

# Ghostty startup dashboard
if [[ -o interactive ]] && [[ -n "$GHOSTTY_RESOURCES_DIR" ]] && [[ "$OSTYPE" == darwin* ]]; then
    fastfetch
fi
