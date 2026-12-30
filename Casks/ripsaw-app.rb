cask "ripsaw-app" do
  version "0.5.11"
  sha256 "ebd1dfce523ba892c88359379df62fea8c1bea185fc48cd89a17e92b575a2e06"

  url "https://github.com/shreeve/ripsaw/releases/download/v#{version}/Ripsaw.dmg"
  name "Ripsaw"
  desc "Shared CPU budget for builds, tests and AI coding agents"
  homepage "https://github.com/shreeve/ripsaw"

  livecheck do
    url "https://github.com/shreeve/ripsaw/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Ripsaw.app"
  binary "#{appdir}/Ripsaw.app/Contents/Helpers/ripsaw"

  zap trash: [
    "~/Library/Caches/com.shreeve.ripsaw",
    "~/Library/HTTPStorages/com.shreeve.ripsaw",
    "~/Library/Preferences/com.shreeve.ripsaw.plist",
  ]
end
