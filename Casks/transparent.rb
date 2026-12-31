cask "transparent" do
  version "0.5.13"
  sha256 "7f0b0b53fc1365308aca89ba737999e0a7f5f884049e0e1f37f310d872c057bb"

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
