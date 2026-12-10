cask "eim-gui" do
  version "0.23.4"

  on_intel do
    url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.4/eim-gui-macos-x64.dmg"
    sha256 "f6d47715ce31fa7736a3441a98abde5ed0097614b509069b4cd7b7d443d2e766"
  end
  on_arm do
    url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.4/eim-gui-macos-aarch64.dmg"
    sha256 "a4b086807857b27e8125db68af05e4a47e9a0c050fedfeeade7aa0e8f694ec8e"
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
