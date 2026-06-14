# Ruta de Oh-My-Zsh
export ZSH="$HOME/.oh-my-zsh"

# Tema (puedes cambiarlo por 'ys', 'agnoster', o el que uses)
ZSH_THEME="robbyrussell"

# Plugins activos (incluyendo autocompletado y resaltado)
plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# --- CONFIGURACIÓN DEL MENÚ INTERACTIVO (ELEGIR CON FLECHAS) ---
# Activar el sistema de autocompletado moderno
autoload -Uz compinit && compinit

# Forzar el menú de selección visual al presionar Tab dos veces
zstyle ':completion:*' menu select

# Permitir navegar con las flechas del teclado en el menú
zmodload zsh/complist
bindkey -M menuselect '^I' menu-complete    # Tab avanza
bindkey -M menuselect '^[[Z' reverse-menu-complete # Shift+Tab retrocede

# Colores en el menú de autocompletado (ignora mayúsculas/minúsculas)
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*'

# --- TUS VARIABLES Y ENTORNOS ---
export PATH="$PATH:$HOME/.local/bin"
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

