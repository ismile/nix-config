{ config, pkgs, ... }:

{
  imports = [
    ../hardware-configuration.nix
    ../configuration.nix
    ../modules/common.nix
    ../modules/gnome.nix
    ../modules/games.nix
  ];

  networking.hostName = "nixos";

  system.stateVersion = "25.11";
}