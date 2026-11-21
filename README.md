# Configurazione NixOS

Configurazione personale di NixOS per Lenovo IdeaPad.

## Sistema

- NixOS Unstable
- Nix Flakes
- Home Manager
- KDE Plasma 6
- Hyprland
- Waybar
- Eww
- Quickshell
- Fish
- Kitty
- Neovim
- Python
- Node.js

## Struttura del repository

- `configuration.nix` — Configurazione principale del sistema
- `flake.nix` — Configurazione dei Flakes
- `flake.lock` — Versioni bloccate delle dipendenze
- `hosts/ideapad/` — Configurazione specifica dell'host e hardware
- `home.nix` — Configurazione principale di Home Manager
- `modules/system/` — Moduli base, servizi e aggregatore NixOS
- `modules/desktop/` — KDE Plasma, Hyprland e SDDM
- `modules/home/` — Moduli di Home Manager
- `modules/home/programs/` — Configurazione di Kitty e VSCodium
- `modules/home/desktop/` — Configurazione Waybar, Eww, Quickshell e Hyprland
- `modules/home/configs/` — Configurazioni delle applicazioni
- `assets/` — Immagini usate dalla configurazione

## Comandi NixOS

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
nrs
```

Il comando `nrs` esegue:

```bash
sudo nixos-rebuild switch --flake /etc/nixos#ideapad
```

Aggiornare le dipendenze dei Flakes:

```bash
sudo nix flake update /etc/nixos
```

## Alias Git

Gli alias Fish permettono di gestire rapidamente il repository `/etc/nixos`.

| Alias | Funzione |
|---|---|
| `nstatus` | Stato del repository |
| `nadd` | Aggiunge tutte le modifiche |
| `ncommit` | Crea un commit |
| `npush` | Pubblica su GitHub |
| `npull` | Scarica gli aggiornamenti |
| `nlog` | Cronologia dei commit |
| `ndiff` | Mostra le differenze |

Esempio di procedura:

```bash
nstatus
nadd
ncommit -m "Descrizione delle modifiche"
npush
```

## Note

- `system.stateVersion` e `home.stateVersion` sono mantenuti intenzionalmente e non devono essere modificati durante i normali aggiornamenti.
- I pacchetti personali sono gestiti tramite Home Manager.
- La configurazione è versionata con Git e sincronizzata con GitHub.

