{
  stdenvNoCC,
  fetchurl,
  ...
}:
stdenvNoCC.mkDerivation rec {
  pname = "fyom";
  version = "v26.12.24";
  src = fetchurl {
    url = "https://github.com/fyom-org/fyom/releases/download/v26.12.24/fyom-server-26.12.24-linux-amd64.tar.gz";
    sha256 = "sha256-rkRhv9ouY5ZcjIN1+kaCR5WhNx+ix0yFlKv5mnjJ0/g=";
  };
  unpackPhase = ''
    tar xf ${src}
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp fyom-server-linux-x86_64/fyom $out/bin/
  '';
}
