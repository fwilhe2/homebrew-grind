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
      url "https://github.com/fwilhe2/grind/releases/download/v0.11.0/grind-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "36a5fff2dc38dfd003ba76788bf01810f432e2943666dabffa00b86de4be8dcb"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.11.0/grind-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "af28b6681cb9b5ec675871763718fb31a959cebfc1d80e382a3cbc56af8abf9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.11.0/grind-v0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce1de346601be5b9c6181eb07017c82f00c7781193e1eaf61bbc78af838089be"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.11.0/grind-v0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8a750cd7081248fdb83694a368f4d4fcfa972ed6ba6c238aa42e3653731f7b98"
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
