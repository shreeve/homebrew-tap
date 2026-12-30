name=Lyte
repo=shreeve/lyte
checkout=lyte
cask=lyte
min_macos=15.0
keep='your settings and paired hosts'
helper=lyte-helperd

# make-app.sh writes the version into the bundle, so only the site has one to stamp.
stamped=(website/dist)
stamp() { VERSION="$version" website/build.sh >/dev/null; }   # it names the release and deploys on push
build() {
    local app="$PWD/.build/release-app/Lyte.app"
    rm -rf "${app%/*}" && mkdir -p "${app%/*}" \
        && LYTE_RELEASE_VERSION="$version" LYTE_SIGNING_IDENTITY="$identity" LYTE_APP_DESTINATION="$app" \
            Scripts/make-app.sh release >&2 \
        && echo "$app"
}
public_key() { tr -d '[:space:]' < Client/Updates/sparkle-public-key.txt; }
sparkle_bin() {
    swift package --package-path Client --scratch-path .build resolve >/dev/null 2>&1
    echo "$PWD/.build/artifacts/sparkle/Sparkle/bin"
}
