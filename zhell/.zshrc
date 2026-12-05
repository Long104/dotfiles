

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# if [ -n "${ZSH_DEBUGRC+1}" ]; then
#     zmodload zsh/zprof 
# fi

if [[ -f "/opt/homebrew/bin/brew" ]]; then
  # If you're using macOS, you'll want this enabled
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
    git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
# else
    # echo "TPM is already installed."
fi

# pnpm global bin path for mise integration
# export PNPM_HOME="$HOME/Library/pnpm"
# case ":$PATH:" in
#   *":$PNPM_HOME/bin:"*) ;;
#   *) export PATH="$PNPM_HOME/bin:$PATH" ;;
# esac
export PNPM_HOME="$HOME/Library/pnpm"
export PATH="$PNPM_HOME/bin:$PATH"

export PATH="/usr/local/bin:/usr/bin:$PATH"
# export $(grep -v '^#' ~/dotzen/.env | xargs)
export PATH="$HOME/.deno/bin:$PATH"
export PATH="$HOME/.spicetify:$PATH"
# export PATH="$PATH:$(go env GOPATH)/bin"
export PATH="$HOME/.local/bin:$PATH"

export PATH="/Users/pantornchuavallee/.cargo/bin:$PATH"

export JAVA_HOME="/opt/homebrew/Cellar/openjdk/23.0.1/libexec/openjdk.jdk/Contents/Home"
export VISUAL="nvim"
export EDITOR="nvim"

ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"


autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit


bindkey -v
export KEYTIMEOUT=1
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^H' backward-delete-char

vi-yank-pbcopy() {
  zle vi-yank
  echo "$CUTBUFFER" | pbcopy
}
zle -N vi-yank-pbcopy
bindkey -M vicmd 'y' vi-yank-pbcopy


# Load starship with zinit
# zinit wait lucid light-mode for \
#     as"command" from"gh-r" atload'eval "$(starship init zsh)"' \
#     starship/starship \




# zinit wait lucid light-mode from"gh-r" as"command" for \
#      atload'
#         eval "$(snm env zsh)"
#         alias n="snm"
#     ' mv'snm* -> snm' pick'snm/snm' \
#         @numToStr/snm \



# # Add LuaRocks binaries to PATH
# eval "$(luarocks path --bin)"
#
# # Set the library path for Homebrew libraries
# export DYLD_LIBRARY_PATH="/opt/homebrew/lib:$DYLD_LIBRARY_PATH"



# Add in zsh plugins
# zinit light zsh-users/zsh-syntax-highlighting
# zinit light zsh-users/zsh-completions
# zinit light zsh-users/zsh-autosuggestions

zi ice depth=1; zi light romkatv/powerlevel10k
zinit wait lucid for \
    light-mode blockf atpull'zinit creinstall -q .' \
    atinit"
        # Completion styling
        zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
        zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
        zstyle ':completion:*' menu no
        zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
        zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'
    " \
        zsh-users/zsh-completions \
    light-mode atload"_zsh_autosuggest_start" \
        zsh-users/zsh-autosuggestions \
    light-mode atinit"
        typeset -gA FAST_HIGHLIGHT;
        FAST_HIGHLIGHT[git-cmsg-len]=100;
        ZINIT[COMPINIT_OPTS]="-u";
        zpcompinit;
        zpcdreplay;
    " \
        zdharma-continuum/fast-syntax-highlighting \
        Aloxaf/fzf-tab




# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups



# Aliases
alias awake='sudo pmset -a disablesleep 1 && echo "☕ Mac awake — lid close OK"'
alias sleep-now='sudo pmset -a disablesleep 0 && echo "😴 Sleep restored"'
alias p="pnpm"
alias t="tldr"
alias oc="opencode 2> >(grep -v 'unknown format' >&2)"
alias cl="claude --dangerously-skip-permissions"
alias own="sudo chown -R pantornchuavallee:staff ."
alias ff="clear;wezterm imgcat ~/dotfiles/fastfetch/logos/zen.png --width 26 --height 10 --position 0,9 | fastfetch --raw - --logo-width 20 --logo-height 8"
alias ls='ls --color'
alias vim='nvim'
# alias c='clear'
alias cd='z'
alias ls="eza --color=always --icons=always"
alias lt="eza --color=always --icons=always -T "
# alias ls="eza --color=always --long --git --no-filesize --icons=always --no-time --no-user --no-permissions"
alias nf="clear && neofetch"
alias apprun="osascript -e 'tell application \"System Events\" to return name of processes whose background only is false'"
alias psrun='ps ux -p $(osascript -e "tell application \"System Events\" to return unix id of processes whose background only is false")'
# alias convert='~/dotfiles/script/.config/script/350-image-to-all.sh'
alias docker_clean_images='docker rmi $(docker images -a --filter=dangling=true -q)'
alias docker_clean_ps='docker rm $(docker ps --filter=status=exited --filter=status=created -q)'
alias docker_clean_cache_x='docker buildx prune -f'
alias docker_clear_cache='docker builder prune'
alias git-bare="git --git-dir=$HOME/dotfiles --work-tree=$HOME"
alias n="nvim"
alias f="nvim -c ':Telescope find_files'"
alias py-activate="source ~/myenv/bin/activate.fish"
alias py-deactivate="deactivate"
alias s="NVIM_APPNAME=Shoshinvim nvim"
alias start="time ZSH_DEBUGRC=1 zsh -i -c exit"
alias la="eza -a"
alias dr="darwin-rebuild switch --flake ~/dotfiles/nix-darwin"
alias cat="bat"

# Git
alias gc="git commit -m"
alias gca="git commit -a -m"
alias gp="git push origin HEAD"
alias gpu="git pull origin" alias gst="git status"
alias glog="git log --graph --topo-order --pretty='%w(100,0,6)%C(yellow)%h%C(bold)%C(black)%d %C(cyan)%ar %C(green)%an%n%C(bold)%C(white)%s %N' --abbrev-commit"
alias gdiff="git diff"
alias gco="git checkout"
alias gb="git branch"
alias gba="git branch -a"
alias gadd="git add"
alias ga="git add -p"
alias gcoall="git checkout -- ."
alias gr="git remote"
alias gre="git reset"

# kubectl
alias k="kubectl"
alias ka="kubectl apply -f"
alias kg="kubectl get"
alias kd="kubectl describe"
alias kdel="kubectl delete"
alias kl="kubectl logs"
alias kgpo="kubectl get pod"
alias kgd="kubectl get deployments"
alias kc="kubectx"
alias kns="kubens"
alias kl="kubectl logs -f"
alias ke="kubectl exec -it"
alias kv="kubectl config view --minify | grep namespace"
alias knd="kubectl config set-context --current --namespace=default"

ulimit -n 65536

# Custom function to safely move files to macOS Trash
trash() {
  for file in "$@"; do
    if [ -e "$file" ]; then
      # Get absolute path
      abs_path=$(abspath() { cd "$(dirname "$1")" && printf "%s/%s\n" "$PWD" "$(basename "$1")"; }; abspath "$file")
      osascript -e "tell application \"Finder\" to move (POSIX file \"$abs_path\") to trash" > /dev/null
    else
      echo "trash: $file: No such file or directory"
    fi
  done
}

# Redirect the rm command to use the trash function instead
alias rm='trash'


# switcher

# function nvims() {
#   items=("default" "kickstart" "LazyVim" "NvChad" "AstroNvim")
#   config=$(printf "%s\n" "${items[@]}" | fzf --prompt=" Neovim Config  " --height=~50% --layo
# ut=reverse --border --exit-0)
#   if [[ -z $config ]]; then
#     echo "Nothing selected"
#     return 0
#   elif [[ $config == "default" ]]; then
#     config=""
#   fi
#   NVIM_APPNAME=$config nvim $@
# }
#
# bindkey -s ^a "nvims\n"


# if [ -z "$TMUX" ]; then
#     # Check if the tmux session 'code' exists
#     if tmux has-session -t code💻 2>/dev/null; then
#         tmux attach -t code💻
#     else
#         tmux new-session -s code💻
#     fi
# fi

 # Nix

# export PATH=/run/current-system/sw/bin:$HOME/.nix-profile/bin:$PATH
# export NIX_CONF_DIR=$HOME/.config/nix
#  if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
# 	 . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
#  fi
 # End Nix


# Shell integrations
# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)
# eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
eval "$(atuin init zsh)"
eval "$(mise activate zsh)"
bindkey '^F' autosuggest-accept

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
# if [ -n "${ZSH_DEBUGRC+1}" ]; then
#     zprof
# fi

# . "$HOME/.local/bin/env"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
export PATH="$HOME/bin:$PATH"

# libpq client for remote Postgres/Neon connections
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"


# Headroom Context Optimization Proxy (Full Extras)
headroom-start() {
    if lsof -i :8787 -P 2>/dev/null | grep -q LISTEN; then
        echo "Headroom is already running on :8787"
        headroom doctor 2>/dev/null | grep -E "proxy|version|savings"
        return 0
    fi
    echo "Starting Headroom proxy with full extras..."
    $HOME/.local/share/uv/tools/headroom-ai/bin/python -c "
import subprocess
subprocess.Popen(
    ['headroom', 'proxy', '--port', '8787', '--openai-api-url', 'http://127.0.0.1:20128/v1', '--code-aware', '--lossless', '--memory', '--memory-storage=project', '--learn', '--no-telemetry'],
    stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True
)
"
    sleep 8
    if lsof -i :8787 -P 2>/dev/null | grep -q LISTEN; then
        echo "✅ Headroom running on :8787"
    else
        echo "❌ Headroom failed to start"
    fi
}
alias headroom-stop="kill \$(lsof -t -i:8787 2>/dev/null) 2>/dev/null && echo 'Headroom stopped' || echo 'Headroom not running'"
alias headroom-restart="headroom-stop && sleep 2 && headroom-start"

export PATH="$HOME/.local/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# >>> otty shell integration <<<
# Added by Otty — toggle in Settings > Shell > Shell Integration.
# Inert unless launched by Otty (it sets $OTTY_SHELL_INTEGRATION).
if [ -n "$OTTY_SHELL_INTEGRATION" ] && [ -r "$OTTY_SHELL_INTEGRATION/otty-integration.zsh" ]; then
  . "$OTTY_SHELL_INTEGRATION/otty-integration.zsh"
fi
# <<< otty shell integration <<<

# Force kitty graphics inside tmux so OpenTUI renders real images (Ghostty supports kitty;
# auto-detection downgrades to unicode blocks under multiplexers). Outside tmux stays auto.
[[ -n "$TMUX" ]] && export OPENTUI_IMAGE_PROTOCOL=kitty

# GitHub multi-account helpers (gh has personal + company accounts logged in)
_gh_accounts() { gh auth status --hostname github.com 2>/dev/null | sed -nE 's/.*account ([^ )]+).*/\1/p' | sort -u }

# ghs: switch active GitHub account via fzf
ghs() {
  local u
  u=$(_gh_accounts | fzf --prompt="gh switch ❯ " --height=~40% --layout=reverse) || return 1
  gh auth switch --hostname github.com --user "$u"
}

# gwho: show active push account + commit identity for current location
gwho() {
  echo "push account : $(gh api user --jq .login 2>/dev/null || echo 'not logged in')"
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "commit as    : $(git config user.name) <$(git config user.email)>"
    echo "repo         : $(git rev-parse --show-toplevel)"
  else
    echo "commit as    : $(git config --global user.name) <$(git config --global user.email)> (global — not inside a repo)"
  fi
}

# gclone: fzf-pick a repo across ALL logged-in accounts, clone it, cd in.
# Switches gh auth to the repo owner first so git push uses the right token.
gclone() {
  local pick repo owner name
  pick=$(for u in $(_gh_accounts); do
      gh repo list "$u" --limit 200 --no-archived 2>/dev/null | awk -v u="$u" -F'\t' '{printf "%s\t%s\n", $1, u}'
    done | fzf --prompt="clone ❯ " --height=~60% --layout=reverse \
           --header="enter: clone (switches gh auth to owner)" \
           --preview 'gh repo view {1} 2>/dev/null | head -30') || return 1
  repo=${pick%%$'\t'*}
  owner=${repo%%/*}
  name=${repo##*/}
  [[ -d "$name" ]] && { echo "$name already exists here"; return 1 }
  if _gh_accounts | grep -qx "$owner"; then
    gh auth switch --hostname github.com --user "$owner" >/dev/null
    echo "gh auth → $owner"
  fi
  gh repo clone "$repo" && cd "$name"
}

# --- fix(2026-10-30): Orca injects z.ai/GLM router env into its terminals, which silently
# reroutes `claude` to glm-4.7-flash. If the z.ai base URL is present, strip the router vars
# so Claude Code uses the real Claude login. Delete this block to restore the router.
if [[ "$ANTHROPIC_BASE_URL" == *z.ai* ]]; then
  unset ANTHROPIC_API_KEY ANTHROPIC_AUTH_TOKEN ANTHROPIC_BASE_URL ANTHROPIC_MODEL CLAUDE_MODEL \
        ANTHROPIC_DEFAULT_SONNET_MODEL ANTHROPIC_DEFAULT_HAIKU_MODEL ANTHROPIC_DEFAULT_OPUS_MODEL \
        ANTHROPIC_SMALL_FAST_MODEL
fi
alias realclaude='env -u ANTHROPIC_API_KEY -u ANTHROPIC_AUTH_TOKEN -u ANTHROPIC_BASE_URL -u ANTHROPIC_MODEL -u CLAUDE_MODEL -u ANTHROPIC_DEFAULT_SONNET_MODEL -u ANTHROPIC_DEFAULT_HAIKU_MODEL -u ANTHROPIC_DEFAULT_OPUS_MODEL -u ANTHROPIC_SMALL_FAST_MODEL claude --model sonnet'

# Auto Long-TE for company repos (added by Long bot 3 Dec 2026; undo: delete this block, backup ~/.zshrc.bak-longbot)
# Sets GH_TOKEN for this shell only, so `gh` uses Long-TE inside these folders and your personal account elsewhere. No global gh switching.
_te_gh_auto() {
  case "$PWD" in
    $HOME/repos/Long-TE*|$HOME/repos/transition-elite*|$HOME/Repos/Long-TE*|$HOME/Repos/transition-elite*|$HOME/satori/company*)
      export GH_TOKEN=$(gh auth token --hostname github.com --user Long-TE 2>/dev/null) ;;
    *) [[ -n "$_TE_GH_SET" ]] && unset GH_TOKEN ;;
  esac
  [[ "$PWD" == *Long-TE* || "$PWD" == *transition-elite* || "$PWD" == *satori/company* ]] && _TE_GH_SET=1 || _TE_GH_SET=
}
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _te_gh_auto
_te_gh_auto
