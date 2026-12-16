cask "pairsync" do
  version "0.10.1"
  sha256 "ff6554b5811243c0d01644c68ec7ef3b45b2b06f2f3cd7725ec6a10994ee7ea3"

  url "https://github.com/shreeve/pairsync/releases/download/v#{version}/PairSync-#{version}.dmg"
  name "PairSync"
  desc "Two-pane file sync with previews, undo and SSH support"
  homepage "https://github.com/shreeve/pairsync"

  livecheck do
    url "https://github.com/shreeve/pairsync/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on formula: "rsync"
  depends_on macos: :golden_gate

  app "PairSync.app"

  # Keep recovery copies in Application Support, even on uninstall --zap.
  zap trash: [
    "~/Library/Preferences/com.pairsync.app.plist",
    "~/Library/Saved Application State/com.pairsync.app.savedState",
  ]
end
