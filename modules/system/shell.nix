{ config, lib, pkgs, ... }:

pkgs.mkShell {
  # Pacchetti disponibili dentro la shell
  packages = [
    pkgs.python3
    pkgs.git
    pkgs.nodejs
  ];

  # Variabili d'ambiente personalizzate
  MY_CUSTOM_VAR = "ciao da nix";

  # Comando eseguito automaticamente all'avvio della shell
  shellHook = ''
    echo "Benvenuto nell'ambiente di sviluppo Nix!"
    python --version
  '';
}

