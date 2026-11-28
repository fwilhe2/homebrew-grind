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
      url "https://github.com/fwilhe2/grind/releases/download/v0.2.0/grind-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "e77db6d2502bd701f460fc7dcbada9193ae9b602ffc82caab8ab24746951f0b2"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.2.0/grind-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "7f8b9f5c23e75a15b9437ba62287b72794e02c3adfc5f03f6f22ec2a96726d7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.2.0/grind-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b12b458d743159a0a3e07b7e15adef9083bcae573890ea7d84ce1bc9f582ccd6"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.2.0/grind-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb8ce870f2419b50eabd8ac104492cdac0a9248c7c77a07b132e95707845e974"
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
