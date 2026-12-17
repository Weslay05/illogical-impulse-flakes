{
  description = "Illogical Impulse Shell";

  outputs = { self, nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      packages = forAllSystems (system: {
        default = nixpkgs.legacyPackages.${system}
          .callPackage ./default.nix {};
      });
      
      homeManagerModules.default = {
        imports = [ ./hm-module.nix ];
        _module.args.self = self;
      };
    };
}