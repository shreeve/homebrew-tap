name=Shotts
repo=shreeve/shotts
checkout=shotts
cask=shotts
min_macos=14.0
keep='your settings'
command_path=Contents/Helpers/shotts

plist=Support/Info.plist
stamped=("$plist" website/dist)
stamp() {
    plutil -replace CFBundleShortVersionString -string "$version" "$plist"
    plutil -replace CFBundleVersion -string "$version" "$plist"
    VERSION="$version" website/build.sh >/dev/null   # the site names the release and deploys on push
}
build() { CONFIG=release SIGN="$identity" Scripts/package-app.sh; }
public_key() { plutil -extract SUPublicEDKey raw "$plist"; }
sparkle_bin() {
    swift package resolve >/dev/null 2>&1
    echo "$PWD/.build/artifacts/sparkle/Sparkle/bin"
}
