#!/bin/bash

set -euo pipefail

TAP="homebrew/local"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BREWFILE="${1:-${SCRIPT_DIR}/Brewfile}"

if ! brew tap | grep -qx "$TAP"; then
  brew tap-new "$TAP" --quiet
fi

CASK_DIR="$(brew --repository "$TAP")/Casks"
CASK_PATH="${CASK_DIR}/soundsource@5.rb"

mkdir -p "$CASK_DIR"
cat > "$CASK_PATH" <<'RUBY'
cask "soundsource@5" do
  version "5.9.0"
  sha256 "b98da1624bf16cbfa1d7b1f0c5a5f1e22afbe640c5a321ade6bef37f9864f75c"

  url "https://rogueamoeba.com/legacy/downloads/SoundSource-590.zip"
  name "SoundSource"
  desc "Sound and audio controller"
  homepage "https://rogueamoeba.com/soundsource/"

  auto_updates true
  conflicts_with cask: "soundsource"
  depends_on macos: ">= :sonoma"

  app "SoundSource.app"

  uninstall quit: "com.rogueamoeba.soundsource"

  zap trash: [
    "~/Library/Application Support/SoundSource",
    "~/Library/Caches/com.rogueamoeba.soundsource",
    "~/Library/HTTPStorages/com.rogueamoeba.soundsource",
    "~/Library/Preferences/com.rogueamoeba.soundsource.plist",
    "~/Library/WebKit/com.rogueamoeba.soundsource",
  ]
end
RUBY

brew bundle --file="$BREWFILE"
