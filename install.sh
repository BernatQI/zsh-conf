#!/bin/bash

echo "Instalando configuración genérica de Zsh..."

# Añadir delimitador
echo -e "\n# --- ZSH Generic Config ---" >> ~/.zshrc

# Comprobar si estamos ejecutando en local (repo clonado)
if [ -f "$(dirname "$0")/zshrc-generic" ]; then
    cat "$(dirname "$0")/zshrc-generic" >> ~/.zshrc
else
    # Descargar de GitHub si se ejecuta vía curl o wget
    curl -fsSL "https://raw.githubusercontent.com/BernatQI/zsh-conf/main/zshrc-generic" >> ~/.zshrc
fi

echo "# --- End ZSH Generic Config ---" >> ~/.zshrc

echo "✅ Configuración añadida a ~/.zshrc. Reinicia tu terminal o ejecuta 'source ~/.zshrc'."
