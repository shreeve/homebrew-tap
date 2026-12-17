cask "whisk" do
  version "0.2.0"
  sha256 "d03f5416e7239208b8ec862b19984aeb59a981b2230d3166c5f3fd54a7b364cd"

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
