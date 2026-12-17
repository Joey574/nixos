{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.my.system;

  # https://github.com/CaptSilver/wallpaper-engine-kde-plugin
  wallpaperEngine = pkgs.kdePackages.wallpaper-engine-plugin.overrideAttrs(old: {
    pname = "wallpaper-engine-kde-plugin-captsilver";
    version = "1.5.4-unstable-12-17-2026";

    src = pkgs.fetchFromGitHub {
      owner = "CaptSilver";
      repo = "wallpaper-engine-kde-plugin";
      rev = "4a7d91bf25a61c88e322460808f3d37db35f3078";
      hash = "sha256-2Yr8Rzm3Ul00GZ7txhZ4E4Odj3VDiZCbM4IWOpPqz/Y=";
      fetchSubmodules = true;
    };

    patches = [];
    postInstall = "";

    nativeBuildInputs = (old.nativeBuildInputs or []) ++ (with pkgs; [
      shaderc
      glslang
    ]);

    buildInputs = (old.buildInputs or []) ++ (with pkgs.kdePackages; [
      qtdeclarative
      qtwebchannel
      qtwebengine
      kconfig
      kcoreaddons
      kcrash
      kglobalaccel
      ki18n
      knotifications
      kxmlgui
      plasma5support
    ]) ++ (with pkgs; [
      vulkan-headers
      vulkan-loader
      libGL
      libpulseaudio
      fontconfig
      freetype
      libass
    ]);
  });
in
{
  config = lib.mkMerge [
    (lib.mkIf (cfg.workspace == "plasma") {
      users.users.${cfg.user}.extraGroups = [
        "networkmanager"
        "wireshark"
        "docker"
      ];

      services.xserver.enable = true;
      services.displayManager.sddm.enable = true;
      services.desktopManager.plasma6.enable = true;

      services.printing.enable = true;
      services.udisks2.enable = true;

      virtualisation.docker = {
        enable = true;
        rootless = {
          enable = true;
          setSocketVariable = true;
        };
      };

      programs.ssh = {
        startAgent = true;
        askPassword = "${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass";
      };
      environment.variables.SSH_ASKPASS_REQUIRE = "prefer";

      programs.partition-manager.enable = true;
      programs.nix-ld.enable = true;
      programs.wireshark = {
        enable = true;
        package = pkgs.wireshark;
      };

      programs.firefox = {
        enable = true;

        policies = {
          DisableTelemetry = true;

          EnableTrackingProtection = {
            Value = true;
            Locked = true;
            Cryptomining = true;
            Fingerprinting = true;
            EmailTracking = true;
          };
        };
      };
    })

    (lib.mkIf ((cfg.workspace == "plasma") && cfg.plasma.wp-engine.enable) {
      environment.systemPackages = ([
        wallpaperEngine
      ]) ++ (with pkgs.kdePackages; [
        qtwebengine
        qtwebchannel
        qtwebengine
      ]);
    })
  ];
}
