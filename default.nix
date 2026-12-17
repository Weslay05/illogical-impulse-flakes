{ 
  lib, stdenvNoCC, quickshellPackage, pkgs,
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
      pkgs.qt6.qtbase
      pkgs.qt6.qtdeclarative
      pkgs.qt6.qt5compat
      pkgs.qt6.qtimageformats
      pkgs.qt6.qtmultimedia
      pkgs.qt6.qtquicktimeline
      pkgs.qt6.qtsensors
      pkgs.qt6.qtsvg
      pkgs.qt6.qttools
      pkgs.qt6.qttranslations
      pkgs.qt6.qtvirtualkeyboard
      pkgs.qt6.qtwayland
      pkgs.kdePackages.kirigami
      pkgs.kdePackages.kdialog
      pkgs.vulkan-headers
      pkgs.libdrm
      pkgs.cpptrace
      pkgs.jemalloc
  ];
  #fontconfig = pkgs.makeFontsConf {
  #  fontDirectories = [
  #    not working
  #  ];
  #};
  runtimeDeps = [
    qs

    # fonts
    pkgs.noto-fonts-emoji-blob-bin
    pkgs.dejavu_fonts
    pkgs.liberation_ttf
    pkgs.nerd-fonts.noto
    pkgs.nerd-fonts.symbols-only
    pkgs.material-symbols
    pkgs.material-icons
    pkgs.nerd-fonts.jetbrains-mono
    # pkgs.ttf-readex-pro # TODO: seems not available
    pkgs.twemoji-color-font #ttf-twemoji

    pkgs.kdePackages.kdialog
    pkgs.upscayl
    pkgs.lm_sensors
    pkgs.bash
    pkgs.libsecret # illogical-impulse-basic
    pkgs.hyprpolkitagent

    ##### Sure #####
    ## Basic cli tool
    pkgs.inetutils ## inetutils: provides hostname, ifconfig, ping, etc.
    pkgs.libnotify ## libnotify: provides notify-send

    ##### Other MISC #####
    pkgs.dbus pkgs.xlsclients
    pkgs.foot
    pkgs.kdePackages.kconfig
    pkgs.hyprlock
    #pkgs.pamtester # Maintainerless

    ### illogical-impulse-audio
    pkgs.libcava
    # pkgs.lxqt.pavucontrol-qt
    # pkgs.wireplumber #wireplumber
    pkgs.libdbusmenu-gtk3
    pkgs.playerctl

    ### illogical-impulse-backlight
    (pkgs.geoclue2.override { withDemoAgent = true; }) #geoclue
    pkgs.brightnessctl
    pkgs.ddcutil

    ### illogical-impulse-basic
    pkgs.bc
    pkgs.uutils-coreutils-noprefix
    pkgs.cliphist
    #pkgs.cmake
    pkgs.curlFull
    pkgs.wget
    pkgs.ripgrep
    pkgs.j
    pkgs.xdg-user-dirs
    pkgs.rsync
    pkgs.yq-go

    ### illogical-impulse-bibata-modern-classic-bin
    #pkgs.bibata-cursors

    ### illogical-impulse-fonts-themes
    pkgs.adw-gtk3
    pkgs.kdePackages.breeze
    pkgs.kdePackages.breeze-icons
    #breeze-plus # TODO: Not available
    pkgs.darkly
    pkgs.eza

    pkgs.fish
    pkgs.fontconfig
    #pkgs.kitty
    pkgs.matugen
    pkgs.xdg-user-dirs
    pkgs.xdg-user-dirs-gtk
    #pkgs.otf-space-grotesk # TODO: Not available
    pkgs.starship

    ### illogical-impulse-hyprland
    #hyprland
    pkgs.hyprsunset
    pkgs.wl-clipboard

    ### illogical-impulse-kde
    pkgs.kdePackages.bluedevil
    pkgs.gnome-keyring
    pkgs.networkmanager
    pkgs.kdePackages.plasma-nm
    pkgs.kdePackages.dolphin
    pkgs.kdePackages.systemsettings

    ### illogical-impulse-python
    pkgs.uv
    pkgs.gtk4
    pkgs.libadwaita
    pkgs.libsoup_3
    pkgs.libportal-gtk4
    pkgs.gobject-introspection

    ### illogical-impulse-screencapture
    pkgs.hyprshot
    pkgs.slurp
    pkgs.swappy
    pkgs.tesseract
    pkgs.wf-recorder

    ### illogical-impulse-toolkit
    #pkgs.upower
    pkgs.wtype
    pkgs.ydotool

    ### illogical-impulse-widgets
    pkgs.fuzzel
    pkgs.glib
    pkgs.imagemagick
    #pkgs.hypridle
    pkgs.hyprlock
    pkgs.hyprpicker
    pkgs.songrec
    pkgs.translate-shell
    pkgs.wlogout
    pkgs.libqalculate
  ];
in

stdenvNoCC.mkDerivation {
  pname = "illogical-impulse";
  version = "1.0";

  src = ./src;

  #dontUnpack = true;
  #dontBuild = true;
  dontPatchShebangs = true;
  #dontWrapQtApps = true;

  nativeBuildInputs = [ pkgs.makeWrapper pkgs.qt6.wrapQtAppsHook ];
  propagatedBuildInputs = runtimeDeps;

  installPhase = ''
    mkdir -p "$out/shell"/
    cp -r ./shell/ "$out"/
    cp ./launcher.sh "$out"/

    makeWrapper "${pkgs.bash}/bin/sh" \
      $out/bin/illogical-impulse \
      --prefix PATH : "${lib.makeBinPath runtimeDeps}" \
      --prefix XDG_DATA_DIRS : "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" \
      --set out "$out" \
      --add-flags "$out/launcher.sh"
  '';
}
