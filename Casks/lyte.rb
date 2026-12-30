cask "lyte" do
  version "0.7.2"
  sha256 "021707b96d0b5c8a94eaac87be065871cc3b00aab75720c0cd5c9414a0ed1ec1"

  url "https://github.com/shreeve/lyte/releases/download/v#{version}/Lyte.dmg"
  name "Lyte"
  desc "Low-latency remote desktop for a Linux host"
  homepage "https://github.com/shreeve/lyte"

  livecheck do
    url "https://github.com/shreeve/lyte/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Lyte.app"

  zap trash: [
    "~/Library/Application Support/Lyte",
    "~/Library/Caches/dev.shreeve.lyte",
    "~/Library/HTTPStorages/dev.shreeve.lyte",
    "~/Library/Preferences/dev.shreeve.lyte.plist",
  ]
end
