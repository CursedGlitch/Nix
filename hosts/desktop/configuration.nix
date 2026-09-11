{ config, pkgs, inputs, lib, ... }:

{
  # ==========================
  # IMPORTS
  # ==========================
  imports = [
    ./hardware-configuration.nix
    ../../modules/system/nvidia.nix
    ../../modules/system/sddm.nix
    ../../modules/home/gaming/steam.nix
    
    # Optional 
    inputs.hermes-agent.nixosModules.default
  ];

  # ==========================
  # NIXPKGS CONFIG
  # ==========================
  nixpkgs.config.allowUnfree = true;

  # ==========================
  # BOOTLOADER & FILESYSTEMS
  # ==========================
  # Enable the systemd-boot EFI bootloader 
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  # Support NTFS and exFAT filesystems 
  boot.supportedFilesystems = [ "ntfs" "exfat" ];

  # ==========================
  # NETWORKING
  # ==========================
  networking.hostName = "crow";
  networking.networkmanager.enable = true;

  # Enable Experimental Nix features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # ==========================
  # FIREWALL
  # ==========================
  networking.firewall.enable = true;
  
  # ==========================
  # TIME & LOCALIZATION
  # ==========================
  time.timeZone = "America/Caracas";
  time.hardwareClockInLocalTime = false;
  services.timesyncd.enable = true;

  # ==========================
  # BLUETOOTH
  # ==========================
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # ==========================
  # AUDIO 
  # ==========================
  services.pulseaudio.enable = false; 
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # ==========================
  # PROGRAMS & SHELL
  # ==========================
  programs.fish.enable = true;
  
  # Hyprland Wayland compositor environment
  programs.hyprland.enable = true; 

  # D-Bus configuration backend support
  programs.dconf.enable = true;
  # Wireshark
  programs.wireshark.enable = true;
  
  # GameMode 
  programs.gamemode.enable = true;

  # ==========================
  # KEYBOARD 
  # ==========================
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # ==========================
  # PRINTING & SERVICES
  # ==========================
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };

  # GVFS virtual filesystem support 
  services.gvfs.enable = true;
  # udisks2 for secure
  services.udisks2.enable = true;
  # Tumbler to generate thumbnail previews
  services.tumbler.enable = true; 

  # ==========================
  # DATABASE SERVICES
  # ==========================
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_15;
  };

  # ==========================
  # PERFORMANCE
  # ==========================
  zramSwap.enable = true; 
  powerManagement.cpuFreqGovernor = "performance";

  # ==========================
  # VIRTUALIZATION
  # ==========================
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = true; 
  };

  # Enable GNOME Keyring integration for secure password and session auto-unlocking
  services.gnome.gnome-keyring.enable = true;
  # Hook SDDM display manager PAM module into GNOME keyring for seamless login unlocks
  security.pam.services.sddm.enableGnomeKeyring = true;

  # ==========================
  # FILE SYSTEMS
  # ==========================
  # Game
  fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/DCD8E915D8E8EEA8";
    fsType = "ntfs3";
    options = [ "nofail" "uid=1000" "gid=100" "rw" "force" "iocharset=utf8" ];
  };
  # Windows
  fileSystems."/mnt/windows" = {
    device = "/dev/disk/by-uuid/D0AA3CAEAA3C92C8";
    fsType = "ntfs-3g";
    options = [ "nofail" "uid=1000" "gid=100" "rw" ];
  }; 
  fileSystems."/mnt/windows-extra" = {
    device = "/dev/disk/by-uuid/2E40BA8840BA5675";
    fsType = "ntfs-3g";
    options = [ "nofail" "uid=1000" "gid=100" "rw" ];
  };

  # ==========================
  # SYSTEM PACKAGES
  # ==========================
  environment.systemPackages = with pkgs; [
    # Core 
    unzip
    zip
    p7zip
    wget
    curl

    # System monitoring & hardware info
    lm_sensors
    pciutils
    usbutils
    
    # VPN & browser
    proton-vpn
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Cisco Packet Tracer
    (stdenv.mkDerivation {
      pname = "cisco-packet-tracer";
      version = "9.0.1";
      src = ./CiscoPacketTracer_901_Ubuntu_64bit.deb;
      # Tools 
      nativeBuildInputs = [
        dpkg
        binutils
        patchelf
        autoPatchelfHook
        makeWrapper
        qt5.wrapQtAppsHook
      ];
      # Libraries and dependencies 
      buildInputs = [
        stdenv.cc.libc
        glib
        fontconfig
        freetype
        xorg.libX11
        xorg.libXrender
        xorg.libXext
        xorg.libXdamage
        xorg.libXrandr
        xorg.libXtst
        xorg.libxkbfile
        mtdev
        tslib
        libinput
        libglvnd
        zlib
        dbus
        nspr
        nss
        alsa-lib
        libdrm
        mesa
        libxkbcommon
        qt5.qtbase
        qt5.qtmultimedia
      ];

      # Extract the Debian package file contents depending on compression layout
      unpackPhase = ''
        ar x $src
        if [ -f data.tar.xz ]; then
          tar -xf data.tar.xz
        elif [ -f data.tar.gz ]; then
          tar -xf data.tar.gz
        else
          dpkg-deb -x $src .
        fi
      '';

      # Install files, patch dynamic linkers, and unpack AppImage layers if needed
      installPhase = ''
        mkdir -p $out/opt
        cp -r opt/* $out/opt/
        
        APPIMAGE=$(find $out/opt -type f -name "*.AppImage" | head -n 1)
        if [ -n "$APPIMAGE" ]; then
          APP_DIR=$(dirname "$APPIMAGE")
          DYNAMIC_LINKER=$(cat $NIX_CC/nix-support/dynamic-linker)
          patchelf --set-interpreter "$DYNAMIC_LINKER" "$APPIMAGE"
          
          cd "$APP_DIR"
          export LD_LIBRARY_PATH="${lib.makeLibraryPath [ stdenv.cc.libc zlib glib ]}"
          ./$(basename "$APPIMAGE") --appimage-extract
          rm -f *.AppImage
          mv squashfs-root pt-internal
          PT_BIN="$APP_DIR/pt-internal/AppRun"
        else
          PT_BIN=$(find $out/opt -type f \( -name "PacketTracer" -o -name "packettracer" \) | head -n 1)
        fi
        
        if [ -z "$PT_BIN" ]; then
          echo "Error: PacketTracer executable not found!"
          exit 1
        fi
        
        mkdir -p $out/bin
        makeWrapper "$PT_BIN" $out/bin/packettracer \
          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.libc glib zlib dbus nspr nss alsa-lib libdrm mesa libxkbcommon xorg.libXdamage xorg.libXrandr xorg.libXtst xorg.libxkbfile mtdev tslib libinput ]}"
      '';
    })
  ];

  # ==========================
  # HERMES AGENT
  # ==========================
  services.hermes-agent = {
    enable = true;
    settings = {
      model.default = "anthropic/claude-sonnet-4";
    };
    addToSystemPackages = true;
  };

  # ==========================
  # USER CONFIGURATION
  # ==========================
  users.users.crow = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" "storage" "docker" "wireshark" "lp" ];
    shell = pkgs.fish;
  };

  # ==========================
  # SYSTEM STATE VERSION
  # ==========================
  system.stateVersion = "26.05";
}
