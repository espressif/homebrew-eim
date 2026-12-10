# typed: false
# frozen_string_literal: true

class Eim < Formula
  desc "ESP-IDF Installation Manager - CLI tool for setting up ESP-IDF development environment"
  homepage "https://github.com/espressif/idf-im-ui"
  version "0.23.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.4/eim-cli-macos-x64.zip"
      sha256 "b81dd2c83782fd7c2ae7a8381e681f000c0bdc779d81f1e0a6c97825957f136c"
    end
    on_arm do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.4/eim-cli-macos-aarch64.zip"
      sha256 "67ba0397911d593f6dcd84b8fe53127be9d2efc2c7e924edc0713291aef8c364"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.4/eim-cli-linux-x64.zip"
      sha256 "11a6ade5ef9e2f4635389175942ade0541404a6da146979a6540303f4d2c0467"
    end
    on_arm do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.4/eim-cli-linux-aarch64.zip"
      sha256 "805feb15de291a9db6dc184f985e99d397fafc0cc237b07db837b3d59688168c"
    end
    # Homebrew on Linux (Linuxbrew) doesn't support ARMv7 at all, so ARMv7 is not considered here
  end

  # DFU utility for flashing
  depends_on "dfu-util"

  # ESP-IDF requires Python 3.10-3.15. We install python@3.12 as default.
  # If user already has python@3.12, Homebrew won't reinstall it.
  depends_on "python"

  def install
    # Linux archives ship the binary under a versioned name (eim_vX.Y.Z)
    # with a plain "eim" symlink next to it; install the real file.
    real_binary = Dir["eim_*"].first || "eim"
    bin.install real_binary => "eim"
    generate_completions_from_executable(bin/"eim", "completions")
  end

  def caveats
    <<~EOS
      ESP-IDF Installation Manager (EIM) has been installed.

      Shell completions have been installed.
      They will be available in new terminal sessions.
      If they don't work immediately, restart your shell, e.g.:
        exec zsh # in zsh

      Run 'eim' to install ESP-IDF.
    EOS
  end

  test do
    assert_match "eim", shell_output("#{bin}/eim --version")
  end
end
