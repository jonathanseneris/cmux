#!/bin/bash
# ===========================================
# dev - Install Script
# ===========================================

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BIN_DIR="${DEV_INSTALL_DIR:-$HOME/.local/bin}"

echo "dev - Tmux Development Environment Launcher"
echo "============================================"
echo ""

# Check dependencies
check_dep() {
    if command -v "$1" &>/dev/null; then
        echo "  ✓ $1"
    else
        echo "  ✗ $1 (missing - install with: $2)"
        MISSING=1
    fi
}

echo "Checking dependencies..."
MISSING=0
check_dep tmux "brew install tmux"
check_dep fzf "brew install fzf"
check_dep lazygit "brew install lazygit"
check_dep fd "brew install fd"
check_dep bat "brew install bat"
check_dep rg "brew install ripgrep"
echo ""

if [[ "$MISSING" -eq 1 ]]; then
    read -p "Some dependencies are missing. Install them with brew? [y/N] " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        for dep in tmux fzf lazygit fd bat ripgrep; do
            if ! command -v "$dep" &>/dev/null; then
                # ripgrep binary is 'rg', not 'ripgrep'
                local check_name="$dep"
                [[ "$dep" == "ripgrep" ]] && check_name="rg"
                if ! command -v "$check_name" &>/dev/null; then
                    echo "Installing $dep..."
                    brew install "$dep"
                fi
            fi
        done
    else
        echo "Please install missing dependencies and re-run."
        exit 1
    fi
fi

# Create bin directory
mkdir -p "$BIN_DIR"

# Symlink scripts
echo "Installing scripts to $BIN_DIR..."
ln -sf "$SCRIPT_DIR/bin/dev" "$BIN_DIR/dev"
ln -sf "$SCRIPT_DIR/bin/dev-cheatsheet" "$BIN_DIR/dev-cheatsheet"
chmod +x "$SCRIPT_DIR/bin/dev" "$SCRIPT_DIR/bin/dev-cheatsheet"

# Check if bin dir is in PATH
if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
    echo ""
    echo "⚠  $BIN_DIR is not in your PATH."
    echo "   Add this to your shell config (.bashrc, .zshrc, etc.):"
    echo ""
    echo "   export PATH=\"$BIN_DIR:\$PATH\""
fi

# Tmux config
echo ""
echo "Tmux configuration:"
if [[ -f "$HOME/.tmux.conf" ]]; then
    echo "  You already have a ~/.tmux.conf."
    echo "  To use the dev tmux config, either:"
    echo "    1. Replace it:  cp $SCRIPT_DIR/tmux.conf ~/.tmux.conf"
    echo "    2. Source it:   Add 'source-file $SCRIPT_DIR/tmux.conf' to your ~/.tmux.conf"
else
    read -p "  Install tmux.conf to ~/.tmux.conf? [Y/n] " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Nn]$ ]]; then
        ln -sf "$SCRIPT_DIR/tmux.conf" "$HOME/.tmux.conf"
        echo "  ✓ Linked tmux.conf"
    fi
fi

# Configure projects directory
echo ""
echo "Projects directory:"
echo "  By default, dev looks for projects in ~/projects."
echo "  Set DEV_PROJECTS_DIR to change this. Add to your shell config:"
echo "    export DEV_PROJECTS_DIR=\"/path/to/your/projects\""

echo ""
echo "✓ Installation complete!"
echo ""
echo "Usage:"
echo "  dev              Open project selector"
echo "  dev <project>    Open specific project"
echo "  dev .            Open current directory"
echo "  dev new <name>   Create new project"
