{ ... }:

{
  programs.nixvim.plugins = {
    treesitter.enable = true;
    toggleterm = {
      enable = true;
      settings.direction = "float";
    };
  };
}
