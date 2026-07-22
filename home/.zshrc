source /usr/share/cachyos-zsh-config/cachyos-config.zsh

# ── dev powerhouse additions (Claude) ─────────────────────────────
# pnpm global binaries on PATH
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in *":$PNPM_HOME:"*) ;; *) export PATH="$PNPM_HOME:$PATH" ;; esac
# npm global (no-sudo) prefix
export PATH="$HOME/.npm-global/bin:$PATH"

# smarter cd (jump to frecent dirs): `z proj`, `zi` for interactive
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# handy aliases
command -v lazygit >/dev/null && alias lg='lazygit'
alias gs='git status -sb'
alias gd='git diff'
alias gp='git push'
alias gl='git log --oneline --graph --decorate -20'

# Starship prompt (overrides the CachyOS prompt):
command -v starship >/dev/null && eval "$(starship init zsh)"
# ──────────────────────────────────────────────────────────────────

# ── bun (default JS runtime + package manager) ────────────────────
export BUN_INSTALL="$HOME/.bun"
case ":$PATH:" in *":$BUN_INSTALL/bin:"*) ;; *) export PATH="$BUN_INSTALL/bin:$PATH" ;; esac
if command -v bun >/dev/null; then
  alias ni='bun install'      # install deps
  alias nr='bun run'          # run a package.json script
  alias nx='bunx'             # run a package binary (npx equivalent)
  alias nid='bun add'         # add dependency
  alias nod='bun add -d'      # add dev dependency
  # bun completions (generated once, sourced if present)
  [ -f "$BUN_INSTALL/_bun" ] || bun completions > "$BUN_INSTALL/_bun" 2>/dev/null
  [ -f "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"
fi
# ──────────────────────────────────────────────────────────────────

# Catppuccin Mocha for fzf
export FZF_DEFAULT_OPTS="\
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a \
--color=border:#585b70,label:#cdd6f4"

# ── Catppuccin Mocha (mauve accent) for fzf ───────────────────────
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a --color=border:#6c7086,label:#cdd6f4"
# ──────────────────────────────────────────────────────────────────

# ── zellij (terminal multiplexer: tabs + splits) ──────────────────
if command -v zellij >/dev/null; then
  alias zj='zellij'
  alias zja='zellij attach -c main'   # attach to (or create) a session named "main"
  # To auto-start zellij in every new terminal, uncomment:
  # [[ -z "$ZELLIJ" && -n "$TERM" ]] && zellij attach -c main
fi
# ──────────────────────────────────────────────────────────────────
