#!/bin/bash

# 1. Ensure the local tap exists
brew tap-new homebrew/local --quiet

# 2. Download and patch the file only if it doesn't already exist
TARGET_PATH="$(brew --repository homebrew/local)/Casks/soundsource@5.rb"

if [ ! -f "$TARGET_PATH" ]; then
    curl -s "https://githubusercontent.com" > "$TARGET_PATH"
    sed -i '' 's/cask "soundsource"/cask "soundsource@5"/' "$TARGET_PATH"
fi

# 3. Now safely run your Brewfile bundle
brew bundle
