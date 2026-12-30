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

### ripsaw

A shared CPU budget for builds, tests and AI coding agents: many sessions queue for one machine's CPUs instead of overloading it. macOS and Linux. Installs the `ripsaw` command. The Mac app is the `ripsaw-app` cask below.

```bash
brew install shreeve/tap/ripsaw
```

Update it with `brew upgrade ripsaw`.

More info: https://github.com/shreeve/ripsaw

## Casks

### Ripsaw

The Mac dashboard for Ripsaw's shared CPU budget, on this Mac and over SSH. Signed with a Developer ID and notarized, and it updates itself.

```bash
brew install shreeve/tap/ripsaw shreeve/tap/ripsaw-app
```

Installs the `ripsaw` command and the app. Name both, because Homebrew trusts each item of a tap separately. Requires macOS 14 or later.

More info: https://github.com/shreeve/ripsaw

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
