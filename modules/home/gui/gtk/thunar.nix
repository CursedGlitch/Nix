{ pkgs, ... }:
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀▀ ▀█▀ █ █      ▀█▀ █ █ █ █ █▀▄█ █▀█ █▀█
# ▓░█  ▓░ ▓▀▄       ▓░ █▀▓ █ ▓ █  ▓ █▀▓ ▓▀▄
# ▀▀▀  ▀  ▀ ▀       ▀  ▀ ▀ ▀▀▀ ▀  ▀ ▀ ▀ ▀ ▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{
  # Instalar Thunar
  home.packages = with pkgs; [
    thunar
    thunar-volman      
  ];

  gtk.gtk3.extraCss = ''
    
    window.thunar separator {
        background: transparent;
        border: none;
        min-height: 0px;
        min-width: 0px;
    }
    
    window.thunar toolbar, 
    window.thunar .toolbar, 
    window.thunar headerbar, 
    window.thunar .headerbar {
        border-bottom: none;
    }
    
    window.thunar .sidebar {
        border-right: none;
        background-color: transparent; 
    }
    
    window.thunar statusbar, 
    window.thunar .statusbar {
        border-top: none;
    }

    window.thunar .standard-view {
        background-color: transparent;
    }
  '';
}
