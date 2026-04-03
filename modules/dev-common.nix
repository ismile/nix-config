{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    # Core
    pkgs.git
    pkgs.curl
    pkgs.wget
    pkgs.unzip
    pkgs.zip
    pkgs.jq

    # Native build deps
    pkgs.gcc
    pkgs.gnumake
    pkgs.pkg-config
    pkgs.python3

    # Containers
    pkgs.podman
    pkgs.podman-compose

    # Nice terminal tools (optional but recommended)
    pkgs.fd
    pkgs.ripgrep
    pkgs.eza
    pkgs.bat
    pkgs.fzf
  ];

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };
}