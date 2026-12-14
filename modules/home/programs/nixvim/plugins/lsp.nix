{ ... }:

{
  programs.nixvim.lsp = {
    enable = true;

    servers = {
      pyright.enable = true;

      lua_ls = {
        enable = true;
        settings.Lua.diagnostics.globals = [ "vim" ];
      };

      nixd.enable = true;
    };
  };
}

