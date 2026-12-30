cask "ripsaw-app" do
  version "0.5.9"
  sha256 "43191aec5d2e7ba429c88e99d70af42098619a45f13aec62ca56293f6ea54d6d"

  url "https://github.com/shreeve/ripsaw/releases/download/v#{version}/Ripsaw-v#{version}.zip"
  name "Ripsaw"
  desc "Dashboard for Ripsaw's shared CPU budget, local and over SSH"
  homepage "https://github.com/shreeve/ripsaw"

  livecheck do
    url "https://github.com/shreeve/ripsaw/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on formula: "shreeve/tap/ripsaw"
  depends_on macos: :sonoma

  app "Ripsaw.app"

  zap trash: [
    "~/Library/Caches/com.shreeve.ripsaw",
    "~/Library/HTTPStorages/com.shreeve.ripsaw",
    "~/Library/Preferences/com.shreeve.ripsaw.plist",
  ]
end
