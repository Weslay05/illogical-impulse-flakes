{ 
  lib, stdenvNoCC, quickshellPackage, pkgs,
  makeWrapper, makeFontsConf,
  ... }:
let
  qs = quickshellPackage.withModules [
      pkgs.kdePackages.qtwayland
      pkgs.kdePackages.qtpositioning
      pkgs.kdePackages.qtlocation
      pkgs.kdePackages.syntax-highlighting
      pkgs.gsettings-desktop-schemas
      # https://nixos.wiki/wiki/Qt
      # https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/srcs.nix
      pkgs.qt6.qtbase #qt6-base
      pkgs.qt6.qtdeclarative #qt6-declarative
      pkgs.qt6.qt5compat #qt6-5compat
      #pkgs.qt6-avif-image-plugin (TODO: seems not available as nixpkg)
      pkgs.qt6.qtimageformats #qt6-imageformats
      pkgs.qt6.qtmultimedia #qt6-multimedia
      pkgs.qt6.qtquicktimeline #qt6-quicktimeline
      pkgs.qt6.qtsensors #qt6-sensors
      pkgs.qt6.qtsvg #qt6-svg
      pkgs.qt6.qttools #qt6-tools
      pkgs.qt6.qttranslations #qt6-translations
      pkgs.qt6.qtvirtualkeyboard #qt6-virtualkeyboard
      pkgs.qt6.qtwayland #qt6-wayland
      pkgs.kdePackages.kirigami #kirigami
      pkgs.kdePackages.kdialog #kdialog
      pkgs.vulkan-headers #vulkan-headers
      pkgs.libdrm #libdrm
      pkgs.cpptrace #cpptrace
      pkgs.jemalloc #jemalloc
  ];
  fontconfig = pkgs.makeFontsConf {
    fontDirectories = [
      pkgs.noto-fonts-emoji-blob-bin
      pkgs.dejavu_fonts
      pkgs.liberation_ttf
      pkgs.nerd-fonts.noto
      pkgs.nerd-fonts.symbols-only
      pkgs.material-symbols
      pkgs.material-icons
    ];
  };
  runtimeDeps = [
    qs

    pkgs.lm_sensors
    pkgs.swappy
    pkgs.wl-clipboard
    pkgs.libqalculate
    pkgs.bash
    pkgs.jemalloc
    pkgs.slurp # Screenshot
    pkgs.fuzzel # Search
    pkgs.songrec # Music Recognition
    pkgs.ddcutil # Advanced Display Info and Control
    pkgs.matugen # To convert Wallpaper to Themes
    (pkgs.geoclue2.override { withDemoAgent = true; })
    pkgs.bc
    pkgs.uutils-coreutils-noprefix
    pkgs.xdg-user-dirs
    pkgs.yq-go
    pkgs.tesseract4
    pkgs.libsecret # illogical-impulse-basic

    pkgs.hyprpolkitagent
  ];
in

stdenvNoCC.mkDerivation {
  pname = "illogical-impulse";
  version = "1.0";

  src = ./src;

  #dontUnpack = true;
  #dontBuild = true;
  dontPatchShebangs = true;

  nativeBuildInputs = [ makeWrapper ];
  propagatedBuildInputs = runtimeDeps;

  installPhase = ''
    mkdir -p "$out/shell"/
    cp -r ./shell/ "$out"/
    cp ./launcher.sh "$out"/

    makeWrapper "${pkgs.bash}/bin/sh" \
      $out/bin/illogical-impulse \
      --prefix PATH : "${lib.makeBinPath runtimeDeps}" \
      --prefix XDG_DATA_DIRS : "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" \
      --prefix FONTCONFIG_FILE : "$fontconfig" \
      --set out "$out" \
      --add-flags "$out/launcher.sh"
  '';
}
