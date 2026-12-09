# Dotfiles

Fuus Dotfiles, verwaltet mit [chezmoi](https://www.chezmoi.io/).

## Fokus

Zuerst: **Arch Linux · Hyprland · Noctalia-Shell**. Fedora, Debian und der Pi folgen später mit eigenen Overlays.

## Aufbau

- `dot_config/hypr/` → `~/.config/hypr/`
- `dot_config/noctalia/` → `~/.config/noctalia/`
- Alles andere kommt später (Starship, Shell, Editoren …).

`install.sh` bootstrapped chezmoi auf einem neuen Gerät. `.chezmoiignore` hält Repo-Dateien wie README und Install-Skript aus dem Homedir heraus.

## Regeln

- **Keine Secrets im Repo** – keine Tokens, Passwörter, SSH-Keys. Wenn eine Config ein API-Token braucht, kommt es in eine lokale, ignorierte Datei oder wird mit chezmoi verschlüsselt.
- Geräteunterschiede über chezmoi-Templates (`.chezmoi.osRelease.id`, `.chezmoi.hostname`), nicht durch getrennte Repos.

## Bootstrap

```sh
./install.sh
```
