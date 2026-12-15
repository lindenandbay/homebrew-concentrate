cask "concentrate" do
  version "1.0.0"
  sha256 "47a4289403d678647f8e41f80e5191ffd28e13262e714741fbf7cecc90a84fdc"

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
