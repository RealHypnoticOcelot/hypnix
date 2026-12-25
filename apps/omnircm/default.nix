{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
  omnircmPkg = inputs.omnircm.packages.${system}.default;
in
{
  config.services.udev.packages = [omnircmPkg];
}