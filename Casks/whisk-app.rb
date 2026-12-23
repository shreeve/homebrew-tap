cask "whisk-app" do
  version "0.4.2"
  sha256 "13fb0ef9bcb04d1a6d8f68fe2e684750e940ec382fc74b5524735f5cf301e1ca"

  url "https://github.com/shreeve/whisk/releases/download/v#{version}/Whisk-#{version}.zip"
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
