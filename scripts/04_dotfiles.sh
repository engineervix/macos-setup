#!/usr/bin/env bash
# =============================================================================
# Script: 04_dotfiles.sh
# Description: Writes config files and creates symlinks.
# =============================================================================

log "--- [Phase 4: Dotfiles & Config] ---"

# -----------------------------------------------------------------------------
# Helpers
# -----------------------------------------------------------------------------
backup_and_remove() {
    local target="$1"
    local backup
    backup="${target}.backup.$(date +%Y%m%d-%H%M%S)"
    warn "Backing up '${target}' → '${backup}'"
    mv "$target" "$backup"
}

link() {
    local src="$1"
    local dest="$2"

    if [ ! -e "$src" ]; then
        warn "Source '${src}' does not exist — skipping."
        return
    fi

    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
        info "Already linked: ${dest}"
        return
    fi

    if [ -L "$dest" ]; then
        warn "Removing stale symlink: ${dest}"
        rm "$dest"
    fi

    if [ -e "$dest" ]; then
        backup_and_remove "$dest"
    fi

    ln -s "$src" "$dest"
    log "Linked: ${dest} -> ${src}"
}

# -----------------------------------------------------------------------------
# ~/.zshrc
# -----------------------------------------------------------------------------
log "Symlinking .zshrc..."
link "${SCRIPT_DIR}/conf/zshrc" "$HOME/.zshrc"

# -----------------------------------------------------------------------------
# Aerospace
# -----------------------------------------------------------------------------
log "Symlinking Aerospace config..."
link "${SCRIPT_DIR}/conf/aerospace.toml" "$HOME/.aerospace.toml"

# -----------------------------------------------------------------------------
# Dotfiles repo — clone if not already present
# -----------------------------------------------------------------------------
DOTFILES_DIR="$HOME/dotfiles"
log "Ensuring dotfiles repo is available..."
if [ ! -d "$DOTFILES_DIR/.git" ]; then
    git clone https://github.com/engineervix/dotfiles.git "$DOTFILES_DIR"
    info "Cloned dotfiles repo to ${DOTFILES_DIR}."
else
    info "Dotfiles repo already present at ${DOTFILES_DIR}."
fi

# -----------------------------------------------------------------------------
# Starship
# -----------------------------------------------------------------------------
mkdir -p "$HOME/.config"
link "$DOTFILES_DIR/.config/starship.toml" "$HOME/.config/starship.toml"

# -----------------------------------------------------------------------------
# Kitty
# -----------------------------------------------------------------------------
link "$DOTFILES_DIR/.config/kitty" "$HOME/.config/kitty"
warn "If fonts don't render correctly in Kitty, change kitty.conf:"
warn "  font_family JetBrainsMonoNL NFM"

# -----------------------------------------------------------------------------
# Worktrunk (installed by the Brewfile). The config holds the worktree path and
# the hooks behind kitty's F7>w worktree picker; approvals.toml in there is
# machine-local and gitignored in the dotfiles repo.
# -----------------------------------------------------------------------------
# If wt ran before this link existed, ~/.config/worktrunk is a real directory
# and link() moves it to a backup. Carry approvals.toml over from that backup,
# unless the dotfiles directory already has one (it stays, and we say where the
# local copy is).
WT_DIR="$HOME/.config/worktrunk"
WT_WAS_DIR=0
if [ -d "$WT_DIR" ] && [ ! -L "$WT_DIR" ]; then
    WT_WAS_DIR=1
fi
link "$DOTFILES_DIR/.config/worktrunk" "$WT_DIR"
if [ "$WT_WAS_DIR" = 1 ] && [ -L "$WT_DIR" ]; then
    wt_backup="$(compgen -G "${WT_DIR}.backup.*" | sort | tail -n 1 || true)"
    if [ -n "$wt_backup" ] && [ -f "${wt_backup}/approvals.toml" ]; then
        if [ -e "${WT_DIR}/approvals.toml" ]; then
            warn "Kept the dotfiles approvals.toml; your old one is at '${wt_backup}/approvals.toml'."
        else
            cp "${wt_backup}/approvals.toml" "${WT_DIR}/approvals.toml"
            info "Kept existing worktrunk approvals."
        fi
    fi
fi

# -----------------------------------------------------------------------------
# Taskwarrior → Timewarrior hook
# -----------------------------------------------------------------------------
log "Symlinking Taskwarrior hooks..."
mkdir -p "$HOME/.task"
link "$DOTFILES_DIR/.task/hooks" "$HOME/.task/hooks"
chmod +x "$HOME/.task/hooks/"* 2>/dev/null || true

# -----------------------------------------------------------------------------
# JankyBorders — config symlink + service start
# -----------------------------------------------------------------------------
log "Symlinking JankyBorders config..."
mkdir -p "$HOME/.config/borders"
link "${SCRIPT_DIR}/conf/borders/bordersrc" "$HOME/.config/borders/bordersrc"

log "Starting JankyBorders service..."
if brew list borders &>/dev/null; then
    brew services start borders 2>/dev/null || true
    info "JankyBorders started."
else
    warn "JankyBorders not installed — skipping service start."
fi

# -----------------------------------------------------------------------------
# SketchyBar — config symlink + service start
# -----------------------------------------------------------------------------
log "Symlinking SketchyBar config..."
mkdir -p "$HOME/.config"
link "${SCRIPT_DIR}/conf/sketchybar" "$HOME/.config/sketchybar"

# Ensure plugins are executable after symlinking
chmod +x "$HOME/.config/sketchybar/plugins/"*.sh 2>/dev/null || true

log "Starting SketchyBar service..."
if brew list sketchybar &>/dev/null; then
    brew services start sketchybar 2>/dev/null || true
    info "SketchyBar started with Catppuccin Mocha config."
else
    warn "SketchyBar not installed — skipping service start."
fi

# -----------------------------------------------------------------------------
# Espanso — config symlink
# -----------------------------------------------------------------------------
log "Symlinking Espanso config..."
link "${SCRIPT_DIR}/conf/espanso" "$HOME/Library/Application Support/espanso"

# -----------------------------------------------------------------------------
# Yazi — config symlink (shared with dotfiles repo, like Kitty/Starship/Atuin)
# -----------------------------------------------------------------------------
log "Symlinking Yazi config..."
mkdir -p "$HOME/.config"
link "$DOTFILES_DIR/.config/yazi" "$HOME/.config/yazi"

log "Installing Yazi flavor(s) declared in package.toml..."
if command -v ya &>/dev/null; then
    ya pkg install
else
    warn "ya (yazi CLI) not found — skipping flavor install. Run 'ya pkg install' manually."
fi

# -----------------------------------------------------------------------------
# Glow — config symlink + Catppuccin Mocha style
# -----------------------------------------------------------------------------
log "Symlinking Glow config..."
mkdir -p "$HOME/Library/Preferences"
link "${SCRIPT_DIR}/conf/glow" "$HOME/Library/Preferences/glow"

# -----------------------------------------------------------------------------
# Atuin — config symlink
# -----------------------------------------------------------------------------
log "Symlinking Atuin config..."
mkdir -p "$HOME/.config"
link "$DOTFILES_DIR/.config/atuin" "$HOME/.config/atuin"

# -----------------------------------------------------------------------------
# nb — config shared with the dotfiles repo. Notebooks are set up by hand.
# -----------------------------------------------------------------------------
log "Symlinking nb config..."
link "$DOTFILES_DIR/.nbrc" "$HOME/.nbrc"

# -----------------------------------------------------------------------------
# lazygit — delta diff renderer, shared with the dotfiles repo
# -----------------------------------------------------------------------------
log "Symlinking lazygit config..."
mkdir -p "$HOME/.config"
link "$DOTFILES_DIR/.config/lazygit" "$HOME/.config/lazygit"

# -----------------------------------------------------------------------------
# topgrade — one config shared with Linux (guards in it skip the other OS's commands)
# -----------------------------------------------------------------------------
log "Symlinking topgrade config..."
mkdir -p "$HOME/.config"
link "$DOTFILES_DIR/.config/topgrade.toml" "$HOME/.config/topgrade.toml"

# -----------------------------------------------------------------------------
# Karabiner-Elements — config symlink
# -----------------------------------------------------------------------------
# Directory-level symlink required: Karabiner-Elements won't auto-reload if
# karabiner.json itself is a symlink, only if the containing directory is.
log "Symlinking Karabiner-Elements config..."
mkdir -p "$HOME/.config"
link "${SCRIPT_DIR}/conf/karabiner" "$HOME/.config/karabiner"

# -----------------------------------------------------------------------------
# Vim configuration
# -----------------------------------------------------------------------------
log "Configuring Vim..."
wget https://raw.githubusercontent.com/engineervix/opensuse-setup/0123da14/conf/vimrc -O "$HOME/.vimrc"

# Install vim-plug
log "Installing vim-plug plugin manager..."
if [ ! -f "$HOME/.vim/autoload/plug.vim" ]; then
    curl -fLo "$HOME/.vim/autoload/plug.vim" --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
    log "vim-plug installed successfully"
else
    info "vim-plug already installed, skipping..."
fi

# Install vim plugins
log "Installing vim plugins (this may take a few minutes)..."
info "Note: YouCompleteMe will compile in the background - this is normal and may take some time"

# Install plugins in a more controlled way
if vim --not-a-term -c 'PlugInstall --sync | qa!' > /tmp/vim-plug-install.log 2>&1; then
    log "Vim plugins installed successfully"

    # Check if YouCompleteMe needs manual compilation (fallback)
    # Use glob to match ycm_core.cpython-*.so (name varies by Python version)
    if [ -d "$HOME/.vim/plugged/YouCompleteMe" ] && [ -z "$(find "$HOME/.vim/plugged/YouCompleteMe/third_party/ycmd" -maxdepth 1 -name 'ycm_core*.so' 2>/dev/null)" ]; then
        log "Compiling YouCompleteMe manually..."
        (
            cd "$HOME/.vim/plugged/YouCompleteMe" || exit
            if python3 install.py --go-completer > /tmp/ycm-install.log 2>&1; then
                log "YouCompleteMe compiled successfully"
            else
                warn "YouCompleteMe compilation had issues - check /tmp/ycm-install.log"
                warn "You may need to install additional development packages"
            fi
        )
    fi

    # Install Go binaries for vim-go directly — avoids vim async job hang
    if command -v go &>/dev/null; then
        log "Installing vim-go binaries via go install..."
        if go install golang.org/x/tools/gopls@latest \
                golang.org/x/tools/cmd/goimports@latest \
                github.com/go-delve/delve/cmd/dlv@latest \
                github.com/fatih/gomodifytags@latest \
                github.com/josharian/impl@latest \
                github.com/cweill/gotests/gotests@latest \
                github.com/davidrjenni/reftools/cmd/fillstruct@latest \
                honnef.co/go/tools/cmd/staticcheck@latest > /tmp/vim-go-install.log 2>&1; then
            log "vim-go binaries installed successfully"
        else
            warn "Some vim-go binaries failed to install - check /tmp/vim-go-install.log"
        fi
    else
        warn "go not found — skipping vim-go binaries (run ':GoUpdateBinaries' in vim later)"
    fi
else
    warn "Some vim plugins may not have installed correctly - check /tmp/vim-plug-install.log"
    warn "You can manually run ':PlugInstall' in vim to retry"
fi

log "Vim setup completed! Use ':NERDTree' to open file explorer, ':Files' for fuzzy finding."

# -----------------------------------------------------------------------------
# Set zsh as the default shell (it already is on macOS 10.15+, but be sure)
# -----------------------------------------------------------------------------
ZSH_PATH="$(brew --prefix)/bin/zsh"
if [ -f "$ZSH_PATH" ]; then
    if ! grep -q "$ZSH_PATH" /etc/shells; then
        log "Adding Homebrew zsh to /etc/shells..."
        echo "$ZSH_PATH" | sudo tee -a /etc/shells
    fi
    if [ "$SHELL" != "$ZSH_PATH" ]; then
        log "Setting Homebrew zsh as default shell..."
        chsh -s "$ZSH_PATH"
    else
        info "Default shell is already Homebrew zsh."
    fi
fi

log "Dotfiles setup complete."
