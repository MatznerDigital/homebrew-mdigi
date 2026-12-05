cask "presenton" do
  version "0.9.12-beta"
  sha256 "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  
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
