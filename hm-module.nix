{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.hello-project;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.programs.hello-project.enable =
    lib.mkEnableOption "Hello Project";

  config = lib.mkIf cfg.enable {
    home.packages = [ package ];

    # Package on User only Layer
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

    # Package as System Wide
    systemd.services.hello-project = {
      description = "Hello Project";

      wantedBy = [ "multi-user.target" ];

      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${package}/bin/hello-project";
      };
    };
  };
}