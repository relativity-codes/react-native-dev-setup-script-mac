#!/bin/bash

# 1. Install Homebrew if missing
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    brew update
fi

# 2. Robust Node & Watchman Setup
echo "Checking Node (Required >= 18)..."
NODE_VERSION=$(node -v 2>/dev/null | cut -d'v' -f2 | cut -d'.' -f1)
if [[ -z "$NODE_VERSION" ]] || [ "$NODE_VERSION" -lt 18 ]; then
    echo "Installing/Updating Node..."
    brew install node
else
    echo "Node v$(node -v) is sufficient."
fi

brew install watchman 2>/dev/null || brew upgrade watchman

# 3. CocoaPods (Using Brew's Ruby is safer for Apple Silicon)
if ! command -v pod &> /dev/null; then
    echo "Installing CocoaPods..."
    brew install cocoapods
fi

# 4. Java (OpenJDK 17)
if ! /usr/libexec/java_home -v17 &> /dev/null; then
    echo "Installing OpenJDK 17..."
    brew install --cask zulu@17
fi

# 5. Idempotent Android Environment Variables
if ! grep -q "ANDROID_HOME" ~/.zshrc; then
    echo "Adding Android variables to .zshrc..."
    cat <<EOF >> ~/.zshrc

# React Native Android Setup
export ANDROID_HOME=\$HOME/Library/Android/sdk
export PATH=\$PATH:\$ANDROID_HOME/emulator
export PATH=\$PATH:\$ANDROID_HOME/platform-tools
export JAVA_HOME=\$(/usr/libexec/java_home -v 17)
EOF
fi

# 6. Android Studio
if [ ! -d "/Applications/Android Studio.app" ]; then
    echo "Installing Android Studio..."
    brew install --cask android-studio
fi

echo "✅ Script complete!"
echo "⚠️  IMPORTANT: Run 'source ~/.zshrc' in this terminal to apply changes."
echo "⚠️  MANUAL STEP: Open Android Studio to finish SDK component installation."
