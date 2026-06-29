# AGENTS.md

This file is a guide for AI coding agents working on this repository. The project is a personal dotfiles repo, so there is no application server, compiled artifact, or traditional package manifest at the root.

## Project overview

This repository contains the personal dotfiles of Andres Galvan (`afgalvan`). It manages shell, editor, terminal, and Git configuration for Linux/macOS (zsh) and Windows (PowerShell) environments. Configuration is installed and linked with [Dotbot](https://github.com/anishathalye/dotbot).

Key facts:

- **Primary language of comments/docs:** English.
- **Configuration manager:** Dotbot (Python) via `install.conf.yaml`.
- **Shell environment:** zsh + Oh My Zsh + Powerlevel10k on Linux; PowerShell + posh-git + oh-my-posh on Windows.
- **Editors:** Neovim (cross-platform) and VS Code (Windows).
- **Terminal multiplexers:** tmux using the `gpakosz/.tmux` configuration.

## Repository layout

```
.
├── install                 # Cross-platform installer entry point (Linux / macOS)
├── install.sh              # Linux / Unix installer entry point
├── install-mac.sh          # macOS-specific installer entry point (delegates to install)
├── install.ps1             # Windows PowerShell installer entry point
├── install.conf.yaml       # Dotbot configuration for Linux
├── install.conf.macos.yaml # Dotbot configuration for macOS
├── gitconfig               # Git user configuration
├── .gitmodules             # Git submodules: dotbot, ohmyzsh, tmux
├── .editorconfig           # Indentation rules
├── .github/workflows/ci.yml# GitHub Actions workflow
├── bin/                    # Personal helper scripts
├── scripts/                # Misc shell scripts
├── setup/                  # One-off setup scripts
├── shell/                  # Shared shell aliases, exports, functions
├── zsh/                    # zsh-specific configuration
├── vim/nvim/               # Neovim configuration
├── tmux.conf.local         # Local overrides for gpakosz/.tmux
├── windows/                # Windows-specific configs
│   ├── terminal/           # Windows Terminal settings & PowerShell profile
│   └── vscode/             # VS Code settings & keybindings
├── dotbot/                 # Git submodule (Dotbot)
├── ohmyzsh/                # Git submodule (Oh My Zsh)
└── tmux/                   # Git submodule (gpakosz/.tmux)
```

## Technology stack

- **Configuration orchestration:** Dotbot (Python 2/3 compatible) from `dotbot/` submodule.
- **Shell runtime:**
  - Linux/macOS: `bash` for installers/helpers, `zsh` for interactive shell.
  - Windows: PowerShell for installer and profile.
- **Shell frameworks/plugins:**
  - Oh My Zsh (`ohmyzsh/` submodule).
  - Powerlevel10k cloned at install time.
  - zsh plugins: `git`, `git-auto-fetch`, `history`, `sudo`, `colored-man-pages`, `command-not-found`, `python`, `pip`, `docker`, `docker-compose`, `dotnet`, `node`, `alias-finder`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `git-extra-commands`.
- **Terminal:** tmux using the `gpakosz/.tmux` submodule plus local overrides in `tmux.conf.local`.
- **Editor:** Neovim configured in `vim/nvim/` using `vim-plug` as the plugin manager. Plugins include `coc.nvim`, `syntastic`, `nerdtree`, `vim-airline`, `indentLine`, etc.
- **Additional tooling installed by the Linux/macOS installers:**
  - `eza`, `bat`, `git-delta` (via cargo)
  - Node.js via `nvm` (latest LTS)
  - `yarn` (via npm)
  - Rust toolchain via rustup
  - Nix package manager
  - On Linux: latest Python from the [deadsnakes PPA](https://launchpad.net/~deadsnakes/+archive/ubuntu/ppa) alongside the distro `python3`.
  - On macOS: [Homebrew](https://brew.sh/) is bootstrapped if missing and used for `zsh`, `tmux`, and `python3`.

## Build and installation commands

There is no compile/build step. Installation is performed by running the platform-specific installer.

### Linux

```bash
./install.sh
```

or

```bash
./install
```

### macOS

```bash
./install
```

The `install` script detects the operating system and selects the appropriate Dotbot manifest (`install.conf.yaml` on Linux, `install.conf.macos.yaml` on macOS).

What the script does:

1. Displays an ASCII banner from `img/dotfiles`.
2. Syncs and updates the `dotbot/` submodule.
3. Invokes `dotbot/bin/dotbot` with the platform-specific configuration.

Dotbot then:

- Links `~/.scripts`, `~/.shell`, `~/.gitconfig`, `~/.zshrc`, `~/.p10k.zsh`, and `~/.tmux`.
- Creates `~/downloads`.
- Runs shell commands to install zsh, Oh My Zsh, tmux, Powerlevel10k, Python, Rust, Node/Yarn, tmux config, zsh plugins, cargo packages, and Nix.

Key version notes:

- **nvm:** v0.40.5
- **Node.js:** latest LTS (installed with `nvm install --lts`)
- **Python:** Linux uses the deadsnakes PPA for `python3.14`; macOS uses Homebrew's `python3`.
- **Rust/Cargo:** latest stable from rustup.
- **eza/bat/git-delta:** latest from crates.io.

On macOS, [Homebrew](https://brew.sh/) is used instead of `apt` for system packages, and the Nix installer runs without the `--daemon` flag.

### Windows

Run PowerShell as administrator and execute:

```powershell
powershell -ExecutionPolicy ByPass -File install.ps1
```

The PowerShell installer:

1. Syncs and updates the `dotbot/` submodule.
2. Tries `python`, `python3`, then `python2` to run Dotbot with `install.conf.yaml`.
3. Installs/configures Chocolatey, Scoop, Rust (cargo), Git (if missing), posh-git, oh-my-posh, Neovim, sudo, and cargo packages (`bat`, `eza`).

## Code organization and module divisions

### `install.conf.yaml` and `install.conf.macos.yaml` (Dotbot manifests)

The install manifests are the source of truth for what gets linked and created. `install.conf.yaml` is used on Linux, and `install.conf.macos.yaml` is used on macOS. Both share the same link/create directives; only the package-installation shell commands differ. Important directives:

```yaml
- defaults:
    link:
      relink: true
      force: true

- clean: ["~"]

- link:
    ~/.scripts: scripts
    ~/.shell: shell
    ~/.gitconfig: gitconfig
    ~/.zshrc: zsh/zshrc
    ~/.p10k.zsh: zsh/p10k.zsh
    ~/.tmux: tmux

- create:
    - ~/downloads

- shell:
    # ... package installations and post-link setup
```

### `shell/`

Shared shell configuration sourced by `zshrc`:

- `aliases.sh` — aliases for `nvim`, `eza`, `bat`, git, docker, dotnet, etc.
- `exports.sh` — `PATH` extensions, `NVM_DIR`, JavaFX paths, Oracle XE env vars.
- `functions.sh` — helper functions for compiling/running code, Docker wrappers, `extract`, `gi` (gitignore), etc.
- `out_new.py` — tiny Python wrapper used by the `out_new` workflow.

### `bin/`

Personal Git/workflow helpers:

- `branch` — switch/create/delete branches with remote tracking awareness.
- `merge` — merge a branch, rebasing local-only branches first.
- `pull` — pull with rebase, stash/unstash, update submodules, and install package managers when lockfiles change.
- `push` — push and copy a GitHub compare URL to the clipboard.
- `out_new` — create challenge scaffolding for Codeforces/UVa.
- `pyformat` — pipe Python through `black` + `isort` using a local `makes` clone's config.

### `zsh/`

- `zshrc` — main zsh configuration; loads Oh My Zsh, Powerlevel10k, and `~/.shell/*.sh`.
- `p10k.zsh` — generated Powerlevel10k prompt configuration.

### `vim/nvim/`

- `init.vim` — root config that sources the modules below.
- `plugins/plugins.vim` — `vim-plug` plugin list.
- `plugins/plug-config.vim` — plugin-specific settings.
- `coc-nvim/config.vim` — CoC language server settings.
- `general/config.vim` — general editor settings (indentation, line numbers, clipboard, etc.).
- `keys/mappings.vim` — key mappings.
- `themes/init.vim` and `themes/airline.vim` — color scheme and status bar settings.

### `windows/`

- `terminal/settings.json` — Windows Terminal profiles (WSL Ubuntu, PowerShell, CMD, Azure, Debian).
- `terminal/powershell_config/Microsoft.PowerShell_profile.ps1` — PowerShell profile.
- `terminal/powershell_config/Custom-theme.psm1` — Custom oh-my-posh theme.
- `vscode/settings.json` — VS Code settings, font, formatter, code-runner mappings.
- `vscode/keybindings.json` — VS Code keybindings.

### Submodules

Managed via `.gitmodules`:

- `dotbot` — the configuration installer.
- `tmux` — `gpakosz/.tmux` base tmux configuration.
- `ohmyzsh` — `ohmyzsh/ohmyzsh` framework.

## Development conventions

- **Indentation:** Defined in `.editorconfig`:
  - Default: 4 spaces.
  - `*.{yml,yaml}`: 2 spaces.
  - `Makefile`: tabs, size 8.
- **Shell scripts:** Bash shebang (`#!/bin/bash` or `#!/usr/bin/env bash`). The CI pipeline runs `beautysh` with `--indent-size 4` on `**/*.sh`.
- **Vim scripts:** Use double-quote comments; `set shiftwidth=4`, `tabstop=8`, `expandtab`.
- **JSON/VS Code settings:** 2-space indentation.
- **No package manifest at the repository root.** The only `setup.py` lives inside the `dotbot/` submodule.

## Testing instructions

There is no dedicated test suite for these dotfiles. To validate changes:

1. **Shell script syntax:**

   ```bash
   bash -n bin/<script>
   bash -n install.sh
   bash -n install
   ```

2. **Limit Dotbot directives for safer validation:**

   ```bash
   ./dotbot/bin/dotbot -d . -c install.conf.yaml --only link
   ./dotbot/bin/dotbot -d . -c install.conf.macos.yaml --only link
   ```

   This runs only the linking step and skips the shell commands that install system packages.

3. **CI formatting:** The GitHub Action runs `beautysh "**/*.sh --indent-size 4"` and auto-commits fixes.

## CI/CD

`.github/workflows/ci.yml`:

- Triggers on pushes and pull requests to `main`.
- Runs on `ubuntu-20.04`.
- Checks out the branch and runs `beautysh` with 4-space indentation.
- Auto-commits formatting changes with the message `[auto] CI: apply beautysh formatting.` using `GITHUB_TOKEN`.

No deployment stage exists; the repo is consumed by running the installers locally.

## Security considerations

- The installers require elevated privileges (`sudo` on Linux, administrator PowerShell on Windows) and execute remote installation scripts downloaded via `curl`/`Invoke-WebRequest` (e.g., Oh My Zsh, rustup, nvm, Nix, Scoop, Git for Windows).
- `install.conf.yaml` runs a long list of shell commands that modify the system. Review it before executing on a machine.
- `gitconfig` enables commit GPG signing (`gpgsign = true`) and uses `delta` as the Git pager.
- Several helper scripts (`pull`, `push`, `branch`, `merge`) operate on Git remotes; ensure the working directory and remotes are trusted.
- `bin/pyformat` reads formatter configs from a hard-coded local path (`$HOME/documents/programming/fluidattacks/makes`). It will fail unless that clone exists.
- The Windows installer downloads and executes the Git for Windows installer from GitHub releases.
- No secrets, tokens, or passwords are stored in the repository.
