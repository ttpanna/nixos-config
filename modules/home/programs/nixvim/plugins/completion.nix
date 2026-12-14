{ ... }:

{
  programs.nixvim.plugins.blink-cmp = {
    enable = true;

    settings = {
      keymap.preset = "default";

      completion.documentation.auto_show = true;

      signature.enabled = true;
    };
  };
}
