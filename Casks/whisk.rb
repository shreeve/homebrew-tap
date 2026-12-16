cask "whisk" do
  version "0.1.0"
  sha256 "16b8a583fd882ab1c75bcd0d18434bd204e07aff807b9380502ddd9c9f1682ba"

  url "https://github.com/shreeve/whisk/releases/download/v#{version}/Whisk-#{version}.zip"
  name "Whisk"
  desc "Fast file transfers over SSH and direct TLS"
  homepage "https://github.com/shreeve/whisk"

  livecheck do
    url "https://github.com/shreeve/whisk/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Whisk.app"
  binary "#{appdir}/Whisk.app/Contents/MacOS/whisk"

  zap trash: [
    "~/Library/Caches/com.github.shreeve.whisk",
    "~/Library/HTTPStorages/com.github.shreeve.whisk",
    "~/Library/Preferences/com.github.shreeve.whisk.plist",
  ]
end
