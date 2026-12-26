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
      url "https://github.com/fwilhe2/grind/releases/download/v0.10.0/grind-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "022b4ea93dc2a63fd6c9b984d62ff5d66c147073d7298392314800f60a8c8496"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.10.0/grind-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "cbc256f9b42deea4fc3fe525bb4a5fe1ad393298b837e7fdc49fc5ca5e2c7349"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.10.0/grind-v0.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0f67b8a9529ffa7ff5cc25df9925e3fe1a5e1a5577419d21c8f8aff3ad37326d"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.10.0/grind-v0.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9d79b746fce0e6782f29acd9f70ee2c4696199ce5f068aeb834c235fb4242d3b"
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
