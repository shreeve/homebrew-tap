cask "ripsaw-app" do
  version "0.5.10"
  sha256 "3f0be81cbadd7516bc2752501a7f8e2874fdaf3a8b1dcece947ea4cf1cee08c9"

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
