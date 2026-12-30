# Releasing the Mac apps

One script releases every app, so they all install and update the same way:

| | Every app |
| --- | --- |
| Install | `curl -fsSL …/main/install.sh \| bash`, or `brew install --cask shreeve/tap/<cask>`, or open `<App>.dmg` |
| Update | by itself with Sparkle, checking once a day; **Check for Updates…** checks now |
| Command | an app that brings one has it linked by Homebrew, or into `~/.local/bin` by the installer |
| Files in a release | `<App>.dmg`, signed, notarized and stapled, and `appcast.xml`, the update feed. Ripsaw adds its command for Linux and Macs, as archives |
| Newest version | `/releases/latest/download/<App>.dmg`; DuckTable shares its repository with Harbor, so its newest files are on the release `ducktable-updates` instead |
| Update key | its own, in the login keychain under the app's name |

| Piece | Does |
| --- | --- |
| `release/release` | Builds, signs, notarizes, publishes, and updates the cask |
| `release/apps/<app>.sh` | What differs: names, the lowest macOS, how to build and where the version goes |
| `release/verify.swift` | Checks an update's signature against the key the app trusts |
| `release/install.sh.in` | The installer. Each app's repository holds a rendered copy, and a release refuses one that differs |

## Cutting a release

In the app's repository, write the version's section in `CHANGELOG.md` under its `## X.Y.Z` heading, with the date, and commit it on `main`. The script sets the version itself. Then, from this repository:

```bash
release/release transfer X.Y.Z --notes      # the release notes it would publish
release/release transfer X.Y.Z --dry-run    # everything but publishing; look in .release/X.Y.Z of the app
release/release transfer X.Y.Z              # the release
```

Commits on `main` that are not pushed yet go out with the tag. That way an `install.sh` or a website that names new files never appears before the files do.

If a step fails, the app's repository is put back as it was. If the release is out and only the cask failed, run `release/release <app> X.Y.Z --cask`.

**Ripsaw is built by GitHub**, because its Linux and Intel builds need their own machines. The command and the checks are the same, in another order: the script pushes only the tag, waits about 20 minutes for GitHub to build, sign and notarize a draft release, checks the files, and then publishes, pushes `main`, and copies the cask and the formula the release carries into this tap. Nothing is public before that, so a failed run can be run again and goes on from where it was. `--dry-run` builds here instead, without the update feed.

After changing `install.sh.in`, render it into each app: `release/release <app> --installer > <app>/install.sh`. Ripsaw's goes to `app/install.sh`; its own `install.sh` also serves Linux, and runs the shared one on a Mac.

## One-time setup on a Mac

- **Developer ID.** `security find-identity -v -p codesigning` must list `Developer ID Application: Steve Shreeve (SD6N7Z8P9P)`. Import the `.p12` to move it to another Mac.
- **Notarization.** `xcrun notarytool store-credentials notary-tool`, with the Apple Account, an app-specific password and team `SD6N7Z8P9P`.
- **Update keys.** Import each app's private key once with Sparkle's `generate_keys --account <app> -f <file>`, and check it with `-p`. It must equal the app's `SUPublicEDKey`; the script checks.

Keep every private key in a password manager, never in a repository. An installed app trusts only the key it shipped with. To change a key, keep the same Developer ID in that release: Sparkle allows one of the two to change at a time.

## If Gatekeeper is not working

`spctl --assess` answering `Too many open files` for every app means macOS's own security service has run out of open files. Restart the Mac, or only the service, which macOS starts again by itself: `sudo killall syspolicyd`.
