# =============================================================================
# Brewfile — macOS package manifest
# Usage: brew bundle --file=Brewfile
# =============================================================================

# === Custom taps ===
tap "FelixKratz/formulae"   # JankyBorders + SketchyBar
tap "nikitabobko/tap"       # AeroSpace
tap "mediosz/tap"           # SwipeAeroSpace
tap "hashicorp/tap"         # Terraform
tap "chrismytton/formula"   # shoreman
tap "agavra/tap"            # tuicr
tap "heroku/brew"           # Heroku CLI (official tap)
tap "voidzero-dev/vite-plus", "https://github.com/voidzero-dev/vite-plus"  # Vite+ (vp)
tap "dicklesworthstone/tap"    # bv
tap "xwmx/taps"             # nb (upstream's tap; adds Homebrew bash, which core's nb lacks)

# === Shell ===
brew "zsh"
brew "starship"
brew "zsh-syntax-highlighting"
brew "zsh-autosuggestions"
brew "zsh-completions"
brew "carapace"          # multi-shell completion generator
brew "atuin"             # SQLite-backed shell history search
brew "fzf-tab"           # fzf-driven Tab completion menu
brew "forgit"            # fzf-driven interactive git commands

# === GNU coreutils (replace macOS BSD versions) ===
brew "coreutils"         # gls, gdate, etc. — gnubin added to PATH in .zshrc
brew "gnu-sed"           # gsed — gnubin added to PATH in .zshrc

# === CLI replacements (same aliases as Linux) ===
brew "eza"
brew "bat"
brew "fd"
brew "ripgrep"
brew "fzf"
brew "zoxide"
brew "git-delta"
brew "difftastic"     # difft — syntax-aware structural diff (complements delta, not a replacement)
brew "tealdeer"       # tldr — fast, example-driven cheat sheets
brew "lazygit"
brew "btop"
brew "htop"
brew "ncdu"
brew "duf"
brew "procs"
brew "bandwhich"         # network monitor (btop alternative for network)
brew "fastfetch"         # system info

# === File & archive tools ===
brew "tree"
brew "file-formula"      # keg-only: newer `file` cmd (macOS ships an older version)
brew "wget"
brew "pv"                # pipe viewer
brew "dos2unix"
brew "trash"             # replaces `gio trash`
brew "sevenzip"          # archive extraction and preview (yazi dependency)
brew "yazi"              # terminal file manager

# === Git & version control ===
brew "git"
brew "git-lfs"
brew "gh"
brew "glab"
brew "act"               # run GitHub Actions locally
brew "actionlint"        # lint GitHub Actions workflow files
brew "lefthook"          # Git hooks manager
brew "agavra/tap/tuicr"  # terminal UI for reviewing AI-generated diffs like a GitHub PR
brew "diffnav"           # terminal UI for browsing git diffs
brew "gitlab-ci-local"   # run GitLab CI pipelines locally

# === Security & scanning ===
brew "shellcheck"
brew "ggshield"          # GitGuardian secrets scanner
brew "gnupg"
brew "pinentry-mac"      # GPG pinentry for macOS Keychain
brew "trivy"             # vulnerability scanner

# === Dev utilities ===
brew "cmake"                        # build system (required for YouCompleteMe)
brew "just"                         # task runner
brew "direnv"                       # per-directory env vars (.envrc) — hooked in conf/zshrc
brew "chrismytton/formula/shoreman" # Procfile runner
brew "httpie"                       # HTTP client
brew "yq"                           # YAML processor
brew "jq"                           # JSON processor
brew "tmux"                         # for SSH sessions / remote work
brew "vim"                          # fallback editor
brew "presenterm"                   # terminal slideshow tool
brew "worktrunk"                    # git worktree manager (wt); kitty F7>w picker + config come from dotfiles
brew "d2"                           # diagram scripting language
brew "lazydocker"                   # TUI for interactive container management (logs, exec, compose)
brew "beads"                        # bd, git-backed issue tracker for agents
brew "dicklesworthstone/tap/bv"     # beads viewer; upstream recommends the tap
brew "topgrade"                     # update everything in one go; config: dotfiles .config/topgrade.toml
brew "entr"                         # run commands when files change
brew "hyperfine"                    # statistical CLI benchmarking
brew "tokei"                        # fast code line-counter / stats per language
brew "glow"                         # render Markdown in the terminal
brew "jscpd"                        # copy/paste detector
brew "mercurial"                    # needed for hg+ repos

# === Task & time tracking ===
brew "task"                         # Taskwarrior — CLI task manager
brew "timewarrior"                  # Timewarrior — time tracking, hooked to Taskwarrior (see 04_dotfiles.sh)
cask "activitywatch"                # automatic activity/time tracker

# === Languages & runtimes ===
brew "go"
brew "ruby"
brew "cpanminus"          # non-interactive CPAN client (used to bootstrap local::lib)
brew "deno"
brew "pyenv"
brew "voidzero-dev/vite-plus/vp" # Vite+: Node.js + package managers; npm globals in 03_tooling.sh
# Rustup:       installed via curl script in 03_tooling.sh

# === Python tooling ===
brew "uv"                           # Python package/tool/version manager; topgrade updates its tools and Pythons
brew "pipx"
brew "virtualenvwrapper"

# === Go tools ===
brew "golangci-lint"

# === Lua (for Neovim) ===
brew "lua@5.4"
brew "luajit"

# === Database ===
brew "postgresql@16"

# === Cloud & infra ===
brew "awscli"
brew "azure-cli"
brew "hashicorp/tap/terraform"
brew "heroku/brew/heroku"
brew "rover"             # Apollo GraphQL CLI
brew "rclone"
brew "restic"

# === Document & PDF processing ===
brew "pandoc"
brew "pandoc-crossref"    # cross-references (figures, tables, equations) for pandoc
brew "pdftk-java"
brew "ghostscript"
brew "img2pdf"
brew "ocrmypdf"
brew "tesseract"
brew "unpaper"

# === Image & media ===
brew "imagemagick"
brew "resvg"             # SVG rendering / conversion
brew "ffmpeg"
brew "mpv"
brew "yt-dlp"
brew "exiftool"
cask "keycastr"          # show keystrokes on screen during recordings

# === Geospatial (GIS) ===
brew "gdal"
brew "proj"

# === Notifications ===
brew "terminal-notifier"

# === Fonts ===
cask "font-jetbrains-mono-nerd-font"
cask "font-fantasque-sans-mono-nerd-font"
cask "font-maple-mono-nf"
cask "font-caskaydia-cove-nerd-font"

# === Terminal & WM ===
cask "kitty"
cask "aerospace"
brew "sketchybar"
brew "borders"           # JankyBorders — coloured focus border for active window
cask "swipeaerospace"    # 3-finger trackpad swipe for AeroSpace workspace switching
cask "maccy"             # clipboard manager (complements Spotlight clipboard history)
cask "karabiner-elements" # Caps Lock -> Cmd+Ctrl+Option, the dedicated AeroSpace modifier

# === Browsers ===
cask "google-chrome"
cask "brave-browser"
# cask "firefox"
cask "ungoogled-chromium"

# === Editors & IDEs ===
brew "neovim"
brew "tree-sitter-cli"              # nvim-treesitter (main branch) builds parsers with it
brew "xwmx/taps/nb"                 # notes; ~/.nbrc comes from the dotfiles repo
cask "zed"
# cask "sublime-text"
# cask "android-studio"

# === Communication ===
cask "slack"
cask "zoom"

# === Dev tools ===
cask "orbstack"          # Docker Desktop replacement
cask "meld"              # visual diff

# === System utilities ===
cask "espanso"           # text expander — system-wide snippets (€, §, etc.)
cask "stats"             # menu bar system monitor
cask "aldente"           # battery charge limiter
cask "localsend"         # local network file sharing
cask "tailscale-app"
cask "mullvad-vpn"

# === Creative & media ===
cask "vlc"
cask "spotify"
cask "gimp"
cask "inkscape"
cask "blender"
cask "musescore"

# === R & data science ===
cask "r-app"
# cask "rstudio"
# cask "mactex-no-gui"

# === Java (required for Android dev) ===
cask "zulu@17"
