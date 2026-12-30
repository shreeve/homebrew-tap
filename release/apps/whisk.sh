name=Whisk
repo=shreeve/whisk
checkout=whisk
cask=whisk-app
min_macos=27.0
keep='your settings'
command_path=Contents/MacOS/whisk
# Whisk 0.4.3 and earlier refuse a feed not signed with the key they shipped with. Drop this, and
# the key, once hardly any are left. Later versions do not look at the feed's own signature.
feed_key=ed25519

stamped=(Cargo.toml Cargo.lock)
stamp() {
    VERSION="$version" perl -0pi -e 's/^version = "[^"]*"/version = "$ENV{VERSION}"/m' Cargo.toml
    VERSION="$version" perl -0pi -e 's/(name = "whisk"\nversion = ")[^"]*/$1$ENV{VERSION}/' Cargo.lock
}
build() {
    CODESIGN_IDENTITY="$identity" macos/Scripts/build-app.sh --release >&2
    echo dist/Whisk.app
}
public_key() { plutil -extract SUPublicEDKey raw macos/Resources/Info.plist; }
sparkle_bin() {
    swift package --package-path macos resolve >/dev/null 2>&1
    echo "$PWD/macos/.build/artifacts/sparkle/Sparkle/bin"
}
