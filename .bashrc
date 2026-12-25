#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"
eval "$(starship init bash)"


# Tokyo Night colors for eza
export EZA_COLORS="di=38;2;122;162;247:ln=38;2;125;207;255:ex=38;2;158;206;106:fi=38;2;192;202;245:*.go=38;2;125;207;255:*.js=38;2;224;175;104:*.ts=38;2;125;207;255:*.json=38;2;187;154;247:*.lua=38;2;158;206;106:*.md=38;2;125;207;255"

alias ls='eza --color=always --icons=auto --group-directories-first'
alias ll='eza -lah --color=always --icons=auto --group-directories-first'
alias la='eza -a --color=always --icons=auto --group-directories-first'
export PATH="$HOME/.local/bin:$PATH"
