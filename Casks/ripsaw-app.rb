cask "ripsaw-app" do
  version "0.5.17"
  sha256 "79d7ab04a08f16c414ad9b03e3081df7f803d1a97749ad2edf2765f7b2f018f9"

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
