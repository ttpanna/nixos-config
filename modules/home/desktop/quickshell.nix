{ ... }:

{
  programs.quickshell = {
    enable = false;

    activeConfig = "dynamic";

    configs.dynamic = ../configs/quickshell;
  };
}
