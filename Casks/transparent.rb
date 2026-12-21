cask "transparent" do
  version "0.5.6"
  sha256 "b6d4cb06e21942972b3071d71f29d8f120b32d1eb0f64394099b0d7a476cefd9"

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
