# JDK for javac (Homebrew OpenJDK 21)
[ -d /opt/homebrew/opt/openjdk@21 ] && export JAVA_HOME="/opt/homebrew/opt/openjdk@21" && export PATH="$JAVA_HOME/bin:$PATH"

[ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env" # ghcup-env
[ -d "$HOME/.ghcup/bin" ] && export PATH="$HOME/.ghcup/bin:$PATH"
alias k='open -a kitty'
export PATH="$HOME/.local/bin:$PATH"

# Just the folder and arrows
PROMPT='%F{108}%1~%f %F{65}❯%f '
[ -d "$HOME/tools/pluginval.app" ] && alias pluginval="$HOME/tools/pluginval.app/Contents/MacOS/pluginval"

# "lets code" -> jump to 2027 personal projects
lets() {
  if [[ "$1" == "code" ]]; then
    cd "$HOME/Coding/Personal Projects/2027" || return
  else
    echo "usage: lets code" >&2; return 1
  fi
}

# Docker Desktop CLI
export PATH="$PATH:/Applications/Docker.app/Contents/Resources/bin"

# "qwen" -> Pi on the local Qwen model; starts the server, stops it on exit
qwen() {
  setopt local_options local_traps no_monitor
  local url=http://127.0.0.1:8080/health log="$HOME/.cache/qwen-server.log" pid=
  if ! curl -sf $url >/dev/null; then
    echo "Loading Qwen (log: $log)..."
    mkdir -p "${log:h}"
    llama-server -hf unsloth/Qwen4-35B-A3B-GGUF:UD-IQ2_XS --alias qwen4 \
      --load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU \
      -c 32768 -np 1 --port 8080 --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
      >"$log" 2>&1 &
    pid=$!
    trap 'kill $pid 2>/dev/null; return 130' INT
    until curl -sf $url >/dev/null; do
      kill -0 $pid 2>/dev/null || { echo "Server failed, see $log" >&2; return 1; }
      sleep 2
    done
  fi
  pi "$@"
  [[ -n $pid ]] && kill $pid
}
