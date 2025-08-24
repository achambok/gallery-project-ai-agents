#!/bin/bash

# Python Environment Setup for macOS
# This script sets up Python and pip for the Agentuity project

set -e

echo "🐍 Setting up Python environment for macOS..."

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "🍺 Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for this session
    if [[ $(uname -m) == 'arm64' ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    else
        eval "$(/usr/local/bin/brew shellenv)"
    fi
fi

echo "✅ Homebrew is available"

# Install Python 3.11
echo "📦 Installing Python 3.11..."
brew install python@3.11

# Add Python to PATH
echo "🔧 Adding Python to PATH..."
if [[ $(uname -m) == 'arm64' ]]; then
    echo 'export PATH="/opt/homebrew/opt/python@3.11/bin:$PATH"' >> ~/.zshrc
    export PATH="/opt/homebrew/opt/python@3.11/bin:$PATH"
else
    echo 'export PATH="/usr/local/opt/python@3.11/bin:$PATH"' >> ~/.zshrc
    export PATH="/usr/local/opt/python@3.11/bin:$PATH"
fi

# Verify Python installation
echo "✅ Python installed. Version:"
python3.11 --version

# Install pip if needed
echo "📦 Installing/upgrading pip..."
python3.11 -m ensurepip --upgrade

# Install project dependencies
echo "📚 Installing project dependencies..."
python3.11 -m pip install -r requirements.txt

echo "🎉 Python environment setup complete!"
echo ""
echo "You can now run:"
echo "  python3.11 test_setup.py"
echo "  ./setup_complete.sh"
