{
  stdenvNoCC,
  fetchurl,
  ...
}:
stdenvNoCC.mkDerivation rec {
  pname = "fyom";
  version = "v26.12.16-alpha-10";
  src = fetchurl {
    url = "https://github.com/fyom-org/fyom/releases/download/v26.12.16-alpha-10/fyom-server-26.12.16-alpha-10-linux-amd64.tar.gz";
    sha256 = "sha256-w9k3g+u642Cyuc5HJ/BMOFrx7BHQmM5b94v62XzU58s=";
  };
  unpackPhase = ''
    tar xf ${src}
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp fyom-server-linux-x86_64/fyom $out/bin/
  '';
}
