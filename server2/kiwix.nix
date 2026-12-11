{ config, lib, pkgs, ... }:

let
  iface = config.my.system.network.privateInterface;
  port = 27458;
in
{
  networking.firewall.interfaces.${iface}.allowedTCPPorts = [ port ];

  # dedicated kiwix user and group
  users.users.kiwix = {
    isSystemUser = true;
    group = "kiwix";
  };
  users.groups.kiwix = { };

  systemd.tmpfiles.rules = [ "d /var/lib/kiwix 0755 kiwix kiwix -" ];

  # systemd service for kiwix server
  systemd.services.kiwix = {
    description = "kiwix zim server";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      ExecStart = "${pkgs.kiwix-tools}/bin/kiwix-serve --skipInvalid --monitorLibrary -p ${lib.toString port} --library /var/lib/kiwix/library.xml";
      Restart = "always";
      User = "kiwix";
      Group = "kiwix";
    };
  };
}
