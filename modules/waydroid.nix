{ config, pkgs, ... }:

{
  boot.kernelModules = [ "binder_linux" ];
  virtualisation.waydroid.enable = true;
  environment.systemPackages = [
    pkgs.waydroid-helper
  ];
}