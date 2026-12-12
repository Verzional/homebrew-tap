cask "conch" do
  version "1.0.0"
  sha256 "00eebda41ffaacfd7c35161c6e59292967b64ae23b71c1f22cdfc3e959a4c87b"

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
