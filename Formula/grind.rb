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
      url "https://github.com/fwilhe2/grind/releases/download/v0.12.0/grind-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "e07f8097afb717f6c2d149ad3b136429a2abf64f481cb3101f5b70deb2fef05a"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.12.0/grind-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "074b7fb676573ae064113db619a7566cac486b527f0ef4c26c2615fad51c056e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwilhe2/grind/releases/download/v0.12.0/grind-v0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5caa86bd579233178c8b461092acb629c6a2e9d3360ed61dc3a6edfcd15b4b90"
    end
    on_intel do
      url "https://github.com/fwilhe2/grind/releases/download/v0.12.0/grind-v0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a38ac89d98873a6eb08797bce0723b93f4ec9a07fa1921ab32abc92b328698e5"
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
