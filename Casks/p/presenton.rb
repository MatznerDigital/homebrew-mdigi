cask "presenton" do
  version "0.9.13-beta"
  sha256 "42907411ea18355f9f931635d000468af79dc1423756069f17d86252af1391f7"
  
  url "https://github.com/presenton/presenton/releases/download/electron-v#{version}/Presenton-#{version}.dmg"
  name "Presenton"
  desc "AI presentation generator"
  homepage "https://presenton.ai"

  livecheck do
    url "https://github.com/presenton/presenton"
    regex(/electron-v?(\d+(?:\.\d+)+(?:-[a-z0-9]+)?)/i)
    strategy :github_releases
  end

  depends_on :macos

  app "Presenton.app"

  zap trash: [
    "~/Library/Application Support/Presenton",
    "~/Library/Preferences/ai.presenton.app.plist",
    "~/Library/Saved Application State/ai.presenton.app.savedState",
  ]
end
