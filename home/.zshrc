# ~/.zshrc (clean minimal)

[[ -f /etc/zshrc ]] && source /etc/zshrc
[[ -o interactive ]] || return

# --- History ---
setopt HIST_IGNORE_ALL_DUPS
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_REDUCE_BLANKS
HISTSIZE=20000
SAVEHIST=20000
HISTFILE="$HOME/.zsh_history"

# --- Editor ---
export VISUAL=nvim
export EDITOR=nvim

# --- Aliases ---
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias ll='ls -lah'
alias fastfetch="$HOME/.local/bin/smartfetch"
alias ff='clear && "$HOME/.local/bin/smartfetch"'

# --- Starship ---
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

# --- Completion ---
fpath=(/usr/share/zsh/site-functions $fpath)
autoload -Uz compinit
mkdir -p ~/.cache/zsh 2>/dev/null
compinit -d ~/.cache/zsh/zcompdump

# --- fzf ---
if command -v fzf >/dev/null 2>&1; then
  eval "$(fzf --zsh)"
fi

# --- fzf-tab + autosuggestions ---
source /usr/share/fzf-tab/fzf-tab.plugin.zsh 2>/dev/null || true
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh 2>/dev/null || true
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# --- smartfetch: run once per kitty window; reset when all windows closed ---
[[ -o interactive ]] || return
[[ -n "${TMUX:-}" ]] && return

_ff_base="${XDG_RUNTIME_DIR:-/run/user/$UID}"
_ff_dir="$_ff_base/smartfetch"
mkdir -p "$_ff_dir" 2>/dev/null

# Use kitty window id if available, else fallback to PID
_ff_wid="${KITTY_WINDOW_ID:-$$}"
_ff_winmark="$_ff_dir/win.$_ff_wid"

# Mark this window as "seen" (atomic create)
if ( set -o noclobber; : > "$_ff_winmark" ) 2>/dev/null; then
  "$HOME/.local/bin/smartfetch"
fi

# On exit, if this is the last zsh in this window, remove the mark.
# We can’t perfectly count per-window shells without hooks from kitty,
# but removing the mark on any exit is fine because the window persists.
# So instead: keep marks until kitty fully closes, and clear them on login.
# (Optional manual reset: rm -f /run/user/$UID/smartfetch/win.*)

# Created by `pipx` on 2026-02-25 02:35:55
export PATH="$PATH:/home/noah/.local/bin"
