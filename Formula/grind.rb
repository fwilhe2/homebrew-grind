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
      url "https://github.com/fwilhe2/grind/releases/download/v0.3.0/grind-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "52b63d0ea5d275fdd5b59c85bb054c6575a3e4e098a531f4c026424adbf2df8a"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.3.0/grind-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "68aa0ffc04c286fc9d9dd3bee10ac30769d8f393319fd65a8e4c574399185f3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.3.0/grind-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f59395698e9e7620638be9a609b95c2955b3e23d3d62c0452567c3b97aee17f"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.3.0/grind-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ed6f6598a158b08568ff3c8f7ace06fda67c4ff6895ef42ee49d73ce2cfb8c61"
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
