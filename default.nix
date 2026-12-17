{ stdenv }:

stdenv.mkDerivation {
  pname = "hello-project";
  version = "1.0";

  src = ./src/hello.sh;

  dontUnpack = true;

  #preInstall = '' '';

  installPhase = ''
    mkdir -p $out/bin

    cp $src $out/bin/hello-project
    chmod +x $out/bin/hello-project
  '';

  #postInstall = '' '';
}