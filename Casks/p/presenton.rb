cask "presenton" do
  version "0.9.12-beta"
  sha256 "82fbc4415186bf044fb4f5a0e2dcee60f12c7bfd23f9639cc6a1b2bb3ccba18e"
  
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
