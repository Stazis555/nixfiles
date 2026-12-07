{
  lib,
  stdenv,
  stdenvNoCC,
  fetchurl,
  appimageTools,
  autoPatchelfHook,
  wrapGAppsHook4,
  glib,
  glib-networking,
  gsettings-desktop-schemas,
  gtk4,
  webkitgtk_6_0,
  cairo,
  pango,
  gdk-pixbuf,
  graphene,
  libsoup_3,
  fontconfig,
  libxkbcommon,
  wayland,
  vulkan-loader,
  libGL,
  libGLX,
  libglvnd,
  libpulseaudio,
  alsa-lib,
  gst_all_1,
  pipewire,
  libx11,
  libxi,
  libxrandr,
  libxcursor,
  bubblewrap,
  xdg-dbus-proxy,
}:
let
  pname = "serein";
  version = "1.0.0-nightly.20261204.115";
  appimage = fetchurl {
    url = "https://github.com/ViceVerse-cz/Serein/releases/download/v${version}/serein-v${version}-Linux-X64.AppImage";
    hash = "sha256-yxkMV+fsy20wIDpxiUGKBjbD/y1Qgl+3Ps2HzO5bM3g=";
  };
  graphicsDeps = [
    vulkan-loader
    libGL
    libGLX
    libglvnd
  ];
  windowingDeps = [
    wayland
    libxkbcommon
    libx11
    libxi
    libxrandr
    libxcursor
  ];
  gstPlugins = with gst_all_1; [
    gstreamer
    gst-plugins-base
    gst-plugins-good
    gst-plugins-bad
    gst-libav
    pipewire
  ];
in
stdenvNoCC.mkDerivation {
  inherit pname version;

  # Install the release binary; only extraction and NixOS library patching run locally.
  src = appimageTools.extract {
    inherit pname version;
    src = appimage;
  };

  nativeBuildInputs = [
    autoPatchelfHook
    wrapGAppsHook4
  ];
  buildInputs = [
    stdenv.cc.cc.lib
    glib
    glib-networking
    gsettings-desktop-schemas
    gtk4
    webkitgtk_6_0
    cairo
    pango
    gdk-pixbuf
    graphene
    libsoup_3
    fontconfig
    libpulseaudio
    alsa-lib
  ]
  ++ graphicsDeps
  ++ windowingDeps
  ++ gstPlugins;

  # winit/wgpu load these libraries dynamically rather than linking them directly.
  runtimeDependencies = graphicsDeps ++ windowingDeps;
  dontConfigure = true;
  dontBuild = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    cp -r usr/. "$out/"
    substituteInPlace "$out/share/applications/cz.viceverse.serein.desktop" \
      --replace-fail "Exec=serein" "Exec=$out/bin/serein"
    runHook postInstall
  '';

  preFixup = ''
    gappsWrapperArgs+=(
      --prefix PATH : "${
        lib.makeBinPath [
          bubblewrap
          xdg-dbus-proxy
        ]
      }"
      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${
        lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gstPlugins
      }"
    )
  '';

  meta = {
    description = "Native Discord client (prebuilt nightly)";
    homepage = "https://github.com/ViceVerse-cz/Serein";
    license = with lib.licenses; [
      mit
      asl20
    ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "serein";
  };
}
