{ self, config, lib, pkgs, ... }:

let
  cfg = config.programs.hello-project;

in {
  options.programs.hello-project.enable =
    lib.mkEnableOption "Hello Project";

  config = lib.mkIf cfg.enable {
    home.packages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.default
      _module.args.self = self;
    ];
  };
}