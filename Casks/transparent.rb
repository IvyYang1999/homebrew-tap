cask "transparent" do
  version "0.5.11"
  sha256 "36ed5a9fe494271c6695130cf587db03eae639ed6853eb64d29cb194a0ee8d10"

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
