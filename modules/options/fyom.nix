{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.fyom;
  inherit (lib)
    types
    mkIf
    mkOption
    mkEnableOption
    ;
in
{
  options.services.fyom = {
    enable = mkEnableOption "fyom";

    dataDir = mkOption {
      type = types.path;
      default = "/var/lib/fyom";
      description = "Directory used to store openlist files.";
    };

    openFirewall = mkOption {
      type = types.bool;
      default = false;
      description = "Whether to open the default port in the firewall";
    };

    user = mkOption {
      type = types.str;
      default = "fyom";
      description = "The user fyom should run as.";
    };

    group = mkOption {
      type = types.str;
      default = "fyom";
      description = "The group fyom should run as.";
    };
  };

  config = mkIf cfg.enable {
    nixpkgs.overlays = [
      (_final: prev: {
        fyom = prev.callPackage ../../pkgs/fyom/default.nix { };
      })
    ];

    systemd.services.fyom = {
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
      description = "fyom";
      serviceConfig = {
        Type = "simple";
        User = cfg.user;
        Group = cfg.group;
        ExecStart = "${pkgs.fyom}/bin/fyom -db-path ${cfg.dataDir}/fyom.db";
        ExecStop = "on-failure";
        StateDirectory = "fyom";
        SyslogIdentifier = "fyom";
        RuntimeDirectory = "fyom";
      };
    };

    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [
      27402
    ];

    users.groups = mkIf (cfg.group == "fyom") { fyom = { }; };
    users.users = mkIf (cfg.user == "fyom") {
      fyom = {
        name = "fyom";
        group = cfg.group;
        isSystemUser = true;
      };
    };

    environment.systemPackages = [ pkgs.fyom ];
  };
}
