{ pkgs, lib, ... }:
# ────────────────────────────────────────────────────────────────────────────────────────────────────
# █▀█ █▀█ █▀█ █▀▀ █▀█ █▀█ █▀█▀█    █▀▀ ▀█▀ █▀▀ █▀▀ █▀█
# ▓▀  ▓▀▄ █ ▓ ▓░█ ▓▀▄ █▀▓ █   ▓    ▓░   ▓░ ▀▀▓ ▓░  █ ▓
# ▀   ▀ ▀ ▀▀▀ ▀▀▀ ▀ ▀ ▀ ▀ ▀   ▀    ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀ ▀▀▀
# ────────────────────────────────────────────────────────────────────────────────────────────────────
let
  runtimeLibs = with pkgs; [
    alsa-lib
    dbus
    fontconfig
    freetype
    glib
    harfbuzz
    libdrm
    libglvnd
    libice
    libinput
    libpulseaudio
    libsm
    libx11
    libxcb
    libxcomposite
    libxdamage
    libxext
    libxkbfile
    libxkbcommon
    libxrandr
    libxrender
    libxtst
    mesa
    mtdev
    nspr
    nss
    stdenv.cc.cc.lib
    tslib
    wayland
    xz
    zlib
  ];

  packetTracer = pkgs.stdenv.mkDerivation {
    pname = "cisco-packet-tracer";
    version = "9.0.1";

    src = pkgs.requireFile {
      name = "CiscoPacketTracer_901_Ubuntu_64bit.deb";
      sha256 = "sha256-NoPdh+d5iFNyrpo1wabllNEvST5knnxpdAhynBRZR5s=";
      message = ''
        Descarga Cisco Packet Tracer 9.0.1 (.deb) y ejecuta:
          nix-store --add-fixed sha256 /ruta/al/CiscoPacketTracer_901_Ubuntu_64bit.deb
      '';
    };

    nativeBuildInputs = with pkgs; [
      dpkg
      autoPatchelfHook
      makeWrapper
    ];

    buildInputs = runtimeLibs;

    dontConfigure = true;
    dontBuild = true;

    unpackPhase = ''
      runHook preUnpack
      dpkg-deb --extract "$src" .
      runHook postUnpack
    '';

    installPhase = ''
      runHook preInstall

      appimage=$(find opt -type f -name '*.AppImage' -print -quit)
      if [ -z "$appimage" ]; then
        echo "no se encontró ningún AppImage dentro del .deb" >&2
        exit 1
      fi

      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$appimage"
      chmod +x "$appimage"
      export LD_LIBRARY_PATH="${
        lib.makeLibraryPath [
          pkgs.stdenv.cc.libc
          pkgs.zlib
          pkgs.glib
        ]
      }"
      "$appimage" --appimage-extract >/dev/null
      unset LD_LIBRARY_PATH

      mkdir -p "$out/bin" "$out/opt" "$out/share/applications" \
        "$out/share/icons/hicolor/48x48/apps" \
        "$out/share/icons/hicolor/48x48/mimetypes" \
        "$out/share/mime/packages"
      mv squashfs-root "$out/opt/packettracer"

      appdir="$out/opt/packettracer"

      # Limpiar scripts de backup que trae el paquete
      rm -f "$appdir"/*.orig "$appdir"/*.bak-*

      makeWrapper "$appdir/AppRun" "$out/bin/packettracer" \
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"

      sed -e "s|@EXEC_PATH@|$out/bin/packettracer|g" \
          -e "s|^Icon=.*|Icon=packettracer|" \
          "$appdir/CiscoPacketTracer-9.0.1.desktop" \
          > "$out/share/applications/cisco-packet-tracer.desktop"

      sed -e "s|@EXEC_PATH@|$out/bin/packettracer|g" \
          -e "s|^Icon=.*|Icon=packettracer|" \
          "$appdir/CiscoPacketTracerPtsa-9.0.1.desktop" \
          > "$out/share/applications/cisco-packet-tracer-ptsa.desktop"

      install -Dm644 "$appdir/app.png" \
        "$out/share/icons/hicolor/48x48/apps/packettracer.png"

      # ── MIME types ──
      install -m644 "$appdir"/usr/share/mime/packages/cisco-*.xml \
        "$out/share/mime/packages/"
      install -m644 "$appdir"/usr/share/icons/gnome/48x48/mimetypes/*.png \
        "$out/share/icons/hicolor/48x48/mimetypes/"

      runHook postInstall
    '';

    meta = {
      description = "Network simulation tool used in Cisco Networking Academy courses";
      homepage = "https://www.netacad.com/courses/packet-tracer";
      license = lib.licenses.unfree;
      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
      platforms = [ "x86_64-linux" ];
      mainProgram = "packettracer";
    };
  };
in
{
  environment.systemPackages = [ packetTracer ];
}
