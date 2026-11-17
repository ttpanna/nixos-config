
# Configurazione NixOS

La mia configurazione personale di NixOS per il mio Lenovo IdeaPad.

## Sistema

- NixOS Unstable
- Nix Flakes
- Home Manager
- Hyprland
- Waybar
- Eww
- Fish
- Kitty

## Struttura del repository

- `configuration.nix` — Configurazione principale del sistema
- `flake.nix` — Configurazione dei Flakes
- `flake.lock` — Versioni bloccate delle dipendenze
- `hardware-configuration.nix` — Configurazione specifica dell'hardware
- `home.nix` — Configurazione di Home Manager
- `modules/system/` — Moduli di sistema
- `modules/home/` — Moduli di Home Manager
- `modules/home/configs/` — Configurazioni delle applicazioni

## Comandi utili

Verificare la configurazione:

```bash
sudo nix flake check /etc/nixos
```

Testare la compilazione senza applicarla:

```bash
sudo nixos-rebuild dry-build --flake /etc/nixos#ideapad
```

Applicare la configurazione:

```bash
sudo nixos-rebuild switch --flake /etc/nixos#ideapad
```

Aggiornare le dipendenze dei Flakes:

```bash
sudo nix flake update /etc/nixos
```

## Note

I valori `system.stateVersion` e `home.stateVersion` sono mantenuti intenzionalmente e non devono essere modificati durante i normali aggiornamenti.

