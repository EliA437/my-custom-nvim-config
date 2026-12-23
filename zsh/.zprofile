# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:$HOME/.docker/bin"
# End of Docker Desktop section.

for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv zsh)" && break; done

# Setting PATH for Python 3.14
# The original version is saved in .zprofile.pysave
[ -d /Library/Frameworks/Python.framework/Versions/3.14/bin ] && export PATH="/Library/Frameworks/Python.framework/Versions/3.14/bin:$PATH"
