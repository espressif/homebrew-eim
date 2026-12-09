cask "eim-gui" do
  version "0.23.3"

  on_intel do
    url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.3/eim-gui-macos-x64.dmg"
    sha256 "1092ab9cbfb7680448d13955f8e9418a3fff67d81a44319dc71ff470e80f0b8b"
  end
  on_arm do
    url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.3/eim-gui-macos-aarch64.dmg"
    sha256 "13c0165ea1f0f620b8107af02275b6e7fe52ed7c468f78ee1a3d177404011a98"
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
