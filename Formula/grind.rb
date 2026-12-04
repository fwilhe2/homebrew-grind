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
      url "https://github.com/fwilhe2/grind/releases/download/v0.4.2/grind-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "9f9eb2201cef970759b2f236855387d58d6cdd060cecd373a3e94cac6b8ab064"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.4.2/grind-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "b4865e3d426fb4c41509daefb59f06e0b1e7d46486cfadb1e0fb4484482a81ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.4.2/grind-v0.4.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "38de757ef130160dcb52ee05529c736758e5bda91aacfbe9b5b62c3c1add6c4d"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.4.2/grind-v0.4.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "817ac8071846882cee78d9a5a4f42d65556a463cc562d7e3d7b03d503ff17e3e"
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
