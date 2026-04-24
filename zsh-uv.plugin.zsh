(( $+commands[uv] )) || return 0

local _zsh_uv_dir="${0:A:h}"

if [[ ! -f "${_zsh_uv_dir}/_uv" || "${commands[uv]}" -nt "${_zsh_uv_dir}/_uv" ]]; then
  uv generate-shell-completion zsh >| "${_zsh_uv_dir}/_uv"
fi

if (( $+commands[uvx] )) && [[ ! -f "${_zsh_uv_dir}/_uvx" || "${commands[uvx]}" -nt "${_zsh_uv_dir}/_uvx" ]]; then
  uvx --generate-shell-completion zsh >| "${_zsh_uv_dir}/_uvx"
fi

fpath+=("${_zsh_uv_dir}")
autoload -Uz _uv
(( $+commands[uvx] )) && autoload -Uz _uvx
