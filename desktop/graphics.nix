{
  config,
  lib,
  ...
}:

{
  imports = [ ../modules/system ];

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  my.system.unfreePackages = [
    "nvidia-x11"
    "nvidia-settings"
  ];

  # keep an eye on this for updates
  # https://www.nvidia.com/en-us/geforce/drivers
  # make sure stale hashes don't cause problems when
  # updating by modifying each hash so it doesn't match
  hardware.nvidia = {
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
      version = "620.85.02";
      sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ=";
      openSha256 = "sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo=";
      settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
      persistencedSha256 = lib.fakeHash; # i have no idea why this works
    };
  };
}
