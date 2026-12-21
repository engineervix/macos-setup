# macos-setup

Context for agent sessions working in this repository.

<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**  *generated with [DocToc](https://github.com/thlorenz/doctoc)*

- [What this repo is](#what-this-repo-is)
- [Linux setup (opensuse-setup + dotfiles)](#linux-setup-opensuse-setup--dotfiles)
- [Mac setup](#mac-setup)
  - [Key decisions](#key-decisions)
  - [What the script automates vs. what's manual](#what-the-script-automates-vs-whats-manual)
- [Conventions](#conventions)
- [Working in this repo](#working-in-this-repo)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

## What this repo is

A collection of machine setup resources for Victor Miti's development environments:

| Directory                                    | Purpose                                                                                                    |
| :------------------------------------------- | :--------------------------------------------------------------------------------------------------------- |
| `_references/my-linux-setup/opensuse-setup/` | Automated setup for openSUSE Tumbleweed + Hyprland (work Linux machine)                                    |
| `_references/my-linux-setup/dotfiles/`       | Shared config files symlinked into `~/.config` on Linux (zshrc, kitty, hypr, waybar, rofi, starship, etc.) |
| current working dir                          | Automated setup for macOS (personal Mac) — mirrors the Linux setup as closely as possible                  |
| `docs/notes/mac-migration-plan.md`           | Full strategy doc: tool-by-tool Linux→Mac mapping, rationale, and implementation order                     |

## Linux setup (opensuse-setup + dotfiles)

- **OS:** openSUSE Tumbleweed (rolling release)
- **WM:** Hyprland (Wayland compositor)
- **Terminal:** Kitty
- **Shell:** Zsh + Starship (Catppuccin Mocha theme)
- **Editor:** Neovim with LazyVim (`engineervix/lazyvim`)
- **Theme:** Catppuccin Mocha throughout
- **Font:** JetBrainsMono Nerd Font
- **Modifier key:** `Super` (Windows key) — used for all Hyprland bindings
- The `dotfiles/` repo is symlinked, not copied — `dotfiles/install.sh` creates the symlinks

## Mac setup

Tested and iteratively updated on a real Mac. See `docs/notes/review.md` for known quirks and open items.

- **WM:** AeroSpace — modifier key is Caps Lock, held (Karabiner sends `cmd-ctrl-alt`), mirroring `Super` on Linux
- **Focus indicator:** JankyBorders — Catppuccin Mocha coloured border on focused window; launched from AeroSpace `after-startup-command`
- **Workspace swipe:** SwipeAeroSpace — restores 3-finger trackpad swipe; needs Accessibility permission (manual)
- **Status bar:** SketchyBar (mirrors Waybar layout)
- **Launcher:** Spotlight on `Cmd+Space` (also `caps+r`) — replaces Rofi
- **Clipboard:** Maccy — replaces cliphist; Spotlight clipboard history (⌘Space 4) also available
- **Packages:** Homebrew + `Brewfile` (mirrors zypper)
- **Docker:** OrbStack (drop-in CLI replacement)
- **Shell config:** `conf/zshrc` — Mac-specific file, symlinked to `~/.zshrc`
  - Based on `dotfiles/.zshrc` but Mac-only (no platform guards needed)
  - Replaces OhMyZsh + Powerlevel10k (current Mac state) with Starship
  - All CLI replacement aliases already existed in the Mac zshrc but were commented out

### Key decisions

- Caps Lock (`cmd-ctrl-alt`) as AeroSpace modifier — plain `cmd` conflicts with standard macOS shortcuts (Cmd+C, Cmd+V, Cmd+H, Cmd+W, etc.), plain `alt` with fzf's Alt-C, forgit and Option+letter characters
- Brewfile is the canonical list of everything — run `brew bundle` to sync
- topgrade config is shared with Linux (`dotfiles/.config/topgrade.toml`, symlinked): topgrade has no OS conditionals, so `only` is the union of steps and each custom command exits 0 on the wrong OS. `pull_predefined = false` is required, or topgrade would `git pull` the repo that `~/.zshrc` points to
- `conf/` files are symlinked, not copied — edit in repo, changes are live immediately
- The Mac `zshrc` preserves all Mac-specific paths: Homebrew, GNU coreutils/sed, PostgreSQL@16, Android SDK, GDAL, Perl

### What the script automates vs. what's manual

**Automated:** Homebrew, all packages, Vite+ (Node via `vp`, Homebrew tap) + npm globals, Rustup, Claude Code (native installer), Pi (official installer), Go tools (gopls, gup, pseudoc), cargo helpers (cargo-update, cargo-cache), the gitlab-triage gem, pipx, Neovim clone, dotfiles repo clone (starship + Kitty configs symlinked), git-delta config, fzf keybindings, macOS defaults, zshrc + aerospace.toml + SketchyBar + `.nbrc` + topgrade (shared dotfiles config) + lazygit config symlinks, SketchyBar service start (Catppuccin Mocha config included), JankyBorders launch via AeroSpace startup.

**Manual:** nb notebooks, Maccy hotkey setup, kitty quick access terminal shortcut, SwipeAeroSpace Accessibility permission, pyenv Python install, all licensed/manual app installs (Office 365, Ableton, Vital, Splice, BricsCAD, NTFS for Mac, Sweet Home 3D).

## Conventions

- Scripts use `log` / `warn` / `info` / `error` functions with colour-coded output
- All operations are idempotent — safe to re-run
- Existing files are backed up with a timestamp before being replaced
- `SCRIPT_DIR` is exported from `install.sh` so sub-scripts can reference `${SCRIPT_DIR}/conf/`

## Working in this repo

- Run `lefthook install` once after cloning to activate pre-commit hooks (ggshield secret scan + ShellCheck on staged `.sh` files).
- The migration plan (`docs/notes/mac-migration-plan.md`) is the source of truth for strategy decisions. Update it when decisions change.
- `docs/notes/review.md` tracks open questions and items needing verification after the initial session.
- The Linux dotfiles `.zshrc` is at `dotfiles/.zshrc` — if you add a new cross-platform function there, also add it to `conf/zshrc`.
- The Mac `.zshrc` has two Mac-only functions not in the Linux dotfiles: `compress_audio` and `wget_entire_site`. These are worth promoting to the shared dotfiles eventually. (`days_until` was replaced by the shared `date_until`.)
- Deliberately not ported from the Linux `.zshrc`: `open` (macOS has its own), `trash` (the Brewfile installs the `trash` command), `cpnuke` (cliphist; Maccy replaces it), `keychain` (macOS handles SSH keys), `skip_global_compinit` (an openSUSE `/etc/zshrc` workaround), the forgit `fpath` entry (Homebrew sets up forgit's completions), `glo` and its image preview (`log-preview.sh` needs bash 4+ for `mapfile`, macOS ships 3.2), `typing`/gtypist (not in the Brewfile), `rbenv` (not in the Brewfile), the `chromium --user-data-dir` alias (the Mac has its own `chromium` alias). The kitty `PREFILL` session hook is ported (kitty sessions work on the Mac: `kitty.conf` comes from the dotfiles, and session files go in `~/.local/share/kitty/sessions`, outside this repo). `pyenv virtualenv-init` stays commented out on the Mac.
