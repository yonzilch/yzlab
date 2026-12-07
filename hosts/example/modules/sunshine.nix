{ lib, ... }: {
  services.sunshine = {
    enable = true;
  };
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "lsfg-vk"
    ];
}
