{ self, config, lib, pkgs, ... }:

let
  cfg = config.services.hello-project;
  package = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  options.services.hello-project.enable =
    lib.mkEnableOption "Hello Project";

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ package ];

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