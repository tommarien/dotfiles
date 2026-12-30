test -e "/Library/Application Support/Sinch/profile.zsh" && source "/Library/Application Support/Sinch/profile.zsh"
# Created by Zap installer
[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"
plug "zsh-users/zsh-autosuggestions"
plug "zsh-users/zsh-completions"
plug "zap-zsh/supercharge"
plug "zap-zsh/zap-prompt"
plug "chivalryq/git-alias"
plug "Aloxaf/fzf-tab"
plug "jeffreytse/zsh-vi-mode"

# Override git prompt for worktrees
+vi-git-bare() {
  if [[ $(git rev-parse --is-bare-repository 2>/dev/null) == 'true' ]]; then
    hook_com[branch]='⬡ bare'
    hook_com[staged]=''
    hook_com[unstaged]=''
  fi
}
zstyle ':vcs_info:git*+set-message:*' hooks git-bare git-untracked

# Load and initialise completion system, already done by supercharge
# autoload -Uz compinit
# if [[ -n $HOME/.zcompdump(#qN.mh+24) ]]; then
# 	compinit;
# else
# 	compinit -C;
# fi;

# Ensure less does not page if not necessary
export LESS="--no-init --quit-if-one-screen -R"

# Add bin to path
export PATH=/opt/homebrew/bin:$HOME/bin/scripts:/opt/homebrew/Caskroom/google-cloud-sdk/510.0.0/google-cloud-sdk/bin:$HOME/bin:$PATH

# Go
export GOPATH="${HOME}/go"
# run brew --prefix golang to get to path
export GOROOT="/opt/homebrew/opt/go/libexec"
export PATH="$PATH:${GOPATH}/bin:${GOROOT}/bin"

# setup cache, clear when new version
[[ -d "$HOME/.zsh/cache" ]] || mkdir -p "$HOME/.zsh/cache"

# zoxide
[[ -f "$HOME/.zsh/cache/zoxide.zsh" ]] || zoxide init zsh > "$HOME/.zsh/cache/zoxide.zsh"
source "$HOME/.zsh/cache/zoxide.zsh"

# direnv
[[ -f "$HOME/.zsh/cache/direnv.zsh" ]] || direnv hook zsh > "$HOME/.zsh/cache/direnv.zsh"
source "$HOME/.zsh/cache/direnv.zsh"

# fnm (Fast Node Manager)
[[ -f "$HOME/.zsh/cache/fnm.zsh" ]] || fnm env --use-on-cd --resolve-engines false --shell zsh > "$HOME/.zsh/cache/fnm.zsh"
source "$HOME/.zsh/cache/fnm.zsh"

# Openssl
export PATH="/opt/homebrew/opt/openssl@3/bin:$PATH"
export LDFLAGS="-L/opt/homebrew/opt/openssl@3/lib"
export CPPFLAGS="-I/opt/homebrew/opt/openssl@3/include"
export PKG_CONFIG_PATH="/opt/homebrew/opt/openssl@3/lib/pkgconfig"

# google-cloud-sdk (brew --prefix to get to homebrew path)
local gcloud_path="/opt/homebrew/share/google-cloud-sdk/path.zsh.inc"
[[ -f "$gcloud_path" ]] && source "$gcloud_path"

# Load fzf theme and shared stuff
source $HOME/.zshcommon

# Add custom aliases
source $HOME/.zsh/aliases

# The zsh-vi-mode plugin will auto execute this function
function zvm_after_init() {
    # Fzf
    source <(fzf --zsh)
    eval "$(atuin init zsh)"
}

# psql
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/tommar/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
