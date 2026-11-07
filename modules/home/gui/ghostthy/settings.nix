{ config, pkgs, ... }:

{
  programs.ghostty.settings = {
    # Visuales y Opacidad
    background-opacity = 0.85;
    window-padding-x = 12;
    window-padding-y = 12;
    window-decoration = "none";

    # Dimensiones de la ventana
    window-width = 1100;
    window-height = 650;

    # Comportamiento del scroll y ratón
    mouse-scroll-multiplier = 5.0;

    # Notificaciones y UX
    confirm-close-surface = false;
    
    # Corrección: Ahora espera un string, no un booleano
    copy-on-select = "false"; 
  };
}
