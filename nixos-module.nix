{ 
  self, config, lib, pkgs, 
  libdrm, #libdrm
  cpptrace, #cpptrace
  jemalloc, #jemalloc
  slurp, # Screenshot
  fuzzel, # Search
  songrec, # Music Recognition
  ddcutil, # Advanced Display Info and Control
  matugen, # To convert Wallpaper to Themes
  (geoclue2.override { withDemoAgent = true; }),

  ### illogical-impulse-basic
  bc,
  uutils-coreutils-noprefix,
  xdg-user-dirs,
  yq-go,
  tesseract4,
  ... }:

let
  cfg = config.services.illogical-impulse;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.services.illogical-impulse.enable =
    lib.mkEnableOption "Illogical-Impulse-Shell";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      package
      #vulkan-headers #vulkan-headers
      libdrm
      cpptrace
      jemalloc
      slurp # Screenshot
      fuzzel # Search
      songrec # Music Recognition
      ddcutil # Advanced Display Info and Control
      matugen # To convert Wallpaper to Themes
      (geoclue2.override { withDemoAgent = true; })

      ### illogical-impulse-basic
      bc #bc
      uutils-coreutils-noprefix #coreutils
      xdg-user-dirs #xdg-user-dirs
      yq-go #go-yq
      tesseract4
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