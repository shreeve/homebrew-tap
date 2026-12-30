cask "ripsaw-app" do
  version "0.5.12"
  sha256 "103758670415891952ddb559e33dbc1bf755a02e2d85e2ef2068c5e8275e5a4f"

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
