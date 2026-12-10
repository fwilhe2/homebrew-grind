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
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.1/grind-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "15c7daca00b8e93989d4902643309c10be9746c6f50618edb06dc12107fa7391"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.1/grind-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "0e808f845ea1bbe25132879a60acf4622739e8b424ba48410f747f18c7219017"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.1/grind-v0.6.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e0c5eaefd508ad422a39e522dd4f08e7610206896892ed810f5c506dffc32d3c"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.1/grind-v0.6.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b84b8f8a2950d09b89c115cc55c063b6ce6f041fe432fb35aad7a5f1710fe72"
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
