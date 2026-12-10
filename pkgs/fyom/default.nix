{
  stdenvNoCC,
  fetchurl,
  ...
}:
stdenvNoCC.mkDerivation rec {
  pname = "fyom";
  version = "v26.12.10-alpha-4";
  src = fetchurl {
    url = "https://github.com/fyom-org/fyom/releases/download/v26.12.10-alpha-4/fyom-26.12.10-alpha-4-linux-amd64.tar.gz";
    sha256 = "sha256-mo9RMOsuyO23Z7gqID/OBMg3u580Lv68nTX4iVlSKoo=";
  };
  unpackPhase = ''
    tar xf ${src}
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp fyom-linux-x86_64/fyom $out/bin/
  '';
}
