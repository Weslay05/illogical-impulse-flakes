{ 
  lib, stdenv, stdenvNoCC, makeWrapper, makeFontsConf,
  quickshellPackage, qt6, kdePackages, fontconfig,
  material-symbols, rubik, nerd-fonts,
  gsettings-desktop-schemas, fish, ddcutil, brightnessctl, networkmanager, lm_sensors, swappy, wl-clipboard, libqalculate, bash, hyprland,
  ... }:
let
  runtimeDeps = [
    fish
    ddcutil
    brightnessctl
    networkmanager
    lm_sensors
    swappy
    wl-clipboard
    libqalculate
    bash
    hyprland
  ];
  fontconfig = makeFontsConf {
    fontDirectories = [ material-symbols rubik nerd-fonts.caskaydia-cove ];
  };
  qs = quickshellPackage.withModules [
      qt6.qt5compat
      qt6.qtbase
      qt6.qtdeclarative
      qt6.qtimageformats
      qt6.qtmultimedia
      qt6.qtpositioning
      qt6.qtquicktimeline
      qt6.qtsensors
      qt6.qtsvg
      qt6.qttools
      qt6.qttranslations
      qt6.qtvirtualkeyboard
      qt6.qtwayland
      ##qt6-avif-image-plugin (TODO: seems not available as nixpkg)

      # KDE
      kdePackages.kdialog
      kdePackages.syntax-highlighting
      kdePackages.kirigami
      kdePackages.qtwayland
      kdePackages.qtpositioning
      kdePackages.qtlocation
      kdePackages.syntax-highlighting
      gsettings-desktop-schemas
      kdePackages.kirigami
      kdePackages.kdialog
      kdePackages.syntax-highlighting #syntax-highlighting
  ];
in

stdenvNoCC.mkDerivation {
  pname = "illogical-impulse";
  version = "1.0";

  src = ./shell;

  nativeBuildInputs = [ makeWrapper ];
  #buildInputs = [ qs ];
  dontBuild = true;
  dontPatchShebangs = true;

  #propagatedBuildInputs = runtimeDeps;

  installPhase = ''
    mkdir -p $out/.config/quickshell/ii/
    mkdir -p $out/.local/share/quickshell/
    mkdir -p $out/bin

    cp -r . $out/.config/quickshell/ii/

    makeWrapper ${qs}/bin/qs \
      $out/bin/illogical-impulse \
      --prefix PATH : "${lib.makeBinPath runtimeDeps}" \
      --set FONTCONFIG_FILE "${fontconfig}" \
      --add-flags "-p $out/.config/quickshell/ii"
  '';
}
