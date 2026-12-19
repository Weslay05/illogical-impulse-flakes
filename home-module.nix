{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.illogical-impulse;
in {
  options.programs.illogical-impulse = {
    enable = lib.mkEnableOption "Illogical Impulse Shell";

    package = lib.mkOption {
      type = lib.types.package;
      # default = cfg.package; Calling yourself is illegal
      description = "Package for Illogical Impulse Shell.";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [
      cfg.package
    ];

    fonts.fontconfig.enable = true;
    programs.home-manager.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [
        pkgs.kdePackages.xdg-desktop-portal-kde
        pkgs.xdg-desktop-portal-gnome
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-wlr
      ];

      config = {
        common.default = [ "gtk" "kde" ];
        pantheon = {
          default = [ "pantheon" "gtk" ];
          "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
        };
        x-cinnamon.default = [ "xapp" "gtk" ];
      };
    };

    systemd.user.services.illogical-impulse = {
      Unit = {
        Description = "Illogical Impulse Quickshell";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
      };
      Service = {
        ExecStart = "${cfg.package}/bin/illogical-impulse";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };
    
  };
}
