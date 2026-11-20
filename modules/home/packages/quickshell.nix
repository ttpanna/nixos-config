{ ... }:

{
  programs.quickshell = {
    enable = true;

    activeConfig = "dynamic";

    configs.dynamic = ../configs/quickshell;
  };
}
