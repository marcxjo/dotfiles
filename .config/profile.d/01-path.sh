#
# Append custom paths
#

append_path() {
  case ":$PATH:" in
  *:"$1":*) ;;
  *)
    PATH="${PATH:+$PATH:}${1}"
    ;;
  esac
}

# Add support for user paths to user-installed commands
append_path "${HOME}/.local/bin"
append_path "${HOME}/bin"

[ -d "${HOME}/.local/opt/JetBrains/Toolbox/scripts" ] &&
  append_path "${HOME}/.local/opt/JetBrains/Toolbox/scripts"

unset prepend_path

export PATH
