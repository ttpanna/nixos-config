{ inputs, ... }:

{
  imports = [
    inputs.hermes-agent.homeManagerModules.default
    ./packages.nix
    ./appearance.nix
    ./shell/fish.nix
    ./programs/imports.nix
    ./desktop/imports.nix
  ];
}
