#!/usr/bin/env bash
# =============================================================================
#  setup.sh - install the tools the assignment needs (run this ONCE).
#
#  flex : the modern, free version of Lex. It turns a .l file into C code.
#  gcc  : the C compiler. It turns that C code into a program you can run.
#
#  Usage:   ./scripts/setup.sh
#  It asks for your Ubuntu (WSL) password because installing needs sudo.
# =============================================================================

set -e   # stop immediately if any command fails

# "command -v X" prints X's path if it is installed, and fails if it isn't.
if command -v flex >/dev/null && command -v gcc >/dev/null; then
    echo "flex and gcc are already installed - nothing to do."
else
    echo "Installing flex and gcc..."
    sudo apt-get update -y
    sudo apt-get install -y flex gcc
fi

# Show the versions (handy as the "tools installed" screenshot).
echo
flex --version
gcc --version | head -1
