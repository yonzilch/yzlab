{
  stdenvNoCC,
  fetchurl,
  ...
}:
stdenvNoCC.mkDerivation rec {
  pname = "fyom";
  version = "v26.12.26";
  src = fetchurl {
    url = "https://github.com/fyom-org/fyom/releases/download/v26.12.26/fyom-server-26.12.26-linux-amd64.tar.gz";
    sha256 = "sha256-HtG56bCI8JTvmYptXr/vyzXoLCK1LvvaqT/XMg27gvY=";
  };
  unpackPhase = ''
    tar xf ${src}
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp fyom-server-linux-x86_64/fyom $out/bin/
  '';
}
