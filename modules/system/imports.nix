{ ... }:

{
  imports = [
    ./base.nix
    ./services.nix
    ./virtualisation.nix
    ../desktop/imports.nix
  ];
}
