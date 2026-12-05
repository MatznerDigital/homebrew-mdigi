cask "presenton" do
  version "0.9.12-beta"
  sha256 :no_check

  #url "https://download.presenton.ai/#{version}/Presenton-#{version}.dmg"
  url "https://github.com{version}/Presenton-#{version}.dmg",
      verified: "https://github.com"
  name "Presenton"
  desc "AI presentation generator"
  homepage "https://presenton.ai/"

  livecheck do
    url "https://github.com"
    regex(/electron-v?(\d+(?:\.\d+)+(?:-[a-z0-9]+)?)/i)
    strategy :github_latest
  end

  depends_on :macos

  app "Presenton.app"
  
  livecheck do
    url "https://github.com"
    regex(/electron-v?(\d+(?:\.\d+)+(?:-[a-z0-9]+)?)/i)
    strategy :github_releases
  end

  zap trash: [
    "~/Library/Application Support/Presenton",
    "~/Library/Preferences/ai.presenton.app.plist",
    "~/Library/Saved Application State/ai.presenton.app.savedState",
  ]
end
