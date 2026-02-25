# ~/.bashrc

# 1. Global Aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fastfetch="$HOME/.local/bin/smartfetch"
alias ff='clear && "$HOME/.local/bin/smartfetch"'

# 2. Starship Initialization
eval "$(starship init bash)"

# 3. Interactive check
[[ $- != *i* ]] && return

# DISABLED: # 4. Show smartfetch once per "terminal session" (resets when all terminals close)
# DISABLED: _ff_dir="${XDG_RUNTIME_DIR:-/tmp}/smartfetch-${UID}"
# DISABLED: mkdir -p "$_ff_dir"
# DISABLED: 
# DISABLED: # A lock means "someone already showed it this session"
# DISABLED: _ff_lock="$_ff_dir/lock"
# DISABLED: # Track how many interactive shells are open
# DISABLED: _ff_count="$_ff_dir/count"
# DISABLED: 
# DISABLED: # Initialize count if missing/invalid
# DISABLED: if [[ ! -f "$_ff_count" ]] || ! [[ "$(cat "$_ff_count" 2>/dev/null)" =~ ^[0-9]+$ ]]; then
# DISABLED:   echo 0 > "$_ff_count"
# DISABLED: fi
# DISABLED: 
# DISABLED: # If no lock exists, this is the first terminal of the session => show
# DISABLED: if [[ ! -f "$_ff_lock" ]]; then
# DISABLED:   : > "$_ff_lock"
# DISABLED:   "$HOME/.local/bin/smartfetch"
# DISABLED: fi
# DISABLED: 
# DISABLED: # Increment count
# DISABLED: _n="$(cat "$_ff_count")"
# DISABLED: echo "$((_n + 1))" > "$_ff_count"
# DISABLED: 
# DISABLED: # Decrement on exit; if 0 remove lock+count so next terminal shows again
# DISABLED: _ff_exit_cleanup() {
# DISABLED:   local n
# DISABLED:   n="$(cat "$_ff_count" 2>/dev/null || echo 1)"
# DISABLED:   if [[ ! "$n" =~ ^[0-9]+$ ]]; then n=1; fi
# DISABLED:   n=$((n - 1))
# DISABLED:   if (( n <= 0 )); then
# DISABLED:     rm -f "$_ff_count" "$_ff_lock"
# DISABLED:   else
# DISABLED:     echo "$n" > "$_ff_count"
# DISABLED:   fi
# DISABLED: }
# DISABLED: trap _ff_exit_cleanup EXIT

# Micro Center Diag Shortcut
alias kb-diag='kb-diag'
export PATH="$HOME/bin:$HOME/.local/bin:$PATH"
export VISUAL=nvim
export EDITOR=nvim
