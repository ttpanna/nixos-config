{ lib, ... }:

{
  programs.silentSDDM = {
    enable = true;
    theme = "catppuccin-mocha";
  };

  services.displayManager.sddm.wayland.enable = lib.mkForce true;
}
