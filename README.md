# Illogical Impulse Flakes

This is a Flake for the Illogical Impulse shell of end-4 hyprland dots: https://github.com/end-4/dots-hyprland.git

There's a service and package for home manager or system wide to enable it with systemctl.

---

To Import a Flake input into Home-Manager or normal system layer do something like:

1. import a module

- For Home Manager: `inputs.example-module.homeManagerModules.default`
- System Wide: `inputs.example-module.nixosModules.default`

2. Activate Service

- System Wide: `services.example-module.enable = true;`
- For Home Manager: `programs.example-module.enable = true;`

You can ignore this for pure Packages then just use `inputs.example-module.packages.${pkgs.stdenv.hostPlatform.system}.default`
