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
      url "https://github.com/fwilhe2/grind/releases/download/v0.11.2/grind-v0.11.2-aarch64-apple-darwin.tar.gz"
      sha256 "5ec42b5aeb5582efec79f0729d8c85791c90c404a22f0bee85a44765a283e5c8"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.11.2/grind-v0.11.2-x86_64-apple-darwin.tar.gz"
      sha256 "e1ca78fa5ef9a3666c61baeda6b8c7fc032083548ef65b929f6be6a784804242"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.11.2/grind-v0.11.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1cbe29ad6ca292f6daa0edfdb69b9da5c6d788fe7422e4db88117923d5ae0c08"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.11.2/grind-v0.11.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "49f85254d6078f6d099f8a76a1793d635f2fe836684c2748493f42e8c69233c0"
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
