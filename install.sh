#!/bin/bash

echo "Instalando configuración genérica de Zsh..."

# Función para instalar Zsh y establecerlo como default
install_zsh() {
    if command -v zsh &> /dev/null; then
        echo "✅ Zsh ya está instalado."
    else
        echo "⚠️ Zsh no está instalado. Intentando instalar..."
        if command -v apt &> /dev/null; then
            sudo apt update && sudo apt install -y zsh
        elif command -v dnf &> /dev/null; then
            sudo dnf install -y zsh
        elif command -v yum &> /dev/null; then
            sudo yum install -y zsh
        elif command -v pacman &> /dev/null; then
            sudo pacman -S --noconfirm zsh
        elif command -v brew &> /dev/null; then
            brew install zsh
        else
            echo "❌ No se pudo determinar el gestor de paquetes. Por favor, instala zsh manualmente."
            exit 1
        fi
    fi

    # Cambiar shell por defecto a zsh si no lo es
    if [ "$SHELL" != "$(which zsh)" ]; then
        echo "🔄 Cambiando la shell por defecto a Zsh..."
        chsh -s $(which zsh)
    fi
}

install_zsh

# Comprobar si Oh My Zsh está instalado
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "⚠️ Oh My Zsh no está instalado. Instalando..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# Preparar carpeta de temas y plugins
ZSH_CUSTOM="$HOME/.oh-my-zsh/custom"
mkdir -p "$ZSH_CUSTOM/themes"
mkdir -p "$ZSH_CUSTOM/plugins"

# Instalar plugins externos si no existen
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    echo "📦 Instalando plugin zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    echo "📦 Instalando plugin zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# Añadir delimitador al .zshrc
echo -e "\n# --- ZSH Generic Config ---" >> ~/.zshrc

# Comprobar si estamos ejecutando en local (repo clonado)
if [ -f "$(dirname "$0")/zshrc-generic" ]; then
    cat "$(dirname "$0")/zshrc-generic" >> ~/.zshrc
    cp "$(dirname "$0")/bernatqi.zsh-theme" "$ZSH_CUSTOM/themes/"
else
    # Descargar de GitHub si se ejecuta vía curl o wget
    curl -fsSL "https://raw.githubusercontent.com/BernatQI/zsh-conf/main/zshrc-generic" >> ~/.zshrc
    curl -fsSL "https://raw.githubusercontent.com/BernatQI/zsh-conf/main/bernatqi.zsh-theme" -o "$ZSH_CUSTOM/themes/bernatqi.zsh-theme"
fi

echo "# --- End ZSH Generic Config ---" >> ~/.zshrc

echo "✅ Configuración y tema añadidos a ~/.zshrc. Reinicia tu terminal o ejecuta 'zsh'."
