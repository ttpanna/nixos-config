{ ... }:

{
  programs.nixvim.plugins.conform-nvim = {
    enable = true;

    autoInstall.enable = true;

    settings = {
      notify_no_formatters = false;
      format_on_save = {
        timeout_ms = 500;
        lsp_format = "fallback";
      };

      formatters_by_ft = {
        python = [ "ruff_format" ];
        lua = [ "stylua" ];
        nix = [ "nixfmt" ];
      };
    };
  };
}

