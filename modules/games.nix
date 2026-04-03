{ config, pkgs, ... }:

{
  hardware.opengl.enable = true;
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
}