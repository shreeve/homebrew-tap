cask "whisk" do
  version "0.2.2"
  sha256 "d7f6c292e907a43a66791303496a60d028c0359e3384b5192773ee0c3def41f4"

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
