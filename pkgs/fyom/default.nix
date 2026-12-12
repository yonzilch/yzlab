{
  stdenvNoCC,
  fetchurl,
  ...
}:
stdenvNoCC.mkDerivation rec {
  pname = "fyom";
  version = "v26.12.12-alpha-6";
  src = fetchurl {
    url = "https://github.com/fyom-org/fyom/releases/download/v26.12.12-alpha-6/fyom-server-26.12.12-alpha-6-linux-amd64.tar.gz";
    sha256 = "sha256-Z5ucz1evMv6amWeAy53/WH88ccY6R2iX1SI685lt3dA=";
  };
  unpackPhase = ''
    tar xf ${src}
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp fyom-server-linux-x86_64/fyom $out/bin/
  '';
}
