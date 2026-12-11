{ config, ... }:

let
  iface = config.my.system.network.privateInterface;
  port = 2283;
in
{
  networking.firewall.interfaces.${iface}.allowedTCPPorts = [ port ];

  users.users.immich.extraGroups = [
    "video"
    "render"
  ];

  # This is temporary until https://github.com/NixOS/nixpkgs/issues/599382 is resolved
  nixpkgs.overlays = [
    (final: prev: {
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (finalPython: prevPython: {
          pillow-jxl-plugin = prevPython.pillow-jxl-plugin.overridePythonAttrs {
            doCheck = false;
          };
        })
      ];
    })
  ];


  services.immich = {
    enable = true;
    host = "0.0.0.0";
    port = port;

    mediaLocation = "/var/lib/immich";

    accelerationDevices = null;
  };
}
