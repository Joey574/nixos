{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../modules/system
    #./backup.nix
  ];

  my.system = {
    network = {
      hostname = "framework";
      enableSSH = true;
      privateInterface = "wt0";

      randomizeMac = true;
      hideHostname = true;
    };

    cache = {
      enable = true;
      serve = false;
    };

    kernel = "linux_zen";
    tuning = {
      enable = true;
      arch = "znver4";
      tune = "znver4";
    };

    netbird = {
      enable = true;
      interactive = true;
    };

    user = "joey";
    workspace = "plasma";
    plasma.wp-engine.enable = true;

    packageSets = [
      "dev"
      "kde"
      "util"
      "work"
    ];
  };

  system.stateVersion = "26.11";
}
