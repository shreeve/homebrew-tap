cask "ripsaw-app" do
  version "0.5.13"
  sha256 "800bf6215f46066488fb8ea298d68c9100b46ababac7337cb69c50a4008826c9"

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
