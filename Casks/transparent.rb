cask "transparent" do
  version "0.5.7"
  sha256 "530af8a3ab0dd4d3c6df2d9ff0111205895f8be4151a9b77f36db8a111b5c1a0"

  url "https://transparent.vision/downloads/Transparent-#{version}.dmg"
  name "Transparent"
  desc "Glass pane that translates the text of whatever app is under it"
  homepage "https://transparent.vision/"

  livecheck do
    url "https://transparent.vision/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Transparent.app"

  zap trash: [
    "~/Library/Application Support/Transparent",
    "~/Library/Caches/com.darkconstant.transparent",
    "~/Library/HTTPStorages/com.darkconstant.transparent",
    "~/Library/Logs/Transparent*.log",
    "~/Library/Preferences/com.darkconstant.transparent.plist",
  ]
end
