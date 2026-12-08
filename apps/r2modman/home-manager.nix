{ pkgs, ... }:
let
  nixpkgs-597692-drv = pkgs.applyPatches {
    src = pkgs.path;
    patches = [
      (pkgs.fetchpatch2 {
        url = "https://github.com/NixOS/nixpkgs/commit/e6f1b7b658e612f838932312ba3c3eea87b42249.diff?full_index=1";
        hash = "sha256-RFRj7FvqX8QJ4y9E6I5dMAYPooADBLWc7idht9nMBvQ=";
      })
    ];
  };
  nixpkgs-597692 = import nixpkgs-597692-drv { inherit (pkgs.stdenv) system; };
in
{
  home.packages = with nixpkgs-597692; [
    r2modman
  ];
}