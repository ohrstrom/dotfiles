# Dotfiles

Minimal macOS development environment. Plain zsh, no frameworks.

Alos contains dev setup and bootstrapping.

## Setup

Clone the repository:

```sh
git clone <repo-url> ~/code/dotfiles
cd ~/code/dotfiles
```

Run the installer:

```sh
./install.sh
```

The installer:

- Installs Homebrew if missing.
- Installs CLI utilities through Homebrew.
- Installs uv, Rust and Bun using their official installers.
- Backs up existing dotfiles before creating symlinks.
- Does not overwrite existing toolchains or automatically update them.

Restart the shell:

```sh
exec zsh -l
```

## Toolchain

| Tool | Installation |
|---|---|
| uv / Python | Official Astral installer |
| Rust / Cargo | Official rustup installer |
| Bun | Official Bun installer |
| direnv, zoxide, atuin | Homebrew |

## Configuration

- `.zprofile` — Homebrew and executable paths
- `.zshrc` — history, completion, aliases and integrations
- `.gitconfig` — Git configuration, if included

Configuration files are symlinked from this repository into `$HOME`.

## Philosophy

Keep it simple. No shell frameworks, redundant version managers, or automatic updates during shell startup.


## Zellij

```
mkdir -p ~/.config/zellij

```