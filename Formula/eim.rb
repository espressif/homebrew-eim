# typed: false
# frozen_string_literal: true

class Eim < Formula
  desc "ESP-IDF Installation Manager - CLI tool for setting up ESP-IDF development environment"
  homepage "https://github.com/espressif/idf-im-ui"
  version "0.23.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.2/eim-cli-macos-x64.zip"
      sha256 "0051ec5dbc784994a0c5df50f2fcd214407f2c0c8e61cb91b268d8e149a96d82"
    end
    on_arm do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.2/eim-cli-macos-aarch64.zip"
      sha256 "b5380ea817371846d50a7ec25c5453b2a915e84a89b3c41b0b13665868b02bde"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.2/eim-cli-linux-x64.zip"
      sha256 "fcc851d857e981cc2f28c0116bdc194f47130edb1c5d73f94c3cfb3b92526a77"
    end
    on_arm do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.2/eim-cli-linux-aarch64.zip"
      sha256 "ec184bce8953e72bda900fbaa3211aebf3e8c4ec2bfe12dae3fa611a730e2c89"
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
