cask "loxone-config" do
  version "17.04.12.21"
  sha256 "087cf689d817c9403f00f94777b0e37b7885d84e7d2bcb4ed1976a2d0894ca5d"

  url "https://updatefiles.loxone.com/LoxConfig/macos/LoxoneConfig_#{version.no_dots}.dmg"
  name "Loxone Config"
  desc "Konfigurationssoftware für Loxone Smart Home & Gebäudeautomation"
  homepage "https://www.loxone.com/"

  depends_on macos: ">= :sonoma"

  app "Loxone Config.app"

  zap trash: [
    "~/Library/Application Support/Loxone",
    "~/Library/Preferences/com.loxone.LoxoneConfig.plist",
    "~/Library/Saved Application State/com.loxone.LoxoneConfig.savedState",
  ]

  caveats <<~EOS
  Systemvoraussetzungen:
  - macOS 14.4 oder höher
  - GPU mit Unterstützung für OpenGL 4.5 / DirectX 11 (bzw. Apple Silicon / Metal-kompatible Grafik)
  EOS
end
