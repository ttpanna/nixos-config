{ ... }:

{
  programs.fish = {
    enable = true;

    shellInit = ''
      set -gx SHELL /run/current-system/sw/bin/fish
    '';

    interactiveShellInit = ''
      set fish_greeting

      set -l cols (tput cols 2>/dev/null)

      if test -n "$cols"; and test "$cols" -lt 100
        fastfetch --logo none
      else
        fastfetch
      end
    '';

        shellAliases = {
      checkmeizu = ''ssh -tt -p 8022 u0_a98@192.168.0.116 'su -c "ps -ef | grep -E \"tailscaled|AdGuardHome|syncthing\" | grep -v grep"' '';
      startmeizu = ''ssh -tt -p 8022 u0_a98@192.168.0.116 '~/start_server.sh' '';
      nrs = "sudo nixos-rebuild switch --flake /etc/nixos#ideapad";
      cdnconf = "cd /etc/nixos";
      cdhconf = "cd ~/.config/hypr";
      cdewconf = "cd ~/.config/eww";
      nstatus = "sudo git -C /etc/nixos status";
      nadd = "sudo git -C /etc/nixos add -A";
      ncommit = "sudo git -c user.name='ttpanna' -c user.email='299210729+ttpanna@users.noreply.github.com' commit";
      npush = "sudo env SSH_AUTH_SOCK=$SSH_AUTH_SOCK GIT_SSH_COMMAND='ssh -o UserKnownHostsFile=/home/giovaku/.ssh/known_hosts' git -C /etc/nixos push";
      npull = "sudo env SSH_AUTH_SOCK=$SSH_AUTH_SOCK GIT_SSH_COMMAND='ssh -o UserKnownHostsFile=/home/giovaku/.ssh/known_hosts' git -C /etc/nixos pull";  
      nlog = "sudo git -C /etc/nixos log --oneline";
      ndiff = "sudo git -C /etc/nixos diff";   
    };
  };
}
