
#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "This setup supports macOS only."
  exit 1
fi

# Homebrew
if ! command -v brew >/dev/null 2>&1; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# CLI utilities
brew install direnv zoxide atuin fzf

# uv
if [[ ! -x "$HOME/.local/bin/uv" ]]; then
  echo "Installing uv..."
  curl -LsSf https://astral.sh/uv/install.sh |
    env UV_NO_MODIFY_PATH=1 sh
fi

# Rust
if [[ ! -x "$HOME/.cargo/bin/rustup" ]]; then
  echo "Installing Rust..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs |
    sh -s -- -y --no-modify-path
fi

# Bun
if [[ ! -x "$HOME/.bun/bin/bun" ]]; then
  echo "Installing Bun..."
  curl -fsSL https://bun.com/install |
    bash -s -- --no-completions
fi

# Dotfile symlinks
link_file() {
  local source="$DOTFILES/$1"
  local target="$HOME/$1"

  [[ -f "$source" ]] || return 0

  if [[ -L "$target" ]] &&
     [[ "$(readlink "$target")" == "$source" ]]; then
    return 0
  fi

  if [[ -e "$target" || -L "$target" ]]; then
    local backup="${target}.backup.$(date +%Y%m%d%H%M%S)"
    echo "Backing up $target -> $backup"
    mv "$target" "$backup"
  fi

  ln -s "$source" "$target"
  echo "Linked $target"
}

link_file .zprofile
link_file .zshrc
link_file .gitconfig


echo "Done. Run: exec zsh -l"
