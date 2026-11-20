{ lib, pkgs, ... }:

{
  programs.silentSDDM = {
    enable = true;
    theme = "catppuccin-mocha";

    backgrounds.dark-waves = ./../../assets/sddm-dark-waves.jpg;

    settings = {
      "LoginScreen" = {
        background = "sddm-dark-waves.jpg";
        use-background-color = false;
      };

      "LockScreen" = {
        background = "sddm-dark-waves.jpg";
        use-background-color = false;
      };
    };
  };

  services.displayManager.sddm.wayland.enable = lib.mkForce true;
}

