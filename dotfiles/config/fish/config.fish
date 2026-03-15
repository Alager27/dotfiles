if status is-interactive
    # --- Estética ---
    set -g fish_greeting "" # Quita el mensaje de bienvenida

    # Colores tipo Hacker (Cianes y Verdes)
    set -U fish_color_command 5fefc7 --bold
    set -U fish_color_param 00afff
    set -U fish_color_quote d7af5f
    set -U fish_color_error ff5f5f

    # --- Alias de "Hacker" ---
    alias ls='lsd --group-directories-first'
    alias cat='bat'
    alias htop='btop'
    alias ff='fastfetch'

    # --- El toque visual de arranque (Lado a Lado) ---
    clear

    # Guardamos el pokemon en un archivo temporal usando Krabby (Alta definición)
    if type -q krabby
        krabby random --no-title > /tmp/pokemon_logo
    end

    # Ejecutamos fastfetch (él pondrá el texto a la derecha del logo)
    fastfetch
end

# Inicializar Starship (Tu prompt personalizado)
if type -q starship
    starship init fish | source
end

# --- Mejoras de Sistema ---
# Forzar Wayland en Firefox para un scroll suave tipo Mac
set -x MOZ_ENABLE_WAYLAND 1
