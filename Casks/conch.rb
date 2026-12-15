cask "conch" do
  version "1.2.0"
  sha256 "773f556dd92450c48ba2310e5bfa4d8e4a21471a1fd32c9bbc6f329416f26248"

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
