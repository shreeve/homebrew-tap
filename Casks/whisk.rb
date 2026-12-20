cask "whisk" do
  version "0.3.0"
  sha256 "377c047690280c6f56e7072d4760a39e7855882015f2abe18eb57e7338692b61"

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
