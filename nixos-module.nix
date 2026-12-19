{ config, lib, pkgs, ... }:

let
  cfg = config.services.illogical-impulse;
in {
  options.services.illogical-impulse = {
    enable = lib.mkEnableOption "Illogical Impulse Shell";

    package = lib.mkOption {
      type = lib.types.package;
      # default = cfg.package; Calling yourself is illegal
      description = "Package for Illogical Impulse Shell.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      cfg.package
      pkgs.hyprland
      pkgs.hypridle
      pkgs.hyprshot
      pkgs.hyprlock
      pkgs.hyprpolkitagent
      pkgs.hyprpicker
      pkgs.kitty
    ];

    fonts.fontconfig.enable = true;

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
      description = "Illogical Impulse Quickshell";
      
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      
      serviceConfig = {
        ExecStart = "${cfg.package}/bin/illogical-impulse";
        Restart = "on-failure";
      };
    };

  };
}
