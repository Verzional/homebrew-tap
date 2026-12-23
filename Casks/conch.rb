cask "conch" do
  version "1.0.0"
  sha256 "84a3d92fb75e044e7316dc3c0c067b25f3904e1ec8a2c99b8d56b4be70426197"

  url "https://github.com/Verzional/conch/releases/download/v#{version}/Conch.dmg"
  name "Conch"
  desc "Workspace-based developer terminal powered by Ghostty"
  homepage "https://github.com/Verzional/conch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Conch.app"

  zap trash: [
    "~/.config/conch",
    "~/Library/Application Support/Conch",
    "~/Library/Caches/com.Verzional.Conch",
    "~/Library/Preferences/com.Verzional.Conch.plist",
  ]
end
