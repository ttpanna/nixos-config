{ inputs, pkgs, ... }:

{
  home.packages = [
    inputs.hermes-agent.packages.${pkgs.system}.desktop
  ];

  programs.hermes-agent.enable = true;

  services.hermes-agent = {
    enable = true;
    gateway.enable = true;

    environmentFiles = [
      "/home/giovaku/.config/hermes/secrets.env"
    ];

    settings = {
      _config_version = 59;

      agent = {
        max_turns = null;
        reasoning_effort = "medium";
      };

      model = {
        default = "nvidia/nemotron-3.5-super-vl-120b-a12b";
        provider = "nvidia";
        base_url = "https://integrate.api.nvidia.com/v1";
      };

      browser.cloud_provider = "local";
      computer_use.backend = "cua";

      platform_toolsets.cli = [
        "browser"
        "clarify"
        "code_execution"
        "computer_use"
        "connections"
        "cronjob"
        "delegation"
        "file"
        "image_gen"
        "memory"
        "session_search"
        "skills"
        "terminal"
        "todo"
        "tts"
        "vision"
        "web"
      ];

      known_plugin_toolsets.cli = [
        "a2a"
      ];

      known_builtin_toolsets.cli = [
        "browser"
        "clarify"
        "code_execution"
        "computer_use"
        "connections"
        "context_engine"
        "cronjob"
        "delegation"
        "discord"
        "discord_admin"
        "file"
        "image_gen"
        "kanban"
        "memory"
        "session_search"
        "skills"
        "stt"
        "terminal"
        "todo"
        "tts"
        "video"
        "video_gen"
        "vision"
        "web"
        "x_search"
      ];

      telemetry.shared_metrics = {
        enabled = false;
        send = false;
        offer_version = 2;
      };
      platforms.discord.enabled = true;
    };
  };
}
