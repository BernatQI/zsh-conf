# Función para acortar rutas: 5 chars + ... para padres, nombre completo para actual
function _bernatqi_custom_pwd {
  # Si estamos en HOME, no imprimimos la ruta (evita duplicidad con el ~ del prompt)
  if [[ "$PWD" == "$HOME" ]]; then
    return
  fi

  local DIR="${PWD/#$HOME/~}"
  local -a parts
  parts=("${(@s:/:)DIR}")
  local len=${#parts}
  local output=""

  for ((i=1; i<len; i++)); do
    local part="${parts[$i]}"
    if [[ -z "$part" ]]; then
       output+="/"
    elif [[ "$part" == "~" ]]; then
       output+="/" # Reemplazamos ~ por / para que quede como raiz visual
    elif [[ ${#part} -gt 5 ]]; then
       output+="${part[1,5]}.../"
    else
       output+="${part}/"
    fi
  done
  
  output+="${parts[$len]}"
  echo "$output"
}

# Lógica del prompt:
# 1. Inicio: Icono (Casa/Fuego) + Flecha roja si hubo error anterior.
# 2. Path: Nuestra función custom en cyan.
# 3. Final: 
#    - Si es Root (%!): Muestra Fuego y el tilde en ROJO.
#    - Si es User: Muestra el tilde en color normal (reset).
PROMPT="%(?:%{$fg[cyan]%}%(!.🔥.🏠)%{$reset_color%} :%{$fg_bold[red]%}%1{➜%} )%{$fg[cyan]%}\$(_bernatqi_custom_pwd)%{$reset_color%} %(!.🔥 %{$fg_bold[red]%}~.%{$reset_color%}~) "
PROMPT+='$(git_prompt_info)'

# Configuración Git:
ZSH_THEME_GIT_PROMPT_PREFIX="%{\e[3;38;5;136m%}"
ZSH_THEME_GIT_PROMPT_SUFFIX=" %{$reset_color%} "
ZSH_THEME_GIT_PROMPT_DIRTY=""
ZSH_THEME_GIT_PROMPT_CLEAN=""
