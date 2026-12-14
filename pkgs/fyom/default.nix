{
  stdenvNoCC,
  fetchurl,
  ...
}:
stdenvNoCC.mkDerivation rec {
  pname = "fyom";
  version = "v26.12.13-alpha-7";
  src = fetchurl {
    url = "https://github.com/fyom-org/fyom/releases/download/v26.12.13-alpha-7/fyom-server-26.12.13-alpha-7-linux-amd64.tar.gz";
    sha256 = "sha256-i54tNhZhClZycw2Cew5k3gdpHObx6WVoE1tK3LPQqYo=";
  };
  unpackPhase = ''
    tar xf ${src}
  '';
  installPhase = ''
    mkdir -p $out/bin
    cp fyom-server-linux-x86_64/fyom $out/bin/
  '';
}
