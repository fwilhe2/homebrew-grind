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
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.0/grind-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "dcd749bc69878948b8923e55636912c6802f1585bb55ceee86f68ddec9ba89ab"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.0/grind-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "5c15a623bff9cee353f34e110352eec6ba41c2c2ea90edd66eaff93a7391f870"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.0/grind-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8744be30303f62c2a17641c3c1e9a4c5dd508166d94b99e0c71b3ceea558fe30"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.0/grind-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5683c4e6a33e6caf907a06829d9ea6bd74a4ee96c754a82e44689df21dd73821"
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
