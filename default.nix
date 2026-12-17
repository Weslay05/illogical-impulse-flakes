{ stdenv }:

stdenv.mkDerivation {
  pname = "hello-project";
  version = "1.0";

  src = ./src/hello.sh;

  dontUnpack = true;

  # nativeBuildInputs = []; # Build tools
  # buildInputs = []; # Build libraries
  # propagatedBuildInputs = []; # propagated into apps depending on this

  #preInstall = '' '';

  installPhase = ''
    mkdir -p $out/bin

    cp $src $out/bin/hello-project
    chmod +x $out/bin/hello-project
  '';

  #postInstall = '' '';
}