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
      url "https://github.com/fwilhe2/grind/releases/download/v0.8.0/grind-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "20cb9a44fb606a1bfc46744e87e391f92e7bb6370598411529425b1119ad6b74"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.8.0/grind-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "0c2efd07e53f5406514f2bccd889c9fbd55f4313619d8c1545250411fd7115fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.8.0/grind-v0.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fa32b4271fbb18ca236f14aa9fcc118344adb65af2ccd94733e6f98a429082b7"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.8.0/grind-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "151fab3311cefe87ee18844163242d6cedf696bee7470b4589c4a5bb20893aad"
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
