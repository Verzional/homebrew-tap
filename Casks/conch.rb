cask "conch" do
  version "1.0.0"
  sha256 "37e55b385a0abf2c41264cc46d9a66316fc949f07ee93165b72120224d82dd75"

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
