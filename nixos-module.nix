{ self, config, lib, pkgs, ... }:

let
  cfg = config.services.illogical-impulse;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.services.illogical-impulse.enable =
    lib.mkEnableOption "Illogical-Impulse-Shell";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      package

      pkgs.lm_sensors pkgs.swappy pkgs.wl-clipboard pkgs.libqalculate pkgs.bash pkgs.jemalloc 
      pkgs.slurp # Screenshot 
      pkgs.fuzzel # Search 
      pkgs.songrec # Music Recognition 
      pkgs.ddcutil # Advanced Display Info and Control 
      pkgs.matugen # To convert Wallpaper to Themes 
      (pkgs.geoclue2.override { withDemoAgent = true; })

      pkgs.bc pkgs.uutils-coreutils-noprefix pkgs.xdg-user-dirs pkgs.yq-go pkgs.tesseract4 # illogical-impulse-basic
      pkgs.nerd-fonts.noto pkgs.material-symbols # Fonts
    ];

    systemd.services.illogical-impulse = {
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