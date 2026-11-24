{ pkgs, ... }:

{
  services.xserver.enable = true;
  services.xserver.xkb.layout = "it";

  services.desktopManager.plasma6.enable = true;

  imports = [
    ./windows-modern.nix
  ];

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    aurorae
    plasma-browser-integration
    konsole
    ark
    elisa
    gwenview
    okular
    kate
    ktexteditor
    khelpcenter
    baloo-widgets
    dolphin-plugins
    spectacle
    ffmpegthumbs
    krdp
    plasma-keyboard
    qtvirtualkeyboard
    union
  ];
}
