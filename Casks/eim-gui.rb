cask "eim-gui" do
  version "0.23.2"

  on_intel do
    url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.2/eim-gui-macos-x64.dmg"
    sha256 "716ec6f05233a5578bebdc96ea8bbf3fa21d8e8486df3084b91d6b4f9c70d1eb"
  end
  on_arm do
    url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.2/eim-gui-macos-aarch64.dmg"
    sha256 "2677e47a1ff19a58e082cad155e3489f093a07c4e101c44f0c4aa16db83177b4"
  end

  name "ESP-IDF Installation Manager"
  desc "GUI application for installing and managing ESP-IDF development environment"
  homepage "https://github.com/espressif/idf-im-ui"

  app "eim.app"

  # The GUI binary is CLI-capable (invoked as `eim <command>`), but a
  # cask only installs the .app bundle by default — nothing lands on
  # PATH unless we say so explicitly. This symlinks the executable
  # embedded in the bundle into $(brew --prefix)/bin, so GUI users
  # get the same `eim` command CLI-only users get, without needing
  # to separately `brew install eim`.
  binary "#{appdir}/eim.app/Contents/MacOS/eim"

  caveats <<~EOS
    ESP-IDF Installation Manager (EIM) has been installed.

    The `eim` command is now also available in your terminal.

    IMPORTANT: ESP-IDF requires Python 3.10, 3.11, 3.12, 3.13, 3.14 or 3.15.

    If you don't have a compatible Python version, install one with:
      brew install python

    For QEMU emulation support, you may also need:
      brew install libgcrypt glib pixman sdl2 libslirp dfu-util
  EOS

  zap trash: [
    "~/Library/Application Support/com.espressif.eim",
    "~/Library/Caches/com.espressif.eim",
    "~/Library/Preferences/com.espressif.eim.plist",
    "~/Library/Saved Application State/com.espressif.eim.savedState",
  ]
end
