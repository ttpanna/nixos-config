{ lib, pkgs, ... }:

{
  programs.silentSDDM = {
    enable = true;
    theme = "catppuccin-mocha";
  };

  services.displayManager.sddm.wayland.enable = lib.mkForce true;

  environment.systemPackages = [
    pkgs.kdePackages.qtmultimedia
  ];
}
