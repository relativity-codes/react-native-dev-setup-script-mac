# React Native Installation Script

This repository contains a shell script to automate the installation of essential tools for React Native development on macOS.

## Features

- Installs Homebrew (if missing)
- Installs Node.js (checks for version >= 18)
- Installs Watchman
- Installs CocoaPods (for iOS)
- Installs OpenJDK 17 (for Android)
- Sets Android environment variables in `.zshrc`
- Idempotent: skips already installed or up-to-date tools

## Usage

1. Open your terminal and navigate to this folder:

   ```sh
   cd /Users/macbookpro2015/Documents/react-native-installation-script
   ```

2. Make the script executable:

   ```sh
   chmod +x installation.sh
   ```

3. Run the script:

   ```sh
   ./installation.sh
   ```

## Notes

- Xcode and Android Studio must be installed manually.
- The script appends Android environment variables to your `.zshrc`.
- You may need to restart your terminal or run `source ~/.zshrc` after installation.

## License

MIT
# react-native-dev-setup-script-mac
