{ stdenv, cmake, ninja }:

stdenv.mkDerivation {
  pname = "hello-project";
  version = "1.0";

  src = ./src;
  #cmakeBuildDir = "build";
  #dontUnpack = true;

  nativeBuildInputs = [ cmake ninja ]; # Build tools
  # buildInputs = []; # Build libraries
  # propagatedBuildInputs = []; # propagated into apps depending on this

  #preInstall = '' '';

  #installPhase = '' '';

  postInstall = ''
    mkdir -p $out/share/hello-project
    #cp -r quickshell $out/share/hello-project/
  '';
}