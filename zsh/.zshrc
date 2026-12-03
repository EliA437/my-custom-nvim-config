# JDK for javac (Homebrew OpenJDK 21)
export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"
export JAVA_HOME="/opt/homebrew/opt/openjdk@21"
export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"

[ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env" # ghcup-envexport PATH="$HOME/.ghcup/bin:$PATH"
alias k='open -a kitty'
export PATH="$HOME/.local/bin:$PATH"

# Just the folder and arrows
PROMPT='%F{108}%1~%f %F{65}❯%f '
alias pluginval="$HOME/tools/pluginval.app/Contents/MacOS/pluginval"
