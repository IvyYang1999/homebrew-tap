cask "transparent" do
  version "0.5.5"
  sha256 "ce7699f25ec1510134bba38b74033c5acf54438df3d6810709530fedb73251ad"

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
