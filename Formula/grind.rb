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
      url "https://github.com/fwilhe2/grind/releases/download/v0.12.3/grind-v0.12.3-aarch64-apple-darwin.tar.gz"
      sha256 "bba71a648c5ef6f43cfc186438e22cd3d84f6ae2f7004e5f6607bb881712f0ff"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.12.3/grind-v0.12.3-x86_64-apple-darwin.tar.gz"
      sha256 "d62bf4063ed219ef145672180a54ffff0a5294c1f15bb65eef6641994a8688d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.12.3/grind-v0.12.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "db2916f12ce030b7b53472f2fe8981b611755f46b15c5cbcef53fbf632f5b634"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.12.3/grind-v0.12.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9073c05f0072da7e853f65675095bb03264d57f5b7816b792027ce982f2e79bb"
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
