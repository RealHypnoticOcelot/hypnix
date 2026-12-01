{ pkgs, ... }:

{
  home.packages = with pkgs; [
    fluxer-bin
  ];
}