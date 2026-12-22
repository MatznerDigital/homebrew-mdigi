cask "loxone-config" do
  version "17.04.12.21"
  sha256 "087cf689d817c9403f00f94777b0e37b7885d84e7d2bcb4ed1976a2d0894ca5d"

  url "https://updatefiles.loxone.com/LoxConfig/macos/LoxoneConfig_#{version.no_dots}.dmg"
  name "Loxone Config"
  desc "Konfigurationssoftware für Loxone Smart Home & Gebäudeautomation"
  homepage "https://www.loxone.com/"

  app "Loxone Config.app"

  zap trash: [
    "~/Library/Application Support/Loxone",
    "~/Library/Preferences/com.loxone.LoxoneConfig.plist",
    "~/Library/Saved Application State/com.loxone.LoxoneConfig.savedState",
  ]
end
