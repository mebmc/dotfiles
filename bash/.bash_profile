#
# ~/.bash_profile
#

export PATH="$HOME/.local/share/mise/shims:$PATH"

if hash mise 2>/dev/null; then
	eval "$(mise activate bash)"
fi

[[ -f ~/.bashrc ]] && . ~/.bashrc
