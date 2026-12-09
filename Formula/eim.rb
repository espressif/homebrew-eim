# typed: false
# frozen_string_literal: true

class Eim < Formula
  desc "ESP-IDF Installation Manager - CLI tool for setting up ESP-IDF development environment"
  homepage "https://github.com/espressif/idf-im-ui"
  version "0.23.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.3/eim-cli-macos-x64.zip"
      sha256 "114d55f2352032a13ec8f89e3e7ae18570433da0a9ec1f0460217a46d9fc824b"
    end
    on_arm do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.3/eim-cli-macos-aarch64.zip"
      sha256 "9a2bcdb83d721bd0bb00e0b0bf9944745c2306b401353bb6dbe9facb507cb60f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.3/eim-cli-linux-x64.zip"
      sha256 "2eef9bc9f35bff67d38938a548430bc6f129f954bb057d968d6bf6ccf1eeca34"
    end
    on_arm do
      url "https://github.com/espressif/idf-im-ui/releases/download/v0.23.3/eim-cli-linux-aarch64.zip"
      sha256 "405914c00087b55f02e6fbff31a1f85289447a09b9a52649bb80bd671324272c"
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
