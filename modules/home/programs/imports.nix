{ inputs, ... }:

{
  imports = [
    ./nixvim
    ./kitty.nix
    ./vscodium.nix
    ./rofi.nix
  ];
}
