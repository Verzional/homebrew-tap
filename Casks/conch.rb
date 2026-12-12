cask "conch" do
  version "1.0.2"
  sha256 "d38fedd0396a4e2998fef68f9345ded7280bdcf22288818c4a427e74bb6fd1d2"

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
