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
      url "https://github.com/fwilhe2/grind/releases/download/v0.4.1/grind-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "9cd65a82b1c9a82b9644d4e3efa9b92bb09b41cef0d014d20f50deca26eb6253"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.4.1/grind-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "ec1329176d92e89f7fd1e849bffa26b3f1a6e55c3859f95311d18e2af0235c04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.4.1/grind-v0.4.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a12e32d0a1a33ee9d2152aedb82f5a7b13954ef368639fff0054b634aec9d52c"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.4.1/grind-v0.4.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fa10ced34adc27ba6e36b86c7d716214784e92bd3ce8ef6850e51b4fc5797df0"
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
