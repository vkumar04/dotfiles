# dotfiles

My Linux setup — a **CachyOS (Arch-based)** rice on the **niri** scrollable-tiling
Wayland compositor, themed end-to-end with **Catppuccin Mocha** (mauve accent).
This repo lets me rebuild the whole environment on a new machine with one script.

## What's inside

```
dotfiles/
├── install.sh              # replicate everything on a fresh machine
├── home/                   # shell dotfiles → $HOME
│   ├── .zshrc  .bashrc  .bash_profile  .bash_logout
│   └── .gitconfig
├── config/                 # app configs → ~/.config
│   ├── niri/               # window manager (scrollable tiling)
│   ├── noctalia/           # shell / bar / widgets
│   ├── ghostty/            # terminal
│   ├── zellij/             # terminal multiplexer
│   ├── zed/                # editor (TS · Python · Elixir LSPs)
│   ├── fish/               # fish shell
│   ├── micro/  bat/  delta/  lazygit/  spotify-player/
│   ├── gtk-3.0/  gtk-4.0/  starship.toml  mimeapps.list  …
└── packages/               # reinstall manifests
    ├── pacman-native.txt   # official-repo packages (explicit)
    ├── pacman-foreign.txt  # AUR/foreign packages
    ├── pacman-explicit.txt # everything explicitly installed
    └── flatpak.txt         # Flatpak apps
```

## Quick start (new machine)

```bash
git clone https://github.com/vkumar04/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh --dry-run     # preview — changes nothing
./install.sh               # install packages + place configs
```

Granular runs:

```bash
./install.sh packages      # only reinstall packages
./install.sh configs       # only place dotfiles/configs
```

Any file you already have is moved to `~/.dotfiles-backup-<timestamp>/` before it's
replaced, so nothing is lost. Restart your shell (and niri) afterward.

## Stack

| Layer         | Tool                                             |
|---------------|--------------------------------------------------|
| Distro        | CachyOS (Arch rolling)                            |
| Compositor    | niri (Wayland, scrollable tiling)                |
| Shell UI      | noctalia                                          |
| Terminal      | Ghostty + Zellij                                 |
| Shells        | zsh (primary) · fish                             |
| Prompt        | Starship                                          |
| Editor        | Zed                                              |
| Theme         | Catppuccin Mocha (mauve)                          |
| Git TUI       | lazygit + delta                                  |
| JS runtime    | Bun (default) · pnpm/npm                          |

## Notes & scope

- **Target:** Arch / CachyOS. `install.sh` uses `pacman` (+ `paru`/`yay` for AUR and
  `flatpak`). On other distros, use the package lists as a reference.
- **Secrets are intentionally excluded.** No SSH keys, cloud/CLI credentials, browser
  profiles, tokens, or shell history. `.gitconfig` keeps only name/email (already public
  in every commit). Re-add your own `~/.ssh`, `gh auth login`, etc. after cloning.
- Package lists are a snapshot from the source machine (`vick-thinkpad`,
  kernel `7.1.3-cachyos`). Regenerate anytime with `pacman -Qqe`, `pacman -Qqm`,
  `flatpak list --app`.

---

*Rebuild-from-scratch backup of a personal Linux setup.*
