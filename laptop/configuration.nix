{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../modules/system
    ./backup.nix
  ];

  my.system = {
    user = "admin";

    network = {
      hostname = "laptop";
      enableSSH = true;
      privateInterface = "wt0";
    };

    cache = {
      enable = true;
      serve = true;
    };

    tuning = {
      enable = true;
      arch = "znver3";
      tune = "znver3";
    };

    netbird.enable = true;
    exporters.enable = true;

    packageSets = [ "util" ];
  };

  system.stateVersion = "26.05";
}
