#!/bin/bash

# Salir inmediatamente si ocurre un error
set -e

echo "🚀 ¡Iniciando la restauración de tus Dotfiles en Linux Mint!"
echo "--------------------------------------------------------"

# 1. Asegurar que el sistema está actualizado e instalar Nala
echo "📦 Actualizando repositorios e instalando Nala..."
sudo apt update && sudo apt install -y nala

# 2. Instalar los paquetes respaldados
if [ -f ~/dotfiles/packages.txt ]; then
    echo "📥 Instalando tus programas mediante Nala..."
    sudo dpkg --set-selections < ~/dotfiles/packages.txt
    sudo nala install -y
else
    echo "⚠️ No se encontró packages.txt, saltando instalación de programas."
fi

# 3. Crear directorios base por si no existen
mkdir -p ~/.config
mkdir -p ~/.local/share/icons
mkdir -p ~/.local/share/themes

# 4. Crear los Enlaces Simbólicos (Mapeo de configuraciones)
echo "🔗 Enlazando tus archivos de configuración..."

# Archivo de terminal Zsh
ln -sf ~/dotfiles/zshrc ~/.zshrc

# Carpetas de aplicaciones dentro de .config
ln -sfn ~/dotfiles/config/htop ~/.config/htop
ln -sfn ~/dotfiles/config/btop ~/.config/btop
ln -sfn ~/dotfiles/config/neofetch ~/.config/neofetch
ln -sfn ~/dotfiles/config/plank ~/.config/plank
ln -sfn ~/dotfiles/config/gtk-3.0 ~/.config/gtk-3.0
ln -sfn ~/dotfiles/config/cinnamon ~/.config/cinnamon

# 5. Restaurar temas, iconos y cursores (si se respaldaron localmente)
echo "🎨 Restaurando carpetas de temas e iconos locales..."
if [ -d ~/dotfiles/local/share/icons ]; then
    cp -r ~/dotfiles/local/share/icons/* ~/.local/share/icons/ 2>/dev/null || true
fi
if [ -d ~/dotfiles/local/share/themes ]; then
    cp -r ~/dotfiles/local/share/themes/* ~/.local/share/themes/ 2>/dev/null || true
fi

# 6. Cargar la configuración de Cinnamon (Paneles, esquemas, fondos)
if [ -f ~/dotfiles/cinnamon_settings.dconf ]; then
    echo "🖥️ Aplicando personalización de Cinnamon..."
    dconf load /org/cinnamon/ < ~/dotfiles/cinnamon_settings.dconf
fi

echo "--------------------------------------------------------"
echo "✨ ¡Listo, Phoenix! Tu entorno ha reaparecido con éxito. Reinicia la terminal para ver los cambios."
