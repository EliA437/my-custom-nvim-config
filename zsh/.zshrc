# JDK for javac (Homebrew OpenJDK 21)
[ -d /opt/homebrew/opt/openjdk@21 ] && export JAVA_HOME="/opt/homebrew/opt/openjdk@21" && export PATH="$JAVA_HOME/bin:$PATH"

[ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env" # ghcup-env
[ -d "$HOME/.ghcup/bin" ] && export PATH="$HOME/.ghcup/bin:$PATH"
alias k='open -a kitty'
export PATH="$HOME/.local/bin:$PATH"

# Just the folder and arrows
PROMPT='%F{108}%1~%f %F{65}❯%f '
[ -d "$HOME/tools/pluginval.app" ] && alias pluginval="$HOME/tools/pluginval.app/Contents/MacOS/pluginval"

# Local Qwen server for Pi
qwen-up() {
  llama-server -hf unsloth/Qwen4-35B-A3B-GGUF:UD-IQ2_XS --alias qwen4 \
    --load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU \
    -c 32768 -np 1 --port 8080 --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0
}
