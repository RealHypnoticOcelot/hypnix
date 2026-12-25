{ pkgs, ... }:
let
  nixpkgs-600656-drv = pkgs.applyPatches {
    src = pkgs.path;
    patches = [
      (pkgs.fetchpatch2 {
        url = "https://github.com/NixOS/nixpkgs/commit/889a0bb1b5cc2c0dbb09632068f4f95331e7be76.diff?full_index=1";
        hash = "sha256-d+HR7mLRwqwmo9wVD0CWaDhzQCFiE3jstvvR7ppSVFU=";
      })
    ];
  };
  nixpkgs-600656 = import nixpkgs-600656-drv { inherit (pkgs.stdenv) system; };
in
{
  home.packages = with nixpkgs-600656; [
    eigenwallet
  ];
}