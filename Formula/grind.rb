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
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.2/grind-v0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "7294230f3e1b2df59ad3ae345043d1961857b08b2246dc25fbf53e37723f3786"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.2/grind-v0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "219acaa60dc2a58c1c5b24dc4cd8b347c484077bfbd10cff842fdba7405ef075"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.2/grind-v0.6.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b9330514ddb42dee6c372a5f5174cc66b62f5eaf81eab8dafe416d83923a9218"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.6.2/grind-v0.6.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67202f17b7b480266aeee893e9690b79f0991dbb862220a48243db07928308f4"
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
