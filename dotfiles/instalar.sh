#!/bin/bash

# Colores para la terminal
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}🚀 INICIANDO RESTAURACIÓN TOTAL: REYLAG VI (Arch Puro)${NC}"
echo "🎧 Configuración: KZ Castor + AM01 | Setup 0-0-1-1"

# 1. PREPARAR YAY (AUR)
if ! command -v yay > /dev/null; then
    echo "📦 Instalando yay..."
    sudo pacman -S --needed base-devel git
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay && makepkg -si && cd -
fi

# 2. INSTALAR PAQUETES OFICIALES
# Filtramos paquetes específicos de Endeavour para evitar conflictos
echo "🛠️ Instalando paquetes oficiales desde tu lista..."
grep -vE "endeavouros|eos-|welcome" paquetes_oficiales.txt > /tmp/lista_limpia.txt
sudo pacman -S --needed - < /tmp/lista_limpia.txt

# 3. INSTALAR PAQUETES AUR
echo "✨ Instalando paquetes AUR (Krabby, mbpfan, etc.)..."
# Usamos tu lista de AUR directamente 
yay -S --needed - < paquetes_aur.txt

# 4. RESTAURAR CONFIGURACIONES (DOTFILES)
echo "📂 Copiando ADN del sistema..."
mkdir -p ~/.config
cp -r config/* ~/.config/
cp .zshrc ~/

# 5. ACTIVAR SERVICIOS CRÍTICOS
echo "❄️ Activando control de ventilación para Mac..."
sudo systemctl enable --now mbpfan 

echo "📡 Activando Bluetooth y Red..."
sudo systemctl enable --now bluetooth NetworkManager

# 6. FINALIZAR
echo -e "${CYAN}✅ ¡Bunker restaurado con éxito!${NC}"
echo "👉 Escribe 'zsh' para entrar en tu nueva terminal."
