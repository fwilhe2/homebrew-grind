# The `grind` command and `grind-tui`, from the release archives. Written by update.sh.
class Grind < Formula
  desc "ODF-native office suite for the command-line and the terminal"
  homepage "https://github.com/fwilhe2/grind"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.8.1/grind-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "90a4947499faf9a5bc9f2e706b7d71d366f5906026e803db1a54a3b2a6ed16fe"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.8.1/grind-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "bcd80ac5752a648506a5eb5a0d7d7665bf1b8b4f0695f08ddba2bfbfb1dd0f6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.8.1/grind-v0.8.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "18555e20ad0fdb659648b7d0c455ec1afc7c453d034727e146146a78a661618a"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.8.1/grind-v0.8.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f710f666c331ffd92e7104f074eecc96648bf0db41122e351b87e4391a4821b"
    end
  end

  def install
    bin.install "grind", "grind-tui"
  end

  test do
    assert_match "grind #{version} (release build)", shell_output("#{bin}/grind --version")
    assert_match "grind-tui #{version}", shell_output("#{bin}/grind-tui --version")
    system bin/"grind", "sheet", "new", testpath/"book.ods"
    system bin/"grind", "sheet", "set", testpath/"book.ods", "A1", "=6*7"
    assert_equal "42", shell_output("#{bin}/grind sheet get #{testpath}/book.ods A1").strip
  end
end
