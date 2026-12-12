cask "conch" do
  version "1.0.3"
  sha256 "e918f4f230ce5871023c39f4666c3b40003a3ddc9e55da7c318f534a92467ec2"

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
