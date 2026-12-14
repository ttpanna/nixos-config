{ ... }:

{
  programs.nixvim.plugins = {
    web-devicons.enable = true;
    telescope.enable = true;
    neo-tree.enable = true;
    lualine.enable = true;
    which-key.enable = true;

    # Dashboard moderna in stile LazyVim
    dashboard.enable = false;

    snacks = {
      enable = true;

      settings = {
        dashboard = {
          enabled = true;

          sections = [
            { section = "header"; }
            { section = "keys"; }
            {
              section = "startup";
              enabled = false;
            }
          ];

          preset = {
            header = [

              ""

              " ███╗   ██╗██╗██╗  ██╗"

              " ████╗  ██║██║╚██╗██╔╝"

              " ██╔██╗ ██║██║ ╚███╔╝ "

              " ██║╚██╗██║██║ ██╔██╗ "

              " ██║ ╚████║██║██╔╝ ██╗"

              " ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝"

              ""

            ];
            keys = [
              {
                icon = " ";
                key = "f";
                desc = "Find File";
                action = "Telescope find_files";
              }
              {
                icon = " ";
                key = "n";
                desc = "New File";
                action = "ene | startinsert";
              }
              {
                icon = " ";
                key = "g";
                desc = "Find Text";
                action = "Telescope live_grep";
              }
              {
                icon = " ";
                key = "r";
                desc = "Recent Files";
                action = "Telescope oldfiles";
              }
              {
                icon = " ";
                key = "c";
                desc = "Config";
                action = "Telescope find_files cwd=/etc/nixos";
              }
              {
                icon = " ";
                key = "q";
                desc = "Quit";
                action = "qa";
              }
            ];
          };
        };
      };
    };
  };
}
