name=Transfer
repo=shreeve/transfer
checkout=transfer
cask=transfer-sftp
min_macos=27.0
keep='your servers, Live files and settings'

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
