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
      url "https://github.com/fwilhe2/grind/releases/download/v0.5.1/grind-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "ef7d7babc48e2cb7ab2091499f549b5185ae1d04fb9acb66e57a9fc83cda6467"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.5.1/grind-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "c9ac1367a664a01a0e9e75667d5df989f723301e3fa0525e647c8f15d18f6e73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.5.1/grind-v0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d05f58012c1c59d10d3d85d106319e9343a64b128e80925101cb02eaf54f15f7"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.5.1/grind-v0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a1b7616d014ba664a0b1e214c37a2c8742db6c664c6d725a8cf9091f519a3972"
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
