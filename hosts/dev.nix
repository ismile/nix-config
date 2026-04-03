{ config, pkgs, pkgs-unstable, ... }:

{
  imports = [
    ../hardware-configuration.nix
    ../configuration.nix
    ../modules/common.nix
    ../modules/gnome.nix
    ../modules/games.nix
    ../modules/dev-common.nix
    ../modules/dev-web.nix
    ../modules/dev-android.nix
  ];

  networking.hostName = "nixos";

  system.stateVersion = "25.11";
}