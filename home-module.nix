{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.illogical-impulse;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.programs.illogical-impulse.enable =
    lib.mkEnableOption "Illogical-Impulse-Shell";

  config = lib.mkIf cfg.enable {
    home.packages = [
      package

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
    ];

    #fonts.fontconfig.enable = true;
    programs.home-manager.enable = true;

    #xdg.portal = {
    #  enable = true;
    #  extraPortals = [
    #    pkgs.kdePackages.xdg-desktop-portal-kde
    #    pkgs.xdg-desktop-portal-gnome
    #    pkgs.xdg-desktop-portal-gtk
    #    pkgs.xdg-desktop-portal-wlr
    #  ];
    #  config = {
    #    common = {
    #      default = [ "gtk" "kde" ];
    #    };
    #    pantheon = {
    #      default = [ "pantheon" "gtk" ];
    #      "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
    #    };
    #    x-cinnamon = {
    #      default = [ "xapp" "gtk" ];
    #    };
    #  };
    #};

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