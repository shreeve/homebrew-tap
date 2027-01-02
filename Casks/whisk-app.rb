cask "whisk-app" do
  version "0.5.1"
  sha256 "eb482240e6ed329b539efe9939c4db348fee75313a6f628524e9cebd96f0778a"

  url "https://github.com/shreeve/whisk/releases/download/v#{version}/Whisk.dmg"
  name "Whisk"
  desc "Copy and sync folders side by side, over SSH, or over Thunderbolt"
  homepage "https://github.com/shreeve/whisk"

  livecheck do
    url "https://github.com/shreeve/whisk/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Whisk.app"
  binary "#{appdir}/Whisk.app/Contents/MacOS/whisk"

  zap trash: [
    "~/Library/Caches/com.github.shreeve.whisk",
    "~/Library/HTTPStorages/com.github.shreeve.whisk",
    "~/Library/Preferences/com.github.shreeve.whisk.plist",
  ]
end
