{ lib, inputs, diskFormat, ... }:

{
  sops = {
    system = [
      inputs.sops-nix.nixosModules.sops
      ../modules/sops
    ];
    home-manager = [
      inputs.sops-nix.homeManagerModules.sops
      ../modules/sops/home-manager.nix
    ];
  };
  disko = {
    system = [
      inputs.disko.nixosModules.disko
      ../modules/disko/${diskFormat}.nix
    ];
  };
  impermanence = {
    # This is handled specially in mkHost{}
    system = [
      inputs.impermanence.nixosModules.impermanence
    ];
  };
  stylix = {
    system = [
      inputs.stylix.nixosModules.stylix
    ];
    home-manager = [
      inputs.stylix.homeModules.stylix
      ../modules/stylix/home-manager.nix
    ];
  };
  ucodenix = {
    system = [
      inputs.ucodenix.nixosModules.default
      ../modules/ucodenix
    ];
  };
  librewolf = {
    home-manager = [
      ../apps/librewolf/home-manager.nix
    ];
  };
  vesktop = {
    home-manager = [
      ../apps/vesktop/home-manager.nix
    ];
  };
  printing = {
    system = [
      ../modules/common/printing.nix
    ];
  };
  networking-networkmanager = {
    system = [
      ../modules/common/networking/networkmanager.nix
    ];
  };
  pipewire = {
    system = [
      ../modules/common/pipewire.nix
    ];
  };
  grub = {
    system = [
      ../modules/common/bootloader/grub.nix
    ];
  };
  systemd-boot = {
    system = [
      ../modules/common/bootloader/systemd-boot.nix
    ];
  };
  steam = {
    system = [
      ../apps/steam
    ];
  };
  easyeffects = {
    default = [
      ../apps/easyeffects
    ];
    home-manager = [
      ../apps/easyeffects/home-manager.nix
    ];
  };
  obs = {
    home-manager = [
      ../apps/obs/home-manager.nix
    ];
  };
  plasma-6 = {
    system = [
      ../modules/common/window-system/plasma-6
    ];
    home-manager = [
      ../modules/common/window-system/plasma-6/home-manager.nix
    ];
  };
  hyprland = {
    system = [
      ../modules/common/window-system/hyprland
    ];
    home-manager = [
      ../modules/common/window-system/hyprland/home-manager.nix
    ];
  };
  kitty = {
    home-manager = [
      ../apps/kitty/home-manager.nix
    ];
  };
  sddm = {
    system = [
      ../modules/common/window-system/display-manager/sddm.nix
    ];
  };
  brightness = {
    home-manager = [
      ../modules/common/brightness.nix
    ];
  };
  xdg-desktop-portal = {
    system = [
      ../modules/common/xdg-desktop-portal.nix
    ];
  };
  mako = {
    home-manager = [
      ../apps/mako/home-manager.nix
    ];
  };
  hyprpolkitagent = {
    home-manager = [
      ../apps/hyprpolkitagent/home-manager.nix
    ];
  };
  hypridle = {
    home-manager = [
      ../apps/hypridle/home-manager.nix
    ];
  };
  regreet = {
    system = [
      ../modules/common/window-system/display-manager/regreet.nix
    ];
  };
  hyprlauncher = {
    home-manager = [
      ../apps/hyprlauncher/home-manager.nix
    ];
  };
  hyprlock = {
    system = [
      ../apps/hyprlock
    ];
    home-manager = [
      ../apps/hyprlock/home-manager.nix
    ];
  };
  copyq = {
    home-manager = [
      ../apps/copyq/home-manager.nix
    ];
  };
  waybar = {
    home-manager = [
      ../apps/waybar/home-manager.nix
    ];
  };
  dolphin = {
    system = [
      ../apps/dolphin
    ];
  };
  kde-connect = {
    system = [
      ../apps/kde-connect
    ];
    home-manager = [
      ../apps/kde-connect/home-manager.nix
    ];
  };
  vscodium = {
    home-manager = [
      ../apps/vscodium/home-manager.nix
    ];
  };
  plasma-manager = {
    home-manager = [
      inputs.plasma-manager.homeModules.plasma-manager
      ../modules/plasma-manager/home-manager.nix
    ];
  };
  feishin = {
    home-manager = [
      ../apps/feishin/home-manager.nix
    ];
  };
  vicinae = {
    home-manager = [
      ../apps/vicinae/home-manager.nix
    ];
  };
  prism-launcher = {
    home-manager = [
      ../apps/prism-launcher/home-manager.nix
    ];
  };
  libreoffice-qt = {
    home-manager = [
      ../apps/libreoffice-qt/home-manager.nix
    ];
  };
  kdenlive = {
    home-manager = [
      ../apps/kdenlive/home-manager.nix
    ];
  };
  filelight = {
    home-manager = [
      ../apps/filelight/home-manager.nix
    ];
  };
  merkuro = {
    home-manager = [
      ../apps/merkuro/home-manager.nix
    ];
  };
  thunderbird = {
    home-manager = [
      ../apps/thunderbird/home-manager.nix
    ];
  };
  wgcf = {
    home-manager = [
      ../apps/wgcf/home-manager.nix
    ];
  };
  warp-cli = {
    home-manager = [
      ../apps/warp-cli/home-manager.nix
    ];
  };
  bluetooth = {
    system = [
      ../modules/common/bluetooth.nix
    ];
  };
  unofficial-homestuck-collection = {
    home-manager = [
      ../apps/unofficial-homestuck-collection/home-manager.nix
    ];
  };
  ryubing = {
    home-manager = [
      ../apps/ryubing/home-manager.nix
    ];
  };
  compression-formats = {
    home-manager = [
      ../modules/common/compression-formats.nix
    ];
  };
  dolphin-emu = {
    home-manager = [
      ../apps/dolphin-emu/home-manager.nix
    ];
  };
  azahar = {
    home-manager = [
      ../apps/azahar/home-manager.nix
    ];
  };
  vlc = {
    home-manager = [
      ../apps/vlc/home-manager.nix
    ];
  };
  thcrap-steam-proton-wrapper = {
    system = [
      ../apps/thcrap-steam-proton-wrapper
    ];
  };
  kget = {
    home-manager = [
      ../apps/kget/home-manager.nix
    ];
  };
  mullvad-vpn = {
    system = [
      ../apps/mullvad-vpn
    ];
    # home-manager = [
    #   ../apps/mullvad-vpn/home-manager.nix
    # ];
  };
  ktorrent = {
    home-manager = [
      ../apps/ktorrent/home-manager.nix
    ];
  };
  deltachat-desktop = {
    home-manager = [
      ../apps/deltachat-desktop/home-manager.nix
    ];
  };
  open-dyslexic = {
    system = [
      ../modules/common/fonts/open-dyslexic.nix
    ];
  };
  docker = {
    system = [
      ../modules/docker
    ];
  };
  podman = {
    system = [
      ../modules/podman
    ];
  };
  arion = {
    system = [
      inputs.arion.nixosModules.arion
      ../modules/arion
    ];
  };
  qgis = {
    home-manager = [
      ../apps/qgis/home-manager.nix
    ];
  };
  feh = {
    home-manager = [
      ../apps/feh/home-manager.nix
    ];
  };
  gallery-dl = {
    home-manager = [
      ../apps/gallery-dl/home-manager.nix
    ];
  };
  skanlite = {
    home-manager = [
      ../apps/skanlite/home-manager.nix
    ];
  };
  tree = {
    home-manager = [
      ../apps/tree/home-manager.nix
    ];
  };
  hypno-font = {
    system = [
      ../modules/common/fonts/hypno-font.nix
    ];
  };
  motrix = {
    home-manager = [
      ../apps/motrix/home-manager.nix
    ];
  };
  anki = {
    home-manager = [
      ../apps/anki/home-manager.nix
    ];
  };
  sober = {
    system = [
      ../modules/declarative-flatpak # For Flatpak applications, also just import Declarative Flatpak stuff
    ];
    home-manager = [
      inputs.flatpaks.homeModules.default
      ../modules/declarative-flatpak/home-manager.nix # There must be a more elegant way to do this!
      ../apps/sober/home-manager.nix
    ];
  };
  orion-beta = {
    system = [
      ../modules/declarative-flatpak
    ];
    home-manager = [
      inputs.flatpaks.homeModules.default
      ../modules/declarative-flatpak/home-manager.nix
      ../apps/orion-beta/home-manager.nix
    ];
  };
  plasma-login-manager = {
    system = [
      ../modules/common/window-system/display-manager/plasma-login-manager.nix
    ];
  };
  dolphin-mpn = {
    system = [
      ../modules/declarative-flatpak
    ];
    home-manager = [
      inputs.flatpaks.homeModules.default
      ../modules/declarative-flatpak/home-manager.nix
      ../apps/dolphin-mpn/home-manager.nix
    ];
  };
  lynx = {
    home-manager = [
      ../apps/lynx/home-manager.nix
    ];
  };
  filezilla = {
    home-manager = [
      ../apps/filezilla/home-manager.nix
    ];
  };
  cc3dsfs = {
    system = [
      ../apps/cc3dsfs
    ];
    home-manager = [
      ../apps/cc3dsfs/home-manager.nix
    ];
  };
  jdk21 = {
    home-manager = [
      ../apps/jdk21/home-manager.nix
    ];
  };
  ungoogled-chromium = {
    home-manager = [
      ../apps/ungoogled-chromium/home-manager.nix
    ];
  };
  audiocd-kio = {
    home-manager = [
      ../apps/audiocd-kio/home-manager.nix
    ];
  };
  sonobus = {
    home-manager = [
      ../apps/sonobus/home-manager.nix
    ];
  };
  localsend = {
    system = [
      ../apps/localsend
    ];
  };
  automatic-timezoned = {
    system = [
      ../modules/common/automatic-timezoned.nix
    ];
  };
  winboat = {
    system = [
      ../apps/winboat
    ];
  };
  nodejs-open-ports = {
    system = [
      ../modules/common/nodejs-open-ports.nix
    ];
  };
  fluxer = {
    home-manager = [
      ../apps/fluxer/home-manager.nix
    ];
  };
  kde-oxygen = {
    home-manager = [
      ../modules/common/window-system/plasma-6/themes/oxygen.nix
    ];
  };
  kde-partition-manager = {
    system = [
      ../apps/kde-partition-manager
    ];
  };
  kontrast = {
    home-manager = [
      ../apps/kontrast/home-manager.nix
    ];
  };
  subtitle-composer = {
    home-manager = [
      ../apps/subtitle-composer/home-manager.nix
    ];
  };
  audex = {
    home-manager = [
      ../apps/audex/home-manager.nix
    ];
  };
  kweather = {
    home-manager = [
      ../apps/kweather/home-manager.nix
    ];
  };
  kleopatra = {
    home-manager = [
      ../apps/kleopatra/home-manager.nix
    ];
  };
  iso-image-writer = {
    home-manager = [
      ../apps/iso-image-writer/home-manager.nix
    ];
  };
  kolourpaint = {
    home-manager = [
      ../apps/kolourpaint/home-manager.nix
    ];
  };
  piper-tts = {
    home-manager = [
      ../apps/piper-tts/home-manager.nix
    ];
  };
  kmouth = {
    home-manager = [
      ../apps/kmouth/home-manager.nix
    ];
  };
  pipewire-virtual-mic = {
    system = [
      ../modules/common/pipewire-virtual-mic.nix
    ];
  };
  qpwgraph = {
    home-manager = [
      ../apps/qpwgraph/home-manager.nix
    ];
  };
  electrum = {
    home-manager = [
      ../apps/electrum/home-manager.nix
    ];
  };
  sherpa-onnx = {
    home-manager = [
      ../apps/sherpa-onnx/home-manager.nix
    ];
  };
  mcpelauncher = {
    home-manager = [
      ../apps/mcpelauncher/home-manager.nix
    ];
  };
  eigenwallet = {
    home-manager = [
      ../apps/eigenwallet/home-manager.nix
    ];
  };
  tor-browser = {
    home-manager = [
      ../apps/tor-browser/home-manager.nix
    ];
  };
  bisq2 = {
    home-manager = [
      ../apps/bisq2/home-manager.nix
    ];
  };
  java = {
    system = [
      ../modules/common/java.nix
    ];
  };
  universal-pokemon-randomizer-fvx = {
    home-manager = [
      ../apps/universal-pokemon-randomizer-fvx/home-manager.nix
    ];
  };
  headsetcontrol = {
    home-manager = [
      ../modules/common/headsetcontrol.nix
    ];
  };
  openlinkhub = {
    system = [
      ../apps/openlinkhub
    ];
    home-manager = [
      ../apps/openlinkhub/home-manager.nix
    ];
  };
  r2modman = {
    home-manager = [
      ../apps/r2modman/home-manager.nix
    ];
  };
  itch = {
    home-manager = [
      ../apps/itch/home-manager.nix
    ];
  };
  omnircm = {
    system = [
      ../apps/omnircm
    ];
    home-manager = [
      ../apps/omnircm/home-manager.nix
    ];
  };
}