if status is-interactive
    # do nothing
end

starship init fish | source

# Configuração do Java
set -x JAVA_HOME /usr/lib/jvm/java-11-openjdk-amd64

# Configuração do Android
set -x ANDROID_HOME ~/Android/Sdk
set -x PATH $PATH $ANDROID_HOME/emulator
set -x PATH $PATH $ANDROID_HOME/tools
set -x PATH $PATH $ANDROID_HOME/tools/bin
set -x PATH $PATH $ANDROID_HOME/platform-tools

# Configuração do Go
set -x PATH $PATH /usr/local/go/bin
set -x GOPATH $HOME/go
set -x PATH $PATH $HOME/go/bin

# Configuração do Android Studio
set -x PATH $PATH ~/android-studio/bin

# Outros caminhos
set -x PATH $PATH ~/.local/bin
set -x PATH $PATH $HOME/.maestro/bin

# Configuração do Bun
set -x BUN_INSTALL $HOME/.bun
set -x PATH $BUN_INSTALL/bin $PATH

# Configuração do rust
set -x PATH $HOME/.cargo/bin $PATH
set -x CARGO_HOME $HOME/.cargo
set -x RUSTUP_HOME $HOME/.rustup

# Configuração nvim
set -x PATH $PATH /usr/local/nvim/bin

set -x KUBECONFIG ~/Downloads/lens/oondemand-prod-config

#alias
alias ki="kitty +kitten icat"
alias py="python3"

alias cat="bat -n --style=full --paging=never --color=always"

alias cd="z"
alias h="http"
alias psg="ps aux | grep -i"
# alias cursor="nohup ~/appimages/Cursor-0.49.6-x86_64.AppImage >/dev/null 2>&1 &"

fzf --fish | source
zoxide init fish | source

export FZF_CTRL_T_OPTS="
  --style full
  --walker-skip .git,node_modules,android-studio,target
  --preview 'bat -n --color=always {}'
  --bind 'ctrl-/:change-preview-window(down|hidden|)'"

  export FZF_CTRL_R_OPTS="
  --style full
  --walker-skip .git,node_modules,android-studio,target
  --bind 'ctrl-/:change-preview-window(down|hidden|)'"


# pnpm
set -gx PNPM_HOME "/home/maikon/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end
