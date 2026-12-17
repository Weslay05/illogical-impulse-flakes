{ 
  self, config, lib, pkgs, 

  lm-sensors, swappy, wl-clipboard, libqalculate, bash, jemalloc,
  slurp, # Screenshot
  fuzzel, # Search
  songrec, # Music Recognition
  ddcutil, # Display Info and Control
  matugen, # To convert Wallpaper to Themes
  geoclue2,
  
  bc, uutils-coreutils-noprefix, xdg-user-dirs, yq-go, tesseract4, # illogical-impulse-basic
  nerd-fonts, material-symbols, # Fonts
  ... }:

let
  cfg = config.programs.illogical-impulse;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.programs.illogical-impulse.enable =
    lib.mkEnableOption "Illogical-Impulse-Shell";

  config = lib.mkIf cfg.enable {
    home.packages = [
      package

      lm_sensors swappy wl-clipboard libqalculate bash jemalloc 
      slurp # Screenshot 
      fuzzel # Search 
      songrec # Music Recognition 
      ddcutil # Advanced Display Info and Control 
      matugen # To convert Wallpaper to Themes 
      (geoclue2.override { withDemoAgent = true; })

      bc uutils-coreutils-noprefix xdg-user-dirs yq-go tesseract4 # illogical-impulse-basic
      nerd-fonts.noto material-symbols # Fonts
    ];

    systemd.user.services.illogical-impulse = {
      Unit = {
        Description = "Illogical Impulse Quickshell";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };
    
      Service = {
        ExecStart = "${package}/bin/illogical-impulse";
        Restart = "on-failure";
      };
    
      Install.WantedBy = [ "graphical-session.target" ];
    };
    
  };
}