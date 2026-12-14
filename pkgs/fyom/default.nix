{
  stdenvNoCC,
  fetchurl,
  ...
}:
stdenvNoCC.mkDerivation rec {
  pname = "fyom";
  version = "v26.12.14-alpha-8";
  src = fetchurl {
    url = "https://github.com/fyom-org/fyom/releases/download/v26.12.14-alpha-8/fyom-server-26.12.14-alpha-8-linux-amd64.tar.gz";
    sha256 = "sha256-JQwQhp6V1qhlrz/BPmJ+cP83SEO2bEDm+y8aNjKRFKw=";
  };
  unpackPhase = ''
    tar xf ${src}
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp fyom-server-linux-x86_64/fyom $out/bin/
  '';
}
