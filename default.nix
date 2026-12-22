{
  pkgs ? import <nixpkgs> { },
}:

{
  lib = import ./lib { inherit pkgs; };
  nixosModules = import ./nixos-modules;
  overlays = import ./overlays;

  rofi-pass-wayland = pkgs.callPackage ./pkgs/rofi-pass { backend = "wayland"; };
  rofi-pass-x11 = pkgs.callPackage ./pkgs/rofi-pass { backend = "x11"; };
}
