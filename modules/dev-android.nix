{ config, pkgs, pkgs-unstable, lib, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.android-studio
    pkgs.jdk17
    pkgs.android-tools
    pkgs.nodejs_22
    pkgs.watchman
  ];

  programs.adb.enable = true;

  # Ganti ke kvm-amd kalau CPU AMD
  boot.kernelModules = [ "kvm-intel" ];

  users.users.sunny.extraGroups = lib.mkAfter [
    "kvm"
    "adbusers"
  ];

  environment.sessionVariables = {
    ANDROID_HOME = "$HOME/Android/Sdk";
    ANDROID_SDK_ROOT = "$HOME/Android/Sdk";
  };
}