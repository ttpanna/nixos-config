{ lib, pkgs, ... }:

{
  programs.silentSDDM = {
    enable = true;
    theme = "catppuccin-mocha";
  };

  services.displayManager.sddm = {
    wayland.enable = lib.mkForce true;

    # Evita il caricamento delle dipendenze
    # tramite extraPackages di SDDM.
    extraPackages = lib.mkForce [];
  };

  # Dipendenze Qt disponibili globalmente.
  environment.systemPackages = with pkgs.kdePackages; [
    qtmultimedia
    qtsvg
    qtvirtualkeyboard
    qtimageformats
  ];
}
