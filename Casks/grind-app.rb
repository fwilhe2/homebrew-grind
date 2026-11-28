# Grind.app, the spreadsheet and the word processor, from the release's disk image. Written by
# update.sh.
cask "grind-app" do
  version "0.2.0"
  sha256 "1d6d919fed9611fe62c57b0ad3fa75a7d6ead36e41da6c119f9d80440b19a7ba"

  url "https://github.com/fwilhe2/grind/releases/download/v#{version}/Grind-#{version}.dmg"
  name "Grind"
  desc "ODF-native office suite: spreadsheets and text documents"
  homepage "https://github.com/fwilhe2/grind"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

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
