{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.my.system;
in
{
  imports = [
    ./packages
    ./workspaces
    ./cache.nix
    ./exporters.nix
    ./netbird.nix
    ./network.nix
    ./options.nix
    ./shell.nix
    ./ssh.nix
    ./tuning.nix
    ./users.nix
  ];

  config = {
    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) cfg.unfreePackages;

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;
    boot.loader.systemd-boot.configurationLimit = 5;

    time.timeZone = "America/Los_Angeles";

    nix.settings = {
      keep-outputs = true;
      keep-derivations = true;
      auto-optimise-store = true;
    };

    zramSwap = {
      enable = true;
      algorithm = "zstd";
      memoryPercent = 50;
    };

    services.journald.settings.Journal = {
      Storage = "persistent";
      SystemMaxUse = "500M";
    };

    systemd.services.channel-update = {
      path = with pkgs; [ nix ];
      serviceConfig.Type = "oneshot";
      script = ''nix-channel --update'';
    };

    systemd.timers.channel-update = {
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnCalendar = "04:00";
        Persistent = true;
      };
    };
  };
}
