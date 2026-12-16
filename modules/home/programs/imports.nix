{ inputs, ... }:

{
  imports = [
    ./hermes.nix
    ./nixvim
    ./kitty.nix
    ./vscodium.nix
    ./rofi.nix
  ];
}
