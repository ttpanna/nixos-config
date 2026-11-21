{ ... }:

{
  imports = [
    ./packages.nix
    ./appearance.nix
    ./shell/fish.nix
    ./programs/imports.nix
    ./desktop/imports.nix
  ];
}
