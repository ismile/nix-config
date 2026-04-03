{ config, pkgs, ... }:

{
   environment.systemPackages = with pkgs; [
    pkgs.bun
    pkgs.watchman
  ];
}