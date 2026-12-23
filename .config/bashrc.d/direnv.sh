if ! command -v direnv &>/dev/null; then
  return
fi

if ! command -v _direnv_hook &>/dev/null; then
  eval "$(direnv hook bash)"
fi
