{ config, pkgs, ... }:

{
  services.xserver.enable = true;
  services.desktopManager.gnome.enable = true;
  services.displayManager.gdm.enable = true;

  environment.systemPackages = with pkgs; [
    pkgs.gnome-tweaks
    pkgs.gnome-themes-extra
    pkgs.gnomeExtensions.dash-to-panel
    pkgs.gnomeExtensions.paperwm
    pkgs.gnomeExtensions.blur-my-shell
    pkgs.gnomeExtensions.clipboard-indicator
    pkgs.gnomeExtensions.just-perfection
    pkgs.gnomeExtensions.user-themes

    pkgs.reversal-icon-theme
    
  ];
}