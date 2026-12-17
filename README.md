# nix-flake-hello-world

use home.file.".config/quickshell/hello-project".source =
  "${package}/share/hello-project/quickshell";

To create a link into the package in home managers module.
