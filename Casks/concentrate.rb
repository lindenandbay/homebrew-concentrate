cask "concentrate" do
  version "1.0.1"
  sha256 "3f054b8abf6301b2443943f7f78d483edb82b1a9eff67438f3882c465f9b861d"

  url "https://heyconcentrate.com/download/releases/Concentrate-#{version}.dmg"
  name "Concentrate"
  desc "Focus timer and day planner"
  homepage "https://heyconcentrate.com/"

  livecheck do
    url "https://heyconcentrate.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Concentrate.app"
  binary "#{appdir}/Concentrate.app/Contents/Helpers/concentrate"

  zap trash: [
    "~/Library/Application Support/*/NativeMessagingHosts/com.lindenandbay.concentrate.json",
    "~/Library/Application Support/Concentrate",
    "~/Library/Caches/com.lindenandbay.Concentrate",
    "~/Library/HTTPStorages/com.lindenandbay.Concentrate",
    "~/Library/Preferences/com.lindenandbay.Concentrate.plist",
  ]
end
