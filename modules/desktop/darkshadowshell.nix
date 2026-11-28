{ inputs, ... }:

{
  imports = [
    inputs.darkshadowshell.nixosModules.default
  ];

  programs.shadows-shell = {
    enable = true;
    user = "giovaku";
    niri = false;
    inputGroup = false;
    sddm = false;
    extras = false;
  };
}
