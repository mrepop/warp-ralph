#!/usr/bin/env bash

# Installation script for warp-ralph

set -e

echo "warp-ralph installer"
echo "===================="
echo ""

# Get the script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Check if warp is available
if ! command -v warp &> /dev/null; then
    echo "❌ Error: Warp CLI not found"
    echo "   Please install Warp first: https://www.warp.dev"
    exit 1
fi

echo "✓ Warp CLI found"

# Detect shell
SHELL_NAME=$(basename "$SHELL")
case "$SHELL_NAME" in
    bash)
        RC_FILE="$HOME/.bashrc"
        ;;
    zsh)
        RC_FILE="$HOME/.zshrc"
        ;;
    fish)
        RC_FILE="$HOME/.config/fish/config.fish"
        echo "⚠ Fish shell detected. Manual configuration required."
        echo "   Add this to $RC_FILE:"
        echo "   set -gx PATH $SCRIPT_DIR \$PATH"
        exit 0
        ;;
    *)
        echo "⚠ Unknown shell: $SHELL_NAME"
        echo "   Add this to your shell config:"
        echo "   export PATH=\"$SCRIPT_DIR:\$PATH\""
        exit 0
        ;;
esac

# Check if already in PATH
if grep -q "warp-ralph" "$RC_FILE" 2>/dev/null; then
    echo "⚠ warp-ralph path already in $RC_FILE"
    echo "   Skipping PATH modification"
else
    # Add to PATH
    echo "" >> "$RC_FILE"
    echo "# warp-ralph - Autonomous loop for Warp Agent" >> "$RC_FILE"
    echo "export PATH=\"$SCRIPT_DIR:\$PATH\"" >> "$RC_FILE"
    echo "✓ Added warp-ralph to PATH in $RC_FILE"
fi

# Make executable
chmod +x "$SCRIPT_DIR/warp-ralph"
echo "✓ Made warp-ralph executable"

echo ""
echo "Installation complete! 🎉"
echo ""
echo "To use warp-ralph in this session:"
echo "  source $RC_FILE"
echo ""
echo "Or start a new terminal session."
echo ""
echo "Get started:"
echo "  warp-ralph --help"
echo "  cat $SCRIPT_DIR/example-task.md"
echo ""
