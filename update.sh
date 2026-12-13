#!/usr/bin/env bash
# update.sh [X.Y.Z]: write Formula/grind.rb and Casks/grind-app.rb for that grind release, or
# for the latest one. The checksums are the release's own .sha256 files; the disk image has
# none, so it is downloaded and summed.

set -euo pipefail

repo=fwilhe2/grind
version="${1:-}"
if [[ -z "${version}" ]]
then
  # Where releases/latest redirects to, not the API, whose limit for anonymous requests is shared
  # by everything on a runner's address.
  latest="$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/${repo}/releases/latest")"
  version="$(sed -n 's|^.*/releases/tag/v||p' <<<"${latest}")"
fi
if [[ -z "${version}" ]]
then
  echo "update.sh: no latest release of ${repo}" >&2
  exit 1
fi
base="https://github.com/${repo}/releases/download/v${version}"

# sum TARGET: set checksum to the sha256 of TARGET's archive. It assigns rather than prints, so
# that it is not called inside $(...), where bash would ignore set -e and a failed download
# would leave an empty checksum.
sum()
{
  local line
  line="$(curl -fsSL "${base}/grind-v${version}-$1.sha256")"
  checksum="${line%% *}"
}
mac_arm="${base}/grind-v${version}-aarch64-apple-darwin.tar.gz"
sum aarch64-apple-darwin
mac_arm_sum="${checksum}"
mac_intel="${base}/grind-v${version}-x86_64-apple-darwin.tar.gz"
sum x86_64-apple-darwin
mac_intel_sum="${checksum}"
linux_arm="${base}/grind-v${version}-aarch64-unknown-linux-musl.tar.gz"
sum aarch64-unknown-linux-musl
linux_arm_sum="${checksum}"
linux_intel="${base}/grind-v${version}-x86_64-unknown-linux-musl.tar.gz"
sum x86_64-unknown-linux-musl
linux_intel_sum="${checksum}"

dmg="$(mktemp)"
trap 'rm -f "${dmg}"' EXIT
curl -fsSL -o "${dmg}" "${base}/Grind-${version}.dmg"
dmg_line="$(sha256sum "${dmg}")"
dmg_sum="${dmg_line%% *}"

here="$(dirname "$0")"
cd "${here}"
mkdir -p Formula Casks

cat >Formula/grind.rb <<EOF
# The \`grind\` command and \`grind-tui\`, from the release archives. Written by update.sh.
class Grind < Formula
  desc "ODF-native office suite for the command-line and the terminal"
  homepage "https://github.com/${repo}"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "${mac_arm}"
      sha256 "${mac_arm_sum}"
    end
    on_intel do
      url "${mac_intel}"
      sha256 "${mac_intel_sum}"
    end
  end

  on_linux do
    on_arm do
      url "${linux_arm}"
      sha256 "${linux_arm_sum}"
    end
    on_intel do
      url "${linux_intel}"
      sha256 "${linux_intel_sum}"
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
EOF

cat >Casks/grind-app.rb <<EOF
# Grind.app, the spreadsheet and the word processor, from the release's disk image. Written by
# update.sh.
cask "grind-app" do
  version "${version}"
  sha256 "${dmg_sum}"

  url "https://github.com/${repo}/releases/download/v#{version}/Grind-#{version}.dmg"
  name "Grind"
  desc "ODF-native office suite: spreadsheets and text documents"
  homepage "https://github.com/${repo}"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Grind.app"

  zap trash: [
    "~/Library/Preferences/io.github.fwilhe2.Grind.plist",
    "~/Library/Saved Application State/io.github.fwilhe2.Grind.savedState",
  ]

  caveats <<~EOS
    Grind is not notarized, so macOS refuses to open it the first time.
    Open System Settings > Privacy & Security and choose "Open Anyway".
  EOS
end
EOF

echo "grind ${version}"
