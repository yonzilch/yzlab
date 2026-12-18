{
  stdenvNoCC,
  fetchurl,
  ...
}:
stdenvNoCC.mkDerivation rec {
  pname = "fyom";
  version = "v26.12.18-alpha-11";
  src = fetchurl {
    url = "https://github.com/fyom-org/fyom/releases/download/v26.12.18-alpha-11/fyom-server-26.12.18-alpha-11-linux-amd64.tar.gz";
    sha256 = "sha256-KFnOwXjX8AeWJEkEArUb3wjJmMVNScqkF49Dahaq9aI=";
  };
  unpackPhase = ''
    tar xf ${src}
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp fyom-server-linux-x86_64/fyom $out/bin/
  '';
}
