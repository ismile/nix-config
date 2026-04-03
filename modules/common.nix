{ config, pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 7d";
  };

  environment.systemPackages = with pkgs; [
    pkgs.flatpak
    pkgs.git
    pkgs.vscode
    pkgs.gnome-software
    pkgs.appimage-run
  ];

  services.flatpak.enable = true;
  services.printing.enable = true;
  services.printing.drivers = with pkgs; [
    pkgs.epson-escpr
  ];

  programs.appimage.enable = true;
  programs.firefox.enable = true;
}