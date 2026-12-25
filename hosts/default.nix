{
  lib,
  inputs,
  userName,
  hostName,
  systemDisk,
  diskFormat,
  ...
}:

let
  mkHost = (import ./mkhost.nix {
    inherit lib inputs userName hostName systemDisk diskFormat;
  }); # mkHost is the function that generates the system using the profiles and modules we specify
in
{
  # Special flake for setting up a brand-new system! Maybe there's a better way to do this, but I don't know it.
  # The issue is that if you try and install from this flake using something like a USB, you'll run out of space.
  # With this, the only thing it does is partition the disk, and then once you can boot into your system, you can set up the rest.
  disko-partition-grub = lib.nixosSystem {
    specialArgs = { inherit hostName systemDisk; };
    modules = [
      inputs.disko.nixosModules.disko
      ../modules/common/bootloader/grub.nix
      ../modules/disko/${diskFormat}.nix
      ../etc/nixos/hardware-configuration.nix
    ];
  };
  disko-partition-systemd-boot = lib.nixosSystem {
    specialArgs = { inherit hostName systemDisk; };
    modules = [
      inputs.disko.nixosModules.disko
      ../modules/common/bootloader/systemd-boot.nix
      ../modules/disko/${diskFormat}.nix
      ../etc/nixos/hardware-configuration.nix
    ];
  };
  # Normal hosts(follow this)
  p14s-gen6-amd = mkHost {
    stateVersion = "26.05";
    hostPreset = "p14s-gen6-amd"; # Determines which hosts/{host} folder you import from
    profiles = [ # Presets for different applications, see moduleprofiles.nix to see what available profiles and what they import
      # These are imported in order! Home Manager also gets imported before system, if both are applicable
      "systemd-boot"
      "disko"
      "sops"
      "plasma-6"
      "plasma-login-manager"
      "plasma-manager"
      "networking-networkmanager"
      "bluetooth"
      "printing"
      "pipewire"
      "brightness"
      "ucodenix"
      "librewolf"
      "vesktop"
      "obs"
      "steam"
      "vscodium"
      "kde-connect"
      "prism-launcher"
      "feishin"
      "libreoffice-qt"
      "kdenlive"
      "merkuro"
      "filelight"
      "unofficial-homestuck-collection"
      "ryubing"
      "compression-formats"
      "dolphin-emu"
      "azahar"
      "vlc"
      "thcrap-steam-proton-wrapper"
      "mullvad-vpn"
      "ktorrent"
      "open-dyslexic"
      "feh"
      "gallery-dl"
      "skanlite"
      "tree"
      "thunderbird"
      "hypno-font"
      "anki"
      "sober"
      # "orion-beta"
      "dolphin-mpn"
      "lynx"
      "filezilla"
      "cc3dsfs"
      "audiocd-kio"
      "nodejs-open-ports"
      "fluxer"
      "kde-partition-manager"
      "kontrast"
      "audex"
      "subtitle-composer"
      "kweather"
      "kleopatra"
      "iso-image-writer"
      "kolourpaint"
      "kmouth"
      "pipewire-virtual-mic"
      "ungoogled-chromium"
      "mcpelauncher"
      "electrum"
      "eigenwallet"
      "tor-browser"
      "bisq2"
      "kget"
      "java"
      "universal-pokemon-randomizer-fvx"
      "openlinkhub"
      "r2modman"
      "itch"
      "omnircm"
    ];
    extraModules = []; # Basically just anything you'd need to import that's not a preset
    extraHomeManagerModules = []; # The same, but for Home Manager
    extraPersist = []; # Extra directories to persist with Impermanence
    extraHomeManagerPersist = []; # To be honest, I don't know that this is necessary, but it doesn't hurt to have
  };
  nuc-13-anh-i7 = mkHost { 
    stateVersion = "25.11";
    hostPreset = "nuc-13-anh-i7";
    profiles = [
      "systemd-boot"
      "disko"
      "sops"
      "networking-networkmanager"
      "podman"
      "arion"
    ];
  };
}