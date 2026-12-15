# nixos
My custom homelab setup

### Daily Notes
Check below links for updates
* https://www.nvidia.com/en-us/geforce/drivers desktop/graphics.nix
* https://github.com/CaptSilver/wallpaper-engine-kde-plugin modules/system/workspaces/plasma.nix
* https://github.com/anduril/jetpack-nixos orin/configuration.nix

### TODO
#### Issues
* Watch https://github.com/NixOS/nixpkgs/issues/599382 and remove overlay in server4/immich.nix once resolved

#### Features
* Detect changes in build overnight with dry-build, use that as a gate for automatic overnight deployments, large builds should log as such and wait for manual deployment
