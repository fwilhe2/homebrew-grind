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
      url "https://github.com/fwilhe2/grind/releases/download/v0.7.0/grind-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "b4acc78729f7cbb5e9db0834da9fc88db67e494190ec1884994f587c9a08f954"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.7.0/grind-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "76872b224129741b5de2fe5dc62844b7338604b1f7d14475651c87ababf0c0fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.7.0/grind-v0.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6649d3b6d38637b1ec0ba2f76c435d591e0f933c29b95e68e1c00f67ee2c2051"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.7.0/grind-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b7a0f319c0d870c7380eeaeac195b2298946b4671206d7156aa4ff02b02c2712"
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
