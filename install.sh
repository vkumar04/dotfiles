#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────────────
# dotfiles installer — replicate this CachyOS (Arch) + niri setup on a new machine
#
#   ./install.sh              # do everything (packages + configs)
#   ./install.sh packages     # only install packages
#   ./install.sh configs      # only link/copy config files
#   ./install.sh --dry-run    # print what would happen, change nothing
#
# Existing files are backed up to ~/.dotfiles-backup-<timestamp> before overwrite.
# ─────────────────────────────────────────────────────────────────────────────
set -euo pipefail

DOTS="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.dotfiles-backup-$STAMP"
DRY=0
MODE="all"

for a in "$@"; do
  case "$a" in
    --dry-run) DRY=1 ;;
    packages|configs|all) MODE="$a" ;;
    *) echo "unknown arg: $a"; exit 1 ;;
  esac
done

say()  { printf '\033[1;35m::\033[0m %s\n' "$*"; }
run()  { if [ "$DRY" = 1 ]; then echo "  [dry] $*"; else eval "$*"; fi; }

backup_then_place() {   # $1 = source in repo, $2 = destination path
  local src="$1" dst="$2"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    run "mkdir -p '$BACKUP/$(dirname "${dst#$HOME/}")'"
    run "mv '$dst' '$BACKUP/${dst#$HOME/}'"
  fi
  run "mkdir -p '$(dirname "$dst")'"
  run "cp -a '$src' '$dst'"
}

install_packages() {
  say "Installing native packages from the official repos…"
  if command -v pacman >/dev/null; then
    run "sudo pacman -S --needed --noconfirm - < '$DOTS/packages/pacman-native.txt'"
  else
    echo "  pacman not found — skipping (this repo targets Arch/CachyOS)."
    return
  fi

  if [ -s "$DOTS/packages/pacman-foreign.txt" ]; then
    say "Installing AUR/foreign packages…"
    local helper=""
    for h in paru yay; do command -v "$h" >/dev/null && helper="$h" && break; done
    if [ -n "$helper" ]; then
      run "$helper -S --needed --noconfirm - < '$DOTS/packages/pacman-foreign.txt'"
    else
      echo "  No AUR helper (paru/yay) found. Install one, then:"
      echo "    <helper> -S --needed - < packages/pacman-foreign.txt"
    fi
  fi

  if [ -s "$DOTS/packages/flatpak.txt" ] && command -v flatpak >/dev/null; then
    say "Installing Flatpak apps…"
    while read -r app; do
      [ -n "$app" ] && run "flatpak install -y flathub '$app'"
    done < "$DOTS/packages/flatpak.txt"
  fi
}

install_configs() {
  say "Placing home dotfiles…  (backups → $BACKUP)"
  for f in "$DOTS"/home/.*; do
    local base; base="$(basename "$f")"
    [ "$base" = "." ] && continue
    [ "$base" = ".." ] && continue
    [ -e "$f" ] && backup_then_place "$f" "$HOME/$base"
  done

  say "Placing ~/.config entries…"
  mkdir -p "$HOME/.config"
  for f in "$DOTS"/config/*; do
    local base; base="$(basename "$f")"
    backup_then_place "$f" "$HOME/.config/$base"
  done
}

case "$MODE" in
  packages) install_packages ;;
  configs)  install_configs ;;
  all)      install_packages; install_configs ;;
esac

say "Done.${DRY:+ (dry run — nothing changed)}"
[ -d "$BACKUP" ] && say "Replaced files were backed up under: $BACKUP"
echo "Log out / restart your shell (and niri) to pick everything up."
