#!/usr/bin/env bash
# ===================================================
# Linux/macOS Launcher for System Optimizer Toolkit
# ===================================================

# Ensure scripts are executable
chmod +x "$0" 2>/dev/null || true

# Detect OS
OS_NAME=$(uname -s)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "$OS_NAME" = "Darwin" ]; then
    echo "Detected macOS environment..."
    chmod +x "$SCRIPT_DIR/macos/"*.sh 2>/dev/null || true
    bash "$SCRIPT_DIR/macos/menu.sh"
elif [ "$OS_NAME" = "Linux" ]; then
    echo "Detected Linux environment..."
    chmod +x "$SCRIPT_DIR/linux/"*.sh 2>/dev/null || true
    bash "$SCRIPT_DIR/linux/menu.sh"
else
    echo "Unsupported Operating System: $OS_NAME"
    echo "This toolkit requires macOS (Darwin) or Linux."
    exit 1
fi
