# Homebrew Tap

Custom Homebrew tap for shreeve's apps and tools.

## Installation

```bash
brew tap shreeve/tap
```

## Formulae

### cpuq

A machine-wide jobserver: builds, tests, benchmarks and coding agents queue for a share of the machine's cores, so many sessions never overload one machine. macOS and Linux.

```bash
brew install shreeve/tap/cpuq
```

More info: https://github.com/shreeve/cpuq

### duckdb-harbor

DuckDB Harbor serves one DuckDB file to many clients over plain HTTP, and is its own REPL. Installs the `harbor` command.

```bash
brew install shreeve/tap/duckdb-harbor
```

More info: https://github.com/shreeve/duckdb-harbor

### git-enc

Keep secrets in git, encrypted, and declare them in `.gitignore`. Runs as `git enc`.

```bash
brew install shreeve/tap/git-enc
```

More info: https://github.com/shreeve/git-enc

## Casks

### PairSync

Sync two folders on your Mac or connect to another Mac over SSH. Preview changes before copying and undo the last verified sync, even after restarting PairSync.

```bash
brew install --cask shreeve/tap/pairsync
```

Requires macOS 27 or later on Apple silicon. Homebrew installs rsync as a dependency. PairSync includes its own Whisk helper for optional Thunderbolt acceleration. The standalone Whisk app updates separately. The app and disk image are signed with Developer ID and notarized by Apple.

To upgrade from 0.8.1 or earlier, quit PairSync and run `brew update && brew upgrade --cask --greedy-auto-updates shreeve/tap/pairsync`. Starting with 0.8.2, choose **PairSync → Check for Updates…** in the app.

[Using PairSync](https://github.com/shreeve/pairsync#choose-what-to-copy) · [Releases](https://github.com/shreeve/pairsync/releases/latest)

### Transfer

A native Mac app for browsing an SFTP server, riding the system's `ssh`. Signed with a Developer ID and notarized, and it updates itself.

```bash
brew install --cask shreeve/tap/transfer-sftp
```

The cask is `transfer-sftp` because Homebrew's own `transfer` is a different app. Requires macOS 27 on Apple silicon.

More info: https://github.com/shreeve/transfer

### Whisk

Copy and sync folders side by side, on your Mac, over SSH, or over a Thunderbolt cable. Installs the app and the `whisk` command together.

```bash
brew install --cask shreeve/tap/whisk-app
whisk --help
```

Requires macOS 27 or later on Apple silicon. If you installed the earlier `whisk` cask, `brew upgrade` moves you to `whisk-app`. Both `brew upgrade` and **Whisk → Check for Updates…** update the app and the command.

[Usage](https://github.com/shreeve/whisk#readme) · [Releases](https://github.com/shreeve/whisk/releases/latest)

### Lyte

A low-latency remote desktop for a Linux host, speaking its own encrypted protocol. Signed with a Developer ID and notarized, and it updates itself.

```bash
brew install --cask shreeve/tap/lyte
```

Requires macOS 15 on Apple silicon.

More info: https://github.com/shreeve/lyte

### Shotts

Screenshots for the Mac, in one motion: press F10, select an area or a window, mark it up, and paste it. Signed with a Developer ID and notarized, and it updates itself.

```bash
brew install --cask shreeve/tap/shotts
```

Requires macOS 27 on Apple silicon.

More info: https://github.com/shreeve/shotts

### DuckTable

A fast, minimal native Mac client for DuckDB Harbor servers: browse tables, edit rows, and run SQL. Signed with a Developer ID and notarized, and it updates itself.

```bash
brew install --cask shreeve/tap/ducktable
```

DuckTable speaks to Harbor, which installs with `brew install shreeve/tap/duckdb-harbor`. Requires macOS 12 on Apple silicon.

More info: https://github.com/shreeve/duckdb-harbor/tree/main/ducktable
