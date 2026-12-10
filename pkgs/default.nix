_: {
  perSystem =
    { pkgs, ... }:
    {
      packages = {
        fyom = pkgs.callPackage ./fyom { };
        river = pkgs.callPackage ./river { };
        xl = pkgs.callPackage ./xl { };
      };
    };
}
