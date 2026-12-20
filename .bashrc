#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export PATH=$PATH:/home/zach/.bin:/home/zach/.local/bin

alias ll='ls -lh --color=auto'
alias grep='rg --color=auto'
alias df='df -h --total'
alias dfh='df -h --total /dev/sdb3 /dev/sda1'
alias garb='find . -type d \( -name "target" -o -name "venv" -o -name "node_modules" \)'
alias lg='eval "$(ssh-agent)"; ssh-add /home/zach/.ssh/id_ed25519; lazygit; eval "$(ssh-agent -k)";'
alias agent-up='eval "$(ssh-agent)"; ssh-add /home/zach/.ssh/id_ed25519;'
alias agent-down='eval "$(ssh-agent -k)";'
alias wg-up='sudo systemctl start wg-quick@wg0;'
alias wg-down='sudo systemctl stop wg-quick@wg0;'
alias proton-up='sudo systemctl start wg-quick@proton;'
alias proton-down='sudo systemctl stop wg-quick@proton;'
alias claude='sbx run claude'
alias secret='read -sp "Vault Passphrase: " VAULTPASS && export VAULTPASS'
alias unsecret='unset VAULTPASS'

# PS1='[\u@\h \W]\$ '
PS1='[\#] \u@\h | \W \$ '
