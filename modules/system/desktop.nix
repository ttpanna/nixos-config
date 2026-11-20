{ pkgs, ... }:

{
  services.xserver.enable = true;
  services.xserver.xkb.layout = "it";

  services.desktopManager.plasma6.enable = true;
  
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


  services.printing.enable = true;
  services.libinput.enable = true;

  programs.dconf.enable = true;
  programs.xfconf.enable = true;

  services.gvfs.enable = true;
  services.tumbler.enable = true;
  services.upower.enable = true;

  programs.firefox.enable = true;
  programs.fish.enable = true;

  services.openssh.enable = true;
}

