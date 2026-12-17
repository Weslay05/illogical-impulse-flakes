{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.hello-project;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.programs.hello-project.enable =
    lib.mkEnableOption "Hello Project";

  config = lib.mkIf cfg.enable {
    home.packages = [ package ];

    systemd.user.services.hello-project = {
      Unit = {
        Description = "Hello Project";
      };

      Service = {
        Type = "oneshot";
        ExecStart = "${package}/bin/hello-project";
      };

      Install = {
        WantedBy = [ "default.target" ];
      };
    };
    
  };
}