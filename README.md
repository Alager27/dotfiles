# 🏯 ReyLag VI - Arch Linux Dotfiles

Este repositorio contiene la configuración completa de mi búnker digital en **Arch Linux**, optimizado para un rendimiento fluido y una terminal minimalista.

## 🚀 Componentes del Sistema
* **OS:** Arch Linux Puro.
* **Escritorio:** KDE Plasma.
* **Terminal:** Kitty (Renderizado por GPU).
* **Shell:** ZSH con configuración de auto-árbol (`lsd`).
* **Editor:** Micro.
* **Visuals:** Fastfetch (Logo Arch Japón) + Krabby (Pokémon).
* **Hardware Mac:** `mbpfan` para control térmico.

## 📂 Estructura del Repositorio
* `.zshrc`: Configuración de la shell, alias y funciones.
* `config/`: Archivos de configuración para Kitty, Fastfetch, Ranger y más.
* `system/`: Configuraciones de sistema (ventiladores/energía).
* `paquetes_oficiales.txt`: Lista de software instalado vía pacman.
* `paquetes_aur.txt`: Lista de software instalado vía AUR (yay).

## 🛠️ Instalación y Restauración
Para replicar este entorno en una instalación limpia, ejecuta:

```bash
# 1. Clonar el repositorio
git clone [https://github.com/Alager27/dotfiles.git](https://github.com/Alager27/dotfiles.git)

# 2. Entrar y dar permisos al script
cd dotfiles
chmod +x instalar.sh

# 3. Ejecutar el instalador
./instalar.sh
