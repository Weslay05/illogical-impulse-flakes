{
  description = "Illogical Impulse Shell";
  inputs = {
    quickshell = { url = "github:quickshell-mirror/quickshell"; inputs.nixpkgs.follows = "nixpkgs"; };
  };
  outputs = { quickshell, self, nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      packages = forAllSystems (system: {
        default = nixpkgs.legacyPackages.${system}
          .callPackage ./default.nix {
            quickshellPackage = quickshell.packages.${system}.default;
          };
      });
      
      homeManagerModules.default = {
        imports = [ ./hm-module.nix ];
        _module.args.self = self;
      };
    };
}