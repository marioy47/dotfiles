
# Vi mode
bindkey -v

# Load dotfiles with some additional commands
for file in ~/.{exports,aliases,functions,extra}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;

# Configure oh-my-posh theme and prompt
if [ "$TERM_PROGRAM" != "Apple_Terminal" ]; then
    eval "$(oh-my-posh init zsh --config ~/dotfiles/space-mario.omp.json)"
else
    eval "$(oh-my-posh init zsh --config /opt/homebrew/opt/oh-my-posh/themes/robbyrussell.omp.json)"
fi

# Mise <https://mise.jdx.dev/installing-mise.html>
eval "$(mise activate zsh)"

# Atuin auto-completion
eval "$(atuin init zsh)"

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/mario/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions
