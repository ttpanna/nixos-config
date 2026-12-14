{ ... }:

{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };

    opts = {
      number = true;
      relativenumber = true;
      mouse = "a";

      tabstop = 2;
      shiftwidth = 2;
      softtabstop = 2;
      expandtab = true;
      smartindent = true;

      wrap = false;
      cursorline = true;
      signcolumn = "yes";

      termguicolors = true;
      updatetime = 250;
      timeoutlen = 300;

      clipboard = "unnamedplus";
    };

    colorscheme = "catppuccin";

    colorschemes.catppuccin = {
      enable = true;
      settings.flavour = "mocha";
    };
  };
}

