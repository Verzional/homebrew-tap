cask "conch" do
  version "1.0.1"
  sha256 "61f04175de6d92fedf0136c491a367b09ffede664607abc47c093e0930779c46"

  url "https://github.com/Verzional/conch/releases/download/v#{version}/Conch.dmg"
  name "Conch"
  desc "Minimalistic native macOS developer terminal built with SwiftUI and libghostty"
  homepage "https://github.com/Verzional/conch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "Conch.app"

  zap trash: [
    "~/Library/Application Support/Conch",
    "~/.config/conch",
  ]
end
