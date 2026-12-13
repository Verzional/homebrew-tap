cask "conch" do
  version "1.0.4"
  sha256 "bb9695ef8a98f9e9daf1b76fcc6cc84dc6e266cc6f5b8ba5510202abbd337ba9"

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
  ]
end
