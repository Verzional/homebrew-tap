cask "conch" do
  version "1.0.1"
  sha256 "25baf937e166229cac72081c1cc005eeaf6568a0afc3bb53123d84b611b9cd9e"

  url "https://github.com/Verzional/conch/releases/download/v#{version}/Conch.dmg"
  name "Conch"
  desc "Minimalistic native macOS developer terminal built with SwiftUI and libghostty"
  homepage "https://github.com/Verzional/conch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Conch.app"

  zap trash: [
    "~/Library/Application Support/Conch",
    "~/.config/conch",
  ]
end
