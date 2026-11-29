{
  config,
  lib,
  pkgs,
  ...
}:

let
  iface = config.my.system.network.privateInterface;

  llama-cpp =
    (pkgs.llama-cpp.override {
      cudaSupport = true;
    }).overrideAttrs (old: {
      cmakeFlags = (old.cmakeFlags or [ ]) ++ [
        "-DGGML_CUDA_NO_VMM=ON"
      ];
  });
in
{
  networking.firewall.interfaces.${iface}.allowedTCPPorts = [ 8080 ];

  services.llama-cpp = {
    enable = true;
    package = llama-cpp;


    settings = {
      host = "0.0.0.0";
      port = 8080;

      models-dir = "/var/lib/llama-models";

      fit = "on";
      fit-target = 12288;

      flash-attn = "on";
      ctx-size = 8192;
      batch-size = 512;
      ubatch-size = 128;
      cache-type-k = "q8_0";
      cache-type-v = "q8_0";
      models-max = 1;
      cache-ram = 0;
      parallel = 1;
      jinja = true;
      no-ui = true;
    };

#     extraFlags = [
#       "--flash-attn"
#       "on"
#
#       "--fit"
#       "on"
#
#       "--fit-target"
#       "12288"
#
#       "--ctx-size"
#       "8192"
#
#       "--batch-size"
#       "512"
#
#       "--ubatch-size"
#       "128"
#
#       "--cache-type-k"
#       "q8_0"
#
#       "--cache-type-v"
#       "q8_0"
#
#       "--models-max"
#       "1"
#
#       "--cache-ram"
#       "0"
#
#       "-np"
#       "1"
#
#       "--jinja"
#       "--no-ui"
#     ];
  };

  systemd.services.llama-cpp.serviceConfig = {
    SupplementaryGroups = [ "video" ];
    ProcSubset = lib.mkForce "all";

    MemoryHigh = "40G";
    MemoryMax = "44G";
    MemorySwapMax = "0G";

    OOMPolicy = "kill";

    Restart = "on-failure";
    RestartSec = lib.mkForce "30s"; # why the hell do i need to add mkforce here?
  };
}
