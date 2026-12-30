name=DuckTable
repo=shreeve/duckdb-harbor
checkout=duckdb-harbor
subdir=ducktable
cask=ducktable
min_macos=12.0
keep='your settings and your databases'
# The repository's tags without a prefix, and its latest release, are Harbor's.
tag_prefix=ducktable-v
feed_release=ducktable-updates

# The lockfile follows the version, and records Harbor's crates at theirs.
stamped=(Cargo.toml Cargo.lock)
stamp() {
    VERSION="$version" perl -0pi -e 's/^version = "[^"]*"/version = "$ENV{VERSION}"/m' Cargo.toml
    cargo update -q -w
}
build() { SIGN="$identity" scripts/macos-app.sh release | tail -1; }
public_key() { tr -d '[:space:]' < assets/sparkle-public-key.txt; }
# Every DuckTable release carries the newest stable Sparkle.
sparkle_bin() {
    local stable
    # shellcheck source=/dev/null
    source scripts/sparkle.sh
    stable=$(gh api repos/sparkle-project/Sparkle/releases/latest --jq .tag_name 2>/dev/null || true)
    [ -z "$stable" ] || [ "$stable" = "$sparkle_version" ] \
        || fail "Sparkle $stable is out; set sparkle_version and sparkle_sha256 in scripts/sparkle.sh"
    ensure_sparkle >&2
    echo "$PWD/$sparkle_dir/bin"
}
