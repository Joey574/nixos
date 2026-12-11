{ config, ... }:

let
  iface = config.my.system.network.privateInterface;
  port = 4533;
in
{
  networking.firewall.interfaces.${iface}.allowedTCPPorts = [ port ];

  services.navidrome = {
    enable = true;
    openFirewall = true;

    settings = {
      Address = "0.0.0.0";
      Port = port;
      MusicFolder = "/mnt/storage/navidrome-data";
    };
  };
}
