{ 
  stdenvNoCC, quickshell,
  qt6, makeWrapper,
  kdePackages,
  gsettings-desktop-schemas,
  ... }:
let
  qs = quickshell.withModules [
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

  nativeBuildInputs = [ cmake ninja ]; # Build tools
  # buildInputs = []; # Build libraries
  # propagatedBuildInputs = []; # propagated into apps depending on this

  #preInstall = '' '';

  installPhase = ''
    mkdir -p $out/.config/quickshell/ii/
    mkdir -p $out/.local/share/quickshell/
    mkdir -p $out/bin

    cp -r . $out/.config/quickshell/ii/

    makeWrapper ${qs}/bin/qs \
      $out/bin/illogical-impulse \
      --add-flags "-p $out/.config/quickshell/ii"
  '';
}

=======
    cp -r . $out/.config/quickshell/ii/

    makeWrapper ${quickshell}/bin/qs \
      $out/bin/illogical-impulse \
      --add-flags "-p $out/.config/quickshell/ii"
  '';
}
>>>>>>> 9fdfe3d (First major wall)
