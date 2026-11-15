# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█      █▀▀ ▀█▀ █▀▀ █▀▀ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓      ▓░   ▓░ ▀▀▓ ▓░  █ ▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀      ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀
# ─────────────────────────────────────────────────────────────────────────────────────────────────────────
{ config, pkgs, lib, ... }:

with pkgs;

{
  environment.systemPackages = [
    (stdenv.mkDerivation {
      pname = "cisco-packet-tracer";
      version = "9.0.1";
      src = ./CiscoPacketTracer_901_Ubuntu_64bit.deb;

      dontWrapQtApps = true;

      # ── Tools & Hook ──
      nativeBuildInputs = [
        dpkg
        binutils
        autoPatchelfHook
        makeWrapper
        qt5.wrapQtAppsHook
      ];

      # ── Dependencies ──
      buildInputs = [
        glib
        fontconfig
        freetype
        libx11
        libxrender
        libxext
        libxdamage
        libxrandr
        libxtst
        libxkbfile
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

      # ── Script ──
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
          --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.libc glib zlib dbus nspr nss alsa-lib libdrm mesa libxkbcommon libxdamage libxrandr libxtst libxkbfile mtdev tslib libinput ]}"
      '';
    })
  ];
}
